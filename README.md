# Combined dbt documentation

This dbt project imports the local CMG and GREGoR projects as packages to
produce a single documentation site. To add another pipeline, place its dbt
project in `catalog/` and add a local package entry in `packages.yml`.

## Developing a pipeline

Each pipeline is a standalone dbt project. Develop and run it from its own
directory; it does not need to be imported by the root project first. For
example:

```sh
cd catalog/cmg_yale_uwash_pipeline
dbt deps
dbt run
dbt test
```

These commands use that pipeline's `dbt_project.yml`, dependencies, and
configured profile. Supply its required data and profile before running it.

To create a new pipeline, initialize a dbt project outside this repository
with `dbt init new_pipeline`, then move the resulting project directory to
`catalog/new_pipeline`. With dbt Core 1.12, running `dbt init` inside this
repository can detect the existing root project instead of creating a nested
one. Configure and develop the new project from its own directory as above.

When it is ready to include in the combined documentation, add it to the
root `packages.yml`:

```yaml
  - local: catalog/new_pipeline
```

Update `docs/catalog/docs_overview.md` to list the new project, then run
`dbt deps` from the repository root. The root project is the documentation
wrapper; running `dbt run` there can include models from all imported projects.

## Generating combined documentation

From the repository root, install dependencies and generate the documentation:

```sh
dbt deps
dbt docs generate --target-path docs
dbt docs serve --target-path docs
```

The `docs/.nojekyll` file tells GitHub Pages to publish the generated site
without interpreting dbt's documentation tags as Jekyll syntax.
`docs/manifest.json` is ignored by Git, so force-add it when publishing:

```sh
git add -f docs/manifest.json
```

The wrapper uses the `anvil_duckdb` profile, like the included projects. dbt
docs uses one connection: to include database column metadata, that connection
must be able to access the schemas for all included projects. Compiling models
may also require access to their source data.

To generate documentation from project definitions without compiling models or
querying the database catalog, use:

```sh
dbt parse --target-path docs
dbt docs generate --target-path docs --no-compile --empty-catalog
dbt docs serve --target-path docs
```

This still requires a valid dbt profile, but database-derived column metadata
and compiled SQL are not included. Documentation and columns defined in the
projects remain available.
