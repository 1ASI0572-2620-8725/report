Feature: US31 - Vinculacion y calibracion de sensores de camaras
  Como propietario o encargado
  Quiero vincular el sensor leyendo su QR y guardar el limite de temperatura
  Para asociar el dispositivo a la zona correcta

  Scenario: Vinculacion con codigo de emparejamiento
    Given que el supervisor obtiene un codigo en la app
    When el Edge canjea el codigo en POST /api/edge/claim
    Then el dispositivo queda asociado a esa zona
    And recibe la X-Device-Key

  Scenario: QR invalido o ya usado
    Given que el codigo no corresponde a un sensor FreshSense o ya esta vinculado
    When el supervisor intenta asociarlo
    Then el sistema no lo vincula e indica el motivo
