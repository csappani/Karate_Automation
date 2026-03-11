Feature: Post API Demo

  Background: 
    * url 'https://reqres.in/api'
    * header Accept = 'application/json'
    * header x-api-key = 'reqres-free-v1'
    * def expectedOutput = read("response1.json")
    * def expectedOutput2 = read("response2.json")

  # Post scenario
  Scenario: post demo1
    Given url 'https://reqres.in/api/users'
    And request {"name": "Chiran", "job":"teacher"}
    When method POST
    Then status 201
    And print response

  # Post with background
  Scenario: post demo2
    Given path '/users'
    And request {"name": "Jeevi", "job":"Software"}
    When method POST
    Then status 201
    And print response

  # Post with assertions
  Scenario: post demo3
    Given path '/users'
    And request {"name": "Jeevi", "job":"Software"}
    When method POST
    Then status 201
    And print response
    And match response == {"createdAt":"#ignore","name":"Jeevi", "id": "#string","job":"Software"}

  # Post with read response from file
  Scenario: post demo4
    Given path '/users'
    And request {"name": "Jeevi", "job":"Software"}
    When method POST
    Then status 201
    And print response
    And match response == expectedOutput
    And match $ == expectedOutput

  # Post with read request body from file
  Scenario: post demo5
    Given path '/users'
    And def projectPath = karate.properties['user.dir']
    And print projectPath
    And def filePath = projectPath+'//src//test//java//data//request1.json'
    And print filePath
    And def requestBody = read(filePath)
    And request requestBody
    And print requestBody
    When method POST
    Then status 201
    And print response
    And match response == expectedOutput
    And match $ == expectedOutput
    
# Post with read response from file
  Scenario: post demo6
    Given path '/users'
    And def reqBody = read("request2.json")
    And set reqBody.job = 'engineer'
    And request reqBody
    When method POST
    Then status 201
    And print response
    And match response == expectedOutput2
    And match $ == expectedOutput2
    
    