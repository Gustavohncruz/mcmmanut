object frmRelBoxDefeito: TfrmRelBoxDefeito
  Left = 0
  Top = 0
  Caption = 'Box com Defeito'
  ClientHeight = 372
  ClientWidth = 842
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
    Width = 842
    Height = 49
    Align = alTop
    TabOrder = 0
    object btnPesqBoxDefeito: TSpeedButton
      Left = 297
      Top = 8
      Width = 109
      Height = 22
      Caption = 'Pesquisar'
      OnClick = btnPesqBoxDefeitoClick
    end
    object btnExcel: TSpeedButton
      Left = 412
      Top = 7
      Width = 109
      Height = 22
      Caption = 'Excel'
    end
    object edPesqBoxDefeito: TEdit
      Left = 0
      Top = 8
      Width = 291
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 0
    end
  end
  object dbgPesqBoxDefeito: TDBGrid
    Left = 0
    Top = 49
    Width = 842
    Height = 304
    Align = alClient
    DataSource = dsRelBoxDefeito
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnCellClick = dbgPesqBoxDefeitoCellClick
    OnDrawColumnCell = dbgPesqBoxDefeitoDrawColumnCell
    OnTitleClick = dbgPesqBoxDefeitoTitleClick
    Columns = <
      item
        Expanded = False
        FieldName = 'DSMCM'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TAG'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DSNOTIFCODEEXT'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BOTAO'
        Title.Caption = 'Normalizar Box'
        Width = 86
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BOTAO2'
        Title.Caption = 'Finalizar An'#225'lise'
        Visible = True
      end>
  end
  object sbRel: TStatusBar
    Left = 0
    Top = 353
    Width = 842
    Height = 19
    Panels = <
      item
        Alignment = taRightJustify
        Width = 100
      end>
  end
  object dsRelBoxDefeito: TDataSource
    DataSet = DM.qryRelBoxDefeito
    Left = 528
    Top = 112
  end
end
