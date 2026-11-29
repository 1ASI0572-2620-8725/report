Feature: TS41 - API Ingesta de Sensores IoT B2B
  Como desarrollador del backend
  Quiero guardar lecturas de temperatura, humedad y etileno
  Para que el panel muestre el estado de la camara

  Scenario: Lectura autenticada con etileno aceptada
    Given que un dispositivo autenticado envia temperature, humidity y ethylenePpm
    When el backend valida la cabecera X-Device-Key
    Then responde HTTP 201 y guarda la lectura

  Scenario: Lectura sin etileno rechazada
    Given que el body no incluye ethylenePpm
    When llega a POST /api/edge/readings
    Then responde HTTP 400 y no guarda la lectura

  Scenario: Token de dispositivo invalido
    Given que la peticion no trae X-Device-Key valida
    When llega al endpoint de ingesta
    Then responde HTTP 401
