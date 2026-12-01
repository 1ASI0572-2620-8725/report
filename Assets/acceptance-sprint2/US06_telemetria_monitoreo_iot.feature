Feature: US06 - Telemetria y monitoreo IoT de camaras frias
  Como propietario o administrador de un restaurante, o encargado de distribucion en frios
  Quiero que el sensor mida temperatura, humedad y etileno
  Para enterarme antes de que el producto se malogre

  Scenario: Transmision continua con etileno
    Given que el dispositivo FreshSense esta en linea en una camara
    When detecta un cambio de temperatura, humedad o etileno
    Then envia la lectura completa al Edge API
    And el panel se actualiza con esos valores

  Scenario: Lectura incompleta sin etileno
    Given que el sensor envia una lectura sin ethylenePpm
    When el Edge o el backend procesan ese envio
    Then no la presentan como una medicion valida
