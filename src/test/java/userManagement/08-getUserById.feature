Feature: User Management - Get User by id

  Background:
    * url baseUrl
    * configure headers = ({ Accept: '*/*', 'Content-Type': 'application/json'})
    * def auth = call read('classpath:authentification/01-login-admin.feature')
    * def accessToken = auth.accessToken
    * def creator = call read('classpath:authentification/02-register.feature')
    * def userId = creator.createdUserId

  Scenario: Get user by id
    Given path 'api/v1/users', userId
    And header Authorization = 'Bearer ' + accessToken
    #And param userId
    When method GET
    Then status 200
    And match response.message == "User retrieved successfully"
