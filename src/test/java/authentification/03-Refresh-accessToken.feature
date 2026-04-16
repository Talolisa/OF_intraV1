Feature: Authentification - refresh accessToken

  Background:
    * url baseUrl
    * configure headers = ({ Accept: '*/*', 'Content-Type': 'application/json', Authorization: 'Bearer ' + accessToken })

    Scenario: Refresh access token
      Given path '/api/v1/auth/refresh'
      And request { refreshToken: '#(refreshToken)' }
      When method POST
      Then status 200
      And match response.success == true
      And match response.message == "Token refreshed successfully"