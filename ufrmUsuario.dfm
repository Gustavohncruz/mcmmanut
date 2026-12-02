inherited frmUsuario: TfrmUsuario
  Caption = 'Usu'#225'rio Modulocker'
  ClientWidth = 972
  ExplicitWidth = 988
  ExplicitHeight = 523
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlTitulo: TPanel
    Width = 972
    ExplicitWidth = 972
    inherited btnIncluir: TBitBtn
      OnClick = btnIncluirClick
    end
    inherited btnCopiar: TBitBtn
      OnClick = btnCopiarClick
    end
  end
  inherited pgcPrincipal: TPageControl
    Width = 972
    ExplicitWidth = 972
    inherited tsPesquisa: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 24
      ExplicitWidth = 964
      ExplicitHeight = 415
      inherited dbgPesquisa: TDBGrid
        Width = 964
        Columns = <
          item
            Expanded = False
            FieldName = 'IDUSUARIO'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NMUSUARIO'
            Width = 209
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TELEFONE'
            Width = 98
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SYSTEMOP'
            Width = 106
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'VERSIONOP'
            Width = 156
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'FLCADEIRANTE_STR'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOTIFYWPP_STR'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SITUACAO'
            Width = 110
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'UUIDUSUARIO'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DTUPDATE'
            Width = 165
            Visible = True
          end>
      end
      inherited Panel4: TPanel
        Width = 964
        ExplicitWidth = 964
        inherited btnPesquisar: TSpeedButton
          OnClick = btnPesquisarClick
        end
        inherited edtPesquisar: TEdit
          OnKeyPress = edtPesquisarKeyPress
        end
      end
      inherited sbPesquisa: TStatusBar
        Width = 964
        ExplicitWidth = 964
      end
    end
    inherited tsManutencao: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 24
      ExplicitWidth = 964
      ExplicitHeight = 415
      object Label1: TLabel
        Left = 3
        Top = 7
        Width = 11
        Height = 13
        Caption = 'ID'
        FocusControl = DBEdit1
      end
      object Label2: TLabel
        Tag = 1
        Left = 91
        Top = 7
        Width = 36
        Height = 13
        Caption = 'Usu'#225'rio'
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
        Top = 58
        Width = 42
        Height = 13
        Caption = 'Telefone'
        FocusControl = dbeTelefone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 162
        Top = 58
        Width = 54
        Height = 13
        Caption = 'Sistema SO'
        FocusControl = DBEdit4
      end
      object Label5: TLabel
        Left = 272
        Top = 58
        Width = 50
        Height = 13
        Caption = 'Vers'#227'o SO'
        FocusControl = DBEdit5
      end
      object Label6: TLabel
        Left = 612
        Top = 7
        Width = 55
        Height = 13
        Caption = 'Atualiza'#231#227'o'
        FocusControl = DBEdit6
      end
      object Label7: TLabel
        Left = 353
        Top = 7
        Width = 25
        Height = 13
        Caption = 'UUID'
        FocusControl = DBEdit7
      end
      object Label8: TLabel
        Left = 3
        Top = 109
        Width = 66
        Height = 13
        Caption = 'Acessibilidade'
        FocusControl = dbeTelefone
      end
      object Label9: TLabel
        Left = 190
        Top = 109
        Width = 49
        Height = 13
        Caption = 'Whatsapp'
        FocusControl = dbeTelefone
      end
      object Label10: TLabel
        Left = 775
        Top = 7
        Width = 31
        Height = 13
        Caption = 'Status'
        FocusControl = dbeTelefone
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
        Tag = 1
        Left = 91
        Top = 24
        Width = 252
        Height = 21
        Hint = 'Usu'#225'rio'
        CharCase = ecUpperCase
        DataField = 'NMUSUARIO'
        DataSource = dsPrincipal
        TabOrder = 1
      end
      object dbeTelefone: TDBEdit
        Tag = 1
        Left = 3
        Top = 75
        Width = 149
        Height = 21
        Hint = 'Telefone'
        DataField = 'TELEFONE'
        DataSource = dsPrincipal
        TabOrder = 2
        OnExit = dbeTelefoneExit
      end
      object DBEdit4: TDBEdit
        Left = 162
        Top = 75
        Width = 100
        Height = 21
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = clBtnFace
        DataField = 'SYSTEMOP'
        DataSource = dsPrincipal
        ReadOnly = True
        TabOrder = 3
      end
      object DBEdit5: TDBEdit
        Left = 272
        Top = 75
        Width = 330
        Height = 21
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = clBtnFace
        DataField = 'VERSIONOP'
        DataSource = dsPrincipal
        ReadOnly = True
        TabOrder = 4
      end
      object DBEdit6: TDBEdit
        Left = 612
        Top = 24
        Width = 153
        Height = 21
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = clBtnFace
        DataField = 'DTUPDATE'
        DataSource = dsPrincipal
        ReadOnly = True
        TabOrder = 5
      end
      object DBEdit7: TDBEdit
        Left = 353
        Top = 24
        Width = 249
        Height = 21
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = clBtnFace
        DataField = 'UUIDUSUARIO'
        DataSource = dsPrincipal
        ReadOnly = True
        TabOrder = 6
      end
      object DBLookupComboBox1: TDBLookupComboBox
        Left = 3
        Top = 126
        Width = 177
        Height = 21
        DataField = 'FLCADEIRANTE'
        DataSource = dsPrincipal
        KeyField = 'ID'
        ListField = 'NOME'
        ListSource = dsSimNao
        NullValueKey = 48
        TabOrder = 7
      end
      object DBLookupComboBox2: TDBLookupComboBox
        Left = 190
        Top = 126
        Width = 177
        Height = 21
        DataField = 'NOTIFYWPP'
        DataSource = dsPrincipal
        KeyField = 'ID'
        ListField = 'NOME'
        ListSource = dsSimNao
        NullValueKey = 48
        TabOrder = 8
      end
      object DBLookupComboBox3: TDBLookupComboBox
        Left = 775
        Top = 24
        Width = 177
        Height = 21
        DataField = 'STUSUARIO'
        DataSource = dsPrincipal
        KeyField = 'IDSTUSUARIO'
        ListField = 'NOME'
        ListSource = dslsStatus
        TabOrder = 9
      end
      object pcMCM: TPageControl
        Left = 0
        Top = 153
        Width = 964
        Height = 262
        ActivePage = tsMCM
        Align = alBottom
        TabOrder = 10
        object tsMCM: TTabSheet
          Caption = 'Modulocker'
          object dbgMCM: TDBGrid
            Tag = 1
            Left = 0
            Top = 25
            Width = 956
            Height = 89
            Hint = 'Modulocker'
            Align = alTop
            DataSource = dsMCM
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
            OnDrawColumnCell = dbgMCMDrawColumnCell
            OnKeyDown = dbgMCMKeyDown
            Columns = <
              item
                Expanded = False
                FieldName = 'IDMCM'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'DSMCM'
                ReadOnly = True
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'FLUSERADM_STR'
                Title.Caption = 'Administrador'
                Width = 84
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NOME'
                Title.Caption = 'Status'
                Width = 136
                Visible = True
              end>
          end
          object GroupBox1: TGroupBox
            Left = 0
            Top = 114
            Width = 956
            Height = 120
            Align = alClient
            Caption = 'Complemento'
            TabOrder = 1
            object dbgComplemento: TDBGrid
              Left = 2
              Top = 15
              Width = 952
              Height = 103
              Align = alClient
              DataSource = dsComplemento
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'Tahoma'
              TitleFont.Style = []
              OnDrawColumnCell = dbgComplementoDrawColumnCell
              OnKeyDown = dbgComplementoKeyDown
              Columns = <
                item
                  Expanded = False
                  FieldName = 'DSCOMPLEMENTO'
                  ReadOnly = True
                  Title.Caption = 'Tipo'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'ORDEM'
                  Title.Caption = 'Ordem'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'VLCOMPLEMENTO'
                  Title.Caption = 'Valor'
                  Width = 64
                  Visible = True
                end>
            end
            object dblcbComplementoPadrao: TDBLookupComboBox
              Left = 268
              Top = 60
              Width = 117
              Height = 21
              DataField = 'VLCOMPLEMENTO'
              DataSource = dsComplemento
              KeyField = 'VLCOMPLEMENTO'
              ListField = 'VLCOMPLEMENTO'
              ListSource = dslsComplementoPadrao
              TabOrder = 1
              Visible = False
            end
          end
          object dblcbSimNaoADM: TDBLookupComboBox
            Left = 388
            Top = 196
            Width = 82
            Height = 21
            DataField = 'FLUSERADM'
            DataSource = dsMCM
            KeyField = 'ID'
            ListField = 'NOME'
            ListSource = dsSimNaoADM
            TabOrder = 2
            Visible = False
          end
          object dblcbStatusMCM: TDBLookupComboBox
            Left = 474
            Top = 196
            Width = 135
            Height = 21
            DataField = 'STUSUARIO'
            DataSource = dsMCM
            KeyField = 'IDSTUSUARIO'
            ListField = 'NOME'
            ListSource = dsStatusMCM
            TabOrder = 3
            Visible = False
          end
          object dblcbMCM: TDBLookupComboBox
            Left = 81
            Top = 44
            Width = 304
            Height = 21
            DataField = 'IDMCM'
            DataSource = dsMCM
            KeyField = 'IDMCM'
            ListField = 'DSMCM'
            ListSource = dslsMCM
            TabOrder = 4
            Visible = False
            OnClick = dblcbMCMClick
            OnExit = dblcbMCMExit
          end
          object Panel1: TPanel
            Left = 0
            Top = 0
            Width = 956
            Height = 25
            Align = alTop
            TabOrder = 5
            object sbAdicionaItem: TSpeedButton
              Left = 0
              Top = -1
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
              OnClick = sbAdicionaItemClick
            end
            object SpeedButton2: TSpeedButton
              Left = 40
              Top = -1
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
            end
          end
        end
      end
    end
  end
  inherited dsPesquisa: TDataSource
    DataSet = DMUsuario.qryPesquisa
  end
  inherited dsPrincipal: TDataSource
    DataSet = DMUsuario.qryUsuario
  end
  object dslsStatus: TDataSource
    DataSet = DMUsuario.qrylsStatusUsuario
    Left = 584
    Top = 160
  end
  object dsSimNao: TDataSource
    DataSet = DMUsuario.qrylstSimNao
    Left = 676
    Top = 65
  end
  object dsMCM: TDataSource
    DataSet = DMUsuario.qryMCM
    OnStateChange = dsMCMStateChange
    Left = 696
    Top = 160
  end
  object dsComplemento: TDataSource
    DataSet = DMUsuario.qryComplemento
    OnStateChange = dsComplementoStateChange
    OnDataChange = dsComplementoDataChange
    Left = 768
    Top = 160
  end
  object dsStatusMCM: TDataSource
    DataSet = DMUsuario.qrylsStatusMCM
    Left = 656
    Top = 192
  end
  object dsSimNaoADM: TDataSource
    DataSet = DMUsuario.qrylstSimNaoADM
    Left = 800
    Top = 240
  end
  object dslsMCM: TDataSource
    DataSet = DMUsuario.qrylsMCM
    Left = 512
    Top = 168
  end
  object dslsComplementoPadrao: TDataSource
    DataSet = DMUsuario.qrylsComplementoPadrao
    Left = 456
    Top = 184
  end
end
