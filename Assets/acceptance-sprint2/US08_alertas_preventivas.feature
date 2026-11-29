Feature: US08 - Alertas preventivas de temperatura y etileno
  Como propietario o encargado de distribucion en frios
  Quiero recibir un aviso cuando la camara pierda frio o el etileno suba
  Para actuar antes de perder el producto

  Scenario: Alerta por etileno alto
    Given que la lectura de ethylenePpm supera el umbral de la zona
    When el motor de reglas procesa los datos
    Then emite una alerta visible en el panel

  Scenario: Sin falsa alarma
    Given que temperatura, humedad y etileno estan dentro de umbral
    When el sistema hace el chequeo periodico
    Then no emite ninguna notificacion
