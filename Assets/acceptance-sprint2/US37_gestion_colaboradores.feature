Feature: US37 - Gestion de colaboradores de local o sucursal
  Como propietario o encargado
  Quiero invitar a mi personal
  Para que vean el inventario de su sede y turno

  Scenario: Aceptacion de la invitacion
    Given que el gerente envia una invitacion al correo del nuevo supervisor
    When el invitado acepta el enlace
    Then accede al inventario de su turno y su sucursal

  Scenario: Alcance de la sucursal
    Given que el colaborador acepto la invitacion de una sede
    When consulta el inventario
    Then solo opera sobre la sucursal asignada
