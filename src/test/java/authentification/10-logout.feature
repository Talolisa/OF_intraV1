Feature: Authentification - logout

  Background:
    * url baseUrl
    # On ne compte pas sur le config, on crée un login tout neuf ICI
    * def loginResult = call read('01-login-admin.feature')
    * def freshAccessToken = loginResult.accessToken
    * def freshRefreshToken = loginResult.refreshToken

  Scenario: Se déconnecter avec succès (Jeton frais)
    Given path 'api/v1/auth/logout'
    # Utilisation de l'Access Token tout neuf pour l'auth
    And header Authorization = 'Bearer ' + freshAccessToken
    # Utilisation du Refresh Token tout neuf (jamais utilisé)
    And param refreshToken = freshRefreshToken
    When method POST
    Then status 200
    And match response.success == true
    And match response.message == "Logout successful"