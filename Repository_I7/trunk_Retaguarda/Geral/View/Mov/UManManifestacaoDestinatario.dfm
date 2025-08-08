inherited FrmManManifestacaoDestinatario: TFrmManManifestacaoDestinatario
  Caption = 'Manuten'#231#227'o de Manifesta'#231#227'o do Destinat'#225'rio'
  ClientHeight = 548
  ClientWidth = 798
  OnClose = FormClose
  ExplicitWidth = 804
  ExplicitHeight = 577
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 502
    Width = 798
    ExplicitTop = 502
    ExplicitWidth = 798
    inherited btnFechar: TBitBtn
      Left = 665
      ExplicitLeft = 665
    end
    inherited btnCancelar: TBitBtn
      Left = 713
      Top = 40
      Enabled = False
      ExplicitLeft = 713
      ExplicitTop = 40
    end
    inherited btnConfirmar: TBitBtn
      Left = 724
      Top = 44
      Width = 97
      Caption = 'Enviar Confirma'#231#227'o [F12]'
      Enabled = False
      ExplicitLeft = 724
      ExplicitTop = 44
      ExplicitWidth = 97
    end
    object btnManifestar: TBitBtn
      Left = 516
      Top = 8
      Width = 143
      Height = 30
      Anchors = [akRight, akBottom]
      Caption = 'Manifesta'#231#227'o [F12]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 3
      OnClick = btnManifestarClick
    end
    object btnPesquisarNotas: TBitBtn
      Left = 367
      Top = 8
      Width = 143
      Height = 30
      Anchors = [akTop, akRight]
      Caption = 'Pesquisar NF-e [F2]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        36060000424D3606000000000000360000002800000020000000100000000100
        18000000000000060000120B0000120B00000000000000000000FF00FF314B62
        AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
        325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
        106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
        379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
        00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
        9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
        A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
        FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
        DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
        FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
        D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
        F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
        C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
        FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
        DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
        B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
        FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
        D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
        C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
        BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
        F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
        A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
        E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
        6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
        9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 4
      OnClick = btnPesquisarNotasClick
    end
    object btnDownloadXML: TBitBtn
      Left = 218
      Top = 8
      Width = 143
      Height = 30
      Anchors = [akTop, akRight]
      Caption = 'Download XML [F3]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        76060000424D7606000000000000360400002800000018000000180000000100
        08000000000040020000C30E0000C30E000000010000BF00000000810600E7E8
        EB00D1C7CC009EABA2009B381E0000D55A003EAF7300E7C47A00662E0C0086DF
        9D006BCB6900F7A53800E6DFE0001F984B00F1B53A00F7F7FF007780240055D3
        7500D1DDD10046551300C5C3B200AADBA300D2523800789679003FE27F00AA93
        7500BDBDBD0094B89300CDECD1001F86300090DEA1005BC18B00FFFD9200DE83
        480065581D0094C49C009D672100F4F0F500D6F4DB002DDC6F008087470078D0
        8800D7CDD300759E7400E4EADE00D69150003F961E0025B64A0078ECAF0005C1
        1E00917563008CB58E00FFE3640034A81B005E83380052E68900F9FECE00AD7E
        380033DE810069E08E00D39D940087302A00AFD3B500BCAB97006AB97800B1A4
        9D00A5F3D200B2D1B1008FDDA200BA342D00EFD75E0022AF4400399E51008794
        6C0064D18C002DF47B00DDEE8500BB926D00CA8A8C00D6C5CE00EAEBEA00B4CC
        C0007F2E120039E177007675440073C58300C5CEC70071E49B006FCC8300DDFE
        E4007EDD9700BEDA9900DFD1D700DEDEDE00F2F1F30015CB560043E98B008AF2
        BA00A8DEAF00E7DFE40064BE92001FA55C00FFFFFF00C1E0BB007CA57D00DBA5
        4200BCF8E000127B0B0018EE6D00F7F7F7006E673300B077310085CD9100A3CD
        A500BDACAE0022954100C8A1560020C55D00E2E5E500CBC1C500ECE7E700EAEB
        EB00ADB1AD0071D38B00CCCCCC00D5CCD10097C697008FC28E0064E18E00D7D6
        D700613B1B0061D97E0088EAB500B5D6B50082F6A800D65F3A0044E18100F6F0
        E7000F8F0C00E6E5E60089D99B0080A67F00CDC4C600EFDCDF009444270009CE
        6100CABEC000ACD2AC008F7C5000B5D2A2006CD5850044E37E00A5B5A800BDCE
        C500A7DFB2003BB77600FDFAFE009FDBA9007DD9920023BD53008EC090008CD6
        940073DC9200EFEFEF00FFF7F700F1DBE600DDD6D70052EF8A0068E09100B0DC
        B200DECECE00EFF7F700EBE7EB00A7AAA40058C68F0029E66E00B5CEB5003B9C
        5800ECF1E7007936100079E69F004AE68C005FC3940028A25C00B5DEB50084FA
        AC008CDE9C0081A7800070D7860049E37E000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000066666D817A64
        B6981A1A1A1A1A1A1A1A1A1A1A1A7CA366666666A3561F426AAE51ACAC8B7676
        7676767676765D76666666669906305959619B516D6D6D5EA3A3A3A379795D76
        66666612B73AB9B457866065032A2A2A2A2A02025D795D7666665DB1914B9737
        37536C050DAD0202020202025D795D7666664875A7BD8837371827AF5F731702
        02020202635E5D7666664783BCBC3B3B3B3BA296112F1DA6A6A6A6A663255D76
        666662A9557B095A5A099E401BA0338E8E8E8E920C250C76666666669358448C
        8C1E29230C0C0C0C0C0C0C0C505E5D76666666663E709A9D9D9AA11B0202028E
        8E8E8E8E0C6D0C76666666667162261C1C26B87166660F0F0F6D5E5E5E5E5D76
        66666666437F439393937E434149193F7C015E5EA3A35D7666666666122B2B8D
        8D8D2B32138A2E394D769C6DA3A30C7666666666A3A366666D6D4E08006B2290
        043C6D25666D637666666666A3A39C0C5C0C3DB3106F1645526E5D2A0C6D8B76
        66666666A35E63728B8F82240B0E6987549F2C637278795D66666666A3A39C5E
        A6A536354C204621944A0C5C6D668B7666666666A3A36D6D666695318438342D
        28146666669C765066666666A3A36D6D6D6666150A5B077467668B7D817D0C9C
        66666666A3A39C9C9C9C9C66B22C8F896666815D81819C6666666666A3A3669C
        9C9C9C9C6666666666668101799C666666666666A3A366666666666666666666
        666D7C5D6666666666666666A3A36D6D6D6D6D6D6D6D6D6D25765D9C66666666
        666666666D797950505050505050505050506666666666666666}
      ParentFont = False
      TabOrder = 5
      OnClick = btnDownloadXMLClick
    end
  end
  inherited pnlDados: TPanel
    Width = 798
    Height = 502
    ExplicitWidth = 798
    ExplicitHeight = 502
    inherited pgcManutencao: TPageControl
      Width = 794
      Height = 498
      ExplicitWidth = 794
      ExplicitHeight = 498
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Manifesta'#231#227'o do Destinat'#225'rio'
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 786
        ExplicitHeight = 470
        inherited pnlDadosPrincipais: TPanel
          Width = 786
          Height = 470
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 786
          ExplicitHeight = 470
          object pnlFiltros: TPanel
            Left = 5
            Top = 92
            Width = 776
            Height = 77
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlFiltros'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            object grp2: TGroupBox
              Left = 5
              Top = 2
              Width = 766
              Height = 70
              Align = alClient
              Caption = '| Filtros das Notas|'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl7: TLabel
                Left = 9
                Top = 24
                Width = 64
                Height = 13
                Caption = 'Manifesta'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl5: TLabel
                Left = 417
                Top = 24
                Width = 94
                Height = 13
                Caption = 'Data Emiss'#227'o Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl8: TLabel
                Left = 534
                Top = 24
                Width = 89
                Height = 13
                Caption = 'Data Emiss'#227'o Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl9: TLabel
                Left = 179
                Top = 24
                Width = 41
                Height = 13
                Caption = 'Situa'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl10: TLabel
                Left = 298
                Top = 24
                Width = 75
                Height = 13
                Caption = 'Tipo Nota Fiscal'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object cbbManifestacao: TJvComboBox
                Left = 9
                Top = 40
                Width = 164
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'SEM MANIFESTA'#199#195'O FINAL'
                Items.Strings = (
                  'TODOS'
                  'SEM MANIFESTA'#199#195'O FINAL'
                  'CI'#202'NCIA DA EMISS'#195'O'
                  'CONFIRMADA'
                  'DESCONHECIDA'
                  'N'#195'O REALIZADA')
                ItemIndex = 1
              end
              object edtDataInicial: TJvDateEdit
                Left = 417
                Top = 40
                Width = 111
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 3
              end
              object edtDataFinal: TJvDateEdit
                Left = 534
                Top = 40
                Width = 111
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 4
              end
              object cbbSituacao: TJvComboBox
                Left = 179
                Top = 40
                Width = 113
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 1
                Text = 'TODOS'
                Items.Strings = (
                  'TODOS'
                  'AUTORIZADA'
                  'DENEGADA'
                  'CANCELADA')
                ItemIndex = 0
              end
              object cbbTipoNF: TJvComboBox
                Left = 298
                Top = 40
                Width = 113
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 2
                Text = 'TODOS'
                Items.Strings = (
                  'TODOS'
                  'ENTRADA'
                  'SA'#205'DA')
                ItemIndex = 0
              end
              object btnFiltrar: TBitBtn
                Left = 652
                Top = 15
                Width = 112
                Height = 53
                Align = alRight
                Caption = 'Filtrar [F1]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  B60D0000424DB60D000000000000360000002800000030000000180000000100
                  180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFABA7A68C8888C09596FF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBC9E9E9EBEBE
                  BEFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFACA8A7
                  86868A2A669A4B7BA0C09494FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFBDBDBD9C9C9C767676898989BEBEBEFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF9B9D9D5492C22E99FF1B7CCB557A97C19595FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB0B0B09F9F9FAAAAAA8787
                  878A8A8ABFBFBFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF3DADFF
                  57C1FF4DB1FF3196FA197CC9537997C19495FF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFB2B2B2BFBFBFBABABAA9A9A9858585898989BEBEBEFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FF41ABFF5DBFFE4DAFFF3196FA197BC85A
                  7A97C29594FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB4B4B4C1C1C1BABA
                  BAA9A9A98484848C8C8CBFBFBFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FF42ABFE5CC0FE4DAFFF3096FA197AC8587A96C19494FF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFB4B4B4C1C1C1BABABAA9A9A98484848B8B8BBEBEBE
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF42ACFE5CC0FE4DAFFF2E
                  94FA187AC75F7C97BB9396FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB4B4
                  B4C1C1C1BABABAA8A8A88383838F8F8FBBBBBBFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FF44ADFE5CBFFE4DB0FF2D94F81979C6437397FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5B5C1C1C1BABABAA6A6A6838383
                  818181FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF46AEFE5C
                  BFFE4CB0FF3F97ED577B94FF00FFFF00FFFF00FFAE837EAE837EAE837EAE837E
                  AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFB6B6B6C1C1C1B9B9B9AAAAAA898989FF00FFFF00FFFF00FFA1A1A1A1
                  A1A1A1A1A1A1A1A1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF46AFFE66C5FFA3CCF1BEB3AB867170A980
                  7AAE837EE5D8BDFFFFE2FFFFE2FFFFE0EEDFC6AE837EAE837EFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB6B6B6C6C6C6CACACA
                  B4B4B47B7B7B979797A1A1A1D1D1D1F0F0F0F0F0F0EFEFEFDADADAA1A1A1A1A1
                  A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFDCBFB8C69E8ED8BDA3FFFFDDFFFFDDFFFFDBFFFFDAFFFFDB
                  FFFFDDFFFFE9DEC9B7AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFCACACAAAAAAABDBDBDEEEEEEEEEEEEED
                  EDEDECECECEDEDEDEEEEEEF4F4F4CACACAA1A1A1FF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE857FDEC0A5FFF3
                  C1FCF1C8FFFFDAFFFFD9FFFFDAFFFFE0FFFFE4FFFFEFFFFFFFDDCAC8AE837EFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  A2A2A2C1C1C1E0E0E0E2E2E2ECECECECECECECECECEFEFEFF1F1F1F7F7F7FFFF
                  FFD2D2D2A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFAE837EFFEFB9F5D4A5FBF0C6FFFFDBFFFFDAFFFFDDFFFFEB
                  FFFFF5FFFFFBFFFFFDFFFFFEAE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1DCDCDCCDCDCDE0E0E0EDEDEDEC
                  ECECEEEEEEF5F5F5FAFAFAFDFDFDFEFEFEFEFEFEA1A1A1FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EECD5B4F8D6A2F2C9
                  97FCEDC4FFFFDBFFFFDAFFFFE0FFFFF0FFFFFEFFFFFDFFFFF5FFFFEBE1D3B8AE
                  837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                  D0D0D0CDCDCDC4C4C4E0E0E0EDEDEDECECECEFEFEFF7F7F7FEFEFEFEFEFEFAFA
                  FAF5F5F5CCCCCCA1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFAE837EFFF3BFF4CB95F0C18EF9E5BAFEFDD7FFFFDCFFFFDFFFFFEC
                  FFFFF8FFFFF8FFFFECFFFFE0FFFFE3AE837EFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFA1A1A1DFDFDFC4C4C4BFBFBFD9D9D9EAEAEAED
                  EDEDEFEFEFF5F5F5FBFBFBFBFBFBF5F5F5EFEFEFF1F1F1A1A1A1FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EFFF4C0F3C994EEB8
                  84F5D5A5FDF3CBFFFFDCFFFFDDFFFFE2FFFFE8FFFFE9FFFFE2FFFFDDFFFFE3AE
                  837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                  DFDFDFC3C3C3B9B9B9CDCDCDE4E4E4EDEDEDEEEEEEF0F0F0F3F3F3F4F4F4F0F0
                  F0EEEEEEF1F1F1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFAE837EFFF5C3F6D19CEEB27DF1C593F7E0B3FDF7D0FFFFDCFFFFDD
                  FFFFDDFFFFDDFFFFDBFFFFDAFFFFE1AE837EFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFA1A1A1E1E1E1C9C9C9B5B5B5C2C2C2D5D5D5E6
                  E6E6EDEDEDEEEEEEEEEEEEEEEEEEEDEDEDECECECF0F0F0A1A1A1FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EECD5B4FDE6B2F3C9
                  96F2C792F3D09CF8E3B5FCF5CDFFFFDAFFFFDCFFFFDBFFFFDBFFFFDCE2D3B8AE
                  837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                  D0D0D0D7D7D7C4C4C4C2C2C2C7C7C7D6D6D6E4E4E4ECECECEDEDEDEDEDEDEDED
                  EDEDEDEDCDCDCDA1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFAE837EFFFED0FCF0D6F8E0BEF4CF9DF3CD9AF6D8AAFBEABF
                  FDF4CBFCF7CFFEF8D1FFFFDEAE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1E7E7E7E9E9E9DBDBDBC8C8C8C6
                  C6C6D0D0D0DDDDDDE4E4E4E5E5E5E7E7E7EEEEEEA1A1A1FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EE0CAB2FFFF
                  FFFEF9F2F8E1BEF1C48DEEBA85F1C491F4D1A1F8DEB0FFF7C6DDC7AEAE837EFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  A1A1A1C9C9C9FFFFFFF8F8F8DBDBDBBFBFBFB9B9B9C1C1C1CACACAD4D4D4E2E2
                  E2C5C5C5A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFAE837ED9C6C0FFFFFFFFF7D7F8DAA6F4CB95F5CD99
                  F9D9A6FFF1BBDEC2A9AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1CCCCCCFFFFFFEBEBEBCF
                  CFCFC4C4C4C7C7C7CFCFCFDDDDDDC3C3C3A1A1A1FF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE83
                  7EAE837EE8D5B4FFF9C5FFF5C0FFF5C2EED8B7AE837EAE837EFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFA1A1A1A1A1A1CECECEE2E2E2DFDFDFE0E0E0D2D2D2A1A1A1A1A1
                  A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EAE837EAE837EAE837E
                  AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1A1
                  A1A1A1A1A1A1A1A1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FF}
                Layout = blGlyphTop
                NumGlyphs = 2
                ParentFont = False
                TabOrder = 5
                OnClick = btnFiltrarClick
              end
            end
          end
          object cxgrdManifDest: TcxGrid
            Left = 5
            Top = 169
            Width = 776
            Height = 240
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdbtblvw1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'NFD_ID'
                  Column = cxgrdbclmncxgrdbtblvw1NFD_CONFIRMACAO
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              Styles.Selection = cxstylCorSel
              object cxgrdbclmncxgrdbtblvw1NFD_CONFIRMACAO: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_CONFIRMACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.Images = ilManifestacao
                Properties.Items = <
                  item
                    Description = 'SEM MANIFESTA'#199#195'O'
                    ImageIndex = 0
                    Value = '0'
                  end
                  item
                    Description = 'CONFIRMADA'
                    ImageIndex = 3
                    Value = '1'
                  end
                  item
                    Description = 'DESCONHECIDA'
                    ImageIndex = 2
                    Value = '2'
                  end
                  item
                    Description = 'N'#195'O REALIZADA'
                    ImageIndex = 4
                    Value = '3'
                  end
                  item
                    Description = 'CI'#202'NCIA DA OPERA'#199#195'O'
                    ImageIndex = 1
                    Value = '4'
                  end>
                Properties.PopupAlignment = taCenter
                Properties.ShowDescriptions = False
                Width = 79
              end
              object cxgrdbclmncxgrdbtblvw1NFD_SITUACAO_NF: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_SITUACAO_NF'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'AUTORIZADA'
                    ImageIndex = 0
                    Value = '1'
                  end
                  item
                    Description = 'DENEGADA'
                    Value = '2'
                  end
                  item
                    Description = 'CANCELADA'
                    Value = '3'
                  end>
                Width = 85
              end
              object cxgrdbclmncxgrdbtblvw1NFD_TIPO_NF: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_TIPO_NF'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'ENTRADA'
                    ImageIndex = 0
                    Value = '0'
                  end
                  item
                    Description = 'SA'#205'DA'
                    Value = '1'
                  end>
                Width = 94
              end
              object cxgrdbclmncxgrdbtblvw1NFD_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_DT_EMISSAO'
                Width = 88
              end
              object cxgrdbclmncxgrdbtblvw1NFD_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_VALOR'
                Styles.Content = cxstylCor3
                Width = 92
              end
              object cxgrdbclmncxgrdbtblvw1NFD_CHAVE_ACESSO: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_CHAVE_ACESSO'
                Width = 321
              end
              object cxgrdbclmncxgrdbtblvw1NFD_CNPJ_CPF: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_CNPJ_CPF'
              end
              object cxgrdbclmncxgrdbtblvw1NFD_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_RSOCIAL_NOME'
                Width = 302
              end
              object cxgrdbclmncxgrdbtblvw1NFD_IE: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_IE'
              end
              object cxgrdbclmncxgrdbtblvw1NFD_DIG_VAL: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_DIG_VAL'
              end
              object cxgrdbclmncxgrdbtblvw1NFD_DH_RECEBIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_DH_RECEBIMENTO'
                Width = 141
              end
              object cxgrdbclmncxgrdbtblvw1NFD_NSU: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_NSU'
                Width = 143
              end
              object cxgrdbclmncxgrdbtblvw1NFD_ULTIMO_NSU: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_ULTIMO_NSU'
                Width = 134
              end
              object cxgrdbclmncxgrdbtblvw1NFD_DH_RESPOSTA: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_DH_RESPOSTA'
                Width = 122
              end
              object cxgrdbclmncxgrdbtblvw1NFD_PROTOCOLO_CONFIRMACAO: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_PROTOCOLO_CONFIRMACAO'
                Width = 154
              end
              object cxgrdbclmncxgrdbtblvw1NFD_DH_CONFIRMACAO: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_DH_CONFIRMACAO'
                Width = 136
              end
              object cxgrdbclmncxgrdbtblvw1NFD_COD_RETORNO: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_COD_RETORNO'
                Width = 79
              end
              object cxgrdbclmncxgrdbtblvw1NFD_MSG_RETORNO: TcxGridDBColumn
                DataBinding.FieldName = 'NFD_MSG_RETORNO'
                Width = 706
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxgrdbtblvw1
            end
          end
          object pnlDadosNFe: TPanel
            Tag = 50
            Left = 5
            Top = 37
            Width = 776
            Height = 55
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'NFe - Nota Fiscal Eletr'#244'nica'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 2
            DesignSize = (
              776
              55)
            object lbl1: TLabel
              Left = 8
              Top = 6
              Width = 82
              Height = 13
              Caption = 'Tipo Ambiente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object grpStatus: TGroupBox
              Left = 180
              Top = 6
              Width = 552
              Height = 41
              Caption = '| Status de Servi'#231'o SEFAZ - MG |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                552
                41)
              object lblStatus: TLabel
                Left = 37
                Top = 18
                Width = 348
                Height = 13
                AutoSize = False
                Caption = 'STATUS N'#195'O VERIFICADO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object imgVerde: TImage
                Left = 12
                Top = 16
                Width = 18
                Height = 18
                Center = True
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                  00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                  097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000003FC4944
                  4154384F6D920D50D3651CC79F99069C62D3111808C236C63B020201E345A001
                  CE898A57888B324A848DF79C146F0113227543921709042C22E5802EBBCACA82
                  65992198C22912D14905BAE55D3430DE846FCFC6DD0ECCFFDDE7FFFB3DBFE7F7
                  FBDC73CFFF4F003C96CF418C4E8144568148AB29B5346FA7B5C7F5EAF85FA176
                  7E154B31450A8FCF90BEAA39A2AD7FB80675F326A89E27DACA79D24763610318
                  AC47E7962DCA344F088B354453336E83AE291906E75A3130FB11AECE1CC7C5A9
                  24343FF042C58411941344A3D4AE102E9D3524F9BF1A097386093E508BA09EBD
                  898585054C3CBC8BD1991EDCFEF73C7A27DFC337E33968B9BF0D8A7B6628195B
                  81D2B1270D32FDEB8D1B6B2CD2AF31B42787423034D109F5F420B473F7F0F7EC
                  08EE4EF7637852857E6D07BAEE1F45DBD80154DFE1A3F0172672078DB405C3C6
                  160651A2CA589179D9125FFEA1C04F9AB3B83DDE8991C95E68A687A09E1AC4EF
                  0FAE61E09FAFF19DBA066D77327172200205D7EDF07A8F29B27A572BF422713B
                  8B29FE9839BCFF530B54F624E0C26F55F861F42CAEABBFC0E5D173F871B4157D
                  7F7D854B7FBE8FD6C11C54DD1043DE1D844397B8907499E160E7DA6189EA2926
                  D97DC63C667793F9F48E4626A29BD6A1F8E20B68FE598E77542FA3FCFBD770AE
                  BF0CE707AAD0715389535733F0D6B7221CF8C41EFBDACCF162BB39C41DAC694A
                  0C11BCBB212BAAD20AB10D6ED85EB31111954F23A68E83575BFC90F7D95E283A
                  5351DE958E72551A0A2F8891DA118A3D4D3610D59B616783057635EAC922FC23
                  1BA58125560B71B5C148688C8240C14540A9392295F688AF0F4672B308C91F6E
                  87A4458457CE844254C9439872039E2BB784E08425222A2C1704159652E2956D
                  1BEC916DA30D937B22FA58107CF3D8F0CEDD44B1817F011B5B8F3821B4C419E1
                  6FBB2048CE855F21AD175BC3BFC81A01726BF0E5D65A4A30591DEECC7090B2BB
                  DD321CE123DB0CC714369CD3387A9CD26CE19AC1864FB62BF8B99EE0E7792228
                  7F0BFC725CE121E360B3CC9646BB6E9B582E43FFF979C9DC040A1C253CE8E222
                  5424E5C1F7900FC2F242115514816D459188A431342F04BEB22D74DF9EF6B113
                  0CFF91ABC489E120E15EA160295E591E08CBDF8A9DA53BB04FB91762451CE214
                  B1741D8DC03703743D5788E35A8641A483162D28B71CA48B12277ABA6765DEF4
                  0402FD70524D22D2EB5220AD4D464CD92EB8A7BBDC328B5FA7FFAB97897470F6
                  DBADE71DE4B4E945295474D81B427914E2CBC548AB4F416643069E3FBA07EEA9
                  2E6D2482AC5F3A6B484C4C4C087D56518CAD84CF44B35FDA749A97C8E9F14877
                  1B093CEC3F12921DD8E391E47E9A196E1AADEBD1F532188B77BC4CA483C562E9
                  642B0D9B8430098BD812230ACD97D4579A9A9AEAEF661190FF004C33D7C87DD5
                  60A40000000049454E44AE426082}
                Proportional = True
              end
              object imgVermelho: TImage
                Left = 12
                Top = 16
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                  00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                  097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000003984944
                  4154384F6D945B4C535914864F29855E24F5525BB1DC14A549A1201A8D26CE44
                  128D89B74463A22F2624C6E88BF14163225E62944C7C1EE303524A0D6DB133A4
                  838E9DC15405839DB68E514A48880A2935A288889072117A9C7FFE73024D893C
                  FC3967EDB5D677D65E7BED2300585C0E473E8A8AAE202FAF133A5D9CEF9D2829
                  B902A7337FB1F81F16A8CC69B3B9665A1062B3CB9621595A0A71E34688454510
                  B55A24B3B262C9E2E21A292E3D2F1D208867CF1ABE6834E13102666EDCC0F7DE
                  5E7C7FF30662672766BD5ECC5CBE8CA9CD9B91C8CCC4C4F2E5619C3E6D580CA4
                  1AD46AC3437979487675D104FE9B9C84D8D78764248219BF1FD30E07262E5DC2
                  D7EDDBF1392303232B56843139A992F253A05861E1F97E8D06132D2D10878721
                  7EFA04716808C98101CCF6F4E05B2884299F0FE3B5B5F87CE810DE9BCD78C7F4
                  8FEBD79F4F81BED6D599BA158A78FCC0014C85F9916010DFA25119928CC530CB
                  ED4D1334EE7663E4DA357C387204FD6BD6E035AB7AABD5C613F5F52619D45D51
                  71214CE68B952B3178FD3AC6DBDA9078FA14A3ECCBF0CD9B1875B93062B7E3FD
                  B973E8DFBF1FBD361BBAD9C7570A05BA087BCD7C19F4BCACEC593B418FA90EA5
                  12FD67CEE0EDC993E8AEAA42DFA95318A8A941FCE245F49D38819E1D3BF0AFD1
                  882063FFA1425494F9322860300C06962E4568CB163C649FFEA233C067A8B212
                  2FF7EC41D7C18388B22F2F77ED42C86AC593EC6C3C628CF4E127543037775006
                  FDBD766DB49533123E7C18CF18EC63C93E063CD0EB1158B70E8F2D16598FD897
                  076A35EED3F7A7E49F5387C5129541F7ADD65B2E26FBB9F77B1C3C179D9E3935
                  73DDCB3EC8A22DE9B739FD4EB5D0FFB0B4F4960CEAA8AE2E7764678F39753A34
                  B26C3B031AD2E464DF9AE873495AB2042E5675475AA7DC6AF55890F9324892CB
                  6CB6D7D1713B4D92DD407093C9846656DACCAD497273869C3939B8CD6ADCAB57
                  DBA5FC14A8FDD83173634ECE683ACCCEABD0C413F29694C0C7FBF607AF87A496
                  B232B87273E1D4EB4703478F9A178024DDDBB6EDA7469D2E310F73F0003C8585
                  F0F1F4FC3B77A26DEF5EB4EDDB8756C25849C2B761C3CFF3B90B4092BCBB7757
                  388CC6483DAB71B0179EFC7CB44A63C13168E744FB395B1E8B2572B7B2D2969E
                  B700A25028D4822068B2AAAA56D596971FFFD564BADB5050F0FC4E4141AF67D3
                  A64883CDE6F9C56AAD168A8B0D8C532995CAD4AF64014892E46450D6BC2D5CBD
                  AA576BB54661EB567D6A4D1032552A55C6BC0D40F81F9B66DA4F7A12A4D50000
                  000049454E44AE426082}
                Proportional = True
              end
              object btnStatus: TBitBtn
                Left = 491
                Top = 8
                Width = 57
                Height = 30
                Anchors = [akTop, akRight]
                Caption = 'Status'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                OnClick = btnStatusClick
              end
            end
            object btnConfNFe: TBitBtn
              Left = 737
              Top = 14
              Width = 30
              Height = 30
              Hint = 'Configura'#231#245'es NF-e'
              Anchors = [akLeft, akBottom]
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                56050000424D5605000000000000160300002800000018000000180000000100
                08000000000040020000120B0000120B0000B8000000B8000000FF00FF00E3C2
                C600B68E8A0092695900E9DCD400735E4C00958A7800726B4B00C6C0A4004D5C
                35002D461600234612003E6A3000124508004E87420096B79000094102004F8B
                49000546020007490300024300000084000000830000007D0000007500000074
                000000520000005100000049000000480000004400000040000000350000018E
                0100176B1600018B030001830400035404000F5F100003930900039009000B95
                1100086C0D0006990F00079812000C7413000A9F19000D97180001680D00028A
                12000CA01C000A6B1400117B1C000EA323000FA924000D911F00017513000167
                12000A741C000D8F230011B12C000AA1250011B12D0011B02D0011A92C000B6A
                1C0013B02F00159D2D0018A432001CAF3B0017B43A001CBB41000256170030E3
                5F00076520000B9630001EC14A002ED55B0037DC650047FE7B001ACC510020C7
                520024C9550026CE5A0028D15C0035E76B0034E0670037E56B003AEA6F003FF2
                760041F4750046FF7F0014B2460023D15B002BD763002DD5620030DE680030DD
                690035E76F003CF0760041FB7E0041F4790043F87E0045FB7E0047FE81001C9E
                4A0032DC6C0047FF86004DFF8A0051FF930002532200047E3500035323001FC0
                5F002BCF6A002ACB6E0032CA750027BB6C0036BA74000968370034CC7E000F6D
                430022AA6F0040D493000F8F6300179D720044C1990021A17F0054CCB500CAFB
                FF00D8FBFF0066B0BA00A7E5F00096EDFE0095EAFB00B7F0FB00CAF6FF0011D0
                FF002ED7FF0036D7FC004EDEFF004CBDD80070E2FF00A4EDFE00C5F4FF000FCE
                FF0013C9FC0019B1DA0065D7F70064CEEB0095DEF200C0F0FE000CC0FB0049C9
                F20048C6EF005BD3F7000AB2EB0036AAD1003CB7E3000BB7F8000FB4F4000FAC
                E9001C9ED30023A3D80030B0E6001195CF0016A1E0001DA1DA0026A9E200CFF0
                FF000FA1E9001598DA0018A0E60020A4E90032B4F60013A1ED00004B8200004A
                810000477B0000467A000045790000427300FFFFFF0000000000000000000000
                1C1C00000000000000000000000000000000000000001C1C1A1C1C1C00000000
                0000000000000000000000001C1C1815151C24181C1C1C000000000000000000
                000000001C242321211C23161719301CB000000000000000000000001C272827
                271C316F481B38B1AEB2200000000000000000001C2C2C2B2B1C7DB1B5706EB2
                ADB1391DB0B00000000000001C322E2E2E1C7FB08BB3B3A1A6A2B0B094B00000
                000000001C363536361C3DB29A8A919FAAACA89E9DB00000000000001C42403F
                3F1C4B79B28C93B2B1B0ABA8B0000000000000001C46463C6983B1B2869BB32A
                293BB0ACA3B0B000000000001C4C473E76B082888795B433372FB1AFA7A499B0
                000000001C514C4C4C1CB0B0878FB34A4177B2A0A5B0B000000000001C535253
                531C507AB08196B3B4B39298B0000000000000001C5E545E531C78B09797888F
                8E8C8A919CB00000000000001C605F61611C80B097B0B084858DB0B089B00000
                000000001C555662611C7BB0B07175B090B05C7CB0B00000000000001C635763
                631C6473724974B0A9B05D1C00000000000000001C66656B6B1C6D4F5A586A7E
                B078551C00000000000000001C665647341C454D5A6866586157591C00000000
                000000001C66260C0F0F11223A434D595B66671C0000000000000000101F0505
                0201B604080E222D444E6C1C000000000000000000001012100B090601040803
                0A251C1C00000000000000000000000000001E100D0907100000000000000000
                0000000000000000000000000010141300000000000000000000}
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              OnClick = btnConfNFeClick
            end
            object edtAmbiente: TcxTextEdit
              Left = 8
              Top = 22
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 166
            end
          end
          object pnlNFeCabecalho: TPanel
            Tag = 50
            Left = 5
            Top = 5
            Width = 776
            Height = 32
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'NFe - Nota Fiscal Eletr'#244'nica'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
          object pnlLegenda: TPanel
            Left = 5
            Top = 409
            Width = 776
            Height = 56
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 4
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 766
              Height = 49
              Align = alClient
              Caption = '| Legenda |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl2: TLabel
                Left = 256
                Top = 37
                Width = 107
                Height = 13
                Caption = 'CI'#202'NCIA DA EMISS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lblAberto: TLabel
                Left = 144
                Top = 37
                Width = 102
                Height = 13
                Caption = 'SEM MANIFESTA'#199#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 451
                Top = 37
                Width = 79
                Height = 13
                Caption = 'DESCONHECIDA'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 373
                Top = 37
                Width = 68
                Height = 13
                Caption = 'CONFIRMADA'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object img4: TImage
                Left = 186
                Top = 17
                Width = 18
                Height = 18
                Center = True
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                  00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                  097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000003FC4944
                  4154384F6D920D50D3651CC79F99069C62D3111808C236C63B020201E345A001
                  CE898A57888B324A848DF79C146F0113227543921709042C22E5802EBBCACA82
                  65992198C22912D14905BAE55D3430DE846FCFC6DD0ECCFFDDE7FFFB3DBFE7F7
                  FBDC73CFFF4F003C96CF418C4E8144568148AB29B5346FA7B5C7F5EAF85FA176
                  7E154B31450A8FCF90BEAA39A2AD7FB80675F326A89E27DACA79D24763610318
                  AC47E7962DCA344F088B354453336E83AE291906E75A3130FB11AECE1CC7C5A9
                  24343FF042C58411941344A3D4AE102E9D3524F9BF1A097386093E508BA09EBD
                  898585054C3CBC8BD1991EDCFEF73C7A27DFC337E33968B9BF0D8A7B6628195B
                  81D2B1270D32FDEB8D1B6B2CD2AF31B42787423034D109F5F420B473F7F0F7EC
                  08EE4EF7637852857E6D07BAEE1F45DBD80154DFE1A3F0172672078DB405C3C6
                  160651A2CA589179D9125FFEA1C04F9AB3B83DDE8991C95E68A687A09E1AC4EF
                  0FAE61E09FAFF19DBA066D77327172200205D7EDF07A8F29B27A572BF422713B
                  8B29FE9839BCFF530B54F624E0C26F55F861F42CAEABBFC0E5D173F871B4157D
                  7F7D854B7FBE8FD6C11C54DD1043DE1D844397B8907499E160E7DA6189EA2926
                  D97DC63C667793F9F48E4626A29BD6A1F8E20B68FE598E77542FA3FCFBD770AE
                  BF0CE707AAD0715389535733F0D6B7221CF8C41EFBDACCF162BB39C41DAC694A
                  0C11BCBB212BAAD20AB10D6ED85EB31111954F23A68E83575BFC90F7D95E283A
                  5351DE958E72551A0A2F8891DA118A3D4D3610D59B616783057635EAC922FC23
                  1BA58125560B71B5C148688C8240C14540A9392295F688AF0F4672B308C91F6E
                  87A4458457CE844254C9439872039E2BB784E08425222A2C1704159652E2956D
                  1BEC916DA30D937B22FA58107CF3D8F0CEDD44B1817F011B5B8F3821B4C419E1
                  6FBB2048CE855F21AD175BC3BFC81A01726BF0E5D65A4A30591DEECC7090B2BB
                  DD321CE123DB0CC714369CD3387A9CD26CE19AC1864FB62BF8B99EE0E7792228
                  7F0BFC725CE121E360B3CC9646BB6E9B582E43FFF979C9DC040A1C253CE8E222
                  5424E5C1F7900FC2F242115514816D459188A431342F04BEB22D74DF9EF6B113
                  0CFF91ABC489E120E15EA160295E591E08CBDF8A9DA53BB04FB91762451CE214
                  B1741D8DC03703743D5788E35A8641A483162D28B71CA48B12277ABA6765DEF4
                  0402FD70524D22D2EB5220AD4D464CD92EB8A7BBDC328B5FA7FFAB97897470F6
                  DBADE71DE4B4E945295474D81B427914E2CBC548AB4F416643069E3FBA07EEA9
                  2E6D2482AC5F3A6B484C4C4C087D56518CAD84CF44B35FDA749A97C8E9F14877
                  1B093CEC3F12921DD8E391E47E9A196E1AADEBD1F532188B77BC4CA483C562E9
                  642B0D9B8430098BD812230ACD97D4579A9A9AEAEF661190FF004C33D7C87DD5
                  60A40000000049454E44AE426082}
                Proportional = True
              end
              object img5: TImage
                Left = 398
                Top = 17
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                  00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                  097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000003C94944
                  4154384F6D920D4CD47518C71FFE779D40EA6EA78D0E5094E2ED80A10112930D
                  5761E24B526E2E181AD1ACC54BAB15156FD941BC1CC88C9750E4CE977396C779
                  65B384646A711C1E2AC7242A04030C4F0C844B39E8B8DDFAF6FB5F3B88E17FFB
                  ECF93ECFFF79BEBF67FFFF8F003C12FA19FE741D59741575748DD1C5742FFC1F
                  D5CBB3B870C92AA31FACC7E9E2B459D46EC38A4E3B9619ED105EB1830CB3666A
                  9F3D4E57ECA18BE61624DAD10CD2DE73C82E5950D43F038D7916CADB3614DE9C
                  C1ABDD56441A1EC2B3F501A8F92F079D9FCC58303B271A0732A9F116F6EAC761
                  9E76C0E6F807BD163B5ACC7F4375CB0A79CF03BCD9398984CBE3907C7D1774DA
                  CCB893B9C088AA6E8491A21B09BA415CFE630A37276D1899B2A377C2868ED119
                  9C1B9A82EA570BF28CE3486EBD8B67B4C3F054F6831A18CA81B079A35CBD5652
                  DA89A21F47A0348DE15CBF056DB71FC2746F1A5DA3D3E8345BA1EBB3A0B46314
                  E9DF0FE359751FBC6A7A20A830811426ADD383325B6494D532E1F16E2B761CE9
                  C6FE96DF51A31F81FAFA28EA0D7770C46846D38D3F51DF61C63BDF0E60DBD11E
                  C8AAAE616571073C0ADB41B96D1394D72623DAA3CBA1D433A0642D285587B892
                  36EC6DECC20B950624D55DC5074DBF20EF9B3E7CACFB0DA92A1362150688DFBB
                  00C1DBE7E19EDD02CA68066536E710251E530A5E3A811529A7C1ED548376A821
                  7CE514A4E9CC34EF027696FF84972BF448AAD4237EFF453C95FD1D04C94DA0DD
                  1A76388B296C8114AD9228B6B6DA2DEE0B04249F4248EA5758F27C0328AE1EDC
                  730D7872971AC1691A04BEA641F0EB4DF049FE12C22D2AD06625888F8947415B
                  8FF15413C9CAD328A4DCE1155F07BFCD87C1455482220E30585C77005CE44170
                  518CE8CF414C13D3B4A11A14C388AD61D43A584C23F2CA179377C1A0676031C4
                  A1A520DF4F407E9FCEB3460E51D067783CBCDCC9D2080544A165A0C0125010EB
                  0F291B6451FCDFEF97E6CB991984AB0AC1F41C6EACB6ECE922F8AC57606D4C15
                  D66EA8C21A86749D024B59DDCD87F57B17C8E7EF914FE1725618E6CDFE8F87BF
                  1CAB222B218BAF4154E221446F3D84A82DF5CE5CCA36E3F81971CEF23923A7F0
                  2E0867DC7799F0A749424A10B0F12062B61FC68B2927B06DCF49861A91CC946D
                  749FC41F86CFCDBB8433917E1440D25C236FC4B16FF54458194237D562D32E15
                  76BFA5416AF619C42535421C243792282B60C1AC4B088542811BD163ECAE4B68
                  E51BFBC8EBFDB342DFFC217170F1985F74C558E0C6AA21DFF5F2B32449DFC7F7
                  F0BD02F62C32E2717777E73822E1DC4BF25F4D82EDB144090C6EB5ABCEF78844
                  22CE9503A07F014CFDD626CFF7A7C00000000049454E44AE426082}
                Proportional = True
              end
              object img6: TImage
                Left = 300
                Top = 17
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                  00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                  097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E3360000031B4944
                  4154384F6DD35D68D35718C7F1E79FC436A31D242A889BDAED627A65B721769A
                  4D64307C438A08C2BC184CDD2E65BBD940F005C15D6CD60BB7AE8AE8A443E8D6
                  6542354C9456ED9ADAB730146BD3A6F64DADD6C6374453B5353FBF27C5AAAB85
                  4FCF73FE7DCEEF9CF34F6A925EEB88B4A042DAF98BF457395CBD9F67AFEB7526
                  3DD82E2DD92A1DFB514A1FE00181FA1D8740501AC72AE971BD2F7B65B241DAF5
                  350527500B7A90441BEAF0277EC66EECA1976172D032FE5E4A51850C4631846E
                  FC877F518383D881EFC6FDC4F022E803E9B3628A1FD0856B486310BD68472B5C
                  D03E6C833BF997D8C45A06330A0B490D8B9855E31F34A3037D70274AA1097FA0
                  0CDF601D5662156B19CCBC6C7639460A987D0EF782DDBBF81BBFC25D258ADFC0
                  0721DEA3566031DC47F8A134B2505A6EF6E0C15EC83219D9C8883E1D1DD5574F
                  9F2A82D5D9ACBEA5F97BB877F20596E26D84310333315BDA6B363C1C9B924EEB
                  DDBB775570E78E8CD1EEDDD374C23F227CC5A3475AF5F8B1563E79A2089BCC82
                  071B1B1337911F53B2D998597FFF61DF952B2A1E1A52C9F0B0F2AF5F9739CC43
                  6C5074FBB666133E87F069709BE4DCBFAFDC4D1E3E7437396C964C6EC4D85B3D
                  3D2AEAEB935DBE2CA3B6DE5E999B0F0CC8D8C8AE5E950D0E8E6F72E386ECE64D
                  711B593A3D66B76E6D346B6E2EB44422153C7F5E85172FCA2E5C90B9F1D22559
                  4787BCCE4E1574772B4C7888F030E105FDFDF23DDF64602085C2F12F533CBED9
                  1A1BE535358960594B8BACB555BE444261828B089D9B4C6A6E5797DE4BA53407
                  616A1FCFACB373732E23F7ABB2D26FB5B50D5657273B7D5A76E68CBCFA7ABD79
                  EE9CDE696B5331A78DB4B7EB630223789F7A26CFBC44A2C1AAABFD1341B92216
                  0BD9A95371C8F130FDEC59CDE3A411C256B3701D016BB8F67C4E1A8CC7E376E2
                  04DFE5FFFDAFE526A5A5013B7EBCCC4E9ECCF86A6B15E654F338D5272C2CE58A
                  6B50DCD898C98BC5CA6CEAD4C02B6B9F178140C06F668508DAFAF525565EBEC5
                  AAAAA2F9478FD6876A6AEAA745A3517F45C5165BBBB624D743AF9F9F49414E30
                  18F47966F924FA261ACCDE705E9A7BAE272F2F6FA247923D0391069161F24847
                  7E0000000049454E44AE426082}
              end
              object img7: TImage
                Left = 482
                Top = 17
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                  00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                  097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000003984944
                  4154384F6D945B4C535914864F29855E24F5525BB1DC14A549A1201A8D26CE44
                  128D89B74463A22F2624C6E88BF14163225E62944C7C1EE303524A0D6DB133A4
                  838E9DC15405839DB68E514A48880A2935A288889072117A9C7FFE73024D893C
                  FC3967EDB5D677D65E7BED2300585C0E473E8A8AAE202FAF133A5D9CEF9D2829
                  B902A7337FB1F81F16A8CC69B3B9665A1062B3CB9621595A0A71E34688454510
                  B55A24B3B262C9E2E21A292E3D2F1D208867CF1ABE6834E13102666EDCC0F7DE
                  5E7C7FF30662672766BD5ECC5CBE8CA9CD9B91C8CCC4C4F2E5619C3E6D580CA4
                  1AD46AC3437979487675D104FE9B9C84D8D78764248219BF1FD30E07262E5DC2
                  D7EDDBF1392303232B56843139A992F253A05861E1F97E8D06132D2D10878721
                  7EFA04716808C98101CCF6F4E05B2884299F0FE3B5B5F87CE810DE9BCD78C7F4
                  8FEBD79F4F81BED6D599BA158A78FCC0014C85F9916010DFA25119928CC530CB
                  ED4D1334EE7663E4DA357C387204FD6BD6E035AB7AABD5C613F5F52619D45D51
                  71214CE68B952B3178FD3AC6DBDA9078FA14A3ECCBF0CD9B1875B93062B7E3FD
                  B973E8DFBF1FBD361BBAD9C7570A05BA087BCD7C19F4BCACEC593B418FA90EA5
                  12FD67CEE0EDC993E8AEAA42DFA95318A8A941FCE245F49D38819E1D3BF0AFD1
                  882063FFA1425494F9322860300C06962E4568CB163C649FFEA233C067A8B212
                  2FF7EC41D7C18388B22F2F77ED42C86AC593EC6C3C628CF4E127543037775006
                  FDBD766DB49533123E7C18CF18EC63C93E063CD0EB1158B70E8F2D16598FD897
                  076A35EED3F7A7E49F5387C5129541F7ADD65B2E26FBB9F77B1C3C179D9E3935
                  73DDCB3EC8A22DE9B739FD4EB5D0FFB0B4F4960CEAA8AE2E7764678F39753A34
                  B26C3B031AD2E464DF9AE873495AB2042E5675475AA7DC6AF55890F9324892CB
                  6CB6D7D1713B4D92DD407093C9846656DACCAD497273869C3939B8CD6ADCAB57
                  DBA5FC14A8FDD83173634ECE683ACCCEABD0C413F29694C0C7FBF607AF87A496
                  B232B87273E1D4EB4703478F9A178024DDDBB6EDA7469D2E310F73F0003C8585
                  F0F1F4FC3B77A26DEF5EB4EDDB8756C25849C2B761C3CFF3B90B4092BCBB7757
                  388CC6483DAB71B0179EFC7CB44A63C13168E744FB395B1E8B2572B7B2D2969E
                  B700A25028D4822068B2AAAA56D596971FFFD564BADB5050F0FC4E4141AF67D3
                  A64883CDE6F9C56AAD168A8B0D8C532995CAD4AF64014892E46450D6BC2D5CBD
                  AA576BB54661EB567D6A4D1032552A55C6BC0D40F81F9B66DA4F7A12A4D50000
                  000049454E44AE426082}
                Proportional = True
              end
              object lbl6: TLabel
                Left = 540
                Top = 37
                Width = 81
                Height = 13
                Caption = 'N'#195'O REALIZADA'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object img2: TImage
                Left = 572
                Top = 17
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                  00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E3360000032A4944
                  4154384F6D925928EC7114C7FF86660633C63EF6ACA1642BC97253B6D01519A5
                  C856945D8994E696874B511E30230DA564CB8317231E4CCC9BF13277C49BB234
                  79E0411E350FDF7BCECFCC745D7EF5E9FC97733EBFF35B2400DFB2BABA5AB5BC
                  BC6C20AC0683C1BAB2B262585B5BABFA2E97F9F2617E7EFEE7CCCC8C656161E1
                  8D0AB1B9B9898D8D0D984C262C2D2DBD2D2E2E5A48FEF3FFBA4F2F53535346BD
                  5E8FDDDD5D5C5F5FE3F1F111B7B7B7B0DBED383F3FC7FEFE3E4884D9D959C6F8
                  6FADF7617878787D6C6C0C168B05EFEFEF70B95C787979C1FDFDBD90DA6C369C
                  9C9C607B7B1B737373A04999F54FA2EEEE6E5D5757177676764417CFCFCF787D
                  7D15D1E9748AAEAEAEAE707A7A8AADAD2DD0B2313131019A1C2323233A21EAED
                  ED95373434D847474761B55A717171819B9B1BDCDDDDE1E9E949881F1E1EE070
                  38707C7C2CF68B9746025003E8ECECB40F0D0DC9A5CACACAB68A8A0A576D6D2D
                  689361369BC57E30070707383C3CC4D9D999887492989E9EC6C0C000DADBDBD1
                  D2D282A6A626974EA76B930A0A0AF608E4E6E6223B3B1B83838342D8D3D383F1
                  F171B1B946A311740584A4AFAF0F757575282B2B033580F2F2728E7B526A6AEA
                  65565616A833214B4B4B434646064A4B4BD1DADA8AFEFE7ED1014FD0D1D181EA
                  EA6AE4E5E5895C8EF9F9F9CCA514191979141B1B2B44BCBCA4A424444747233E
                  3E1E3C41515191A0A4A444142627278B9C949414501362628A47524040C0A4BF
                  BFBFF890999909954A85A0A0202F1A8D06C1C1C1080D0D45484808C2C2C2101E
                  1E2EA026A0D56A394E4A34B484938450ABD5748E12643299173F3F3F21F41447
                  444408B152A98442A1E0E8A4A8FDB84C92F48B053E3E3E42E48145DC45424282
                  E8D8032F9B65EE7CBDF742D250100E2EF6C049DC616262A238CDE2E262B14F1C
                  737272101313C3395CA3F08ADCB228E20F4B1816F152D2D3D385A0BEBE1ECDCD
                  CD686C6C1427465BC192286FBDE7C12D531126C2C5226E9F4FA6B0B010353535
                  424612171D0EE7A83FD57A1E68537DE96720A1247E10BF09B35C2EB7D1126D24
                  35530E7FE37F9C13E84BE38B88A113905127F2B8B8B88F9F922423346E649E3C
                  CEA1E17D0720FD0542A17D4AE6751EDD0000000049454E44AE426082}
                Proportional = True
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 8
    Top = 512
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 16
    Top = 520
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 0
    Top = 520
    PixelsPerInch = 96
  end
  object ilManifestacao: TImageList
    ColorDepth = cd32Bit
    Left = 368
    Top = 296
    Bitmap = {
      494C010105000800800010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000002000000001002000000000000020
      0000000000000000000000000000000000000000000000000000000000000000
      000100000000000000020000000A00000019000000190000000A000000020000
      0000000000010000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000002D0000007C000000BA080808D3121212D3131313BA0909097C0000
      002D000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0057000000E9000000FF0B0B0BFF242424FF3E3E3EFF535353FF4B4B4BFF1E1E
      1EE9020202570000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000005D0000
      00FF000000FF000000FF0B0B0BFF242424FF393939FF4A4A4AFF515151FF3F3F
      3FFF141414FF0101015D00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000002A000000F30000
      00FF000000FF000000FF020202FF161616FF272727FF2F2F2FFF2D2D2DFF2C2C
      2CFF191919FF010101F30000002A000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000300000093020202FF0404
      04FF000000FF000000FF000000FF040404FF111111FF171717FF181818FF1515
      15FF090909FF020202FF01010193000000030000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000017060606DE1C1C1CFF1D1D
      1DFF050505FF090909FF090909FF080808FF0B0B0BFF0E0E0EFF0F0F0FFF1111
      11FF0F0F0FFF121212FF0F0F0FDE010101170000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000004040445171717F2424242FF4040
      40FF161616FF151515FF242424FF333333FF353535FF343434FF252525FF1D1D
      1DFF212121FF232323FF212121F2090909450000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000B0B0B572A2A2AF53D3D3DFF2C2C
      2CFF292929FF323232FF505050FF696969FF6D6D6DFF6B6B6BFF555555FF3636
      36FF2C2C2CFF323232FF303030F5121212570000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000A0A0A33333333F02E2E2EFF4747
      47FF919191FF888888FF777777FF939393FF9E9E9EFF979797FF797979FF5757
      57FF434343FF454545FF424242F00D0D0D330000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000303030A363636CB5C5C5CFFAEAE
      AEFFC8C8C8FFD2D2D2FFCBCBCBFFC6C6C6FFCECECEFFB9B9B9FF9A9A9AFF7C7C
      7CFF666666FF595959FF454545CB0303030A0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000002121216B6D6D6DFFCACA
      CAFFE2E2E2FFE6E6E6FFEFEFEFFFEBEBEBFFE3E3E3FFD1D1D1FFB3B3B3FF9696
      96FF757575FF666666FF2A2A2A6B000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000404040D4B4B4BCC8E8E
      8EFFF0F0F0FFFFFFFFFFF2F2F2FFE3E3E3FFD8D8D8FFCACACAFFB3B3B3FF9595
      95FF787878FF5C5C5CCC0707070D000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000F0F0F275C5C
      5CD6999999FFD8D8D8FFEEEEEEFFE3E3E3FFD3D3D3FFBFBFBFFFA3A3A3FF8989
      89FF6C6C6CD61414142700000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000C0C
      0C1C4343438B818181EAA3A3A3FFACACACFFA6A6A6FF9C9C9CFF868686EA4D4D
      4D8B0F0F0F1B0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000020202041717172C4C4C4C88707070C4717171C4505050881A1A1A2C0303
      0304000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000070202021A0606062D0606062D0202021A000000070000
      0000000000000000000000000000000000000000000000000000000000000000
      0002000000000000000100000009010101140101011400000009000000010000
      0000000000030000000000000000000000000000000000000000000000000000
      000100000000000000000000000C0303031D0404042302020219000000080000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000A040404231111114411111144040404230000000A0000
      0000000000000000000000000000000000000000000000000000000000000000
      00010E0F0E462A372A96315634CE386639E4426C43E4446245CE2F3A30960E0F
      0E45000000010000000000000000000000000000000000000000000000000000
      0000090907332F2F1E7B616125B47C7C26CC7D7D2ECC64642FB42F2F217B0808
      0733000000000000000000000000000000000000000000000000000000000000
      0000020202182323266842425CAB42427FD044448BDB505080CD4444549F1818
      1954000000080000000000000000000000000000000000000000000000000000
      00071C1C1C56696665A994756CDD976256ED9E6B60ED9C847DDD6A6867A91C1C
      1C5600000007000000000000000000000000000000000000000000000006242D
      2581236526FC206823FF2F7131FF458448FF5D935EFF71A373FF6DA06FFF4782
      4AFD242D25820000000600000000000000000000000000000000000000002323
      1866A7A70CF1BCBC00FFC0C00CFFC7C725FFCECE3FFFD4D454FFD2D24DFFB0B0
      2BF1232318660000000000000000000000000000000000000000000000000606
      062845456BB902029BFF01019FFF1919A8FF3636B3FF4F4FBDFF5454BFFF3535
      B0FF4040549E01010112000000000000000000000000000000000000000E5B59
      599B731000FF751000FF852008FF933824FFA1503CFFAD6656FFAE6352FF943B
      27FF5B59599B0000000E000000000000000000000000000000022A372A922167
      24FF206723FF1F6523FF2E6F2FFF418042FF528C55FF619763FF6A9D6CFF6297
      63FF3A793DFF29362A920000000200000000000000000000000039392084BABA
      00FFBBBB00FFBABA00FFC0C00BFFC7C722FFCCCC35FFD2D246FFD5D54FFFD3D3
      42FFCACA18FF3B3B2184000000000000000000000000000000000303031F3B3B
      84D6000099FF000098FF04049DFF1A1AA6FF2E2EAEFF3E3EB4FF4747B6FF3F3F
      B5FF1E1EA8FF45456AB70000000B0000000000000000000000076A6665A97412
      00FF741200FF731000FF811B04FF8D2F1AFF98422DFF9D4E3AFFA25342FFA151
      3FFF8D2F15FF6A6666A90000000700000000000000001011104B216522FF2065
      22FF226624FF1F6421FF256826FF397338FF468247FF4E864DFF4C854CFF4C85
      4CFF417A41FF286A29FF1011104B000000000000000015150F4DBFBF00FFC2C2
      00FFC3C300FFC5C500FFC8C801FFCECE14FFD3D325FFD5D52DFFD7D72CFFD8D8
      2BFFD7D71EFFD2D203FF15150F4D00000000000000000000000542425DA80000
      98FF000098FF000099FF00009AFF0A0A9FFF1E1EA6FF2626A9FF2828A9FF2828
      AAFF1919A5FF05059DFF2A2A2F73000000000000000023232360741100FF7310
      00FF731100FF730F00FF751200FF83220BFF8D301CFF903623FF8F3622FF9035
      22FF8A2B16FF761400FF232323600000000000000006314A31B8256927FF2469
      27FF206622FF226725FF1E6622FF226A27FF2E7232FF337639FF38793CFF3679
      3BFF2A7231FF206C29FF314C33B80000000600000009858520CACCCC02FFCFCF
      02FFCFCF00FFD1D100FFD2D200FFD5D502FFD9D90FFFDBDB15FFDCDC14FFDEDE
      13FFDDDD07FFDDDD00FF8E8E20CA00000009000000000F0F0F4008089DFD0000
      99FF00009AFF00009AFF00009AFF00009AFF06069FFF0C0CA2FF0E0EA3FF0D0D
      A4FF0404A1FF00009CFF2E2E91E40303031F010101118E7B76CF801900FF7617
      00FF731000FF751400FF741200FF761400FF831E03FF872408FF87270CFF8725
      09FF831B00FF801800FF8F7D76CF010101110B0C0B3D256D32F3328241FF3081
      3EFF1A722AFF1C742CFF1B762FFF207A33FF247C38FF24803AFF1F7B34FF1D7B
      34FF1B7B34FF1A7B34FF247738F30B0C0B3D1C1C1459D3D301FEDCDC19FFDCDC
      0DFFDADA00FFDCDC00FFDDDD00FFDFDF00FFE0E000FFE1E100FFE3E300FFE5E5
      00FFE6E600FFE8E800FFE7E700FE1D1D1459000000093F3F549D0808A6FF2323
      B0FF0606A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF34343F851E1E1E59842502FE943714FF8F30
      0CFF851E00FF882300FF882200FF8B2300FF8A2500FF8B2800FF8C2700FF8C29
      00FF8E2900FF8F2C00FF8E3300FE1E1E1E591E2720731F883DFF449D5EFF3998
      55FF108332FF158839FF339853FF45A262FF45A264FF44A363FF329953FF188D
      3FFF138D3EFF178F40FF179041FF1E292273606025A4E2E206FFE8E834FFE8E8
      1FFFE4E400FFE7E700FFE9E908FFECEC18FFEEEE17FFEFEF16FFEFEF06FFEFEF
      00FFF1F100FFF4F400FFF4F400FF676725A4020202193B3B91DB2121B8FF5858
      CBFF1111B4FF0000A9FF0707B2FF1C1CBAFF1F1FBBFF1F1FBBFF1010B8FF0000
      B1FF0000B2FF0000B4FF0000B3FF45458DD157565497973701FFA75524FFA14A
      13FF932F00FF953200FF9F4409FFA7531AFFA7551CFFA8551AFFA14809FF993B
      00FF9C3D00FF9D4000FF9D4100FF57565497202E257A1C9648FF219B4FFF1095
      43FF209B4FFF30A45CFF4BB172FF6ABF8DFF70C293FF6BC190FF52B679FF2AA7
      5AFF109B48FF129E4AFF14A04EFF202F277A7D7D24B9ECEC07FFEFEF17FFEFEF
      00FFF0F005FFF4F408FFF7F72AFFF9F947FFFAFA4AFFFBFB47FFFBFB30FFFBFB
      0AFFFBFB00FFFEFE00FFFEFE01FF858527B90303031D2B2BA7EC1B1BC0FF1E1E
      C1FF0101B7FF0D0DBCFF2222C4FF4545CFFF5050D1FF5050D2FF3B3BCDFF1010
      C3FF0000BBFF0000BDFF0000BEFF3636A7E663615FA2A34A00FFA64E06FFA344
      00FFA74D02FFAA550AFFB76C29FFC28A47FFC48E4DFFC58C49FFBC7431FFAF5A
      08FFA84D00FFAB5200FFAC5300FF64625FA21115134F149E51FA08A049FF36B4
      6CFF8DD4AEFF86D2A8FF6BCA97FF8AD5ACFF9EDCBBFF8ED7B0FF63CA93FF37BB
      72FF19B05EFF12B05BFF14AC5AFA1115134F4D4D228EF7F700FFF8F800FFFAFA
      25FFFEFE72FFFEFE5EFFFFFF4FFFFFFF71FFFFFF82FFFFFF76FFFFFF56FFFFFF
      2FFFFFFF15FFFFFF17FFFFFF1BFF4F4F288E0101011445458BCB0000BDFF0303
      BDFF6161DCFF9494E7FF5959DBFF6565DEFF8383E3FF7979E3FF5353DCFF2424
      D0FF0101C7FF0000C7FF0000C9FF4A4A7DBD30303070AE5600FFAC5300FFBC70
      1FFFD3A663FFD2A25EFFCE9C51FFD7AE6EFFDDB886FFD9B173FFCF9A4CFFC181
      1EFFB96700FFB96700FFBA6700FF3030307001010114208250D137C37AFFA3E4
      C2FFAEE9CCFFC2F0D9FFC6F1DBFFC1EED9FFC6F2DBFFA9E9C9FF79DCADFF53D4
      96FF2FCC80FF12C46CFF238B59D1010101140A0A0835EDED0AF6FFFF33FFFFFF
      9DFFFFFFB4FFFFFFC4FFFFFFBAFFFFFFB6FFFFFFC2FFFFFFABFFFFFF84FFFFFF
      62FFFFFF48FFFFFF39FFEDED3BF60A0A0935000000032E2E387B0202CCFF7777
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7474E7FF4C4C
      E0FF2323D9FF0000D2FF0000D4FF1D1D205C04040423B08E5CE6C88B22FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB466FFD49F
      3CFFCD8D19FFC78300FFB4965CE604040423000000001A2A226E1FD180FFAAED
      CFFFDFF6EBFFDAF8EAFFE4FCF1FFE0FAEFFFCDF5E3FFB5F3D5FF8EEBBFFF60E1
      A7FF27D788FF05D475FF1B2B246E000000000000000065652AA1FFFF50FFFFFF
      C9FFFFFFD7FFFFFFE0FFFFFFEBFFFFFFE6FFFFFFDEFFFFFFCAFFFFFFA8FFFFFF
      8AFFFFFF64FFFFFF52FF65653AA10000000000000000050505252323BEED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7777
      EEFF3737E4FF0000DEFF40408CC5000000090000000046464587D39719FFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C674FFE0B3
      4DFFD89C18FFD49200FF4646458700000000000000000000000E218553C72BE0
      90FFD7F9EAFFFFFFFFFFFEFCFDFFDBF8EBFFBFF5DDFFAAF3D1FF80EDBDFF3CE5
      9DFF05E284FF218D5DC70000000E000000000000000005050425D3D33CE8FFFF
      84FFFFFFF4FFFFFFFFFFFFFFEEFFFFFFDDFFFFFFD0FFFFFFC3FFFFFFACFFFFFF
      8EFFFFFF6EFFD1D163E705050425000000000000000000000000292932740F0F
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7171
      F1FF1515E9FF0000E8FF1111124600000000000000000202021AAC9871D9E3B0
      31FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC767FFE6B5
      34FFE1A600FFAE9E71D90202021A0000000000000000000000000303031E2380
      51BD24EE97FF8BF9CBFFCBFBE8FFC5FAE3FFA0F7D3FF70F6BFFF30F3A2FF04F1
      8DFF23855BBD0303031E000000000000000000000000000000000F0F0C3FCFCF
      51E6FFFF90FFFFFFD3FFFFFFE8FFFFFFDEFFFFFFCFFFFFFFBDFFFFFFA4FFFFFF
      8BFFCFCF76E60F0F0D3E00000000000000000000000000000000000000083939
      58991414EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7575F6FF1F1F
      F4FF0000F2FF29293172000000000000000000000000000000000808082EAA9A
      73D6EDBD2DFFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE5AFFF0C12BFFEDB7
      01FFAD9F73D60808082E00000000000000000000000000000000000000000101
      011218292068239966C824E795F526FDA7FF1EFCA4FF16E993F5209A68C81829
      2268010101120000000000000000000000000000000000000000000000000505
      042452523691D3D37AE8FFFFA1FFFFFFADFFFFFFA9FFFFFFA1FFD3D385E85252
      3E91050504240000000000000000000000000000000000000000000000000000
      00071F1F24613939A8D32C2CF9FF4848FCFF4848FCFF2D2DFCFF0D0DFAFF3F3F
      8FC11414154B0000000000000000000000000000000000000000000000000303
      031D3C3C3C7DB5A672DAF8C81CFFFACE24FFF9CB18FFF9C807FFB5A770DA3C3C
      3C7D0303031D0000000000000000000000000000000000000000000000000000
      0000000000000000000F0D110F441C342A741C342A740D120F440000000F0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000004050505263B3B2F7B797955B0797955B03B3B2F7B050505260000
      0004000000000000000000000000000000000000000000000000000000000000
      0000000000000202021B2A2A357542429BC73131CAE3464689BB1E1E235F0000
      000E000000000000000000000000000000000000000000000000000000000000
      0000000000020303031F272727655C5B579A5D5C599B28282866040303200000
      000200000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000200000000100010000000000000100000000000000000000
      000000000000000000000000FFFFFF00E817000000000000F00F000000000000
      E007000000000000C00300000000000080010000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000080010000000000008001000000000000C003000000000000
      E007000000000000F00F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
end
