@automation-api
Feature: Actualizar un nuevo producto

  Background:
    Given url 'https://api.qateamperu.com'
    And header Authorization = 'Bearer ' + authToken
    And header Content-Type = 'application/json'
    And header Accept = 'application/json'


  Scenario Outline: Actualizar producto existente - 200 OK
    Given path '/api/v1/producto', <idproducto>
    And request
  """
  {
    "codigo": "<codigo>",
    "nombre": "<nombre>",
    "medida": "<medida>",
    "marca": "<marca>",
    "categoria": "<categoria>",
    "precio": "<precio>",
    "stock": "<stock>",
    "estado": "<estado>",
    "descripcion": "<descripcion>"
  }
  """
    When method put
    Then status 200
    And match response.id == <idproducto>
    And match response.descripcion == "<descripcion>"
    Examples:
      | read('classpath:resources/csv/auth/dataUpdateproduct.csv') |


  Scenario Outline: Error al Actualizar ID de producto > a 3 digitos
    Given path '/api/v1/producto', <idproducto>
    And request
  """
  {
    "codigo": "<codigo>",
    "nombre": "<nombre>",
    "medida": "<medida>",
    "marca": "<marca>",
    "categoria": "<categoria>",
    "precio": "<precio>",
    "stock": "<stock>",
    "estado": "<estado>",
    "descripcion": "<descripcion>"
  }
  """
    When method put
    Then status 500
    And match response.error == 'Call to a member function update() on null'
    Examples:
      | read('classpath:resources/csv/auth/dataUpdateproductfallido.csv') |
