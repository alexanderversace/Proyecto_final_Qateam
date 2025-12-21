@automation-api
Feature: Agregar un nuevo producto


  Background:
    Given url 'https://api.qateamperu.com'
    And path '/api/v1/producto'
    And header Authorization = 'Bearer ' + authToken
    And header Content-Type = 'application/json'
    And header Accept = 'application/json'


  Scenario Outline: Agregar un nuevo producto, caso exitoso
    Given request read('classpath:resources/json/auth/registerNewproduct.json')
    When method post
    Then status 200
    And match response.codigo == '#string'
    And match response.nombre == '#string'
    And match response.medida == '#string'
    And match response.marca_id == '#number'
    And match response.categoria_id == '#number'
    And match response.precio == '#string'
    And match response.stock == '#string'
    And match response.estado == '#string'
    And match response.descripcion == '#string'
    And match response.id == '#number'
    Examples:
      | read('classpath:resources/csv/auth/dataNewproduct.csv') |


  Scenario Outline: Agregar un producto ya existente, caso fallido
    Given request read('classpath:resources/json/auth/registerNewproduct.json')
    When method post
    Then status 500
    And match response.error contains 'Duplicate entry'
    Examples:
      | read('classpath:resources/csv/auth/dataNewproductfallido.csv') |


  Scenario Outline: Agregar producto sin token - 401 Unauthorized
    Given header Authorization = null
    And request read('classpath:resources/json/auth/registerNewproduct.json')
    When method post
    Then status 401
    And match response.message == 'Unauthenticated.'

    Examples:
      | read('classpath:resources/csv/auth/dataNewproduct.csv') |


  Scenario: Registrar un nuevo producto con un ID > 6 - caso No exitoso
    Given request
    """
    {
      "codigo": "RJC6667",
      "nombre": "Navidad",
      "medida": "UND",
      "marca": "Generico",
      "categoria": "Repuestos",
      "precio": "4200.00",
      "stock": "25",
      "estado": "3",
      "descripcion": "Producto especial campaña Navidad"
    }
    """
    When method post
    Then status 500
    And match response.error contains 'Data too long for column'
    And match response.error contains "'codigo'"