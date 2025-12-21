@automation-api
Feature: Listar productos por ID


  Background:
    Given url 'https://api.qateamperu.com'
    And header Authorization = 'Bearer ' + authToken
    And header Content-Type = 'application/json'
    And header Accept = 'application/json'


  Scenario Outline: Listar un producto existente por ID - 200 OK
    Given path '/api/v1/producto', <idproducto>
    When method get
    Then status 200
    And match response == read('classpath:resources/json/auth/schema/schemes.json')
    And match response.id == <id>
    And match response.codigo == "<codigo>"
    And match response.nombre == "<nombre>"
    And match response.medida == "<medida>"
    And match response.marca == "<marca>"
    And match response.categoria == "<categoria>"
    And match response.precio == "<precio>"
    And match response.stock == <stock>
    And match response.estado == <estado>
    And match response.descripcion == "<descripcion>"

    Examples:
      | read('classpath:resources/csv/auth/dataGetproducto.csv') |

  Scenario Outline: Listar un producto No existente por ID - 404 no OK
    Given path '/api/v1/producto', <idproducto>
    When method get
    Then status 404
    And match response.error == 'Producto no encontrado'
    Examples:
      | read('classpath:resources/csv/auth/dataGetproductoinvalido.csv') |