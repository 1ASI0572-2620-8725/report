Feature: US16 - Interfaz optimizada para entornos operativos
  Como propietario o administrador de un restaurante, o como encargado de un negocio
  de distribucion de alimentos en frios, quiero una pantalla clara en la tablet,
  para usarla en la cocina o en el almacen sin detenerme.

  Scenario: Lectura en planta
    Given que el trabajador abre el inventario en una tablet de cocina o almacen
    When revisa los productos y las alertas
    Then distingue el estado de cada insumo por texto, color e icono con contraste WCAG AA

  Scenario: Accion tactil
    Given que el trabajador necesita atender una alerta o abrir el menu
    When pulsa el control correspondiente
    Then el area tactil mide al menos 48 px y responde en un solo toque

  Scenario: Contenido que no cabe
    Given que el nombre del insumo es mas largo que el ancho disponible
    When se muestra en la tablet
    Then el texto baja de linea sin tapar la cantidad, la etiqueta de vencimiento ni el boton de accion
