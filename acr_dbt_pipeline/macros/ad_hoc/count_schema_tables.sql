{% macro count_schema_tables(schemas) %}
  {% if schemas is string %}
    {% set schema_names = [schemas] %}
  {% elif schemas is mapping or schemas is not sequence %}
    {{ exceptions.raise_compiler_error("schemas must be a schema name or a list of schema names") }}
  {% else %}
    {% set schema_names = schemas %}
  {% endif %}

  {% set normalized_schemas = [] %}
  {% for schema_name in schema_names %}
    {% if schema_name is not string or schema_name | trim == "" %}
      {{ exceptions.raise_compiler_error("Each schema name must be a non-empty string") }}
    {% endif %}
    {% set schema_name = schema_name | trim %}
    {% if schema_name not in normalized_schemas %}
      {% do normalized_schemas.append(schema_name) %}
    {% endif %}
  {% endfor %}
  {% if normalized_schemas | length == 0 %}
    {{ exceptions.raise_compiler_error("At least one schema name is required") }}
  {% endif %}

  {% if execute %}
    {% set schema_literals = [] %}
    {% for schema_name in normalized_schemas %}
      {% do schema_literals.append("'" ~ (schema_name | replace("'", "''")) ~ "'") %}
    {% endfor %}
    {% set table_query %}
      select table_schema, table_name
      from information_schema.tables
      where table_schema in ({{ schema_literals | join(", ") }})
        and table_type = 'BASE TABLE'
      order by table_schema, table_name
    {% endset %}
    {% set tables = run_query(table_query) %}
    {% set count_queries = [] %}
    {% if tables is not none %}
      {% for row in tables.rows %}
        {% set schema_literal = row[0] | replace("'", "''") %}
        {% set table_literal = row[1] | replace("'", "''") %}
        {% set count_query %}
          select '{{ schema_literal }}' as schema_name,
                 '{{ table_literal }}' as table_name,
                 count(*) as row_count
          from {{ adapter.quote(row[0]) }}.{{ adapter.quote(row[1]) }}
        {% endset %}
        {% do count_queries.append(count_query) %}
      {% endfor %}
    {% endif %}

    {% if count_queries | length == 0 %}
      {{ log("No base tables found in schema(s): " ~ normalized_schemas | join(", "), info=True) }}
      {{ return([]) }}
    {% endif %}

    {% set counts = run_query(count_queries | join(" union all ") ~ " order by schema_name, table_name") %}
    {{ log("schema_name\ttable_name\trow_count", info=True) }}
    {% for row in counts.rows %}
      {{ log(row[0] ~ "\t" ~ row[1] ~ "\t" ~ row[2], info=True) }}
    {% endfor %}
    {{ return(counts.rows) }}
  {% else %}
    {{ return([]) }}
  {% endif %}
{% endmacro %}
