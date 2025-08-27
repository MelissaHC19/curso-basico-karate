Feature: Create user in reqres

  Scenario: Create a user
    Given url "https://reqres.in" + "/api/users"
    And header x-api-key = "reqres-free-v1"
    And request { "name": "juan", "job": "pilot" }
    When method post
    Then status 201

  Scenario: Create a user without job
    Given url "https://reqres.in" + "/api/users"
    And header x-api-key = "reqres-free-v1"
    And request { "name": "juan" }
    When method post
    Then status 201

  Scenario: Create a user with invalid name
    Given url "https://reqres.in" + "/api/users"
    And header x-api-key = "reqres-free-v1"
    And request { "name": "&&$$%%", "job": "pilot" }
    When method post
    Then status 201