Feature: Authentification - Active an account

  Background:
    * url baseUrl
    * configure headers = ({ Accept: '*/*', "Content-Type": 'application/json', Authorization: 'Bearer' + accessToken})
    * def creator = call read('classpath:authentification/02-register.feature')
    * def userIdToActivate = creator.createdUserId

  Scenario: Activer l'utilisateur crée dynamiquement
    Given path '/api/v1/auth/activate'
    And request { userId: '#(userIdToActivate)', isActive: true }
    When method POST
    Then status 200
    And match response.success == true
    And match response.message == "Account activated successfully. You can now login."