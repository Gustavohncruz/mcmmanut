object frmBussinessModel: TfrmBussinessModel
  Left = 0
  Top = 0
  Caption = 'Bussiness Model'
  ClientHeight = 554
  ClientWidth = 590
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
  object btnCancelar: TSpeedButton
    Left = 333
    Top = 519
    Width = 121
    Height = 31
    Caption = 'Cancelar'
    OnClick = btnCancelarClick
  end
  object btnSalvar: TSpeedButton
    Left = 461
    Top = 519
    Width = 121
    Height = 31
    Caption = 'Salvar'
    OnClick = btnSalvarClick
  end
  object DBGrid1: TDBGrid
    Left = 8
    Top = 8
    Width = 574
    Height = 505
    DataSource = DM.dsParametroOperacional
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnDrawColumnCell = DBGrid1DrawColumnCell
    Columns = <
      item
        Expanded = False
        FieldName = 'CHAVE'
        Title.Caption = 'Parametro'
        Width = 280
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VALOR'
        Width = 250
        Visible = True
      end>
  end
end
