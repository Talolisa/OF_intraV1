Feature: Authentification - Account creation errors

  Background:
    * url baseUrl
    * configure headers = ({ Accept: '*/*', 'Content-Type': 'application/json'})
    * def validPayload = read('classpath:data/user.json')

  Scenario Outline: Error - Le champ <champ> est manquant
    * def payload = validPayload
    * remove payload.<champ>

    Given  path 'api/v1/auth/register'
    And header Authorization = 'Bearer ' + accessToken
    And request payload
    When method POST
    Then status 400
    And match response.data.<champ> == '<message>'

    Examples:
      | champ       | message                  |
      | firstName   | First name is required   |
      | lastName    | Last name is required    |
      | email       | Email is required        |

  Scenario: email déjà existant
    * def payload = validPayload
    * set payload.email = 'sorelle011@yopmail.com'

    Given path 'api/v1/auth/register'
    And header Authorization = 'Bearer ' + accessToken
    And request payload
    When method POST
    Then status 400
    And match response.message contains 'already exists'

  Scenario: Error - Envoi d'un objet vide {}
    Given path 'api/v1/auth/register'
    And header Authorization = 'Bearer ' + accessToken
    And request {}
    When method POST
    Then status 400
    And match response.success == false

  Scenario: Error - champ gender vide
    * def payload = validPayload
    * set payload.gender = 'Z'

    Given path 'api/v1/auth/register'
    And header Authorization = 'Bearer ' + accessToken
    And request payload
    When method POST
    Then status 400
    And match response.message contains 'Invalid value provided. Accepted values are: [OTHER, M, F]'



