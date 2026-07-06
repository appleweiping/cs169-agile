# Step definitions for the RottenPotatoes Cucumber scenarios.

# Populate the DB from a Cucumber table. Optional columns (director) are handled
# gracefully so the same step serves the filter/sort and director features.
Given(/the following movies exist/) do |movies_table|
  movies_table.hashes.each do |movie|
    Movie.create!(movie)
  end
end

Then(/(.*) seed movies should exist/) do |n_seeds|
  expect(Movie.count).to eq n_seeds.to_i
end

# Make sure that one string (regexp) occurs before another one on the same page.
Then(/^I should see "(.*)" before "(.*)" in the movie list$/) do |e1, e2|
  # page.body is the entire content of the page as a string.
  expect(page.body.index(e1)).to be < page.body.index(e2)
end

# Check or uncheck several rating checkboxes at once, e.g.
#   When I check the following ratings: PG, R
# leaves ONLY those boxes checked and clears all the others.
When(/I check the following ratings: (.*)/) do |rating_list|
  wanted = rating_list.split(/\s*,\s*/)
  Movie.all_ratings.each do |rating|
    if wanted.include?(rating)
      check("ratings_#{rating}")
    else
      uncheck("ratings_#{rating}")
    end
  end
end

# Assert that a comma-separated list of movie titles is (or is not) visible.
Then(/^I should (not )?see the following movies: (.*)$/) do |no, movie_list|
  movie_list.split(/\s*,\s*/).each do |title|
    if no
      expect(page).not_to have_content(title)
    else
      expect(page).to have_content(title)
    end
  end
end

Then(/^I should see all the movies$/) do
  Movie.all.each do |movie|
    expect(page).to have_content(movie.title)
  end
end

### Steps for the "find movies with same director" feature ----------------------

Given(/^I am on the details page for "(.*?)"$/) do |title|
  movie = Movie.find_by!(title: title)
  visit movie_path(movie)
end

Then(/^I should be on the Similar Movies page for "(.*?)"$/) do |title|
  movie = Movie.find_by!(title: title)
  expect(current_path).to eq(similar_movie_path(movie))
end

Then(/^I should be on the RottenPotatoes home page$/) do
  expect(current_path).to eq(movies_path)
end

### Utility Steps Just for this assignment. -------------------------------------

Then(/^debug$/) do
  # Use this to write "Then debug" in your scenario to open a console.
  require "byebug"
  byebug
  1 # intentionally force debugger context in this method
end

Then(/^debug javascript$/) do
  # Use this to write "Then debug" in your scenario to open a JS console
  page.driver.debugger
  1
end
