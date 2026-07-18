Feature: User management - update a user

  Background:
    * url baseUrl
    * def auth = call read('classpath:authentification/01-login-admin.feature')
    * def accessToken = auth.accessToken
    * def creator = call read('classpath:authentification/02-register.feature')
    * def userId = creator.createdUserId
    * def updatePayload = read('classpath:data/user.json')

  Scenario: Update name and phoneNumber
    * set updatePayload.firstName = "Marie1"
    * set updatePayload.phoneNumber = "677000009"
    * set updatePayload.email = creator.uniqueEmail

    Given path '/api/v1/users/', userId
    And header Authorization = 'Bearer ' + accessToken
    And request updatePayload
    When method PUT
    Then status 200
    And match response.message == "User updated successfully"
    And match response.data.firstName == "Marie1"

    Given path '/api/v1/users/', userId
    And header Authorization = 'Bearer ' + accessToken
    When method GET
    Then status 200
    And match response.message == "User retrieved successfully"
    And match response.data.firstName == "Marie1"
    And match response.data.phoneNumber == "677000009"
    #And match response.data.email == creator.uniqueEmail