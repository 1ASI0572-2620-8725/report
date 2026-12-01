Feature: US14 - Filtrado avanzado de insumos y lotes
  Como propietario o administrador de un restaurante, o como encargado de un negocio
  de distribucion de alimentos en frios, quiero filtrar por categoria, vencimiento o nombre,
  para ubicar lo que tengo que mover.

  Scenario: Aplicacion de filtros combinados
    Given que el usuario selecciona la categoria "Verduras" y el vencimiento "Vencen en 3 dias o menos"
    When se aplican los filtros en el inventario
    Then solo aparecen los insumos que cumplen las dos condiciones
    And el contador muestra la cantidad de productos encontrados

  Scenario: Quitar un filtro
    Given que la lista esta filtrada por categoria, vencimiento y nombre
    When el usuario quita el filtro de categoria
    Then la lista se actualiza con los insumos que siguen cumpliendo los filtros restantes

  Scenario: Sin coincidencias
    Given que ningun insumo cumple la combinacion elegida
    When se aplican los filtros
    Then la pantalla muestra "Ningun producto cumple los filtros"
    And no se muestra el inventario completo
