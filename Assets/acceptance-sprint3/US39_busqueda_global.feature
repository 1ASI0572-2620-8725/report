Feature: US39 - Busqueda global de inventario y lotes
  Como propietario o administrador de un restaurante, o como encargado de un negocio
  de distribucion de alimentos en frios, quiero buscar un insumo por nombre y ver
  su categoria, su cantidad y cuando vence.

  Scenario: Busqueda de un insumo
    Given que el usuario escribe "Lomo" en el buscador de la barra superior
    When el sistema procesa el texto
    Then muestra la categoria, la cantidad y la fecha de caducidad de los insumos que coinciden
    And al elegir un resultado abre el inventario filtrado por ese insumo

  Scenario: Sugerencias mientras escribe
    Given que el usuario escribio al menos 3 caracteres
    When se detiene sobre el buscador
    Then aparecen sugerencias de insumos, recetas y alertas agrupadas por tipo

  Scenario: Sin resultados en la cuenta
    Given que el texto no coincide con insumos, recetas ni alertas de su cuenta
    When ejecuta la busqueda
    Then ve el mensaje "No hay resultados" y no registros de otras cuentas
