object frmCadModulocker: TfrmCadModulocker
  Left = 274
  Top = -81
  Caption = 'Modulocker'
  ClientHeight = 461
  ClientWidth = 1170
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object pgcMCM: TPageControl
    Left = 0
    Top = 0
    Width = 1170
    Height = 420
    ActivePage = tsContratante
    Align = alClient
    TabOrder = 0
    OnChange = pgcMCMChange
    object tsContratante: TTabSheet
      Caption = 'Contratante'
      object Label1: TLabel
        Left = 450
        Top = 19
        Width = 70
        Height = 13
        Caption = 'Raz'#227'o Social  :'
      end
      object Label2: TLabel
        Left = 450
        Top = 49
        Width = 35
        Height = 13
        Caption = 'CNPJ  :'
      end
      object SpeedButton2: TSpeedButton
        Left = 1
        Top = 303
        Width = 121
        Height = 33
        Caption = 'Novo'
        OnClick = SpeedButton2Click
      end
      object SpeedButton4: TSpeedButton
        Left = 255
        Top = 303
        Width = 121
        Height = 33
        Caption = 'Cancelar'
        OnClick = SpeedButton4Click
      end
      object SpeedButton5: TSpeedButton
        Left = 128
        Top = 303
        Width = 121
        Height = 33
        Caption = 'Gravar'
        OnClick = SpeedButton5Click
      end
      object edtRazaoSocial: TDBEdit
        Left = 527
        Top = 16
        Width = 500
        Height = 21
        CharCase = ecUpperCase
        DataField = 'RAZAOSOCIAL'
        DataSource = DM.dsOwner
        TabOrder = 0
      end
      object DBEdit36: TDBEdit
        Left = 527
        Top = 43
        Width = 186
        Height = 21
        CharCase = ecUpperCase
        DataField = 'CNPJ'
        DataSource = DM.dsOwner
        TabOrder = 1
      end
      object GroupBox1: TGroupBox
        Left = 450
        Top = 80
        Width = 577
        Height = 145
        Caption = ' Endere'#231'o '
        TabOrder = 2
        object Label5: TLabel
          Left = 16
          Top = 32
          Width = 62
          Height = 13
          Caption = 'Logradouro :'
          FocusControl = DBEdit39
        end
        object Label6: TLabel
          Left = 351
          Top = 32
          Width = 44
          Height = 13
          Caption = 'N'#250'mero :'
          FocusControl = DBEdit40
        end
        object Label7: TLabel
          Left = 43
          Top = 56
          Width = 35
          Height = 13
          Caption = 'Bairro :'
          FocusControl = DBEdit41
        end
        object Label22: TLabel
          Left = 52
          Top = 115
          Width = 26
          Height = 13
          Caption = 'CEP :'
          FocusControl = DBEdit42
        end
        object Label32: TLabel
          Left = 33
          Top = 84
          Width = 40
          Height = 13
          Caption = 'Cidade :'
          FocusControl = DBEdit40
        end
        object DBEdit39: TDBEdit
          Left = 93
          Top = 28
          Width = 244
          Height = 21
          CharCase = ecUpperCase
          DataField = 'LOGRADOURO'
          DataSource = DM.dsOwnerEndereco
          TabOrder = 0
        end
        object DBEdit40: TDBEdit
          Left = 401
          Top = 27
          Width = 56
          Height = 21
          CharCase = ecUpperCase
          DataField = 'NUMERO'
          DataSource = DM.dsOwnerEndereco
          TabOrder = 1
        end
        object DBEdit41: TDBEdit
          Left = 92
          Top = 54
          Width = 245
          Height = 21
          CharCase = ecUpperCase
          DataField = 'BAIRRO'
          DataSource = DM.dsOwnerEndereco
          TabOrder = 2
        end
        object DBEdit42: TDBEdit
          Left = 92
          Top = 112
          Width = 108
          Height = 21
          CharCase = ecUpperCase
          DataField = 'CEP'
          DataSource = DM.dsOwnerEndereco
          TabOrder = 4
        end
        object DBLookupComboBox2: TDBLookupComboBox
          Left = 92
          Top = 81
          Width = 245
          Height = 21
          DataField = 'IDCIDADE'
          DataSource = DM.dsOwnerEndereco
          KeyField = 'IDCIDADE'
          ListField = 'DSCIDADE'
          ListSource = DM.dsCidade
          TabOrder = 3
        end
      end
      object DBGrid1: TDBGrid
        Left = 1
        Top = 16
        Width = 441
        Height = 281
        DataSource = DM.dsOwner
        TabOrder = 3
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = DBGrid4DrawColumnCell
      end
    end
    object tsInstalacao: TTabSheet
      Caption = 'Instala'#231#227'o'
      ImageIndex = 4
      object SpeedButton10: TSpeedButton
        Left = 3
        Top = 290
        Width = 121
        Height = 33
        Caption = 'Novo'
        OnClick = SpeedButton10Click
      end
      object SpeedButton11: TSpeedButton
        Left = 130
        Top = 290
        Width = 121
        Height = 33
        Caption = 'Gravar'
        OnClick = SpeedButton11Click
      end
      object SpeedButton12: TSpeedButton
        Left = 257
        Top = 290
        Width = 121
        Height = 33
        Caption = 'Cancelar'
        OnClick = SpeedButton12Click
      end
      object Label27: TLabel
        Left = 456
        Top = 8
        Width = 40
        Height = 13
        Caption = 'IDSITE :'
        FocusControl = edtSite
      end
      object Label33: TLabel
        Left = 456
        Top = 37
        Width = 53
        Height = 13
        Caption = 'Descri'#231#227'o :'
        FocusControl = DBEdit25
      end
      object DBGrid3: TDBGrid
        Left = 3
        Top = 3
        Width = 441
        Height = 281
        DataSource = DM.dsInstall
        TabOrder = 2
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = DBGrid4DrawColumnCell
      end
      object edtSite: TDBEdit
        Left = 523
        Top = 7
        Width = 169
        Height = 21
        CharCase = ecUpperCase
        DataField = 'IDSITE'
        DataSource = DM.dsInstall
        TabOrder = 0
      end
      object DBEdit25: TDBEdit
        Left = 523
        Top = 34
        Width = 294
        Height = 21
        CharCase = ecUpperCase
        DataField = 'DSINSTALL'
        DataSource = DM.dsInstall
        TabOrder = 1
      end
    end
    object tsMCM: TTabSheet
      Caption = 'MCM'
      ImageIndex = 1
      object GroupBox2: TGroupBox
        Left = 16
        Top = 240
        Width = 745
        Height = 128
        Caption = ' Endere'#231'o '
        TabOrder = 2
        object Label28: TLabel
          Left = 16
          Top = 32
          Width = 62
          Height = 13
          Caption = 'Logradouro :'
          FocusControl = DBEdit21
        end
        object Label29: TLabel
          Left = 351
          Top = 33
          Width = 44
          Height = 13
          Caption = 'N'#250'mero :'
          FocusControl = DBEdit22
        end
        object Label30: TLabel
          Left = 43
          Top = 56
          Width = 35
          Height = 13
          Caption = 'Bairro :'
          FocusControl = DBEdit23
        end
        object Label31: TLabel
          Left = 52
          Top = 107
          Width = 26
          Height = 13
          Caption = 'CEP :'
          FocusControl = DBEdit24
        end
        object Label4: TLabel
          Left = 38
          Top = 81
          Width = 40
          Height = 13
          Caption = 'Cidade :'
          FocusControl = DBEdit40
        end
        object SpeedButton13: TSpeedButton
          Left = 632
          Top = 98
          Width = 97
          Height = 22
          Caption = 'Salvar'
          OnClick = SpeedButton13Click
        end
        object DBEdit21: TDBEdit
          Left = 91
          Top = 28
          Width = 244
          Height = 21
          CharCase = ecUpperCase
          DataField = 'LOGRADOURO'
          DataSource = DM.dsMCMEndereco
          TabOrder = 0
        end
        object DBEdit22: TDBEdit
          Left = 401
          Top = 28
          Width = 56
          Height = 21
          CharCase = ecUpperCase
          DataField = 'NUMERO'
          DataSource = DM.dsMCMEndereco
          TabOrder = 1
        end
        object DBEdit23: TDBEdit
          Left = 91
          Top = 54
          Width = 245
          Height = 21
          CharCase = ecUpperCase
          DataField = 'BAIRRO'
          DataSource = DM.dsMCMEndereco
          TabOrder = 2
        end
        object DBEdit24: TDBEdit
          Left = 91
          Top = 104
          Width = 108
          Height = 21
          CharCase = ecUpperCase
          DataField = 'CEP'
          DataSource = DM.dsMCMEndereco
          TabOrder = 4
        end
        object DBLookupComboBox3: TDBLookupComboBox
          Left = 91
          Top = 79
          Width = 245
          Height = 21
          DataField = 'IDCIDADE'
          DataSource = DM.dsMCMEndereco
          KeyField = 'IDCIDADE'
          ListField = 'DSCIDADE'
          ListSource = DM.dsCidade
          TabOrder = 3
        end
      end
      object GroupBox3: TGroupBox
        Left = 767
        Top = 240
        Width = 392
        Height = 128
        Caption = 'Arm'#225'rio'
        TabOrder = 3
        object SpeedButton3: TSpeedButton
          Left = 331
          Top = 102
          Width = 54
          Height = 22
          Caption = '+'
          OnClick = SpeedButton3Click
        end
        object DBGrid2: TDBGrid
          Left = 2
          Top = 15
          Width = 388
          Height = 81
          Align = alTop
          DataSource = DM.dsModule
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
          OnDrawColumnCell = DBGrid4DrawColumnCell
          Columns = <
            item
              Expanded = False
              FieldName = 'DSMODULE'
              Title.Caption = 'Arm'#225'rio'
              Width = 130
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'DSTEMPLATEBOX'
              Title.Caption = 'Modelo'
              Width = 140
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'BRIDGEADDR'
              Title.Caption = 'BRIDGE ADDR'
              Visible = True
            end>
        end
      end
      object GroupBox4: TGroupBox
        Left = 16
        Top = 3
        Width = 745
        Height = 231
        Caption = ' Dados do MCM '
        TabOrder = 0
        object Label26: TLabel
          Left = 37
          Top = 197
          Width = 32
          Height = 13
          Caption = 'UUID :'
          FocusControl = DBEdit19
        end
        object Label23: TLabel
          Left = 31
          Top = 168
          Width = 38
          Height = 13
          Caption = 'Status :'
          FocusControl = DBEdit16
        end
        object Label20: TLabel
          Left = 47
          Top = 136
          Width = 22
          Height = 13
          Caption = 'Lat :'
          FocusControl = DBEdit13
        end
        object Label18: TLabel
          Left = 43
          Top = 105
          Width = 26
          Height = 13
          Caption = 'Obs :'
          FocusControl = DBEdit11
        end
        object Label15: TLabel
          Left = 48
          Top = 80
          Width = 25
          Height = 13
          Caption = 'UID :'
          FocusControl = DBEdit8
        end
        object Label12: TLabel
          Left = 20
          Top = 49
          Width = 48
          Height = 13
          Caption = 'Dt. Inst. :'
          FocusControl = DBEdit5
        end
        object Label8: TLabel
          Left = 32
          Top = 16
          Width = 41
          Height = 13
          Caption = 'IDMCM :'
          FocusControl = DBEdit1
        end
        object Label21: TLabel
          Left = 243
          Top = 136
          Width = 24
          Height = 13
          Caption = 'Lon :'
          FocusControl = DBEdit14
        end
        object Label25: TLabel
          Left = 347
          Top = 168
          Width = 121
          Height = 13
          Caption = 'Validade Credencial(min):'
          FocusControl = DBEdit18
        end
        object Label19: TLabel
          Left = 434
          Top = 80
          Width = 47
          Height = 13
          Caption = 'CONNID :'
          FocusControl = DBEdit12
        end
        object Label16: TLabel
          Left = 238
          Top = 77
          Width = 31
          Height = 13
          Caption = 'Seed :'
          FocusControl = DBEdit9
        end
        object Label13: TLabel
          Left = 202
          Top = 49
          Width = 67
          Height = 13
          Caption = 'Dt. Ativa'#231#227'o :'
          FocusControl = DBEdit6
        end
        object Label14: TLabel
          Left = 390
          Top = 48
          Width = 91
          Height = 13
          Caption = 'Dt. Desinstala'#231#227'o :'
          FocusControl = DBEdit7
        end
        object Label17: TLabel
          Left = 428
          Top = 16
          Width = 53
          Height = 13
          Caption = 'Descri'#231#227'o :'
          FocusControl = DBEdit10
        end
        object Label11: TLabel
          Left = 199
          Top = 16
          Width = 70
          Height = 13
          Caption = 'Serial Number:'
          FocusControl = DBEdit4
        end
        object Label9: TLabel
          Left = 446
          Top = 136
          Width = 17
          Height = 13
          Caption = 'IP :'
          FocusControl = DBEdit14
        end
        object Label34: TLabel
          Left = 411
          Top = 200
          Width = 57
          Height = 13
          Caption = 'Instala'#231#227'o :'
          FocusControl = DBEdit18
        end
        object SpeedButton1: TSpeedButton
          Left = 632
          Top = 195
          Width = 97
          Height = 22
          Caption = 'Salvar'
          OnClick = SpeedButton1Click
        end
        object DBEdit19: TDBEdit
          Left = 76
          Top = 195
          Width = 273
          Height = 21
          CharCase = ecUpperCase
          DataField = 'UUIDMCM'
          DataSource = DM.dsMCM
          TabOrder = 15
        end
        object DBEdit1: TDBEdit
          Left = 76
          Top = 13
          Width = 49
          Height = 21
          CharCase = ecUpperCase
          DataField = 'IDMCM'
          DataSource = DM.dsMCM
          Enabled = False
          TabOrder = 0
        end
        object DBEdit5: TDBEdit
          Left = 76
          Top = 46
          Width = 109
          Height = 21
          CharCase = ecUpperCase
          DataField = 'DHINSTALACAO'
          DataSource = DM.dsMCM
          TabOrder = 3
        end
        object DBEdit8: TDBEdit
          Left = 76
          Top = 74
          Width = 109
          Height = 21
          CharCase = ecUpperCase
          DataField = 'UID'
          DataSource = DM.dsMCM
          TabOrder = 6
        end
        object DBEdit11: TDBEdit
          Left = 76
          Top = 102
          Width = 662
          Height = 21
          CharCase = ecUpperCase
          DataField = 'OBS'
          DataSource = DM.dsMCM
          TabOrder = 9
        end
        object DBEdit13: TDBEdit
          Left = 76
          Top = 132
          Width = 109
          Height = 21
          CharCase = ecUpperCase
          DataField = 'LAT'
          DataSource = DM.dsMCM
          TabOrder = 10
        end
        object DBEdit16: TDBEdit
          Left = 76
          Top = 165
          Width = 133
          Height = 21
          CharCase = ecUpperCase
          DataField = 'STMCM'
          DataSource = DM.dsMCM
          TabOrder = 13
        end
        object DBEdit14: TDBEdit
          Left = 275
          Top = 131
          Width = 109
          Height = 21
          CharCase = ecUpperCase
          DataField = 'LON'
          DataSource = DM.dsMCM
          TabOrder = 11
        end
        object DBEdit18: TDBEdit
          Left = 480
          Top = 165
          Width = 110
          Height = 21
          CharCase = ecUpperCase
          DataField = 'CAHTAVALIDITYMIN'
          DataSource = DM.dsMCM
          TabOrder = 14
        end
        object DBEdit15: TDBEdit
          Left = 480
          Top = 131
          Width = 109
          Height = 21
          CharCase = ecUpperCase
          DataField = 'IP'
          DataSource = DM.dsMCM
          TabOrder = 12
        end
        object DBEdit12: TDBEdit
          Left = 489
          Top = 77
          Width = 109
          Height = 21
          CharCase = ecLowerCase
          DataField = 'CONNID'
          DataSource = DM.dsMCM
          TabOrder = 8
        end
        object DBEdit9: TDBEdit
          Left = 275
          Top = 74
          Width = 109
          Height = 21
          CharCase = ecUpperCase
          DataField = 'SEED'
          DataSource = DM.dsMCM
          TabOrder = 7
        end
        object DBEdit6: TDBEdit
          Left = 275
          Top = 45
          Width = 109
          Height = 21
          CharCase = ecUpperCase
          DataField = 'DHATIVACAO'
          DataSource = DM.dsMCM
          TabOrder = 4
        end
        object DBEdit7: TDBEdit
          Left = 489
          Top = 45
          Width = 109
          Height = 21
          CharCase = ecUpperCase
          DataField = 'DHDESINSTALACAO'
          DataSource = DM.dsMCM
          TabOrder = 5
        end
        object DBEdit10: TDBEdit
          Left = 489
          Top = 13
          Width = 247
          Height = 21
          CharCase = ecUpperCase
          DataField = 'DSMCM'
          DataSource = DM.dsMCM
          TabOrder = 2
        end
        object DBEdit4: TDBEdit
          Left = 273
          Top = 13
          Width = 113
          Height = 21
          CharCase = ecUpperCase
          DataField = 'SNMCM'
          DataSource = DM.dsMCM
          TabOrder = 1
        end
        object DBLookupComboBox4: TDBLookupComboBox
          Left = 481
          Top = 195
          Width = 145
          Height = 21
          DataField = 'IDINSTALL'
          DataSource = DM.dsMCM
          KeyField = 'IDINSTALL'
          ListField = 'IDSITE;DSINSTALL'
          ListSource = DM.dsInstall
          TabOrder = 16
        end
      end
      object GroupBox5: TGroupBox
        Left = 767
        Top = 3
        Width = 392
        Height = 231
        Caption = ' Complementos '
        TabOrder = 1
        object SpeedButton6: TSpeedButton
          Left = 7
          Top = 152
          Width = 162
          Height = 33
          Caption = 'Novo'
          OnClick = SpeedButton6Click
        end
        object Label3: TLabel
          Left = 200
          Top = 32
          Width = 72
          Height = 13
          Caption = 'Complemento :'
        end
        object SpeedButton7: TSpeedButton
          Left = 245
          Top = 53
          Width = 68
          Height = 22
          Caption = 'Gravar'
          OnClick = SpeedButton7Click
        end
        object SpeedButton8: TSpeedButton
          Left = 317
          Top = 53
          Width = 68
          Height = 22
          Caption = 'Cancelar'
          OnClick = SpeedButton8Click
        end
        object SpeedButton9: TSpeedButton
          Left = 7
          Top = 187
          Width = 162
          Height = 33
          Caption = 'Apagar'
          OnClick = SpeedButton9Click
        end
        object DBGrid4: TDBGrid
          Left = 7
          Top = 24
          Width = 162
          Height = 120
          DataSource = DM.dsMCMComplemento
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
          OnDrawColumnCell = DBGrid4DrawColumnCell
          Columns = <
            item
              Expanded = False
              FieldName = 'DSCOMPLEMENTO'
              Title.Caption = 'Descri'#231#227'o'
              Visible = True
            end>
        end
        object DBLookupComboBox1: TDBLookupComboBox
          Left = 278
          Top = 29
          Width = 105
          Height = 21
          DataField = 'IDTIPOCOMPLEMENTO'
          DataSource = DM.dsMCMComplemento
          KeyField = 'IDTIPOCOMPLEMENTO'
          ListField = 'DSCOMPLEMENTO'
          TabOrder = 1
        end
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 420
    Width = 1170
    Height = 41
    Align = alBottom
    TabOrder = 1
  end
end
