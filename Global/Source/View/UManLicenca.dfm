inherited FrmManLicenca: TFrmManLicenca
  Caption = 'Manuten'#231#227'o de Licen'#231'a de Softwares'
  ClientHeight = 544
  ClientWidth = 730
  ExplicitWidth = 736
  ExplicitHeight = 573
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 498
    Width = 730
    ExplicitTop = 498
    ExplicitWidth = 730
    inherited btnFechar: TBitBtn
      Left = 598
      ExplicitLeft = 598
    end
    inherited btnCancelar: TBitBtn
      Left = 469
      ExplicitLeft = 469
    end
    inherited btnConfirmar: TBitBtn
      Left = 597
      ExplicitLeft = 597
    end
  end
  inherited pnlDados: TPanel
    Width = 730
    Height = 498
    ExplicitWidth = 730
    ExplicitHeight = 498
    inherited pgcManutencao: TPageControl
      Width = 726
      Height = 494
      ExplicitWidth = 726
      ExplicitHeight = 494
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 718
        ExplicitHeight = 466
        inherited pnlDadosPrincipais: TPanel
          Width = 718
          Height = 466
          ExplicitWidth = 718
          ExplicitHeight = 466
          object grpEmpresa: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 71
            Width = 708
            Height = 153
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Empresa |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 1
            object Label2: TLabel
              Left = 10
              Top = 62
              Width = 71
              Height = 13
              Caption = 'Nome Fantasia'
              FocusControl = dbedtCLI_FANTASIA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 10
              Top = 20
              Width = 60
              Height = 13
              Caption = 'Raz'#227'o Social'
              FocusControl = dbedtCLI_NOME
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 10
              Top = 104
              Width = 25
              Height = 13
              Caption = 'CNPJ'
              FocusControl = dbedtCLI_CNPJ_CPF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 206
              Top = 104
              Width = 87
              Height = 13
              Caption = 'Inscri'#231#227'o Estadual'
              FocusControl = dbedtCLI_IE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label32: TLabel
              Left = 402
              Top = 104
              Width = 150
              Height = 13
              Caption = 'CRT - C'#243'digo Regime Tribut'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label65: TLabel
              Left = 535
              Top = 62
              Width = 79
              Height = 13
              Caption = 'Tipo da Empresa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCLI_FANTASIA: TcxDBTextEdit
              Left = 10
              Top = 77
              DataBinding.DataField = 'CLI_FANTASIA'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 1
              Width = 519
            end
            object dbedtCLI_NOME: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'CLI_NOME'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 0
              Width = 684
            end
            object dbedtCLI_CNPJ_CPF: TcxDBTextEdit
              Left = 10
              Top = 120
              DataBinding.DataField = 'CLI_CNPJ_CPF'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 3
              Width = 190
            end
            object dbedtCLI_IE: TcxDBTextEdit
              Left = 206
              Top = 120
              DataBinding.DataField = 'CLI_IE'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 4
              Width = 190
            end
            object dbcbbCLI_CRT: TJvDBComboBox
              Left = 402
              Top = 120
              Width = 292
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'CLI_CRT'
              DataSource = DMLicencas.dsLISTA_CLIENTES
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                '1 - SIMPLES NACIONAL'
                '2 - SIMPLES NACIONAL - EXCESSO DE SUBLIMITE DA RECEITA BRUTA'
                '3 - TRIBUTA'#199#195'O NORMAL')
              ParentFont = False
              ReadOnly = True
              TabOrder = 5
              Values.Strings = (
                '1'
                '2'
                '3')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbCLI_TIPO: TJvDBComboBox
              Left = 535
              Top = 77
              Width = 159
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'CLI_TIPO'
              DataSource = DMLicencas.dsLISTA_CLIENTES
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'COM'#201'RCIO'
                'IND'#218'STRIA')
              ParentFont = False
              ReadOnly = True
              TabOrder = 2
              Values.Strings = (
                'C'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object grpEndereco: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 224
            Width = 708
            Height = 112
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Endere'#231'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object Label6: TLabel
              Left = 10
              Top = 20
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              FocusControl = dbedtCLI_ENDERECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 245
              Top = 62
              Width = 33
              Height = 13
              Caption = 'Cidade'
              FocusControl = dbedtCLI_CIDADE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 566
              Top = 20
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              FocusControl = dbedtCLI_NUMERO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 10
              Top = 62
              Width = 28
              Height = 13
              Caption = 'Bairro'
              FocusControl = dbedtCLI_BAIRRO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 565
              Top = 62
              Width = 19
              Height = 13
              Caption = 'CEP'
              FocusControl = dbedtCLI_CEP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label18: TLabel
              Left = 533
              Top = 62
              Width = 13
              Height = 13
              Caption = 'UF'
              FocusControl = dbedtCLI_CEP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCLI_ENDERECO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'CLI_ENDERECO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 550
            end
            object dbedtCLI_CIDADE: TcxDBTextEdit
              Left = 245
              Top = 78
              DataBinding.DataField = 'CLI_CIDADE'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 2
              Width = 283
            end
            object dbedtCLI_NUMERO: TcxDBTextEdit
              Left = 566
              Top = 36
              DataBinding.DataField = 'CLI_NUMERO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 1
              Width = 128
            end
            object dbedtCLI_BAIRRO: TcxDBTextEdit
              Left = 10
              Top = 78
              DataBinding.DataField = 'CLI_BAIRRO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 3
              Width = 229
            end
            object dbedtCLI_CEP: TcxDBTextEdit
              Left = 566
              Top = 78
              DataBinding.DataField = 'CLI_CEP'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 4
              Width = 128
            end
            object dbedtCLI_UF: TcxDBTextEdit
              Left = 534
              Top = 78
              DataBinding.DataField = 'CLI_UF'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 5
              Width = 26
            end
          end
          object grpContato: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 336
            Width = 708
            Height = 120
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Contato |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            DesignSize = (
              708
              120)
            object Label12: TLabel
              Left = 432
              Top = 62
              Width = 42
              Height = 13
              Caption = 'Telefone'
              FocusControl = dbedtCLI_TELEFONE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 566
              Top = 62
              Width = 33
              Height = 13
              Caption = 'Celular'
              FocusControl = dbedtCLI_CELULAR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 10
              Top = 62
              Width = 24
              Height = 13
              Caption = 'Email'
              FocusControl = dbedtCLI_EMAIL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 10
              Top = 20
              Width = 39
              Height = 13
              Caption = 'Contato'
              FocusControl = dbedtCLI_CONTATO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label23: TLabel
              Left = 402
              Top = 20
              Width = 43
              Height = 13
              Caption = 'Revenda'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtCLI_TELEFONE: TcxDBTextEdit
              Left = 432
              Top = 78
              DataBinding.DataField = 'CLI_TELEFONE'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 3
              Width = 128
            end
            object dbedtCLI_CELULAR: TcxDBTextEdit
              Left = 566
              Top = 78
              DataBinding.DataField = 'CLI_CELULAR'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 4
              Width = 128
            end
            object dbedtCLI_EMAIL: TcxDBTextEdit
              Left = 10
              Top = 78
              DataBinding.DataField = 'CLI_EMAIL'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 2
              Width = 416
            end
            object dbedtCLI_CONTATO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'CLI_CONTATO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 386
            end
            object dbedtCLI_REVENDA: TJvDBComboEdit
              Left = 402
              Top = 35
              Width = 66
              Height = 21
              DataField = 'CLI_REVENDA'
              DataSource = DMLicencas.dsLISTA_CLIENTES
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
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
              TabOrder = 1
              OnButtonClick = dbedtCLI_REVENDAButtonClick
              OnExit = dbedtCLI_REVENDAExit
            end
            object edtNomeRevenda: TcxTextEdit
              Left = 474
              Top = 35
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 5
              Width = 220
            end
          end
          object grpLicenca: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 708
            Height = 69
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Licen'#231'a |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label1: TLabel
              Left = 436
              Top = 20
              Width = 97
              Height = 13
              Caption = 'Data e hora registro'
              FocusControl = dbedtCLI_DT_LANCAMENTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 568
              Top = 20
              Width = 124
              Height = 13
              Caption = 'Data e hora '#250'ltimo acesso'
              FocusControl = dbedtCLI_ULTIMO_ACESSO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label13: TLabel
              Left = 222
              Top = 20
              Width = 37
              Height = 13
              Caption = 'Sistema'
              FocusControl = dbedtCLI_SISTEMA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label19: TLabel
              Left = 349
              Top = 20
              Width = 33
              Height = 13
              Caption = 'Vers'#227'o'
              FocusControl = dbedtCLI_VERSAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label33: TLabel
              Left = 10
              Top = 20
              Width = 31
              Height = 13
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label20: TLabel
              Left = 118
              Top = 20
              Width = 40
              Height = 13
              Caption = 'Validade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCLI_DT_LANCAMENTO: TcxDBTextEdit
              Left = 436
              Top = 36
              DataBinding.DataField = 'CLI_DT_LANCAMENTO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 1
              Width = 126
            end
            object dbedtCLI_ULTIMO_ACESSO: TcxDBTextEdit
              Left = 568
              Top = 36
              DataBinding.DataField = 'CLI_ULTIMO_ACESSO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 2
              Width = 126
            end
            object dbedtCLI_SISTEMA: TcxDBTextEdit
              Left = 222
              Top = 36
              DataBinding.DataField = 'CLI_SISTEMA'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 0
              Width = 121
            end
            object dbedtCLI_VERSAO: TcxDBTextEdit
              Left = 349
              Top = 36
              DataBinding.DataField = 'CLI_VERSAO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 3
              Width = 81
            end
            object dbcbbCLI_STATUS: TJvDBComboBox
              Left = 10
              Top = 36
              Width = 101
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'CLI_STATUS'
              DataSource = DMLicencas.dsLISTA_CLIENTES
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ItemHeight = 15
              Items.Strings = (
                'VALIDADE'
                'ATIVO'
                'INATIVO'
                'BLOQUEADO')
              ParentFont = False
              TabOrder = 4
              Values.Strings = (
                'V'
                'A'
                'I'
                'B')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtCLI_VALIDADE: TJvDBDateEdit
              Left = 117
              Top = 36
              Width = 99
              Height = 21
              DataField = 'CLI_VALIDADE'
              DataSource = DMLicencas.dsLISTA_CLIENTES
              ReadOnly = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ShowNullDate = False
              TabOrder = 5
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 784
    Top = 544
  end
  inherited ApplicationEvents: TApplicationEvents
    OnException = ApplicationEventsException
    Left = 128
    Top = 544
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 200
    Top = 552
    PixelsPerInch = 96
  end
end
