inherited frmUsuarioFrontend: TfrmUsuarioFrontend
  Caption = 'Usu'#225'rio Frontend'
  ClientWidth = 968
  ExplicitWidth = 984
  ExplicitHeight = 523
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlTitulo: TPanel
    Width = 968
    ExplicitWidth = 968
    inherited btnIncluir: TBitBtn
      OnClick = btnIncluirClick
    end
    inherited btnExcluir: TBitBtn
      OnClick = btnExcluirClick
    end
  end
  inherited pgcPrincipal: TPageControl
    Width = 968
    ExplicitWidth = 968
    inherited tsPesquisa: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 24
      ExplicitWidth = 960
      ExplicitHeight = 415
      inherited dbgPesquisa: TDBGrid
        Width = 960
        Columns = <
          item
            Expanded = False
            FieldName = 'IDUSUARIO'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOME'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TELEFONE'
            Width = 132
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LOGIN'
            Width = 179
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SENHA'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DSGRUPO'
            Width = 64
            Visible = True
          end>
      end
      inherited Panel4: TPanel
        Width = 960
        ExplicitWidth = 960
        inherited btnPesquisar: TSpeedButton
          OnClick = btnPesquisarClick
        end
        inherited edtPesquisar: TEdit
          OnKeyPress = edtPesquisarKeyPress
        end
      end
      inherited sbPesquisa: TStatusBar
        Width = 960
        ExplicitWidth = 960
      end
    end
    inherited tsManutencao: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 24
      ExplicitWidth = 960
      ExplicitHeight = 415
      object Label1: TLabel
        Left = 3
        Top = 8
        Width = 11
        Height = 13
        Caption = 'ID'
        FocusControl = DBEdit1
      end
      object Label2: TLabel
        Left = 87
        Top = 8
        Width = 27
        Height = 13
        Caption = 'Nome'
        FocusControl = DBEdit2
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 3
        Top = 100
        Width = 42
        Height = 13
        Caption = 'Telefone'
        FocusControl = dbeTelefone
      end
      object Label4: TLabel
        Left = 3
        Top = 48
        Width = 25
        Height = 13
        Caption = 'Login'
        FocusControl = dbeLogin
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 227
        Top = 48
        Width = 30
        Height = 13
        Caption = 'Senha'
        FocusControl = DBEdit5
      end
      object Label8: TLabel
        Left = 747
        Top = 49
        Width = 114
        Height = 13
        Caption = 'Alterar Senha no Login?'
      end
      object lblAlerta: TLabel
        Left = 3
        Top = 86
        Width = 213
        Height = 13
        Caption = 'Esse Login j'#225' est'#225' em uso por outro usu'#225'rio.'
        FocusControl = dbeLogin
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object DBEdit1: TDBEdit
        Left = 3
        Top = 24
        Width = 78
        Height = 21
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = clBtnFace
        DataField = 'IDUSUARIO'
        DataSource = dsPrincipal
        ReadOnly = True
        TabOrder = 0
      end
      object DBEdit2: TDBEdit
        Left = 87
        Top = 24
        Width = 540
        Height = 21
        CharCase = ecUpperCase
        DataField = 'NOME'
        DataSource = dsPrincipal
        TabOrder = 1
      end
      object dbeTelefone: TDBEdit
        Left = 3
        Top = 116
        Width = 206
        Height = 21
        DataField = 'TELEFONE'
        DataSource = dsPrincipal
        TabOrder = 2
        OnExit = dbeTelefoneExit
      end
      object dbeLogin: TDBEdit
        Left = 3
        Top = 64
        Width = 206
        Height = 21
        CharCase = ecLowerCase
        DataField = 'LOGIN'
        DataSource = dsPrincipal
        TabOrder = 3
        OnExit = dbeLoginExit
      end
      object DBEdit5: TDBEdit
        Left = 227
        Top = 64
        Width = 400
        Height = 21
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = clBtnFace
        DataField = 'SENHA'
        DataSource = dsPrincipal
        ReadOnly = True
        TabOrder = 4
      end
      object btnRedefinirSenha: TButton
        Left = 633
        Top = 62
        Width = 96
        Height = 25
        Caption = 'Redefinir Senha'
        TabOrder = 5
        OnClick = btnRedefinirSenhaClick
      end
      object DBLookupComboBox1: TDBLookupComboBox
        Left = 747
        Top = 66
        Width = 114
        Height = 21
        DataField = 'UPDATEPSW'
        DataSource = dsPrincipal
        KeyField = 'ID'
        ListField = 'NOME'
        ListSource = dslstSimNao
        NullValueKey = 48
        TabOrder = 6
      end
      object pgcGrupoUsuario: TPageControl
        Left = 0
        Top = 139
        Width = 960
        Height = 276
        ActivePage = tsGrupo
        Align = alBottom
        TabOrder = 7
        object tsGrupo: TTabSheet
          Caption = 'Grupo Usu'#225'rio'
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object GroupBox1: TGroupBox
            Left = 0
            Top = 137
            Width = 952
            Height = 111
            Align = alBottom
            Caption = 'Modulocker'
            TabOrder = 0
            object dbgMCM: TDBGrid
              Left = 2
              Top = 15
              Width = 948
              Height = 94
              Align = alClient
              DataSource = dsMCM
              ReadOnly = True
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'Tahoma'
              TitleFont.Style = []
              OnDrawColumnCell = dbgMCMDrawColumnCell
              Columns = <
                item
                  Expanded = False
                  FieldName = 'IDMCM'
                  Title.Caption = 'ID'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'DSMCM'
                  Title.Caption = 'Modulocker'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'IP'
                  Width = 164
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'UUIDMCM'
                  Title.Caption = 'UUID'
                  Width = 320
                  Visible = True
                end>
            end
          end
          object dbgGrupoUsuario: TDBGrid
            Left = 0
            Top = 30
            Width = 952
            Height = 107
            Align = alClient
            DataSource = dsGrupoUsuario
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
            OnDrawColumnCell = dbgGrupoUsuarioDrawColumnCell
            OnExit = dbgGrupoUsuarioExit
            OnKeyDown = dbgGrupoUsuarioKeyDown
            Columns = <
              item
                Expanded = False
                FieldName = 'IDGRUPOUSUARIO'
                Title.Caption = 'ID'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'DSGRUPO'
                Title.Caption = 'Grupo'
                Width = 358
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NOME'
                Title.Caption = 'Status'
                Width = 119
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'FLUSERADM_STR'
                Title.Caption = 'Administrador'
                Visible = True
              end>
          end
          object dblcbGrupoUsuario: TDBLookupComboBox
            Left = 85
            Top = 44
            Width = 356
            Height = 21
            DataField = 'IDGRUPOUSUARIO'
            DataSource = dsGrupoUsuario
            KeyField = 'IDGRUPOUSUARIO'
            ListField = 'DSGRUPO'
            ListSource = dslstGrupoUsuario
            TabOrder = 2
            Visible = False
            OnClick = dblcbGrupoUsuarioClick
          end
          object dblcbSimNaoADM: TDBLookupComboBox
            Left = 387
            Top = 88
            Width = 82
            Height = 21
            DataField = 'FLUSERADM'
            DataSource = dsGrupoUsuario
            KeyField = 'ID'
            ListField = 'NOME'
            ListSource = dslstSimNaoADM
            NullValueKey = 48
            TabOrder = 3
            Visible = False
          end
          object dblcbSimNaoStatus: TDBLookupComboBox
            Left = 503
            Top = 88
            Width = 82
            Height = 21
            DataField = 'STUSUARIO'
            DataSource = dsGrupoUsuario
            KeyField = 'IDSTUSUARIO'
            ListField = 'NOME'
            ListSource = dslstSimNaoStatus
            NullValueKey = 48
            TabOrder = 4
            Visible = False
          end
          object Panel7: TPanel
            Left = 0
            Top = 0
            Width = 952
            Height = 30
            Align = alTop
            BorderStyle = bsSingle
            TabOrder = 5
            object SpeedButton4: TSpeedButton
              Left = 6
              Top = 0
              Width = 34
              Height = 22
              Hint = 'Incluir Parametriza'#231#227'o da Regra'
              Flat = True
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000010000000100000000000000000000003E723B3E723B
                3E723B3E723B3E723B3E713B3A78393280323484353B7B3A3E713B3E723B3E72
                3B3E723B3E723B3E723B3E723B3E723B3E723B3E723B3E723B3F6E3C33893311
                A7191EBA2B38963C3E6C3B3E723B3E723B3E723B3E723B3E723B3E723B3E723B
                3E723B3E723B3E723B416A3E299E2A00C11108FC2237BA403F663A3E723B3E72
                3B3E723B3E723B3E723B3E723B3E723B3E723B3E723B3E723B416A3E2A9D2A00
                C71111F5283AB5413E663A3E723B3E723B3E723B3E723B3E723B3E723B3E723B
                3E723B3E723B3E723B416C3E2A9A2A00BC1009EE2137B23E3F673B3E723B3E72
                3B3E723B3E723B3E723B3F723C416F3D446C40446B40446A3F48644430913000
                A80C00D4162DA6353E5F393A68373A68363A68363C6D383D713A387637288229
                15921C15991D149F1D169E1E0DA41300860800B71131BF3C4DA64E4FAD5351AE
                5452AF564891483F793E3176300B871000950300B01200C81300CE1300C4120F
                A61E20A52E2EC93B3DE34C4AE95850EB5F54EF644CB152408240317B3112A01A
                00E41527FD3D52FF6260FF7044F9562FD73D2EB13B3CB04744C7514ED15B56D3
                6363D67055A55A437E433A7A393595393DBE4556BE5B69BB6D66B4695EE6684E
                F6603FD64E52B45950975357A05B5CA25F62A565528D524179403E713B3F6C3B
                3E653A39663537663331592D5FB56274FF8052E96150A551386233396B36396A
                35386A343B6D373D713A3E723B3E723B3E723B3E723B3E723B37663460BC6478
                FF865FE86B55A7583A68363E723B3E723B3E723B3E723B3E723B3E723B3E723B
                3E723B3E723B3E723B3866345DBA5E6DFC7967DE705BA45C386A353E723B3E72
                3B3E723B3E723B3E723B3E723B3E723B3E723B3E723B3E723B3866345CB65F72
                F67F7CDC8564A6653769333E723B3E723B3E723B3E723B3E723B3E723B3E723B
                3E723B3E723B3E723B3B6D384D904D61B56568AE6B528D523A6E373E723B3E72
                3B3E723B3E723B3E723B3E723B3E723B3E723B3E723B3E723B3D713A42793F47
                83464A82474379403D713A3E723B3E723B3E723B3E723B3E723B}
              ParentShowHint = False
              ShowHint = True
              OnClick = SpeedButton4Click
            end
            object SpeedButton10: TSpeedButton
              Left = 46
              Top = 2
              Width = 34
              Height = 22
              Hint = 'Excluir Relacionamento'
              Flat = True
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                1800000000000003000001000000010000000000000000000000FFFFFFFFFFFF
                FFFFFFC4905CD1AC87D1AC87D1AC87D1AC87D1AC87D1AC87D1AC87D1AC87BC84
                4DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC08C57D1AA85FFFBEFFFF1DFF7D6B1F1
                CBA1F4D3AEF6D5B0F4D3B0FEE9D1D4AF8BB47C43FFFFFFFFFFFFFFFFFFFFFFFF
                D1AC87FFFBF1F8CEA0F7CFA3ECB87FE3A86AEEC092AA6419E9B076AD6B26FEE5
                CBD1AC87FFFFFFFFFFFFFFFFFFFFFFFFD1AC87FFF6E8F6C48DF6C38DECBB84E3
                AA6EEEC394AF6B23ECB47B8C4A02FADCBCD1AC87FFFFFFFFFFFFFFFFFFFFFFFF
                D1AC87FFF6E8F6C58EF6C48FECBB84E3AA6EEEC394AF6B23ECB47B8F4D05FADC
                BDD1AC87FFFFFFFFFFFFFFFFFFFFFFFFD1AC87FFF5E8F6C58EF6C48FECBB84E3
                AA6EEEC394AF6B23ECB47B8F4D05FADCBDD1AC87FFFFFFFFFFFFFFFFFFFFFFFF
                D1AC87FFF5E8F6C58EF6C48FECBB84E3AA6EEEC394AF6B23ECB47B8F4D05FADC
                BDD1AC87FFFFFFFFFFFFFFFFFFFFFFFFD1AC87FFF6E8F6C58EF6C48FECBB84E3
                AA6EEEC394AF6B23ECB47B8F4D05FADCBDD1AC87FFFFFFFFFFFFFFFFFFFFFFFF
                D1AC87FFF5E8F6C58EF6C490EDBB85E4AB6FEFC495AF6B23EDB57C8F4D05FADC
                BDD1AC87FFFFFFFFFFFFFFFFFFFFFFFFD1AC87FFF7EBF6C792F6C188EAB67DE0
                A566E8B785B06C24E6AD748E4D05FDE0C1D1AC87FFFFFFFFFFFFFFFFFFFFFFFF
                D1AC87FCD8AFF3AB5FEEA961E7A762DFA160D19452C58643B370289C570DCEA2
                72D1AC87FFFFFFFFFFFFFFFFFFFFFFFFB37F4DFFE6C7FCEAD5FEF3E4FEF5EAFD
                F3E6FBF0E4FCEFE1F8E8D5EED5BBE0C3A2B17A45FFFFFFFFFFFFFFFFFFFFFFFF
                C69B71FFF9EDFFEDDAFBE5CDF3D8BAE9C8A3DEB78DD8AE81D5AB7EDAB58BEFDB
                C1C89E73FFFFFFFFFFFFFFFFFFFFFFFFB17A44FFEFDEFFF4E3FFECD4F7DFC2EE
                CFADE3C097DDB58CD8AF84DAB58DE7CBACB17A44FFFFFFFFFFFFFFFFFFFFFFFF
                DAB48BB7814CB8834FC49669C99E72CBA177C99F73C49769BE8D5EB37B46AF75
                3CC69768FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
              ParentShowHint = False
              ShowHint = True
              OnClick = SpeedButton10Click
            end
          end
        end
      end
    end
  end
  inherited dsPesquisa: TDataSource
    DataSet = DMUsuarioOffice.qryPesquisa
    Left = 460
    Top = 33
  end
  inherited dsPrincipal: TDataSource
    DataSet = DMUsuarioOffice.qryUsuario
  end
  object dslstSimNao: TDataSource
    DataSet = DMUsuarioOffice.qrylstSimNao
    OnStateChange = dsPrincipalStateChange
    Left = 612
    Top = 57
  end
  object dsGrupoUsuario: TDataSource
    DataSet = DMUsuarioOffice.qryGrupoUsuario
    OnStateChange = dsGrupoUsuarioStateChange
    Left = 692
    Top = 57
  end
  object dsMCM: TDataSource
    DataSet = DMUsuarioOffice.qryMCM
    OnStateChange = dsPrincipalStateChange
    Left = 796
    Top = 57
  end
  object dslstSimNaoADM: TDataSource
    DataSet = DMUsuarioOffice.qrylstSimNaoADM
    OnStateChange = dsPrincipalStateChange
    Left = 612
    Top = 169
  end
  object dslstSimNaoStatus: TDataSource
    DataSet = DMUsuarioOffice.qrylsStatusUsuario
    OnStateChange = dsPrincipalStateChange
    Left = 692
    Top = 161
  end
  object dslstGrupoUsuario: TDataSource
    DataSet = DMUsuarioOffice.qrylstGrupoUsuario
    OnStateChange = dsPrincipalStateChange
    Left = 500
    Top = 161
  end
end
