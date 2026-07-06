# CS169 · Engineering Software as a Service — BDD/TDD Homeworks

> Ruby, RSpec, Cucumber and Ruby on Rails solutions to the **RottenPotatoes** homeworks of
> **UC Berkeley CS169 — Engineering Software as a Service** (ESaaS / *saasbook*), with the
> RSpec (TDD) and Cucumber (BDD) suites passing — part of a
> [csdiy.wiki](https://csdiy.wiki/) full-catalog build.

![status](https://img.shields.io/badge/status-complete-brightgreen)
![language](https://img.shields.io/badge/Ruby-3.3-informational)
![rails](https://img.shields.io/badge/Rails-7.1-red)
![license](https://img.shields.io/badge/license-MIT-blue)

## Overview

UC Berkeley's **CS169 / CS169A — Engineering Software as a Service** teaches Agile+SaaS
development in Ruby on Rails, built around Behavior-Driven Development (BDD) with Cucumber and
Test-Driven Development (TDD) with RSpec (the *ESaaS* / "saasbook" curriculum by Fox & Patterson).

This repo contains from-skeleton, fully-working implementations of two homeworks:

- **`hw-ruby-intro/`** — the Ruby language warm-up (CHIP 2.5): arrays/enumerables, strings &
  regular expressions, and a small OO class, graded by an RSpec point-scored suite.
- **`rottenpotatoes/`** — the **RottenPotatoes** Rails movie app (CHIP 7.7 / the RESTful-Rails +
  BDD homeworks): full Movies CRUD, filter-by-rating and sort with session persistence, an
  `others_with_same_director` association method, and the **"Find Movies With Same Director"**
  user story — driven top-down by Cucumber features and bottom-up by RSpec model/controller specs.

## Results (measured on Windows 11, Ruby 3.3.11 x64, CPU-only)

All three suites are green — captured under [`*/results/`](rottenpotatoes/results):

| Suite | Command | Result (measured) |
|---|---|---|
| hw-ruby-intro — RSpec | `bundle exec rspec` | **34 examples, 0 failures** (full 340/340 points) |
| RottenPotatoes — RSpec (TDD, models + controller) | `bundle exec rspec` | **19 examples, 0 failures** |
| RottenPotatoes — Cucumber (BDD, features) | `bundle exec cucumber` | **6 scenarios, 42 steps, 0 failures** |

RSpec line coverage for RottenPotatoes (SimpleCov, C0): **57.5% (46/80 lines)** — the specs
target the assignment-relevant model/controller logic; the scaffold-generated CRUD paths are
exercised by the Cucumber acceptance suite instead.

```
$ bundle exec rspec           # RottenPotatoes
19 examples, 0 failures

$ bundle exec cucumber        # RottenPotatoes
6 scenarios (6 passed)
42 steps (42 passed)
```

## Implemented assignments

- [x] **hw-ruby-intro** — `sum`, `max_2_sum`, `sum_to_n?`, `hello`, `starts_with_consonant?`,
  `binary_multiple_of_4?`, and the `BookInStock` class with `price_as_string` and validating
  constructor.
- [x] **RottenPotatoes — Movies CRUD** — RESTful controller + views (index/show/new/edit),
  strong parameters, `director` column added via migration.
- [x] **RottenPotatoes — Filter & Sort** — `Movie.with_ratings(ratings, sort_by)`; checkbox
  rating filter and title/release-date sort, both remembered across requests via `session`.
- [x] **RottenPotatoes — "Movies by same director" story (BDD)** — `Movie#others_with_same_director`
  (raising `Movie::NoDirectorError` on a blank director), the `similar` controller action + route +
  view, wired into the show page. Happy-path **and** sad-path Cucumber scenarios.
- [x] **TDD with RSpec** — model specs for `all_ratings` / `with_ratings` / `others_with_same_director`
  and controller specs for `#index` (filter/sort/session) and `#similar` (both paths).
- [x] **BDD with Cucumber** — `filter_movie_list.feature`, `sort_movie_list.feature`,
  `director.feature`, plus custom + web step definitions.

## Project structure

```
cs169-agile/
├── hw-ruby-intro/            # CHIP 2.5 — Ruby warm-up
│   ├── lib/ruby_intro.rb     #   the solutions
│   ├── spec/part{1,2,3}_spec.rb
│   └── results/rspec_output.txt
└── rottenpotatoes/           # RottenPotatoes Rails app
    ├── app/models/movie.rb            # with_ratings, others_with_same_director
    ├── app/controllers/movies_controller.rb   # CRUD + index filter/sort + similar
    ├── app/views/movies/              # index, show, similar, _form, _movie …
    ├── db/migrate/                    # create_movies + add_director_to_movies
    ├── spec/                          # RSpec: models/ + controllers/
    ├── features/                      # Cucumber: *.feature + step_definitions
    └── results/                       # captured rspec + cucumber output
```

## How to run

Ruby 3.3 with Bundler. (Behind the GFW, set the RubyChina mirror first:
`bundle config mirror.https://rubygems.org https://gems.ruby-china.com`.)

```bash
# --- hw-ruby-intro ---
cd hw-ruby-intro
bundle install
bundle exec rspec                       # 34 examples, 0 failures

# --- RottenPotatoes ---
cd ../rottenpotatoes
bundle install
bundle exec rails db:create db:migrate  # SQLite dev + test DBs
bundle exec rails db:seed               # 10 seed movies (optional, for the dev server)
bundle exec rspec                       # 19 examples, 0 failures
bundle exec cucumber                    # 6 scenarios, 42 steps, 0 failures
bundle exec rails server                # browse the app at http://localhost:3000
```

## Verification

Every number in the Results table is a real local run, saved verbatim:

- `hw-ruby-intro/results/rspec_output.txt` — the point-scored RSpec grade sheet (34/34 examples).
- `rottenpotatoes/results/rspec_output.txt` — RSpec model + controller run (19/19).
- `rottenpotatoes/results/cucumber_output.txt` — Cucumber acceptance run (6/6 scenarios, 42/42 steps).

Notable fixes made to reach green on this toolchain (documented for reproducibility):
`sqlite3` pinned to `~> 1.7` (the 2.7.x precompiled Windows/ucrt binary fails to load on Ruby 3.3);
`rails-controller-testing` added so the controller specs can use `assigns` / `render_template`;
and `--guess` enabled in `cucumber.yml` to disambiguate the custom "details page" step from the
generic cucumber-rails navigation step.

## Tech stack

Ruby 3.3, Rails 7.1, SQLite; RSpec (rspec-rails 7.1) + rails-controller-testing for TDD;
Cucumber (cucumber-rails 3.1) + Capybara 3.40 for BDD; SimpleCov for coverage.

## Key ideas / what I learned

- **The BDD→TDD Agile cycle**: write a Cucumber user story → drive out the controller/model with
  RSpec → make the acceptance test pass ("outside-in" development).
- **RESTful Rails**: resourceful routes with a custom `member` route (`similar`), strong params,
  and thin-controller / fat-model separation.
- **ActiveRecord queries**: `where(...).order(...)` for filter+sort, and a self-exclusion query
  (`where(director:).where.not(id:)`) for the same-director feature.
- **Session persistence** of UI state so filter/sort choices survive across requests.
- **Declarative Cucumber steps** and the difference between happy-path and sad-path scenarios.

## Credits & license

Based on the **CS169 / CS169A — Engineering Software as a Service (ESaaS)** homeworks by
Armando Fox & David Patterson (UC Berkeley) and the *saasbook* materials. Course reference via
[csdiy.wiki](https://csdiy.wiki/软件工程/CS169/). This repository is an independent educational
reimplementation; all course materials and specifications belong to their original authors.
Original code here is released under the [MIT License](LICENSE).

> **Out of scope / partial:** Heroku deployment (the ESaaS courseware also asks you to `git push
> heroku`) is not performed on this machine — it requires a Heroku account and dyno. Everything
> else (all code + both test suites) is implemented and verified locally, as shown above.
