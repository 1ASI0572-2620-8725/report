Feature: US09 - Preferencias de alertas por turno
  Como propietario o encargado
  Quiero configurar alertas segun el turno
  Para que una alerta leve no suene fuera de hora

  Scenario: Alerta leve fuera de turno
    Given que se activa una alerta leve fuera del turno operativo
    When el sistema evalua severidad y horario
    Then registra el evento en el panel
    And no dispara alarma sonora de emergencia

  Scenario: Configuracion incompleta
    Given que el administrador no indico horario o canal
    When intenta guardar las preferencias
    Then el sistema no las aplica y senala los datos que faltan
