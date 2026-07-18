Feature: Authentification - Login

  Background:
    * url baseUrl
    * configure headers = { Accept: '*/*', Content-Type: 'application/json'}
    * def loginData = read('classpath:data/login.json')


  Scenario: Login admin avec credentials valides
    Given path '/api/v1/auth/login'
    And request loginData.validCredentials
    When method POST
    Then status 200
    And match response.success == true
    And match response.data.accessToken != null
    And match response.data.refreshToken != null
    And match response.timestamp != null

    #Voir les valeurs dans la console
    * print 'Access Token:', response.data.accessToken
    * print 'Refresh Token:', response.data.refreshToken

    #sauvegarde des valeurs
    * def accessToken = response.data.accessToken
    * def refreshToken = response.data.refreshToken

