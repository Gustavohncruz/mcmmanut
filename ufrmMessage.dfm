object frmMessage: TfrmMessage
  Left = 0
  Top = 0
  Caption = 'Modulocker Manager'
  ClientHeight = 504
  ClientWidth = 730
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
    Left = 632
    Top = 463
    Width = 90
    Height = 31
    Caption = 'Sair'
    OnClick = SpeedButton1Click
  end
  object Memo1: TMemo
    Left = 8
    Top = 8
    Width = 714
    Height = 449
    Lines.Strings = (
      'Memo1')
    ReadOnly = True
    TabOrder = 0
  end
end
