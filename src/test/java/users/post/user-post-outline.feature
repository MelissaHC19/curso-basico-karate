Feature: Create user in reqres

  Background:
    * url "https://reqres.in"
    * path "/api/users"
    * header x-api-key = "reqres-free-v1"
    * request { "name": "#(name)", "job": "#(job)" }

  Scenario Outline: Create a list of users
    When method post
    Then status 201

    Examples:
      |name|job|
      |juan|leader|
      |carlos|doctor|
      |gustavo|teacher|