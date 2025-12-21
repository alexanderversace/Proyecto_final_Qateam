@automation-api
Feature: Registro de usuarios

  Background:
    Given url 'https://api.qateamperu.com'
    And path '/api/register'


  Scenario Outline: Registrar un nuevo usuario, caso exitoso - 200 ok
    Given request read('classpath:resources/json/auth/registerNewuser.json')
    When method post
    Then status 200
    And match response.data.nombre == '#string'
    And match response.data.email == '#regex([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})'
    And match response.data.password == '#regex ^\\$2[aby]\\$.{56}$'
    And match response.data.estado == '#string'
    And match response.data.tipo_usuario_id == '#string'
    And match response.data.updated_at == '#regex(\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}\\.\\d+Z)'
    And match response.data.created_at == '#regex(\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}\\.\\d+Z)'
    And match response.data.id == '#number'
    Examples:
      |read('classpath:resources/csv/auth/dataRegister.csv')|

  Scenario Outline: Registrar un usuario ya existente, caso fallido - 500 no ok
    Given request read('classpath:resources/json/auth/registerNewuser.json')
    When method post
    Then status 500
    And match response.email[0] == 'The email has already been taken.'
    Examples:
      |read('classpath:resources/csv/auth/dataRegisterfallido.csv')|