object DM: TDM
  OldCreateOrder = False
  Height = 885
  Width = 1495
  object FDConnection: TFDConnection
    Params.Strings = (
      'Server=ml-co-dev.catu4ydxfjgu.us-east-1.rds.amazonaws.com'
      'User_Name=admin'
      'Password=cQbrgCtuYc7WTrxjjZa3sU8YkbCTHLa7UEazD32QJ4w'
      'ApplicationName=Enterprise/Architect/Ultimate'
      'Workstation=MB-ENGSW-019501'
      'Database=modulocker_condominios'
      'MARS=yes'
      'ConnectionDef=MSSQL_Demo')
    FetchOptions.AssignedValues = [evMode, evRowsetSize]
    FetchOptions.Mode = fmAll
    FetchOptions.RowsetSize = -1
    ResourceOptions.AssignedValues = [rvCmdExecMode, rvAutoReconnect]
    ResourceOptions.AutoReconnect = True
    UpdateOptions.AssignedValues = [uvRefreshMode, uvAutoCommitUpdates]
    TxOptions.AutoStop = False
    LoginPrompt = False
    AfterConnect = FDConnectionAfterConnect
    Left = 48
    Top = 40
  end
  object qryMCM: TFDQuery
    AfterInsert = qryMCMAfterInsert
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    BeforeApplyUpdates = qryMCMBeforeApplyUpdates
    Connection = FDConnection
    SQL.Strings = (
      'SELECT *'
      'FROM MLMCM WITH(NOLOCK)'
      'WHERE IDMCM = :IDMCM'
      'ORDER BY DSMCM')
    Left = 48
    Top = 240
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryMCMIDMCM: TFDAutoIncField
      FieldName = 'IDMCM'
      ReadOnly = True
    end
    object qryMCMIDENDERECO: TIntegerField
      FieldName = 'IDENDERECO'
    end
    object qryMCMIDMODELOMCM: TIntegerField
      FieldName = 'IDMODELOMCM'
    end
    object qryMCMSNMCM: TStringField
      FieldName = 'SNMCM'
      Size = 32
    end
    object qryMCMDHINSTALACAO: TSQLTimeStampField
      FieldName = 'DHINSTALACAO'
      EditMask = '!99/99/0000;1;_'
    end
    object qryMCMDHATIVACAO: TSQLTimeStampField
      FieldName = 'DHATIVACAO'
      EditMask = '!99/99/0000;1;_'
    end
    object qryMCMDHDESINSTALACAO: TSQLTimeStampField
      FieldName = 'DHDESINSTALACAO'
      EditMask = '!99/99/0000;1;_'
    end
    object qryMCMUID: TStringField
      FieldName = 'UID'
      Size = 32
    end
    object qryMCMSEED: TStringField
      FieldName = 'SEED'
      Size = 32
    end
    object qryMCMDSMCM: TStringField
      FieldName = 'DSMCM'
      Size = 50
    end
    object qryMCMOBS: TStringField
      FieldName = 'OBS'
      Size = 200
    end
    object qryMCMCONNID: TStringField
      FieldName = 'CONNID'
      Size = 32
    end
    object qryMCMLAT: TFloatField
      FieldName = 'LAT'
    end
    object qryMCMLON: TFloatField
      FieldName = 'LON'
    end
    object qryMCMIP: TStringField
      FieldName = 'IP'
      Size = 50
    end
    object qryMCMSTMCM: TIntegerField
      FieldName = 'STMCM'
    end
    object qryMCMIDINSTALL: TIntegerField
      FieldName = 'IDINSTALL'
    end
    object qryMCMCAHTAVALIDITYMIN: TIntegerField
      FieldName = 'CAHTAVALIDITYMIN'
    end
    object qryMCMUUIDMCM: TGuidField
      FieldName = 'UUIDMCM'
      Size = 38
    end
    object qryMCMIDTEMPLATEBOX: TIntegerField
      FieldName = 'IDTEMPLATEBOX'
      Origin = 'IDTEMPLATEBOX'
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
    object qryMCMENABLEOFFLINEPICKUP: TIntegerField
      FieldName = 'ENABLEOFFLINEPICKUP'
      Origin = 'ENABLEOFFLINEPICKUP'
    end
    object qryMCMETIQUETAMCM: TStringField
      FieldName = 'ETIQUETAMCM'
      Origin = 'ETIQUETAMCM'
      Size = 50
    end
    object qryMCMISBROKER_MODULOCKER: TIntegerField
      FieldName = 'ISBROKER_MODULOCKER'
      Origin = 'ISBROKER_MODULOCKER'
    end
    object qryMCMTECNOLOGIACOMUNICACAO: TIntegerField
      FieldName = 'TECNOLOGIACOMUNICACAO'
      Origin = 'TECNOLOGIACOMUNICACAO'
    end
    object qryMCMVERSAOTABLET: TStringField
      FieldName = 'VERSAOTABLET'
      Origin = 'VERSAOTABLET'
      Size = 50
    end
    object qryMCMFLBLOCKCADEIRANTE: TIntegerField
      FieldName = 'FLBLOCKCADEIRANTE'
      Origin = 'FLBLOCKCADEIRANTE'
    end
  end
  object dsMCM: TDataSource
    DataSet = qryMCM
    Left = 104
    Top = 248
  end
  object FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink
    Left = 160
    Top = 40
  end
  object qryModule: TFDQuery
    AfterInsert = qryModuleAfterInsert
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    BeforeApplyUpdates = qryModuleBeforeApplyUpdates
    AfterApplyUpdates = qryModuleAfterApplyUpdates
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      
        'select MD.IDMODULE,MD.IDMCM,MD.NRORDER,MD.DSMODULE,MD.OBS,MD.SNM' +
        'ODULE,MD.IDTEMPLATEBOX,'
      
        '       MD.BRIDGEUID,MD.BRIDGEADDR,MD.STMLMODULE, TP.DSTEMPLATEBO' +
        'X'
      ' from MLMODULE MD WITH(NOLOCK)'
      
        'JOIN MLTEMPLATEBOX TP WITH(NOLOCK) ON ( MD.IDTEMPLATEBOX = TP.ID' +
        'TEMPLATEBOX )'
      'where IDMCM = :IDMCM'
      'order by MD.NRORDER')
    Left = 48
    Top = 304
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = 1063
      end>
    object qryModuleIDMODULE: TFDAutoIncField
      FieldName = 'IDMODULE'
      Origin = 'IDMODULE'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryModuleIDMCM: TIntegerField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      Required = True
    end
    object qryModuleNRORDER: TIntegerField
      FieldName = 'NRORDER'
      Origin = 'NRORDER'
    end
    object qryModuleDSMODULE: TStringField
      FieldName = 'DSMODULE'
      Origin = 'DSMODULE'
      Size = 50
    end
    object qryModuleOBS: TStringField
      FieldName = 'OBS'
      Origin = 'OBS'
      Size = 200
    end
    object qryModuleSNMODULE: TStringField
      FieldName = 'SNMODULE'
      Origin = 'SNMODULE'
      Size = 32
    end
    object qryModuleIDTEMPLATEBOX: TIntegerField
      FieldName = 'IDTEMPLATEBOX'
      Origin = 'IDTEMPLATEBOX'
    end
    object qryModuleBRIDGEUID: TIntegerField
      FieldName = 'BRIDGEUID'
      Origin = 'BRIDGEUID'
    end
    object qryModuleBRIDGEADDR: TIntegerField
      FieldName = 'BRIDGEADDR'
      Origin = 'BRIDGEADDR'
    end
    object qryModuleSTMLMODULE: TIntegerField
      FieldName = 'STMLMODULE'
      Origin = 'STMLMODULE'
    end
    object qryModuleDSTEMPLATEBOX: TStringField
      FieldName = 'DSTEMPLATEBOX'
      Origin = 'DSTEMPLATEBOX'
      ProviderFlags = [pfInWhere]
      Size = 50
    end
  end
  object dsModule: TDataSource
    DataSet = qryModule
    Left = 112
    Top = 312
  end
  object qryUnidadeLogica: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    AfterApplyUpdates = qryUnidadeLogicaAfterApplyUpdates
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT UL.*'
      'FROM MLUNIDADELOGICA UL WITH(NOLOCK)'
      'JOIN MLMODULE md WITH(NOLOCK) ON ( md.IDMODULE = ul.IDMODULE ) '
      'JOIN MLMCM m WITH(NOLOCK) ON ( m.IDMCM = md.IDMCM ) '
      'WHERE m.IDMCM= :IDMCM'
      'ORDER BY UL.IDUNIDADELOGICA')
    Left = 48
    Top = 368
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryUnidadeLogicaIDUNIDADELOGICA: TFDAutoIncField
      FieldName = 'IDUNIDADELOGICA'
      Origin = 'IDUNIDADELOGICA'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryUnidadeLogicaIDMODELONEGOCIO: TIntegerField
      FieldName = 'IDMODELONEGOCIO'
      Origin = 'IDMODELONEGOCIO'
      Required = True
    end
    object qryUnidadeLogicaDHATIVACAO: TSQLTimeStampField
      FieldName = 'DHATIVACAO'
      Origin = 'DHATIVACAO'
    end
    object qryUnidadeLogicaIDMODULE: TIntegerField
      FieldName = 'IDMODULE'
      Origin = 'IDMODULE'
    end
    object qryUnidadeLogicaDSUNIDADE: TStringField
      FieldName = 'DSUNIDADE'
      Origin = 'DSUNIDADE'
      Size = 50
    end
    object qryUnidadeLogicaSTUNIDADELOGICA: TIntegerField
      FieldName = 'STUNIDADELOGICA'
      Origin = 'STUNIDADELOGICA'
    end
  end
  object dsUnidadeLogica: TDataSource
    DataSet = qryUnidadeLogica
    Left = 128
    Top = 368
  end
  object qryBox: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    BeforeApplyUpdates = qryBoxBeforeApplyUpdates
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      
        'SELECT B.IDBOX,B.IDPARAMETRO,B.IDUNIDADELOGICA,B.IDTAMANHOBOX,B.' +
        'SITUACAO,B.DHINSTALACAO,B.DHATIVACAO,B.DHDESINSTALACAO,B.LINHA,'
      
        #9#9'B.COLUNA,B.NUMERO,B.DRIVERBOX,B.CHANNEL,B.IDTEMPLATEBOXDETAIL,' +
        'B.TAG, P.DSPARAMETRO PARAMETRO, T.DESCRICAO TAMANHO, T.LARGURA, ' +
        'T.ALTURA, T.PROFUNDIDADE'
      'FROM MLBOX B WITH(NOLOCK)'
      
        'JOIN MLPARAMETRO P WITH(NOLOCK) ON ( B.IDPARAMETRO = P.IDPARAMET' +
        'RO )'
      
        'JOIN MLTAMANHOBOX T WITH(NOLOCK) ON ( B.IDTAMANHOBOX = T.IDTAMAN' +
        'HOBOX )'
      
        'JOIN MLUNIDADELOGICA UL WITH(NOLOCK) ON (B.IDUNIDADELOGICA = UL.' +
        'IDUNIDADELOGICA)'
      'JOIN MLMODULE M WITH(NOLOCK) ON (UL.IDMODULE = M.IDMODULE)'
      'where M.IDMCM = :IDMCM'
      'ORDER BY B.COLUNA, B.LINHA')
    Left = 48
    Top = 432
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryBoxIDBOX: TFDAutoIncField
      FieldName = 'IDBOX'
      Origin = 'IDBOX'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryBoxIDPARAMETRO: TIntegerField
      FieldName = 'IDPARAMETRO'
      Origin = 'IDPARAMETRO'
    end
    object qryBoxIDUNIDADELOGICA: TIntegerField
      FieldName = 'IDUNIDADELOGICA'
      Origin = 'IDUNIDADELOGICA'
      Required = True
    end
    object qryBoxIDTAMANHOBOX: TIntegerField
      FieldName = 'IDTAMANHOBOX'
      Origin = 'IDTAMANHOBOX'
      Required = True
    end
    object qryBoxSITUACAO: TIntegerField
      FieldName = 'SITUACAO'
      Origin = 'SITUACAO'
    end
    object qryBoxDHINSTALACAO: TSQLTimeStampField
      FieldName = 'DHINSTALACAO'
      Origin = 'DHINSTALACAO'
    end
    object qryBoxDHATIVACAO: TSQLTimeStampField
      FieldName = 'DHATIVACAO'
      Origin = 'DHATIVACAO'
    end
    object qryBoxDHDESINSTALACAO: TSQLTimeStampField
      FieldName = 'DHDESINSTALACAO'
      Origin = 'DHDESINSTALACAO'
    end
    object qryBoxLINHA: TIntegerField
      FieldName = 'LINHA'
      Origin = 'LINHA'
    end
    object qryBoxCOLUNA: TIntegerField
      FieldName = 'COLUNA'
      Origin = 'COLUNA'
    end
    object qryBoxNUMERO: TIntegerField
      FieldName = 'NUMERO'
      Origin = 'NUMERO'
    end
    object qryBoxDRIVERBOX: TIntegerField
      FieldName = 'DRIVERBOX'
      Origin = 'DRIVERBOX'
    end
    object qryBoxCHANNEL: TIntegerField
      FieldName = 'CHANNEL'
      Origin = 'CHANNEL'
    end
    object qryBoxIDTEMPLATEBOXDETAIL: TIntegerField
      FieldName = 'IDTEMPLATEBOXDETAIL'
      Origin = 'IDTEMPLATEBOXDETAIL'
    end
    object qryBoxTAG: TIntegerField
      FieldName = 'TAG'
      Origin = 'TAG'
    end
    object qryBoxPARAMETRO: TStringField
      FieldName = 'PARAMETRO'
      Origin = 'PARAMETRO'
      Size = 50
    end
    object qryBoxTAMANHO: TStringField
      FieldName = 'TAMANHO'
      Origin = 'TAMANHO'
      Size = 50
    end
    object qryBoxLARGURA: TFloatField
      FieldName = 'LARGURA'
      Origin = 'LARGURA'
    end
    object qryBoxALTURA: TFloatField
      FieldName = 'ALTURA'
      Origin = 'ALTURA'
    end
    object qryBoxPROFUNDIDADE: TFloatField
      FieldName = 'PROFUNDIDADE'
      Origin = 'PROFUNDIDADE'
    end
  end
  object dsBox: TDataSource
    DataSet = qryBox
    Left = 112
    Top = 432
  end
  object qryMCMComplemento: TFDQuery
    AfterInsert = qryMCMComplementoAfterInsert
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    BeforeApplyUpdates = qryMCMComplementoBeforeApplyUpdates
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'select M.IDTIPOCOMPLEMENTO, M.IDMCM, M.ORDEM, T.DSCOMPLEMENTO '
      'from MLMCM_MLTIPOCOMPLEMENTO M WITH(NOLOCK)'
      
        'JOIN MLTIPOCOMPLEMENTO T WITH(NOLOCK) On ( M.IDTIPOCOMPLEMENTO =' +
        ' T.IDTIPOCOMPLEMENTO )'
      'WHERE M.IDMCM = :IDMCM'
      'order by ORDEM')
    Left = 368
    Top = 248
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = 1063
      end>
    object qryMCMComplementoIDTIPOCOMPLEMENTO: TIntegerField
      FieldName = 'IDTIPOCOMPLEMENTO'
      Origin = 'IDTIPOCOMPLEMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryMCMComplementoIDMCM: TIntegerField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryMCMComplementoORDEM: TIntegerField
      FieldName = 'ORDEM'
      Origin = 'ORDEM'
    end
    object qryMCMComplementoDSCOMPLEMENTO: TStringField
      FieldName = 'DSCOMPLEMENTO'
      Origin = 'DSCOMPLEMENTO'
      ProviderFlags = []
      Size = 30
    end
  end
  object dsMCMComplemento: TDataSource
    DataSet = qryMCMComplemento
    Left = 488
    Top = 248
  end
  object qryMCMEndereco: TFDQuery
    AfterInsert = qryMCMEnderecoAfterInsert
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    AfterApplyUpdates = qryMCMEnderecoAfterApplyUpdates
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'select * '
      'from MLENDERECO WITH(NOLOCK)'
      'where IDENDERECO = :IDENDERECO')
    Left = 184
    Top = 248
    ParamData = <
      item
        Name = 'IDENDERECO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2329
      end>
    object qryMCMEnderecoIDENDERECO: TFDAutoIncField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryMCMEnderecoIDCIDADE: TIntegerField
      FieldName = 'IDCIDADE'
      Origin = 'IDCIDADE'
      Required = True
    end
    object qryMCMEnderecoLOGRADOURO: TStringField
      FieldName = 'LOGRADOURO'
      Origin = 'LOGRADOURO'
      Size = 100
    end
    object qryMCMEnderecoNUMERO: TStringField
      FieldName = 'NUMERO'
      Origin = 'NUMERO'
      Size = 10
    end
    object qryMCMEnderecoCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Origin = 'COMPLEMENTO'
      Size = 30
    end
    object qryMCMEnderecoBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Origin = 'BAIRRO'
      Size = 40
    end
    object qryMCMEnderecoCEP: TStringField
      FieldName = 'CEP'
      Origin = 'CEP'
      FixedChar = True
      Size = 8
    end
  end
  object dsMCMEndereco: TDataSource
    DataSet = qryMCMEndereco
    Left = 280
    Top = 248
  end
  object qryGrupo: TFDQuery
    AfterInsert = qryGrupoAfterInsert
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    BeforeApplyUpdates = qryGrupoBeforeApplyUpdates
    AfterApplyUpdates = qryGrupoAfterApplyUpdates
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT G.* '
      'from MLGRUPOUSUARIO G WITH(NOLOCK)'
      
        'JOIN MLUNIDADELOGICA UL WITH(NOLOCK) ON ( UL.IDUNIDADELOGICA = G' +
        '.IDUNIDADELOGICA )'
      'JOIN MLMODULE MD WITH(NOLOCK) ON ( MD.IDMODULE = UL.IDMODULE )'
      'WHERE MD.IDMCM = :IDMCM')
    Left = 32
    Top = 496
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = 1063
      end>
    object qryGrupoIDGRUPOUSUARIO: TFDAutoIncField
      FieldName = 'IDGRUPOUSUARIO'
      Origin = 'IDGRUPOUSUARIO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryGrupoIDOWNER: TIntegerField
      FieldName = 'IDOWNER'
      Origin = 'IDOWNER'
      Required = True
    end
    object qryGrupoDSGRUPOUSUARIO: TStringField
      FieldName = 'DSGRUPOUSUARIO'
      Origin = 'DSGRUPOUSUARIO'
      Size = 50
    end
    object qryGrupoIDUNIDADELOGICA: TIntegerField
      FieldName = 'IDUNIDADELOGICA'
      Origin = 'IDUNIDADELOGICA'
    end
  end
  object dsGrupo: TDataSource
    DataSet = qryGrupo
    Left = 80
    Top = 496
  end
  object qryUsuario: TFDQuery
    AfterInsert = qryUsuarioAfterInsert
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      
        'SELECT U.*, GU.STUSUARIO GRUPO_STUSUARIO, ST.NOME STATUSUSUARIO,' +
        'UE.IDENDERECO '
      'FROM MLUSUARIO U WITH(NOLOCK)'
      
        'JOIN MLGRUPOUSUARIO_MLUSUARIO GU WITH(NOLOCK) ON ( GU.IDUSUARIO ' +
        '= U.IDUSUARIO )'
      
        'JOIN MLGRUPOUSUARIO G WITH(NOLOCK) ON ( G.IDGRUPOUSUARIO = GU.ID' +
        'GRUPOUSUARIO )'
      
        'JOIN MLUNIDADELOGICA UL WITH(NOLOCK) ON ( UL.IDUNIDADELOGICA = G' +
        '.IDUNIDADELOGICA )'
      'JOIN MLMODULE MD WITH(NOLOCK) ON ( MD.IDMODULE = UL.IDMODULE )'
      'JOIN MLMCM M WITH(NOLOCK) ON ( M.IDMCM = MD.IDMCM )'
      
        'JOIN MLUSUARIO_MLENDERECO UE WITH(NOLOCK) ON ( UE.IDMCM = M.IDMC' +
        'M AND U.IDUSUARIO = UE.IDUSUARIO)'
      
        'LEFT JOIN MLSTUSUARIO ST WITH(NOLOCK) ON ( ST.IDSTUSUARIO = GU.S' +
        'TUSUARIO )'
      'WHERE G.IDGRUPOUSUARIO = :IDGRUPOUSUARIO'
      'ORDER BY U.NMUSUARIO')
    Left = 24
    Top = 552
    ParamData = <
      item
        Name = 'IDGRUPOUSUARIO'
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
    object qryUsuarioCPF: TStringField
      FieldName = 'CPF'
      Origin = 'CPF'
      Size = 14
    end
    object qryUsuarioTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'TELEFONE'
      Size = 30
    end
    object qryUsuarioEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 100
    end
    object qryUsuarioTOKEN: TStringField
      FieldName = 'TOKEN'
      Origin = 'TOKEN'
      Size = 300
    end
    object qryUsuarioOBS: TStringField
      FieldName = 'OBS'
      Origin = 'OBS'
      Size = 300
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
    object qryUsuarioSMSTOKEN: TStringField
      FieldName = 'SMSTOKEN'
      Origin = 'SMSTOKEN'
      Size = 6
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
    object qryUsuarioGUID: TStringField
      FieldName = 'GUID'
      Origin = 'GUID'
      Size = 100
    end
    object qryUsuarioFLCADEIRANTE: TIntegerField
      FieldName = 'FLCADEIRANTE'
      Origin = 'FLCADEIRANTE'
    end
    object qryUsuarioNICKNAME: TStringField
      FieldName = 'NICKNAME'
      Origin = 'NICKNAME'
      Size = 50
    end
    object qryUsuarioADDTOKEN: TStringField
      FieldName = 'ADDTOKEN'
      Origin = 'ADDTOKEN'
      Size = 100
    end
    object qryUsuarioDTTOKEN: TSQLTimeStampField
      FieldName = 'DTTOKEN'
      Origin = 'DTTOKEN'
    end
    object qryUsuarioIDPARENTUSER: TIntegerField
      FieldName = 'IDPARENTUSER'
      Origin = 'IDPARENTUSER'
    end
    object qryUsuarioFLRECEIVEINCOMMONBOXES: TIntegerField
      FieldName = 'FLRECEIVEINCOMMONBOXES'
      Origin = 'FLRECEIVEINCOMMONBOXES'
    end
    object qryUsuarioIDPARENTMCM: TIntegerField
      FieldName = 'IDPARENTMCM'
      Origin = 'IDPARENTMCM'
    end
    object qryUsuarioDTATIVACAO: TSQLTimeStampField
      FieldName = 'DTATIVACAO'
      Origin = 'DTATIVACAO'
    end
    object qryUsuarioIDSTAPP: TIntegerField
      FieldName = 'IDSTAPP'
      Origin = 'IDSTAPP'
    end
    object qryUsuarioUUIDUSUARIO: TGuidField
      FieldName = 'UUIDUSUARIO'
      Origin = 'UUIDUSUARIO'
      Size = 38
    end
    object qryUsuarioTOKENEMERGENCIAL: TStringField
      FieldName = 'TOKENEMERGENCIAL'
      Origin = 'TOKENEMERGENCIAL'
      Size = 30
    end
    object qryUsuarioAPPVERSION: TStringField
      FieldName = 'APPVERSION'
      Origin = 'APPVERSION'
      Size = 30
    end
    object qryUsuarioNOTIFYWPP: TIntegerField
      FieldName = 'NOTIFYWPP'
      Origin = 'NOTIFYWPP'
    end
    object qryUsuarioUPDATEPSW: TIntegerField
      FieldName = 'UPDATEPSW'
      Origin = 'UPDATEPSW'
    end
    object qryUsuarioCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Origin = 'COMPLEMENTO'
      Size = 100
    end
    object qryUsuarioSTATUSUSUARIO: TStringField
      FieldName = 'STATUSUSUARIO'
      Origin = 'STATUSUSUARIO'
      Size = 50
    end
    object qryUsuarioIDENDERECO: TIntegerField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
    end
    object qryUsuarioGRUPO_STUSUARIO: TIntegerField
      FieldName = 'GRUPO_STUSUARIO'
      Origin = 'GRUPO_STUSUARIO'
      ProviderFlags = [pfInWhere]
    end
  end
  object dsUsuario: TDataSource
    DataSet = qryUsuario
    OnDataChange = dsUsuarioDataChange
    Left = 88
    Top = 552
  end
  object qryTemplate: TFDQuery
    CachedUpdates = True
    MasterSource = dsModule
    MasterFields = 'IDTEMPLATEBOX'
    DetailFields = 'IDTEMPLATEBOX'
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'select * '
      'from MLTEMPLATEBOXDETAIL B WITH(NOLOCK)'
      'where IDTEMPLATEBOX = :IDTEMPLATEBOX'
      'ORDER BY B.COLUNA, B.LINHA')
    Left = 872
    Top = 240
    ParamData = <
      item
        Name = 'IDTEMPLATEBOX'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
    object qryTemplateIDTEMPLATEBOXDETAIL: TFDAutoIncField
      FieldName = 'IDTEMPLATEBOXDETAIL'
      Origin = 'IDTEMPLATEBOXDETAIL'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryTemplateIDTEMPLATEBOX: TIntegerField
      FieldName = 'IDTEMPLATEBOX'
      Origin = 'IDTEMPLATEBOX'
      Required = True
    end
    object qryTemplateIDTAMANHOBOX: TIntegerField
      FieldName = 'IDTAMANHOBOX'
      Origin = 'IDTAMANHOBOX'
      Required = True
    end
    object qryTemplateORDEM: TIntegerField
      FieldName = 'ORDEM'
      Origin = 'ORDEM'
    end
    object qryTemplateLINHA: TIntegerField
      FieldName = 'LINHA'
      Origin = 'LINHA'
    end
    object qryTemplateCOLUNA: TIntegerField
      FieldName = 'COLUNA'
      Origin = 'COLUNA'
    end
    object qryTemplateIDPARAMETRO: TIntegerField
      FieldName = 'IDPARAMETRO'
      Origin = 'IDPARAMETRO'
    end
    object qryTemplateSLOT_INIC: TIntegerField
      FieldName = 'SLOT_INIC'
      Origin = 'SLOT_INIC'
    end
    object qryTemplateSLOT_FIM: TIntegerField
      FieldName = 'SLOT_FIM'
      Origin = 'SLOT_FIM'
    end
    object qryTemplateDTATUALIZACAO: TSQLTimeStampField
      FieldName = 'DTATUALIZACAO'
      Origin = 'DTATUALIZACAO'
    end
    object qryTemplateCHANNEL: TIntegerField
      FieldName = 'CHANNEL'
      Origin = 'CHANNEL'
    end
  end
  object dsTemplate: TDataSource
    DataSet = qryTemplate
    Left = 880
    Top = 304
  end
  object qryEnderecoUsuario: TFDQuery
    AfterInsert = qryEnderecoUsuarioAfterInsert
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    AfterApplyUpdates = qryEnderecoUsuarioAfterApplyUpdates
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT E.*,UE.IDUSUARIO,UE.IDMCM'
      'FROM MLENDERECO E WITH(NOLOCK)'
      
        'JOIN MLUSUARIO_MLENDERECO UE WITH(NOLOCK) ON E.IDENDERECO = UE.I' +
        'DENDERECO'
      'WHERE UE.IDMCM= :IDMCM')
    Left = 160
    Top = 560
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryEnderecoUsuarioIDENDERECO: TFDAutoIncField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryEnderecoUsuarioIDCIDADE: TIntegerField
      FieldName = 'IDCIDADE'
      Origin = 'IDCIDADE'
      Required = True
    end
    object qryEnderecoUsuarioLOGRADOURO: TStringField
      FieldName = 'LOGRADOURO'
      Origin = 'LOGRADOURO'
      Size = 100
    end
    object qryEnderecoUsuarioNUMERO: TStringField
      FieldName = 'NUMERO'
      Origin = 'NUMERO'
      Size = 10
    end
    object qryEnderecoUsuarioCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Origin = 'COMPLEMENTO'
      Size = 30
    end
    object qryEnderecoUsuarioBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Origin = 'BAIRRO'
      Size = 40
    end
    object qryEnderecoUsuarioCEP: TStringField
      FieldName = 'CEP'
      Origin = 'CEP'
      FixedChar = True
      Size = 8
    end
    object qryEnderecoUsuarioIDUSUARIO: TIntegerField
      FieldName = 'IDUSUARIO'
      Origin = 'IDUSUARIO'
      ProviderFlags = [pfInWhere]
    end
    object qryEnderecoUsuarioIDMCM: TIntegerField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      ProviderFlags = [pfInWhere]
    end
  end
  object qryComplementoUsuario: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      
        'SELECT C.IDCOMPLEMENTO,C.IDENDERECO,C.IDTIPOCOMPLEMENTO,C.VLCOMP' +
        'LEMENTO, C.ORDEM,C.UUIDCOMPLEMENTO, T.DSCOMPLEMENTO , UE.IDUSUAR' +
        'IO'
      'FROM MLCOMPLEMENTO C WITH(NOLOCK)'
      
        'JOIN MLTIPOCOMPLEMENTO T WITH(NOLOCK) ON ( C.IDTIPOCOMPLEMENTO =' +
        ' T.IDTIPOCOMPLEMENTO )'
      
        'JOIN MLUSUARIO_MLENDERECO UE WITH(NOLOCK) ON C.IDENDERECO =UE.ID' +
        'ENDERECO'
      'WHERE UE.IDMCM = :IDMCM')
    Left = 384
    Top = 552
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryComplementoUsuarioIDCOMPLEMENTO: TFDAutoIncField
      FieldName = 'IDCOMPLEMENTO'
      Origin = 'IDCOMPLEMENTO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryComplementoUsuarioIDENDERECO: TIntegerField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
      Required = True
    end
    object qryComplementoUsuarioIDTIPOCOMPLEMENTO: TIntegerField
      FieldName = 'IDTIPOCOMPLEMENTO'
      Origin = 'IDTIPOCOMPLEMENTO'
      Required = True
    end
    object qryComplementoUsuarioVLCOMPLEMENTO: TStringField
      FieldName = 'VLCOMPLEMENTO'
      Origin = 'VLCOMPLEMENTO'
      Size = 50
    end
    object qryComplementoUsuarioUUIDCOMPLEMENTO: TGuidField
      FieldName = 'UUIDCOMPLEMENTO'
      Origin = 'UUIDCOMPLEMENTO'
      Size = 38
    end
    object qryComplementoUsuarioDSCOMPLEMENTO: TStringField
      FieldName = 'DSCOMPLEMENTO'
      Origin = 'DSCOMPLEMENTO'
      Size = 30
    end
    object qryComplementoUsuarioORDEM: TIntegerField
      FieldName = 'ORDEM'
      Origin = 'ORDEM'
    end
    object qryComplementoUsuarioIDUSUARIO: TIntegerField
      FieldName = 'IDUSUARIO'
      Origin = 'IDUSUARIO'
      ProviderFlags = [pfInWhere]
    end
  end
  object qryOwner: TFDQuery
    AfterInsert = qryOwnerAfterInsert
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    BeforeApplyUpdates = qryOwnerBeforeApplyUpdates
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * '
      'FROM MLOWNER WITH(NOLOCK)'
      'WHERE IDOWNER = :IDOWNER OR RAZAOSOCIAL = :DSMCM')
    Left = 48
    Top = 104
    ParamData = <
      item
        Name = 'IDOWNER'
        DataType = ftInteger
        FDDataType = dtInt32
        ParamType = ptInput
      end
      item
        Name = 'DSMCM'
        DataType = ftString
        FDDataType = dtWideString
        ParamType = ptInput
      end>
    object qryOwnerIDOWNER: TFDAutoIncField
      FieldName = 'IDOWNER'
      Origin = 'IDOWNER'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryOwnerIDENDERECO: TIntegerField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
      Required = True
    end
    object qryOwnerRAZAOSOCIAL: TStringField
      FieldName = 'RAZAOSOCIAL'
      Origin = 'RAZAOSOCIAL'
      Size = 100
    end
    object qryOwnerCNPJ: TStringField
      FieldName = 'CNPJ'
      Origin = 'CNPJ'
      Size = 14
    end
    object qryOwnerTIPOPESSOA: TIntegerField
      FieldName = 'TIPOPESSOA'
      Origin = 'TIPOPESSOA'
    end
    object qryOwnerCHAVE: TStringField
      FieldName = 'CHAVE'
      Origin = 'CHAVE'
      Size = 100
    end
  end
  object qrylstTemplateBox: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT * '
      'FROM MLTEMPLATEBOX B WITH(NOLOCK)'
      'ORDER BY B.DSTEMPLATEBOX')
    Left = 472
    Top = 384
    object qrylstTemplateBoxIDTEMPLATEBOX: TFDAutoIncField
      FieldName = 'IDTEMPLATEBOX'
      Origin = 'IDTEMPLATEBOX'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qrylstTemplateBoxDSTEMPLATEBOX: TStringField
      FieldName = 'DSTEMPLATEBOX'
      Origin = 'DSTEMPLATEBOX'
      Size = 50
    end
    object qrylstTemplateBoxSKUTEMPLATEBOX: TStringField
      FieldName = 'SKUTEMPLATEBOX'
      Origin = 'SKUTEMPLATEBOX'
      Size = 50
    end
  end
  object qryTemplateBoxDetail: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'select * '
      'from MLTEMPLATEBOXDETAIL B WITH(NOLOCK)'
      'where IDTEMPLATEBOX = :IDTEMPLATEBOX'
      'ORDER BY B.COLUNA, B.LINHA')
    Left = 616
    Top = 384
    ParamData = <
      item
        Name = 'IDTEMPLATEBOX'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
    object qryTemplateBoxDetailIDTEMPLATEBOXDETAIL: TFDAutoIncField
      FieldName = 'IDTEMPLATEBOXDETAIL'
      ReadOnly = True
    end
    object qryTemplateBoxDetailIDTEMPLATEBOX: TIntegerField
      FieldName = 'IDTEMPLATEBOX'
      Required = True
    end
    object qryTemplateBoxDetailIDTAMANHOBOX: TIntegerField
      FieldName = 'IDTAMANHOBOX'
      Required = True
    end
    object qryTemplateBoxDetailORDEM: TIntegerField
      FieldName = 'ORDEM'
    end
    object qryTemplateBoxDetailLINHA: TIntegerField
      FieldName = 'LINHA'
    end
    object qryTemplateBoxDetailCOLUNA: TIntegerField
      FieldName = 'COLUNA'
    end
    object qryTemplateBoxDetailIDPARAMETRO: TIntegerField
      FieldName = 'IDPARAMETRO'
    end
    object qryTemplateBoxDetailSLOT_INIC: TIntegerField
      FieldName = 'SLOT_INIC'
    end
    object qryTemplateBoxDetailSLOT_FIM: TIntegerField
      FieldName = 'SLOT_FIM'
    end
    object qryTemplateBoxDetailDTATUALIZACAO: TSQLTimeStampField
      FieldName = 'DTATUALIZACAO'
    end
    object qryTemplateBoxDetailCHANNEL: TIntegerField
      FieldName = 'CHANNEL'
    end
  end
  object dsTemplateBoxDetail: TDataSource
    DataSet = qryTemplateBoxDetail
    Left = 624
    Top = 448
  end
  object qryAux: TFDQuery
    Connection = FDConnection
    Left = 320
    Top = 40
  end
  object dsOwner: TDataSource
    DataSet = qryOwner
    Left = 112
    Top = 104
  end
  object qryOwnerEndereco: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    AfterApplyUpdates = qryOwnerEnderecoAfterApplyUpdates
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'select * '
      'from MLENDERECO WITH(NOLOCK)'
      'where IDENDERECO = :IDENDERECO')
    Left = 232
    Top = 104
    ParamData = <
      item
        Name = 'IDENDERECO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object qryOwnerEnderecoIDENDERECO: TFDAutoIncField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryOwnerEnderecoIDCIDADE: TIntegerField
      FieldName = 'IDCIDADE'
      Origin = 'IDCIDADE'
      Required = True
    end
    object qryOwnerEnderecoLOGRADOURO: TStringField
      FieldName = 'LOGRADOURO'
      Origin = 'LOGRADOURO'
      Size = 100
    end
    object qryOwnerEnderecoNUMERO: TStringField
      FieldName = 'NUMERO'
      Origin = 'NUMERO'
      Size = 10
    end
    object qryOwnerEnderecoCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Origin = 'COMPLEMENTO'
      Size = 30
    end
    object qryOwnerEnderecoBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Origin = 'BAIRRO'
      Size = 40
    end
    object qryOwnerEnderecoCEP: TStringField
      FieldName = 'CEP'
      Origin = 'CEP'
      FixedChar = True
      Size = 8
    end
  end
  object dsOwnerEndereco: TDataSource
    DataSet = qryOwnerEndereco
    Left = 344
    Top = 108
  end
  object qrylstTipoComplemento: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * '
      'FROM MLTIPOCOMPLEMENTO WITH(NOLOCK)'
      'ORDER BY DSCOMPLEMENTO')
    Left = 768
    Top = 384
    object qrylstTipoComplementoIDTIPOCOMPLEMENTO: TFDAutoIncField
      FieldName = 'IDTIPOCOMPLEMENTO'
      Origin = 'IDTIPOCOMPLEMENTO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qrylstTipoComplementoDSCOMPLEMENTO: TStringField
      FieldName = 'DSCOMPLEMENTO'
      Origin = 'DSCOMPLEMENTO'
      Size = 30
    end
    object qrylstTipoComplementoUUIDTIPOCOMPLEMENTO: TGuidField
      FieldName = 'UUIDTIPOCOMPLEMENTO'
      Origin = 'UUIDTIPOCOMPLEMENTO'
      Size = 38
    end
  end
  object qryEndereco: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT * '
      'FROM MLENDERECO WITH(NOLOCK)'
      'WHERE IDENDERECO= :IDENDERECO')
    Left = 896
    Top = 384
    ParamData = <
      item
        Name = 'IDENDERECO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryEnderecoIDENDERECO: TFDAutoIncField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryEnderecoIDCIDADE: TIntegerField
      FieldName = 'IDCIDADE'
      Origin = 'IDCIDADE'
      Required = True
    end
    object qryEnderecoLOGRADOURO: TStringField
      FieldName = 'LOGRADOURO'
      Origin = 'LOGRADOURO'
      Size = 100
    end
    object qryEnderecoNUMERO: TStringField
      FieldName = 'NUMERO'
      Origin = 'NUMERO'
      Size = 10
    end
    object qryEnderecoCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Origin = 'COMPLEMENTO'
      Size = 30
    end
    object qryEnderecoBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Origin = 'BAIRRO'
      Size = 40
    end
    object qryEnderecoCEP: TStringField
      FieldName = 'CEP'
      Origin = 'CEP'
      FixedChar = True
      Size = 8
    end
  end
  object dsEndereco: TDataSource
    DataSet = qryEndereco
    Left = 896
    Top = 448
  end
  object qryNewUser: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT *  '
      'FROM MLUSUARIO'
      'WHERE IDUSUARIO = :IDUSUARIO')
    Left = 992
    Top = 384
    ParamData = <
      item
        Name = 'IDUSUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryNewUserIDUSUARIO: TFDAutoIncField
      FieldName = 'IDUSUARIO'
      Origin = 'IDUSUARIO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryNewUserNMUSUARIO: TStringField
      FieldName = 'NMUSUARIO'
      Origin = 'NMUSUARIO'
      Size = 50
    end
    object qryNewUserCPF: TStringField
      FieldName = 'CPF'
      Origin = 'CPF'
      Size = 14
    end
    object qryNewUserTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'TELEFONE'
      Size = 30
    end
    object qryNewUserEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 100
    end
    object qryNewUserTOKEN: TStringField
      FieldName = 'TOKEN'
      Origin = 'TOKEN'
      Size = 300
    end
    object qryNewUserOBS: TStringField
      FieldName = 'OBS'
      Origin = 'OBS'
      Size = 300
    end
    object qryNewUserLOGIN: TStringField
      FieldName = 'LOGIN'
      Origin = 'LOGIN'
      Size = 50
    end
    object qryNewUserSENHA: TStringField
      FieldName = 'SENHA'
      Origin = 'SENHA'
      Size = 150
    end
    object qryNewUserSMSTOKEN: TStringField
      FieldName = 'SMSTOKEN'
      Origin = 'SMSTOKEN'
      Size = 6
    end
    object qryNewUserSYSTEMOP: TStringField
      FieldName = 'SYSTEMOP'
      Origin = 'SYSTEMOP'
      Size = 300
    end
    object qryNewUserVERSIONOP: TStringField
      FieldName = 'VERSIONOP'
      Origin = 'VERSIONOP'
      Size = 300
    end
    object qryNewUserSTUSUARIO: TIntegerField
      FieldName = 'STUSUARIO'
      Origin = 'STUSUARIO'
    end
    object qryNewUserDTUPDATE: TSQLTimeStampField
      FieldName = 'DTUPDATE'
      Origin = 'DTUPDATE'
    end
    object qryNewUserGUID: TStringField
      FieldName = 'GUID'
      Origin = 'GUID'
      Size = 100
    end
    object qryNewUserFLCADEIRANTE: TIntegerField
      FieldName = 'FLCADEIRANTE'
      Origin = 'FLCADEIRANTE'
    end
    object qryNewUserNICKNAME: TStringField
      FieldName = 'NICKNAME'
      Origin = 'NICKNAME'
      Size = 50
    end
    object qryNewUserADDTOKEN: TStringField
      FieldName = 'ADDTOKEN'
      Origin = 'ADDTOKEN'
      Size = 100
    end
    object qryNewUserDTTOKEN: TSQLTimeStampField
      FieldName = 'DTTOKEN'
      Origin = 'DTTOKEN'
    end
    object qryNewUserIDPARENTUSER: TIntegerField
      FieldName = 'IDPARENTUSER'
      Origin = 'IDPARENTUSER'
    end
    object qryNewUserFLRECEIVEINCOMMONBOXES: TIntegerField
      FieldName = 'FLRECEIVEINCOMMONBOXES'
      Origin = 'FLRECEIVEINCOMMONBOXES'
    end
    object qryNewUserIDPARENTMCM: TIntegerField
      FieldName = 'IDPARENTMCM'
      Origin = 'IDPARENTMCM'
    end
    object qryNewUserDTATIVACAO: TSQLTimeStampField
      FieldName = 'DTATIVACAO'
      Origin = 'DTATIVACAO'
    end
    object qryNewUserIDSTAPP: TIntegerField
      FieldName = 'IDSTAPP'
      Origin = 'IDSTAPP'
    end
    object qryNewUserUUIDUSUARIO: TGuidField
      FieldName = 'UUIDUSUARIO'
      Origin = 'UUIDUSUARIO'
      Size = 38
    end
    object qryNewUserTOKENEMERGENCIAL: TStringField
      FieldName = 'TOKENEMERGENCIAL'
      Origin = 'TOKENEMERGENCIAL'
      Size = 30
    end
    object qryNewUserAPPVERSION: TStringField
      FieldName = 'APPVERSION'
      Origin = 'APPVERSION'
      Size = 30
    end
  end
  object qryCidade: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'select * '
      'from MLCIDADE WITH(NOLOCK)'
      'ORDER BY DSCIDADE')
    Left = 896
    Top = 544
    object qryCidadeIDCIDADE: TFDAutoIncField
      FieldName = 'IDCIDADE'
      Origin = 'IDCIDADE'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryCidadeIDFUSOHORARIO: TIntegerField
      FieldName = 'IDFUSOHORARIO'
      Origin = 'IDFUSOHORARIO'
      Required = True
    end
    object qryCidadeIDUF: TIntegerField
      FieldName = 'IDUF'
      Origin = 'IDUF'
      Required = True
    end
    object qryCidadeDSCIDADE: TStringField
      FieldName = 'DSCIDADE'
      Origin = 'DSCIDADE'
      Size = 50
    end
    object qryCidadeCODCIDADE: TStringField
      FieldName = 'CODCIDADE'
      Origin = 'CODCIDADE'
    end
  end
  object dsCidade: TDataSource
    DataSet = qryCidade
    Left = 896
    Top = 608
  end
  object qryInstall: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * '
      'FROM MLINSTALL WITH(NOLOCK)'
      'WHERE IDINSTALL = :IDINSTALL'
      'ORDER BY DSINSTALL')
    Left = 48
    Top = 168
    ParamData = <
      item
        Name = 'IDINSTALL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryInstallIDINSTALL: TFDAutoIncField
      FieldName = 'IDINSTALL'
      Origin = 'IDINSTALL'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
      Visible = False
    end
    object qryInstallIDSITE: TStringField
      FieldName = 'IDSITE'
      Origin = 'IDSITE'
      Size = 32
    end
    object qryInstallDSINSTALL: TStringField
      DisplayLabel = 'Descri'#231#227'o :'
      FieldName = 'DSINSTALL'
      Origin = 'DSINSTALL'
      Size = 150
    end
    object qryInstallIDINTEGRADOR: TIntegerField
      FieldName = 'IDINTEGRADOR'
      Origin = 'IDINTEGRADOR'
      Visible = False
    end
    object qryInstallUUIDINSTALL: TGuidField
      FieldName = 'UUIDINSTALL'
      Origin = 'UUIDINSTALL'
      Visible = False
      Size = 38
    end
  end
  object dsInstall: TDataSource
    DataSet = qryInstall
    Left = 112
    Top = 168
  end
  object qryParametroOperacional: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    BeforeApplyUpdates = qryParametroOperacionalBeforeApplyUpdates
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * '
      'FROM MLPARAMETROOPERACIONAL WITH(NOLOCK)'
      'WHERE IDMCM = :IDMCM')
    Left = 488
    Top = 528
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = Null
      end>
    object qryParametroOperacionalCHAVE: TStringField
      FieldName = 'CHAVE'
      Origin = 'CHAVE'
      Required = True
      Size = 100
    end
    object qryParametroOperacionalIDMCM: TIntegerField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      Required = True
    end
    object qryParametroOperacionalVALOR: TStringField
      FieldName = 'VALOR'
      Origin = 'VALOR'
      Size = 100
    end
  end
  object qryRESTLogComm: TFDQuery
    CachedUpdates = True
    MasterSource = dsMCM
    MasterFields = 'IDMCM'
    DetailFields = 'IDMCM'
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      
        'select  top 100 DATEADD(HOUR,-3,RS.DTACTION) DATAACAO, M.DSMCM, ' +
        'M.IDMCM,  RS.RESPONSE, RS.*'
      'from MLRESTLOGCOMM RS WITH(NOLOCK)'
      'LEFT JOIN MLMCM M WITH(NOLOCK) ON ( M.IP = RS.CLIENTIP )'
      'where '
      ' RS.DTACTION > GETUTCDATE()-1'
      'and M.IDMCM = :IDMCM'
      'order by IDRESTLOGCOMM desc')
    Left = 616
    Top = 520
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsRestLogComm: TDataSource
    DataSet = qryRESTLogComm
    Left = 616
    Top = 584
  end
  object qryEventos: TFDQuery
    CachedUpdates = True
    MasterSource = dsMCM
    MasterFields = 'IDMCM'
    DetailFields = 'IDMCM'
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      'select DISTINCT M.DSMCM, B.TAG BOX, TM.DESCRICAO TAMANHO, '
      #9'   NT.TPNOTIF,'#9'NT.DSNOTIFTYPE, NT.DSNOTIFTYPEEXT,  '
      #9'   TG.TGNOTIF,'#9'TG.DSNOTIFTAG, TG.DSNOTIFTAGEXT,  '
      #9'   CD.CDNOTIF,'#9'CD.DSNOTIFCODE, CD.DSNOTIFCODEEXT,  '
      #9'   DATEADD(HOUR,-3,DTNOTIF) DTNOTIF,'
      #9'   N.* '
      'from MLNOTIFMCM N WITH(NOLOCK)'
      'JOIN MLMCM M WITH(NOLOCK) ON ( M.IDMCM = N.IDMCM )'
      'LEFT JOIN MLBOX B WITH(NOLOCK) ON ( B.IDBOX = N.IDBOX )'
      
        'LEFT JOIN MLTAMANHOBOX TM WITH(NOLOCK) ON ( B.IDTAMANHOBOX = TM.' +
        'IDTAMANHOBOX )'
      'JOIN MLNOTIFTYPE NT WITH(NOLOCK) ON ( NT.TPNOTIF = N.TPNOTIF )'
      'JOIN MLNOTIFTAG TG WITH(NOLOCK) ON ( TG.TGNOTIF = N.TGNOTIF )'
      'JOIN MLNOTIFCODE CD WITH(NOLOCK) ON ( CD.CDNOTIF = N.CDNOTIF )'
      'where N.DTNOTIF > getUTCDATE()-1'
      ' and N.IDMCM = :IDMCM'
      'order by N.IDNOTIFMCM desc')
    Left = 744
    Top = 520
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsEventos: TDataSource
    DataSet = qryEventos
    Left = 744
    Top = 576
  end
  object qrySystem: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      'exec sp_spaceused')
    Left = 992
    Top = 240
  end
  object dsSystem: TDataSource
    DataSet = qrySystem
    Left = 992
    Top = 304
  end
  object qryLog: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      
        'select  top 100 DATEADD(HOUR,-3,RS.DTACTION) DATAACAO, M.DSMCM, ' +
        'M.IDMCM,  RS.RESPONSE, RS.*'
      'from MLRESTLOGCOMM RS WITH(NOLOCK)'
      'LEFT JOIN MLMCM M WITH(NOLOCK) ON ( M.IP = RS.CLIENTIP )'
      'where '
      ' RS.DTACTION > GETUTCDATE()-1'
      'order by IDRESTLOGCOMM desc')
    Left = 1088
    Top = 240
  end
  object dsLog: TDataSource
    DataSet = qryLog
    Left = 1088
    Top = 304
  end
  object qryTransacao: TFDQuery
    CachedUpdates = True
    MasterSource = dsMCM
    MasterFields = 'IDMCM'
    DetailFields = 'IDMCM'
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      
        'select top 100 T.IDTRANSACAO, T.IDUSUARIODEST IDUSUARIO, U.NMUSU' +
        'ARIO, U.TELEFONE, ST.IDSTTRANSACAO STATUSTRANSACAO, ST.NOME DSST' +
        'TRANSACAO,  '
      
        #9#9#9'DATEADD(HOUR, -3,  L.DHINICIO) DTINICIO, DATEADD(HOUR, -3,  L' +
        '.DHFIM) DTFIM, B.TAG BOX, TB.DESCRICAO TAMANHOBOX, MCM.IDMCM'
      'from MLTRANSACAO T WITH(NOLOCK)'
      
        'JOIN MLUSUARIO U WITH(NOLOCK) ON ( T.IDUSUARIODEST = U.IDUSUARIO' +
        ' )'
      
        'JOIN MLSTTRANSACAO ST WITH(NOLOCK) ON ( T.STTRANSACAO = ST.IDSTT' +
        'RANSACAO  )'
      
        'JOIN MLLOCACAO L WITH(NOLOCK) ON ( T.IDTRANSACAO = L.IDTRANSACAO' +
        ' )'
      'JOIN MLBOX B WITH(NOLOCK) ON ( L.IDBOX = B.IDBOX )'
      
        'JOIN MLUNIDADELOGICA UL WITH(NOLOCK) ON ( UL.IDUNIDADELOGICA = B' +
        '.IDUNIDADELOGICA )'
      'JOIN MLMODULE MD WITH(NOLOCK) ON ( UL.IDMODULE = MD.IDMODULE )'
      'JOIN MLMCM MCM WITH(NOLOCK) ON ( MD.IDMCM = MCM.IDMCM )'
      
        'JOIN MLTAMANHOBOX TB WITH(NOLOCK) ON ( TB.IDTAMANHOBOX = B.IDTAM' +
        'ANHOBOX )'
      'WHERE MCM.IDMCM = :IDMCM'
      'order by 1 desc')
    Left = 56
    Top = 632
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsTransacao: TDataSource
    DataSet = qryTransacao
    Left = 56
    Top = 696
  end
  object qryLogTransacao: TFDQuery
    CachedUpdates = True
    MasterSource = dsTransacao
    MasterFields = 'IDTRANSACAO'
    DetailFields = 'IDTRANSACAO'
    Connection = FDConnection
    SQL.Strings = (
      
        'select T.IDLOGTRANSACAO, DATEADD(HOUR,-3,T.DHLOGTRANSACAO) DATA_' +
        'HORA, T.IDTRANSACAO, T.IDSTTRANSACAO STATUSTRANSACAO, ST.NOME DS' +
        'STTRANSACAO, T.OBS'
      'from MLLOGTRANSACAO T'
      'JOIN MLSTTRANSACAO ST ON ( T.IDSTTRANSACAO = ST.IDSTTRANSACAO  )'
      'where T.IDTRANSACAO = :IDTRANSACAO'
      'order by 1 desc')
    Left = 152
    Top = 632
    ParamData = <
      item
        Name = 'IDTRANSACAO'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsLogTransacao: TDataSource
    DataSet = qryLogTransacao
    Left = 152
    Top = 696
  end
  object qryCredencial: TFDQuery
    CachedUpdates = True
    MasterSource = dsTransacao
    MasterFields = 'IDTRANSACAO'
    DetailFields = 'IDTRANSACAO'
    Connection = FDConnection
    SQL.Strings = (
      
        'select C.IDCREDENCIAL, C.IDTRANSACAO, U.NMUSUARIO NOME, U.TELEFO' +
        'NE '
      'from MLCREDENCIAL C'
      'JOIN MLUSUARIO U ON ( C.IDUSUARIO = U.IDUSUARIO )'
      'where IDTRANSACAO = :IDTRANSACAO'
      'order by 1 desc')
    Left = 56
    Top = 768
    ParamData = <
      item
        Name = 'IDTRANSACAO'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCredencial: TDataSource
    DataSet = qryCredencial
    Left = 56
    Top = 824
  end
  object qryParametro: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * FROM MLPARAMETRO WITH(NOLOCK)')
    Left = 1104
    Top = 464
  end
  object dsParametro: TDataSource
    DataSet = qryParametro
    Left = 1104
    Top = 528
  end
  object qryMCMParameter: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    BeforeApplyUpdates = qryMCMParameterBeforeApplyUpdates
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * '
      'FROM MLMCMPARAMETER WITH(NOLOCK)'
      'WHERE IDMCM= :IDMCM'
      'ORDER BY CHAVE')
    Left = 600
    Top = 248
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryMCMParameterIDMCMPARAMETER: TFDAutoIncField
      FieldName = 'IDMCMPARAMETER'
      Origin = 'IDMCMPARAMETER'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryMCMParameterIDMCM: TIntegerField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      Required = True
    end
    object qryMCMParameterCHAVE: TStringField
      FieldName = 'CHAVE'
      Origin = 'CHAVE'
      Size = 300
    end
    object qryMCMParameterVALOR: TStringField
      FieldName = 'VALOR'
      Origin = 'VALOR'
      Size = 300
    end
  end
  object qryPesquisa: TFDQuery
    CachedUpdates = True
    Connection = FDConnection
    SQL.Strings = (
      'SELECT *'
      #9#9#9#9#9' FROM('
      
        #9#9#9#9#9' SELECT DISTINCT M.IDMCM, M.DSMCM, M.UUIDMCM, MM.DSMODELOMC' +
        'M, SM.NOME STATUS, I.IDSITE, GR.DSGRUPOUSUARIO, INTE.NMINTEGRADO' +
        'R,'
      
        '                     E.IDENDERECO,E.LOGRADOURO, E.NUMERO, E.COMP' +
        'LEMENTO, E.BAIRRO, E.CEP, C.DSCIDADE, UF.UF,'
      '         EO.IDENDERECO IDENDERECO_OWNER,'
      
        #9#9#9#9#9' COUNT(GRU.IDGRUPOUSUARIO) QTD_USUARIOS, O.IDOWNER, I.IDINS' +
        'TALL, GR.IDGRUPOUSUARIO'
      '                       FROM MLMCM M '#9#9#9#9#9'   '
      #9'       JOIN MLSTMCM SM ON (SM.IDSTMCM = M.STMCM)'
      
        '                       JOIN MLENDERECO E ON ( E.IDENDERECO = M.I' +
        'DENDERECO ) '
      
        '                       JOIN MLCIDADE C ON ( E.IDCIDADE = C.IDCID' +
        'ADE ) '
      '                       JOIN MLUF UF On ( C.IDUF = UF.IDUF ) '
      '        '#9'       JOIN MLMODULE MD ON ( M.IDMCM = MD.IDMCM ) '
      
        #9'       JOIN MLUNIDADELOGICA UL ON ( UL.IDMODULE = MD.IDMODULE )' +
        ' '
      
        #9'       JOIN MLGRUPOUSUARIO GR ON ( GR.IDUNIDADELOGICA = UL.IDUN' +
        'IDADELOGICA ) '#9#9#9#9#9'   '
      
        '                       JOIN MLOWNER O ON ( GR.IDOWNER = O.IDOWNE' +
        'R )  '
      
        '          JOIN MLENDERECO EO ON ( EO.IDENDERECO = O.IDENDERECO )' +
        '                     '
      
        '                       JOIN MLINSTALL I ON ( M.IDINSTALL = I.IDI' +
        'NSTALL )'#9#9#9#9#9'   '
      
        #9'       LEFT JOIN MLMODELOMCM MM ON (MM.IDMODELOMCM = M.IDMODELO' +
        'MCM)'
      
        #9'       LEFT JOIN MLGRUPOUSUARIO_MLUSUARIO GRU ON ( GRU.IDGRUPOU' +
        'SUARIO = GR.IDGRUPOUSUARIO AND GRU.STUSUARIO = 0)'
      
        '                       LEFT JOIN MLINTEGRADOR INTE ON ( INTE.IDI' +
        'NTEGRADOR = I.IDINTEGRADOR )'
      
        #9'     GROUP BY M.IDMCM, M.DSMCM, M.UUIDMCM,MM.DSMODELOMCM,SM.NOM' +
        'E,I.IDSITE, GR.DSGRUPOUSUARIO,INTE.NMINTEGRADOR,'
      
        '                     E.IDENDERECO,E.LOGRADOURO, E.NUMERO, E.COMP' +
        'LEMENTO, E.BAIRRO, E.CEP, C.DSCIDADE, UF.UF,EO.IDENDERECO, O.IDO' +
        'WNER, I.IDINSTALL, GR.IDGRUPOUSUARIO'
      ''
      '                    ) A')
    Left = 384
    Top = 40
    object qryPesquisaIDMCM: TFDAutoIncField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryPesquisaDSMCM: TStringField
      DisplayLabel = 'MCM'
      FieldName = 'DSMCM'
      Origin = 'DSMCM'
      Size = 50
    end
    object qryPesquisaUUIDMCM: TGuidField
      DisplayLabel = 'UUID'
      FieldName = 'UUIDMCM'
      Origin = 'UUIDMCM'
      Size = 38
    end
    object qryPesquisaDSMODELOMCM: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'DSMODELOMCM'
      Origin = 'DSMODELOMCM'
      Size = 50
    end
    object qryPesquisaSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Size = 50
    end
    object qryPesquisaIDSITE: TStringField
      DisplayLabel = 'Site'
      FieldName = 'IDSITE'
      Origin = 'IDSITE'
      Size = 32
    end
    object qryPesquisaDSGRUPOUSUARIO: TStringField
      DisplayLabel = 'Grupo'
      FieldName = 'DSGRUPOUSUARIO'
      Origin = 'DSGRUPOUSUARIO'
      Size = 80
    end
    object qryPesquisaNMINTEGRADOR: TStringField
      DisplayLabel = 'Integrador'
      FieldName = 'NMINTEGRADOR'
      Origin = 'NMINTEGRADOR'
      Size = 50
    end
    object qryPesquisaLOGRADOURO: TStringField
      DisplayLabel = 'Logradouro'
      FieldName = 'LOGRADOURO'
      Origin = 'LOGRADOURO'
      Size = 100
    end
    object qryPesquisaNUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NUMERO'
      Origin = 'NUMERO'
      Size = 10
    end
    object qryPesquisaCOMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'COMPLEMENTO'
      Origin = 'COMPLEMENTO'
      Size = 30
    end
    object qryPesquisaBAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'BAIRRO'
      Origin = 'BAIRRO'
      Size = 40
    end
    object qryPesquisaCEP: TStringField
      FieldName = 'CEP'
      Origin = 'CEP'
      FixedChar = True
      Size = 8
    end
    object qryPesquisaDSCIDADE: TStringField
      DisplayLabel = 'Cidade'
      FieldName = 'DSCIDADE'
      Origin = 'DSCIDADE'
      Size = 50
    end
    object qryPesquisaUF: TStringField
      DisplayLabel = 'Estado'
      FieldName = 'UF'
      Origin = 'UF'
      FixedChar = True
      Size = 2
    end
    object qryPesquisaQTD_USUARIOS: TIntegerField
      DisplayLabel = 'Qtde. Usu'#225'rios'
      FieldName = 'QTD_USUARIOS'
      Origin = 'QTD_USUARIOS'
      ReadOnly = True
    end
    object qryPesquisaIDOWNER: TFDAutoIncField
      FieldName = 'IDOWNER'
      Origin = 'IDOWNER'
      ReadOnly = True
    end
    object qryPesquisaIDINSTALL: TFDAutoIncField
      FieldName = 'IDINSTALL'
      Origin = 'IDINSTALL'
      ReadOnly = True
    end
    object qryPesquisaIDENDERECO: TFDAutoIncField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
      ReadOnly = True
    end
    object qryPesquisaIDENDERECO_OWNER: TFDAutoIncField
      FieldName = 'IDENDERECO_OWNER'
      Origin = 'IDENDERECO_OWNER'
      ReadOnly = True
    end
    object qryPesquisaIDGRUPOUSUARIO: TFDAutoIncField
      FieldName = 'IDGRUPOUSUARIO'
      Origin = 'IDGRUPOUSUARIO'
      ReadOnly = True
    end
  end
  object dsPesquisa: TDataSource
    DataSet = qryPesquisa
    Left = 456
    Top = 40
  end
  object qrylstIntegrador: TFDQuery
    CachedUpdates = True
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * '
      'FROM MLINTEGRADOR WITH(NOLOCK)'
      'ORDER BY NMINTEGRADOR')
    Left = 320
    Top = 184
    object qrylstIntegradorIDINTEGRADOR: TFDAutoIncField
      FieldName = 'IDINTEGRADOR'
      Origin = 'IDINTEGRADOR'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qrylstIntegradorNMINTEGRADOR: TStringField
      FieldName = 'NMINTEGRADOR'
      Origin = 'NMINTEGRADOR'
      Size = 50
    end
    object qrylstIntegradorTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'TELEFONE'
    end
    object qrylstIntegradorEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 50
    end
    object qrylstIntegradorCONTATO: TStringField
      FieldName = 'CONTATO'
      Origin = 'CONTATO'
      Size = 200
    end
    object qrylstIntegradorOBS: TStringField
      FieldName = 'OBS'
      Origin = 'OBS'
      Size = 200
    end
    object qrylstIntegradorUUIDINTEGRADOR: TGuidField
      FieldName = 'UUIDINTEGRADOR'
      Origin = 'UUIDINTEGRADOR'
      Size = 38
    end
    object qrylstIntegradorCREDENCIALADM: TIntegerField
      FieldName = 'CREDENCIALADM'
      Origin = 'CREDENCIALADM'
    end
  end
  object qrylstSTMCM: TFDQuery
    CachedUpdates = True
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * '
      'FROM MLSTMCM WITH(NOLOCK)'
      'ORDER BY NOME')
    Left = 408
    Top = 184
    object qrylstSTMCMIDSTMCM: TIntegerField
      FieldName = 'IDSTMCM'
      Origin = 'IDSTMCM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qrylstSTMCMNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 50
    end
  end
  object qrylstParceiro: TFDQuery
    CachedUpdates = True
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * '
      'FROM MLPARCEIRO WITH(NOLOCK)'
      'ORDER BY DESCR')
    Left = 608
    Top = 160
    object qrylstParceiroIDPARCEIRO: TFDAutoIncField
      FieldName = 'IDPARCEIRO'
      Origin = 'IDPARCEIRO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qrylstParceiroDESCR: TStringField
      FieldName = 'DESCR'
      Origin = 'DESCR'
      Size = 100
    end
  end
  object qrylstModalidade: TFDQuery
    CachedUpdates = True
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * '
      'FROM MLMODALIDADE WITH(NOLOCK)'
      'ORDER BY DESCR')
    Left = 688
    Top = 152
    object qrylstModalidadeIDMODALIDADE: TFDAutoIncField
      FieldName = 'IDMODALIDADE'
      Origin = 'IDMODALIDADE'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qrylstModalidadeDESCR: TStringField
      FieldName = 'DESCR'
      Origin = 'DESCR'
      Size = 100
    end
  end
  object qrylstTipoContrato: TFDQuery
    CachedUpdates = True
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * '
      'FROM MLTIPOCONTRATO WITH(NOLOCK)'
      'ORDER BY DESCR')
    Left = 760
    Top = 152
    object qrylstTipoContratoIDTIPOCONTRATO: TFDAutoIncField
      FieldName = 'IDTIPOCONTRATO'
      Origin = 'IDTIPOCONTRATO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qrylstTipoContratoDESCR: TStringField
      FieldName = 'DESCR'
      Origin = 'DESCR'
      Size = 100
    end
  end
  object qrylstTipoPortaria: TFDQuery
    CachedUpdates = True
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * '
      'FROM MLTIPOPORTARIA WITH(NOLOCK)'
      'ORDER BY DESCR')
    Left = 880
    Top = 152
    object qrylstTipoPortariaIDTIPOPORTARIA: TFDAutoIncField
      FieldName = 'IDTIPOPORTARIA'
      Origin = 'IDTIPOPORTARIA'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qrylstTipoPortariaDESCR: TStringField
      FieldName = 'DESCR'
      Origin = 'DESCR'
      Size = 100
    end
  end
  object qryOwner_UnidadeLogica: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * '
      'FROM MLOWNER_MLUNIDADELOGICA WITH(NOLOCK)'
      'WHERE IDOWNER = :IDOWNER')
    Left = 568
    Top = 104
    ParamData = <
      item
        Name = 'IDOWNER'
        DataType = ftInteger
        FDDataType = dtInt32
        ParamType = ptInput
      end>
    object qryOwner_UnidadeLogicaIDUNIDADELOGICA: TIntegerField
      FieldName = 'IDUNIDADELOGICA'
      Origin = 'IDUNIDADELOGICA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryOwner_UnidadeLogicaIDOWNER: TIntegerField
      FieldName = 'IDOWNER'
      Origin = 'IDOWNER'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object qryGrupoUsuario_Usuario: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT G.* '
      'FROM MLGRUPOUSUARIO_MLUSUARIO G WITH(NOLOCK)'
      'WHERE G.IDGRUPOUSUARIO = :IDGRUPOUSUARIO ')
    Left = 208
    Top = 496
    ParamData = <
      item
        Name = 'IDGRUPOUSUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryGrupoUsuario_UsuarioIDGRUPOUSUARIO: TIntegerField
      FieldName = 'IDGRUPOUSUARIO'
      Origin = 'IDGRUPOUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryGrupoUsuario_UsuarioIDUSUARIO: TIntegerField
      FieldName = 'IDUSUARIO'
      Origin = 'IDUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryGrupoUsuario_UsuarioFLUSERADM: TIntegerField
      FieldName = 'FLUSERADM'
      Origin = 'FLUSERADM'
    end
    object qryGrupoUsuario_UsuarioIDPERFILUSUARIO: TIntegerField
      FieldName = 'IDPERFILUSUARIO'
      Origin = 'IDPERFILUSUARIO'
    end
    object qryGrupoUsuario_UsuarioSTUSUARIO: TIntegerField
      FieldName = 'STUSUARIO'
      Origin = 'STUSUARIO'
    end
    object qryGrupoUsuario_UsuarioUUIDUSUARIOMCM: TGuidField
      FieldName = 'UUIDUSUARIOMCM'
      Origin = 'UUIDUSUARIOMCM'
      Size = 38
    end
    object qryGrupoUsuario_UsuarioIDTIPONOTIFICACAO: TIntegerField
      FieldName = 'IDTIPONOTIFICACAO'
      Origin = 'IDTIPONOTIFICACAO'
    end
  end
  object qrylstSimNao: TFDQuery
    CachedUpdates = True
    Connection = FDConnection
    SQL.Strings = (
      'SELECT '#39'0'#39' ID,'#39'NAO'#39' NOME'
      'UNION'
      'SELECT '#39'1'#39' ID,'#39'SIM'#39' NOME')
    Left = 232
    Top = 176
    object qrylstSimNaoID: TStringField
      FieldName = 'ID'
      Origin = 'ID'
      ReadOnly = True
      Required = True
      Size = 1
    end
    object qrylstSimNaoNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      ReadOnly = True
      Required = True
      Size = 3
    end
  end
  object qryOwnerComplemento: TFDQuery
    AfterInsert = qryOwnerComplementoAfterInsert
    CachedUpdates = True
    IndexFieldNames = 'ORDEM'
    OnReconcileError = qryMCMReconcileError
    BeforeApplyUpdates = qryOwnerComplementoBeforeApplyUpdates
    AfterApplyUpdates = qryOwnerComplementoAfterApplyUpdates
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT O.IDTIPOCOMPLEMENTO, O.IDOWNER, O.ORDEM, T.DSCOMPLEMENTO '
      'FROM MLOWNER_MLTIPOCOMPLEMENTO O WITH(NOLOCK)'
      
        'JOIN MLTIPOCOMPLEMENTO T WITH(NOLOCK) ON ( O.IDTIPOCOMPLEMENTO =' +
        ' T.IDTIPOCOMPLEMENTO )'
      'WHERE O.IDOWNER = :IDOWNER'
      'ORDER BY ORDEM')
    Left = 456
    Top = 104
    ParamData = <
      item
        Name = 'IDOWNER'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryOwnerComplementoIDTIPOCOMPLEMENTO: TIntegerField
      FieldName = 'IDTIPOCOMPLEMENTO'
      Origin = 'IDTIPOCOMPLEMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryOwnerComplementoIDOWNER: TIntegerField
      FieldName = 'IDOWNER'
      Origin = 'IDOWNER'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryOwnerComplementoORDEM: TIntegerField
      FieldName = 'ORDEM'
      Origin = 'ORDEM'
    end
    object qryOwnerComplementoDSCOMPLEMENTO: TStringField
      FieldName = 'DSCOMPLEMENTO'
      Origin = 'DSCOMPLEMENTO'
      ProviderFlags = [pfInWhere]
      Size = 30
    end
  end
  object qryEnderecoUsuarioMCM: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT UE.*'
      'FROM MLUSUARIO_MLENDERECO UE WITH(NOLOCK)'
      'WHERE IDMCM = :IDMCM')
    Left = 280
    Top = 560
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryEnderecoUsuarioMCMIDENDERECO: TIntegerField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryEnderecoUsuarioMCMIDUSUARIO: TIntegerField
      FieldName = 'IDUSUARIO'
      Origin = 'IDUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryEnderecoUsuarioMCMIDMCM: TIntegerField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object qryGrupoBackOffice: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    BeforeApplyUpdates = qryGrupoBackOfficeBeforeApplyUpdates
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT G.* '
      'from MLGRUPOUSUARIOBACKOFFICE G WITH(NOLOCK)'
      
        'JOIN MLUNIDADELOGICA UL WITH(NOLOCK) ON ( UL.IDUNIDADELOGICA = G' +
        '.IDUNIDADELOGICA )'
      'JOIN MLMODULE MD WITH(NOLOCK) ON ( MD.IDMODULE = UL.IDMODULE )'
      'WHERE MD.IDMCM = :IDMCM')
    Left = 320
    Top = 488
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = 1063
      end>
    object qryGrupoBackOfficeIDGRUPOUSUARIO: TFDAutoIncField
      FieldName = 'IDGRUPOUSUARIO'
      Origin = 'IDGRUPOUSUARIO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryGrupoBackOfficeIDPERMISSAOACESSO: TIntegerField
      FieldName = 'IDPERMISSAOACESSO'
      Origin = 'IDPERMISSAOACESSO'
      Required = True
    end
    object qryGrupoBackOfficeDSGRUPO: TStringField
      FieldName = 'DSGRUPO'
      Origin = 'DSGRUPO'
      Size = 50
    end
    object qryGrupoBackOfficeIDUNIDADELOGICA: TIntegerField
      FieldName = 'IDUNIDADELOGICA'
      Origin = 'IDUNIDADELOGICA'
    end
  end
  object qryParametroTipoEntrega: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT * '
      'FROM MLPARAMETROOPERACIONAL WITH(NOLOCK)'
      'WHERE IDMCM = :IDMCM AND CHAVE ='#39'REGULARDELIVERYMODE'#39)
    Left = 240
    Top = 304
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryParametroTipoEntregaVALOR: TStringField
      FieldName = 'VALOR'
      Origin = 'VALOR'
      Size = 100
    end
    object qryParametroTipoEntregaCHAVE: TStringField
      FieldName = 'CHAVE'
      Origin = 'CHAVE'
      Required = True
      Size = 100
    end
    object qryParametroTipoEntregaIDMCM: TIntegerField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      Required = True
    end
  end
  object qryParametroSirene: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT * '
      'FROM MLPARAMETROOPERACIONAL WITH(NOLOCK)'
      'WHERE IDMCM = :IDMCM AND CHAVE ='#39'SIRENMODE'#39)
    Left = 240
    Top = 368
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryParametroSireneVALOR: TStringField
      FieldName = 'VALOR'
      Origin = 'VALOR'
      Size = 100
    end
    object qryParametroSireneCHAVE: TStringField
      FieldName = 'CHAVE'
      Origin = 'CHAVE'
      Required = True
      Size = 100
    end
    object qryParametroSireneIDMCM: TIntegerField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      Required = True
    end
  end
  object qryParametroEntregador: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT * '
      'FROM MLPARAMETROOPERACIONAL WITH(NOLOCK)'
      'WHERE IDMCM = :IDMCM AND CHAVE ='#39'ENTREGADOR'#39)
    Left = 240
    Top = 424
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryParametroEntregadorCHAVE: TStringField
      FieldName = 'CHAVE'
      Origin = 'CHAVE'
      Required = True
      Size = 100
    end
    object qryParametroEntregadorIDMCM: TIntegerField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      Required = True
    end
    object qryParametroEntregadorVALOR: TStringField
      FieldName = 'VALOR'
      Origin = 'VALOR'
      Size = 100
    end
  end
  object qrylsTipoEntrega: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT 0 '#39'ID'#39','#39'NOME'#39' NOME'
      'UNION'
      'SELECT 1 '#39'ID'#39','#39'COMPLEMENTO'#39' NOME')
    Left = 376
    Top = 304
    object qrylsTipoEntregaID: TIntegerField
      FieldName = 'ID'
      Origin = 'ID'
      ReadOnly = True
      Required = True
    end
    object qrylsTipoEntregaNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      ReadOnly = True
      Required = True
      Size = 12
    end
  end
  object qrylsSirene: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT 0 '#39'ID'#39','#39'DESLIGADA'#39' NOME'
      'UNION'
      'SELECT 1 '#39'ID'#39','#39'CONTINUO'#39' NOME'
      'UNION'
      'SELECT 16 '#39'ID'#39','#39'INTERMITENTE'#39' NOME')
    Left = 376
    Top = 368
    object IntegerField1: TIntegerField
      FieldName = 'ID'
      Origin = 'ID'
      ReadOnly = True
      Required = True
    end
    object StringField3: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      ReadOnly = True
      Required = True
      Size = 12
    end
  end
  object qrylsEntregador: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT 0 '#39'ID'#39','#39'NORMAIS'#39' NOME'
      'UNION'
      'SELECT 1 '#39'ID'#39','#39'CORREIOS E NORMAIS'#39' NOME'
      'UNION'
      'SELECT 2 '#39'ID'#39','#39'IFOOD E NORMAIS'#39' NOME'
      'UNION'
      'SELECT 3 '#39'ID'#39','#39'CORREIOS, IFOOD E NORMAIS'#39' NOME')
    Left = 376
    Top = 432
    object IntegerField2: TIntegerField
      FieldName = 'ID'
      Origin = 'ID'
      ReadOnly = True
      Required = True
    end
    object StringField4: TStringField
      DisplayWidth = 100
      FieldName = 'NOME'
      Origin = 'NOME'
      ReadOnly = True
      Required = True
      Size = 100
    end
  end
  object qryRelMCM: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      
        'SELECT M.IDMCM,M.SNMCM, M.DHINSTALACAO, M.DHATIVACAO, M.DSMCM, M' +
        '.IP, CASE ISNULL(M.STMCM,0) WHEN 0 THEN '#39'ATIVO'#39' ELSE '#39'EXCLUIDO'#39' ' +
        'END STMCM, '
      
        'M.UUIDMCM, CASE ISNULL(M.APROVACAOAUTOMATICA,0) WHEN 0 THEN '#39'SIM' +
        #39' ELSE '#39'NAO'#39' END APROVACAOAUTOMATICA, MM.DSMODELOMCM, MM.QTDBOX,'
      'P.DESCR, '
      
        'CASE WHEN ((ISNULL(DTSENDNOTIF,0) = 0) AND (ISNULL(M.IP,'#39'0.0.0.0' +
        #39') <> '#39'0.0.0.0'#39'))  THEN '#39'ONLINE'#39' ELSE '#39'OFFLINE'#39' END REDE, DTLAST' +
        'KEEPALIVE ULTIMOKEEPALIVE'
      'FROM MLMCM M WITH(NOLOCK)'
      
        'LEFT JOIN MLMODELOMCM MM WITH(NOLOCK) ON M.IDMODELOMCM = MM.IDMO' +
        'DELOMCM'
      
        'LEFT JOIN MLENDERECO E WITH(NOLOCK) ON M.IDENDERECO = E.IDENDERE' +
        'CO'
      'LEFT JOIN MLINSTALL I WITH(NOLOCK) ON M.IDINSTALL = I.IDINSTALL'
      
        'LEFT JOIN MLPARCEIRO P WITH(NOLOCK) ON M.IDPARCEIRO = P.IDPARCEI' +
        'RO'
      'LEFT JOIN MLMCMKEEPALIVE K WITH(NOLOCK) ON K.IDMCM = M.IDMCM'
      'ORDER BY M.DSMCM')
    Left = 672
    Top = 728
    object qryRelMCMIDMCM: TFDAutoIncField
      DisplayLabel = 'ID'
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryRelMCMSNMCM: TStringField
      DisplayLabel = 'Serial'
      FieldName = 'SNMCM'
      Origin = 'SNMCM'
      Size = 32
    end
    object qryRelMCMDHINSTALACAO: TSQLTimeStampField
      DisplayLabel = 'Instala'#231#227'o'
      FieldName = 'DHINSTALACAO'
      Origin = 'DHINSTALACAO'
    end
    object qryRelMCMDHATIVACAO: TSQLTimeStampField
      DisplayLabel = 'Ativa'#231#227'o'
      FieldName = 'DHATIVACAO'
      Origin = 'DHATIVACAO'
    end
    object qryRelMCMDSMCM: TStringField
      DisplayLabel = 'MCM'
      FieldName = 'DSMCM'
      Origin = 'DSMCM'
      Size = 50
    end
    object qryRelMCMIP: TStringField
      FieldName = 'IP'
      Origin = 'IP'
      Size = 50
    end
    object qryRelMCMSTMCM: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STMCM'
      Origin = 'STMCM'
      ReadOnly = True
      Required = True
      Size = 8
    end
    object qryRelMCMUUIDMCM: TGuidField
      DisplayLabel = 'UUID'
      FieldName = 'UUIDMCM'
      Origin = 'UUIDMCM'
      Size = 38
    end
    object qryRelMCMAPROVACAOAUTOMATICA: TStringField
      DisplayLabel = 'Aprova'#231#227'o Autom'#225'tica?'
      FieldName = 'APROVACAOAUTOMATICA'
      Origin = 'APROVACAOAUTOMATICA'
      ReadOnly = True
      Required = True
      Size = 3
    end
    object qryRelMCMDSMODELOMCM: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'DSMODELOMCM'
      Origin = 'DSMODELOMCM'
      Size = 50
    end
    object qryRelMCMQTDBOX: TIntegerField
      DisplayLabel = 'Qtde. Box'
      FieldName = 'QTDBOX'
      Origin = 'QTDBOX'
    end
    object qryRelMCMDESCR: TStringField
      DisplayLabel = 'Parceiro'
      FieldName = 'DESCR'
      Origin = 'DESCR'
      Size = 100
    end
    object qryRelMCMREDE: TStringField
      DisplayLabel = 'Rede'
      FieldName = 'REDE'
      Origin = 'REDE'
      ReadOnly = True
      Required = True
      Size = 7
    end
    object qryRelMCMULTIMOKEEPALIVE: TSQLTimeStampField
      DisplayLabel = #218'ltimo KeepAlive'
      FieldName = 'ULTIMOKEEPALIVE'
      Origin = 'ULTIMOKEEPALIVE'
    end
  end
  object qryRelBoxDefeito: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      
        'SELECT DISTINCT  M.IDMCM, M.DSMCM, M.IP, B.IDBOX, B.TAG, NC.DSNO' +
        'TIFCODEEXT '
      'FROM MLNOTIFBOXDEFEITO BD WITH(NOLOCK)'
      'JOIN MLMCM M WITH(NOLOCK) ON M.IDMCM = BD.IDMCM'
      'JOIN MLBOX B WITH(NOLOCK) ON BD.IDBOX = B.IDBOX'
      'JOIN MLNOTIFCODE NC WITH(NOLOCK) ON NC.CDNOTIF = BD.CDNOTIF'
      'WHERE ISNULL(BD.BOXNORMALIZADO,0) = 0')
    Left = 760
    Top = 728
    object qryRelBoxDefeitoIDMCM: TFDAutoIncField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      ReadOnly = True
    end
    object qryRelBoxDefeitoDSMCM: TStringField
      DisplayLabel = 'MCM'
      FieldName = 'DSMCM'
      Origin = 'DSMCM'
      Size = 50
    end
    object qryRelBoxDefeitoIP: TStringField
      FieldName = 'IP'
      Origin = 'IP'
      Size = 50
    end
    object qryRelBoxDefeitoTAG: TIntegerField
      DisplayLabel = 'Box'
      FieldName = 'TAG'
      Origin = 'TAG'
    end
    object qryRelBoxDefeitoDSNOTIFCODEEXT: TStringField
      DisplayLabel = 'Tipo Erro'
      FieldName = 'DSNOTIFCODEEXT'
      Origin = 'DSNOTIFCODEEXT'
      Size = 300
    end
    object qryRelBoxDefeitoBOTAO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'BOTAO'
      Calculated = True
    end
    object qryRelBoxDefeitoIDBOX: TFDAutoIncField
      FieldName = 'IDBOX'
      Origin = 'IDBOX'
      ReadOnly = True
    end
    object qryRelBoxDefeitoBOTAO2: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'BOTAO2'
      Calculated = True
    end
  end
  object qryRelTransacao: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      
        'SELECT T.IDTRANSACAO, L.DHINICIO, L.DHFIM, ST.NOME STATUS, MCM.I' +
        'DMCM,  MCM.DSMCM, B.TAG, TB.DESCRICAO SIZE,  U.NMUSUARIO '
      'FROM MLTRANSACAO T WITH(NOLOCK)'
      
        'JOIN MLSTTRANSACAO ST WITH(NOLOCK) ON ( T.STTRANSACAO = ST.IDSTT' +
        'RANSACAO ) '
      
        'JOIN MLUSUARIO U WITH(NOLOCK) ON ( T.IDUSUARIODEST = U.IDUSUARIO' +
        ' ) '
      
        'JOIN MLLOCACAO L WITH(NOLOCK) ON ( T.IDTRANSACAO = L.IDTRANSACAO' +
        ' )'
      'JOIN MLBOX B WITH(NOLOCK) ON ( L.IDBOX = B.IDBOX ) '
      'JOIN MLMCM MCM WITH(NOLOCK) ON ( MCM.IDMCM = L.IDMCM )'
      
        'JOIN MLTAMANHOBOX TB WITH(NOLOCK) ON ( B.IDTAMANHOBOX = TB.IDTAM' +
        'ANHOBOX ) ')
    Left = 768
    Top = 784
    object qryRelTransacaoIDTRANSACAO: TFDAutoIncField
      DisplayLabel = 'Transa'#231#227'o'
      FieldName = 'IDTRANSACAO'
      Origin = 'IDTRANSACAO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryRelTransacaoDHINICIO: TSQLTimeStampField
      DisplayLabel = 'Data da Entrega'
      FieldName = 'DHINICIO'
      Origin = 'DHINICIO'
    end
    object qryRelTransacaoDHFIM: TSQLTimeStampField
      DisplayLabel = 'Data da Retirada'
      FieldName = 'DHFIM'
      Origin = 'DHFIM'
    end
    object qryRelTransacaoSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Size = 50
    end
    object qryRelTransacaoIDMCM: TFDAutoIncField
      DisplayLabel = 'ID Modulocker'
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      ReadOnly = True
    end
    object qryRelTransacaoDSMCM: TStringField
      DisplayLabel = 'Modulocker'
      FieldName = 'DSMCM'
      Origin = 'DSMCM'
      Size = 50
    end
    object qryRelTransacaoTAG: TIntegerField
      DisplayLabel = 'Box'
      FieldName = 'TAG'
      Origin = 'TAG'
    end
    object qryRelTransacaoSIZE: TStringField
      DisplayLabel = 'Tamanho'
      FieldName = 'SIZE'
      Origin = 'SIZE'
      Size = 50
    end
    object qryRelTransacaoNMUSUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'NMUSUARIO'
      Origin = 'NMUSUARIO'
      Size = 200
    end
  end
  object qryRelCredencial: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      'SELECT C.IDTRANSACAO, U.NMUSUARIO, U.TELEFONE'
      'FROM MLCREDENCIAL C WITH(NOLOCK)'
      'JOIN MLUSUARIO U WITH(NOLOCK) ON ( C.IDUSUARIO = U.IDUSUARIO )'
      'WHERE C.IDTRANSACAO = :IDTRANSACAO')
    Left = 648
    Top = 808
    ParamData = <
      item
        Name = 'IDTRANSACAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryRelCredencialIDTRANSACAO: TIntegerField
      DisplayLabel = 'Transa'#231#227'o'
      FieldName = 'IDTRANSACAO'
      Origin = 'IDTRANSACAO'
      Required = True
    end
    object qryRelCredencialNMUSUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'NMUSUARIO'
      Origin = 'NMUSUARIO'
      Size = 200
    end
    object qryRelCredencialTELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Origin = 'TELEFONE'
      Size = 30
    end
  end
  object qryParametroQrCode: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT * '
      'FROM MLMCMPARAMETER WITH(NOLOCK)'
      'WHERE IDMCM = :IDMCM AND CHAVE ='#39'VIEW QRCODE'#39)
    Left = 488
    Top = 304
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryParametroQrCodeIDMCM: TIntegerField
      FieldName = 'IDMCM'
      Origin = 'IDMCM'
      Required = True
    end
    object qryParametroQrCodeCHAVE: TStringField
      FieldName = 'CHAVE'
      Origin = 'CHAVE'
      Size = 300
    end
    object qryParametroQrCodeVALOR: TStringField
      FieldName = 'VALOR'
      Origin = 'VALOR'
      Size = 300
    end
  end
  object qryRelLogTransacao: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      
        'SELECT T.IDTRANSACAO, DATEADD(HOUR, -3,T.DHLOGTRANSACAO) DHLOGTR' +
        'ANSACAO, ST.NOME STATUS'
      'FROM MLLOGTRANSACAO T WITH(NOLOCK)'
      
        'JOIN MLSTTRANSACAO ST WITH(NOLOCK) ON ( T.IDSTTRANSACAO = ST.IDS' +
        'TTRANSACAO )'
      'WHERE T.IDTRANSACAO= :IDTRANSACAO'
      'ORDER BY T.IDLOGTRANSACAO DESC')
    Left = 872
    Top = 792
    ParamData = <
      item
        Name = 'IDTRANSACAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryRelLogTransacaoIDTRANSACAO: TIntegerField
      DisplayLabel = 'Transa'#231#227'o'
      FieldName = 'IDTRANSACAO'
      Origin = 'IDTRANSACAO'
      Required = True
    end
    object qryRelLogTransacaoDHLOGTRANSACAO: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DHLOGTRANSACAO'
      Origin = 'DHLOGTRANSACAO'
    end
    object qryRelLogTransacaoSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Size = 50
    end
  end
  object qryNotifMCM: TFDQuery
    CachedUpdates = True
    OnReconcileError = qryMCMReconcileError
    Connection = FDConnection
    SQL.Strings = (
      
        'SELECT TOP 5000 NM.IDNOTIFMCM, DATEADD(HOUR, -3, NM.DTCOMM) DTCO' +
        'MM, NG.DSNOTIFTAG, NC.DSNOTIFCODEEXT, B.TAG, CAST(NM.OBJ AS VARC' +
        'HAR(500)) OBJ'
      'FROM MLNOTIFMCM NM WITH(NOLOCK)'
      'JOIN MLNOTIFTYPE NT WITH(NOLOCK) ON NM.TPNOTIF = NT.TPNOTIF'
      'JOIN MLNOTIFTAG NG WITH(NOLOCK) ON NM.TGNOTIF = NG.TGNOTIF'
      'JOIN MLNOTIFCODE NC WITH(NOLOCK) ON NM.CDNOTIF = NC.CDNOTIF'
      'LEFT JOIN MLBOX B WITH(NOLOCK) ON NM.IDBOX = B.IDBOX'
      'WHERE NM.IDMCM = :IDMCM  '
      'ORDER BY NM.IDNOTIFMCM DESC')
    Left = 560
    Top = 712
    ParamData = <
      item
        Name = 'IDMCM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryNotifMCMIDNOTIFMCM: TFDAutoIncField
      DisplayLabel = 'ID'
      FieldName = 'IDNOTIFMCM'
      Origin = 'IDNOTIFMCM'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryNotifMCMDTCOMM: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DTCOMM'
      Origin = 'DTCOMM'
      ReadOnly = True
    end
    object qryNotifMCMDSNOTIFTAG: TStringField
      DisplayLabel = 'Tag'
      FieldName = 'DSNOTIFTAG'
      Origin = 'DSNOTIFTAG'
      Size = 300
    end
    object qryNotifMCMDSNOTIFCODEEXT: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DSNOTIFCODEEXT'
      Origin = 'DSNOTIFCODEEXT'
      Size = 300
    end
    object qryNotifMCMTAG: TIntegerField
      DisplayLabel = 'Box'
      FieldName = 'TAG'
      Origin = 'TAG'
    end
    object qryNotifMCMOBJ: TStringField
      FieldName = 'OBJ'
      Origin = 'OBJ'
      ReadOnly = True
      Size = 500
    end
  end
  object qryMCMNotify: TFDQuery
    ChangeAlerter = FDEventAlerter1
    ChangeAlertName = 'MLMCM'
    Connection = FDConnection
    SQL.Strings = (
      
        'SELECT IDMCM, SNMCM, DSMCM, IP, STMCM, IDINSTALL, APROVACAOAUTOM' +
        'ATICA, ISBROKER_MODULOCKER, FLBLOCKCADEIRANTE, CAHTAVALIDITYMIN '
      'FROM modulocker_condominios.dbo.MLMCM')
    Left = 632
    Top = 32
  end
  object FDEventAlerter1: TFDEventAlerter
    Connection = FDConnection
    SubscriptionName = 'admin'
    Options.AutoRegister = True
    OnAlert = FDEventAlerter1Alert
    Left = 744
    Top = 32
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'Forms'
    ScreenCursor = gcrHourGlass
    Left = 232
    Top = 16
  end
end
