# Contributing to simple_review_app

Thanks for your interest in contributing! This guide covers how to run the project and submit a change.

## Run the tests

The test suite is [RSpec](https://rspec.info/):

```bash
bundle exec rspec
```

Run a single spec file:

```bash
bundle exec rspec spec/docker_compose_file_spec.rb
```

HTTP interactions are recorded with [VCR](https://github.com/vcr/vcr) and replayed from cassettes in `spec/cassettes`, so no network access is needed for existing specs.

## Lint and format

```bash
bundle exec rubocop
```

## Writing tests

- Specs live in `spec/` and use RSpec.
- HTTP calls go through VCR; add or update a cassette in `spec/cassettes` rather than hitting the live GitHub API.
- Fixtures live in `spec/fixtures`.

## Pull request process

1. Open a pull request against `master`.
2. The `Specs` workflow must pass — it runs `bundle exec rubocop` (linters job) followed by `bundle exec rspec` (spec job).
3. Add specs for new behavior.
4. Fill in the pull request template (`.github/PULL_REQUEST_TEMPLATE.md`).
