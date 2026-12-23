{% macro generate_schema_name(custom_schema_name, node) -%}
    {%- set default_schema = target.schema | trim -%}
    {%- if node.resource_type == 'model' and node.original_file_path.startswith('models/gregor_r05_cam_e4b8b20/gr05_access/') and var('access_schema', none) -%}
        {{ return(var('access_schema') | trim) }}
    {%- endif -%}
    {%- if node.resource_type in ['model', 'seed'] and var('pipeline_schema', none) -%}
        {{ return(var('pipeline_schema') | trim) }}
    {%- endif -%}
    {%- if custom_schema_name is not none and custom_schema_name | trim != '' -%}
        {{ return(default_schema ~ '_' ~ (custom_schema_name | trim)) }}
    {%- endif -%}
    {%- if node.resource_type == 'seed' -%}
        {{ return(default_schema) }}
    {%- endif -%}

    {%- set folders = node.fqn[1:-1] -%}
    {%- if folders | length == 0 -%}
        {{ return(default_schema) }}
    {%- endif -%}
    {%- set parts = folders if folders | length == 1 else folders[:-1] -%}
    {{ return(default_schema ~ '_' ~ (parts | join('_'))) }}
{%- endmacro %}
