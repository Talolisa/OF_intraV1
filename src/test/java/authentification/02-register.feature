Feature: Authentification - register an account

  Background:
    * url baseUrl
    * print accessToken
    * configure headers = ({ Accept: '*/*', 'Content-Type': 'application/json'})
    * def userData =  read('classpath:data/user.json')
      # je genere une donnée unique
    * def now = java.lang.System.currentTimeMillis()
    * def uniqueEmail = 'collaborateur_' + now + '@gmail.com'
     # je remplace l'email du json en mémoire par l'unique
    * set userData.email = uniqueEmail

   Scenario: Creer un compte
    Given path '/api/v1/auth/register'
     And header Authorization = 'Bearer ' + accessToken
     And request userData
    When method POST
    Then status 201
    And match response.success == true
    And match response.message == 'User registered successfully. Please check your email for activation instructions.'

    * def createdUserId = response.data.id
    * print 'l ID du user crée :', createdUserId