Feature: US15 - Onboarding comercial e induccion de personal
  Como propietario o administrador de un restaurante, o como encargado de un negocio
  de distribucion de alimentos en frios, quiero dejar un tutorial para el personal nuevo,
  para que sepa leer el monitoreo, atender una alerta y corregir el stock.

  Scenario: Primer ingreso
    Given que un usuario inicia sesion por primera vez
    When se abre la pantalla principal
    Then aparece una guia paso a paso sobre el monitoreo, las alertas y el ajuste de stock

  Scenario: Retomar la guia
    Given que el usuario omitio la guia en el primer ingreso
    When elige "Ver la guia de nuevo" en Configuracion > Preferencias
    Then la guia se abre en el primer paso sin borrar su avance operativo

  Scenario: Ingreso posterior
    Given que el usuario ya completo u omitio la guia
    When vuelve a iniciar sesion
    Then entra directo al panel y la guia no bloquea la pantalla
