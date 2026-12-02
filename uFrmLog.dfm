object frmLog: TfrmLog
  Left = 0
  Top = 0
  Caption = 'frmLog'
  ClientHeight = 546
  ClientWidth = 1341
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object SpeedButton1: TSpeedButton
    Left = 1188
    Top = 511
    Width = 145
    Height = 31
    Caption = 'Sair'
    OnClick = SpeedButton1Click
  end
  object lblDatabase: TLabel
    Left = 9
    Top = 512
    Width = 56
    Height = 13
    Caption = 'lblDatabase'
    Visible = False
  end
  object btnAtualizar: TSpeedButton
    Left = 1036
    Top = 511
    Width = 145
    Height = 31
    Caption = 'Atualizar'
    Visible = False
    OnClick = btnAtualizarClick
  end
  object DBGrid1: TDBGrid
    Left = 8
    Top = 8
    Width = 1325
    Height = 497
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnCellClick = DBGrid1CellClick
    OnDrawColumnCell = DBGrid1DrawColumnCell
  end
end
