@automation-api
Feature: Logeo de usuarios

  Scenario Outline: logear a un usuario al sistema exitoso - ok
    Given url 'https://api.qateamperu.com'
    And path '/api/login'
    And request read('classpath:resources/json/auth/logeoUser.json')
    When method post
    Then status 200
    And match response.message == '#string'
    And match response.access_token == '#string'
    And match response.token_type == 'Bearer'
    And match response.user.id == '#number'
    And match response.user.nombre == '#string'
    And match response.user.email == '#regex([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,})'
    And match response.user.password == '#regex(^\\$2[aby]\\$.{56}$)'
    And match response.user.estado == '#number'
    And match response.user.tipo_usuario_id == '#number'
    And match response.user.created_at == '#regex(\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}\\.\\d+Z)'
    And match response.user.updated_at == '#regex(\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}\\.\\d+Z)'
    Examples:
      |read('classpath:resources/csv/auth/dataLoginuser.csv')|


  Scenario Outline: logear a un usuario al sistema con contraseña incorrecta - No ok
    Given url 'https://api.qateamperu.com'
    And path '/api/login'
    And request read('classpath:resources/json/auth/logeoUser.json')
    When method post
    Then status 401
    And match response.message == '#string'
    Examples:
      |read('classpath:resources/csv/auth/dataLoginuserfallido.csv')|


