Feature: TS43 - API Gestor de Autenticacion y RBAC B2B
  Como desarrollador del backend
  Quiero controlar el acceso por rol
  Para que el personal solo entre a lo que le corresponde

  Scenario: Rol sin permiso
    Given un usuario con rol limitado y token vigente
    When solicita un recurso restringido
    Then el middleware responde HTTP 403

  Scenario: Token ausente o vencido
    Given que la peticion no incluye token o el token expiro
    When llega a un endpoint protegido
    Then responde HTTP 401
