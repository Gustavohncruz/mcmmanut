object frmRelTransacao: TfrmRelTransacao
  Left = 0
  Top = 0
  Caption = 'Encomendas'
  ClientHeight = 454
  ClientWidth = 872
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlPesq: TPanel
    Left = 0
    Top = 0
    Width = 872
    Height = 177
    Align = alTop
    TabOrder = 0
    object btnPesqTransacao: TSpeedButton
      Left = 495
      Top = 145
      Width = 109
      Height = 22
      Caption = 'Pesquisar'
      OnClick = btnPesqTransacaoClick
    end
    object Label1: TLabel
      Left = 313
      Top = 13
      Width = 31
      Height = 13
      Caption = 'Status'
    end
    object Label6: TLabel
      Left = 8
      Top = 13
      Width = 24
      Height = 13
      Caption = 'Filtro'
    end
    object btnExcel: TSpeedButton
      Left = 368
      Top = 145
      Width = 109
      Height = 22
      Caption = 'Excel'
      OnClick = btnExcelClick
    end
    object edPesqTransacao: TEdit
      Left = 8
      Top = 32
      Width = 291
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 0
    end
    object cbStatus: TComboBox
      Left = 313
      Top = 32
      Width = 145
      Height = 21
      TabOrder = 1
      Text = 'Aguardando Retirada'
      Items.Strings = (
        'Aguardando Retirada'
        'Expirada'
        'Retirada'
        'Cancelada'
        'Todos')
    end
    object grbEntrega: TGroupBox
      Left = 8
      Top = 77
      Width = 291
      Height = 62
      TabOrder = 2
      object Label2: TLabel
        Left = 8
        Top = 13
        Width = 54
        Height = 13
        Caption = 'Da Entrega'
      end
      object Label3: TLabel
        Left = 151
        Top = 13
        Width = 67
        Height = 13
        Caption = 'At'#233' a Entrega'
      end
      object dtDaEntrega: TDateTimePicker
        Left = 8
        Top = 32
        Width = 105
        Height = 21
        Date = 45510.950341620370000000
        Time = 45510.950341620370000000
        TabOrder = 0
      end
      object dtAteEntrega: TDateTimePicker
        Left = 151
        Top = 32
        Width = 105
        Height = 21
        Date = 45510.950341620370000000
        Time = 45510.950341620370000000
        TabOrder = 1
      end
    end
    object ckbEntrega: TCheckBox
      Left = 8
      Top = 67
      Width = 97
      Height = 17
      Caption = 'Data de Entrega'
      TabOrder = 3
      OnClick = ckbEntregaClick
    end
    object grbRetirada: TGroupBox
      Left = 313
      Top = 77
      Width = 291
      Height = 62
      TabOrder = 5
      object Label4: TLabel
        Left = 8
        Top = 13
        Width = 57
        Height = 13
        Caption = 'Da Retirada'
      end
      object Label5: TLabel
        Left = 151
        Top = 13
        Width = 70
        Height = 13
        Caption = 'At'#233' a Retirada'
      end
      object dtDaRetirada: TDateTimePicker
        Left = 8
        Top = 32
        Width = 105
        Height = 21
        Date = 45510.950341620370000000
        Time = 45510.950341620370000000
        TabOrder = 0
      end
      object dtAteRetirada: TDateTimePicker
        Left = 151
        Top = 32
        Width = 105
        Height = 21
        Date = 45510.950341620370000000
        Time = 45510.950341620370000000
        TabOrder = 1
      end
    end
    object ckbRetirada: TCheckBox
      Left = 313
      Top = 67
      Width = 103
      Height = 17
      Caption = 'Data da Retirada'
      TabOrder = 4
      OnClick = ckbRetiradaClick
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 177
    Width = 872
    Height = 277
    ActivePage = tsTransacao
    Align = alClient
    TabOrder = 1
    OnChange = PageControl1Change
    object tsTransacao: TTabSheet
      Caption = 'Encomendas'
      object dbgPesqTransacao: TDBGrid
        Left = 0
        Top = 0
        Width = 864
        Height = 230
        Align = alClient
        DataSource = dsRelTransacao
        PopupMenu = PopupMenu1
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgPesqTransacaoDrawColumnCell
        OnTitleClick = dbgPesqTransacaoTitleClick
        Columns = <
          item
            Expanded = False
            FieldName = 'IDTRANSACAO'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DHINICIO'
            Width = 115
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DHFIM'
            Width = 115
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'STATUS'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'IDMCM'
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
            FieldName = 'TAG'
            Width = 40
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SIZE'
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NMUSUARIO'
            Width = 250
            Visible = True
          end>
      end
      object sbRel: TStatusBar
        Left = 0
        Top = 230
        Width = 864
        Height = 19
        Panels = <
          item
            Alignment = taRightJustify
            Width = 100
          end>
      end
    end
    object tsCredencial: TTabSheet
      Caption = 'Credenciais'
      ImageIndex = 1
      object dbCredencial: TDBGrid
        Left = 0
        Top = 0
        Width = 864
        Height = 230
        Align = alClient
        DataSource = dsRelCredencial
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgPesqTransacaoDrawColumnCell
        OnTitleClick = dbCredencialTitleClick
        Columns = <
          item
            Expanded = False
            FieldName = 'IDTRANSACAO'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NMUSUARIO'
            Width = 300
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TELEFONE'
            Visible = True
          end>
      end
      object stCredencial: TStatusBar
        Left = 0
        Top = 230
        Width = 864
        Height = 19
        Panels = <
          item
            Alignment = taRightJustify
            Width = 100
          end>
      end
    end
    object tsLogTransacao: TTabSheet
      Caption = 'Log'
      ImageIndex = 2
      object dbgLogTransacao: TDBGrid
        Left = 0
        Top = 0
        Width = 864
        Height = 249
        Align = alClient
        DataSource = dsRelLogTransacao
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgPesqTransacaoDrawColumnCell
        OnTitleClick = dbgLogTransacaoTitleClick
        Columns = <
          item
            Expanded = False
            FieldName = 'IDTRANSACAO'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DHLOGTRANSACAO'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'STATUS'
            Width = 64
            Visible = True
          end>
      end
    end
  end
  object dsRelTransacao: TDataSource
    DataSet = DM.qryRelTransacao
    Left = 501
    Top = 112
  end
  object dsRelCredencial: TDataSource
    DataSet = DM.qryRelCredencial
    Left = 629
    Top = 104
  end
  object dsRelLogTransacao: TDataSource
    DataSet = DM.qryRelLogTransacao
    Left = 741
    Top = 112
  end
  object PopupMenu1: TPopupMenu
    Left = 500
    Top = 249
    object ExcluirdoModulocker1: TMenuItem
      Caption = 'Excluir do Modulocker e BackEnd'
      OnClick = ExcluirdoModulocker1Click
    end
    object ExcluirApenasdoBackEnd1: TMenuItem
      Caption = 'Excluir Apenas do BackEnd'
      OnClick = ExcluirApenasdoBackEnd1Click
    end
  end
end
