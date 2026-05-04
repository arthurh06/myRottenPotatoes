Feature: Add movie from TMDb

  Scenario: Try to add nonexistent movie (sad path)
    Given I am on the RottenPotatoes home page
    When I search for "FilmeInexistente123"
    Then I should see "Movie not found"

  Scenario: View movie list after adding 2 movies
    Given I am on the RottenPotatoes home page
    When I add movie "Matrix"
    And I add movie "Avatar"
    Then I should see "Matrix" before "Avatar"

  Scenario: View movie list using declarative style
    Given the following movies exist:
      | title  |
      | Matrix |
      | Avatar |
    When I am on the RottenPotatoes home page
    Then I should see "Matrix" before "Avatar"    