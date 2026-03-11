Feature: GET API Request Demo

Background:
* url 'https://reqres.in/api'
* header Content-Type = 'application/json'
* header Accept = 'application/json'
* header x-api-key = 'reqres-free-v1'

# Simple GET Request
  Scenario: GET API Demo1
    Given url 'https://reqres.in/api/users?page=2'
    When method GET
    Then status 200
    And print responseStatus
    And print responseTime
    And print responseHeaders
    And print responseCookies
    
# GET with Background
  Scenario: GET API Demo2
    Given path '/users?page=2'
    When method GET
    Then status 200
    And print response

# GET with Path, Params
  Scenario: GET API Demo 3
    Given path '/users'
    And param page = 2
    When method GET
    Then status 200
    And print response
    
# GET with Assertions
  Scenario: GET API Demo 4
    Given path '/users'
    And param page = 2
    When method GET
    Then status 200
    And print response
    And match response.data[0].first_name != null
    And assert response.data.length == 6
    And match $.data[1].id == 8
    And match $.data[3].last_name == 'Fields'
    And match response.data[3].id == 10
    And match response.data[4].last_name == 'Edwards'
    And match response.data[5].first_name == 'Rachel'
    
    
        