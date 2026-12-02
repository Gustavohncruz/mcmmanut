object frmRelModulocker: TfrmRelModulocker
  Left = 0
  Top = 0
  Caption = 'Relat'#243'rio Modulocker'
  ClientHeight = 413
  ClientWidth = 834
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlPesq: TPanel
    Left = 0
    Top = 0
    Width = 834
    Height = 89
    Align = alTop
    TabOrder = 0
    object btnPesqModulocker: TSpeedButton
      Left = 4
      Top = 59
      Width = 109
      Height = 22
      Caption = 'Pesquisar'
      OnClick = btnPesqModulockerClick
    end
    object btnExcel: TSpeedButton
      Left = 128
      Top = 58
      Width = 109
      Height = 22
      Caption = 'Excel'
      OnClick = btnExcelClick
    end
    object Label1: TLabel
      Left = 4
      Top = 8
      Width = 24
      Height = 13
      Caption = 'Filtro'
    end
    object Label2: TLabel
      Left = 305
      Top = 8
      Width = 25
      Height = 13
      Caption = 'Rede'
    end
    object Label3: TLabel
      Left = 460
      Top = 8
      Width = 31
      Height = 13
      Caption = 'Status'
    end
    object edPesqParametro: TEdit
      Left = 4
      Top = 24
      Width = 291
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 0
    end
    object cmbRede: TComboBox
      Left = 305
      Top = 24
      Width = 145
      Height = 21
      ItemIndex = 0
      TabOrder = 1
      Text = 'Todos'
      Items.Strings = (
        'Todos'
        'OnLine'
        'OffLine')
    end
    object cmbStatus: TComboBox
      Left = 460
      Top = 24
      Width = 145
      Height = 21
      ItemIndex = 0
      TabOrder = 2
      Text = 'Todos'
      Items.Strings = (
        'Todos'
        'Ativo'
        'Exclu'#237'do')
    end
  end
  object dbgPesqModulocker: TDBGrid
    Left = 0
    Top = 89
    Width = 834
    Height = 305
    Align = alClient
    DataSource = dsRelMCM
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnDrawColumnCell = dbgPesqModulockerDrawColumnCell
    OnTitleClick = dbgPesqModulockerTitleClick
    Columns = <
      item
        Expanded = False
        FieldName = 'IDMCM'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SNMCM'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DHINSTALACAO'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DHATIVACAO'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DSMCM'
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IP'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STMCM'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'UUIDMCM'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'APROVACAOAUTOMATICA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DSMODELOMCM'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'QTDBOX'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DESCR'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'REDE'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ULTIMOKEEPALIVE'
        Width = 150
        Visible = True
      end>
  end
  object sbRel: TStatusBar
    Left = 0
    Top = 394
    Width = 834
    Height = 19
    Panels = <
      item
        Alignment = taRightJustify
        Width = 100
      end>
  end
  object SaveDialog: TSaveDialog
    Left = 544
    Top = 96
  end
  object dsRelMCM: TDataSource
    DataSet = DM.qryRelMCM
    Left = 664
    Top = 104
  end
  object FDQuery1: TFDQuery
    Left = 616
    Top = 64
  end
end
