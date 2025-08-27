Feature: Update user from reqres

  Scenario: Update a user
    Given url "https://reqres.in" + "/api/users/" + "2"
    And header x-api-key = "reqres-free-v1"
    And request { "name": "ramiro", "job": "zion resident" }
    When method put
    Then status 200
    And match $.name == "ramiro"