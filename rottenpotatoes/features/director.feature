Feature: find movies with same director

  As a movie buff
  So that I can find more movies to enjoy
  I want to see other movies by the director of a movie I like

Background: movies with directors in database

  Given the following movies exist:
  | title                   | rating | director        | release_date |
  | Star Wars               | PG     | George Lucas    | 25-May-1977  |
  | THX-1138                | R      | George Lucas    | 11-Mar-1971  |
  | American Graffiti       | PG     | George Lucas    | 11-Aug-1973  |
  | Blade Runner            | R      | Ridley Scott    | 25-Jun-1982  |
  | Alien                   | R      |                 | 25-May-1979  |

Scenario: find movies with same director (happy path)
  Given I am on the details page for "Star Wars"
  When I follow "Find Movies With Same Director"
  Then I should be on the Similar Movies page for "Star Wars"
  And I should see "THX-1138"
  And I should see "American Graffiti"
  But I should not see "Blade Runner"

Scenario: can't find similar movies if we don't know the director (sad path)
  Given I am on the details page for "Alien"
  When I follow "Find Movies With Same Director"
  Then I should be on the RottenPotatoes home page
  And I should see "has no director"
