Feature: Authentification - login avec des identifiants incorrects

  Background:
    * url baseUrl
    * configure headers = { Accept: '*/*', Content-Type: 'application/json'}
    * def loginData = read('classpath:data/login.json')

  Scenario: Login avec email et password vides
    Given path '/api/v1/auth/login'
    And request loginData.emptyCredentials
    When method POST
    Then status 400
    And match response.success == false
    * print 'Response complet', response
    And match response.message == 'Validation failed'
    And match response.data.email == 'Email is required'
    And match response.data.password == 'Password is required'

  Scenario: Login avec email vide
    Given path '/api/v1/auth/login'
    And request loginData.emptyEmail
    When method POST
    Then status 400
    * print 'Response complet', response
    And match response.message == 'Validation failed'
    And match response.data.email == 'Email is required'

  Scenario: Login avec password vide
    Given path '/api/v1/auth/login'
    And request loginData.emptyPassword
    When method POST
    Then status 400
    * print 'Response complet', response
    And match response.message == 'Validation failed'
    And match response.data.password == 'Password is required'

  Scenario Outline: Login avec credentials incorrects
    Given path '/api/v1/auth/login'
    And request { email: '<email>', password: '<password>' }
    When method POST
    Then status 401
    And match response.success == false
    And match response.message != null
    * print 'Message erreur:', response.message

    Examples:
      | email                   | password      |
      | wrong@example.com       | Admin@123     |
      | admin@example.com       | wrongpassword |
      | wrong@example.com       | wrongpassword |

