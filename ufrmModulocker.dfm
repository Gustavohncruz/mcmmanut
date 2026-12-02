object frmModulocker: TfrmModulocker
  Left = 0
  Top = 0
  Caption = 'Modulocker'
  ClientHeight = 719
  ClientWidth = 1370
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlTitulo: TPanel
    Left = 0
    Top = 0
    Width = 1370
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
      OnClick = btnIncluirClick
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
      OnClick = btnExcluirClick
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
  object pgcModulocker: TPageControl
    Left = 0
    Top = 41
    Width = 1370
    Height = 678
    ActivePage = tsPesquisa
    Align = alClient
    TabOrder = 1
    OnChange = pgcModulockerChange
    object tsPesquisa: TTabSheet
      Caption = 'Pesquisa'
      object dbgPesquisa: TDBGrid
        Left = 0
        Top = 49
        Width = 1362
        Height = 582
        Align = alClient
        DataSource = DM.dsPesquisa
        PopupMenu = PopupMenu1
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgPesquisaDrawColumnCell
        OnDblClick = dbgPesquisaDblClick
        OnTitleClick = dbgPesquisaTitleClick
        Columns = <
          item
            Expanded = False
            FieldName = 'IDMCM'
            Title.Caption = 'ID'
            Width = 39
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DSMCM'
            Width = 325
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'UUIDMCM'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DSMODELOMCM'
            Width = 45
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'STATUS'
            Width = 47
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'IDSITE'
            Width = 93
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LOGRADOURO'
            Width = 276
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NUMERO'
            Width = 54
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'COMPLEMENTO'
            Width = 74
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'BAIRRO'
            Width = 137
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CEP'
            Width = 58
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DSCIDADE'
            Width = 155
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'UF'
            Width = 36
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NMINTEGRADOR'
            Width = 138
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DSGRUPOUSUARIO'
            Width = 225
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'QTD_USUARIOS'
            Width = 64
            Visible = True
          end>
      end
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 1362
        Height = 49
        Align = alTop
        TabOrder = 1
        object btnPesquisar: TSpeedButton
          Left = 297
          Top = 8
          Width = 109
          Height = 22
          Caption = 'Pesquisar'
          OnClick = btnPesquisarClick
        end
        object edtPesquisar: TEdit
          Left = 0
          Top = 8
          Width = 291
          Height = 21
          CharCase = ecUpperCase
          TabOrder = 0
          OnKeyPress = edtPesquisarKeyPress
        end
      end
      object sbPesquisa: TStatusBar
        Left = 0
        Top = 631
        Width = 1362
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
      object pcDetalhe: TPageControl
        Left = 0
        Top = 0
        Width = 1362
        Height = 650
        ActivePage = tsOwner
        Align = alClient
        TabOrder = 0
        OnChange = pcDetalheChange
        object tsOwner: TTabSheet
          Caption = 'Owner'
          object Label15: TLabel
            Left = 4
            Top = 13
            Width = 63
            Height = 13
            Caption = 'Raz'#227'o Social '
            Color = clWhite
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label16: TLabel
            Left = 385
            Top = 13
            Width = 25
            Height = 13
            Caption = 'CNPJ'
            Color = clWhite
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object edtRazaoSocial: TDBEdit
            Left = 3
            Top = 32
            Width = 368
            Height = 21
            Hint = 'Raz'#227'o Social'
            CharCase = ecUpperCase
            DataField = 'RAZAOSOCIAL'
            DataSource = dsOwner
            TabOrder = 0
            OnExit = edtRazaoSocialExit
          end
          object GroupBox9: TGroupBox
            Left = 3
            Top = 59
            Width = 568
            Height = 216
            Caption = ' Endere'#231'o '
            TabOrder = 2
            object Label17: TLabel
              Left = 11
              Top = 24
              Width = 55
              Height = 13
              Caption = 'Logradouro'
              Color = clWhite
              FocusControl = DBEdit39
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label18: TLabel
              Left = 277
              Top = 24
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              Color = clWhite
              FocusControl = DBEdit40
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label19: TLabel
              Left = 11
              Top = 76
              Width = 28
              Height = 13
              Caption = 'Bairro'
              Color = clWhite
              FocusControl = DBEdit41
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label22: TLabel
              Left = 13
              Top = 125
              Width = 19
              Height = 13
              Caption = 'CEP'
              Color = clWhite
              FocusControl = DBEdit42
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label32: TLabel
              Left = 277
              Top = 76
              Width = 33
              Height = 13
              Caption = 'Cidade'
              FocusControl = DBEdit40
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object DBEdit39: TDBEdit
              Tag = 1
              Left = 11
              Top = 43
              Width = 244
              Height = 21
              Hint = 'Logradouro'
              CharCase = ecUpperCase
              DataField = 'LOGRADOURO'
              DataSource = DM.dsMCMEndereco
              TabOrder = 0
            end
            object DBEdit40: TDBEdit
              Tag = 1
              Left = 277
              Top = 43
              Width = 56
              Height = 21
              Hint = 'N'#250'mero'
              CharCase = ecUpperCase
              DataField = 'NUMERO'
              DataSource = DM.dsMCMEndereco
              TabOrder = 1
            end
            object DBEdit41: TDBEdit
              Tag = 1
              Left = 11
              Top = 93
              Width = 245
              Height = 21
              Hint = 'Bairro'
              CharCase = ecUpperCase
              DataField = 'BAIRRO'
              DataSource = DM.dsMCMEndereco
              TabOrder = 2
            end
            object DBEdit42: TDBEdit
              Tag = 1
              Left = 13
              Top = 142
              Width = 108
              Height = 21
              Hint = 'CEP'
              CharCase = ecUpperCase
              DataField = 'CEP'
              DataSource = DM.dsMCMEndereco
              TabOrder = 4
              OnExit = DBEdit42Exit
            end
            object DBLookupComboBox2: TDBLookupComboBox
              Tag = 1
              Left = 277
              Top = 93
              Width = 245
              Height = 21
              DataField = 'IDCIDADE'
              DataSource = DM.dsMCMEndereco
              KeyField = 'IDCIDADE'
              ListField = 'DSCIDADE'
              ListSource = dsCidade
              TabOrder = 3
            end
          end
          object edOwnerCNPJ: TEdit
            Left = 385
            Top = 32
            Width = 186
            Height = 21
            Hint = 'CNPJ'
            MaxLength = 14
            TabOrder = 1
            OnExit = edOwnerCNPJExit
          end
          object GroupBox2: TGroupBox
            Left = 595
            Top = 59
            Width = 494
            Height = 216
            Caption = ' Complementos '
            TabOrder = 3
            object btEditar: TSpeedButton
              Left = 438
              Top = 93
              Width = 34
              Height = 22
              Hint = 'Editar Relacionamento'
              Flat = True
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                1800000000000003000001000000010000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000383838
                3838380000000000000000000000000000000000000000000000000000000000
                000000000000000000000000003838383838387B7BE55656A600000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                7878E37979E47878E37676E20000000000000000000000000000000000000000
                000000000000000000000000000000007171DB7575E27575E27373E2B1796700
                0000000000000000000000000000000000000000000000000000000000000000
                0000007070E07171E1B17867B07764AD73600000000000000000000000000000
                00000000000000000000000000000000000000000000AE7462AF7562AE7360AC
                705DAA6C59000000000000000000000000000000000000000000000000000000
                000000000000000000B37E6DB27C6BAF7765AB6F5DA667530000000000000000
                00000000000000000000000000000000000000000000000000000000B17A69B9
                8778B98777B78676B07968000000000000000000000000000000000000000000
                000000000000000000000000000000B27E6DC19588C09487BF9386B37F6F0000
                0000000000000000000000000000000000000000000000000000000000000000
                0000B07B6AC8A397C8A397C8A397B17B6A000000000000000000000000000000
                000000000000000000000000000000000000000000B07A69D2B3AAD2B3AAAB72
                6184574A00000000000000000000000000000000000000000000000000000000
                0000000000000000AB7160AB71609E5D48000000000000000000000000000000
                000000000000000000000000000000000000000000000000000000A56D5D0000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000}
              ParentShowHint = False
              ShowHint = True
              OnClick = btEditarClick
            end
            object SpeedButton2: TSpeedButton
              Left = 438
              Top = 121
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
              OnClick = SpeedButton2Click
            end
            object SpeedButton3: TSpeedButton
              Left = 438
              Top = 149
              Width = 34
              Height = 22
              Hint = 'Salvar Regra'
              Enabled = False
              Glyph.Data = {
                36060000424D3606000000000000360400002800000020000000100000000100
                0800000000000002000000000000000000000001000000000000000000000000
                80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
                A6000020400000206000002080000020A0000020C0000020E000004000000040
                20000040400000406000004080000040A0000040C0000040E000006000000060
                20000060400000606000006080000060A0000060C0000060E000008000000080
                20000080400000806000008080000080A0000080C0000080E00000A0000000A0
                200000A0400000A0600000A0800000A0A00000A0C00000A0E00000C0000000C0
                200000C0400000C0600000C0800000C0A00000C0C00000C0E00000E0000000E0
                200000E0400000E0600000E0800000E0A00000E0C00000E0E000400000004000
                20004000400040006000400080004000A0004000C0004000E000402000004020
                20004020400040206000402080004020A0004020C0004020E000404000004040
                20004040400040406000404080004040A0004040C0004040E000406000004060
                20004060400040606000406080004060A0004060C0004060E000408000004080
                20004080400040806000408080004080A0004080C0004080E00040A0000040A0
                200040A0400040A0600040A0800040A0A00040A0C00040A0E00040C0000040C0
                200040C0400040C0600040C0800040C0A00040C0C00040C0E00040E0000040E0
                200040E0400040E0600040E0800040E0A00040E0C00040E0E000800000008000
                20008000400080006000800080008000A0008000C0008000E000802000008020
                20008020400080206000802080008020A0008020C0008020E000804000008040
                20008040400080406000804080008040A0008040C0008040E000806000008060
                20008060400080606000806080008060A0008060C0008060E000808000008080
                20008080400080806000808080008080A0008080C0008080E00080A0000080A0
                200080A0400080A0600080A0800080A0A00080A0C00080A0E00080C0000080C0
                200080C0400080C0600080C0800080C0A00080C0C00080C0E00080E0000080E0
                200080E0400080E0600080E0800080E0A00080E0C00080E0E000C0000000C000
                2000C0004000C0006000C0008000C000A000C000C000C000E000C0200000C020
                2000C0204000C0206000C0208000C020A000C020C000C020E000C0400000C040
                2000C0404000C0406000C0408000C040A000C040C000C040E000C0600000C060
                2000C0604000C0606000C0608000C060A000C060C000C060E000C0800000C080
                2000C0804000C0806000C0808000C080A000C080C000C080E000C0A00000C0A0
                2000C0A04000C0A06000C0A08000C0A0A000C0A0C000C0A0E000C0C00000C0C0
                2000C0C04000C0C06000C0C08000C0C0A000F0FBFF00A4A0A000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FDFDFDFDFDFD
                FDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFD9292EDED
                EDEDEDEDED9292FDFDFDFDFDA4A407070707070707A4A4FDFDFDFD92DBDB0889
                89F6F6080789D292FDFDFDA407F7F6A4A4F6F6F608A4F7A4FDFDFD92DBDBF689
                89F6F6F60789D292FDFDFDA407F7F6A4A4F6F6F608A4F7A4FDFDFD92DBDBF689
                8908F6F60889D292FDFDFDA407F7F6A4A4F6F6F6F6A4F7A4FDFDFD92DBDBF6F6
                0808F6F60889D292FDFDFDA407F7F6F6F6F6F6F6F6A4F7A4FDFDFD92DBDBDBE4
                E4DBDBDBDB920049FDFDFDA407F707070707F70707F707A4FDFDFD92DBE4EDED
                EDEDEDEDED000000FDFDFDA4F707070808080707080807A4FDFDFD92DBFFFFFF
                FFFFFFFFFF000000FDFDFDA407FFFFFFFFFFFFFFFFFF07A4FDFDFD92DBFFFFFF
                FFFFFFFFFF074949FDFDFDA407FFFFFFFFFFFFFFFFFF07A4FDFDFD92DBFF0707
                0707070707FFDB92FDFDFDA407FFF6F60808080808FF07A4FDFDFD92DBFFFFFF
                FFFFFFFFFFFFDB92FDFDFDA407FFFFFFFFFFFFFFFFFF07A4FDFDFD92DBFF0707
                0707070707FFDB92FDFDFDA407FF08080808080808FF07A4FDFDFD92DBFFFFFF
                FFFFFFFFFFFFDB92FDFDFDA407FFFFFFFFFFFFFFFFFF07A4FDFDFDFD92FFFFFF
                FFFFFFFFFFFF92FDFDFDFDFDA4FFFFFFFFFFFFFFFFFFA4FDFDFDFDFDFDFDFDFD
                FDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFD}
              NumGlyphs = 2
            end
            object sbAdicionaItem: TSpeedButton
              Left = 438
              Top = 24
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
            object DBGrid3: TDBGrid
              Left = 18
              Top = 52
              Width = 414
              Height = 141
              Hint = 'Complemento do Endere'#231'o do MCM'
              DataSource = dsMCMComplemento
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'Tahoma'
              TitleFont.Style = []
              Columns = <
                item
                  Expanded = False
                  FieldName = 'DSCOMPLEMENTO'
                  Title.Caption = 'Descri'#231#227'o'
                  Width = 313
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'ORDEM'
                  Title.Caption = 'Ordem'
                  Width = 66
                  Visible = True
                end>
            end
            object DBLookupComboBox11: TDBLookupComboBox
              Left = 18
              Top = 25
              Width = 414
              Height = 21
              KeyField = 'IDTIPOCOMPLEMENTO'
              ListField = 'DSCOMPLEMENTO'
              ListSource = dsTipoComplemento
              TabOrder = 1
            end
          end
        end
        object tsMCM: TTabSheet
          Caption = 'MCM'
          ImageIndex = 1
          object pgComplementos: TPageControl
            Left = 0
            Top = 265
            Width = 1354
            Height = 357
            ActivePage = tsArmario
            Align = alClient
            TabOrder = 0
            OnChange = pgComplementosChange
            object tsArmario: TTabSheet
              Caption = 'Arm'#225'rio'
              ImageIndex = 1
              object Panel3: TPanel
                Left = 0
                Top = 0
                Width = 553
                Height = 329
                Align = alLeft
                Caption = 'Panel3'
                TabOrder = 0
                object Panel7: TPanel
                  Left = 1
                  Top = 1
                  Width = 551
                  Height = 30
                  Align = alTop
                  TabOrder = 0
                  object SpeedButton4: TSpeedButton
                    Left = 6
                    Top = 4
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
                  object SpeedButton9: TSpeedButton
                    Left = 40
                    Top = 4
                    Width = 34
                    Height = 22
                    Hint = 'Editar Relacionamento'
                    Flat = True
                    Glyph.Data = {
                      36030000424D3603000000000000360000002800000010000000100000000100
                      1800000000000003000001000000010000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000383838
                      3838380000000000000000000000000000000000000000000000000000000000
                      000000000000000000000000003838383838387B7BE55656A600000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      7878E37979E47878E37676E20000000000000000000000000000000000000000
                      000000000000000000000000000000007171DB7575E27575E27373E2B1796700
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000007070E07171E1B17867B07764AD73600000000000000000000000000000
                      00000000000000000000000000000000000000000000AE7462AF7562AE7360AC
                      705DAA6C59000000000000000000000000000000000000000000000000000000
                      000000000000000000B37E6DB27C6BAF7765AB6F5DA667530000000000000000
                      00000000000000000000000000000000000000000000000000000000B17A69B9
                      8778B98777B78676B07968000000000000000000000000000000000000000000
                      000000000000000000000000000000B27E6DC19588C09487BF9386B37F6F0000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000B07B6AC8A397C8A397C8A397B17B6A000000000000000000000000000000
                      000000000000000000000000000000000000000000B07A69D2B3AAD2B3AAAB72
                      6184574A00000000000000000000000000000000000000000000000000000000
                      0000000000000000AB7160AB71609E5D48000000000000000000000000000000
                      000000000000000000000000000000000000000000000000000000A56D5D0000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000}
                    ParentShowHint = False
                    ShowHint = True
                  end
                  object btnExcluirArmario: TSpeedButton
                    Left = 74
                    Top = 4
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
                    OnClick = btnExcluirArmarioClick
                  end
                  object SpeedButton11: TSpeedButton
                    Left = 108
                    Top = 4
                    Width = 34
                    Height = 22
                    Hint = 'Salvar Regra'
                    Enabled = False
                    Glyph.Data = {
                      36060000424D3606000000000000360400002800000020000000100000000100
                      0800000000000002000000000000000000000001000000000000000000000000
                      80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
                      A6000020400000206000002080000020A0000020C0000020E000004000000040
                      20000040400000406000004080000040A0000040C0000040E000006000000060
                      20000060400000606000006080000060A0000060C0000060E000008000000080
                      20000080400000806000008080000080A0000080C0000080E00000A0000000A0
                      200000A0400000A0600000A0800000A0A00000A0C00000A0E00000C0000000C0
                      200000C0400000C0600000C0800000C0A00000C0C00000C0E00000E0000000E0
                      200000E0400000E0600000E0800000E0A00000E0C00000E0E000400000004000
                      20004000400040006000400080004000A0004000C0004000E000402000004020
                      20004020400040206000402080004020A0004020C0004020E000404000004040
                      20004040400040406000404080004040A0004040C0004040E000406000004060
                      20004060400040606000406080004060A0004060C0004060E000408000004080
                      20004080400040806000408080004080A0004080C0004080E00040A0000040A0
                      200040A0400040A0600040A0800040A0A00040A0C00040A0E00040C0000040C0
                      200040C0400040C0600040C0800040C0A00040C0C00040C0E00040E0000040E0
                      200040E0400040E0600040E0800040E0A00040E0C00040E0E000800000008000
                      20008000400080006000800080008000A0008000C0008000E000802000008020
                      20008020400080206000802080008020A0008020C0008020E000804000008040
                      20008040400080406000804080008040A0008040C0008040E000806000008060
                      20008060400080606000806080008060A0008060C0008060E000808000008080
                      20008080400080806000808080008080A0008080C0008080E00080A0000080A0
                      200080A0400080A0600080A0800080A0A00080A0C00080A0E00080C0000080C0
                      200080C0400080C0600080C0800080C0A00080C0C00080C0E00080E0000080E0
                      200080E0400080E0600080E0800080E0A00080E0C00080E0E000C0000000C000
                      2000C0004000C0006000C0008000C000A000C000C000C000E000C0200000C020
                      2000C0204000C0206000C0208000C020A000C020C000C020E000C0400000C040
                      2000C0404000C0406000C0408000C040A000C040C000C040E000C0600000C060
                      2000C0604000C0606000C0608000C060A000C060C000C060E000C0800000C080
                      2000C0804000C0806000C0808000C080A000C080C000C080E000C0A00000C0A0
                      2000C0A04000C0A06000C0A08000C0A0A000C0A0C000C0A0E000C0C00000C0C0
                      2000C0C04000C0C06000C0C08000C0C0A000F0FBFF00A4A0A000808080000000
                      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FDFDFDFDFDFD
                      FDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFD9292EDED
                      EDEDEDEDED9292FDFDFDFDFDA4A407070707070707A4A4FDFDFDFD92DBDB0889
                      89F6F6080789D292FDFDFDA407F7F6A4A4F6F6F608A4F7A4FDFDFD92DBDBF689
                      89F6F6F60789D292FDFDFDA407F7F6A4A4F6F6F608A4F7A4FDFDFD92DBDBF689
                      8908F6F60889D292FDFDFDA407F7F6A4A4F6F6F6F6A4F7A4FDFDFD92DBDBF6F6
                      0808F6F60889D292FDFDFDA407F7F6F6F6F6F6F6F6A4F7A4FDFDFD92DBDBDBE4
                      E4DBDBDBDB920049FDFDFDA407F707070707F70707F707A4FDFDFD92DBE4EDED
                      EDEDEDEDED000000FDFDFDA4F707070808080707080807A4FDFDFD92DBFFFFFF
                      FFFFFFFFFF000000FDFDFDA407FFFFFFFFFFFFFFFFFF07A4FDFDFD92DBFFFFFF
                      FFFFFFFFFF074949FDFDFDA407FFFFFFFFFFFFFFFFFF07A4FDFDFD92DBFF0707
                      0707070707FFDB92FDFDFDA407FFF6F60808080808FF07A4FDFDFD92DBFFFFFF
                      FFFFFFFFFFFFDB92FDFDFDA407FFFFFFFFFFFFFFFFFF07A4FDFDFD92DBFF0707
                      0707070707FFDB92FDFDFDA407FF08080808080808FF07A4FDFDFD92DBFFFFFF
                      FFFFFFFFFFFFDB92FDFDFDA407FFFFFFFFFFFFFFFFFF07A4FDFDFDFD92FFFFFF
                      FFFFFFFFFFFF92FDFDFDFDFDA4FFFFFFFFFFFFFFFFFFA4FDFDFDFDFDFDFDFDFD
                      FDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFD}
                    NumGlyphs = 2
                  end
                end
                object GroupBox1: TGroupBox
                  Left = 1
                  Top = 31
                  Width = 551
                  Height = 297
                  Align = alClient
                  TabOrder = 1
                  object dbgModelo: TDBGrid
                    Left = 2
                    Top = 15
                    Width = 547
                    Height = 78
                    Hint = 'Modelo de arm'#225'rio'
                    Align = alTop
                    DataSource = dsModule
                    TabOrder = 0
                    TitleFont.Charset = DEFAULT_CHARSET
                    TitleFont.Color = clWindowText
                    TitleFont.Height = -11
                    TitleFont.Name = 'Tahoma'
                    TitleFont.Style = []
                    OnDrawColumnCell = dbgPesquisaDrawColumnCell
                    Columns = <
                      item
                        Expanded = False
                        FieldName = 'DSMODULE'
                        Title.Caption = 'Arm'#225'rio'
                        Width = 230
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'DSTEMPLATEBOX'
                        Title.Caption = 'Modelo'
                        Width = 230
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'BRIDGEADDR'
                        Title.Caption = 'BRIDGE ADDR'
                        Visible = True
                      end>
                  end
                  object DBLookupComboBox: TDBLookupComboBox
                    Left = 40
                    Top = 152
                    Width = 145
                    Height = 21
                    DataField = 'IDPARAMETRO'
                    DataSource = DM.dsBox
                    KeyField = 'IDPARAMETRO'
                    ListField = 'DSPARAMETRO'
                    ListSource = DM.dsParametro
                    TabOrder = 1
                    Visible = False
                    OnExit = DBLookupComboBoxExit
                  end
                  object dbgBox: TDBGrid
                    Left = 2
                    Top = 93
                    Width = 547
                    Height = 202
                    Hint = 'Box do Arm'#225'rio'
                    Align = alClient
                    DataSource = dsBox
                    TabOrder = 2
                    TitleFont.Charset = DEFAULT_CHARSET
                    TitleFont.Color = clWindowText
                    TitleFont.Height = -11
                    TitleFont.Name = 'Tahoma'
                    TitleFont.Style = []
                    OnColExit = dbgBoxColExit
                    OnDrawColumnCell = dbgPesquisaDrawColumnCell
                    OnKeyPress = dbgBoxKeyPress
                    Columns = <
                      item
                        Expanded = False
                        FieldName = 'IDBOX'
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'TAG'
                        Title.Caption = 'Box'
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'PARAMETRO'
                        Width = 150
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'COLUNA'
                        Title.Caption = 'Coluna'
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'LINHA'
                        Title.Caption = 'Linha'
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'NUMERO'
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'TAMANHO'
                        Width = 60
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'LARGURA'
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'ALTURA'
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'PROFUNDIDADE'
                        Visible = True
                      end>
                  end
                  object btnBox: TButton
                    Left = 144
                    Top = 144
                    Width = 75
                    Height = 25
                    Caption = 'btnBox'
                    TabOrder = 3
                    Visible = False
                    OnClick = btnBoxClick
                  end
                end
              end
              object pnlSite: TPanel
                Left = 553
                Top = 0
                Width = 793
                Height = 329
                Align = alClient
                AutoSize = True
                TabOrder = 1
              end
            end
            object tsUsuario: TTabSheet
              Caption = 'Usu'#225'rios'
              ImageIndex = 2
              object DBGrid7: TDBGrid
                Left = 0
                Top = 43
                Width = 1346
                Height = 75
                Align = alClient
                DataSource = DM.dsUsuario
                PopupMenu = PopupMenuUsuarios
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
                OnDrawColumnCell = DBGrid7DrawColumnCell
                OnTitleClick = grdUsuarioTitleClick
                Columns = <
                  item
                    Expanded = False
                    FieldName = 'IDUSUARIO'
                    Title.Caption = 'ID'
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'NMUSUARIO'
                    Title.Caption = 'Nome'
                    Width = 359
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'TELEFONE'
                    Title.Caption = 'Telefone'
                    Width = 120
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'STATUSUSUARIO'
                    Title.Caption = 'Situa'#231#227'o'
                    Visible = True
                  end>
              end
              object Panel6: TPanel
                Left = 0
                Top = 0
                Width = 1346
                Height = 43
                Align = alTop
                TabOrder = 1
                object btnPesqUsuarios: TSpeedButton
                  Left = 333
                  Top = 8
                  Width = 109
                  Height = 22
                  Caption = 'Pesquisar'
                  OnClick = btnPesqUsuariosClick
                end
                object edPesqUsuarios: TEdit
                  Left = 0
                  Top = 8
                  Width = 327
                  Height = 21
                  CharCase = ecUpperCase
                  TabOrder = 0
                  OnKeyPress = edPesqUsuariosKeyPress
                end
              end
              object sbUsuario: TStatusBar
                Left = 0
                Top = 118
                Width = 1346
                Height = 19
                Panels = <
                  item
                    Alignment = taRightJustify
                    Width = 100
                  end>
              end
              object GroupBox6: TGroupBox
                Left = 0
                Top = 137
                Width = 1346
                Height = 192
                Align = alBottom
                Caption = 'Endere'#231'o'
                TabOrder = 3
                object Label34: TLabel
                  Left = 328
                  Top = 136
                  Width = 55
                  Height = 13
                  Caption = 'Logradouro'
                  FocusControl = DBEdit17
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlue
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  Visible = False
                end
                object Label40: TLabel
                  Left = 587
                  Top = 136
                  Width = 37
                  Height = 13
                  Caption = 'N'#250'mero'
                  FocusControl = DBEdit20
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlue
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  Visible = False
                end
                object Label46: TLabel
                  Left = 658
                  Top = 136
                  Width = 28
                  Height = 13
                  Caption = 'Bairro'
                  FocusControl = DBEdit21
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlue
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  Visible = False
                end
                object Label49: TLabel
                  Left = 909
                  Top = 136
                  Width = 33
                  Height = 13
                  Caption = 'Cidade'
                  FocusControl = DBEdit40
                  Visible = False
                end
                object Label50: TLabel
                  Left = 1116
                  Top = 136
                  Width = 19
                  Height = 13
                  Caption = 'CEP'
                  FocusControl = DBEdit22
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlue
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  Visible = False
                end
                object DBEdit17: TDBEdit
                  Left = 328
                  Top = 153
                  Width = 244
                  Height = 21
                  CharCase = ecUpperCase
                  DataField = 'LOGRADOURO'
                  TabOrder = 0
                  Visible = False
                end
                object DBEdit20: TDBEdit
                  Left = 587
                  Top = 153
                  Width = 56
                  Height = 21
                  CharCase = ecUpperCase
                  DataField = 'NUMERO'
                  DataSource = dsEnderecoUsuario
                  TabOrder = 1
                  Visible = False
                end
                object DBEdit21: TDBEdit
                  Left = 658
                  Top = 153
                  Width = 245
                  Height = 21
                  CharCase = ecUpperCase
                  DataField = 'BAIRRO'
                  DataSource = DM.dsMCMEndereco
                  TabOrder = 2
                  Visible = False
                end
                object DBLookupComboBox1: TDBLookupComboBox
                  Left = 909
                  Top = 153
                  Width = 192
                  Height = 21
                  DataField = 'IDCIDADE'
                  DataSource = dsEnderecoUsuario
                  KeyField = 'IDCIDADE'
                  ListField = 'DSCIDADE'
                  ListSource = dsCidade
                  TabOrder = 3
                  Visible = False
                end
                object DBEdit22: TDBEdit
                  Left = 1116
                  Top = 153
                  Width = 108
                  Height = 21
                  CharCase = ecUpperCase
                  DataField = 'CEP'
                  DataSource = DM.dsMCMEndereco
                  TabOrder = 4
                  Visible = False
                  OnExit = DBEdit42Exit
                end
                object GroupBox10: TGroupBox
                  Left = 7
                  Top = 18
                  Width = 565
                  Height = 171
                  Caption = ' Complementos '
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 5
                  object SpeedButton12: TSpeedButton
                    Left = 528
                    Top = 51
                    Width = 34
                    Height = 22
                    Hint = 'Editar Relacionamento'
                    Flat = True
                    Glyph.Data = {
                      36030000424D3603000000000000360000002800000010000000100000000100
                      1800000000000003000001000000010000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000383838
                      3838380000000000000000000000000000000000000000000000000000000000
                      000000000000000000000000003838383838387B7BE55656A600000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      7878E37979E47878E37676E20000000000000000000000000000000000000000
                      000000000000000000000000000000007171DB7575E27575E27373E2B1796700
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000007070E07171E1B17867B07764AD73600000000000000000000000000000
                      00000000000000000000000000000000000000000000AE7462AF7562AE7360AC
                      705DAA6C59000000000000000000000000000000000000000000000000000000
                      000000000000000000B37E6DB27C6BAF7765AB6F5DA667530000000000000000
                      00000000000000000000000000000000000000000000000000000000B17A69B9
                      8778B98777B78676B07968000000000000000000000000000000000000000000
                      000000000000000000000000000000B27E6DC19588C09487BF9386B37F6F0000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000B07B6AC8A397C8A397C8A397B17B6A000000000000000000000000000000
                      000000000000000000000000000000000000000000B07A69D2B3AAD2B3AAAB72
                      6184574A00000000000000000000000000000000000000000000000000000000
                      0000000000000000AB7160AB71609E5D48000000000000000000000000000000
                      000000000000000000000000000000000000000000000000000000A56D5D0000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000}
                    ParentShowHint = False
                    ShowHint = True
                    OnClick = SpeedButton12Click
                  end
                  object SpeedButton13: TSpeedButton
                    Left = 528
                    Top = 79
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
                    OnClick = SpeedButton13Click
                  end
                  object SpeedButton14: TSpeedButton
                    Left = 528
                    Top = 107
                    Width = 34
                    Height = 22
                    Hint = 'Salvar Regra'
                    Enabled = False
                    Glyph.Data = {
                      36060000424D3606000000000000360400002800000020000000100000000100
                      0800000000000002000000000000000000000001000000000000000000000000
                      80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
                      A6000020400000206000002080000020A0000020C0000020E000004000000040
                      20000040400000406000004080000040A0000040C0000040E000006000000060
                      20000060400000606000006080000060A0000060C0000060E000008000000080
                      20000080400000806000008080000080A0000080C0000080E00000A0000000A0
                      200000A0400000A0600000A0800000A0A00000A0C00000A0E00000C0000000C0
                      200000C0400000C0600000C0800000C0A00000C0C00000C0E00000E0000000E0
                      200000E0400000E0600000E0800000E0A00000E0C00000E0E000400000004000
                      20004000400040006000400080004000A0004000C0004000E000402000004020
                      20004020400040206000402080004020A0004020C0004020E000404000004040
                      20004040400040406000404080004040A0004040C0004040E000406000004060
                      20004060400040606000406080004060A0004060C0004060E000408000004080
                      20004080400040806000408080004080A0004080C0004080E00040A0000040A0
                      200040A0400040A0600040A0800040A0A00040A0C00040A0E00040C0000040C0
                      200040C0400040C0600040C0800040C0A00040C0C00040C0E00040E0000040E0
                      200040E0400040E0600040E0800040E0A00040E0C00040E0E000800000008000
                      20008000400080006000800080008000A0008000C0008000E000802000008020
                      20008020400080206000802080008020A0008020C0008020E000804000008040
                      20008040400080406000804080008040A0008040C0008040E000806000008060
                      20008060400080606000806080008060A0008060C0008060E000808000008080
                      20008080400080806000808080008080A0008080C0008080E00080A0000080A0
                      200080A0400080A0600080A0800080A0A00080A0C00080A0E00080C0000080C0
                      200080C0400080C0600080C0800080C0A00080C0C00080C0E00080E0000080E0
                      200080E0400080E0600080E0800080E0A00080E0C00080E0E000C0000000C000
                      2000C0004000C0006000C0008000C000A000C000C000C000E000C0200000C020
                      2000C0204000C0206000C0208000C020A000C020C000C020E000C0400000C040
                      2000C0404000C0406000C0408000C040A000C040C000C040E000C0600000C060
                      2000C0604000C0606000C0608000C060A000C060C000C060E000C0800000C080
                      2000C0804000C0806000C0808000C080A000C080C000C080E000C0A00000C0A0
                      2000C0A04000C0A06000C0A08000C0A0A000C0A0C000C0A0E000C0C00000C0C0
                      2000C0C04000C0C06000C0C08000C0C0A000F0FBFF00A4A0A000808080000000
                      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FDFDFDFDFDFD
                      FDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFD9292EDED
                      EDEDEDEDED9292FDFDFDFDFDA4A407070707070707A4A4FDFDFDFD92DBDB0889
                      89F6F6080789D292FDFDFDA407F7F6A4A4F6F6F608A4F7A4FDFDFD92DBDBF689
                      89F6F6F60789D292FDFDFDA407F7F6A4A4F6F6F608A4F7A4FDFDFD92DBDBF689
                      8908F6F60889D292FDFDFDA407F7F6A4A4F6F6F6F6A4F7A4FDFDFD92DBDBF6F6
                      0808F6F60889D292FDFDFDA407F7F6F6F6F6F6F6F6A4F7A4FDFDFD92DBDBDBE4
                      E4DBDBDBDB920049FDFDFDA407F707070707F70707F707A4FDFDFD92DBE4EDED
                      EDEDEDEDED000000FDFDFDA4F707070808080707080807A4FDFDFD92DBFFFFFF
                      FFFFFFFFFF000000FDFDFDA407FFFFFFFFFFFFFFFFFF07A4FDFDFD92DBFFFFFF
                      FFFFFFFFFF074949FDFDFDA407FFFFFFFFFFFFFFFFFF07A4FDFDFD92DBFF0707
                      0707070707FFDB92FDFDFDA407FFF6F60808080808FF07A4FDFDFD92DBFFFFFF
                      FFFFFFFFFFFFDB92FDFDFDA407FFFFFFFFFFFFFFFFFF07A4FDFDFD92DBFF0707
                      0707070707FFDB92FDFDFDA407FF08080808080808FF07A4FDFDFD92DBFFFFFF
                      FFFFFFFFFFFFDB92FDFDFDA407FFFFFFFFFFFFFFFFFF07A4FDFDFDFD92FFFFFF
                      FFFFFFFFFFFF92FDFDFDFDFDA4FFFFFFFFFFFFFFFFFFA4FDFDFDFDFDFDFDFDFD
                      FDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFD}
                    NumGlyphs = 2
                  end
                  object SpeedButton15: TSpeedButton
                    Left = 528
                    Top = 17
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
                    OnClick = SpeedButton15Click
                  end
                  object DBGrid2: TDBGrid
                    Left = 3
                    Top = 44
                    Width = 519
                    Height = 87
                    Hint = 'Complemento do Endere'#231'o do Usu'#225'rio'
                    DataSource = dsComplementoUsuario
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    TitleFont.Charset = DEFAULT_CHARSET
                    TitleFont.Color = clBlack
                    TitleFont.Height = -11
                    TitleFont.Name = 'Tahoma'
                    TitleFont.Style = []
                    Columns = <
                      item
                        Expanded = False
                        FieldName = 'DSCOMPLEMENTO'
                        Title.Caption = 'Descri'#231#227'o'
                        Width = 178
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'ORDEM'
                        Title.Caption = 'Ordem'
                        Width = 66
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'VLCOMPLEMENTO'
                        Title.Caption = 'Valor'
                        Visible = True
                      end>
                  end
                  object DBComboBox2: TDBComboBox
                    Left = 3
                    Top = 17
                    Width = 262
                    Height = 21
                    DataField = 'DSCOMPLEMENTO'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 1
                  end
                end
              end
            end
            object tsParametro: TTabSheet
              Caption = 'Par'#226'metro do MCM'
              ImageIndex = 3
              object pnlPesqParametro: TPanel
                Left = 0
                Top = 0
                Width = 1346
                Height = 49
                Align = alTop
                TabOrder = 0
                object btnPesqParametro: TSpeedButton
                  Left = 297
                  Top = 8
                  Width = 109
                  Height = 22
                  Caption = 'Pesquisar'
                  OnClick = btnPesqParametroClick
                end
                object edPesqParametro: TEdit
                  Left = 0
                  Top = 8
                  Width = 291
                  Height = 21
                  CharCase = ecUpperCase
                  TabOrder = 0
                end
              end
              object dbgPesqParametro: TDBGrid
                Left = 0
                Top = 49
                Width = 1346
                Height = 261
                Align = alClient
                DataSource = dsMCMParameter
                TabOrder = 1
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
                OnDrawColumnCell = dbgPesqParametroDrawColumnCell
                Columns = <
                  item
                    Expanded = False
                    FieldName = 'CHAVE'
                    ReadOnly = True
                    Title.Caption = 'Par'#226'metro'
                    Width = 300
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'VALOR'
                    Title.Caption = 'Valor'
                    Width = 100
                    Visible = True
                  end>
              end
              object sbParametro: TStatusBar
                Left = 0
                Top = 310
                Width = 1346
                Height = 19
                Panels = <
                  item
                    Alignment = taRightJustify
                    Width = 100
                  end>
              end
            end
            object tsParametroOperacional: TTabSheet
              Caption = 'Par'#226'metro Operacional'
              ImageIndex = 5
              object Panel1: TPanel
                Left = 0
                Top = 0
                Width = 1346
                Height = 49
                Align = alTop
                TabOrder = 0
                object btnPesqParametroOperacional: TSpeedButton
                  Left = 297
                  Top = 8
                  Width = 109
                  Height = 22
                  Caption = 'Pesquisar'
                  OnClick = btnPesqParametroOperacionalClick
                end
                object edPesqParametroOperacional: TEdit
                  Left = 0
                  Top = 8
                  Width = 291
                  Height = 21
                  CharCase = ecUpperCase
                  TabOrder = 0
                end
              end
              object dbgPesqParametroOperacional: TDBGrid
                Left = 0
                Top = 49
                Width = 1346
                Height = 261
                Align = alClient
                DataSource = dsParametroOperacional
                TabOrder = 1
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
                OnDrawColumnCell = dbgPesqParametroDrawColumnCell
                Columns = <
                  item
                    Expanded = False
                    FieldName = 'CHAVE'
                    ReadOnly = True
                    Title.Caption = 'Par'#226'metro'
                    Width = 300
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'VALOR'
                    Title.Caption = 'Valor'
                    Width = 100
                    Visible = True
                  end>
              end
              object sbParametroOperacional: TStatusBar
                Left = 0
                Top = 310
                Width = 1346
                Height = 19
                Panels = <
                  item
                    Alignment = taRightJustify
                    Width = 100
                  end>
              end
            end
            object tsEncomenda: TTabSheet
              Caption = 'Encomenda'
              ImageIndex = 4
              object GroupBox3: TGroupBox
                Left = 0
                Top = 0
                Width = 1346
                Height = 161
                Align = alTop
                Caption = ' Transa'#231#227'o '
                TabOrder = 0
                object grdEncomendas: TDBGrid
                  Left = 2
                  Top = 15
                  Width = 1342
                  Height = 144
                  Align = alClient
                  DataSource = DM.dsTransacao
                  PopupMenu = PopupMenuEncomendas
                  ReadOnly = True
                  TabOrder = 0
                  TitleFont.Charset = DEFAULT_CHARSET
                  TitleFont.Color = clWindowText
                  TitleFont.Height = -11
                  TitleFont.Name = 'Tahoma'
                  TitleFont.Style = []
                  OnDrawColumnCell = dbgPesquisaDrawColumnCell
                  OnTitleClick = grdEncomendasTitleClick
                  Columns = <
                    item
                      Expanded = False
                      FieldName = 'IDTRANSACAO'
                      Title.Caption = 'Transa'#231#227'o'
                      Width = 80
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'NMUSUARIO'
                      Title.Caption = 'Nome'
                      Width = 220
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'TELEFONE'
                      Title.Caption = 'Telefone'
                      Width = 130
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'STATUSTRANSACAO'
                      Title.Caption = 'ST'
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'DSSTTRANSACAO'
                      Title.Caption = 'Status'
                      Width = 180
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'DTINICIO'
                      Title.Caption = 'Dt. Inicio'
                      Width = 110
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'DTFIM'
                      Title.Caption = 'Dt. Fim'
                      Width = 110
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'BOX'
                      Title.Caption = 'Box'
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'TAMANHOBOX'
                      Title.Caption = 'Tamanho'
                      Width = 100
                      Visible = True
                    end>
                end
              end
              object GroupBox7: TGroupBox
                Left = 0
                Top = 161
                Width = 546
                Height = 168
                Align = alLeft
                Caption = ' Log Transa'#231#227'o '
                TabOrder = 1
                object DBGrid10: TDBGrid
                  Left = 2
                  Top = 15
                  Width = 542
                  Height = 151
                  Align = alClient
                  DataSource = DM.dsLogTransacao
                  ReadOnly = True
                  TabOrder = 0
                  TitleFont.Charset = DEFAULT_CHARSET
                  TitleFont.Color = clWindowText
                  TitleFont.Height = -11
                  TitleFont.Name = 'Tahoma'
                  TitleFont.Style = []
                  OnDrawColumnCell = dbgPesquisaDrawColumnCell
                  Columns = <
                    item
                      Expanded = False
                      FieldName = 'DATA_HORA'
                      Title.Caption = 'Data'
                      Width = 110
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'STATUSTRANSACAO'
                      Title.Caption = 'ST'
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'DSSTTRANSACAO'
                      Title.Caption = 'Status'
                      Width = 180
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'OBS'
                      Title.Caption = 'Obs'
                      Width = 80
                      Visible = True
                    end>
                end
              end
              object GroupBox8: TGroupBox
                Left = 547
                Top = 161
                Width = 799
                Height = 168
                Align = alRight
                Caption = ' Credencias '
                TabOrder = 2
                object DBGrid11: TDBGrid
                  Left = 2
                  Top = 15
                  Width = 795
                  Height = 151
                  Align = alClient
                  DataSource = DM.dsCredencial
                  ReadOnly = True
                  TabOrder = 0
                  TitleFont.Charset = DEFAULT_CHARSET
                  TitleFont.Color = clWindowText
                  TitleFont.Height = -11
                  TitleFont.Name = 'Tahoma'
                  TitleFont.Style = []
                  OnDrawColumnCell = dbgPesquisaDrawColumnCell
                  Columns = <
                    item
                      Expanded = False
                      FieldName = 'NOME'
                      Title.Caption = 'Nome'
                      Width = 340
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'TELEFONE'
                      Title.Caption = 'Telefone'
                      Width = 150
                      Visible = True
                    end>
                end
              end
            end
            object tsUltComunicacao: TTabSheet
              Caption = #218'ltima Comunica'#231#227'o'
              ImageIndex = 5
              object DBGrid12: TDBGrid
                Left = 0
                Top = 43
                Width = 1346
                Height = 286
                Align = alClient
                DataSource = dsNotifMCM
                ReadOnly = True
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
                OnDrawColumnCell = DBGrid12DrawColumnCell
                Columns = <
                  item
                    Expanded = False
                    FieldName = 'IDNOTIFMCM'
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'DTCOMM'
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'DSNOTIFTAG'
                    Width = 200
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'DSNOTIFCODEEXT'
                    Width = 200
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'TAG'
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'OBJ'
                    Title.Caption = 'Objeto'
                    Width = 200
                    Visible = True
                  end>
              end
              object Panel2: TPanel
                Left = 0
                Top = 0
                Width = 1346
                Height = 43
                Align = alTop
                TabOrder = 1
                object btnUltimaComunicacao: TSpeedButton
                  Left = 333
                  Top = 8
                  Width = 109
                  Height = 22
                  Caption = 'Pesquisar'
                  OnClick = btnUltimaComunicacaoClick
                end
                object edPesqUltimaComunicacao: TEdit
                  Left = 0
                  Top = 8
                  Width = 327
                  Height = 21
                  CharCase = ecUpperCase
                  TabOrder = 0
                  OnKeyPress = edPesqUsuariosKeyPress
                end
              end
            end
          end
          object Panel5: TPanel
            Left = 0
            Top = 0
            Width = 1354
            Height = 265
            Align = alTop
            TabOrder = 1
            object Label26: TLabel
              Left = 405
              Top = 90
              Width = 25
              Height = 13
              Caption = 'UUID'
              FocusControl = DBEdit19
            end
            object Label21: TLabel
              Left = 8
              Top = 224
              Width = 58
              Height = 13
              Caption = 'Observa'#231#227'o'
              FocusControl = DBEdit18
            end
            object Label25: TLabel
              Left = 380
              Top = 48
              Width = 50
              Height = 13
              Caption = 'Instala'#231#227'o'
              FocusControl = DBEdit16
            end
            object Label28: TLabel
              Left = 8
              Top = 48
              Width = 68
              Height = 13
              Caption = 'ID Modulocker'
              FocusControl = DBEdit15
            end
            object Label30: TLabel
              Left = 775
              Top = 90
              Width = 117
              Height = 13
              Caption = 'Validade Credencial(min)'
              FocusControl = DBEdit23
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label35: TLabel
              Left = 504
              Top = 48
              Width = 42
              Height = 13
              Caption = 'Ativa'#231#227'o'
              FocusControl = DBEdit28
            end
            object Label36: TLabel
              Left = 628
              Top = 48
              Width = 66
              Height = 13
              Caption = 'Desinstala'#231#227'o'
              FocusControl = DBEdit29
            end
            object Label37: TLabel
              Left = 85
              Top = 48
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = DBEdit30
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label38: TLabel
              Left = 8
              Top = 90
              Width = 66
              Height = 13
              Caption = 'Serial Number'
              FocusControl = DBEdit31
            end
            object Label39: TLabel
              Left = 653
              Top = 90
              Width = 10
              Height = 13
              Caption = 'IP'
            end
            object Label48: TLabel
              Left = 750
              Top = 48
              Width = 31
              Height = 13
              Caption = 'Status'
              FocusControl = DBEdit29
            end
            object Label20: TLabel
              Left = 897
              Top = 47
              Width = 114
              Height = 13
              Caption = 'Aprova'#231#227'o Autom'#225'tica?'
              FocusControl = DBEdit31
            end
            object Label23: TLabel
              Left = 579
              Top = 134
              Width = 39
              Height = 13
              Caption = 'Parceiro'
              FocusControl = DBEdit29
            end
            object Label24: TLabel
              Left = 758
              Top = 136
              Width = 54
              Height = 13
              Caption = 'Modalidade'
              FocusControl = DBEdit29
            end
            object Label29: TLabel
              Left = 178
              Top = 180
              Width = 81
              Height = 13
              Caption = 'Tipo de Contrato'
              FocusControl = DBEdit29
            end
            object Label31: TLabel
              Left = 346
              Top = 180
              Width = 76
              Height = 13
              Caption = 'Tipo de Portaria'
              FocusControl = DBEdit29
            end
            object lblValidade: TLabel
              Left = 910
              Top = 112
              Width = 3
              Height = 13
            end
            object Label1: TLabel
              Left = 234
              Top = 90
              Width = 40
              Height = 13
              Caption = 'Etiqueta'
              FocusControl = DBEdit1
            end
            object Label2: TLabel
              Left = 8
              Top = 136
              Width = 82
              Height = 13
              Caption = 'Modo de Entrega'
              FocusControl = DBEdit31
            end
            object Label3: TLabel
              Left = 235
              Top = 136
              Width = 59
              Height = 13
              Caption = 'Modo Sirene'
              FocusControl = DBEdit31
            end
            object Label4: TLabel
              Left = 403
              Top = 134
              Width = 76
              Height = 13
              Caption = 'Tipo de Entrega'
              FocusControl = DBEdit31
            end
            object Label5: TLabel
              Left = 8
              Top = 180
              Width = 93
              Height = 13
              Caption = 'Visualizar o QrCode'
              FocusControl = DBEdit31
            end
            object Label6: TLabel
              Left = 513
              Top = 180
              Width = 76
              Height = 13
              Caption = 'Tipo de Portaria'
              FocusControl = DBEdit29
              Visible = False
            end
            object pnSite: TPanel
              Left = 1
              Top = 1
              Width = 1352
              Height = 42
              Align = alTop
              TabOrder = 0
              object Label27: TLabel
                Left = 10
                Top = 0
                Width = 32
                Height = 13
                Caption = 'ID Site'
                FocusControl = edtSite
              end
              object Label33: TLabel
                Left = 158
                Top = 0
                Width = 46
                Height = 13
                Caption = 'Descri'#231#227'o'
                FocusControl = DBEdit25
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlue
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label47: TLabel
                Left = 491
                Top = 0
                Width = 52
                Height = 13
                Caption = 'Integrador'
                FocusControl = DBEdit25
              end
              object btnDelIntegrador: TSpeedButton
                Left = 875
                Top = 16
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
                OnClick = btnDelIntegradorClick
              end
              object edtSite: TDBEdit
                Left = 10
                Top = 17
                Width = 133
                Height = 21
                CharCase = ecUpperCase
                DataField = 'IDSITE'
                DataSource = dsInstall
                TabOrder = 0
              end
              object DBEdit25: TDBEdit
                Tag = 1
                Left = 158
                Top = 17
                Width = 318
                Height = 21
                Hint = 'Descri'#231#227'o'
                CharCase = ecUpperCase
                DataField = 'DSINSTALL'
                DataSource = dsInstall
                TabOrder = 1
              end
            end
            object DBEdit19: TDBEdit
              Left = 403
              Top = 107
              Width = 233
              Height = 21
              BevelKind = bkFlat
              BorderStyle = bsNone
              CharCase = ecUpperCase
              Color = clBtnFace
              DataField = 'UUIDMCM'
              DataSource = dsMCM
              ReadOnly = True
              TabOrder = 1
            end
            object DBEdit15: TDBEdit
              Left = 8
              Top = 64
              Width = 49
              Height = 21
              BevelKind = bkFlat
              BorderStyle = bsNone
              CharCase = ecUpperCase
              Color = clBtnFace
              DataField = 'IDMCM'
              DataSource = dsMCM
              Enabled = False
              ReadOnly = True
              TabOrder = 2
            end
            object DBEdit16: TDBEdit
              Left = 378
              Top = 64
              Width = 109
              Height = 21
              BevelKind = bkFlat
              BorderStyle = bsNone
              CharCase = ecUpperCase
              Color = clBtnFace
              DataField = 'DHINSTALACAO'
              DataSource = dsMCM
              ReadOnly = True
              TabOrder = 3
            end
            object DBEdit18: TDBEdit
              Left = 8
              Top = 241
              Width = 776
              Height = 21
              CharCase = ecUpperCase
              DataField = 'OBS'
              DataSource = dsMCM
              TabOrder = 4
            end
            object DBEdit23: TDBEdit
              Tag = 1
              Left = 775
              Top = 107
              Width = 130
              Height = 21
              Hint = 'Validade Credencial(min)'
              CharCase = ecUpperCase
              DataField = 'CAHTAVALIDITYMIN'
              DataSource = dsMCM
              TabOrder = 5
              OnExit = DBEdit23Exit
            end
            object DBEdit24: TDBEdit
              Left = 651
              Top = 107
              Width = 109
              Height = 21
              CharCase = ecUpperCase
              Color = clWhite
              DataField = 'IP'
              DataSource = dsMCM
              TabOrder = 6
            end
            object DBEdit28: TDBEdit
              Left = 502
              Top = 64
              Width = 109
              Height = 21
              BevelKind = bkFlat
              BorderStyle = bsNone
              CharCase = ecUpperCase
              Color = clBtnFace
              DataField = 'DHATIVACAO'
              DataSource = dsMCM
              ReadOnly = True
              TabOrder = 7
            end
            object DBEdit29: TDBEdit
              Left = 626
              Top = 64
              Width = 109
              Height = 21
              BevelKind = bkFlat
              BorderStyle = bsNone
              CharCase = ecUpperCase
              Color = clBtnFace
              DataField = 'DHDESINSTALACAO'
              DataSource = dsMCM
              ReadOnly = True
              TabOrder = 8
            end
            object DBEdit30: TDBEdit
              Tag = 1
              Left = 85
              Top = 64
              Width = 278
              Height = 21
              Hint = 'Descri'#231#227'o'
              CharCase = ecUpperCase
              DataField = 'DSMCM'
              DataSource = dsMCM
              TabOrder = 9
              OnExit = DBEdit30Exit
            end
            object DBEdit31: TDBEdit
              Left = 8
              Top = 107
              Width = 209
              Height = 21
              CharCase = ecUpperCase
              Color = clWhite
              DataField = 'SNMCM'
              DataSource = dsMCM
              TabOrder = 10
            end
            object DBLookupComboBox5: TDBLookupComboBox
              Left = 492
              Top = 18
              Width = 378
              Height = 21
              DataField = 'IDINTEGRADOR'
              DataSource = dsInstall
              KeyField = 'IDINTEGRADOR'
              ListField = 'NMINTEGRADOR'
              ListSource = dsIntegrador
              TabOrder = 11
            end
            object DBLookupComboBox6: TDBLookupComboBox
              Left = 750
              Top = 64
              Width = 130
              Height = 21
              DataField = 'STMCM'
              DataSource = dsMCM
              KeyField = 'IDSTMCM'
              ListField = 'NOME'
              ListSource = dsSTMCM
              TabOrder = 12
            end
            object DBLookupComboBox4: TDBLookupComboBox
              Left = 579
              Top = 153
              Width = 150
              Height = 21
              DataField = 'IDPARCEIRO'
              DataSource = dsMCM
              KeyField = 'IDPARCEIRO'
              ListField = 'DESCR'
              ListSource = dsParceiro
              TabOrder = 13
            end
            object DBLookupComboBox7: TDBLookupComboBox
              Left = 758
              Top = 153
              Width = 150
              Height = 21
              DataField = 'IDMODALIDADE'
              DataSource = dsMCM
              KeyField = 'IDMODALIDADE'
              ListField = 'DESCR'
              ListSource = dsModalidade
              TabOrder = 14
            end
            object DBLookupComboBox8: TDBLookupComboBox
              Left = 178
              Top = 197
              Width = 150
              Height = 21
              DataField = 'IDTIPOCONTRATO'
              DataSource = dsMCM
              KeyField = 'IDTIPOCONTRATO'
              ListField = 'DESCR'
              ListSource = dsTipoContrato
              TabOrder = 15
            end
            object DBLookupComboBox9: TDBLookupComboBox
              Left = 346
              Top = 197
              Width = 150
              Height = 21
              DataField = 'IDTIPOPORTARIA'
              DataSource = dsMCM
              KeyField = 'IDTIPOPORTARIA'
              ListField = 'DESCR'
              ListSource = dsTipoPortaria
              TabOrder = 16
            end
            object DBLookupComboBox10: TDBLookupComboBox
              Left = 897
              Top = 64
              Width = 116
              Height = 21
              DataField = 'APROVACAOAUTOMATICA'
              DataSource = dsMCM
              KeyField = 'ID'
              ListField = 'NOME'
              ListSource = dsSimNao
              TabOrder = 17
            end
            object DBEdit1: TDBEdit
              Left = 234
              Top = 107
              Width = 151
              Height = 21
              BevelKind = bkFlat
              BorderStyle = bsNone
              CharCase = ecUpperCase
              Color = clBtnFace
              DataField = 'SNMCM'
              DataSource = dsMCM
              ReadOnly = True
              TabOrder = 18
            end
            object DBLookupComboBox12: TDBLookupComboBox
              Left = 235
              Top = 153
              Width = 150
              Height = 21
              DataField = 'VALOR'
              DataSource = dsParametroSirene
              KeyField = 'ID'
              ListField = 'NOME'
              ListSource = dsSirene
              TabOrder = 19
            end
            object DBLookupComboBox3: TDBLookupComboBox
              Left = 8
              Top = 153
              Width = 209
              Height = 21
              DataField = 'VALOR'
              DataSource = dsParametroEntregador
              KeyField = 'ID'
              ListField = 'NOME'
              ListSource = dsEntregador
              TabOrder = 20
            end
            object DBLookupComboBox13: TDBLookupComboBox
              Left = 403
              Top = 153
              Width = 150
              Height = 21
              DataField = 'VALOR'
              DataSource = dsParametroTipoEntrega
              KeyField = 'ID'
              ListField = 'NOME'
              ListSource = dsTipoEntrega
              TabOrder = 21
            end
            object DBLookupComboBox14: TDBLookupComboBox
              Left = 8
              Top = 197
              Width = 150
              Height = 21
              DataField = 'VALOR'
              DataSource = dsParametroQrCode
              KeyField = 'ID'
              ListField = 'NOME'
              ListSource = dsSimNao
              TabOrder = 22
            end
            object DBLookupComboBox15: TDBLookupComboBox
              Left = 513
              Top = 197
              Width = 150
              Height = 21
              DataField = 'FLBLOCKCADEIRANTE'
              DataSource = dsMCM
              KeyField = 'ID'
              ListField = 'NOME'
              ListSource = dsSimNao
              TabOrder = 23
              Visible = False
            end
          end
        end
      end
    end
  end
  object dsMCM: TDataSource
    DataSet = DM.qryMCM
    OnStateChange = dsMCMStateChange
    Left = 1302
    Top = 234
  end
  object PopupMenuEncomendas: TPopupMenu
    Left = 422
    Top = 547
    object FinalizarTransao1: TMenuItem
      Caption = 'Finalizar Transa'#231#227'o'
      OnClick = FinalizarTransao1Click
    end
  end
  object PopupMenuUsuarios: TPopupMenu
    Left = 558
    Top = 363
    object InativarUsuario1: TMenuItem
      Caption = 'Inativa Usuario'
      OnClick = InativarUsuario1Click
    end
    object AtivaUsuario1: TMenuItem
      Caption = 'Ativa Usuario'
      OnClick = AtivaUsuario1Click
    end
  end
  object dsOwnerEndereco: TDataSource
    DataSet = DM.qryOwnerEndereco
    OnStateChange = dsMCMStateChange
    Left = 1198
    Top = 10
  end
  object dsOwner: TDataSource
    DataSet = DM.qryOwner
    OnStateChange = dsMCMStateChange
    Left = 1110
    Top = 10
  end
  object dsInstall: TDataSource
    DataSet = DM.qryInstall
    OnStateChange = dsMCMStateChange
    Left = 1294
    Top = 178
  end
  object dsModule: TDataSource
    DataSet = DM.qryModule
    OnStateChange = dsMCMStateChange
    OnDataChange = dsModuleDataChange
    Left = 1302
    Top = 290
  end
  object dsBox: TDataSource
    DataSet = DM.qryBox
    OnStateChange = dsMCMStateChange
    Left = 1302
    Top = 346
  end
  object dsUsuario: TDataSource
    DataSet = DM.qryUsuario
    OnStateChange = dsMCMStateChange
    Left = 1310
    Top = 562
  end
  object dsMCMEndereco: TDataSource
    DataSet = DM.qryMCMEndereco
    OnStateChange = dsMCMStateChange
    Left = 1286
    Top = 74
  end
  object dsMCMComplemento: TDataSource
    DataSet = DM.qryMCMComplemento
    OnStateChange = dsMCMStateChange
    Left = 1286
    Top = 122
  end
  object dsCidade: TDataSource
    DataSet = DM.qryCidade
    OnStateChange = dsMCMStateChange
    Left = 1310
    Top = 506
  end
  object dsIntegrador: TDataSource
    DataSet = DM.qrylstIntegrador
    OnStateChange = dsMCMStateChange
    Left = 1302
    Top = 402
  end
  object dsSTMCM: TDataSource
    DataSet = DM.qrylstSTMCM
    OnStateChange = dsMCMStateChange
    Left = 1310
    Top = 458
  end
  object dsTipoComplemento: TDataSource
    DataSet = DM.qrylstTipoComplemento
    OnStateChange = dsMCMStateChange
    Left = 1318
    Top = 618
  end
  object dsMCMParameter: TDataSource
    DataSet = DM.qryMCMParameter
    Left = 736
    Top = 32
  end
  object dsEndereco: TDataSource
    DataSet = DM.qryEndereco
    OnStateChange = dsMCMStateChange
    Left = 1238
    Top = 186
  end
  object dsEnderecoUsuario: TDataSource
    DataSet = DM.qryEnderecoUsuario
    OnStateChange = dsMCMStateChange
    Left = 1246
    Top = 250
  end
  object dsParceiro: TDataSource
    DataSet = DM.qrylstParceiro
    OnStateChange = dsMCMStateChange
    Left = 982
    Top = 122
  end
  object dsModalidade: TDataSource
    DataSet = DM.qrylstModalidade
    OnStateChange = dsMCMStateChange
    Left = 982
    Top = 66
  end
  object dsTipoContrato: TDataSource
    DataSet = DM.qrylstTipoContrato
    OnStateChange = dsMCMStateChange
    Left = 918
    Top = 34
  end
  object dsTipoPortaria: TDataSource
    DataSet = DM.qrylstTipoPortaria
    OnStateChange = dsMCMStateChange
    Left = 830
    Top = 34
  end
  object dsSimNao: TDataSource
    DataSet = DM.qrylstSimNao
    Left = 640
    Top = 24
  end
  object dsComplementoUsuario: TDataSource
    DataSet = DM.qryComplementoUsuario
    OnStateChange = dsMCMStateChange
    Left = 1254
    Top = 314
  end
  object dsOwnerComplemento: TDataSource
    DataSet = DM.qryOwnerComplemento
    OnStateChange = dsMCMStateChange
    Left = 1286
    Top = 10
  end
  object dsParametroEntregador: TDataSource
    DataSet = DM.qryParametroEntregador
    OnStateChange = dsParametroEntregadorStateChange
    OnDataChange = dsParametroEntregadorDataChange
    Left = 400
    Top = 40
  end
  object dsParametroSirene: TDataSource
    DataSet = DM.qryParametroSirene
    OnStateChange = dsParametroSireneStateChange
    OnDataChange = dsParametroSireneDataChange
    Left = 480
    Top = 40
  end
  object dsParametroTipoEntrega: TDataSource
    DataSet = DM.qryParametroTipoEntrega
    OnStateChange = dsParametroTipoEntregaStateChange
    OnDataChange = dsParametroTipoEntregaDataChange
    Left = 576
    Top = 40
  end
  object dsEntregador: TDataSource
    DataSet = DM.qrylsEntregador
    Left = 656
    Top = 96
  end
  object dsSirene: TDataSource
    DataSet = DM.qrylsSirene
    Left = 712
    Top = 96
  end
  object dsTipoEntrega: TDataSource
    DataSet = DM.qrylsTipoEntrega
    Left = 768
    Top = 96
  end
  object dsParametroOperacional: TDataSource
    DataSet = DM.qryParametroOperacional
    Left = 1192
    Top = 72
  end
  object dsParametroQrCode: TDataSource
    DataSet = DM.qryParametroQrCode
    OnStateChange = dsParametroQrCodeStateChange
    OnDataChange = dsParametroQrCodeDataChange
    Left = 864
    Top = 96
  end
  object dsNotifMCM: TDataSource
    DataSet = DM.qryNotifMCM
    Left = 1080
    Top = 64
  end
  object PopupMenu1: TPopupMenu
    Left = 932
    Top = 201
    object EnviarAtualizaodeUsurios1: TMenuItem
      Caption = 'Enviar Atualiza'#231#227'o de Usu'#225'rios'
      OnClick = EnviarAtualizaodeUsurios1Click
    end
    object EnviarAtualizaodeConfigurao1: TMenuItem
      Caption = 'Enviar Atualiza'#231#227'o de Configura'#231#227'o'
      OnClick = EnviarAtualizaodeConfigurao1Click
    end
    object EnviarReset1: TMenuItem
      Caption = 'Enviar Reset'
      Visible = False
      OnClick = EnviarReset1Click
    end
  end
end
