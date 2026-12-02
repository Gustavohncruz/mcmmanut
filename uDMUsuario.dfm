object DMUsuario: TDMUsuario
  OldCreateOrder = False
  Height = 538
  Width = 857
  object qryPesquisa: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    SQL.Strings = (
      
        'SELECT U.IDUSUARIO, U.NMUSUARIO, U.TELEFONE, U.SYSTEMOP, U.VERSI' +
        'ONOP, U.STUSUARIO, U.DTUPDATE, '
      
        'CASE ISNULL(U.FLCADEIRANTE,0) WHEN 0 THEN '#39'NAO'#39' ELSE '#39'SIM'#39' END F' +
        'LCADEIRANTE_STR, U.UUIDUSUARIO,U.FLCADEIRANTE,'
      
        'CASE ISNULL(U.NOTIFYWPP,0) WHEN 0 THEN '#39'NAO'#39' ELSE '#39'SIM'#39' END NOTI' +
        'FYWPP_STR, ST.NOME SITUACAO,U.NOTIFYWPP, '
      
        '( select MIN(DTACAO) from MLLOG WHERE MLLOG.ID = U.IDUSUARIO ) D' +
        'TINC'
      'FROM MLUSUARIO U '
      
        'JOIN MLSTUSUARIO ST ON ( ISNULL(U.STUSUARIO,0) = ST.IDSTUSUARIO ' +
        ')'
      'JOIN MLUSUARIO_MLENDERECO UE ON ( UE.IDUSUARIO = U.IDUSUARIO )'
      'JOIN MLCOMPLEMENTO C ON ( C.IDENDERECO = UE.IDENDERECO )'
      
        'JOIN MLGRUPOUSUARIO_MLUSUARIO GU ON ( GU.IDUSUARIO = U.IDUSUARIO' +
        ' )')
    Left = 104
    Top = 32
    object qryPesquisaIDUSUARIO: TFDAutoIncField
      DisplayLabel = 'ID'
      FieldName = 'IDUSUARIO'
      Origin = 'IDUSUARIO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryPesquisaNMUSUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'NMUSUARIO'
      Origin = 'NMUSUARIO'
      Size = 50
    end
    object qryPesquisaTELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Origin = 'TELEFONE'
      Size = 30
    end
    object qryPesquisaSYSTEMOP: TStringField
      DisplayLabel = 'Sistema Operacional'
      FieldName = 'SYSTEMOP'
      Origin = 'SYSTEMOP'
      Size = 300
    end
    object qryPesquisaVERSIONOP: TStringField
      DisplayLabel = 'Vers'#227'o do Sistema Operacional'
      FieldName = 'VERSIONOP'
      Origin = 'VERSIONOP'
      Size = 300
    end
    object qryPesquisaSTUSUARIO: TIntegerField
      FieldName = 'STUSUARIO'
      Origin = 'STUSUARIO'
    end
    object qryPesquisaDTUPDATE: TSQLTimeStampField
      DisplayLabel = #218'ltima Atualiza'#231#227'o'
      FieldName = 'DTUPDATE'
      Origin = 'DTUPDATE'
    end
    object qryPesquisaFLCADEIRANTE_STR: TStringField
      DisplayLabel = 'Acessibilidade'
      FieldName = 'FLCADEIRANTE_STR'
      Origin = 'FLCADEIRANTE_STR'
      ReadOnly = True
      Required = True
      Size = 3
    end
    object qryPesquisaUUIDUSUARIO: TGuidField
      DisplayLabel = 'UUID'
      FieldName = 'UUIDUSUARIO'
      Origin = 'UUIDUSUARIO'
      Size = 38
    end
    object qryPesquisaFLCADEIRANTE: TIntegerField
      FieldName = 'FLCADEIRANTE'
      Origin = 'FLCADEIRANTE'
    end
    object qryPesquisaNOTIFYWPP_STR: TStringField
      DisplayLabel = 'Notifica'#231#227'o por Whatsapp'
      FieldName = 'NOTIFYWPP_STR'
      Origin = 'NOTIFYWPP_STR'
      ReadOnly = True
      Required = True
      Size = 3
    end
    object qryPesquisaSITUACAO: TStringField
      DisplayLabel = 'Status'
      FieldName = 'SITUACAO'
      Origin = 'SITUACAO'
      Size = 50
    end
    object qryPesquisaNOTIFYWPP: TIntegerField
      FieldName = 'NOTIFYWPP'
      Origin = 'NOTIFYWPP'
    end
    object qryPesquisaDTINC: TSQLTimeStampField
      FieldName = 'DTINC'
      Origin = 'DTINC'
      ReadOnly = True
    end
  end
  object qryAux: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    Left = 32
    Top = 32
  end
  object qryUsuario: TFDQuery
    AfterInsert = qryUsuarioAfterInsert
    CachedUpdates = True
    BeforeApplyUpdates = qryUsuarioBeforeApplyUpdates
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      
        'SELECT U.IDUSUARIO, U.NMUSUARIO, U.TELEFONE, U.SYSTEMOP, U.VERSI' +
        'ONOP, U.STUSUARIO, U.DTUPDATE, '
      
        'U.FLCADEIRANTE , U.NOTIFYWPP, U.UUIDUSUARIO, U.IDPARENTMCM, U.TO' +
        'KEN'
      'FROM MLUSUARIO U WITH(NOLOCK)'
      'WHERE U.IDUSUARIO = :IDUSUARIO')
    Left = 32
    Top = 98
    ParamData = <
      item
        Name = 'IDUSUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryUsuarioIDUSUARIO: TFDAutoIncField
      FieldName = 'IDUSUARIO'
      Origin = 'IDUSUARIO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryUsuarioNMUSUARIO: TStringField
      FieldName = 'NMUSUARIO'
      Origin = 'NMUSUARIO'
      Size = 50
    end
    object qryUsuarioTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'TELEFONE'
      EditMask = '99(99)99999-9999;0;_'
      Size = 30
    end
    object qryUsuarioSYSTEMOP: TStringField
      FieldName = 'SYSTEMOP'
      Origin = 'SYSTEMOP'
      Size = 300
    end
    object qryUsuarioVERSIONOP: TStringField
      FieldName = 'VERSIONOP'
      Origin = 'VERSIONOP'
      Size = 300
    end
    object qryUsuarioSTUSUARIO: TIntegerField
      FieldName = 'STUSUARIO'
      Origin = 'STUSUARIO'
    end
    object qryUsuarioDTUPDATE: TSQLTimeStampField
      FieldName = 'DTUPDATE'
      Origin = 'DTUPDATE'
    end
    object qryUsuarioFLCADEIRANTE: TIntegerField
      FieldName = 'FLCADEIRANTE'
      Origin = 'FLCADEIRANTE'
      Required = True
    end
    object qryUsuarioNOTIFYWPP: TIntegerField
      FieldName = 'NOTIFYWPP'
      Origin = 'NOTIFYWPP'
    end
    object qryUsuarioUUIDUSUARIO: TGuidField
      FieldName = 'UUIDUSUARIO'
      Origin = 'UUIDUSUARIO'
      Size = 38
    end
    object qryUsuarioIDPARENTMCM: TIntegerField
      FieldName = 'IDPARENTMCM'
      Origin = 'IDPARENTMCM'
    end
    object qryUsuarioTOKEN: TStringField
      FieldName = 'TOKEN'
      Origin = 'TOKEN'
      Size = 300
    end
  end
  object qrylstSimNao: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    SQL.Strings = (
      'SELECT 0 ID,'#39'NAO'#39' NOME'
      'UNION'
      'SELECT 1 ID,'#39'SIM'#39' NOME')
    Left = 376
    Top = 48
    object qrylstSimNaoID: TIntegerField
      FieldName = 'ID'
      Origin = 'ID'
      ReadOnly = True
      Required = True
    end
    object qrylstSimNaoNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      ReadOnly = True
      Required = True
      Size = 3
    end
  end
  object qrylsStatusUsuario: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    SQL.Strings = (
      'SELECT * FROM MLSTUSUARIO WITH(NOLOCK)')
    Left = 376
    Top = 120
    object qrylsStatusUsuarioIDSTUSUARIO: TIntegerField
      FieldName = 'IDSTUSUARIO'
      Origin = 'IDSTUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qrylsStatusUsuarioNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 50
    end
  end
  object qryMCM: TFDQuery
    AfterInsert = qryMCMAfterInsert
    AfterScroll = qryMCMAfterScroll
    CachedUpdates = True
    BeforeApplyUpdates = qryMCMBeforeApplyUpdates
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    UpdateObject = fduMCM
    SQL.Strings = (
      
        'SELECT MCM.IDMCM,MCM.DSMCM, MCM.APROVACAOAUTOMATICA,MCM.IP, UE.I' +
        'DENDERECO , '
      'E.IDCIDADE,E.LOGRADOURO,E.NUMERO,E.COMPLEMENTO,E.BAIRRO,E.CEP,'
      'ISNULL(GU.FLUSERADM,0) FLUSERADM, '
      
        'CASE ISNULL(GU.FLUSERADM,0) WHEN 0 THEN '#39'NAO'#39' ELSE '#39'SIM'#39' END FLU' +
        'SERADM_STR,'
      'ST.NOME,'
      'GU.IDGRUPOUSUARIO, GU.STUSUARIO, GU.UUIDUSUARIOMCM, U.IDUSUARIO'
      '                    FROM MLGRUPOUSUARIO_MLUSUARIO GU '
      #9#9#9#9#9'JOIN MLUSUARIO U ON ( GU.IDUSUARIO = U.IDUSUARIO ) '#9#9#9#9#9
      
        #9#9#9#9#9'JOIN MLSTUSUARIO ST ON ( ISNULL(GU.STUSUARIO,0) = ST.IDSTUS' +
        'UARIO )'
      
        #9#9#9#9#9'JOIN MLGRUPOUSUARIO GRUS ON ( GRUS.IDGRUPOUSUARIO = GU.IDGR' +
        'UPOUSUARIO )'
      
        #9#9#9#9#9'JOIN MLUNIDADELOGICA UL ON ( GRUS.IDUNIDADELOGICA = UL.IDUN' +
        'IDADELOGICA  ) '
      #9#9#9#9#9'JOIN MLMODULE MD ON ( UL.IDMODULE = MD.IDMODULE ) '
      #9#9#9#9#9'JOIN MLMCM MCM ON ( MD.IDMCM = MCM.IDMCM )'
      
        'JOIN MLUSUARIO_MLENDERECO UE ON ( UE.IDUSUARIO = U.IDUSUARIO  AN' +
        'D UE.IDMCM = MCM.IDMCM)'
      
        '                    JOIN MLENDERECO E ON ( UE.IDENDERECO =E.IDEN' +
        'DERECO)'
      'WHERE U.IDUSUARIO = :IDUSUARIO')
    Left = 40
    Top = 186
    ParamData = <
      item
        Name = 'IDUSUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryMCMIDMCM: TFDAutoIncField
      DisplayLabel = 'ID'
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      IdentityInsert = True
    end
    object qryMCMDSMCM: TStringField
      DisplayLabel = 'Modulocker'
      FieldName = 'DSMCM'
      Origin = 'DSMCM'
      ProviderFlags = [pfInWhere]
      Size = 50
    end
    object qryMCMAPROVACAOAUTOMATICA: TIntegerField
      FieldName = 'APROVACAOAUTOMATICA'
      Origin = 'APROVACAOAUTOMATICA'
      ProviderFlags = [pfInWhere]
    end
    object qryMCMIDENDERECO: TIntegerField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
      ProviderFlags = [pfInWhere]
    end
    object qryMCMFLUSERADM: TIntegerField
      DisplayLabel = 'Administrador'
      FieldName = 'FLUSERADM'
      Origin = 'FLUSERADM'
    end
    object qryMCMSTUSUARIO: TIntegerField
      DisplayLabel = 'Status'
      FieldName = 'STUSUARIO'
      Origin = 'STUSUARIO'
    end
    object qryMCMUUIDUSUARIOMCM: TGuidField
      FieldName = 'UUIDUSUARIOMCM'
      Origin = 'UUIDUSUARIOMCM'
      Size = 38
    end
    object qryMCMFLUSERADM_STR: TStringField
      FieldName = 'FLUSERADM_STR'
      Origin = 'FLUSERADM_STR'
      Size = 3
    end
    object qryMCMNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 50
    end
    object qryMCMIDUSUARIO: TFDAutoIncField
      AutoGenerateValue = arNone
      FieldName = 'IDUSUARIO'
      Origin = 'IDUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      ServerAutoIncrement = False
      AutoIncrementSeed = 1
      AutoIncrementStep = 1
      IdentityInsert = True
    end
    object qryMCMIDGRUPOUSUARIO: TIntegerField
      FieldName = 'IDGRUPOUSUARIO'
      Origin = 'IDGRUPOUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object qryMCMIDCIDADE: TIntegerField
      FieldName = 'IDCIDADE'
      Origin = 'IDCIDADE'
    end
    object qryMCMLOGRADOURO: TStringField
      FieldName = 'LOGRADOURO'
      Origin = 'LOGRADOURO'
      Size = 100
    end
    object qryMCMNUMERO: TStringField
      FieldName = 'NUMERO'
      Origin = 'NUMERO'
      Size = 10
    end
    object qryMCMCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Origin = 'COMPLEMENTO'
      Size = 30
    end
    object qryMCMBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Origin = 'BAIRRO'
      Size = 40
    end
    object qryMCMCEP: TStringField
      FieldName = 'CEP'
      Origin = 'CEP'
      FixedChar = True
      Size = 8
    end
    object qryMCMIP: TStringField
      FieldName = 'IP'
      Origin = 'IP'
      Size = 50
    end
  end
  object qryComplemento: TFDQuery
    AfterInsert = qryComplementoAfterInsert
    CachedUpdates = True
    BeforeApplyUpdates = qryComplementoBeforeApplyUpdates
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    UpdateObject = fduComplemento
    SQL.Strings = (
      
        'SELECT DISTINCT C.IDENDERECO,C.ORDEM,C.VLCOMPLEMENTO, C.IDTIPOCO' +
        'MPLEMENTO,C.IDCOMPLEMENTO,T.DSCOMPLEMENTO,  UE.IDMCM'
      'FROM MLCOMPLEMENTO C WITH(NOLOCK)'
      
        'JOIN MLTIPOCOMPLEMENTO T WITH(NOLOCK) ON ( C.IDTIPOCOMPLEMENTO =' +
        ' T.IDTIPOCOMPLEMENTO )'
      
        'JOIN MLUSUARIO_MLENDERECO UE WITH(NOLOCK) ON ( UE.IDENDERECO = C' +
        '.IDENDERECO )'
      'WHERE UE.IDUSUARIO = :IDUSUARIO'
      'ORDER BY ORDEM'
      '')
    Left = 48
    Top = 418
    ParamData = <
      item
        Name = 'IDUSUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryComplementoIDENDERECO: TIntegerField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
      Required = True
    end
    object qryComplementoORDEM: TIntegerField
      FieldName = 'ORDEM'
      Origin = 'ORDEM'
    end
    object qryComplementoVLCOMPLEMENTO: TStringField
      FieldName = 'VLCOMPLEMENTO'
      Origin = 'VLCOMPLEMENTO'
      OnGetText = qryComplementoVLCOMPLEMENTOGetText
      Size = 50
    end
    object qryComplementoIDTIPOCOMPLEMENTO: TIntegerField
      FieldName = 'IDTIPOCOMPLEMENTO'
      Origin = 'IDTIPOCOMPLEMENTO'
      Required = True
    end
    object qryComplementoIDCOMPLEMENTO: TFDAutoIncField
      FieldName = 'IDCOMPLEMENTO'
      Origin = 'IDCOMPLEMENTO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryComplementoDSCOMPLEMENTO: TStringField
      FieldName = 'DSCOMPLEMENTO'
      Origin = 'DSCOMPLEMENTO'
      Size = 30
    end
    object qryComplementoIDMCM: TIntegerField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      Required = True
    end
  end
  object qrylstSimNaoADM: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    SQL.Strings = (
      'SELECT 0 ID,'#39'NAO'#39' NOME'
      'UNION'
      'SELECT 1 ID,'#39'SIM'#39' NOME')
    Left = 368
    Top = 184
    object qrylstSimNaoADMID: TIntegerField
      FieldName = 'ID'
      Origin = 'ID'
      ReadOnly = True
      Required = True
    end
    object qrylstSimNaoADMNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      ReadOnly = True
      Required = True
      Size = 3
    end
  end
  object qrylsStatusMCM: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    SQL.Strings = (
      'SELECT * FROM MLSTUSUARIO WITH(NOLOCK)')
    Left = 376
    Top = 248
    object qrylsStatusMCMIDSTUSUARIO: TIntegerField
      FieldName = 'IDSTUSUARIO'
      Origin = 'IDSTUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qrylsStatusMCMNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 50
    end
  end
  object qryUsuarioAdmAcesso: TFDQuery
    AfterScroll = qryMCMAfterScroll
    CachedUpdates = True
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT *'
      'FROM MLUSUARIOADMACESSO'
      'WHERE IDUSUARIO = :IDUSUARIO  AND IDGRUPOUSUARIO=:IDGRUPOUSUARIO')
    Left = 48
    Top = 250
    ParamData = <
      item
        Name = 'IDUSUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'IDGRUPOUSUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryUsuarioAdmAcessoIDUSUARIOADMACESSO: TFDAutoIncField
      FieldName = 'IDUSUARIOADMACESSO'
      Origin = 'IDUSUARIOADMACESSO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryUsuarioAdmAcessoIDUSUARIO: TIntegerField
      FieldName = 'IDUSUARIO'
      Origin = 'IDUSUARIO'
      Required = True
    end
    object qryUsuarioAdmAcessoIDGRUPOUSUARIO: TIntegerField
      FieldName = 'IDGRUPOUSUARIO'
      Origin = 'IDGRUPOUSUARIO'
      Required = True
    end
    object qryUsuarioAdmAcessoDIASEMANA: TStringField
      FieldName = 'DIASEMANA'
      Origin = 'DIASEMANA'
      Size = 3
    end
    object qryUsuarioAdmAcessoINICIO: TStringField
      FieldName = 'INICIO'
      Origin = 'INICIO'
      Size = 5
    end
    object qryUsuarioAdmAcessoFIM: TStringField
      FieldName = 'FIM'
      Origin = 'FIM'
      Size = 5
    end
  end
  object fduMCM: TFDUpdateSQL
    Connection = DM.FDConnection
    InsertSQL.Strings = (
      'DECLARE @IDENREDECO INT;'
      ''
      
        'INSERT INTO MLGRUPOUSUARIO_MLUSUARIO (IDGRUPOUSUARIO,IDUSUARIO,F' +
        'LUSERADM) VALUES ( :NEW_IDGRUPOUSUARIO, :NEW_IDUSUARIO, :NEW_FLU' +
        'SERADM);'
      ''
      
        'INSERT INTO MLENDERECO (IDCIDADE,LOGRADOURO,NUMERO,COMPLEMENTO,B' +
        'AIRRO,CEP) VALUES(:NEW_IDCIDADE, :NEW_LOGRADOURO, :NEW_NUMERO, :' +
        'NEW_COMPLEMENTO, :NEW_BAIRRO, :NEW_CEP);'
      ''
      'SELECT @IDENREDECO = SCOPE_IDENTITY();'
      ''
      
        'INSERT INTO MLUSUARIO_MLENDERECO (IDENDERECO,IDUSUARIO,IDMCM) VA' +
        'LUES ( @IDENREDECO, :NEW_IDUSUARIO, :NEW_IDMCM);'
      ''
      'IF ( ISNULL(:NEW_FLUSERADM,0) =1 )'
      'BEGIN'
      
        '    IF (NOT (EXISTS( SELECT TOP 1 * FROM MLUSUARIOADMACESSO WITH' +
        '(NOLOCK) WHERE IDUSUARIO=:NEW_IDUSUARIO AND IDGRUPOUSUARIO=:NEW_' +
        'IDGRUPOUSUARIO)))'
      '    BEGIN'
      
        '               INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUP' +
        'OUSUARIO, DIASEMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_' +
        'IDGRUPOUSUARIO, 1, '#39'00:00'#39', '#39'23:59'#39')'
      ''
      
        #9'INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUPOUSUARIO, DIAS' +
        'EMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_IDGRUPOUSUARIO' +
        ', 2, '#39'00:00'#39', '#39'23:59'#39')'
      ''
      
        #9'INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUPOUSUARIO, DIAS' +
        'EMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_IDGRUPOUSUARIO' +
        ', 3, '#39'00:00'#39', '#39'23:59'#39')'
      ''
      
        #9'INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUPOUSUARIO, DIAS' +
        'EMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_IDGRUPOUSUARIO' +
        ', 4, '#39'00:00'#39', '#39'23:59'#39')'
      ''
      
        #9'INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUPOUSUARIO, DIAS' +
        'EMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_IDGRUPOUSUARIO' +
        ', 5, '#39'00:00'#39', '#39'23:59'#39')'
      ''
      
        #9'INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUPOUSUARIO, DIAS' +
        'EMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_IDGRUPOUSUARIO' +
        ', 6, '#39'00:00'#39', '#39'23:59'#39')'
      ''
      
        #9'INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUPOUSUARIO, DIAS' +
        'EMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_IDGRUPOUSUARIO' +
        ', 7, '#39'00:00'#39', '#39'23:59'#39')'
      '    END'
      'END'
      'ELSE'
      'BEGIN'
      
        'DELETE FROM MLUSUARIOADMACESSO WHERE IDUSUARIO =:NEW_IDUSUARIO A' +
        'ND IDGRUPOUSUARIO  = :NEW_IDGRUPOUSUARIO'
      'END')
    ModifySQL.Strings = (
      
        'UPDATE MLGRUPOUSUARIO_MLUSUARIO SET FLUSERADM =:NEW_FLUSERADM , ' +
        'STUSUARIO =:NEW_STUSUARIO'
      'WHERE UUIDUSUARIOMCM =:OLD_UUIDUSUARIOMCM;'
      ''
      'IF ( ISNULL(:NEW_FLUSERADM,0) =1 )'
      'BEGIN'
      
        '    IF (NOT (EXISTS( SELECT TOP 1 * FROM MLUSUARIOADMACESSO WITH' +
        '(NOLOCK) WHERE IDUSUARIO=:NEW_IDUSUARIO AND IDGRUPOUSUARIO=:NEW_' +
        'IDGRUPOUSUARIO)))'
      '    BEGIN'
      
        '               INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUP' +
        'OUSUARIO, DIASEMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_' +
        'IDGRUPOUSUARIO, 1, '#39'00:00'#39', '#39'23:59'#39')'
      ''
      
        #9'INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUPOUSUARIO, DIAS' +
        'EMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_IDGRUPOUSUARIO' +
        ', 2, '#39'00:00'#39', '#39'23:59'#39')'
      ''
      
        #9'INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUPOUSUARIO, DIAS' +
        'EMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_IDGRUPOUSUARIO' +
        ', 3, '#39'00:00'#39', '#39'23:59'#39')'
      ''
      
        #9'INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUPOUSUARIO, DIAS' +
        'EMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_IDGRUPOUSUARIO' +
        ', 4, '#39'00:00'#39', '#39'23:59'#39')'
      ''
      
        #9'INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUPOUSUARIO, DIAS' +
        'EMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_IDGRUPOUSUARIO' +
        ', 5, '#39'00:00'#39', '#39'23:59'#39')'
      ''
      
        #9'INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUPOUSUARIO, DIAS' +
        'EMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_IDGRUPOUSUARIO' +
        ', 6, '#39'00:00'#39', '#39'23:59'#39')'
      ''
      
        #9'INSERT INTO MLUSUARIOADMACESSO (IDUSUARIO, IDGRUPOUSUARIO, DIAS' +
        'EMANA, INICIO, FIM) VALUES (:NEW_IDUSUARIO,  :NEW_IDGRUPOUSUARIO' +
        ', 7, '#39'00:00'#39', '#39'23:59'#39')'
      '    END'
      'END'
      'ELSE'
      'BEGIN'
      
        'DELETE FROM MLUSUARIOADMACESSO WHERE IDUSUARIO =:NEW_IDUSUARIO A' +
        'ND IDGRUPOUSUARIO  = :NEW_IDGRUPOUSUARIO'
      'END')
    Left = 112
    Top = 184
  end
  object fduComplemento: TFDUpdateSQL
    Connection = DM.FDConnection
    InsertSQL.Strings = (
      
        'INSERT INTO MLCOMPLEMENTO (IDENDERECO, IDTIPOCOMPLEMENTO, VLCOMP' +
        'LEMENTO, ORDEM) VALUES( :NEW_IDENDERECO, :NEW_IDTIPOCOMPLEMENTO,' +
        ' :NEW_VLCOMPLEMENTO, :NEW_ORDEM)')
    ModifySQL.Strings = (
      'UPDATE MLCOMPLEMENTO SET VLCOMPLEMENTO =:NEW_VLCOMPLEMENTO'
      'WHERE IDCOMPLEMENTO =:NEW_IDCOMPLEMENTO;')
    Left = 136
    Top = 416
  end
  object qrylsMCM: TFDQuery
    AfterScroll = qrylsMCMAfterScroll
    CachedUpdates = True
    Connection = DM.FDConnection
    SQL.Strings = (
      'SELECT MCM.*, GRUS.IDGRUPOUSUARIO, E.*'
      'FROM MLMCM MCM '
      'JOIN MLENDERECO E ON MCM.IDENDERECO =E.IDENDERECO'
      'JOIN MLMODULE MD ON ( MD.IDMCM = MCM.IDMCM )'
      'JOIN MLUNIDADELOGICA UL ON ( UL.IDMODULE = MD.IDMODULE )'
      
        'JOIN MLGRUPOUSUARIO GRUS ON ( GRUS.IDUNIDADELOGICA = UL.IDUNIDAD' +
        'ELOGICA )'
      'WHERE MCM.IP IS NOT NULL AND MCM.STMCM = 0'
      'ORDER BY MCM.DSMCM'#9)
    Left = 376
    Top = 312
    object qrylsMCMIDMCM: TFDAutoIncField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qrylsMCMIDENDERECO: TIntegerField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
    end
    object qrylsMCMIDTEMPLATEBOX: TIntegerField
      FieldName = 'IDTEMPLATEBOX'
      Origin = 'IDTEMPLATEBOX'
    end
    object qrylsMCMIDMODELOMCM: TIntegerField
      FieldName = 'IDMODELOMCM'
      Origin = 'IDMODELOMCM'
    end
    object qrylsMCMSNMCM: TStringField
      FieldName = 'SNMCM'
      Origin = 'SNMCM'
      Size = 32
    end
    object qrylsMCMDHINSTALACAO: TSQLTimeStampField
      FieldName = 'DHINSTALACAO'
      Origin = 'DHINSTALACAO'
    end
    object qrylsMCMDHATIVACAO: TSQLTimeStampField
      FieldName = 'DHATIVACAO'
      Origin = 'DHATIVACAO'
    end
    object qrylsMCMDHDESINSTALACAO: TSQLTimeStampField
      FieldName = 'DHDESINSTALACAO'
      Origin = 'DHDESINSTALACAO'
    end
    object qrylsMCMUID: TStringField
      FieldName = 'UID'
      Origin = 'UID'
      Size = 32
    end
    object qrylsMCMSEED: TStringField
      FieldName = 'SEED'
      Origin = 'SEED'
      Size = 32
    end
    object qrylsMCMDSMCM: TStringField
      FieldName = 'DSMCM'
      Origin = 'DSMCM'
      Size = 50
    end
    object qrylsMCMOBS: TStringField
      FieldName = 'OBS'
      Origin = 'OBS'
      Size = 200
    end
    object qrylsMCMCONNID: TStringField
      FieldName = 'CONNID'
      Origin = 'CONNID'
      Size = 32
    end
    object qrylsMCMLAT: TFloatField
      FieldName = 'LAT'
      Origin = 'LAT'
    end
    object qrylsMCMLON: TFloatField
      FieldName = 'LON'
      Origin = 'LON'
    end
    object qrylsMCMIP: TStringField
      FieldName = 'IP'
      Origin = 'IP'
      Size = 50
    end
    object qrylsMCMSTMCM: TIntegerField
      FieldName = 'STMCM'
      Origin = 'STMCM'
    end
    object qrylsMCMENABLEOFFLINEPICKUP: TIntegerField
      FieldName = 'ENABLEOFFLINEPICKUP'
      Origin = 'ENABLEOFFLINEPICKUP'
    end
    object qrylsMCMIDINSTALL: TIntegerField
      FieldName = 'IDINSTALL'
      Origin = 'IDINSTALL'
    end
    object qrylsMCMCAHTAVALIDITYMIN: TIntegerField
      FieldName = 'CAHTAVALIDITYMIN'
      Origin = 'CAHTAVALIDITYMIN'
    end
    object qrylsMCMUUIDMCM: TGuidField
      FieldName = 'UUIDMCM'
      Origin = 'UUIDMCM'
      Size = 38
    end
    object qrylsMCMAPROVACAOAUTOMATICA: TIntegerField
      FieldName = 'APROVACAOAUTOMATICA'
      Origin = 'APROVACAOAUTOMATICA'
    end
    object qrylsMCMIDPARCEIRO: TIntegerField
      FieldName = 'IDPARCEIRO'
      Origin = 'IDPARCEIRO'
    end
    object qrylsMCMIDMODALIDADE: TIntegerField
      FieldName = 'IDMODALIDADE'
      Origin = 'IDMODALIDADE'
    end
    object qrylsMCMIDTIPOCONTRATO: TIntegerField
      FieldName = 'IDTIPOCONTRATO'
      Origin = 'IDTIPOCONTRATO'
    end
    object qrylsMCMIDTIPOPORTARIA: TIntegerField
      FieldName = 'IDTIPOPORTARIA'
      Origin = 'IDTIPOPORTARIA'
    end
    object qrylsMCMISUPGRADED: TIntegerField
      FieldName = 'ISUPGRADED'
      Origin = 'ISUPGRADED'
    end
    object qrylsMCMETIQUETAMCM: TStringField
      FieldName = 'ETIQUETAMCM'
      Origin = 'ETIQUETAMCM'
      Size = 50
    end
    object qrylsMCMIDGRUPOUSUARIO: TFDAutoIncField
      FieldName = 'IDGRUPOUSUARIO'
      Origin = 'IDGRUPOUSUARIO'
      ReadOnly = True
    end
    object qrylsMCMIDCIDADE: TIntegerField
      FieldName = 'IDCIDADE'
      Origin = 'IDCIDADE'
      Required = True
    end
    object qrylsMCMLOGRADOURO: TStringField
      FieldName = 'LOGRADOURO'
      Origin = 'LOGRADOURO'
      Size = 100
    end
    object qrylsMCMNUMERO: TStringField
      FieldName = 'NUMERO'
      Origin = 'NUMERO'
      Size = 10
    end
    object qrylsMCMCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Origin = 'COMPLEMENTO'
      Size = 30
    end
    object qrylsMCMBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Origin = 'BAIRRO'
      Size = 40
    end
    object qrylsMCMCEP: TStringField
      FieldName = 'CEP'
      Origin = 'CEP'
      FixedChar = True
      Size = 8
    end
  end
  object qrylsComplementoMCM: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    SQL.Strings = (
      'SELECT TC.IDTIPOCOMPLEMENTO, TC.ORDEM, M.IDMCM,T.DSCOMPLEMENTO'
      '  FROM MLMCM M WITH(NOLOCK)'
      
        '  JOIN MLMCM_MLTIPOCOMPLEMENTO TC WITH(NOLOCK) ON M.IDMCM = TC.I' +
        'DMCM  '
      
        '  JOIN MLTIPOCOMPLEMENTO T WITH(NOLOCK) ON ( TC.IDTIPOCOMPLEMENT' +
        'O = T.IDTIPOCOMPLEMENTO )'
      '  WHERE M.IDMCM =:IDMCM'
      '  ORDER BY TC.ORDEM;')
    Left = 376
    Top = 376
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qrylsComplementoMCMIDTIPOCOMPLEMENTO: TIntegerField
      FieldName = 'IDTIPOCOMPLEMENTO'
      Origin = 'IDTIPOCOMPLEMENTO'
      Required = True
    end
    object qrylsComplementoMCMORDEM: TIntegerField
      FieldName = 'ORDEM'
      Origin = 'ORDEM'
    end
    object qrylsComplementoMCMIDMCM: TFDAutoIncField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qrylsComplementoMCMDSCOMPLEMENTO: TStringField
      FieldName = 'DSCOMPLEMENTO'
      Origin = 'DSCOMPLEMENTO'
      Size = 30
    end
  end
  object qrylsComplementoPadrao: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    SQL.Strings = (
      'SELECT CP.VLCOMPLEMENTO, CP.IDTIPOCOMPLEMENTO'
      '  FROM MLMCM_COMPLEMENTOPADRAO CP WITH(NOLOCK)'
      
        '  WHERE CP.IDENDERECO =:IDENDERECO AND CP.IDTIPOCOMPLEMENTO = :I' +
        'DTIPOCOMPLEMENTO'
      '  ORDER BY CP.VLCOMPLEMENTO;')
    Left = 376
    Top = 432
    ParamData = <
      item
        Name = 'IDENDERECO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'IDTIPOCOMPLEMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qrylsComplementoPadraoVLCOMPLEMENTO: TStringField
      FieldName = 'VLCOMPLEMENTO'
      Origin = 'VLCOMPLEMENTO'
      Size = 50
    end
    object qrylsComplementoPadraoIDTIPOCOMPLEMENTO: TIntegerField
      FieldName = 'IDTIPOCOMPLEMENTO'
      Origin = 'IDTIPOCOMPLEMENTO'
      Required = True
    end
  end
  object qryUsuarioEndereco: TFDQuery
    AfterScroll = qryUsuarioEnderecoAfterScroll
    CachedUpdates = True
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT *'
      'FROM MLUSUARIO_MLENDERECO WITH(NOLOCK)'
      'WHERE IDUSUARIO =:IDUSUARIO AND IDMCM=:IDMCM')
    Left = 48
    Top = 306
    ParamData = <
      item
        Name = 'IDUSUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryUsuarioEnderecoIDENDERECO: TIntegerField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryUsuarioEnderecoIDUSUARIO: TIntegerField
      FieldName = 'IDUSUARIO'
      Origin = 'IDUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryUsuarioEnderecoIDMCM: TIntegerField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
end
