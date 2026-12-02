object frmImportarUsuario: TfrmImportarUsuario
  Left = 0
  Top = 0
  Caption = 'Importar Usu'#225'rios'
  ClientHeight = 725
  ClientWidth = 1010
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1010
    Height = 129
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 8
      Top = 62
      Width = 145
      Height = 13
      Caption = 'Selecione a Planilha a importar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 8
      Top = 16
      Width = 54
      Height = 13
      Caption = 'Modulocker'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 867
      Top = 36
      Width = 21
      Height = 13
      Caption = 'DDD'
    end
    object btnAbrir: TButton
      Left = 294
      Top = 79
      Width = 75
      Height = 25
      Caption = 'Abrir Planilha'
      TabOrder = 0
      OnClick = btnAbrirClick
    end
    object cmbModulocker: TJvDBSearchComboBox
      Left = 8
      Top = 35
      Width = 361
      Height = 21
      DataField = 'DSMCM'
      DataSource = dsMCM
      TabOrder = 1
      Text = 'cmbModulocker'
    end
    object edCaminhoPlanilha: TEdit
      Left = 8
      Top = 81
      Width = 280
      Height = 21
      TabOrder = 2
      Text = 'edCaminhoPlanilha'
    end
    object gbTipoComplemento1: TGroupBox
      Left = 392
      Top = 35
      Width = 217
      Height = 59
      TabOrder = 3
    end
    object ckbTipoComplemento1: TCheckBox
      Left = 392
      Top = 28
      Width = 113
      Height = 17
      Caption = 'Tipo Complemento 1'
      TabOrder = 4
    end
    object gbTipoComplemento2: TGroupBox
      Left = 624
      Top = 35
      Width = 217
      Height = 59
      TabOrder = 5
    end
    object ckbTipoComplemento2: TCheckBox
      Left = 624
      Top = 28
      Width = 113
      Height = 17
      Caption = 'Tipo Complemento 2'
      TabOrder = 6
    end
    object JvDBSearchComboBox1: TJvDBSearchComboBox
      Left = 400
      Top = 55
      Width = 193
      Height = 21
      DataField = 'DSCOMPLEMENTO'
      DataSource = dsTipoComplemento
      TabOrder = 7
      Text = 'cmbModulocker'
    end
    object JvDBSearchComboBox2: TJvDBSearchComboBox
      Left = 632
      Top = 55
      Width = 193
      Height = 21
      DataField = 'DSCOMPLEMENTO'
      DataSource = dsTipoComplemento2
      TabOrder = 8
      Text = 'cmbModulocker'
    end
    object edDDDPadrao: TEdit
      Left = 867
      Top = 55
      Width = 121
      Height = 21
      TabOrder = 9
      Text = '00'
    end
    object cbGerarTelefone: TCheckBox
      Left = 392
      Top = 106
      Width = 97
      Height = 17
      Caption = 'Gerar Telefone?'
      TabOrder = 10
    end
    object cbAtualizarTelefoneIgual: TCheckBox
      Left = 512
      Top = 106
      Width = 153
      Height = 17
      Caption = 'Atualizar Telefone Igual?'
      TabOrder = 11
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 129
    Width = 1010
    Height = 596
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 1
    object TabSheet1: TTabSheet
      Caption = 'TabSheet1'
      object GroupBox1: TGroupBox
        Left = 0
        Top = 216
        Width = 1002
        Height = 216
        Align = alTop
        Caption = 'Pr'#233'-Processamento'
        TabOrder = 0
        object grPreProcessamento: TDBGrid
          Left = 2
          Top = 15
          Width = 998
          Height = 168
          Align = alTop
          DataSource = dsPreProcessamento
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
          OnDrawColumnCell = grPreProcessamentoDrawColumnCell
        end
        object Panel2: TPanel
          Left = 2
          Top = 182
          Width = 998
          Height = 32
          Align = alBottom
          TabOrder = 1
          object edTotalPreProcessamento: TEdit
            Left = 8
            Top = 7
            Width = 65
            Height = 21
            TabOrder = 0
            Text = '0'
          end
          object edTotalNovo: TEdit
            Left = 104
            Top = 7
            Width = 65
            Height = 21
            Color = 8454016
            TabOrder = 1
            Text = '0'
          end
          object edTotalAlteracao: TEdit
            Left = 200
            Top = 7
            Width = 65
            Height = 21
            Color = 8454143
            TabOrder = 2
            Text = '0'
          end
        end
      end
      object GroupBox3: TGroupBox
        Left = 0
        Top = 0
        Width = 1002
        Height = 216
        Align = alTop
        Caption = 'Dados Planilha'
        TabOrder = 1
        object grPlanilha: TDBGrid
          Left = 2
          Top = 15
          Width = 998
          Height = 168
          Align = alTop
          DataSource = dsPlanilha
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
        end
        object Panel4: TPanel
          Left = 2
          Top = 182
          Width = 998
          Height = 32
          Align = alBottom
          TabOrder = 1
          object edTotalPlanilha: TEdit
            Left = 8
            Top = 5
            Width = 65
            Height = 21
            TabOrder = 0
            Text = '0'
          end
        end
      end
      object cbkTodasAlteracoes: TCheckBox
        Left = 3
        Top = 448
        Width = 134
        Height = 17
        Caption = 'Enviar Todas Altera'#231#245'es'
        TabOrder = 2
        OnClick = cbkTodasAlteracoesClick
      end
      object cbkTodosNovos: TCheckBox
        Left = 2
        Top = 471
        Width = 134
        Height = 17
        Caption = 'Enviar Todos Novos'
        TabOrder = 3
        OnClick = cbkTodosNovosClick
      end
      object cbkTodos: TCheckBox
        Left = 3
        Top = 494
        Width = 134
        Height = 17
        Caption = 'Enviar Todos'
        TabOrder = 4
        OnClick = cbkTodosClick
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'TabSheet2'
      ImageIndex = 1
      object Gauge1: TGauge
        Left = 0
        Top = 443
        Width = 1002
        Height = 20
        Align = alBottom
        Progress = 0
        ExplicitLeft = 2
        ExplicitTop = 262
        ExplicitWidth = 876
      end
      object GroupBox2: TGroupBox
        Left = 0
        Top = 0
        Width = 1002
        Height = 216
        Align = alTop
        Caption = 'Dados Processados'
        TabOrder = 0
        object DBGrid1: TDBGrid
          Left = 2
          Top = 15
          Width = 998
          Height = 168
          Align = alTop
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
        end
        object Panel3: TPanel
          Left = 2
          Top = 182
          Width = 998
          Height = 32
          Align = alBottom
          TabOrder = 1
          object Label3: TLabel
            Left = 78
            Top = 13
            Width = 4
            Height = 13
            Caption = '/'
          end
          object Button2: TButton
            Left = 872
            Top = 1
            Width = 75
            Height = 25
            Caption = 'Importar'
            TabOrder = 0
            OnClick = Button1Click
          end
          object Edit1: TEdit
            Left = 8
            Top = 5
            Width = 65
            Height = 21
            TabOrder = 1
            Text = '0'
          end
          object Edit2: TEdit
            Left = 88
            Top = 5
            Width = 65
            Height = 21
            TabOrder = 2
            Text = '0'
          end
        end
      end
      object Memo1: TMemo
        Left = 0
        Top = 463
        Width = 1002
        Height = 105
        Align = alBottom
        TabOrder = 1
      end
    end
  end
  object dsMCM: TDataSource
    DataSet = qryMCM
    Left = 648
    Top = 152
  end
  object qryMCM: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT MCM.*, IT.UUIDINTEGRADOR, IT.IDINTEGRADOR'
      'FROM MLMCM MCM WITH(NOLOCK)'
      'JOIN MLINSTALL I WITH(NOLOCK) ON MCM.IDINSTALL = I.IDINSTALL'
      
        'LEFT JOIN MLINTEGRADOR IT WITH(NOLOCK) ON I.IDINTEGRADOR = IT.ID' +
        'INTEGRADOR '
      'ORDER BY MCM.DSMCM')
    Left = 696
    Top = 154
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
    object qryMCMUUIDINTEGRADOR: TGuidField
      FieldName = 'UUIDINTEGRADOR'
      Origin = 'UUIDINTEGRADOR'
      Size = 38
    end
    object qryMCMIDINTEGRADOR: TFDAutoIncField
      FieldName = 'IDINTEGRADOR'
      Origin = 'IDINTEGRADOR'
      ReadOnly = True
    end
  end
  object OpenDialog: TOpenDialog
    DefaultExt = '*.xls'
    Left = 834
    Top = 32
  end
  object ADOConnection: TADOConnection
    LoginPrompt = False
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 64
    Top = 168
  end
  object DataSource: TDataSource
    DataSet = AdoQuery
    Left = 152
    Top = 168
  end
  object AdoQuery: TADOQuery
    Connection = ADOConnection
    Parameters = <>
    Left = 216
    Top = 168
  end
  object dsPlanilha: TDataSource
    DataSet = cdsPlanilha
    Left = 750
    Top = 64
  end
  object cdsPlanilha: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 702
    Top = 64
  end
  object dsTipoComplemento: TDataSource
    DataSet = qryTipoComplemento
    Left = 648
    Top = 216
  end
  object qryTipoComplemento: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT *'
      'FROM MLTIPOCOMPLEMENTO WITH(NOLOCK)')
    Left = 760
    Top = 218
    object qryTipoComplementoIDTIPOCOMPLEMENTO: TFDAutoIncField
      FieldName = 'IDTIPOCOMPLEMENTO'
      Origin = 'IDTIPOCOMPLEMENTO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryTipoComplementoDSCOMPLEMENTO: TStringField
      FieldName = 'DSCOMPLEMENTO'
      Origin = 'DSCOMPLEMENTO'
      Size = 30
    end
    object qryTipoComplementoUUIDTIPOCOMPLEMENTO: TGuidField
      FieldName = 'UUIDTIPOCOMPLEMENTO'
      Origin = 'UUIDTIPOCOMPLEMENTO'
      Size = 38
    end
  end
  object dsUsuario: TDataSource
    DataSet = qryUsuario
    Left = 632
    Top = 288
  end
  object qryUsuario: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT DISTINCT '
      
        'U.IDUSUARIO,U.UUIDUSUARIO,U.NMUSUARIO,U.TELEFONE,U.TOKEN,U.NOTIF' +
        'YWPP,'
      'E.IDENDERECO                '
      'FROM MLUSUARIO U WITH(NOLOCK) '
      
        'JOIN MLUSUARIO_MLENDERECO UE WITH(NOLOCK) ON ( UE.IDUSUARIO = U.' +
        'IDUSUARIO AND UE.IDMCM = IDMCM) '
      
        'JOIN MLENDERECO E WITH(NOLOCK) ON ( E.IDENDERECO = UE.IDENDERECO' +
        ' ) '
      'WHERE IDMCM=:IDMCM')
    Left = 688
    Top = 290
    ParamData = <
      item
        Name = 'IDMCM'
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
      Size = 200
    end
    object qryUsuarioTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'TELEFONE'
      Size = 30
    end
    object qryUsuarioTOKEN: TStringField
      FieldName = 'TOKEN'
      Origin = 'TOKEN'
      Size = 300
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
    object qryUsuarioIDENDERECO: TFDAutoIncField
      FieldName = 'IDENDERECO'
      Origin = 'IDENDERECO'
      ReadOnly = True
    end
  end
  object dsPreProcessamento: TDataSource
    DataSet = cdsPreProcessamento
    Left = 894
    Top = 288
  end
  object cdsPreProcessamento: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 774
    Top = 288
  end
  object qryComplemento: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT DISTINCT '
      
        'TC.DSCOMPLEMENTO,CO.VLCOMPLEMENTO, CO.RECEIVERID ,CO.ORDEM      ' +
        '          '
      'FROM MLCOMPLEMENTO CO  WITH(NOLOCK) '
      
        'JOIN MLTIPOCOMPLEMENTO TC WITH(NOLOCK) ON (CO.IDTIPOCOMPLEMENTO ' +
        '= TC.IDTIPOCOMPLEMENTO)'
      'WHERE CO.IDENDERECO=:IDENDERECO'
      'ORDER BY CO.ORDEM')
    Left = 688
    Top = 354
    ParamData = <
      item
        Name = 'IDENDERECO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryComplementoDSCOMPLEMENTO: TStringField
      FieldName = 'DSCOMPLEMENTO'
      Origin = 'DSCOMPLEMENTO'
      Size = 30
    end
    object qryComplementoVLCOMPLEMENTO: TStringField
      FieldName = 'VLCOMPLEMENTO'
      Origin = 'VLCOMPLEMENTO'
      Size = 50
    end
    object qryComplementoRECEIVERID: TIntegerField
      FieldName = 'RECEIVERID'
      Origin = 'RECEIVERID'
    end
    object qryComplementoORDEM: TIntegerField
      FieldName = 'ORDEM'
      Origin = 'ORDEM'
    end
  end
  object dsTipoComplemento2: TDataSource
    DataSet = qryTipoComplemento2
    Left = 368
    Top = 200
  end
  object qryTipoComplemento2: TFDQuery
    CachedUpdates = True
    Connection = DM.FDConnection
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      'SELECT *'
      'FROM MLTIPOCOMPLEMENTO WITH(NOLOCK)')
    Left = 480
    Top = 202
    object qryTipoComplemento2IDTIPOCOMPLEMENTO: TFDAutoIncField
      FieldName = 'IDTIPOCOMPLEMENTO'
      Origin = 'IDTIPOCOMPLEMENTO'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryTipoComplemento2DSCOMPLEMENTO: TStringField
      FieldName = 'DSCOMPLEMENTO'
      Origin = 'DSCOMPLEMENTO'
      Size = 30
    end
    object qryTipoComplemento2UUIDTIPOCOMPLEMENTO: TGuidField
      FieldName = 'UUIDTIPOCOMPLEMENTO'
      Origin = 'UUIDTIPOCOMPLEMENTO'
      Size = 38
    end
  end
end
