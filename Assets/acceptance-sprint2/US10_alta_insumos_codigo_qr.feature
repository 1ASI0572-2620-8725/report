Feature: US10 - Alta de insumos por lector de codigo de barras y QR
  Como propietario o encargado
  Quiero dar de alta mercaderia con codigo de barras o QR
  Para no registrar el lote a mano

  Scenario: Alta rapida por scanner
    Given que el recepcionista escanea el codigo de un paquete
    When la aplicacion lo identifica en el catalogo
    Then registra el insumo, la fecha de ingreso y la categoria

  Scenario: Codigo fuera de catalogo
    Given que el codigo escaneado no existe en el catalogo
    When la aplicacion lo procesa
    Then no crea el insumo automaticamente
    And ofrece completar el alta manual
