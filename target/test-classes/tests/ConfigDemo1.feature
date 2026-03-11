Feature: Config Demo

  Background: 
    * url baseURL
    * header Accept = 'application/json'
    * header x-api-key = 'reqres-free-v1'

  Scenario: Config demo1
    Given print name

  # simeple GET request
  Scenario: Get demo1
    Given path "/users?page=2"
    When method GET
    Then status 200
    And print response
