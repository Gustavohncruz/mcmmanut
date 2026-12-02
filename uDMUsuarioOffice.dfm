object DMUsuarioOffice: TDMUsuarioOffice
  OldCreateOrder = False
  Height = 446
  Width = 655
  object qryAux: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    Left = 32
    Top = 32
  end
  object qryPesquisa: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    SQL.Strings = (
      
        'SELECT U.IDUSUARIO, U.NOME, U.TELEFONE, U.LOGIN, U.SENHA, ISNULL' +
        '(U.UPDATEPSW,0) UPDATEPSW, U.IDGRUPOUSUARIO, GU.DSGRUPO'
      'FROM MLUSUARIOOFFICE U WITH(NOLOCK)'
      
        'JOIN MLGRUPOUSUARIOBACKOFFICE GU WITH(NOLOCK) ON U.IDGRUPOUSUARI' +
        'O = GU.IDGRUPOUSUARIO')
    Left = 104
    Top = 32
    object qryPesquisaIDUSUARIO: TFDAutoIncField
      DisplayLabel = 'ID'
      FieldName = 'IDUSUARIO'
      Origin = 'IDUSUARIO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryPesquisaNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 50
    end
    object qryPesquisaTELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Origin = 'TELEFONE'
      Size = 30
    end
    object qryPesquisaLOGIN: TStringField
      DisplayLabel = 'Login'
      FieldName = 'LOGIN'
      Origin = 'LOGIN'
      Size = 50
    end
    object qryPesquisaSENHA: TStringField
      DisplayLabel = 'Senha'
      FieldName = 'SENHA'
      Origin = 'SENHA'
      Size = 150
    end
    object qryPesquisaUPDATEPSW: TIntegerField
      FieldName = 'UPDATEPSW'
      Origin = 'UPDATEPSW'
      ReadOnly = True
      Required = True
    end
    object qryPesquisaIDGRUPOUSUARIO: TIntegerField
      FieldName = 'IDGRUPOUSUARIO'
      Origin = 'IDGRUPOUSUARIO'
      Required = True
    end
    object qryPesquisaDSGRUPO: TStringField
      DisplayLabel = 'Grupo'
      FieldName = 'DSGRUPO'
      Origin = 'DSGRUPO'
      Size = 50
    end
  end
  object qryUsuario: TFDQuery
    AfterInsert = qryUsuarioAfterInsert
    CachedUpdates = True
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      
        'SELECT U.IDUSUARIO, U.NOME, U.TELEFONE, U.LOGIN, U.SENHA, U.UPDA' +
        'TEPSW, U.IDGRUPOUSUARIO'
      'FROM MLUSUARIOOFFICE U WITH(NOLOCK)'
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
    object qryUsuarioNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 50
    end
    object qryUsuarioTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'TELEFONE'
      EditMask = '99(99)99999-9999;0;_'
      Size = 30
    end
    object qryUsuarioLOGIN: TStringField
      FieldName = 'LOGIN'
      Origin = 'LOGIN'
      Size = 50
    end
    object qryUsuarioSENHA: TStringField
      FieldName = 'SENHA'
      Origin = 'SENHA'
      Size = 150
    end
    object qryUsuarioUPDATEPSW: TIntegerField
      FieldName = 'UPDATEPSW'
      Origin = 'UPDATEPSW'
    end
    object qryUsuarioIDGRUPOUSUARIO: TIntegerField
      FieldName = 'IDGRUPOUSUARIO'
      Origin = 'IDGRUPOUSUARIO'
      Required = True
    end
  end
  object qrylstSimNao: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    SQL.Strings = (
      'SELECT 0 ID,'#39'SIM'#39' NOME'
      'UNION'
      'SELECT 1 ID,'#39'NAO'#39' NOME')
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
  object qryGrupoUsuario: TFDQuery
    AfterInsert = qryGrupoUsuarioAfterInsert
    BeforePost = qryGrupoUsuarioBeforePost
    AfterPost = qryGrupoUsuarioAfterPost
    AfterScroll = qryGrupoUsuarioAfterScroll
    CachedUpdates = True
    BeforeApplyUpdates = qryGrupoUsuarioBeforeApplyUpdates
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    UpdateObject = fduGrupoUsuario
    SQL.Strings = (
      
        'SELECT GU.*, GUU.IDUSUARIO, ISNULL(GUU.STUSUARIO,0) STUSUARIO,IS' +
        'NULL(GUU.FLUSERADM,0)  FLUSERADM, CASE ISNULL(GUU.FLUSERADM,0) W' +
        'HEN 0 THEN '#39'NAO'#39' ELSE '#39'SIM'#39' END FLUSERADM_STR,ST.NOME'
      'FROM MLGRUPOUSUARIOBACKOFFICE_MLUSUARIOOFFICE GUU WITH(NOLOCK)'
      
        'JOIN MLGRUPOUSUARIOBACKOFFICE GU WITH(NOLOCK) ON GUU.IDGRUPOUSUA' +
        'RIO = GU.IDGRUPOUSUARIO'
      
        'JOIN MLSTUSUARIO ST ON ( ISNULL(GUU.STUSUARIO,0) = ST.IDSTUSUARI' +
        'O )'
      'WHERE GUU.IDUSUARIO = :IDUSUARIO')
    Left = 32
    Top = 170
    ParamData = <
      item
        Name = 'IDUSUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryGrupoUsuarioIDGRUPOUSUARIO: TFDAutoIncField
      AutoGenerateValue = arNone
      FieldName = 'IDGRUPOUSUARIO'
      Origin = 'IDGRUPOUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere]
      ServerAutoIncrement = False
      AutoIncrementSeed = 1
      AutoIncrementStep = 1
      IdentityInsert = True
    end
    object qryGrupoUsuarioIDPERMISSAOACESSO: TIntegerField
      FieldName = 'IDPERMISSAOACESSO'
      Origin = 'IDPERMISSAOACESSO'
    end
    object qryGrupoUsuarioDSGRUPO: TStringField
      FieldName = 'DSGRUPO'
      Origin = 'DSGRUPO'
      Size = 50
    end
    object qryGrupoUsuarioIDUNIDADELOGICA: TIntegerField
      FieldName = 'IDUNIDADELOGICA'
      Origin = 'IDUNIDADELOGICA'
    end
    object qryGrupoUsuarioIDUSUARIO: TIntegerField
      FieldName = 'IDUSUARIO'
      Origin = 'IDUSUARIO'
    end
    object qryGrupoUsuarioSTUSUARIO: TIntegerField
      FieldName = 'STUSUARIO'
      Origin = 'STUSUARIO'
    end
    object qryGrupoUsuarioFLUSERADM: TIntegerField
      FieldName = 'FLUSERADM'
      Origin = 'FLUSERADM'
    end
    object qryGrupoUsuarioFLUSERADM_STR: TStringField
      FieldName = 'FLUSERADM_STR'
      Origin = 'FLUSERADM_STR'
      Size = 3
    end
    object qryGrupoUsuarioNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 50
    end
  end
  object qryMCM: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT M.*'
      'FROM MLMCM M WITH(NOLOCK)'
      'JOIN MLMODULE MO WITH(NOLOCK) ON M.IDMCM = MO.IDMCM'
      
        'JOIN MLUNIDADELOGICA UL WITH(NOLOCK) ON MO.IDMODULE = UL.IDMODUL' +
        'E'
      'WHERE UL.IDUNIDADELOGICA= :IDUNIDADELOGICA')
    Left = 32
    Top = 234
    ParamData = <
      item
        Name = 'IDUNIDADELOGICA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryMCMIDMCM: TFDAutoIncField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryMCMIDENDERECO: TIntegerField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
    end
    object qryMCMIDTEMPLATEBOX: TIntegerField
      FieldName = 'IDTEMPLATEBOX'
      Origin = 'IDTEMPLATEBOX'
    end
    object qryMCMIDMODELOMCM: TIntegerField
      FieldName = 'IDMODELOMCM'
      Origin = 'IDMODELOMCM'
    end
    object qryMCMSNMCM: TStringField
      FieldName = 'SNMCM'
      Origin = 'SNMCM'
      Size = 32
    end
    object qryMCMDHINSTALACAO: TSQLTimeStampField
      FieldName = 'DHINSTALACAO'
      Origin = 'DHINSTALACAO'
    end
    object qryMCMDHATIVACAO: TSQLTimeStampField
      FieldName = 'DHATIVACAO'
      Origin = 'DHATIVACAO'
    end
    object qryMCMDHDESINSTALACAO: TSQLTimeStampField
      FieldName = 'DHDESINSTALACAO'
      Origin = 'DHDESINSTALACAO'
    end
    object qryMCMUID: TStringField
      FieldName = 'UID'
      Origin = 'UID'
      Size = 32
    end
    object qryMCMSEED: TStringField
      FieldName = 'SEED'
      Origin = 'SEED'
      Size = 32
    end
    object qryMCMDSMCM: TStringField
      FieldName = 'DSMCM'
      Origin = 'DSMCM'
      Size = 50
    end
    object qryMCMOBS: TStringField
      FieldName = 'OBS'
      Origin = 'OBS'
      Size = 200
    end
    object qryMCMCONNID: TStringField
      FieldName = 'CONNID'
      Origin = 'CONNID'
      Size = 32
    end
    object qryMCMLAT: TFloatField
      FieldName = 'LAT'
      Origin = 'LAT'
    end
    object qryMCMLON: TFloatField
      FieldName = 'LON'
      Origin = 'LON'
    end
    object qryMCMIP: TStringField
      FieldName = 'IP'
      Origin = 'IP'
      Size = 50
    end
    object qryMCMSTMCM: TIntegerField
      FieldName = 'STMCM'
      Origin = 'STMCM'
    end
    object qryMCMENABLEOFFLINEPICKUP: TIntegerField
      FieldName = 'ENABLEOFFLINEPICKUP'
      Origin = 'ENABLEOFFLINEPICKUP'
    end
    object qryMCMIDINSTALL: TIntegerField
      FieldName = 'IDINSTALL'
      Origin = 'IDINSTALL'
    end
    object qryMCMCAHTAVALIDITYMIN: TIntegerField
      FieldName = 'CAHTAVALIDITYMIN'
      Origin = 'CAHTAVALIDITYMIN'
    end
    object qryMCMUUIDMCM: TGuidField
      FieldName = 'UUIDMCM'
      Origin = 'UUIDMCM'
      Size = 38
    end
    object qryMCMAPROVACAOAUTOMATICA: TIntegerField
      FieldName = 'APROVACAOAUTOMATICA'
      Origin = 'APROVACAOAUTOMATICA'
    end
    object qryMCMIDPARCEIRO: TIntegerField
      FieldName = 'IDPARCEIRO'
      Origin = 'IDPARCEIRO'
    end
    object qryMCMIDMODALIDADE: TIntegerField
      FieldName = 'IDMODALIDADE'
      Origin = 'IDMODALIDADE'
    end
    object qryMCMIDTIPOCONTRATO: TIntegerField
      FieldName = 'IDTIPOCONTRATO'
      Origin = 'IDTIPOCONTRATO'
    end
    object qryMCMIDTIPOPORTARIA: TIntegerField
      FieldName = 'IDTIPOPORTARIA'
      Origin = 'IDTIPOPORTARIA'
    end
    object qryMCMISUPGRADED: TIntegerField
      FieldName = 'ISUPGRADED'
      Origin = 'ISUPGRADED'
    end
    object qryMCMETIQUETAMCM: TStringField
      FieldName = 'ETIQUETAMCM'
      Origin = 'ETIQUETAMCM'
      Size = 50
    end
  end
  object qrylstSimNaoADM: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    SQL.Strings = (
      'SELECT 0 ID,'#39'NAO'#39' NOME'
      'UNION'
      'SELECT 1 ID,'#39'SIM'#39' NOME')
    Left = 376
    Top = 120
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
  object qrylsStatusUsuario: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    SQL.Strings = (
      'SELECT * FROM MLSTUSUARIO WITH(NOLOCK)')
    Left = 384
    Top = 200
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
  object qrylstGrupoUsuario: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT GU.*'
      'FROM MLGRUPOUSUARIOBACKOFFICE GU WITH(NOLOCK)'
      'ORDER BY DSGRUPO')
    Left = 392
    Top = 282
    object qrylstGrupoUsuarioIDGRUPOUSUARIO: TFDAutoIncField
      FieldName = 'IDGRUPOUSUARIO'
      Origin = 'IDGRUPOUSUARIO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qrylstGrupoUsuarioIDPERMISSAOACESSO: TIntegerField
      FieldName = 'IDPERMISSAOACESSO'
      Origin = 'IDPERMISSAOACESSO'
      Required = True
    end
    object qrylstGrupoUsuarioDSGRUPO: TStringField
      FieldName = 'DSGRUPO'
      Origin = 'DSGRUPO'
      Size = 50
    end
    object qrylstGrupoUsuarioIDUNIDADELOGICA: TIntegerField
      FieldName = 'IDUNIDADELOGICA'
      Origin = 'IDUNIDADELOGICA'
    end
  end
  object fduGrupoUsuario: TFDUpdateSQL
    Connection = DM.FDConnection
    InsertSQL.Strings = (
      
        'INSERT INTO MLGRUPOUSUARIOBACKOFFICE_MLUSUARIOOFFICE (IDGRUPOUSU' +
        'ARIO,IDUSUARIO,FLUSERADM,STUSUARIO) VALUES ( :NEW_IDGRUPOUSUARIO' +
        ', :NEW_IDUSUARIO, :NEW_FLUSERADM, :NEW_STUSUARIO);')
    ModifySQL.Strings = (
      
        'IF ( ISNULL(:NEW_IDGRUPOUSUARIO,0) <> ISNULL(:OLD_IDGRUPOUSUARIO' +
        ',0) )'
      'BEGIN'
      
        '      UPDATE MLGRUPOUSUARIOBACKOFFICE_MLUSUARIOOFFICE SET IDGRUP' +
        'OUSUARIO=:NEW_IDGRUPOUSUARIO, FLUSERADM=:NEW_FLUSERADM, STUSUARI' +
        'O =:NEW_STUSUARIO'
      
        '      WHERE  IDGRUPOUSUARIO=:OLD_IDGRUPOUSUARIO AND IDUSUARIO = ' +
        ':NEW_IDUSUARIO;'
      'END'
      'ELSE'
      'BEGIN'
      
        '     UPDATE MLGRUPOUSUARIOBACKOFFICE_MLUSUARIOOFFICE SET FLUSERA' +
        'DM=:NEW_FLUSERADM, STUSUARIO =:NEW_STUSUARIO'
      
        '     WHERE  IDGRUPOUSUARIO=:NEW_IDGRUPOUSUARIO AND IDUSUARIO = :' +
        'NEW_IDUSUARIO;'
      'END')
    DeleteSQL.Strings = (
      
        'DELETE FROM MLGRUPOUSUARIOBACKOFFICE_MLUSUARIOOFFICE WHERE IDGRU' +
        'POUSUARIO = :OLD_IDGRUPOUSUARIO AND IDUSUARIO= :OLD_IDUSUARIO;')
    Left = 128
    Top = 168
  end
end
