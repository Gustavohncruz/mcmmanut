object frmMain: TfrmMain
  Left = 0
  Top = 0
  Caption = 'Modulocker Client'
  ClientHeight = 392
  ClientWidth = 858
  Color = clBtnFace
  DefaultMonitor = dmMainForm
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object MainMenu1: TMainMenu
    Left = 232
    Top = 96
    object Cadastro1: TMenuItem
      Caption = 'Cadastro'
      object Modulocker1: TMenuItem
        Caption = 'Modulocker'
        OnClick = Modulocker1Click
      end
      object Usurio1: TMenuItem
        Caption = 'Usu'#225'rio Modulocker'
        OnClick = Usurio1Click
      end
      object UsurioFrontend1: TMenuItem
        Caption = 'Usu'#225'rio Frontend'
        OnClick = UsurioFrontend1Click
      end
    end
    object Relatrio1: TMenuItem
      Caption = 'Relat'#243'rio'
      object Modulocker2: TMenuItem
        Caption = 'Modulocker'
        OnClick = Modulocker2Click
      end
      object BoxcomDefeito1: TMenuItem
        Caption = 'Box com Defeito'
        OnClick = BoxcomDefeito1Click
      end
      object Encomenda1: TMenuItem
        Caption = 'Encomenda'
        OnClick = Encomenda1Click
      end
    end
    object Ferramentas1: TMenuItem
      Caption = 'Ferramentas'
      object ImportarCadastrodeUsurios1: TMenuItem
        Caption = 'Importar Cadastro de Usu'#225'rios'
        OnClick = ImportarCadastrodeUsurios1Click
      end
    end
  end
  object RESTRequest1: TRESTRequest
    Client = RESTClient1
    Method = rmPOST
    Params = <>
    SynchronizedEvents = False
    Left = 240
    Top = 240
  end
  object RESTClient1: TRESTClient
    Params = <>
    HandleRedirects = True
    Left = 160
    Top = 200
  end
  object fdstnstrgjsnlnk1: TFDStanStorageJSONLink
    Left = 592
    Top = 312
  end
  object IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL
    MaxLineAction = maException
    Port = 0
    DefaultPort = 0
    SSLOptions.Method = sslvSSLv3
    SSLOptions.SSLVersions = [sslvSSLv3]
    SSLOptions.Mode = sslmUnassigned
    SSLOptions.VerifyMode = []
    SSLOptions.VerifyDepth = 0
    Left = 40
    Top = 224
  end
end
