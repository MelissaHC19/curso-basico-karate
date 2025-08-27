Feature: Create user in reqres

  Background:
    * url "https://reqres.in"
    * path "/api/users"
    * header x-api-key = "reqres-free-v1"

  Scenario: Create a user
    Given request { "name": "juan", "job": "pilot" }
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