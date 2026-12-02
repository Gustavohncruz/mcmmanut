object frmModule: TfrmModule
  Left = 0
  Top = 0
  Caption = 'Arm'#225'rio'
  ClientHeight = 547
  ClientWidth = 306
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object SpeedButton1: TSpeedButton
    Left = 175
    Top = 491
    Width = 105
    Height = 38
    Caption = 'Adicionar'
    OnClick = SpeedButton1Click
  end
  object SpeedButton2: TSpeedButton
    Left = 64
    Top = 491
    Width = 105
    Height = 38
    Caption = 'Cancelar'
  end
  object Label35: TLabel
    Left = 24
    Top = 64
    Width = 53
    Height = 13
    Caption = 'Descri'#231#227'o :'
    FocusControl = DBEdit28
  end
  object Label36: TLabel
    Left = 24
    Top = 91
    Width = 65
    Height = 13
    Caption = 'Observa'#231#227'o: '
    FocusControl = DBEdit29
  end
  object Label1: TLabel
    Left = 24
    Top = 15
    Width = 41
    Height = 13
    Caption = 'Modelo: '
    FocusControl = DBEdit29
  end
  object Label2: TLabel
    Left = 24
    Top = 39
    Width = 36
    Height = 13
    Caption = 'Ordem:'
    FocusControl = DBEdit1
  end
  object DBEdit28: TDBEdit
    Left = 92
    Top = 62
    Width = 189
    Height = 21
    CharCase = ecUpperCase
    DataField = 'DSMODULE'
    DataSource = DM.dsModule
    TabOrder = 0
  end
  object DBEdit29: TDBEdit
    Left = 92
    Top = 87
    Width = 189
    Height = 21
    CharCase = ecUpperCase
    DataField = 'OBS'
    DataSource = DM.dsModule
    TabOrder = 1
  end
  object GroupBox1: TGroupBox
    Left = 24
    Top = 128
    Width = 257
    Height = 358
    Caption = 'Modelo'
    TabOrder = 3
    object pnlSite: TPanel
      Left = 2
      Top = 15
      Width = 253
      Height = 341
      Align = alClient
      Caption = 'pnlSite'
      TabOrder = 0
    end
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 92
    Top = 12
    Width = 189
    Height = 21
    DataField = 'IDTEMPLATEBOX'
    DataSource = DM.dsModule
    KeyField = 'IDTEMPLATEBOX'
    ListField = 'DSTEMPLATEBOX'
    ListSource = dslstTemplateBox
    TabOrder = 2
  end
  object DBEdit1: TDBEdit
    Left = 92
    Top = 37
    Width = 189
    Height = 21
    CharCase = ecUpperCase
    DataField = 'NRORDER'
    DataSource = DM.dsModule
    TabOrder = 4
  end
  object dsModule: TDataSource
    DataSet = DM.qryModule
    OnDataChange = dsModuleDataChange
    Left = 218
    Top = 175
  end
  object dslstTemplateBox: TDataSource
    DataSet = DM.qrylstTemplateBox
    OnDataChange = dsModuleDataChange
    Left = 130
    Top = 175
  end
end
