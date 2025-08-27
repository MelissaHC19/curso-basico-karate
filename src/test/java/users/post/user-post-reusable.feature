@ignore
Feature: Reusable scenarios to create a user

  @Create
  Scenario:
    Given url "https://reqres.in/api/users"
    And header x-api-key = "reqres-free-v1"
    And request { "name": "juan", "job": "leader" }
    When method post
    Then status 201
    And def userId = $.id