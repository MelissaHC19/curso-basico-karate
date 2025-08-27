Feature: Delete user from reqres

  Scenario: Delete a user
    Given url "https://reqres.in" + "/api/users/" + "2"
    And header x-api-key = "reqres-free-v1"
    When method delete
    Then status 204