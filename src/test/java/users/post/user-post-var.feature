Feature: Create user in reqres

  Background:
    * url "https://reqres.in"
    * path "/api/users"
    * header x-api-key = "reqres-free-v1"
    * def var = { "name": "juan", "job": "pilot" }

  Scenario: Create a user
    Given request var
    When method post
    Then status 201

  Scenario: Create a user without job
    Given request { "name": "juan" }
    When method post
    Then status 201

  Scenario: Create a user with invalid name
    Given request { "name": "&&$$%%", "job": "pilot" }
    When method post
    Then status 201