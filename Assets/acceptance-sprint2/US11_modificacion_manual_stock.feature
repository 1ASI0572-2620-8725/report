Feature: US11 - Modificacion manual de stock e insumos
  Como propietario o encargado
  Quiero corregir las cantidades despues del conteo
  Para que el sistema coincida con lo que hay en la camara

  Scenario: Actualizacion de existencias
    Given que el supervisor ajusta las unidades de un insumo
    When guarda la modificacion
    Then el stock queda con la nueva cantidad
    And se genera el registro de auditoria

  Scenario: Cantidad no valida
    Given que el supervisor ingresa una cantidad negativa
    When intenta guardar
    Then el stock no cambia
