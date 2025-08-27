Feature: Delete user from reqres using post reusable scenario

  Scenario: Delete a user
    * call read("../post/user-post-reusable.feature@Create")
    Given url "https://reqres.in" + "/api/users/" + userId
    And header x-api-key = "reqres-free-v1"
    When method delete
    Then status 204