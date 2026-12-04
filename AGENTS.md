# AGENTS.md

## Setup
- Ruby 3.4 (see `.ruby-version`); install dependencies with `bundle install`.

## Test & lint
- Specs: `bundle exec rspec` (run one file with `bundle exec rspec spec/<file>_spec.rb`).
- Lint: `bundle exec rubocop`.
- Build the gem: `bundle exec rake build`.

## Conventions
- Specs replay HTTP through VCR cassettes in `spec/cassettes`. The recorder is set to `record: :new_episodes`, so an unrecorded request falls through to the live GitHub API — add a cassette deliberately rather than letting a spec reach the network.
