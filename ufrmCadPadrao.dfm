object frmCadPadrao: TfrmCadPadrao
  Left = 0
  Top = 0
  Caption = 'frmCadPadrao'
  ClientHeight = 484
  ClientWidth = 684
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
  object pnlTitulo: TPanel
    Left = 0
    Top = 0
    Width = 684
    Height = 41
    Align = alTop
    TabOrder = 0
    object btnIncluir: TBitBtn
      Left = -1
      Top = -1
      Width = 100
      Height = 42
      Caption = 'Incluir'
      TabOrder = 0
    end
    object btnCancelar: TBitBtn
      Left = 293
      Top = -1
      Width = 100
      Height = 42
      Caption = 'Cancelar'
      TabOrder = 1
      OnClick = btnCancelarClick
    end
    object btnExcluir: TBitBtn
      Left = 391
      Top = -1
      Width = 100
      Height = 42
      Caption = 'Excluir'
      TabOrder = 2
    end
    object btnSair: TBitBtn
      Left = 489
      Top = -1
      Width = 100
      Height = 42
      Caption = 'Sair'
      TabOrder = 3
      OnClick = btnSairClick
    end
    object btnSalvar: TBitBtn
      Left = 97
      Top = -1
      Width = 100
      Height = 42
      Caption = 'Salvar'
      TabOrder = 4
      OnClick = btnSalvarClick
    end
    object btnCopiar: TBitBtn
      Left = 195
      Top = -1
      Width = 100
      Height = 42
      Caption = 'Copiar'
      TabOrder = 5
    end
  end
  object pgcPrincipal: TPageControl
    Left = 0
    Top = 41
    Width = 684
    Height = 443
    ActivePage = tsPesquisa
    Align = alClient
    TabOrder = 1
    OnChange = pgcPrincipalChange
    object tsPesquisa: TTabSheet
      Caption = 'Pesquisa'
      object dbgPesquisa: TDBGrid
        Left = 0
        Top = 49
        Width = 676
        Height = 347
        Align = alClient
        DataSource = dsPesquisa
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgPesquisaDrawColumnCell
        OnDblClick = dbgPesquisaDblClick
      end
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 676
        Height = 49
        Align = alTop
        TabOrder = 1
        object btnPesquisar: TSpeedButton
          Left = 297
          Top = 8
          Width = 109
          Height = 22
          Caption = 'Pesquisar'
        end
        object edtPesquisar: TEdit
          Left = 0
          Top = 8
          Width = 291
          Height = 21
          CharCase = ecUpperCase
          TabOrder = 0
        end
      end
      object sbPesquisa: TStatusBar
        Left = 0
        Top = 396
        Width = 676
        Height = 19
        Panels = <
          item
            Alignment = taRightJustify
            Width = 100
          end>
      end
    end
    object tsManutencao: TTabSheet
      Caption = 'Manuten'#231#227'o'
      ImageIndex = 1
    end
  end
  object dsPesquisa: TDataSource
    Left = 468
    Top = 57
  end
  object dsPrincipal: TDataSource
    OnStateChange = dsPrincipalStateChange
    Left = 540
    Top = 57
  end
end
