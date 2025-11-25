inherited FrmManFornecedor: TFrmManFornecedor
  Caption = 'Manuten'#231#227'o de Fornecedores'
  ClientHeight = 552
  ClientWidth = 734
  OnClose = FormClose
  ExplicitWidth = 740
  ExplicitHeight = 581
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 506
    Width = 734
    ExplicitTop = 506
    ExplicitWidth = 734
    inherited btnFechar: TBitBtn
      Left = 602
      ExplicitLeft = 602
    end
    inherited btnCancelar: TBitBtn
      Left = 478
      ExplicitLeft = 478
    end
    inherited btnConfirmar: TBitBtn
      Left = 602
      ExplicitLeft = 602
    end
    object dbchkFOR_CLIENTE: TcxDBCheckBox
      Left = 26
      Top = 13
      Caption = 'Sincroniza com Cliente'
      DataBinding.DataField = 'FOR_CLIENTE'
      DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
      ParentFont = False
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'S'
      Properties.ValueUnchecked = 'N'
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clNavy
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.BorderColor = clWindowText
      StyleDisabled.TextColor = clBtnText
      TabOrder = 3
      Width = 154
    end
  end
  inherited pnlDados: TPanel
    Width = 734
    Height = 506
    ExplicitWidth = 734
    ExplicitHeight = 506
    inherited pgcManutencao: TPageControl
      Width = 730
      Height = 502
      ActivePage = tsObservacao
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitWidth = 730
      ExplicitHeight = 502
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 722
        ExplicitHeight = 474
        inherited pnlDadosPrincipais: TPanel
          Width = 722
          Height = 474
          ExplicitWidth = 722
          ExplicitHeight = 474
          object grpFornecedor: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 712
            Height = 145
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Fornecedor |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 0
            object Label1: TLabel
              Left = 15
              Top = 18
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 15
              Top = 102
              Width = 116
              Height = 13
              Caption = 'Nome Fantasia / Apelido'
              FocusControl = dbedtFOR_FANTASIA_APELIDO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 15
              Top = 61
              Width = 97
              Height = 13
              Caption = 'Raz'#227'o Social / Nome'
              FocusControl = dbedtFOR_RSOCIAL_NOME
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 214
              Top = 18
              Width = 54
              Height = 13
              Caption = 'CNPJ / CPF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 370
              Top = 18
              Width = 111
              Height = 13
              Caption = 'Inscri'#231#227'o Estadual / RG'
              FocusControl = dbedtFOR_IE_RG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label17: TLabel
              Left = 569
              Top = 101
              Width = 129
              Height = 13
              Caption = 'Dt Institui'#231#227'o / Nascimento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 595
              Top = 18
              Width = 70
              Height = 13
              Caption = 'Data Cadastro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label21: TLabel
              Left = 497
              Top = 18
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
            object Label22: TLabel
              Left = 107
              Top = 18
              Width = 57
              Height = 13
              Caption = 'Tipo Pessoa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnConsultarCNPJCPF: TSpeedButton
              Left = 343
              Top = 34
              Width = 25
              Height = 21
              Hint = 'Pesquisar Cliente'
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
              OnClick = btnConsultarCNPJCPFClick
            end
            object lbl54: TLabel
              Left = 361
              Top = 101
              Width = 84
              Height = 13
              Caption = 'Regime Tribut'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label24: TLabel
              Left = 595
              Top = 60
              Width = 95
              Height = 13
              Caption = 'Documento Exterior'
              FocusControl = dbedtFOR_DOC_EXTERIOR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtFOR_FANTASIA_APELIDO: TcxDBTextEdit
              Left = 15
              Top = 117
              DataBinding.DataField = 'FOR_FANTASIA_APELIDO'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 8
              OnKeyPress = dbedtFOR_FANTASIA_APELIDOKeyPress
              Width = 340
            end
            object dbedtFOR_RSOCIAL_NOME: TcxDBTextEdit
              Left = 15
              Top = 76
              DataBinding.DataField = 'FOR_RSOCIAL_NOME'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 6
              OnKeyPress = dbedtFOR_RSOCIAL_NOMEKeyPress
              Width = 574
            end
            object dbedtFOR_IE_RG: TcxDBTextEdit
              Left = 370
              Top = 34
              DataBinding.DataField = 'FOR_IE_RG'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 3
              Width = 121
            end
            object dbedtFOR_ID: TcxDBTextEdit
              Left = 15
              Top = 34
              DataBinding.DataField = 'FOR_ID'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 86
            end
            object dbedtFOR_DT_CADASTRO: TJvDBDateEdit
              Left = 595
              Top = 34
              Width = 104
              Height = 21
              DataField = 'FOR_DT_CADASTRO'
              DataSource = DMFornecedor.dsTB_FORNECEDOR
              ReadOnly = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 5
            end
            object dbcbbFOR_STATUS: TJvDBComboBox
              Left = 497
              Top = 34
              Width = 92
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FOR_STATUS'
              DataSource = DMFornecedor.dsTB_FORNECEDOR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ATIVO'
                'INATIVO')
              ParentFont = False
              TabOrder = 4
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtFOR_DT_NASCIMENTO: TJvDBDateEdit
              Left = 569
              Top = 117
              Width = 130
              Height = 21
              DataField = 'FOR_DT_NASCIMENTO'
              DataSource = DMFornecedor.dsTB_FORNECEDOR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 10
            end
            object dbcbbFOR_TIPO_PESSOA: TJvDBComboBox
              Left = 107
              Top = 34
              Width = 101
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FOR_TIPO_PESSOA'
              DataSource = DMFornecedor.dsTB_FORNECEDOR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'F'#205'SICA'
                'JUR'#205'DICA'
                'INDEFINIDO')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'F'
                'J'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbFOR_TIPO_PESSOAChange
            end
            object dbcbbFOR_REGIME: TJvDBComboBox
              Left = 361
              Top = 117
              Width = 202
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'FOR_REGIME'
              DataSource = DMFornecedor.dsTB_FORNECEDOR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'NORMAL'
                'SIMPLES NACIONAL'
                'MICRO EMPREENDEDOR'
                'CONSUMIDOR FINAL'
                'IND'#218'STRIA'
                'PRODUTOR RURAL')
              ParentFont = False
              TabOrder = 9
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'N'
                'S'
                'M'
                'C'
                'I'
                'P')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtFOR_DOC_EXTERIOR: TcxDBTextEdit
              Left = 595
              Top = 76
              DataBinding.DataField = 'FOR_DOC_EXTERIOR'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 7
              Width = 104
            end
            object dbmskFOR_CNPJ_CPF: TcxDBMaskEdit
              Left = 214
              Top = 34
              DataBinding.DataField = 'FOR_CNPJ_CPF'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.IncrementalSearch = False
              Properties.EditMask = '000\.000\.000\-00;0;_'
              Properties.UseNullString = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 2
              OnExit = dbmskFOR_CNPJ_CPFExit
              Width = 128
            end
          end
          object grpEndereco: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 147
            Width = 712
            Height = 148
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
            TabOrder = 1
            object Label7: TLabel
              Left = 15
              Top = 20
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              FocusControl = dbedtFOR_ENDERECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 15
              Top = 62
              Width = 65
              Height = 13
              Caption = 'Complemento'
              FocusControl = dbedtFOR_COMPLEMENTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 589
              Top = 20
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              FocusControl = dbedtFOR_NUMERO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 366
              Top = 62
              Width = 28
              Height = 13
              Caption = 'Bairro'
              FocusControl = dbedtFOR_BAIRRO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 15
              Top = 104
              Width = 33
              Height = 13
              Caption = 'Cidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label12: TLabel
              Left = 547
              Top = 104
              Width = 19
              Height = 13
              Caption = 'CEP'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label18: TLabel
              Left = 366
              Top = 104
              Width = 13
              Height = 13
              Caption = 'UF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbUF: TLabel
              Left = 366
              Top = 120
              Width = 34
              Height = 21
              Alignment = taCenter
              AutoSize = False
              Color = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = False
              Layout = tlCenter
            end
            object Label19: TLabel
              Left = 406
              Top = 104
              Width = 79
              Height = 13
              Caption = 'C'#243'digo Municipio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbCodMunicipio: TLabel
              Left = 406
              Top = 120
              Width = 135
              Height = 21
              AutoSize = False
              Color = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
              Transparent = False
              Layout = tlCenter
            end
            object dbedtFOR_ENDERECO: TcxDBTextEdit
              Left = 15
              Top = 36
              DataBinding.DataField = 'FOR_ENDERECO'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              OnKeyPress = dbedtFOR_ENDERECOKeyPress
              Width = 568
            end
            object dbedtFOR_COMPLEMENTO: TcxDBTextEdit
              Left = 15
              Top = 78
              DataBinding.DataField = 'FOR_COMPLEMENTO'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              OnKeyPress = dbedtFOR_COMPLEMENTOKeyPress
              Width = 345
            end
            object dbedtFOR_NUMERO: TcxDBTextEdit
              Left = 589
              Top = 36
              DataBinding.DataField = 'FOR_NUMERO'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              OnKeyPress = dbedtFOR_NUMEROKeyPress
              Width = 110
            end
            object dbedtFOR_BAIRRO: TcxDBTextEdit
              Left = 366
              Top = 78
              DataBinding.DataField = 'FOR_BAIRRO'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 3
              OnKeyPress = dbedtFOR_BAIRROKeyPress
              Width = 333
            end
            object dbcbbFOR_CIDADE: TcxDBLookupComboBox
              Left = 15
              Top = 120
              DataBinding.DataField = 'FOR_CIDADE'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'CID_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'CID_NOME'
                end
                item
                  FieldName = 'est_sigla'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMCidade.dsLISTA_CIDADE
              TabOrder = 4
              OnExit = dbcbbFOR_CIDADEExit
              Width = 345
            end
            object dbmskFOR_CEP: TcxDBMaskEdit
              Left = 547
              Top = 120
              DataBinding.DataField = 'FOR_CEP'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.IncrementalSearch = False
              Properties.EditMask = '00000\-999;0;_'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 152
            end
          end
          object grpContato: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 295
            Width = 712
            Height = 108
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
            TabOrder = 2
            object Label13: TLabel
              Left = 330
              Top = 62
              Width = 42
              Height = 13
              Caption = 'Telefone'
              FocusControl = dbedtFOR_TELEFONE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 455
              Top = 62
              Width = 18
              Height = 13
              Caption = 'Fax'
              FocusControl = dbedtFOR_FAX
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 579
              Top = 62
              Width = 33
              Height = 13
              Caption = 'Celular'
              FocusControl = dbedtFOR_CELULAR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 15
              Top = 63
              Width = 24
              Height = 13
              Caption = 'Email'
              FocusControl = dbedtFOR_EMAIL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label20: TLabel
              Left = 15
              Top = 20
              Width = 39
              Height = 13
              Caption = 'Contato'
              FocusControl = dbedtFOR_CONTATO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtFOR_TELEFONE: TcxDBTextEdit
              Left = 330
              Top = 78
              DataBinding.DataField = 'FOR_TELEFONE'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              OnKeyPress = dbedtFOR_TELEFONEKeyPress
              Width = 119
            end
            object dbedtFOR_FAX: TcxDBTextEdit
              Left = 455
              Top = 78
              DataBinding.DataField = 'FOR_FAX'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 3
              OnKeyPress = dbedtFOR_FAXKeyPress
              Width = 119
            end
            object dbedtFOR_CELULAR: TcxDBTextEdit
              Left = 580
              Top = 78
              DataBinding.DataField = 'FOR_CELULAR'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 4
              OnKeyPress = dbedtFOR_CELULARKeyPress
              Width = 119
            end
            object dbedtFOR_EMAIL: TcxDBTextEdit
              Left = 15
              Top = 78
              DataBinding.DataField = 'FOR_EMAIL'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              TabOrder = 1
              Width = 310
            end
            object dbedtFOR_CONTATO: TcxDBTextEdit
              Left = 15
              Top = 35
              DataBinding.DataField = 'FOR_CONTATO'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              OnKeyPress = dbedtFOR_CONTATOKeyPress
              Width = 684
            end
          end
          object GroupBox5: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 403
            Width = 712
            Height = 69
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alClient
            Caption = '| Plano de Contas |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 3
            object Label75: TLabel
              Left = 15
              Top = 20
              Width = 74
              Height = 13
              Caption = 'Contas '#224' Pagar'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label76: TLabel
              Left = 204
              Top = 20
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnAlterarConta: TSpeedButton
              Left = 96
              Top = 36
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
              NumGlyphs = 2
              ParentFont = False
              OnClick = btnAlterarContaClick
            end
            object btnIncluirConta: TSpeedButton
              Left = 70
              Top = 36
              Width = 25
              Height = 21
              Hint = 'Incluir Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              OnClick = btnIncluirContaClick
            end
            object Label23: TLabel
              Left = 122
              Top = 20
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label25: TLabel
              Left = 362
              Top = 20
              Width = 73
              Height = 13
              Caption = 'Conta Despesa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label26: TLabel
              Left = 551
              Top = 20
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnAlterarContaDesp: TSpeedButton
              Left = 443
              Top = 36
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
              NumGlyphs = 2
              ParentFont = False
              OnClick = btnAlterarContaDespClick
            end
            object btnIncluirContaDesp: TSpeedButton
              Left = 417
              Top = 36
              Width = 25
              Height = 21
              Hint = 'Incluir Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              OnClick = btnIncluirContaClick
            end
            object Label27: TLabel
              Left = 469
              Top = 20
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDescPlanoContas: TcxTextEdit
              Left = 204
              Top = 36
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 152
            end
            object dbedtFOR_PLANO_CONTAS: TJvDBComboEdit
              Left = 15
              Top = 36
              Width = 54
              Height = 21
              DataField = 'FOR_PLANO_CONTAS'
              DataSource = DMFornecedor.dsTB_FORNECEDOR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 0
              OnButtonClick = dbedtFOR_PLANO_CONTASButtonClick
              OnExit = dbedtFOR_PLANO_CONTASExit
            end
            object edtCodPlanoContas: TcxTextEdit
              Left = 122
              Top = 36
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 1
              Width = 81
            end
            object edtDescContaDesp: TcxTextEdit
              Left = 551
              Top = 36
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 3
              Width = 152
            end
            object dbedtFOR_PLANO_CONTAS_DESP: TJvDBComboEdit
              Left = 362
              Top = 36
              Width = 54
              Height = 21
              DataField = 'FOR_PLANO_CONTAS_DESP'
              DataSource = DMFornecedor.dsTB_FORNECEDOR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 4
              OnButtonClick = dbedtFOR_PLANO_CONTAS_DESPButtonClick
              OnExit = dbedtFOR_PLANO_CONTAS_DESPExit
            end
            object edtCodContaDesp: TcxTextEdit
              Left = 469
              Top = 36
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 5
              Width = 81
            end
          end
        end
      end
      object tsFinanceiro: TTabSheet
        Caption = 'Financeiro'
        ImageIndex = 2
        object pnlFinanceiro: TPanel
          Left = 0
          Top = 0
          Width = 722
          Height = 474
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlDadosComeciais'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object pgcFinanceiro: TPageControl
            Left = 2
            Top = 2
            Width = 718
            Height = 470
            ActivePage = tsPagamentosAbertos
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnChange = pgcFinanceiroChange
            object tsPagamentosAbertos: TTabSheet
              Caption = 'Pagamentos Abertos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageIndex = 3
              ParentFont = False
              object pnlPagamentosAbertos: TPanel
                Left = 0
                Top = 0
                Width = 710
                Height = 442
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlPagamentosAbertos'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object pnlLegendaRec: TPanel
                  Left = 2
                  Top = 384
                  Width = 706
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
                  TabOrder = 2
                  object grp2: TGroupBox
                    Left = 5
                    Top = 2
                    Width = 696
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
                    object lbl12: TLabel
                      Left = 125
                      Top = 33
                      Width = 40
                      Height = 13
                      Caption = 'ABERTO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl14: TLabel
                      Left = 180
                      Top = 33
                      Width = 124
                      Height = 13
                      Caption = 'PARCIALMENTE BAIXADO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl16: TLabel
                      Left = 425
                      Top = 33
                      Width = 37
                      Height = 13
                      Caption = 'D'#201'BITO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl17: TLabel
                      Left = 477
                      Top = 33
                      Width = 45
                      Height = 13
                      Caption = 'CR'#201'DITO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl18: TLabel
                      Left = 537
                      Top = 33
                      Width = 33
                      Height = 13
                      Caption = 'JUROS'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object img13: TImage
                      Left = 490
                      Top = 14
                      Width = 18
                      Height = 18
                      AutoSize = True
                      Picture.Data = {
                        0A544A504547496D6167651E060000FFD8FFE000104A46494600010101006000
                        600000FFDB004300010101010101010101010101010101010101010101010101
                        0101010101010101010101010101010101010101010101010101010101010101
                        0101010101010101FFDB00430101010101010101010101010101010101010101
                        0101010101010101010101010101010101010101010101010101010101010101
                        01010101010101010101010101FFC20011080012001203011100021101031101
                        FFC400190000020301000000000000000000000000070802030906FFC4001B01
                        000202030100000000000000000000000006040501020703FFDA000C03010002
                        100310000001D0F4DBC846F5EE5E97837CCDAEEA79C3CEC48ED0EF857835603F
                        FFC4001C1000010501010100000000000000000000060103040507020800FFDA
                        0008010100010502B33A0F9AFDA1267235313660E8E95F9FDFB5D1665AF2733B
                        CF6F904DD9D5628779EEC6C0864FDFFFC4002611000201030304010500000000
                        0000000001030204111205213100061322512032416172FFDA0008010301013F
                        01A0EDED4751A715298A62A94A50517342CBE51BE5150DEF63122E7117077F59
                        5A9BB6354AA54D908A6260D724A5ADC1DE541B4E0018E24FC7BDBF37B7476D8F
                        239EA835DA15D1D1536A144DA89E98E93A8E69663124C8B0074491B097F60802
                        F1FBB3A2EEC422043295912CA8AC63053F8E214BA81E9141CA3EEB3180C881EB
                        91E7A9726C49DCEF2E4FECF3BFCEE7E8FFC40026110002020103030305000000
                        000000000001020304051112210006130720223132334142FFDA000801020101
                        3F01CD77D6030378E3EE496A4B31A24B656A5679D69C526D28F6981508195D5B
                        45DEFB590951BD37643D45EDBC75A8ABCCF72449AB55B8B72BD6F35415AE0061
                        959C3F940208D4787703F1D0B71D02180653A8600823E841E41EB35D979A9F2B
                        98BF82CC56A30F71558EA65A1B55CCAEAAB10819EAC8AAC4168F5E3588A33311
                        27E3F1E5FD31BB76657AF92AEEB5E862ABC06F79E47B36289D277BA0249AC33A
                        C92B8457721F6270835E93508A08552157509F603A721781F11FCF038FD0F67F
                        FFC4002410000203000104020203000000000000000304010205141112132206
                        230015212431FFDA0008010100063F02A13E53CCD25CA39693C45572B990A62B
                        3615B3F4F717FAC0EB5A6AC8DC8A9B9ABAC8BA25C01FB8ACBE1AE12F7C06ECA2
                        BA4B68FC77306BE1982F0A78D3AE925608DE4CBDE3866844A5CAF68F8A603410
                        10500D46E13D207D5A29D4802555787E8DAD525CC1BDE007820A2F708AD68AF5
                        B0E93EB1A19D87BC9E49CB8EA7C67790D05E0AC973B2D61E525B19B6A792F75B
                        4F3C232D4D1C781B646D7EE0B0090A92F4EDA9E04B3315553F63C8331A4FE775
                        820CE18A16CCDB42087E326BDCA72B3215E95E9F8E6F39A119CDEDB4C6BB59F1
                        78E88B1A45B3874E3B16353A2C43583E862D7D3D4978F696B555FEB6A21E5E0E
                        903E97D3EF58E4BF15C1F6B0BF7100025BC44A775C22B4FF0023A4C6939BEF39
                        B8DA1E5E0B5B0C9B4D94BAD54A4F10EEDCC55FAD186293E1B53D4E6AFF0084BF
                        5FCFFFC4001A100100030101010000000000000000000001001121711031FFDA
                        0008010100013F21A26BA9F8DAE1286F6C04F674CE04384C7462B0427A05EC0E
                        B7646FDF1158D6ABF721AB56126945F8E395B571725982FD3C3F87F2D2449D46
                        F5CA3E63D23D1BBB61C1584C66F3FFDA000C0301000200030000001046B8C01F
                        FFC4001B11010100030003000000000000000000000111002131204161FFDA00
                        08010301013F108C671F9D313D8D462C15ADC56429088D6D386D814822207A26
                        91FA3836C0E939A559581FC588E71A1B2D28DA3B0D60A17096384AC8A2CDFB17
                        6F7C3FFFC4001B11010101000203000000000000000000000111002041213151
                        FFDA0008010201013F10318F2D50D0073845A456A0361EFCB28D0693B0E32850
                        3D8888FCC640A09608FE3B174D70081A1C39B6886A0805D572202D5B529A0BE8
                        E1FFC4001810010101010100000000000000000000000100112110FFDA000801
                        0100013F10EDC116C8327BC8BB1C74D61F7E5D6D87E328DCFC58CF108434937C
                        BEE1D43D47CD7E2C21DDD8F275BF98BE47B98399AC0CF726B108C5BC05960F8D
                        9559E166DD6EE8F3C7FF00FFD9}
                    end
                    object img14: TImage
                      Left = 544
                      Top = 14
                      Width = 18
                      Height = 18
                      AutoSize = True
                      Picture.Data = {
                        0A544A504547496D616765E4040000FFD8FFE000104A46494600010101006000
                        600000FFDB004300010101010101010101010101010101010101010101010101
                        0101010101010101010101010101010101010101010101010101010101010101
                        0101010101010101FFDB00430101010101010101010101010101010101010101
                        0101010101010101010101010101010101010101010101010101010101010101
                        01010101010101010101010101FFC00011080012001203011100021101031101
                        FFC4001700000301000000000000000000000000000708090AFFC40024100002
                        02030100010403010000000000000506040701020308090A12141500111618FF
                        C4001801000301010000000000000000000000000007080609FFC40027110002
                        0202020104010501000000000000030402050106000708111213140915212331
                        3241FFDA000C03010002110311003F00D4558B7151EF62FCEF677AA82B2BBD6D
                        EB1BB0152BE62A746E983F52CA096514E51EB4B12DF5399343087521600583AB
                        24C98779392BAAA733C658550337321A199C73D7DB3576BA5A4158619CCAFEE9
                        3A247EB8A24C61D7A5ED0E4F99107F183D7FD923EF947FE433C717537476E7DC
                        C8F68D86A25A4103A8BACF64ED7DAB170F309909ABEAC189EC87531024E61BB5
                        94258FAAA1A4A04B9FDA6D0BFBE2EBE4DF547C73FA32CF1E81E1F4A65F245EB2
                        57181D2BBD82D502A9EADACFD97A2158C504B82857C42624592BBAE6377D99A2
                        9E190CFF00E1AFE3B28B4856A580C403E5354ED9D5370B31D456FEA6BBA75CCC
                        AB1B04B0B8DB1AF997CFF5CA331E1290B102665EECC31FC64C473994331E503D
                        FF00F8F8F203C71D19BEC4DD73A2DCEB355715F497C7D3B679DBB7AF396D1066
                        B33708BD5950C042F4DA4C619022CCE3271421862030234991DBE653C7EA9B6C
                        AF6CB47F85B516F6C80B2D239CE053B9A75801F3FAF7255D2691301084CD1798
                        E39211ACA9C184CC918898EB24640EDBEF17933390E705FF00F253C5CFAFC77D
                        1D21FD6EBC83F1AF672BB0D92967217E6BF59C2E82D540079E5F917947EB9E3D
                        D12C259044773CCDDFB8D8718B1F2223F53C9AD3CB2C09C16E1A9BFB3DBE96C0
                        9F5D4ADD6EF617EF8662911A6D84A6B12B86B6718F6421EB1686CE6738FA44D0
                        9C22490F11E56BE38F907A9F46F5DF9374CFEA971B0EEFDD7D50CF526A762B3E
                        04E8B5EA6D9D7BA4F727AEA139C9961A8C0F42ED28D550DF23158CA8C30901B9
                        1B2BAF8A3E2E9D7E37ADDAC7D2568DA34FB58050A72C7AC5CC4C7D1927B47669
                        6A6E6A674FD68888457607526DC7E3C8089FA2DEB98E7CD772CD62C0F22BD0E4
                        587B2FBAF7A8ADB4BBFA9B961FA97A0BD458D6BD0C6199144565C65903157922
                        D0C433F1CC203FC991CBD847710CCA25C479617987F912EBCF267A8BB0BADA9B
                        52EC1D559B8EC4D3774D55B24E9008582349AE5252DAD3EF624AE9A2330C38BD
                        9DB54FD28381932A6B52606B150217817B0BE9F23DE897E78F40B8D8DFE01BEF
                        47065B89A913A4FE5D7A253259A6A6BA9C52DFAC15A3D0BA6EB64CDCA0FB7486
                        70CC5DF30F3B472A47967497D9FDCE44729DFCCEF4E8A9E3A68B5D5F7DD6ED24
                        3FDAE11ECA01B6C1DFD3313968E139B854711D98EC4BB89648002212B0208C3F
                        C89C144CBEBF7F71D0FA7138725EFD3DD62581E8766B25CAFF007A71BC9BD03F
                        699446BB8598D598C8959EB1546075CA91C759A6CA2E67AC1636185D321E543F
                        BE21D331F6FEF8939BA773873561FC3873FFD9}
                    end
                    object img15: TImage
                      Left = 136
                      Top = 14
                      Width = 18
                      Height = 18
                      Center = True
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
                        0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
                        91494441546843CDDA09588FE9FA077095286B732C236B0989C9321185B1946D
                        2CA71963CB6499610A59B294A4929CB2A610598A9A21AA115AFC434914095151
                        4A44A5B4EFFBF13DF7F3FCDEDF12329899F33FF7757DAEDFF63ECF7BDFF77BBF
                        BFBAA4D9DF1947D04C81115EFEEF0625A9480C890B0924B12493D40BD873F61E
                        FB8C1DC38E551496FFFF84C79B66F26416F1252594103E115BE34B66117961DB
                        FF4E1CAC919F72B0563E9E40CCBD4E4EAA5E0E876435C8E130D70C87FF2DE5C1
                        BCE1E2C91461FBBF2FF6952B0C22E1AEE50A70AD68CCAD521E07AA14E153AD85
                        73B586B8583B0DA1B5B311543B037EB57AF8AD560B9E35AA54AC020ED4D0B184
                        1A216980D08470324838DD5F1BBB0B9BCFD95DD4BC92600F532CE252A204BF8A
                        4988ABDD838CFA30BC6CB886E70DA148AD0FC0A3BA9388AF3BC0DDA975464CAD
                        2D226A57E25CF5141CABEC09B78AE6EF3481549239C269FF7C38E72ACA1107F2
                        C6F9B522760876E52B23B86C095ED44522B7FE1EF7BAE10132EB6F20BBFE1615
                        7305697517F1B8F6341ED41EC5DD9A7DB85DED84A8AACD08AF5A8DE00A630494
                        4FC1A1D2AED85BA2C89BB1B74441EC0D717029559013D2F8BC70CC6C294F4E6D
                        CF6C89ED992DB03D4BC4336F04526B8250509F2C51D8F004450D4F91579F8857
                        F571BCB0A7B5979052F33B12AABD71AFEA30622BF7E166A523AE555823B46C19
                        2E941AE34CE91478160D854BBE0A76E6376F645741F353E4F36F70FB674A8E04
                        5BC59E2BC13F6F019E5547E055ED7DE4D7A5A0AC218BBC42F9BF7350DCF00CF9
                        F58F9153178F97B5D17856138E27D54148AA3A8B07952770B7E2306E95EF4154
                        9923C24A2C1052FC0BFC8B7EC06F0513712C4F07FB723BC3E995A2540EE728A4
                        F3696193A23CD7E689F21B822DC436B51542F2D6E359D57564D788922FA5E465
                        A3A2E1354AEA5FA0A02E15B9B589C8AAB9838CEA28A4558521B9F23C122A7C11
                        5F7E12D1A52E882CD98E4B8516B858688AB37973E09D3B09477286C125AB17B6
                        BD68C939BEE4DE90B9425A1F175689AD86902AABA45660369133598BF1A0D40F
                        8FCB83915E4945545311B5A9D4FD5C9453E24C31255F58978E1C4A3EBB86AE42
                        F56D3A36124F2A2F21A93C100FCBCEE06EE949DC2876C1B5422784E4AF47C0EB
                        25F0CB5D08EF573371346B145C5F0C84F3F32EB07BAA04FB74892A9A8421427A
                        7F1CEBEFB78EDA70BF3536C48BB8A719E2768117E28BFDF0A834044FCBAF23AB
                        2A9E1750509B8EC2DAE728AE7B8192BA2CFEFA754D32726A1291597D0FCF2B63
                        90561181E4F25024955DA0269CC5AD220F84E73B232CCF0EE77356E14CF6229C
                        783913873246636FFA40EC7AAA09FB275F80A640EA89729490DE87634D6CDB99
                        6B63DB82BBD316B6F1BD71F5D55EC4E479E17EA11F924A429056761DE9E5D1C8
                        A94A426E7532F26A52B9829A74FE3ABF268D8A48C1ABAA04BCACBC8B6715D148
                        2D8F404A5918924A2F22AEC81BD7F3DD7029C71EE7B25623206B257C3216E0E8
                        F3A9704D1B09E7144D3826ABC33AA90D6812444493305348F3FDB1F2463B8595
                        37DB3D32BFD90E5C743B9C7E6A8EF06C372EFA35DD8805FE482CA2AB50168DE7
                        E5B17851710F99950F902D2EA63A8D1E53E8358D5165027D4EDF4824BD9CAE04
                        159E507C11F78BFC11937F1C577276E162A635FC32CCE19DFE230EA77E0B9764
                        3D6C4FEC0F87040DD83CEC029A06C84CC323D2F42F87A611ED8D4DAFB58799C0
                        E6B6367E4FDF82A00C275CC9DC8F1B3927B8B83C7F3C2ABA8CE4E208A496DCC0
                        D352FADE2F8FC3CB0A2AA432095995740353F2395529FC9115C98A4D2BBB89C4
                        E250DC2B08C0CDD79E08CBDA8DF32F6CE0FBCC1C5EA926704F9E865D49A3E010
                        3F00B6F7FBC0E6BE1AD6DD51914C8305D7C65848F7DDF8394C25F0E7CB2A582A
                        D8113719FEA9B6B890EEC485BDD88FA8EC93DCBD3C9AE7FC502416522145D790
                        5A7C13E9A5B1C828BB8FE7657455CA13F0ACF40ED24AA291527C9D0ABE82D8D7
                        6710997D1461992EB898E148CDD90CBFA71BE093BA1C1E8FE6C32D713A76C48F
                        866DDC4058C7F68555AC3AD6DF52954CC32A914021DDC6F16360076593F31D2A
                        4D2E7400B3F0E23FB028B8039C62A6E1CC633B9C7BE28CC054675C7A76005732
                        8EE0F62B7FC4E55E407C1E15917F15C985D791567C0B29453710F73A1031AF7C
                        119BE38F84FCCB4828B88C44C25E476679E252C63E9C7BBA15A752D6E1F8A3A5
                        F0485C884309C638F0701676DE9B08BBDB3A587F431D16377A607554172C8F54
                        8159647B7AE42A89B290B634E6F9759C4930CFBF23E68B0588D8841BE054823D
                        021EEFE042520F222CFD28C29F7B23EA852F62327F474C560002929D70F2E106
                        9C7DBC0D4169AE08CFF0E2EFDFCA1661AF83D35DE19FE2009FA4F538F260195C
                        EFCE8573EC54D8458F82659436365C1F807591FDB0E65A6FAC8AE88915E1AA58
                        76E50B2CBDA2428F12EFDECC3F9CEA7484E087D39D305BCC57640EB108D187CF
                        037BFC4AFC127722F0F13E043F3984B0344FFEDEDEE8853870DB149EF736C237
                        D11117525C7125DDEB1D179FB8E24C9223BCE237C2FD8E2976C7CCC7B6EBD3B0
                        297C0CD6840DC2B260752CBCD009BF84A8E39750752C0DE98EC5411DB128884D
                        84C8E2E07F1C11D29686D1C9CE57098CBC3BE33B311F91EF0566813A70BFB506
                        DEF7B6C2F7A133FC13F7E05FD78C617379069C228DE11A6D8A637736E2D40347
                        2EF0919BC863379C179C7EE8C81DBFBB11FB6F9962C70D63D8874FC7C6FFFB06
                        E6C183F153A03AF8249005015F92CE1C9B0463A9AB42DAD29871ECCB4704338E
                        8BCC643CDFE2F5254C4E0F805BD42A78DCB6C286A0C9587D7E1C3685CE80F5A5
                        1970BC6A0C972833FACC12BFDEDFDEC86F62F1DB7124D612FB6E9AC12942543C
                        63113C1666E78760A15F6FF049206C0AE6F876964C039B04C163216D694C3DA4
                        5A4C30F5B02A661CE941BAE35B0F556E1AD705D38E88CC39D107F37DB430E764
                        5F2C39AD03F380F1B00A9A0187B005DC9E6BCB7128DA923BCCC434B63772391C
                        AF2CE058F1AC094BFDBE86F1690DF029104826419806F1249062216D514C74EB
                        DA8A80DBDF15461EFDF0CBA9F1303EA183A9EE3D30F940579183225318F7AE98
                        754C13263EC361766602969F1D8F0D81FF847D8809EC434DB0EBEA0AA9F015D8
                        CD2DE7B65EFA91B3BC309317CFB046CCF5EE033E05621F9E865642FACD9A8DDF
                        D3AD0D01B7B71BA6EEEF83653E13B1ECD78930FD6D32E61D1B8E49AEBD60B0AF
                        1B67C8B88AFCF3707F187BEA52C113380B7F2358041861CB4513A92013D88A05
                        9B60DDEF469C99EF045E3C6B026B069F0019DFD23448C84E82681ADA08E98B62
                        8C73F73282313BBA63C26E75981C1B0793E3E3B0E4C42498FA4CC332EFA9F8FE
                        900EC6EEEA8E71CC6EA969FBB530F7A82E7E3A69C0AD3E63D4D85923AC11F313
                        59FAAB0135C88017CF9AC09A219902C1249A0609F114889409694B437F5B8F14
                        027DC71E18B5BD27E6BA8F81B1078D1159746C1237DD752846FFAB8788536353
                        5CB4F083BB2EB7C8D3108B6579196289D80991D91EBA984358F1E24648A64030
                        81A641C285AEBE548A90B634746D7B4510E8DAF5C208327D8F2E66B97DC3CD3B
                        68803907C641CFA117466EED093DC6A13156FCC49D03B8EFF68F90F89E39D0D8
                        2C3279CF004EB6097C02647C43D320B1B33BC64A4508694BE3EB4D6A5E045F5B
                        AB41878C75D0C6F45DA338A3BD6331C9691886D9A871C3992D8DF1E205139CBE
                        82812C67B18130D821F2BE46F0099045D3C027824F45235E42DAD218B45E7D36
                        C1A00DEA184C74ADFBC3C051979BEA341A2336F7C7104B756E2863D5182F5E4C
                        6882D848BB7ED013B397D267B64A8D72E8DBA8116C1224ECE9EA733D99D942DA
                        D218B0BA775B5233604D6F0C14E86F1E8A71762330CE7604B42D34F095456F4E
                        9B59D7182F5E4C6802336C932686596B6294ADB6889DD4E8B78CD8D28F133742
                        B6093A9BE9EA8BD490B642DA8D437385462881E64A0DF42783D66841CF6A1874
                        2D87A2BF39BD47B49855EFA2E2A5A8F8A1EBFB73BA5683A0BB6910BED9325CC4
                        566A2C6327A567A3CDE9586972E226701BE9EA8B840AE9BE1B9A2BFAFC4420D6
                        7F655FE8AC1B82C16BBF92BCD7342A5CA0BD5A0BDA54BCCEFAC1D0DFA4CB8DB3
                        1D2D315ECCAEB1D19B8773C32D0761C83A5103C4D330702D5D7D919F8574DF0D
                        4AA40549974D6C80B926BE5AA52579FD47B4570FE058E17A562330D6660C37D1
                        DEE00F8DB519CDE959E9D2FAC1BC090C9B06CE5C239DB410D27D7F5012F3DF4E
                        8A5D89B7DF6BCA87929FBEFDDB26498B10AD61EBD93E6F356FBE9066D34107C9
                        91BB328B3E5A53C98B93FC7E875193640B912D42A60096D3C7FD5B291DA84FEA
                        84851FE57DA3F376F2F3F7CE6DD2FB8A18B17198787F968BBE90DEC7052D3013
                        167F94F7252F2E409CFC22379326C916C1D619DA4DA0F91F28DEDF4C48EBD382
                        16BA8B13FC234D75FFEDE497B9FFFC8EF715316CFD50F1DEEE423A9F1EB45891
                        84091B7DD0C714C092353FB2FC1DE222C4058CB1D617EFCBCEFDE7FE18C83620
                        1EC2864DFA94022CBCD64AC816306FCF1C8CDA3452BC273BE75FF7974CDA6C05
                        79EF8DFDA9C96FF2B1941017B178FF428CB41CCEF663E758219CF6AF898E1D3B
                        CA2B2B2BB7D058A466D86FB946826CF262ECEBEE73AEC0720F534C7198C87F60
                        B2BD3516AA192A2929B568D5AAD59FFF03B99A9A9A7CF3E6CD95E829FBE5E90B
                        D24941495E556D7ECFB5FDCC34B2DF57C4F00D5FE39BCDA33F58C04A62B26F01
                        4F9C7DD3B0BDD89E6C6F760EE15C6DE5E5E5953A77EEFCF9855017D88FEDD644
                        8574245D4877A2D6B2438B816A737B6CEBB3B4771C25DF205B8896793F0C59AB
                        0DDD0D3AFC86645F898676E37961FA7485D8C8B1356C2DDB83EDC5F614F666E7
                        60E762E76C2D2727D7921E3F2FFAF4E923D7A2450BB681E40A104911448368B6
                        516FADD7E3BB6ED61A8BD52EF55DDA3BB19FA9462E8D83A428F69CBDC73E63C7
                        B063D91AB656D8433679C91550505050525555FDF3A3D4A54B17F9D6AD5B2BD2
                        38295347C4C5B02E7D49D865EF467A1296486FA221AF28D7A7FDC076BA0C7BCE
                        DE133E63C7B063D91AB696EDC1F6627BB6A3A45BB17B404545E5EFFBEF079D3A
                        7592A39B5A4191828A6A492755A6796D4DDA90B65464FB26B0CFD831EC58655A
                        D792ED41CD694EFEBBFF5FE27F239A35FB0F46367911F3CB50AC000000004945
                        4E44AE426082}
                      Proportional = True
                      Stretch = True
                    end
                    object img17: TImage
                      Left = 233
                      Top = 14
                      Width = 18
                      Height = 18
                      AutoSize = True
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                        00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                        097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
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
                    object img19: TImage
                      Left = 435
                      Top = 14
                      Width = 18
                      Height = 18
                      AutoSize = True
                      Picture.Data = {
                        0A544A504547496D6167655E050000FFD8FFE000104A46494600010101006000
                        600000FFDB004300010101010101010101010101010101010101010101010101
                        0101010101010101010101010101010101010101010101010101010101010101
                        0101010101010101FFDB00430101010101010101010101010101010101010101
                        0101010101010101010101010101010101010101010101010101010101010101
                        01010101010101010101010101FFC00011080012001203011100021101031101
                        FFC400180001010003000000000000000000000000090703080AFFC400231000
                        020300030001040300000000000000050603040701020809000A1215111314FF
                        C400190100020301000000000000000000000000000803040507FFC400271100
                        0203010000050305010000000000000304010205060007081113121415212332
                        616222FFDA000C03010002110311003F007075BF93CF27B4E947C4FA8720F456
                        ACA0257A9BF28A0A529AEB9F9DC7E08E7D56EF246BDAA2F597D0323C17720860
                        213256DC16CE232B04741E92A34C8CA44EB43CB0DC2FA6AEDBCC0E4B2BB1C9DE
                        E210476DD77372D1DBD8D14351D7D22B62BA6B8A98AC28564D08B265C2376D7B
                        2E2B96F038193E8E15D97A81E4388E9F4B95D3C5EBDD7321451FD173232D0773
                        9449C12A5AB6625B5C0D0D714B8B88E5BA95A54E4A8E9379B8FEBCFAC7BBBE2D
                        FCDC7122CF9B409DCB5C0EA480D3E93AF95F2A10B1920410DD538A8BF07A333F
                        12492C637AF1198B0985B8146A079E84F3088AA20B2B3C8A5B9C6DEE77D28F9B
                        5D129ACCFDB61629B3351FC6167EE6AD957B5F43360B2C8B221651D58C3FD92F
                        C2C32D28BB03A598096EAD6C78A7BBEA5FCB1C26B357F9F67585A39A96B11EC7
                        CCAB09E5A3A12385C9A92C34A321BFEF0FE502EB3470DEF50147566D019DBA1D
                        F34FE2F1E3E8D0D0DD20557FA34EAD37958A248013A4B8E15A0E90B301A64AF9
                        90B788550E6BA5D1F5EF5D0C26DDB8ABF49EC0CA1349DEAC4B8B2B9D460EA323
                        B05954C55D80DFF988E1BD8651DBFD52F5B56DFDC78EF8B9C2D002CAE4A95764
                        43380B5FE2409A904192BFE6F4B45A3FA9F067D5F8C6F5A35EA1A481C9F7CC9F
                        18BF079A53FC41A3AAB8522055FD9FCF48EAC839DC4F4146C6BE5A95B55D7167
                        3D5F2749A445E0F2F042CB1A6D9B0A8C629802876F7CB4F3F7CB6E5FCB9E3791
                        EBF8FE8BA0D3E23A963B3C82A4C28B67D3784DEA3190CDAFF900317852BA579B
                        0CCB181078A9240781D6B2AD7983E497981D177BD5F51CB75583879DD87380E5
                        3506D85961FBE2915CD06A2F14FB030292D4E7D7E9B85811A433238307E4B4C5
                        5877C25E1190EAFCE93E966501A679AD2F0E4E49524FE86DCD6B476DD9817452
                        924B3107016287535CBB5DA2F63D6B3C06CA60C13B4C80820EA976F431CB16A6
                        FF00AC4DF638E329CA81BE6FB37FACD4D47B4255CAD1CB0F3EEFE4E16CD4ECE5
                        4A5B682D5263FBB97CF0FC844D8BFF00CC17E3BE7627A54C4075636BA432DBFC
                        925CD6767268FDCE923A45DC53F1D2C3EDD55910EA8B16A6AFB29478BF451A05
                        3F591FD758DB9FDBC64774706BDB8FBDD7CC4F6C6CA7754379B416ABF5873D2F
                        A114B4DA491E1EA3164E0EEB129DC2F3018FA8F345E971D6871C5528420FEBB7
                        2A58631583158392E639C97318A4B4DC85292D37212F79F79B5EF799B5AD33EF
                        369999F0DB8843008610D2820847410843AC568318EB14A52958F68AD29588AD
                        6B1FA4444447851BE67649153C74D1ABABF7EEB7A921FED7847D28076EC1DFD3
                        38BCB4709DDE151C47735D89778B648002216B810469FF00A2F05136E5FCE71D
                        4E4863F12782F7EDEED1340F43B3692E5BFBD38EE4DE81FB4E511AF616635A63
                        225732D551A12F2A471D6E9B28B9CCB458D86949C87B54FF003A874CD7EDFCC2
                        4EEF49CF078EAC3E8F078FFFD9}
                    end
                    object img11: TImage
                      Left = 358
                      Top = 14
                      Width = 18
                      Height = 18
                      AutoSize = True
                      Center = True
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                        00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                        097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                        72650041646F62652046697265776F726B732043533571B5E336000003954944
                        4154384F6D946B4C935718804F0B02AD0A3F4408ACB2CE293A50862211DD2633
                        C1859B8641452D43B63F236313B36546B4206326C625BB3A8D2EF107CB509299
                        2C5B66C6CCFCB10D25EAE67059DC904B5BE868A180655C6A55DA676F8B370C4D
                        9E9ED373DEF739EF39DFF9AA8059F82111BFB19E80E102E87AC128EDB27A6849
                        9C3D1EF5F8401843861ADCCA8A27162656C164A6F0B4F4E7C2589495D1E49A50
                        DCCCBC474413450BE9D4B76115C1F82770D72674C32D2966E20CFCF73E0C6581
                        331C5C716DF80A16CE22FA3B82CBFA4BB41BC1D72543F2F14FC26DE97B2F8BB8
                        053C8D30D800B617245C0B376265E252C474FE7DD1CF497B6991D287CFC19D11
                        110C4A2BF8A42AEF75D992E48C7C0B8E432229862B09705152DB97EE7D28EAB0
                        C4D3A4B1D2BA1546AF4AF9BF4AFBA708E48CBD76D95627DC1491E314741C84AB
                        3BE0FC22F85EAA3AA7B762AB8B9F1635A7EDE7A89AE2F802F8E3B09CC179D982
                        9C4B4F33FCF531743741E749A9E21DF8A900BE4B85E618F852034D61539C5DB9
                        7F5AF4C58A560E6A02D44A850764F29703F063257CB55656AE82560B5CA815C9
                        EBF0F54638210FE34389FD54F84CF9392DF921916581034BEC14479F873D7AA8
                        96807D517024031AA5822639935342E326194B91C5E47CEB24E6BD107E3E4A70
                        8444537B165F9BAA9CEB0F9CD84EE0C816FC150AFF6B8A40750C81BA64A85F06
                        0DCB45B0581689842A11ECBAC76E111D5A7E2D241AAF7EE6D858B126E07D379D
                        C9B796325E24576A9B62B254D8AEC56BD672AB2C0C9F59E1DBA1B8FD8A502EEC
                        54DC795513B86B493D16128D3498D206722387DD45D1B80B75B85F52B8731543
                        7982B4C385618C94E8B969124AE7E129D1E1D9A2428C96EA86270E97A44D9F91
                        7CF5E5279EB4662A6C590AFB3A698560DBF76224FD857138B71A719506798A01
                        930157FE7CFAB31583A644799C8F5CC8FE7D1506EB73D19EAE67155D19C26A45
                        F79A30AC39F1F4BE9C8CA36C358E9D9938CA856D2BB0E72660CB8EF6B86ACA0C
                        334441FA4CA91BACEBE78F77A78B44443DEBF5D80B9EC4615E85F38D1C9CD5F9
                        B8DEDECCBF156BB1E5C48FD9739FD8703F77862888F3CDBC949E1CC3C59E3511
                        B2CD287A0B92428903BBF319AA35E3AADA84B528B9CD6E4A915BF9302FC8838E
                        56ABD5C84F8DDAF5C1BCB3C559E5BF67279EBE9E6BBCD29197F4CF0D73C66FED
                        A6F4E66FF25756A825EB629452E11A8D66CEACA220415930E8C164E5E7D18B74
                        E1716AC9467927EE8D293547E21EFB3F42FD0F83F157EAF81ECFAF0000000049
                        454E44AE426082}
                      Proportional = True
                    end
                    object lbl28: TLabel
                      Left = 321
                      Top = 33
                      Width = 91
                      Height = 13
                      Caption = 'PAGO NO CART'#195'O'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                  end
                end
                object pnl1: TPanel
                  Left = 2
                  Top = 2
                  Width = 706
                  Height = 61
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnl1'
                  Padding.Left = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ShowCaption = False
                  TabOrder = 0
                  object lbl10: TLabel
                    Left = 355
                    Top = 10
                    Width = 83
                    Height = 13
                    Caption = 'Cr'#233'dito Aberto'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbl11: TLabel
                    Left = 202
                    Top = 10
                    Width = 73
                    Height = 13
                    Caption = 'Juros Aberto'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbl20: TLabel
                    Left = 508
                    Top = 10
                    Width = 75
                    Height = 13
                    Caption = 'Total '#224' Pagar'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbl21: TLabel
                    Left = 49
                    Top = 10
                    Width = 79
                    Height = 13
                    Caption = 'D'#233'bito Aberto'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object edtPagAbertoDebito: TcxCurrencyEdit
                    Left = 49
                    Top = 26
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clGreen
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clGreen
                    TabOrder = 0
                    BiDiMode = bdRightToLeft
                    ParentBiDiMode = False
                    Width = 147
                  end
                  object edtPagAbertoJuros: TcxCurrencyEdit
                    Left = 202
                    Top = 26
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clMaroon
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clMaroon
                    TabOrder = 1
                    BiDiMode = bdRightToLeft
                    ParentBiDiMode = False
                    Width = 147
                  end
                  object edtPagAbertoCredito: TcxCurrencyEdit
                    Left = 355
                    Top = 26
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clOlive
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clOlive
                    TabOrder = 2
                    BiDiMode = bdRightToLeft
                    ParentBiDiMode = False
                    Width = 147
                  end
                  object edtPagAbertoTotal: TcxCurrencyEdit
                    Left = 508
                    Top = 26
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clGreen
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.TextColor = clBlack
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 3
                    BiDiMode = bdRightToLeft
                    ParentBiDiMode = False
                    Width = 147
                  end
                end
                object cxgrdPagAbertos: TcxGrid
                  Left = 2
                  Top = 63
                  Width = 706
                  Height = 321
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  object cxgrdbtblvw1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    DataController.DataSource = DMFornecedor.dsLISTA_PAG_ABERTO
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'PAG_ID'
                        Column = cxgrdbclmncxgrdbtblvw1PAG_STATUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'VALOR_DOCUMENTO'
                        Column = cxgrdbclmncxgrdbtblvw1VALOR_DOCUMENTO
                      end
                      item
                        Format = ' ,0.00'
                        Kind = skSum
                        FieldName = 'VALOR_ABERTO'
                        Column = cxgrdbclmncxgrdbtblvw1VALOR_ABERTO
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Editing = False
                    OptionsData.Inserting = False
                    OptionsSelection.CellSelect = False
                    OptionsView.Footer = True
                    OptionsView.GroupByBox = False
                    OptionsView.GroupFooterMultiSummaries = True
                    OptionsView.Indicator = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    Styles.Selection = cxstylCorSel
                    object cxgrdbclmncxgrdbtblvw1PAG_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilFinanceiro
                      Properties.Items = <
                        item
                          Description = 'ABERTO'
                          ImageIndex = 0
                          Value = 'AB'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 1
                          Value = 'CN'
                        end
                        item
                          Description = 'BAIXADO'
                          ImageIndex = 2
                          Value = 'BX'
                        end
                        item
                          Description = 'PARCIALMENTE BAIXADO'
                          ImageIndex = 6
                          Value = 'PB'
                        end>
                      Properties.PopupAlignment = taCenter
                      Properties.ShowDescriptions = False
                      Width = 46
                    end
                    object cxgrdbclmncxgrdbtblvw1PAG_TIPO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_TIPO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilFinanceiro
                      Properties.Items = <
                        item
                          Description = 'D'#201'BITO'
                          ImageIndex = 4
                          Value = 'DP'
                        end
                        item
                          Description = 'CR'#201'DITO'
                          ImageIndex = 3
                          Value = 'CR'
                        end
                        item
                          Description = 'JUROS'
                          ImageIndex = 5
                          Value = 'JR'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 46
                    end
                    object cxgrdbclmncxgrdbtblvw1PAG_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_ID'
                      Width = 81
                    end
                    object cxgrdbclmncxgrdbtblvw1PAG_DOCUMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_DOCUMENTO'
                      Width = 148
                    end
                    object cxgrdbclmncxgrdbtblvw1PAG_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_DT_EMISSAO'
                      Width = 85
                    end
                    object cxgrdbclmncxgrdbtblvw1PAG_DT_VENCIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_DT_VENCIMENTO'
                      Width = 85
                    end
                    object cxgrdbclmncxgrdbtblvw1VALOR_DOCUMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'VALOR_DOCUMENTO'
                      Styles.Content = cxstylCor3
                      Width = 87
                    end
                    object cxgrdbclmncxgrdbtblvw1VALOR_ABERTO: TcxGridDBColumn
                      DataBinding.FieldName = 'VALOR_ABERTO'
                      Styles.Content = cxstylCor3
                      Width = 95
                    end
                  end
                  object cxgrdlvl1: TcxGridLevel
                    GridView = cxgrdbtblvw1
                  end
                end
              end
            end
            object tsPagamentosBaixados: TTabSheet
              Caption = 'Pagamentos Baixados'
              ImageIndex = 1
              object pnlPagamentosBaixados: TPanel
                Left = 0
                Top = 0
                Width = 710
                Height = 442
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlRecebimentosAbertos'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object pnl2: TPanel
                  Left = 2
                  Top = 384
                  Width = 706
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
                  TabOrder = 2
                  object grp1: TGroupBox
                    Left = 5
                    Top = 2
                    Width = 696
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
                    object lbl23: TLabel
                      Left = 235
                      Top = 35
                      Width = 124
                      Height = 13
                      Caption = 'PARCIALMENTE BAIXADO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl25: TLabel
                      Left = 374
                      Top = 35
                      Width = 37
                      Height = 13
                      Caption = 'D'#201'BITO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl26: TLabel
                      Left = 426
                      Top = 35
                      Width = 45
                      Height = 13
                      Caption = 'CR'#201'DITO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl27: TLabel
                      Left = 486
                      Top = 35
                      Width = 33
                      Height = 13
                      Caption = 'JUROS'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object img4: TImage
                      Left = 441
                      Top = 16
                      Width = 18
                      Height = 18
                      AutoSize = True
                      Picture.Data = {
                        0A544A504547496D6167651E060000FFD8FFE000104A46494600010101006000
                        600000FFDB004300010101010101010101010101010101010101010101010101
                        0101010101010101010101010101010101010101010101010101010101010101
                        0101010101010101FFDB00430101010101010101010101010101010101010101
                        0101010101010101010101010101010101010101010101010101010101010101
                        01010101010101010101010101FFC20011080012001203011100021101031101
                        FFC400190000020301000000000000000000000000070802030906FFC4001B01
                        000202030100000000000000000000000006040501020703FFDA000C03010002
                        100310000001D0F4DBC846F5EE5E97837CCDAEEA79C3CEC48ED0EF857835603F
                        FFC4001C1000010501010100000000000000000000060103040507020800FFDA
                        0008010100010502B33A0F9AFDA1267235313660E8E95F9FDFB5D1665AF2733B
                        CF6F904DD9D5628779EEC6C0864FDFFFC4002611000201030304010500000000
                        0000000001030204111205213100061322512032416172FFDA0008010301013F
                        01A0EDED4751A715298A62A94A50517342CBE51BE5150DEF63122E7117077F59
                        5A9BB6354AA54D908A6260D724A5ADC1DE541B4E0018E24FC7BDBF37B7476D8F
                        239EA835DA15D1D1536A144DA89E98E93A8E69663124C8B0074491B097F60802
                        F1FBB3A2EEC422043295912CA8AC63053F8E214BA81E9141CA3EEB3180C881EB
                        91E7A9726C49DCEF2E4FECF3BFCEE7E8FFC40026110002020103030305000000
                        000000000001020304051112210006130720223132334142FFDA000801020101
                        3F01CD77D6030378E3EE496A4B31A24B656A5679D69C526D28F6981508195D5B
                        45DEFB590951BD37643D45EDBC75A8ABCCF72449AB55B8B72BD6F35415AE0061
                        959C3F940208D4787703F1D0B71D02180653A8600823E841E41EB35D979A9F2B
                        98BF82CC56A30F71558EA65A1B55CCAEAAB10819EAC8AAC4168F5E3588A33311
                        27E3F1E5FD31BB76657AF92AEEB5E862ABC06F79E47B36289D277BA0249AC33A
                        C92B8457721F6270835E93508A08552157509F603A721781F11FCF038FD0F67F
                        FFC4002410000203000104020203000000000000000304010205141112132206
                        230015212431FFDA0008010100063F02A13E53CCD25CA39693C45572B990A62B
                        3615B3F4F717FAC0EB5A6AC8DC8A9B9ABAC8BA25C01FB8ACBE1AE12F7C06ECA2
                        BA4B68FC77306BE1982F0A78D3AE925608DE4CBDE3866844A5CAF68F8A603410
                        10500D46E13D207D5A29D4802555787E8DAD525CC1BDE007820A2F708AD68AF5
                        B0E93EB1A19D87BC9E49CB8EA7C67790D05E0AC973B2D61E525B19B6A792F75B
                        4F3C232D4D1C781B646D7EE0B0090A92F4EDA9E04B3315553F63C8331A4FE775
                        820CE18A16CCDB42087E326BDCA72B3215E95E9F8E6F39A119CDEDB4C6BB59F1
                        78E88B1A45B3874E3B16353A2C43583E862D7D3D4978F696B555FEB6A21E5E0E
                        903E97D3EF58E4BF15C1F6B0BF7100025BC44A775C22B4FF0023A4C6939BEF39
                        B8DA1E5E0B5B0C9B4D94BAD54A4F10EEDCC55FAD186293E1B53D4E6AFF0084BF
                        5FCFFFC4001A100100030101010000000000000000000001001121711031FFDA
                        0008010100013F21A26BA9F8DAE1286F6C04F674CE04384C7462B0427A05EC0E
                        B7646FDF1158D6ABF721AB56126945F8E395B571725982FD3C3F87F2D2449D46
                        F5CA3E63D23D1BBB61C1584C66F3FFDA000C0301000200030000001046B8C01F
                        FFC4001B11010100030003000000000000000000000111002131204161FFDA00
                        08010301013F108C671F9D313D8D462C15ADC56429088D6D386D814822207A26
                        91FA3836C0E939A559581FC588E71A1B2D28DA3B0D60A17096384AC8A2CDFB17
                        6F7C3FFFC4001B11010101000203000000000000000000000111002041213151
                        FFDA0008010201013F10318F2D50D0073845A456A0361EFCB28D0693B0E32850
                        3D8888FCC640A09608FE3B174D70081A1C39B6886A0805D572202D5B529A0BE8
                        E1FFC4001810010101010100000000000000000000000100112110FFDA000801
                        0100013F10EDC116C8327BC8BB1C74D61F7E5D6D87E328DCFC58CF108434937C
                        BEE1D43D47CD7E2C21DDD8F275BF98BE47B98399AC0CF726B108C5BC05960F8D
                        9559E166DD6EE8F3C7FF00FFD9}
                    end
                    object img5: TImage
                      Left = 495
                      Top = 16
                      Width = 18
                      Height = 18
                      AutoSize = True
                      Picture.Data = {
                        0A544A504547496D616765E4040000FFD8FFE000104A46494600010101006000
                        600000FFDB004300010101010101010101010101010101010101010101010101
                        0101010101010101010101010101010101010101010101010101010101010101
                        0101010101010101FFDB00430101010101010101010101010101010101010101
                        0101010101010101010101010101010101010101010101010101010101010101
                        01010101010101010101010101FFC00011080012001203011100021101031101
                        FFC4001700000301000000000000000000000000000708090AFFC40024100002
                        02030100010403010000000000000506040701020308090A12141500111618FF
                        C4001801000301010000000000000000000000000007080609FFC40027110002
                        0202020104010501000000000000030402050106000708111213140915212331
                        3241FFDA000C03010002110311003F00D4558B7151EF62FCEF677AA82B2BBD6D
                        EB1BB0152BE62A746E983F52CA096514E51EB4B12DF5399343087521600583AB
                        24C98779392BAAA733C658550337321A199C73D7DB3576BA5A4158619CCAFEE9
                        3A247EB8A24C61D7A5ED0E4F99107F183D7FD923EF947FE433C717537476E7DC
                        C8F68D86A25A4103A8BACF64ED7DAB170F309909ABEAC189EC87531024E61BB5
                        94258FAAA1A4A04B9FDA6D0BFBE2EBE4DF547C73FA32CF1E81E1F4A65F245EB2
                        57181D2BBD82D502A9EADACFD97A2158C504B82857C42624592BBAE6377D99A2
                        9E190CFF00E1AFE3B28B4856A580C403E5354ED9D5370B31D456FEA6BBA75CCC
                        AB1B04B0B8DB1AF997CFF5CA331E1290B102665EECC31FC64C473994331E503D
                        FF00F8F8F203C71D19BEC4DD73A2DCEB355715F497C7D3B679DBB7AF396D1066
                        B33708BD5950C042F4DA4C619022CCE3271421862030234991DBE653C7EA9B6C
                        AF6CB47F85B516F6C80B2D239CE053B9A75801F3FAF7255D2691301084CD1798
                        E39211ACA9C184CC918898EB24640EDBEF17933390E705FF00F253C5CFAFC77D
                        1D21FD6EBC83F1AF672BB0D92967217E6BF59C2E82D540079E5F917947EB9E3D
                        D12C259044773CCDDFB8D8718B1F2223F53C9AD3CB2C09C16E1A9BFB3DBE96C0
                        9F5D4ADD6EF617EF8662911A6D84A6B12B86B6718F6421EB1686CE6738FA44D0
                        9C22490F11E56BE38F907A9F46F5DF9374CFEA971B0EEFDD7D50CF526A762B3E
                        04E8B5EA6D9D7BA4F727AEA139C9961A8C0F42ED28D550DF23158CA8C30901B9
                        1B2BAF8A3E2E9D7E37ADDAC7D2568DA34FB58050A72C7AC5CC4C7D1927B47669
                        6A6E6A674FD68888457607526DC7E3C8089FA2DEB98E7CD772CD62C0F22BD0E4
                        587B2FBAF7A8ADB4BBFA9B961FA97A0BD458D6BD0C6199144565C65903157922
                        D0C433F1CC203FC991CBD847710CCA25C479617987F912EBCF267A8BB0BADA9B
                        52EC1D559B8EC4D3774D55B24E9008582349AE5252DAD3EF624AE9A2330C38BD
                        9DB54FD28381932A6B52606B150217817B0BE9F23DE897E78F40B8D8DFE01BEF
                        47065B89A913A4FE5D7A253259A6A6BA9C52DFAC15A3D0BA6EB64CDCA0FB7486
                        70CC5DF30F3B472A47967497D9FDCE44729DFCCEF4E8A9E3A68B5D5F7DD6ED24
                        3FDAE11ECA01B6C1DFD3313968E139B854711D98EC4BB89648002212B0208C3F
                        C89C144CBEBF7F71D0FA7138725EFD3DD62581E8766B25CAFF007A71BC9BD03F
                        699446BB8598D598C8959EB1546075CA91C759A6CA2E67AC1636185D321E543F
                        BE21D331F6FEF8939BA773873561FC3873FFD9}
                    end
                    object img8: TImage
                      Left = 288
                      Top = 16
                      Width = 18
                      Height = 18
                      AutoSize = True
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                        00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                        097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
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
                    object img10: TImage
                      Left = 384
                      Top = 16
                      Width = 18
                      Height = 18
                      AutoSize = True
                      Picture.Data = {
                        0A544A504547496D6167655E050000FFD8FFE000104A46494600010101006000
                        600000FFDB004300010101010101010101010101010101010101010101010101
                        0101010101010101010101010101010101010101010101010101010101010101
                        0101010101010101FFDB00430101010101010101010101010101010101010101
                        0101010101010101010101010101010101010101010101010101010101010101
                        01010101010101010101010101FFC00011080012001203011100021101031101
                        FFC400180001010003000000000000000000000000090703080AFFC400231000
                        020300030001040300000000000000050603040701020809000A1215111314FF
                        C400190100020301000000000000000000000000000803040507FFC400271100
                        0203010000050305010000000000000304010205060007081113121415212332
                        616222FFDA000C03010002110311003F007075BF93CF27B4E947C4FA8720F456
                        ACA0257A9BF28A0A529AEB9F9DC7E08E7D56EF246BDAA2F597D0323C17720860
                        213256DC16CE232B04741E92A34C8CA44EB43CB0DC2FA6AEDBCC0E4B2BB1C9DE
                        E210476DD77372D1DBD8D14351D7D22B62BA6B8A98AC28564D08B265C2376D7B
                        2E2B96F038193E8E15D97A81E4388E9F4B95D3C5EBDD7321451FD173232D0773
                        9449C12A5AB6625B5C0D0D714B8B88E5BA95A54E4A8E9379B8FEBCFAC7BBBE2D
                        FCDC7122CF9B409DCB5C0EA480D3E93AF95F2A10B1920410DD538A8BF07A333F
                        12492C637AF1198B0985B8146A079E84F3088AA20B2B3C8A5B9C6DEE77D28F9B
                        5D129ACCFDB61629B3351FC6167EE6AD957B5F43360B2C8B221651D58C3FD92F
                        C2C32D28BB03A598096EAD6C78A7BBEA5FCB1C26B357F9F67585A39A96B11EC7
                        CCAB09E5A3A12385C9A92C34A321BFEF0FE502EB3470DEF50147566D019DBA1D
                        F34FE2F1E3E8D0D0DD20557FA34EAD37958A248013A4B8E15A0E90B301A64AF9
                        90B788550E6BA5D1F5EF5D0C26DDB8ABF49EC0CA1349DEAC4B8B2B9D460EA323
                        B05954C55D80DFF988E1BD8651DBFD52F5B56DFDC78EF8B9C2D002CAE4A95764
                        43380B5FE2409A904192BFE6F4B45A3FA9F067D5F8C6F5A35EA1A481C9F7CC9F
                        18BF079A53FC41A3AAB8522055FD9FCF48EAC839DC4F4146C6BE5A95B55D7167
                        3D5F2749A445E0F2F042CB1A6D9B0A8C629802876F7CB4F3F7CB6E5FCB9E3791
                        EBF8FE8BA0D3E23A963B3C82A4C28B67D3784DEA3190CDAFF900317852BA579B
                        0CCB181078A9240781D6B2AD7983E497981D177BD5F51CB75583879DD87380E5
                        3506D85961FBE2915CD06A2F14FB030292D4E7D7E9B85811A433238307E4B4C5
                        5877C25E1190EAFCE93E966501A679AD2F0E4E49524FE86DCD6B476DD9817452
                        924B3107016287535CBB5DA2F63D6B3C06CA60C13B4C80820EA976F431CB16A6
                        FF00AC4DF638E329CA81BE6FB37FACD4D47B4255CAD1CB0F3EEFE4E16CD4ECE5
                        4A5B682D5263FBB97CF0FC844D8BFF00CC17E3BE7627A54C4075636BA432DBFC
                        925CD6767268FDCE923A45DC53F1D2C3EDD55910EA8B16A6AFB29478BF451A05
                        3F591FD758DB9FDBC64774706BDB8FBDD7CC4F6C6CA7754379B416ABF5873D2F
                        A114B4DA491E1EA3164E0EEB129DC2F3018FA8F345E971D6871C5528420FEBB7
                        2A58631583158392E639C97318A4B4DC85292D37212F79F79B5EF799B5AD33EF
                        369999F0DB8843008610D2820847410843AC568318EB14A52958F68AD29588AD
                        6B1FA4444447851BE67649153C74D1ABABF7EEB7A921FED7847D28076EC1DFD3
                        38BCB4709DDE151C47735D89778B648002216B810469FF00A2F05136E5FCE71D
                        4E4863F12782F7EDEED1340F43B3692E5BFBD38EE4DE81FB4E511AF616635A63
                        225732D551A12F2A471D6E9B28B9CCB458D86949C87B54FF003A874CD7EDFCC2
                        4EEF49CF078EAC3E8F078FFFD9}
                    end
                    object lbl29: TLabel
                      Left = 175
                      Top = 35
                      Width = 45
                      Height = 13
                      Caption = 'BAIXADO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object img12: TImage
                      Left = 189
                      Top = 16
                      Width = 18
                      Height = 18
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
                        0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
                        69494441546843D5DA09589565DA07F007148F2BC7298D3ADAC95CC22F3CA665
                        4E8E68595A2A8EE3E4652A8ECE94D6407D5A4D6964A4B9418AA622E22E2A8880
                        E08228A08880B2AFCA8E22FB228BAC0750ACFFDCCFBB1C5E495472E6FB66EEEB
                        FA5DE770CEFB3ECF7DDFCF7D8E5C17B27F7924C0840C2463C92C097FCE5F3391
                        AEFA0F8AF85F54642A25B78BE4937B041DE0EFF16BF8B5FC1E95B4CAFF435CB9
                        A36391773C491D018BBADB26BAB54D0C770F2C56F633589C411D15EF4974D2AA
                        FF0711DAA8256E2C547F8F5DD2C320ACA94D38D72C8A905C6E6973454685F3E2
                        23EFDC236E54BC56DAE5DF1081355DC81A1654D3CC826A21086EA30AA9874554
                        23A626E9B138A3054BB3448BD29B6195D28CF1894D7839A60903239BA08EA082
                        431B45F737A199AC215DA45DFF4571BA524DCE12307FAE4A74A60A2F87D5E2CB
                        743D7CCBEE22A8F22E8ED3E3E1E23BD859D0824DB9E4660B5666376359661316
                        A7356176B21ED3121B31E24A3D9EBB547F5F13D8F93AD95976A14E2DEDFE84E1
                        533A941D2FCD2060C7CBC07C45C382AAB0FD4613C229692EB2BA1521157705E7
                        CAEFE058710BF6E737C339B719EBB2F5B0CBD063696A23162535605E6203A6C7
                        D6E3DD183AB5703ABDB3D5423358003DCACE5667B0B3B7874A59FCC6F0281846
                        2AD9D142C8BA7A156159622DAED6DCC5B5DA56417A5D2BB2EA5B91709B8AA9B8
                        830B54805F7133DCA9803DB94DD89CDD88B5190DB04BADC7A749F5589258870F
                        626B313BA616932FD7E0B5D0DBE817500176E2569B935C4525192665D3C93898
                        AB261904CCEDA6E029CF026C4EAB4378790BAE5101F98DF750A8BF876292C30B
                        A8BE83485E40593302A8009F82261CBEA9874B76039C321BB036AD1ECB936BB1
                        24F6363E22B32F5763D6E52A4C0AADC4E8A05B78F654198CBD4BC0BC8AC1BC39
                        7AEE5D92C17C4A3A394EBBB2BAB0DD59E7D8EE6C08F664E3A94337B03F8B922F
                        6BC2B5DB7790DFD00A659436DD432E159146A71057D982A85B2D385FD204FF42
                        3DBCF31A71E07A037666D6630B356079C26D7C11578D8F22AB303BAC02B32E55
                        6052703946079462A06F31BAB81780B9E713FE483C0ACE914E7CB0B7A7AD67CE
                        6990F5DE9D89D5B115F0CCA9C399BC068497E871ADBA0585544471632B4AF5AD
                        C8ADBB8B343A81B85BCD882A6F46586913828BF4389DDF00CF1BF570CBAEC3AE
                        8C5A6CBE5A03FB842A2C8BAAC46791155818760B33CF9761624009469E2882D6
                        2B1FFD3DF260C44FFE80843F3F98BB5ECAEE11E1943C88B4B0CDC9609B53048B
                        838BE0925C05CFAC1A9CB9598FF0E246A45301597412393577905BCB5101552D
                        48AA68463C15114D271556AC477061234ED23D5ED7EB7038AB16BBD36AF06362
                        1556C654E0B388722C0C2985F585124C0F28C2F81305B0F0CA83E6F075F43D98
                        039A04D16E2EBB8526619094E54362439C07DB100FE6201A7738138ED1657049
                        A41348BF8D33376A491D22A988D8523D12CAF548A968425A6533926E3521951E
                        53A888687A8F0B2F6A44505E3DFC73EBE07B9D0AB85A0D97942A38C455C0EE72
                        396C43A980A0224C3F958FF13E3761E17E1D9A7D5930DB97891E3B3340D36098
                        04B623DD43CAB2835815359AAD8EFA99AD8E06FB211ABD1CE2B0E24201568616
                        C1F14A295CE2CAE199568533393508A24242F2E83351508FC8A206C495342289
                        8A89E789D3732E96468D0B2F6C40487E3DCE5111EEE9540035C3819A62175602
                        DBF385B03E9387E9BE3730FE680E2C0E6642E39A0A33F2D48E54180953204DC3
                        96949FC96829DB07845DB82FFB360282951118EB9A029B5337B0F27C3E1CC3A9
                        88F062B8C494C1F35A258EA755E374E66D9CA3622EE4D6222CBF0E5194681875
                        3B8C0A8BA6A2628BC5C27881BCD0933482EED7AAE0125F0E87C852D85D2C826D
                        603EAC4FE662BA570EC6D3695BEC4985667B0ACCB625A3DFD664F4D898689806
                        E698C0F94AD9B68BAF2EF6207AF6F545B0AF430593F752017ED982958137E178
                        A940B037B60C8713CB712CA5027E699508C8ACC6F9EB3508BB498590E8C27AC4
                        90B09BBC28FACC50412154A4776A25F652F25B28F91F2E156245703E969ECDC3
                        126AD25C9F1C4C75CFC01BFB5261EE4C0538C5A3DFC604A81DE361B426469808
                        C61FD7C4E8490F296B452C0D9E49C09671E7C13E3F0FE32F2E60A2733C6C7C32
                        052BCFD26910C7907CFC1456889D91C5D81F5B0AF78432F85CAD807F7A150EC5
                        97614764119CC20BE11A5582A349E5389ACCDD127EE60DB00BCC85EDC91C581F
                        CB84955B2ADEDC938271AE4918E3920CF32DF1305B1F8D7EEBA3D0778DC8E4FB
                        CB3411E43B839952D68AF87BC0010266735664CB9D138CDD14059B6369241D2B
                        FD73046B036F60D3853C388715600F25BC8312FEDC2F0BB6DE19B0A3F71DE93D
                        D72B45BFE2189207BB80EBB0F5CD84B57B1AACF6A7C0724702744E31D0AE8B44
                        FFD597D16F5584A0EFF711E8F35D0454766160CB692A965F921D90B256C487A7
                        4A09D847DC69B0C50A4BFCA15B1D8605FB9260E3714DF0A5371573320BABFDB3
                        F1E1A114CCD8190FEB03C9B0F54C851DBDCE3906E5C231F87E76A7B261773A1B
                        B65EE9B076BB0AAB5D89B0DC1A0B9D4324B4ABC2A15E7111463401BDBE0EA1E7
                        A1E84389F7E0634D13C1682224A552D6522CF0ED4120F80BE707B65061D109C1
                        0BFF08C2FC5DF158B03B011F1F4C86CD61EADE860891C365586D8B81F59E04D8
                        BA5F859D2F9D04E727CB34B03D7A0DD6FB1261E51C07CB4D9102DD9A7068BFBD
                        08F51734C2C22404A0CBA7E7D0FBF360F4FC3C08469F0682D1CF6D02159F8339
                        C70613083EF012CDE5BC45F3643E30B3F187D5A6CB98E21001CD6701D02E3D0B
                        DD37E761B9360C564E91026BD738D8BAD1697087642906D6BBE361F553148916
                        8AD7D95F84F6AB60A83FA5B1E553A09804E3C5FE30F9E40C8C680AF824280C96
                        B2A7F893BB258160963B545488D1FB47C1FEEC21E2CF65B38FA2CF5F8E434505
                        A9171D87D6E63474FF3807DD5781B0FC3E04568EE1B0FA3102D6CED10A74323B
                        DAF00670963F840AC573BC11EA8F695CDB4F0231A2D3E7E44990584AD9534C3B
                        38874030DD0DCFCC3F06F34F4EA0BFB5178C661C069B714842CFFF283B0236F3
                        08D4F3BCA05DEC07DDB233024BBB60587E1B0CAB759744EB251BE8842496DFD1
                        8911DD97543815CF9BC09B61980261121E300D864910A6618E943DC53B7BE712
                        0826EFC5D3EFBB63F847C761B1C417E61FFAA0FF1C0F18BD7700ECDDFD60EF71
                        F49C9B2A52CF768776910F74B6270596CBCFB543A7B342E19B40E8FE97BE1808
                        2F9E378137C33005D224B05974FADC8326E1FDA373A5EC2926B84E20104C7485
                        292535D4DA13C3171E83C55FBD61F1371F982FF442DF196E609376933DA2B7DB
                        A8671E8276BEA740F7B12FA153E13E91FCFDC47DB4B49E76218D21152F37C230
                        05C22488D320B0E2E429304CC304297B8ADF6F1F422078C3193DDF72C5D03947
                        04C3E77960F87C91E9143AA1F12E929D60960A54BC7AEA7E8196EED3CEA15351
                        FAC0A3CD5C0FA8671C249498A20986299026814DDE279A22E113D06688943DC5
                        E82D3D0904AF6E41D7D7B7E1C53F1E100C9D7590B8413B836E1AB315EC756E9B
                        68AC82DC00A27E874E4436593245B617EA77158D68D704E524B089BB446F4ADE
                        A2D36FD353CA5E0A8B8D15046C04B7099AB75DA19DB21B2F4EDD8317A7EDC5EF
                        2C77808D74027B85DB2C1AA52037406A027BF527D16B125EBC4C6882D4880E9A
                        C0DEE09C45E338DAFF0F061552D68A18B6FE08017B698340FDDA6668263843FB
                        960BB4935C6032E247B0E18E60FF23A39F5F56E0C5CBA4260874125EBC4C6882
                        D488DFD6842352D68A78E187D9046C10B70626C3D641F3FB9F04666369B1C16B
                        4543B875A2A10ABC7899D40481F906A8741BA11A29DB04D52B0AA39CDA8CA622
                        1EAF09B3A5AC15A1B1EF4D9AD9007BB001DF0B9E1AE100B3511BD1F76507B081
                        ABC09E97AD06D3B6C38B97494DE054E6EB05A694BCC12BB24D301DD54665E128
                        109BA06804358199530EC305CDA4B79475BBD0D8FB13C8BABDB01AFDA8889E43
                        2819C5EB8F444D50BD48C913539EFCF0F5788612165043DA6CC233A3DB9852F2
                        9C8A0A50F102A426305A47204E81BF94ED0342633F8EFCA24CA6D7D0B550F18E
                        2A5E7B147E3D67FAD23A3CA373143C3FC6E991E46BF97DC21A3C69691AD8406E
                        D52F649C946D07A1B1F753266344379BF01151BCF630ED9397931BFA87AD8FA4
                        2CC4500451ACEF2765F990D0D89B9356C54D9DF2B0E4474CDAD1A18E8A50348F
                        E7642E65F988D0D86F956EEA948E9297937C6DAA6B879485C8F7F6A7758CF9F8
                        88EB6F95B27B8CD0D87723E1D28D8F453E6E6501ED931FFFA7BD1D7A5011BDE9
                        F327ADCF73E92665F798A1B1EF476E4A0B3CD28392970B90937F7BCEC10E298B
                        E0F70D7895BEF7C5B5790EFDA4AC3A191A7B1DA993167AA88EBADF3EF9690B8E
                        FC4AFB225EB2DC268F0EDFFB09FF7EA6B11F49F278920FF33805F064FFBCD8F3
                        57E422F875E613B6A12BFFC752DC73A494C51386C6BE3F89E08976A43305CCB3
                        F5365016306CFC56E16B9BD6E37BF597767FB21830608071CF9E3D4D8C7B8F31
                        65CF7DB38B16BE27272DE35F759D49FE6F5FF819F09FF9FBFC1B47589BF6E07B
                        75EFDEBD9BA9A9A9B194C66F0B131393EEF4C07FEFE84BF807C98CF59DF5267B
                        764570FB22F8CCF25F3978228F53C45C1B31717EADB0065F93AFCDF710F7E27B
                        F6363636EE6E66666644CF3B17BD7AF5E27F11E945F89F779E267CE101E40532
                        98FDEEFDF9ECD9AF23D873DFDDF78F1E1F01B910EDEB4E183E71BB50C498A9BB
                        F0EA7BAE183565A7F03AFF3D4BB897AFC1D7E26B8A6BF33DF85E7C4FBE772F23
                        23A3AEF4D8F9A063E4FF15E0FE131037E07F90E61B0E63AA2163D8D30B9733B3
                        2F0329A10665310FC4AFE1D7F27BF8BD7C0D712DBEA69CBCE104BA74E9D29DC6
                        B8F32720C7A041838CF867808F131DA75C0CEF0EFF903D4B34E479C2BB3788F5
                        D08D666AAB69ECE9057F65FD3F5E21E0CFF96BFC3D7E8D782DBF87DFCBD7E06B
                        F135FB52B7FB74EDDAB50735CF8446E7C93E030F8AC183071BF5E9D3A70B6D40
                        FB74EDC63B4485F520FCA87B1353A2EE80295DD7875F4B7AF27B4937954AD595
                        AFF99B66FDBF3B18FB2764058D11FDD060610000000049454E44AE426082}
                      Proportional = True
                    end
                  end
                end
                object pnl3: TPanel
                  Left = 2
                  Top = 2
                  Width = 706
                  Height = 61
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnl1'
                  Padding.Left = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ShowCaption = False
                  TabOrder = 0
                  object lbl8: TLabel
                    Left = 47
                    Top = 11
                    Width = 85
                    Height = 13
                    Caption = 'D'#233'bito Baixado'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbl7: TLabel
                    Left = 509
                    Top = 11
                    Width = 60
                    Height = 13
                    Caption = 'Total Pago'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbl6: TLabel
                    Left = 201
                    Top = 11
                    Width = 79
                    Height = 13
                    Caption = 'Juros Baixado'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbl5: TLabel
                    Left = 355
                    Top = 11
                    Width = 89
                    Height = 13
                    Caption = 'Cr'#233'dito Baixado'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object edtPagBaixadoDebito: TcxCurrencyEdit
                    Left = 47
                    Top = 27
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clBlue
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlue
                    TabOrder = 0
                    BiDiMode = bdRightToLeft
                    ParentBiDiMode = False
                    Width = 148
                  end
                  object edtPagBaixadoTotal: TcxCurrencyEdit
                    Left = 509
                    Top = 27
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clBlue
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.TextColor = clBlack
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlack
                    StyleHot.TextColor = clBlack
                    TabOrder = 3
                    BiDiMode = bdRightToLeft
                    ParentBiDiMode = False
                    Width = 148
                  end
                  object edtPagBaixadoCredito: TcxCurrencyEdit
                    Left = 355
                    Top = 27
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clOlive
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clOlive
                    TabOrder = 2
                    BiDiMode = bdRightToLeft
                    ParentBiDiMode = False
                    Width = 148
                  end
                  object edtPagBaixadoJuros: TcxCurrencyEdit
                    Left = 201
                    Top = 27
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clMaroon
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clMaroon
                    TabOrder = 1
                    BiDiMode = bdRightToLeft
                    ParentBiDiMode = False
                    Width = 148
                  end
                end
                object cxgrdPagBaixados: TcxGrid
                  Left = 2
                  Top = 63
                  Width = 706
                  Height = 321
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  object cxgrdbtblvw2: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    DataController.DataSource = DMFornecedor.dsLISTA_PAG_BAIXADO
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'PAG_ID'
                        Column = cxgrdbclmncxgrdbtblvw2PAG_STATUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'VALOR_DOCUMENTO'
                        Column = cxgrdbclmncxgrdbtblvw2VALOR_DOCUMENTO
                      end
                      item
                        Format = ' ,0.00'
                        Kind = skSum
                        FieldName = 'VALOR_PAGO'
                        Column = cxgrdbclmncxgrdbtblvw2VALOR_PAGO
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Editing = False
                    OptionsData.Inserting = False
                    OptionsSelection.CellSelect = False
                    OptionsView.Footer = True
                    OptionsView.GroupByBox = False
                    OptionsView.GroupFooterMultiSummaries = True
                    OptionsView.Indicator = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    Styles.Selection = cxstylCorSel
                    object cxgrdbclmncxgrdbtblvw2PAG_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilFinanceiro
                      Properties.Items = <
                        item
                          Description = 'ABERTO'
                          ImageIndex = 0
                          Value = 'AB'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 1
                          Value = 'CN'
                        end
                        item
                          Description = 'BAIXADO'
                          ImageIndex = 2
                          Value = 'BX'
                        end
                        item
                          Description = 'PARCIALMENTE BAIXADO'
                          ImageIndex = 6
                          Value = 'PB'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 46
                    end
                    object cxgrdbclmncxgrdbtblvw2PAG_TIPO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_TIPO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilFinanceiro
                      Properties.Items = <
                        item
                          Description = 'CR'#201'DITO'
                          ImageIndex = 3
                          Value = 'CR'
                        end
                        item
                          Description = 'D'#201'BITO'
                          ImageIndex = 4
                          Value = 'DP'
                        end
                        item
                          Description = 'JUROS'
                          ImageIndex = 5
                          Value = 'JR'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 46
                    end
                    object cxgrdbclmncxgrdbtblvw2PAG_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_ID'
                      Width = 81
                    end
                    object cxgrdbclmncxgrdbtblvw2PAG_DOCUMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_DOCUMENTO'
                      Width = 148
                    end
                    object cxgrdbclmncxgrdbtblvw2PAG_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_DT_EMISSAO'
                      Width = 85
                    end
                    object cxgrdbclmncxgrdbtblvw2PAG_DT_VENCIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_DT_VENCIMENTO'
                      Width = 85
                    end
                    object cxgrdbclmncxgrdbtblvw2VALOR_DOCUMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'VALOR_DOCUMENTO'
                      Styles.Content = cxstylCor3
                      Width = 87
                    end
                    object cxgrdbclmncxgrdbtblvw2VALOR_PAGO: TcxGridDBColumn
                      DataBinding.FieldName = 'VALOR_PAGO'
                      Styles.Content = cxstylCor3
                      Width = 95
                    end
                  end
                  object cxgrdlvl2: TcxGridLevel
                    GridView = cxgrdbtblvw2
                  end
                end
              end
            end
            object tsChequesEmitidos: TTabSheet
              Caption = 'Cheques Emitidos'
              ImageIndex = 2
              object pnlChequesEmitidos: TPanel
                Left = 0
                Top = 0
                Width = 710
                Height = 442
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlChequesEmitidos'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object pnl4: TPanel
                  Left = 2
                  Top = 384
                  Width = 706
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
                  TabOrder = 2
                  object grp4: TGroupBox
                    Left = 5
                    Top = 2
                    Width = 696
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
                    object lblAberto: TLabel
                      Left = 238
                      Top = 33
                      Width = 40
                      Height = 13
                      Caption = 'ABERTO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl15: TLabel
                      Left = 308
                      Top = 33
                      Width = 70
                      Height = 13
                      Caption = 'COMPENSADO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl19: TLabel
                      Left = 403
                      Top = 33
                      Width = 61
                      Height = 13
                      Caption = 'CANCELADO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object img6: TImage
                      Left = 249
                      Top = 14
                      Width = 18
                      Height = 18
                      Center = True
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
                        0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
                        91494441546843CDDA09588FE9FA077095286B732C236B0989C9321185B1946D
                        2CA71963CB6499610A59B294A4929CB2A610598A9A21AA115AFC434914095151
                        4A44A5B4EFFBF13DF7F3FCDEDF12329899F33FF7757DAEDFF63ECF7BDFF77BBF
                        BFBAA4D9DF1947D04C81115EFEEF0625A9480C890B0924B12493D40BD873F61E
                        FB8C1DC38E551496FFFF84C79B66F26416F1252594103E115BE34B66117961DB
                        FF4E1CAC919F72B0563E9E40CCBD4E4EAA5E0E876435C8E130D70C87FF2DE5C1
                        BCE1E2C91461FBBF2FF6952B0C22E1AEE50A70AD68CCAD521E07AA14E153AD85
                        73B586B8583B0DA1B5B311543B037EB57AF8AD560B9E35AA54AC020ED4D0B184
                        1A216980D08470324838DD5F1BBB0B9BCFD95DD4BC92600F532CE252A204BF8A
                        4988ABDD838CFA30BC6CB886E70DA148AD0FC0A3BA9388AF3BC0DDA975464CAD
                        2D226A57E25CF5141CABEC09B78AE6EF3481549239C269FF7C38E72ACA1107F2
                        C6F9B522760876E52B23B86C095ED44522B7FE1EF7BAE10132EB6F20BBFE1615
                        7305697517F1B8F6341ED41EC5DD9A7DB85DED84A8AACD08AF5A8DE00A630494
                        4FC1A1D2AED85BA2C89BB1B74441EC0D717029559013D2F8BC70CC6C294F4E6D
                        CF6C89ED992DB03D4BC4336F04526B8250509F2C51D8F004450D4F91579F8857
                        F571BCB0A7B5979052F33B12AABD71AFEA30622BF7E166A523AE555823B46C19
                        2E941AE34CE91478160D854BBE0A76E6376F645741F353E4F36F70FB674A8E04
                        5BC59E2BC13F6F019E5547E055ED7DE4D7A5A0AC218BBC42F9BF7350DCF00CF9
                        F58F9153178F97B5D17856138E27D54148AA3A8B07952770B7E2306E95EF4154
                        9923C24A2C1052FC0BFC8B7EC06F0513712C4F07FB723BC3E995A2540EE728A4
                        F3696193A23CD7E689F21B822DC436B51542F2D6E359D57564D788922FA5E465
                        A3A2E1354AEA5FA0A02E15B9B589C8AAB9838CEA28A4558521B9F23C122A7C11
                        5F7E12D1A52E882CD98E4B8516B858688AB37973E09D3B09477286C125AB17B6
                        BD68C939BEE4DE90B9425A1F175689AD86902AABA45660369133598BF1A0D40F
                        8FCB83915E4945545311B5A9D4FD5C9453E24C31255F58978E1C4A3EBB86AE42
                        F56D3A36124F2A2F21A93C100FCBCEE06EE949DC2876C1B5422784E4AF47C0EB
                        25F0CB5D08EF573371346B145C5F0C84F3F32EB07BAA04FB74892A9A8421427A
                        7F1CEBEFB78EDA70BF3536C48BB8A719E2768117E28BFDF0A834044FCBAF23AB
                        2A9E1750509B8EC2DAE728AE7B8192BA2CFEFA754D32726A1291597D0FCF2B63
                        90561181E4F25024955DA0269CC5AD220F84E73B232CCF0EE77356E14CF6229C
                        783913873246636FFA40EC7AAA09FB275F80A640EA89729490DE87634D6CDB99
                        6B63DB82BBD316B6F1BD71F5D55EC4E479E17EA11F924A429056761DE9E5D1C8
                        A94A426E7532F26A52B9829A74FE3ABF268D8A48C1ABAA04BCACBC8B6715D148
                        2D8F404A5918924A2F22AEC81BD7F3DD7029C71EE7B25623206B257C3216E0E8
                        F3A9704D1B09E7144D3826ABC33AA90D6812444493305348F3FDB1F2463B8595
                        37DB3D32BFD90E5C743B9C7E6A8EF06C372EFA35DD8805FE482CA2AB50168DE7
                        E5B17851710F99950F902D2EA63A8D1E53E8358D5165027D4EDF4824BD9CAE04
                        159E507C11F78BFC11937F1C577276E162A635FC32CCE19DFE230EA77E0B9764
                        3D6C4FEC0F87040DD83CEC029A06C84CC323D2F42F87A611ED8D4DAFB58799C0
                        E6B6367E4FDF82A00C275CC9DC8F1B3927B8B83C7F3C2ABA8CE4E208A496DCC0
                        D352FADE2F8FC3CB0A2AA432095995740353F2395529FC9115C98A4D2BBB89C4
                        E250DC2B08C0CDD79E08CBDA8DF32F6CE0FBCC1C5EA926704F9E865D49A3E010
                        3F00B6F7FBC0E6BE1AD6DD51914C8305D7C65848F7DDF8394C25F0E7CB2A582A
                        D8113719FEA9B6B890EEC485BDD88FA8EC93DCBD3C9AE7FC502416522145D790
                        5A7C13E9A5B1C828BB8FE7657455CA13F0ACF40ED24AA291527C9D0ABE82D8D7
                        6710997D1461992EB898E148CDD90CBFA71BE093BA1C1E8FE6C32D713A76C48F
                        866DDC4058C7F68555AC3AD6DF52954CC32A914021DDC6F16360076593F31D2A
                        4D2E7400B3F0E23FB028B8039C62A6E1CC633B9C7BE28CC054675C7A76005732
                        8EE0F62B7FC4E55E407C1E15917F15C985D791567C0B29453710F73A1031AF7C
                        119BE38F84FCCB4828B88C44C25E476679E252C63E9C7BBA15A752D6E1F8A3A5
                        F0485C884309C638F0701676DE9B08BBDB3A587F431D16377A607554172C8F54
                        8159647B7AE42A89B290B634E6F9759C4930CFBF23E68B0588D8841BE054823D
                        021EEFE042520F222CFD28C29F7B23EA852F62327F474C560002929D70F2E106
                        9C7DBC0D4169AE08CFF0E2EFDFCA1661AF83D35DE19FE2009FA4F538F260195C
                        EFCE8573EC54D8458F82659436365C1F807591FDB0E65A6FAC8AE88915E1AA58
                        76E50B2CBDA2428F12EFDECC3F9CEA7484E087D39D305BCC57640EB108D187CF
                        037BFC4AFC127722F0F13E043F3984B0344FFEDEDEE8853870DB149EF736C237
                        D11117525C7125DDEB1D179FB8E24C9223BCE237C2FD8E2976C7CCC7B6EBD3B0
                        297C0CD6840DC2B260752CBCD009BF84A8E39750752C0DE98EC5411DB128884D
                        84C8E2E07F1C11D29686D1C9CE57098CBC3BE33B311F91EF0566813A70BFB506
                        DEF7B6C2F7A133FC13F7E05FD78C617379069C228DE11A6D8A637736E2D40347
                        2EF0919BC863379C179C7EE8C81DBFBB11FB6F9962C70D63D8874FC7C6FFFB06
                        E6C183F153A03AF8249005015F92CE1C9B0463A9AB42DAD29871ECCB4704338E
                        8BCC643CDFE2F5254C4E0F805BD42A78DCB6C286A0C9587D7E1C3685CE80F5A5
                        1970BC6A0C972833FACC12BFDEDFDEC86F62F1DB7124D612FB6E9AC12942543C
                        63113C1666E78760A15F6FF049206C0AE6F876964C039B04C163216D694C3DA4
                        5A4C30F5B02A661CE941BAE35B0F556E1AD705D38E88CC39D107F37DB430E764
                        5F2C39AD03F380F1B00A9A0187B005DC9E6BCB7128DA923BCCC434B63772391C
                        AF2CE058F1AC094BFDBE86F1690DF029104826419806F1249062216D514C74EB
                        DA8A80DBDF15461EFDF0CBA9F1303EA183A9EE3D30F940579183225318F7AE98
                        754C13263EC361766602969F1D8F0D81FF847D8809EC434DB0EBEA0AA9F015D8
                        CD2DE7B65EFA91B3BC309317CFB046CCF5EE033E05621F9E865642FACD9A8DDF
                        D3AD0D01B7B71BA6EEEF83653E13B1ECD78930FD6D32E61D1B8E49AEBD60B0AF
                        1B67C8B88AFCF3707F187BEA52C113380B7F2358041861CB4513A92013D88A05
                        9B60DDEF469C99EF045E3C6B026B069F0019DFD23448C84E82681ADA08E98B62
                        8C73F73282313BBA63C26E75981C1B0793E3E3B0E4C42498FA4CC332EFA9F8FE
                        900EC6EEEA8E71CC6EA969FBB530F7A82E7E3A69C0AD3E63D4D85923AC11F313
                        59FAAB0135C88017CF9AC09A219902C1249A0609F114889409694B437F5B8F14
                        027DC71E18B5BD27E6BA8F81B1078D1159746C1237DD752846FFAB8788536353
                        5CB4F083BB2EB7C8D3108B6579196289D80991D91EBA984358F1E24648A64030
                        81A641C285AEBE548A90B634746D7B4510E8DAF5C208327D8F2E66B97DC3CD3B
                        68803907C641CFA117466EED093DC6A13156FCC49D03B8EFF68F90F89E39D0D8
                        2C3279CF004EB6097C02647C43D320B1B33BC64A4508694BE3EB4D6A5E045F5B
                        AB41878C75D0C6F45DA338A3BD6331C9691886D9A871C3992D8DF1E205139CBE
                        82812C67B18130D821F2BE46F0099045D3C027824F45235E42DAD218B45E7D36
                        C1A00DEA184C74ADFBC3C051979BEA341A2336F7C7104B756E2863D5182F5E4C
                        6882D848BB7ED013B397D267B64A8D72E8DBA8116C1224ECE9EA733D99D942DA
                        D218B0BA775B5233604D6F0C14E86F1E8A71762330CE7604B42D34F095456F4E
                        9B59D7182F5E4C6802336C932686596B6294ADB6889DD4E8B78CD8D28F133742
                        B6093A9BE9EA8BD490B642DA8D437385462881E64A0DF42783D66841CF6A1874
                        2D87A2BF39BD47B49855EFA2E2A5A8F8A1EBFB73BA5683A0BB6910BED9325CC4
                        566A2C6327A567A3CDE9586972E226701BE9EA8B840AE9BE1B9A2BFAFC4420D6
                        7F655FE8AC1B82C16BBF92BCD7342A5CA0BD5A0BDA54BCCEFAC1D0DFA4CB8DB3
                        1D2D315ECCAEB1D19B8773C32D0761C83A5103C4D330702D5D7D919F8574DF0D
                        4AA40549974D6C80B926BE5AA52579FD47B4570FE058E17A562330D6660C37D1
                        DEE00F8DB519CDE959E9D2FAC1BC090C9B06CE5C239DB410D27D7F5012F3DF4E
                        8A5D89B7DF6BCA87929FBEFDDB26498B10AD61EBD93E6F356FBE9066D34107C9
                        91BB328B3E5A53C98B93FC7E875193640B912D42A60096D3C7FD5B291DA84FEA
                        84851FE57DA3F376F2F3F7CE6DD2FB8A18B17198787F968BBE90DEC7052D3013
                        167F94F7252F2E409CFC22379326C916C1D619DA4DA0F91F28DEDF4C48EBD382
                        16BA8B13FC234D75FFEDE497B9FFFC8EF715316CFD50F1DEEE423A9F1EB45891
                        84091B7DD0C714C092353FB2FC1DE222C4058CB1D617EFCBCEFDE7FE18C83620
                        1EC2864DFA94022CBCD64AC816306FCF1C8CDA3452BC273BE75FF7974CDA6C05
                        79EF8DFDA9C96FF2B1941017B178FF428CB41CCEF663E758219CF6AF898E1D3B
                        CA2B2B2BB7D058A466D86FB946826CF262ECEBEE73AEC0720F534C7198C87F60
                        B2BD3516AA192A2929B568D5AAD59FFF03B99A9A9A7CF3E6CD95E829FBE5E90B
                        D24941495E556D7ECFB5FDCC34B2DF57C4F00D5FE39BCDA33F58C04A62B26F01
                        4F9C7DD3B0BDD89E6C6F760EE15C6DE5E5E5953A77EEFCF9855017D88FEDD644
                        8574245D4877A2D6B2438B816A737B6CEBB3B4771C25DF205B8896793F0C59AB
                        0DDD0D3AFC86645F898676E37961FA7485D8C8B1356C2DDB83EDC5F614F666E7
                        60E762E76C2D2727D7921E3F2FFAF4E923D7A2450BB681E40A104911448368B6
                        516FADD7E3BB6ED61A8BD52EF55DDA3BB19FA9462E8D83A428F69CBDC73E63C7
                        B063D91AB656D8433679C91550505050525555FDF3A3D4A54B17F9D6AD5B2BD2
                        38295347C4C5B02E7D49D865EF467A1296486FA221AF28D7A7FDC076BA0C7BCE
                        DE133E63C7B063D91AB696EDC1F6627BB6A3A45BB17B404545E5EFFBEF079D3A
                        7592A39B5A4191828A6A492755A6796D4DDA90B65464FB26B0CFD831EC58655A
                        D792ED41CD694EFEBBFF5FE27F239A35FB0F46367911F3CB50AC000000004945
                        4E44AE426082}
                      Proportional = True
                      Stretch = True
                    end
                    object img9: TImage
                      Left = 332
                      Top = 14
                      Width = 18
                      Height = 18
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
                        0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
                        69494441546843D5DA09589565DA07F007148F2BC7298D3ADAC95CC22F3CA665
                        4E8E68595A2A8EE3E4652A8ECE94D6407D5A4D6964A4B9418AA622E22E2A8880
                        E08228A08880B2AFCA8E22FB228BAC0750ACFFDCCFBB1C5E495472E6FB66EEEB
                        FA5DE770CEFB3ECF7DDFCF7D8E5C17B27F7924C0840C2463C92C097FCE5F3391
                        AEFA0F8AF85F54642A25B78BE4937B041DE0EFF16BF8B5FC1E95B4CAFF435CB9
                        A36391773C491D018BBADB26BAB54D0C770F2C56F633589C411D15EF4974D2AA
                        FF0711DAA8256E2C547F8F5DD2C320ACA94D38D72C8A905C6E6973454685F3E2
                        23EFDC236E54BC56DAE5DF1081355DC81A1654D3CC826A21086EA30AA9874554
                        23A626E9B138A3054BB3448BD29B6195D28CF1894D7839A60903239BA08EA082
                        431B45F737A199AC215DA45DFF4571BA524DCE12307FAE4A74A60A2F87D5E2CB
                        743D7CCBEE22A8F22E8ED3E3E1E23BD859D0824DB9E4660B5666376359661316
                        A7356176B21ED3121B31E24A3D9EBB547F5F13D8F93AD95976A14E2DEDFE84E1
                        533A941D2FCD2060C7CBC07C45C382AAB0FD4613C229692EB2BA1521157705E7
                        CAEFE058710BF6E737C339B719EBB2F5B0CBD063696A23162535605E6203A6C7
                        D6E3DD183AB5703ABDB3D5423358003DCACE5667B0B3B7874A59FCC6F0281846
                        2AD9D142C8BA7A156159622DAED6DCC5B5DA56417A5D2BB2EA5B91709B8AA9B8
                        830B54805F7133DCA9803DB94DD89CDD88B5190DB04BADC7A749F5589258870F
                        626B313BA616932FD7E0B5D0DBE817500176E2569B935C4525192665D3C93898
                        AB261904CCEDA6E029CF026C4EAB4378790BAE5101F98DF750A8BF876292C30B
                        A8BE83485E40593302A8009F82261CBEA9874B76039C321BB036AD1ECB936BB1
                        24F6363E22B32F5763D6E52A4C0AADC4E8A05B78F654198CBD4BC0BC8AC1BC39
                        7AEE5D92C17C4A3A394EBBB2BAB0DD59E7D8EE6C08F664E3A94337B03F8B922F
                        6BC2B5DB7790DFD00A659436DD432E159146A71057D982A85B2D385FD204FF42
                        3DBCF31A71E07A037666D6630B356079C26D7C11578D8F22AB303BAC02B32E55
                        6052703946079462A06F31BAB81780B9E713FE483C0ACE914E7CB0B7A7AD67CE
                        6990F5DE9D89D5B115F0CCA9C399BC068497E871ADBA0585544471632B4AF5AD
                        C8ADBB8B343A81B85BCD882A6F46586913828BF4389DDF00CF1BF570CBAEC3AE
                        8C5A6CBE5A03FB842A2C8BAAC46791155818760B33CF9761624009469E2882D6
                        2B1FFD3DF260C44FFE80843F3F98BB5ECAEE11E1943C88B4B0CDC9609B53048B
                        838BE0925C05CFAC1A9CB9598FF0E246A45301597412393577905BCB5101552D
                        48AA68463C15114D271556AC477061234ED23D5ED7EB7038AB16BBD36AF06362
                        1556C654E0B388722C0C2985F585124C0F28C2F81305B0F0CA83E6F075F43D98
                        039A04D16E2EBB8526619094E54362439C07DB100FE6201A7738138ED1657049
                        A41348BF8D33376A491D22A988D8523D12CAF548A968425A6533926E3521951E
                        53A888687A8F0B2F6A44505E3DFC73EBE07B9D0AB85A0D97942A38C455C0EE72
                        396C43A980A0224C3F958FF13E3761E17E1D9A7D5930DB97891E3B3340D36098
                        04B623DD43CAB2835815359AAD8EFA99AD8E06FB211ABD1CE2B0E24201568616
                        C1F14A295CE2CAE199568533393508A24242F2E83351508FC8A206C495342289
                        8A89E789D3732E96468D0B2F6C40487E3DCE5111EEE9540035C3819A62175602
                        DBF385B03E9387E9BE3730FE680E2C0E6642E39A0A33F2D48E54180953204DC3
                        96949FC96829DB07845DB82FFB360282951118EB9A029B5337B0F27C3E1CC3A9
                        88F062B8C494C1F35A258EA755E374E66D9CA3622EE4D6222CBF0E5194681875
                        3B8C0A8BA6A2628BC5C27881BCD0933482EED7AAE0125F0E87C852D85D2C826D
                        603EAC4FE662BA570EC6D3695BEC4985667B0ACCB625A3DFD664F4D898689806
                        E698C0F94AD9B68BAF2EF6207AF6F545B0AF430593F752017ED982958137E178
                        A940B037B60C8713CB712CA5027E699508C8ACC6F9EB3508BB498590E8C27AC4
                        90B09BBC28FACC50412154A4776A25F652F25B28F91F2E156245703E969ECDC3
                        126AD25C9F1C4C75CFC01BFB5261EE4C0538C5A3DFC604A81DE361B426469808
                        C61FD7C4E8490F296B452C0D9E49C09671E7C13E3F0FE32F2E60A2733C6C7C32
                        052BCFD26910C7907CFC1456889D91C5D81F5B0AF78432F85CAD807F7A150EC5
                        97614764119CC20BE11A5582A349E5389ACCDD127EE60DB00BCC85EDC91C581F
                        CB84955B2ADEDC938271AE4918E3920CF32DF1305B1F8D7EEBA3D0778DC8E4FB
                        CB3411E43B839952D68AF87BC0010266735664CB9D138CDD14059B6369241D2B
                        FD73046B036F60D3853C388715600F25BC8312FEDC2F0BB6DE19B0A3F71DE93D
                        D72B45BFE2189207BB80EBB0F5CD84B57B1AACF6A7C0724702744E31D0AE8B44
                        FFD597D16F5584A0EFF711E8F35D0454766160CB692A965F921D90B256C487A7
                        4A09D847DC69B0C50A4BFCA15B1D8605FB9260E3714DF0A5371573320BABFDB3
                        F1E1A114CCD8190FEB03C9B0F54C851DBDCE3906E5C231F87E76A7B261773A1B
                        B65EE9B076BB0AAB5D89B0DC1A0B9D4324B4ABC2A15E7111463401BDBE0EA1E7
                        A1E84389F7E0634D13C1682224A552D6522CF0ED4120F80BE707B65061D109C1
                        0BFF08C2FC5DF158B03B011F1F4C86CD61EADE860891C365586D8B81F59E04D8
                        BA5F859D2F9D04E727CB34B03D7A0DD6FB1261E51C07CB4D9102DD9A7068BFBD
                        08F51734C2C22404A0CBA7E7D0FBF360F4FC3C08469F0682D1CF6D02159F8339
                        C70613083EF012CDE5BC45F3643E30B3F187D5A6CB98E21001CD6701D02E3D0B
                        DD37E761B9360C564E91026BD738D8BAD1697087642906D6BBE361F553148916
                        8AD7D95F84F6AB60A83FA5B1E553A09804E3C5FE30F9E40C8C680AF824280C96
                        B2A7F893BB258160963B545488D1FB47C1FEEC21E2CF65B38FA2CF5F8E434505
                        A9171D87D6E63474FF3807DD5781B0FC3E04568EE1B0FA3102D6CED10A74323B
                        DAF00670963F840AC573BC11EA8F695CDB4F0231A2D3E7E44990584AD9534C3B
                        38874030DD0DCFCC3F06F34F4EA0BFB5178C661C069B714842CFFF283B0236F3
                        08D4F3BCA05DEC07DDB233024BBB60587E1B0CAB759744EB251BE8842496DFD1
                        8911DD97543815CF9BC09B61980261121E300D864910A6618E943DC53B7BE712
                        0826EFC5D3EFBB63F847C761B1C417E61FFAA0FF1C0F18BD7700ECDDFD60EF71
                        F49C9B2A52CF768776910F74B6270596CBCFB543A7B342E19B40E8FE97BE1808
                        2F9E378137C33005D224B05974FADC8326E1FDA373A5EC2926B84E20104C7485
                        292535D4DA13C3171E83C55FBD61F1371F982FF442DF196E609376933DA2B7DB
                        A8671E8276BEA740F7B12FA153E13E91FCFDC47DB4B49E76218D21152F37C230
                        05C22488D320B0E2E429304CC304297B8ADF6F1F422078C3193DDF72C5D03947
                        04C3E77960F87C91E9143AA1F12E929D60960A54BC7AEA7E8196EED3CEA15351
                        FAC0A3CD5C0FA8671C249498A20986299026814DDE279A22E113D06688943DC5
                        E82D3D0904AF6E41D7D7B7E1C53F1E100C9D7590B8413B836E1AB315EC756E9B
                        68AC82DC00A27E874E4436593245B617EA77158D68D704E524B089BB446F4ADE
                        A2D36FD353CA5E0A8B8D15046C04B7099AB75DA19DB21B2F4EDD8317A7EDC5EF
                        2C77808D74027B85DB2C1AA52037406A027BF527D16B125EBC4C6882D4880E9A
                        C0DEE09C45E338DAFF0F061552D68A18B6FE08017B698340FDDA6668263843FB
                        960BB4935C6032E247B0E18E60FF23A39F5F56E0C5CBA4260874125EBC4C6882
                        D488DFD6842352D68A78E187D9046C10B70626C3D641F3FB9F04666369B1C16B
                        4543B875A2A10ABC7899D40481F906A8741BA11A29DB04D52B0AA39CDA8CA622
                        1EAF09B3A5AC15A1B1EF4D9AD9007BB001DF0B9E1AE100B3511BD1F76507B081
                        ABC09E97AD06D3B6C38B97494DE054E6EB05A694BCC12BB24D301DD54665E128
                        109BA06804358199530EC305CDA4B79475BBD0D8FB13C8BABDB01AFDA8889E43
                        2819C5EB8F444D50BD48C913539EFCF0F5788612165043DA6CC233A3DB9852F2
                        9C8A0A50F102A426305A47204E81BF94ED0342633F8EFCA24CA6D7D0B550F18E
                        2A5E7B147E3D67FAD23A3CA373143C3FC6E991E46BF97DC21A3C69691AD8406E
                        D52F649C946D07A1B1F753266344379BF01151BCF630ED9397931BFA87AD8FA4
                        2CC4500451ACEF2765F990D0D89B9356C54D9DF2B0E4474CDAD1A18E8A50348F
                        E7642E65F988D0D86F956EEA948E9297937C6DAA6B879485C8F7F6A7758CF9F8
                        88EB6F95B27B8CD0D87723E1D28D8F453E6E6501ED931FFFA7BD1D7A5011BDE9
                        F327ADCF73E92665F798A1B1EF476E4A0B3CD28392970B90937F7BCEC10E298B
                        E0F70D7895BEF7C5B5790EFDA4AC3A191A7B1DA993167AA88EBADF3EF9690B8E
                        FC4AFB225EB2DC268F0EDFFB09FF7EA6B11F49F278920FF33805F064FFBCD8F3
                        57E422F875E613B6A12BFFC752DC73A494C51386C6BE3F89E08976A43305CCB3
                        F5365016306CFC56E16B9BD6E37BF597767FB21830608071CF9E3D4D8C7B8F31
                        65CF7DB38B16BE27272DE35F759D49FE6F5FF819F09FF9FBFC1B47589BF6E07B
                        75EFDEBD9BA9A9A9B194C66F0B131393EEF4C07FEFE84BF807C98CF59DF5267B
                        764570FB22F8CCF25F3978228F53C45C1B31717EADB0065F93AFCDF710F7E27B
                        F6363636EE6E66666644CF3B17BD7AF5E27F11E945F89F779E267CE101E40532
                        98FDEEFDF9ECD9AF23D873DFDDF78F1E1F01B910EDEB4E183E71BB50C498A9BB
                        F0EA7BAE183565A7F03AFF3D4BB897AFC1D7E26B8A6BF33DF85E7C4FBE772F23
                        23A3AEF4D8F9A063E4FF15E0FE131037E07F90E61B0E63AA2163D8D30B9733B3
                        2F0329A10665310FC4AFE1D7F27BF8BD7C0D712DBEA69CBCE104BA74E9D29DC6
                        B8F32720C7A041838CF867808F131DA75C0CEF0EFF903D4B34E479C2BB3788F5
                        D08D666AAB69ECE9057F65FD3F5E21E0CFF96BFC3D7E8D782DBF87DFCBD7E06B
                        F135FB52B7FB74EDDAB50735CF8446E7C93E030F8AC183071BF5E9D3A70B6D40
                        FB74EDC63B4485F520FCA87B1353A2EE80295DD7875F4B7AF27B4937954AD595
                        AFF99B66FDBF3B18FB2764058D11FDD060610000000049454E44AE426082}
                      Proportional = True
                    end
                    object img16: TImage
                      Left = 423
                      Top = 14
                      Width = 18
                      Height = 18
                      AutoSize = True
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                        00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                        097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                        72650041646F62652046697265776F726B732043533571B5E336000003D44944
                        4154384F65936D4C535718C76F0BB4D69541414A635FA4056E8B1104FAA21F9C
                        CE2CC007898A8B9A6C314AB6C57D991F862CD12F1A161335F3C3922D3A595BB1
                        2F1426B02ED8282F433729323606C8B21948E56DA01370286FB6B7FEF7DCA610
                        3A6FF2CBB9E73CE7F99D27E73E9701F03AE7CFC771A5A5D9AF349AB3502AFD48
                        4E1E85567B1739399FE1E85135ED11FC3F2766C2B3A856A72D4824679644A2B1
                        971B3782DBBA159CC9042E230321A914A184844048A3A9E0CC66D9DABC18C95C
                        61A17E86617E9DD368F0F2DC39841F3E04170880F3FB11AAAFC7F2E9D358CCCB
                        C37C7C3C5EC864EDCBA5A5AAD744CF0F1E948F334CDF1396456868889680571C
                        171105BBBB11F4F9B0E47462BEAA0ACFB66FC7538100D332D91D5CBC28E5F323
                        925986110424922F1EC9E55868698948C23333084F4D811B1B43882A0BF6F460
                        D1EBC5F30B17F0F4D0214CA4A7638C648F75BA4F57450193493FC0302F268E1D
                        437064040B9D9D581E1C44787212C1D15104A9C2A5FBF731E770609A2A9A3C7C
                        1881CC4CFC45E9C352E9C8B31327D299F18A8AB87E83A1AA8B167BB55A3CBE74
                        09F3249AA77B9975BBF1CFE5CB98F578306DB3E1EF932711D8BB177FE6E66220
                        3919BF5345FDC4504141253378E0C01BBFE8F5DD1D246A217EDEB0018F2A2B31
                        74FC38068B8A304CE3085DF2E8A953182E2FC7831D3BD09D92824EDAEB27F802
                        06B66CB9C7746466BED9929A3AD5969686AE6DDB704B2C864F24425B5212FCF4
                        E97BF7EC415F5919FA895E1277E9F5F891E2AD24688F724FA99C60EEEEDC29BD
                        A952FDE1A5C49E2347F0139DD840419E9B3219DAB2B2D04E5FB29D046D9B36A1
                        990EFA8162CD7C3C3A76B06C1FE32F2F177DCFB2D52EEA0D1F55D0483DE4A0A0
                        8B7013B574071E1EA1107534F710FC584F7C47DCA0586B5EDE9791AFD66034BE
                        65138BC3768904B675EB504D1BAC51BE25EC74C8758A39082775B793AAAA2181
                        9D62AEF5EBFF6D2D29C98D88AE8844F1D7158AA62B14F886B81A1D79AC247628
                        1470D32F52ABD34570A954B8969888AB54A553A9FC7AB58F789A77EDCAB72726
                        CEAE9559131222927A83018D46231A2D16349ACD68C8CF87831AB2262565DC5B
                        5C9C1123E2B9B17973995D2A5D58A986C4F0506F3591C4575C8C5BFBF7E3F6BE
                        7D682A2C845BA97C52979DFDF64A6E8C88A7CE647AC72A97FF564DF7728DEEC2
                        A356C34B6D719BDAA0833ABA79F76EB80C863BB52C6B599B1723A147C49494C4
                        7D68B1E8CE64657DF49542E1B2AAD55D355AED03B7D1E8B71514D8CFE6E4BCFF
                        895AAD88EE8F5BCD5D79E111D0C30709212D309F9BCDE2F78A8A52DF4D4A4AFF
                        8065651FD341AB89F4A30B85FC367E0EE63FB274C15EA29EEFBC000000004945
                        4E44AE426082}
                    end
                  end
                end
                object cxgrdChequesEmitidos: TcxGrid
                  Left = 2
                  Top = 63
                  Width = 706
                  Height = 321
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  object cxgrdbtblvw3: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    DataController.DataSource = DMFornecedor.dsLISTA_CHEQUE_EMITIDO
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'CHE_ID'
                        Column = cxgrdbclmncxgrdbtblvw3CHE_STATUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'CHE_VALOR_CHEQUE'
                        Column = cxgrdbclmncxgrdbtblvw3CHE_VALOR_CHEQUE
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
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
                    object cxgrdbclmncxgrdbtblvw3CHE_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilFinanceiro
                      Properties.Items = <
                        item
                          Description = 'ABERTO'
                          ImageIndex = 0
                          Value = 'AB'
                        end
                        item
                          Description = 'COMPENSADO'
                          ImageIndex = 2
                          Value = 'CP'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 1
                          Value = 'CN'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 50
                    end
                    object cxgrdbclmncxgrdbtblvw3CHE_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_ID'
                    end
                    object cxgrdbclmncxgrdbtblvw3CHE_NUMERO_CHEQUE: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_NUMERO_CHEQUE'
                    end
                    object cxgrdbclmncxgrdbtblvw3CHE_CONTA_BANCARIA: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_CONTA_BANCARIA'
                    end
                    object cxgrdbclmncxgrdbtblvw3CHE_BANCO_AGENCIA: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_BANCO_AGENCIA'
                      Width = 84
                    end
                    object cxgrdbclmncxgrdbtblvw3CHE_BANCO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_BANCO'
                      Width = 51
                    end
                    object cxgrdbclmncxgrdbtblvw3CHE_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_DT_EMISSAO'
                      Width = 75
                    end
                    object cxgrdbclmncxgrdbtblvw3CHE_DT_VENCIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_DT_VENCIMENTO'
                      Width = 70
                    end
                    object cxgrdbclmncxgrdbtblvw3CHE_VALOR_CHEQUE: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_VALOR_CHEQUE'
                      Styles.Content = cxstylCor3
                      Width = 93
                    end
                  end
                  object cxgrdlvl3: TcxGridLevel
                    GridView = cxgrdbtblvw3
                  end
                end
                object pnl6: TPanel
                  Left = 2
                  Top = 2
                  Width = 706
                  Height = 61
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnl1'
                  Padding.Left = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ShowCaption = False
                  TabOrder = 0
                  object lbl9: TLabel
                    Left = 356
                    Top = 11
                    Width = 115
                    Height = 13
                    Caption = 'Cheques Cancelados'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbl13: TLabel
                    Left = 203
                    Top = 11
                    Width = 130
                    Height = 13
                    Caption = 'Cheques Compensados'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbl35: TLabel
                    Left = 50
                    Top = 11
                    Width = 96
                    Height = 13
                    Caption = 'Cheques Abertos'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbl33: TLabel
                    Left = 509
                    Top = 11
                    Width = 97
                    Height = 13
                    Caption = 'Total de Cheques'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object edtChequeAberto: TcxCurrencyEdit
                    Left = 50
                    Top = 27
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clBlack
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.TextColor = clGreen
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clGreen
                    TabOrder = 0
                    BiDiMode = bdRightToLeft
                    ParentBiDiMode = False
                    Width = 147
                  end
                  object edtChequeCompensado: TcxCurrencyEdit
                    Left = 203
                    Top = 27
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clBlack
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.TextColor = clBlue
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlue
                    TabOrder = 1
                    BiDiMode = bdRightToLeft
                    ParentBiDiMode = False
                    Width = 147
                  end
                  object edtChequeCancelado: TcxCurrencyEdit
                    Left = 356
                    Top = 27
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clBlack
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.TextColor = clRed
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clRed
                    TabOrder = 2
                    BiDiMode = bdRightToLeft
                    ParentBiDiMode = False
                    Width = 147
                  end
                  object edtTotalChequeEmitido: TcxCurrencyEdit
                    Left = 509
                    Top = 27
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clBlack
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 3
                    BiDiMode = bdRightToLeft
                    ParentBiDiMode = False
                    Width = 153
                  end
                end
              end
            end
          end
        end
      end
      object tsContatos: TTabSheet
        Caption = 'Contatos'
        ImageIndex = 3
        object pnlContato: TPanel
          Left = 0
          Top = 0
          Width = 722
          Height = 474
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object pnlControlesItens: TPanel
            Left = 5
            Top = 430
            Width = 712
            Height = 39
            Align = alBottom
            Caption = 'pnlControlesItens'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 1
            DesignSize = (
              712
              39)
            object btnIncluirContato: TBitBtn
              Left = 120
              Top = 4
              Width = 112
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Incluir [F2]'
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
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0977110977110977
                11097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770CFFFFFF0EA41B0EA5
                1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770DFFFFFF0EA41B0EA5
                1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF08780EFFFFFF10A61F0EA51B0EA51B097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF686868FFFFFF838383818181818181686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF08780EFFFFFF17AB2911A8
                2111A821097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                FFFFFF898989848484848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09771109771109771109771109
                771109771108780EFFFFFF1DB13218AD2A18AD2A08780E097711097711097711
                097711097711097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6868686868
                68686868686868686868686868686868FFFFFF8F8F8F8A8A8A8A8A8A68686868
                6868686868686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FF
                097711FFFFFF52DD7E4CD87546D46D41CF663CCC5F36C65529BA4324B53B1FB1
                3319AC2B1BB02F17AC2812A8210EA51C0EA51B0EA51B0EA51B097711FF00FFFF
                00FFFF00FFFF00FF686868FFFFFFBFBFBFBABABAB5B5B5B0B0B0ACACACA6A6A6
                9999999494949090908A8A8A8D8D8D8989898585858181818181818181818181
                81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFF52DD7E4CD87546D46D41
                CF663CCC5F36C65530BE4C2BBA4426B63D20B2361BB02F17AC2812A8210EA51C
                0EA51B0EA51C0EA51C097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFBFBF
                BFBABABAB5B5B5B0B0B0ACACACA6A6A69F9F9F9A9A9A9696969191918D8D8D89
                8989858585818181818181818181818181686868FF00FFFF00FFFF00FFFF00FF
                097711FFFFFF56E08551DA7C4CD67546D26D42CE663CC95E37C55631C04F2CBC
                4827B74022B4381EB03219AC2B13A8230FA41D0EA31B0EA41B097711FF00FFFF
                00FFFF00FFFF00FF686868FFFFFFC3C3C3BDBDBDB9B9B9B4B4B4B0B0B0AAAAAA
                A6A6A6A0A0A09C9C9C9797979393938F8F8F8A8A8A8585858181818080808181
                81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFF38C55833C1512EBE4AFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFF097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA6A6A6A2A2A29E9E9EFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FF
                FF00FF09771109771109771109771109771109771108780EFFFFFF3FCC633BC9
                5C3BC95C08780E097711097711097711097711097711097711FF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FF686868686868686868686868686868686868686868
                FFFFFFADADADAAAAAAAAAAAA6868686868686868686868686868686868686868
                68FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF097711FFFFFF46D36E42D06842D068097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFB4B4B4B1B1B1B1B1B1686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF4DD87749D5
                7149D571097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                FFFFFFBABABAB7B7B7B7B7B7686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF097711FFFFFF54DD8150DB7B50DB7B097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC0C0C0BDBDBDBDBDBD686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF59E28957E1
                855EE890097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                FFFFFFC5C5C5C4C4C4CBCBCB686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF097711FFFFFF5AE38A5CE58C5EE890097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC6C6C6C8C8C8CBCBCB686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFF
                FFFFFFFF097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                FFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FF097711097711097711097711FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF686868686868686868686868FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 1
              OnClick = btnIncluirContatoClick
            end
            object btnAlterarContato: TBitBtn
              Left = 233
              Top = 4
              Width = 112
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Alterar [F3]'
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
                FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 2
              OnClick = btnAlterarContatoClick
            end
            object btnExcluirContato: TBitBtn
              Left = 346
              Top = 4
              Width = 112
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Excluir [F10]'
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
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAA6BF0
                B477F0BA7FF0B77BEFB276F0AD6EEEAC6DEFAF6FEEAC6DFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FF9292929999999C9C9C9B9B9B989898959595939393959595939393FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFF6CE97FAE2B1FAE2B1F8D7A3F4CA92F0BC81EFB073EFAF
                6FF2B77AF3C086F4C58BF2BF84EFAF72EEAC6DFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9CBCBCBCBCBCBC5C5C5BCBCBC
                B2B2B2AAAAAA9595959B9B9BA0A0A0A3A3A39F9F9F969696939393FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFAE2B1FFFCD4FEF7CEFB
                E5B6F8D7A3F3C991F7BF86F4B175F0AD6EFFBF8BFFCC9FFFD9ADFFE2B4FBE5B6
                F3C187EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5
                B5DBDBDBD8D8D8CECECEC5C5C5BBBBBBB8B8B8ADADAD959595A7A7A7B0B0B0B6
                B6B6B8B8B8B8B8B8A1A1A1939393FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFCF2C6FFFFD8FEF3C9FBE5B5F8D7A3F8CB95D0C284E2C18AF4C0
                8F7EAD5558A54182B763E9E1B4FFF7CFFFF6CAF2BC82EEAC6DFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFBFBFBFDDDDDDD6D6D6CDCDCDC5C5C5BFBFBF
                A5A5A5B1B1B1B0B0B09595958F8F8F9B9B9BB5B5B5C3C3C3C1C1C19E9E9E9393
                93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF6D09AFFFFD9FEF7CEFA
                E5B6F7D7A4FFCE9CA4BB6F3199283C9C2D007B000079000078001F931BD3E5B4
                FFFFE0F8DAA9EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAAAA
                AADDDDDDD8D8D8CDCDCDC5C5C5C4C4C4B3B3B39797978888886060605F5F5F5E
                5E5E818181B4B4B4CACACAB1B1B1939393FF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFEEAB6CEEA969F4CA92FEF2C6FCEFC2F7DAA6FFCB97BAC07B018002007B
                00017F010481030D890B00760033A02EFBFCE0FAD4A0EEAC6DFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FF939393919191A6A6A6D5D5D5D3D3D3C6C6C6C2C2C2
                B8B8B86E6E6E6060606363636767677272725D5D5D898989C9C9C9AEAEAE9393
                93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAB6CEEAA6BEDA667EFB476F6
                D39EFAE2B1FFDEB0C9CE91068305007B000A8609B1DAABEBF6E9EEAC6D028103
                99C174FEB781EEAC6DEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9393939292
                92909090989898ACACACCBCBCBCDCDCDC0C0C07676766060606E6E6EB1B1B1CA
                CACAA8A8A8666666858585A2A2A2939393939393FF00FFFF00FFFF00FFFF00FF
                FF00FFEEAD6FEFAF72EEAD6FEEAA6BEEA969EFAF6FF8BD86D3CC930281030078
                000079006DBD6AFBFEFAFFFFFF7DC5794A9A2FFAB57EEEAA6BEEAC6DFF00FFFF
                00FFFF00FFFF00FFFF00FF949494969696949494929292919191959595A2A2A2
                C1C1C17272725E5E5E5F5F5F9E9E9ED3D3D3D6D6D68989895252529F9F9F9292
                92939393FF00FFFF00FFFF00FFFF00FFFF00FFF2B57AF3B780F2B67EF2B57BF2
                B278F0B176F4AD72E3BC8745A74145A9424FAF4C67B760E7F3E2FFFFFFFFFFFF
                B1CC95E5B174EEAA6BEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9B9E9E
                9E9C9C9C9B9B9B9A9A9A989898989898C2C2C2A2A2A29090909393939A9A9AC6
                C6C6D6D6D6D6D6D6989898939393929292939393FF00FFFF00FFFF00FFFF00FF
                EEAC6DF6C08CF7C190F7C08EF6BF8BF6BD89F4BC87F7BB84E2C693FAF6EDFFFF
                FFFFFFFFEEF4E9CAE6C5C0E2BCB1DCADC7D3A3F3B67DEEAB6CEEAC6DFF00FFFF
                00FFFF00FFFF00FF939393A4A4A4A6A6A6A5A5A5A4A4A4A3A3A3A1A1A1A1A1A1
                A0A0A0CDCDCDD6D6D6D6D6D6CECECEC3C3C3C1C1C1BBBBBBB7B7B79C9C9C9393
                93939393FF00FFFF00FFFF00FFFF00FFF2B278FBCBA1FBCBA1FBC99EFAC99CFA
                C699F8C598FFC698CBC48B62B65BFFFFFFFFFFFFA3D59E0D880C038003007B00
                429D30FEC295F0B073F0B073FF00FFFF00FFFF00FFFF00FF9A9A9AAFAFAFAFAF
                AFAEAEAEACACACABABABAAAAAAADADADB4B4B4A8A8A8D6D6D6D6D6D6B6B6B672
                72726666666060608B8B8BABABAB979797979797FF00FFFF00FFFF00FFFF00FF
                F4C08BFED8B2FCD4ADFCD3ABFCD0A9FCD0A9FCD0A9FFCEA6F7D5B221921A66BA
                63FFFFFFFFFFFF83C67E007B00007B00379C2CFECCA4F4B57DF4B57DFF00FFFF
                00FFFF00FFFF00FFA3A3A3B7B7B7B5B5B5B4B4B4B3B3B3B3B3B3B3B3B3B3B3B3
                C2C2C2818181ABABABD6D6D6D6D6D6ABABAB606060606060898989B1B1B19D9D
                9D9D9D9DFF00FFFF00FFFF00FFFF00FFFAD1A3FFE2BCFEDEB7FEDDB6FEDCB5FE
                DAB4FED9B2FED7AFFFDEC28BBF7200790038A13462B75E1F951E017E01007B00
                2F9927FCD5B4F8BD8AF8BD8AEEAC6DFF00FFFF00FFFF00FFAFAFAFBCBCBCB9B9
                B9B9B9B9B8B8B8B8B8B8B7B7B7B6B6B6C6C6C6AEAEAE5F5F5F8D8D8D9F9F9F82
                8282636363606060878787B7B7B7A4A4A4A4A4A4939393FF00FFFF00FFEFB274
                FEE7BFFEEDC5FEEAC2FEE9C0FEE7BFFEE5BDFEE5BDFEE3BBFFE2BCFBE9CB39A0
                31007300007600007B00007B000A8709269721F8DDBCFCC99AFCC99AEEAC6DFF
                00FFFF00FF979797BCBCBCBFBFBFBEBEBEBDBDBDBCBCBCBCBCBCBCBCBCBBBBBB
                BCBCBCC0C0C08C8C8C5C5C5C5D5D5D6060606060606F6F6F848484B9B9B9ADAD
                ADADADAD939393FF00FFFF00FFF3BF84FFF7CFFFF7CFFFF6CCFFF2CAFFF2C9FF
                F0C7FFEFC7FFEEC6FEEDC4FFEDCAE9E9C252AD48138B110986083FA436CADEB1
                7EBF6CEEE2BAFFD7ABFFD7ABEEAC6DFF00FFFF00FFA0A0A0C3C3C3C3C3C3C2C2
                C2C1C1C1C1C1C1C0C0C0C0C0C0C0C0C0BEBEBEC1C1C1C3C3C39696967777776E
                6E6E8E8E8EBEBEBEA4A4A4B4B4B4B5B5B5B5B5B5939393FF00FFFF00FFF6D09A
                FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFF8D1FFF8D0FFF8D0FFF7CFFFF6CCFFF8
                D1FFF8DAF0F0CCEAEEC6FFF3D4FFF2D0FFF2D0FCEDC7FCE6BBFCE6BBEEAC6DFF
                00FFFF00FFAAAAAAC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C4C4C4C4C4C4C4C4C4
                C3C3C3C2C2C2C4C4C4CECECEC8C8C8C6C6C6CCCCCCC4C4C4C4C4C4BFBFBFBABA
                BABABABA939393FF00FFFF00FFFAE2B1FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FF
                FBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFED5FFFFD9FFFFDCFFFFD9FFFFD9FFFCD4
                FFF8D0FFF7CFFEF3C9FEF3C9F2B77AFF00FFFF00FFB5B5B5C7C7C7C5C5C5C5C5
                C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6C7C7C7C8C8C8C7
                C7C7C7C7C7C5C5C5C4C4C4C3C3C3C0C0C0C0C0C09B9B9BFF00FFFF00FFFBEABD
                FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFCD4FFFED5FFFFD9FFFFD9FCF2
                C6F7D499F4C481F4C481F6D095FBE6B6FFF6CCFFFFD8FFFED5FFFED5F3C086FF
                00FFFF00FFBBBBBBC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6
                C7C7C7C7C7C7BFBFBFAAAAAA9F9F9F9F9F9FA8A8A8B8B8B8C2C2C2C7C7C7C6C6
                C6C6C6C6A0A0A0FF00FFFF00FFF4CA92FEFBD3FFFFD9FFFFD8FFFED5FFFCD4FF
                FBD3FEF7CEFBEBBBF8D9A1F3C07EEEA75CEB9D4EEB9D4EEB9D4EEBA159EFAF6F
                F8C188FCD9A7FFF2C9FFF2C9F3C991FF00FFFF00FFA6A6A6C4C4C4C7C7C7C7C7
                C7C6C6C6C5C5C5C5C5C5C2C2C2BABABAAEAEAE9D9D9D8B8B8B83838383838383
                8383898989959595A3A3A3B2B2B2C1C1C1C1C1C1A5A5A5FF00FFFF00FFFF00FF
                F0BA7FF6CE97F4CB95F4C68FF3C28AF2BD83EFB274EEA965EDA45CEDA058EDA1
                55EDA154EDA154EDA359EEAA69F3B579F8BD86FABC84FBC48CF7BF86F8BD86FF
                00FFFF00FFFF00FF9C9C9CA9A9A9A7A7A7A5A5A5A2A2A29F9F9F9797978F8F8F
                8B8B8B8989898787878787878787878989899191919B9B9BA2A2A2A2A2A2A6A6
                A6A2A2A2A2A2A2FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEDA355EEA762F0B073F8BC83
                FAC089FAC088FABF87FABF87F8BD86FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8787878E
                8E8E979797A1A1A1A4A4A4A4A4A4A3A3A3A3A3A3A2A2A2FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFF4B67AFAC088FAC088FAC088FAC088FAC088FAC089FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9C9C9CA4A4A4A4A4A4A4A4A4A4A4
                A4A4A4A4A4A4A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FAC088FAC088FAC088FAC088FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFA4A4A4A4A4A4A4A4A4A4A4A4FF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 3
              OnClick = btnExcluirContatoClick
            end
            object btnVisualizarContato: TBitBtn
              Left = 7
              Top = 4
              Width = 112
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Visualizar [F4]'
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
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 0
              OnClick = btnVisualizarContatoClick
            end
          end
          object cxGrid1: TcxGrid
            Left = 5
            Top = 5
            Width = 712
            Height = 425
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxGridDBTableView5: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataSource = DMFornecedor.dsLISTA_CONTATO
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'CON_ID'
                  Column = cxgrdbclmnCadastroDBTableView1CON_STATUS
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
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
              object cxgrdbclmnCadastroDBTableView1CON_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'CON_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.Images = ilFinanceiro
                Properties.Items = <
                  item
                    Description = 'ATIVO'
                    ImageIndex = 0
                    Value = 'A'
                  end
                  item
                    Description = 'INATIVO'
                    ImageIndex = 1
                    Value = 'I'
                  end>
                Properties.ShowDescriptions = False
                Width = 47
              end
              object cxgrdbclmnCadastroDBTableView1CON_ID: TcxGridDBColumn
                DataBinding.FieldName = 'CON_ID'
              end
              object cxgrdbclmnCadastroDBTableView1CON_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'CON_NOME'
                Width = 278
              end
              object cxgrdbclmnCadastroDBTableView1CON_CARGO: TcxGridDBColumn
                DataBinding.FieldName = 'CON_CARGO'
                Width = 123
              end
              object cxgrdbclmnCadastroDBTableView1CON_EMAIL: TcxGridDBColumn
                DataBinding.FieldName = 'CON_EMAIL'
                Width = 170
              end
            end
            object cxGridLevel5: TcxGridLevel
              GridView = cxGridDBTableView5
            end
          end
        end
      end
      object tsObservacao: TTabSheet
        Caption = 'Observa'#231#227'o'
        ImageIndex = 4
        object pnlObservacao: TPanel
          Left = 0
          Top = 0
          Width = 722
          Height = 474
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlObservacao'
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object grp3: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 712
            Height = 237
            Align = alClient
            Caption = '| Observa'#231#227'o (M'#225'ximo 2000 Caract'#233'res)|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            object dbmmoFOR_OBSERVACAO: TcxDBMemo
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'FOR_OBSERVACAO'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 214
              Width = 702
            end
          end
          object grp5: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 248
            Width = 712
            Height = 221
            Align = alBottom
            Caption = '| Mensagem de alerta (M'#225'ximo 2000 Caract'#233'res)|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 1
            object dbmmoFOR_MENSAGEM_ALERTA: TcxDBMemo
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'FOR_MENSAGEM_ALERTA'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ScrollBars = ssVertical
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 198
              Width = 702
            end
          end
        end
      end
      object tsAuditoria: TTabSheet
        Caption = 'Auditoria'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 1
        ParentFont = False
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 722
          Height = 474
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object pnlLegenda: TPanel
            Left = 5
            Top = 413
            Width = 712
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
            ParentBackground = False
            ParentFont = False
            TabOrder = 1
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 702
              Height = 49
              Align = alClient
              Caption = '| Legenda |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBackground = False
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              object img7: TImage
                Left = 475
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000005
                  5E49444154484B8D54694C545714BE4D7F1A6BEB124559ECC832304001710690
                  1191196618A12A830255441150700B5111A996C6D8A676494CEC8F26FEE80F6C
                  D3D6A54D63A2696A6D1B695D4AED0FD3466B9B26CACC9B61DE1B76B79E777ACE
                  9B79F8404CFAE3DC7BEE79E77EDF59EE3BE29010BAE47708E123B94B7A8E6E7F
                  E3C9F70967A39D7592E99D427C47F7FF215B79D42644574459B14F88919ECD5E
                  BC5CB70AF70AF190EC39FC8D0178D7453F1BEDA4CFA0FBF7BECC32616F850DF7
                  0BF12FD9EA75021B835F69A8C2B193EFE1E8C747B0E7350FB6093146DFF2FE07
                  C1EC76216E9FCE588823FBAA70A4DD0BBF555899E411F97805A5F467CFFA0A1C
                  EB7E47558E7742F858073C3A7148BD546E47FA769F9C34125D382AC33E877C7E
                  3F9918838F0E5683BC6325845A5CEAE06E0FF4BA33F97E401C10E2FA371E3B8E
                  9EE882C163ED38F4411B0E1DDD058F3FDC8B174B6D1A0981E54D91C1EC08F87C
                  7CD0E105B9D58DC1162706B63A406971E02FA5E97CD7C7CEB15473E582C386F0
                  5127816FC781B75B413EDC8C63EFEFC48B4E2BEE8994CB6620984165B9757251
                  0CDE6FAFC450AB0B02CD4E941A8B516929811B2E0B9748255F979E6E0C8104CF
                  2E49C587C7DA20F466A32A773540FFC18D30F2D616F5A78A7C6EFC63F25D42BE
                  D3B8A1A7D3E2F041FB6A086C2D05A9A95895B61441B8A518AE14A7704040BE4E
                  2EA3966E343213A5143C936BC6D1A39441E7060C1DA8C5E0FE1A18EEACC5CBA5
                  394C3248E07F9DB1C4E3C02E0F04B73A506A5A8E01066F2EC29E6549484F1509
                  B84CCFD648C0FB2226399B9D8463471AB07FDF3A94F75482D2B69A5E48255EB2
                  A7E1A7D4D0819D6518685A01810602DF6447B9A910AE16256BE00785F01831B5
                  8585D389EA268A32783E2F1587F75781B27B952AEF2C87D0F6325076B821BCA3
                  540D342E077FC33255DA940FA18602E8758C97A5CC80A3614ECE40D713B81CE7
                  ADC938DC56C14F0F03CD25D4C44839A4CD85E8ABCF83D0A63CEC2D4E420A0808
                  CC39054E646199CC4C7B1C91F8BECA8C47A5D50191A8ED206D2C507D755608D4
                  59D5AB852695C0C7C8D735E9EEB83E816D923E8D9EE29D4F4C7350D9568C52FD
                  52F46DB4A16F432E48358BB1BF361BBECD8AE1C60F91FFE267E14C3818747EE7
                  F74E99635069A292D4E7A3AF6E094AB5B928556781B42E13A5AA7450AA33F087
                  6C8DE401DD7B6A763D8B409B2DA752E6A2D268477F9D0D7CEB197C3106ABB351
                  AE790524AF05A5351690569931B4260DBFCF98A7FF8C13669746C00B4BB476DA
                  6CE98E9F8943AD45E0DF60055F4D8E2AADCB06B9360BAE15C4AB671367A242D1
                  4BAFA6A87D1E33F8CA9221546E512F24CD796A764DEE81365BBA1366E140D352
                  F051C452750E523980A2C65F0BE39132BB4FE5089C4B9E8DFD1569D0E736639F
                  C38C771D44E2B1E0F9C40809016BB38B4974026DB674C7BF84038D055C0E90D6
                  66A17F6D3A2AD5997063690283AB74B18C2ECDA797237FFD3265B2D2827D4E22
                  284906DE998433E1974598368D8096E9DCD0CF897D784B3E35301BA4AA0CD55F
                  6981704D065CB3C58ECF16BEC06993C45026C1CF16BC80F2CA34B85792A23209
                  0B91A83F5AE6E9B32B57D0EF7DF534B12AFCFCE875F8BDE92C105E9B813FE72E
                  98305BF4B4A3BB89467DF08BD8173512CE40CF26E84EC54BA973B95C7D82C6EA
                  E84D473286A889814A0BB284A98957A2E0C6D9328980776D769D229270F99372
                  49AE54BCB36C91D60F76DCF63A01DD7226AAB2D7023295A6372F6ECAD9C2A29F
                  0D766D76714F026E33F85D66F5EFE589EAE1E79FE3E00E6BD190D2C1247F142D
                  C4EBD6586EE894B3C57836DA494F2092C173A65978DB6ED2C009EF5D0EC2E8B4
                  9B521AA6BAF693EE36D8C77D8C67A33DAAC7D1DD9B54F23005DC15B10BF11F91
                  934C77AC70338C0000000049454E44AE426082}
                Proportional = True
              end
              object img1: TImage
                Left = 382
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004724944
                  4154484BAD956D489B5714C763DDC6DAAD1FC6BE6DB0D22FDB3E6CEBCAC65E60
                  305A288C313618135A56C6B06CA55B5BC13A371553ADE25BCABA56C42AD619E2
                  2ACE051BC90B9884C4A091BCE02C51AC62A54B89254A62481E929084E7BF73EE
                  D3A8A969BB412FFCD0E7E6DEF3BFF73CE7FC1F158027429B3383EDE4E7772CFC
                  BFD49AA582C079DA09FEBDE8A6FF42992E82F2A128CEDD88A1C99616013970AB
                  43A1C59EA665DB04CE8FC7D03D9344974FC225B7840E57024DF638AAC636F0DD
                  7014C70723383A1041993682AFEE738C444EFD19458D29210236DB32B8389945
                  8B23552870C52B219095B1480FB788791998CB81E68099940CEB7A16DAC534D4
                  CE048ED3A93FBFB6BEC931ED3A2A4637D03691C6D0620E9E3804973D892D01FB
                  5A5604E780DB61118605F977C61DCFA1672E85C64949D0359B8479350B7F72EB
                  704C0B1D8686226008668A0A3CC876B165222FCAF3B39491BF5374FA842CA8B5
                  D035F202BD748A62023769136FCC6FE653F2DC12E18FC5E08EAE618E0E3A4BB1
                  98E9480ED65585337F45B7049A1D0911201FC47B3F8FD3316283D2426B272332
                  BC11C0150EE313FD977841F3229E6DD98DF7063F8661C58BD30E35C683518C2C
                  405020C095E2B827638A82B8D66438C3B278B68714AC7765D882802F9CC5C181
                  0FA13AA782AA9AA853D8DDBA07FBBB5F85ED761ABD9E9CA04080D1DDCC882096
                  1519E6DB324CCB328C4B32C616658C2E90F00A50E9D04055A3C2BBDA0FF08DA5
                  1CAF74ED4389BA4488BCD67300C6F91C3AA83C991D021AA784B15B32F4F4C646
                  02390CCF6E717D06189B4FE1A52BFB7162FC7BDE2886DADDB4798B37FADEC7A0
                  5F46BD4912D0107137057E198B43EBA37A27FA3D59F47932E8716770752A8DAB
                  6E4033E9C3D7E672DE2846FFBC0ECFB7ED456943A91078FBDA6174B964D1D90C
                  8D4201BED2456712BF4DA4F0AB33058D2389767B12AD3609CDD6143ADD414492
                  C25FC4084B514CAD7A29AD4EE8970DD005A6516F4EE0F44874333DCCA600536B
                  8AA3C19280DA1C471DFDCFB7AA36C450A99748E82E0E0D1DC1E1E123F86CF40B
                  7C6B398960E21E6D534697DF802A43083F92753C54A0421F4525B53DFFE585A7
                  C883D806D8573AFD019436EEA25C52CEE945FF603F838C4CCD42A366AA1E077A
                  3F85DA9479B4005F8F179CBC1E41B57103FD8124B8CB6F50055D9EF1E0E9A667
                  94B26CD983912503C2C975118C85AB267AD06891C5F32305F8D46C7EEE3895E6
                  0655D0520ADD3EA0CE398E5D0D4A49969C2FA1A04FE1B9F6BDA21FDE1A780777
                  72590CCC650A823305024CDE36D845CDA10C061752E8A332ADB00EE2F59E8378
                  B3EF23A534294D9CAE973BF7C1180AE00EED19260F79AC00BB25BB221B962994
                  856E214DDF08F27AD72C3A2682B844FD52A657E3D01F4771C27201C67FC2C262
                  BC6431176CF1C70B70CED91D951B2802ECEDFC11F9C920E1AC3E46250CFCEE07
                  F4745523753FAF6B9D48EC08CE143CE4E12F1B0B312CC0EFA4D1C60D44154655
                  C556CC7EAF99A21E71C445E5150BCEEC98C8C3D5F4B33106FE94D65962A82643
                  E4D37320167958C007293AF9E480EA5F0FFE04BC0B9E32850000000049454E44
                  AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img2: TImage
                Left = 199
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000001874944
                  4154484B63F8FFFF3F4D3156416A62AC82D8307B0CF37F648C2E8F0B631544C7
                  50035100B196601544C7300B0A6E39FC2FBEEBF8BFFCA1336D2CC8BF69FF3FFB
                  862DED2C48BF6CF53FE1821918D3C482983326FFC34E1A80314D2C083EA6FBDF
                  F7901618936501481336CC1A0BB1C063AFC67FC75D2A600C12C3A616844166C1
                  308AE18480DD56A5FFE61BE4FE1BAE91828A6007C8966058907DDDE67FD279F3
                  FF51A78CFF071DD5FDEF7D40EBBFF32ED5FF365B15FF9BAE97F9AFBF4AE2BFC6
                  12D1FF4A0B04FFCBCEE1FF2F319DE7BFD0248EFF7C7D6CFF797B58FFF3F6B1E2
                  B720E5B2C5FFA83340C38F030D3FA8F9DF65AFEA7FEB6D0AFF8DD7C8FCD7592E
                  F15F6DB1C87F857902FFA5E7F0FE179BCEF55F7012FB7FDE7EA0C148982C0BB4
                  978BFD575928FC5F6E2EC4D5245B00C220096C1816C9B273F9FE8BCFE0066392
                  23191F865920360DE2621046370817C62A888E6116F04F0046249660C087B10A
                  A263D6182620F51F9C42686201CBA805C4609081C8185D1E17C62A484D8C5590
                  7AF83F030027A00FF2BDC595610000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img3: TImage
                Left = 290
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004614944
                  4154484BAD926B4C93571CC65F371797CD99ED83CBE2967D58B20FCB966D9971
                  B86C9F5C9625CB800D95A1388DE0C6B88E4BC18ECAB55C5AB90E689902AE500C
                  43E4520908589C290A58B002A21605A6146A814AB9B4B4E5B267E7BC2F360255
                  59C2499E2F27E7FC7EFFF3BC2F03605DD3B9F35D34BCB9C5B1C32496DEC1FF4D
                  54422D92131B086139FCDAE7EF61F17830C676BF8FB35B5F607799CCCA41FC4B
                  8FAE71F5DD1D65056957A69649AE176EC035976DB0057C05EDD76F43B5FD459C
                  DEF21C27B0CD2DD2836B5A5DBD23AC20BDC584A0A619FC742417FDE50C2C2A06
                  4D5F6EC4F017AFA1FDD3CD507DB209675F7F7EED820572C44E9EDAD1CD09322E
                  9B7058D2061FDF74E86BC9233A19F4CB19283EDE00C55B1B59F8498601935171
                  0736FBC212C6F99A2770B37D1133F340AB46C70AC27E57422028834CD685E6BC
                  ADAC80C6D8C849289C2C86492FBB0DEB53040B646A0A375916304ED23D3001BF
                  5F0B59B852694255D510C2FD43D05DBC09262527E83EC5C16998E3F29E270A68
                  2D16529F697601A3D3F3D099E65051A75E824FB2F0E2E25EE4E6B6C1DFFF0F84
                  FA1E40988F3BBDCAC26918B14CE3544027B790D2E9E42C7C9283D3CEEBEA1EA0
                  BA5AE7802727372234B4186E6E51F4AA034EC3880AD5B0DA48B98F2D077CC5E4
                  1CDCE01CEE1E49AF2E83D33029275A9709D85A087C92C0C7A6E7304C26576B0D
                  2CBCBE7E143535C32829B90589E42A52532F202CAC04DF79F0E1EE1942AFAF16
                  244B550E81B3C9293C2030EF89705ACBBEE0787CBF2F8222560B843917590161
                  63768EEB9C4E4E3BBF3B6675C0158A11C8E5B71DF0F070395CDD22F143800007
                  7829F03C748C109C0812339B609E9D838D8CFF782D03463BB252FC2114D6AC82
                  F378651C3CF018BC2392E01B9F87C381E984E744109F568F89691BA66C8BDCE4
                  263B0BBF396206CFFB0D4445C9515AAA8554AA8648A4C4D1A315D8B337165E41
                  B138C817E3E7949308955623885F44784E04B1A2733098AC30926A8649E7147E
                  EBC12C8A8A3250C07B197181DF90FFFE0C0BE7F339F8FEE038F8C4642128A314
                  7CD905086B34881456109E13418CB0123AA3057AF251071F12B8C18ACEFB93F8
                  C5EB4328925E4265C22B10057E84FDAEBBE0E1E68D1F4393E027942242528998
                  B216881AB5C856E9109DAA203C270241FC190C8C5A70CF348FBE713BBA746614
                  2B2EC27FEF3BA84EDC8CCC805711ECB90DBE47F6C02F361B21693244179D87B0
                  AA03E9CDFDC869334072750C02712DE1391144C79543AB37B3F01EBD15AD8326
                  B87B78C265C70E7CBBEB031C3AE88A30710178D9A5882E3887C4BF5A20AEEF45
                  966A88054B3B1EB279AAA04737831B061B3A86CCB8D467C4672E3BE1B6DB0B82
                  1C39124E29907C5A0971753B32CEF722934E7D450F897A9C05E7774E3C5BA0B9
                  370D0D99BEEDBE19CDDA0954750E41F6F74DE4375C87B4F106F22FF523FFB20E
                  92A53A1E811FE59982F6C169A87556A8FEB1A0A96F0A8A5E23CA3506C8D57AFC
                  A936A0B0631C27086425784D82DF884098403EDA3A64259C66D5C6FA06CC7F95
                  B7F1D04CBC4B7A0000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object lbl1: TLabel
                Left = 183
                Top = 33
                Width = 51
                Height = 13
                Caption = 'INCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 269
                Top = 33
                Width = 60
                Height = 13
                Caption = 'ALTERA'#199#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 365
                Top = 33
                Width = 52
                Height = 13
                Caption = 'EXCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 444
                Top = 33
                Width = 81
                Height = 13
                Caption = 'CANCELAMENTO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
            end
          end
          object cxgrdCadastro: TcxGrid
            Left = 5
            Top = 5
            Width = 712
            Height = 408
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'AUD_SEQUENCIA'
                  Column = cxgrdbclmnCadastroDBTableView1AUD_ACAO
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
              object cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_ACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMAuditoria.ilAuditoria
                Properties.Items = <
                  item
                    Description = 'INCLUS'#195'O'
                    ImageIndex = 0
                    Value = 'I'
                  end
                  item
                    Description = 'ALTERA'#199#195'O'
                    ImageIndex = 1
                    Value = 'A'
                  end
                  item
                    Description = 'EXCLUS'#195'O'
                    ImageIndex = 2
                    Value = 'E'
                  end
                  item
                    Description = 'CANCELAMENTO'
                    ImageIndex = 3
                    Value = 'C'
                  end>
                Properties.ShowDescriptions = False
                Width = 45
              end
              object cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_DT_LANCAMENTO'
                Width = 149
              end
              object cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_USUARIO'
                Width = 82
              end
              object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 320
              end
            end
            object cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO_ITEM
              DataController.DetailKeyFieldNames = 'AUDI_AUDITORIA'
              DataController.KeyFieldNames = 'AUDI_AUDITORIA'
              DataController.MasterKeyFieldNames = 'AUD_SEQUENCIA'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              Styles.Content = cxstylCor2
              Styles.ContentEven = cxstylCor1
              Styles.Selection = cxstylCorSel
              object cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_CAMPO_DESC'
                Width = 200
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_ANTIGO'
                Width = 235
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_NOVO'
                Width = 235
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdbtblvwCadastroDBTableView1
              object cxgrdlvlCadastroLevel2: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView2
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 192
    Top = 544
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 536
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 136
    Top = 536
    PixelsPerInch = 96
  end
  object ilFinanceiro: TImageList
    ColorDepth = cd32Bit
    Left = 352
    Top = 528
    Bitmap = {
      494C010108001800140110001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000003000000001002000000000000030
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000B5B5B5FF909090FF454545FF454545FF454545FF464646FF909090FFB5B5
      B5FF00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF3D3D3DFF3D3D3DFF3D3D3DFF3D3D3DFF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000101
      0102000000000000000108080809131313141313131408080809000000010000
      0000020202030000000000000000000000000000000000000000000000000202
      0203000000000000000012121213202020211414141500000000000000000404
      0405000000000000000000000000000000000000000000000000000000000000
      00009D9D9DFFB8B8B8FFFEFEFEFFFEFEFEFFFFFFFFFFFFFFFFFFB8B8B8FF9D9D
      9DFF00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000313131336969657B8A8A6CB4999960CC999966CC8B8B71B46969657B3131
      3133000000000000000000000000000000000000000000000000000000000000
      00014848484E717688A86070A9D3576CB6DF6B78ACD4757A89A949494A500202
      0203030303040000000000000000000000000000000000000000000000008383
      83FFFFFFFEFFFFFFFFFFFFFFFFFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF828484FF000000000000000000000000FFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFF0000000000000000000000005B5B
      5966AFAF23F1BCBC00FFC0C00AFFC7C723FFCECE3DFFD4D452FFD2D24BFFB6B6
      3FF15B5B59660000000000000000000000000000000000000000080808097277
      88A5012FDDFF0030DEFF1745E0FF335BE4FF4B6EE9FF5577EBFF365DE5FF7277
      88A5080808090000000000000000000000000000000000000000818082FFFFFF
      FFFFFFFFFFFFFFFEFFFFFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE
      FFFFFEFEFEFF818181FF0000000000000000FFFFFFFFE2E2E2FF767676FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF767676FFE2E2E2FFFFFFFFFF00000000000000006F6F6984BABA
      00FFBBBB00FFBABA00FFC0C009FFC7C720FFCCCC33FFD2D244FFD5D54DFFD3D3
      40FFCACA16FF70706984000000000000000000000000030303046C769ABD002C
      DCFF002CDCFF0030DCFF1542DEFF2952E2FF3B60E4FF3E63E4FF3D62E5FF1F4A
      E1FF6C769ABD030303040000000000000000B9B9B9FF9D9D9DFFE1A96CFFD88D
      3DFFD88C3EFFD78C3EFFE9BC90FFFDF5EEFFFFFFFFFFE1A96CFFD88D3DFFD88C
      3EFFFFFFFFFFFFFEFFFF9D9D9DFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFFFFF
      FFFF5555FDFFFFFFFFFFFFFFFFFF3535FDFF3535FDFFCECEFDFF7575FDFF3535
      FDFFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FF000000004747474DBFBF00FFC2C2
      00FFC3C300FFC5C500FFC8C800FFCECE12FFD3D323FFD5D52BFFD7D72AFFD8D8
      29FFD7D71CFFD2D201FF4747474D000000000000000065666979002DDCFF002E
      DCFF0030DDFF002EDDFF0739DFFF1A48E2FF2552E4FF2653E4FF2452E4FF184B
      E4FF023AE1FF6566697900000000000000008F8F8FFFBEBEBEFFD88D3DFFCB64
      00FFCC6401FFCB6400FFCC6401FFD78230FFFDF5EEFFD88C3EFFCB6400FFCB64
      00FFFFFFFFFFFFFFFFFFBEBFBDFF8F8F8FFF8D8D8DFFBDBDBDFFFFFFFFFFFFFF
      FFFF0000FFFF3535FDFFFFFFFFFF0000FFFF0000FFFFAEAEFDFF0505FDFF0000
      FFFFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF080808099E9E5ECACCCC00FFCFCF
      00FFCFCF00FFD1D100FFD2D200FFD5D500FFD9D90DFFDBDB13FFDCDC12FFDEDE
      11FFDDDD05FFDDDD00FFA4A45ECA080808091C1C1C1D3F61C1E5013FE5FF003B
      E5FF003DE6FF003EE7FF003FE7FF0446EAFF0D4FEBFF0D4FEBFF0E51ECFF0249
      ECFF0044EBFF4068C6E51C1C1C1D000000004B4C4AFFFEFEFEFFD88D3DFFCB63
      00FFD78D3DFFCA6300FFCB6400FFCC6500FFE9BC90FFD88D3DFFCB6400FFCB63
      00FFF2D9BFFFFFFFFFFFFFFFFFFF4C4A4AFF424242FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF4545FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF424242FF51515059D3D301FEDCDC17FFDCDC
      0BFFDADA00FFDCDC00FFDDDD00FFDFDF00FFE0E000FFE1E100FFE3E300FFE5E5
      00FFE6E600FFE8E800FFE7E700FE515150596C70768A004CF0FF296CF4FF0450
      F2FF004DF2FF004EF3FF004EF3FF004FF4FF0051F5FF0050F6FF0053F6FF0053
      F7FF0055F7FF0057F8FF6D70768A00000000454545FFFFFFFFFFD88C3EFFCB64
      00FFFFFFFFFFF2D9BFFFCC6500FFCB6400FFD88D3DFFD88D3DFFCB6300FFCB64
      00FFCB6400FFD6822EFFFEF5ECFF454545FF3D3D3DFFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF3535FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF3D3D3DFF87876FA4E2E204FFE8E832FFE8E8
      1DFFE4E400FFE7E700FFE9E906FFECEC16FFEEEE15FFEFEF14FFEFEF04FFEFEF
      00FFF1F100FFF4F400FFF4F400FF8A8A6FA46081B7D3136AF9FE5D9EFDFF2372
      FDFF0055FDFF0263FDFF1B74FEFF1E77FEFF1F79FFFF1272FFFF0063FFFF0066
      FFFF0067FFFF0269FBFD6389B8D200000000454545FFFFFFFFFFD88D3DFFCB64
      00FFFFFFFFFFFFFFFFFFCB6300FFCB6400FFD98E3EFFD88C3EFFCB6400FFCB65
      00FFCB6400FFCB6400FFE7BC91FF474545FF3D3D3DFFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF5555FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF3D3D3DFF99996AB9ECEC05FFEFEF15FFEFEF
      00FFF0F003FFF4F406FFF7F728FFF9F945FFFAFA48FFFBFB45FFFBFB2EFFFBFB
      08FFFBFB00FFFEFE00FFFEFE00FF9D9D6BB94383D1E51C82FBFD278BFFFF006A
      FFFF0373FFFF1D8BFFFF48A2FFFF50A7FFFF50A8FFFF3D9FFFFF168BFFFF0078
      FFFF0080FFFF0283FBFD4990D1E5000000004A4B49FFFEFEFEFFD98D3FFFCB64
      00FFF2DABEFFDB954DFFCB6300FFCC6500FFDF9F5DFFD88D3DFFCA6400FFCA64
      00FFCA6400FFCB6400FFE3B280FF4C4A4AFF424242FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF5555FDFF0505FDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF424242FF79796C8EF7F700FFF8F800FFFAFA
      23FFFEFE70FFFEFE5CFFFFFF4DFFFFFF6FFFFFFF82FFFFFF74FFFFFF54FFFFFF
      2DFFFFFF13FFFFFF15FFFFFF19FF7A7A6E8E708CA2BE0085FFFF0075FFFF4BAA
      FFFFA1D6FFFF49AFFFFF5EBBFFFF82C9FFFF81C9FFFF59BAFFFF29A6FFFF0094
      FFFF0093FFFF0093FDFE708EA2BE000000008F8F8FFFC0BEBEFFD88D3DFFCB63
      00FFCB6300FFCB6400FFCC6500FFCE6D0CFFFAEDDDFFE5B37DFFCA6300FFCB64
      00FFCC6401FFCB6300FFBEA68EFF8F8F8FFF8D8D8DFFBDBDBDFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF33333235EDED19F6FFFF31FFFFFF
      9DFFFFFFB4FFFFFFC4FFFFFFBAFFFFFFB6FFFFFFC2FFFFFFABFFFFFF84FFFFFF
      60FFFFFF46FFFFFF37FFEDED47F633333235565757610897F7FB59BDFFFFBEE9
      FFFFC3EAFFFFD1F0FFFFB2E3FFFFBAE6FFFFA8E0FFFF70CEFFFF4CC2FFFF23B5
      FFFF00A9FFFF0AA7F7FB5657576100000000B9B9B9FF9D9D9DFFD88D3DFFCA63
      00FFCB6300FFCE6C0EFFDB954DFFF5E1CFFFFFFFFFFFFFFFFFFFE3B37DFFCF6E
      0DFFD1761EFFECC59FFF9F9D9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFFFFF
      FFFF3535FDFF3535FDFFFFFFFFFF3535FDFF3535FDFF3535FDFF3535FDFF8E8E
      FDFFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FF00000000898971A1FFFF4EFFFFFF
      C9FFFFFFD7FFFFFFE0FFFFFFEBFFFFFFE6FFFFFFDEFFFFFFCAFFFFFFA8FFFFFF
      8AFFFFFF62FFFFFF50FF898978A100000000050505065F95AEC965D0FFFFDEF5
      FFFFD8F4FFFFE2F6FFFFE7FAFFFFDFF7FFFFCDF2FFFFAAE8FFFF73DBFFFF30C9
      FFFF00BDFFFF639AAEC905050506000000000000000000000000818181FFFFFF
      FFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF818181FF0000000000000000FFFFFFFFE2E2E2FF767676FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF767676FFE2E2E2FFFFFFFFFF0000000024242425D5D558E8FFFF
      84FFFFFFF4FFFFFFFFFFFFFFEEFFFFFFDDFFFFFFD0FFFFFFC3FFFFFFACFFFFFF
      8EFFFFFF6CFFD4D479E72424242500000000000000003F3F3F4300C2FFFFADED
      FFFFFFFFFFFFF8FDFFFFDFFAFFFFCDF5FFFFBBF1FFFF9CEBFFFF6AE3FFFF1BD5
      FFFF00D1FFFF3E3E3E4200000000000000000000000000000000000000008383
      83FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF848385FF000000000000000000000000FFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFF00000000000000003C3C3B3FD3D3
      6BE6FFFF90FFFFFFD3FFFFFFE8FFFFFFDEFFFFFFCFFFFFFFBDFFFFFFA4FFFFFF
      8BFFD3D38BE63B3B3B3E000000000000000000000000000000006164657206D7
      FFFF8BF0FFFFF1FDFFFFE8FBFFFFCBF7FFFFB1F4FFFF82F0FFFF29E7FFFF01E3
      FFFF616465720000000000000000000000000000000000000000000000000000
      00009D9D9DFFB9B9B9FFFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB9B9B9FF9F9D
      9DFF00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000002323
      23247C7C7391D5D58DE8FFFFA1FFFFFFADFFFFFFA9FFFFFFA1FFD5D596E87C7C
      7591232323240000000000000000000000000000000000000000000000004445
      454A5EA8AFCA26E6F7FB41F4FFFF45F6FFFF2CF5FFFF18EAF7FB61A9AFCA4545
      454A000000000000000000000000000000000000000000000000000000000000
      0000B5B5B5FF909090FF454545FF454545FF454644FF454545FF90918FFFB5B5
      B5FF00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF3D3D3DFF3D3D3DFF3D3D3DFF3D3D3DFF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      000003030304252525266C6C697B959584B0959584B06C6C697B252525260303
      0304000000000000000000000000000000000000000000000000000000000000
      0000000000005B5E5E6A68A4A5C140CDCEE36BA5A5C15C5E5E6A000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000070202021A0707072D0707072D0202021A000000070000
      0000000000000000000000000000000000000000000000000000000000000000
      000100000000000000000000000C0303031D0404042302020219000000080000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000A040404231111114411111144040404230000000A0000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF464646FF464646FF464646FF474747FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0001111211463C443C96476549CE477148E4507751E4567057CE3F4640961111
      1145000000010000000000000000000000000000000000000000000000000000
      00000202021827272868515163AB555586D0545492DB606087CD50505A9F1A1A
      1A54000000080000000000000000000000000000000000000000000000000000
      00071C1C1C56635C59A9865C52DD8D5042ED955B4EED917166DD655F5DA91C1C
      1C5600000007000000000000000000000000FFFFFFFFFEFEFEFFFFFFFFFFEBEB
      EBFF9D9D9DFFB8B8B8FFFEFEFEFFFEFEFEFFFFFFFFFFFFFFFFFFB8B8B8FF9D9D
      9DFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000063236
      3281256628FC1F6722FF2E7030FF448447FF5C935DFF70A372FF6CA06EFF4883
      4BFD323733820000000600000000000000000000000000000000000000000606
      0628565672B901019BFF00009FFF1818A8FF3535B3FF4E4EBDFF5353BFFF3434
      B0FF4C4C599E01010112000000000000000000000000000000000000000E5752
      519B751200FF771200FF85220AFF933A26FFA1523EFFAD6858FFAE6554FF943D
      29FF5752519B0000000E0000000000000000FFFFFFFFFFFFFFFFE2E2E2FF8383
      83FFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF848484FFE2E2E2FFFFFFFFFFFFFFFFFF00000000000000023B433B922066
      23FF1F6622FF1E6422FF2D6E2EFF408041FF518C54FF609762FF699D6BFF6197
      62FF39783CFF3A423B92000000020000000000000000000000000303031F4D4D
      8BD6000099FF000098FF03039DFF1919A6FF2D2DAEFF3D3DB4FF4646B6FF3E3E
      B5FF1D1DA8FF565670B70000000B000000000000000000000007645C59A97614
      00FF761400FF751200FF811D06FF8D311CFF98442FFF9D503CFFA25544FFA153
      41FF8D3117FF645C5AA90000000700000000FFFFFFFFE2E2E2FF818082FFFFFF
      FFFFFFFFFEFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF818181FFE1E1E1FFFFFFFFFF000000001414144B206421FF1F64
      21FF216523FF1E6320FF246725FF387237FF458246FF4D864CFF4B854BFF4B85
      4BFF407940FF276928FF1414144B000000000000000000000005515163A80000
      98FF000098FF000099FF00009AFF09099FFF1D1DA6FF2525A9FF2727A9FF2727
      AAFF1818A5FF04049DFF2F2F3173000000000000000023232260761300FF7512
      00FF751300FF751100FF771400FF83240DFF8D321EFF903825FF8F3824FF9037
      24FF8A2D18FF781600FF2323226000000000B9B9B9FF9D9D9DFFFFFFFFFFBFD9
      E5FF408CB2FF5095BAFFA0C5D9FFFFFFFFFFFFFFFFFFA0C5D9FF3E8DB2FF70AA
      C4FF418EB2FF408CB2FF6E8C9BFFB9B9B9FF00000006485A48B8246826FF2368
      26FF1F6521FF216624FF1D6521FF216926FF2D7131FF327538FF37783BFF3578
      3AFF297130FF1F6B28FF485C4AB800000006000000000F0F0F4009099EFD0000
      99FF00009AFF00009AFF00009AFF00009AFF05059FFF0B0BA2FF0D0DA3FF0C0C
      A4FF0303A1FF00009CFF3E3E97E40303031F0101011181645CCF801B02FF7819
      00FF751200FF771600FF761400FF781600FF832005FF87260AFF87290EFF8727
      0BFF831D00FF801A00FF83665CCF010101118F8F8FFFBEBEBEFFA0C5D9FF0166
      9BFF006698FF00659AFF00659AFF5E9FBEFFFFFEFFFF7EB3CAFF00669BFF3E8D
      B2FF00659AFF00659AFFA7B3B9FF8F8F8FFF0D0D0D3D2E7139F3318240FF2F81
      3DFF197129FF1B732BFF1A752EFF1F7932FF237B37FF238039FF1E7A33FF1C7A
      33FF1A7A33FF197A33FF2C7D40F30D0E0D3D000000094B4B589D0707A6FF2222
      B0FF0505A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF3C3C41851E1E1E59842502FE943916FF8F32
      0EFF852000FF882500FF882400FF8B2500FF8A2700FF8B2A00FF8C2900FF8C2B
      00FF8E2B00FF8F2E00FF8E3300FE1E1E1E594C4C4CFFEFF6F9FF106E9DFF0065
      9AFF6EA9C6FF2F82ACFF00659AFF00659AFFD0E2EDFF80B3CDFF00659AFF3E8D
      B2FF00659AFF4E95BAFFFEFEFEFF4B4B4BFF292E2B731E883CFF439D5DFF3898
      54FF0F8331FF148838FF329852FF44A261FF44A263FF43A362FF319952FF178D
      3EFF128D3DFF168F3FFF169040FF292E2B73020202194C4C97DB2020B8FF5757
      CBFF1010B4FF0000A9FF0606B2FF1B1BBAFF1E1EBBFF1E1EBBFF0F0FB8FF0000
      B1FF0000B2FF0000B4FF0000B3FF575792D154504E97973903FFA75726FFA14C
      15FF933100FF953400FF9F460BFFA7551CFFA7571EFFA8571CFFA14A0BFF993D
      00FF9C3F00FF9D4200FF9D4300FF54514E97464646FFBFD9E5FF00659AFF0065
      9AFFFFFFFFFFEFF6F9FF006698FF00659AFF7EB2CCFF7EB1CDFF00669BFF3E8D
      B2FF01669BFF5E9FBEFFFFFFFEFF464646FF2D34307A1B9647FF209B4EFF0F95
      42FF1F9B4EFF2FA45BFF4AB171FF69BF8DFF6FC293FF6AC190FF51B678FF29A7
      59FF0F9B47FF119E49FF13A04DFF2D34307A0303031D3737ABEC1A1AC0FF1D1D
      C1FF0000B7FF0C0CBCFF2121C4FF4444CFFF4F4FD1FF4F4FD2FF3A3ACDFF0F0F
      C3FF0000BBFF0000BDFF0000BEFF4545AAE6605B56A2A34C01FFA65008FFA346
      00FFA74F04FFAA570CFFB76E2BFFC28A49FFC48E4FFFC58C4BFFBC7633FFAF5C
      0AFFA84F00FFAB5400FFAC5500FF615B56A2464646FFBFD9E5FF00669BFF0065
      9AFFFFFFFFFFEFF6F9FF3E8DB2FF7EB2CCFFBED8E4FF7DB2C9FF00659AFF3E8D
      B2FF00659AFF00659AFFD0E2EDFF464646FF1517164F18A053FA07A048FF35B4
      6BFF8DD4AEFF86D2A8FF6ACA97FF8AD5ACFF9EDCBBFF8ED7B0FF62CA93FF36BB
      71FF18B05DFF11B05AFF18AD5CFA1517164F0101011458588FCB0000BDFF0202
      BDFF6060DCFF9494E7FF5858DBFF6464DEFF8383E3FF7878E3FF5252DCFF2323
      D0FF0000C7FF0000C7FF0000C9FF5B5B81BD302F2E70AE5800FFAC5500FFBC72
      21FFD3A665FFD2A260FFCE9C53FFD7AE70FFDDB886FFD9B175FFCF9A4EFFC181
      20FFB96901FFB96901FFBA6900FF302F2E704C4C4CFFFFFFFFFF116F9EFF0065
      9AFF6EA9C6FF2D82ACFF006698FF00659AFFBED8E6FF7EB2CCFF00669BFF1F78
      A5FF006698FF01669BFFC1DBE2FF4C4C4CFF01010114398960D136C379FFA3E4
      C2FFAEE9CCFFC2F0D9FFC6F1DBFFC1EED9FFC6F2DBFFA9E9C9FF78DCADFF52D4
      96FF2ECC80FF11C46BFF3B9169D101010114000000033434397B0101CCFF7676
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7373E7FF4B4B
      E0FF2222D9FF0000D2FF0000D4FF1F1F205C04040423A97F44E6C88B24FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB468FFD49F
      3EFFCD8D1BFFC78302FFAF8A44E6040404238F8F8FFFBCBEBEFFA0C5D9FF0166
      9BFF00659AFF00659AFF00659AFF5E9FBEFFFDFFFFFF7EB2CCFF00669BFF0066
      98FF00659BFF106D9FFFB1B8BBFF8F8F8FFF00000000262D296E1ED180FFAAED
      CFFFDFF6EBFFDAF8EAFFE4FCF1FFE0FAEFFFCDF5E3FFB5F3D5FF8EEBBFFF5FE1
      A7FF26D788FF04D474FF262D2A6E0000000000000000050505252F2FC0ED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7676
      EEFF3636E4FF0000DEFF54548FC5000000090000000046444087D3971BFFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C676FFE0B3
      4FFFD89C1AFFD49200FF4645408700000000B9B8BAFF9D9D9DFFFFFFFFFFCEE2
      EDFF3E8DB2FF4E95BAFFA2C5D9FFFFFFFFFFFFFFFFFFA0C5D9FF3E8DB2FF3E8D
      B1FF5E9FBEFFD0E1EEFF9D9D9DFFB9B9B9FF000000000000000E3B8A64C72AE0
      90FFD7F9EAFFFFFFFFFFFEFCFDFFDBF8EBFFBFF5DDFFAAF3D1FF80EDBDFF3BE5
      9DFF04E284FF3B906BC70000000E0000000000000000000000002F2F33740E0E
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7070
      F1FF1414E9FF0000E8FF1212124600000000000000000202021AA78D55D9E3B0
      33FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC769FFE6B5
      36FFE1A600FFAC9555D90202021A00000000FFFFFFFFE0E2E2FF818181FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFEFE
      FEFFFFFFFFFF818181FFE2E2E2FFFFFFFFFF00000000000000000303031E3E83
      61BD23EE97FF8BF9CBFFCBFBE8FFC5FAE3FFA0F7D3FF6FF6BFFF2FF3A2FF03F1
      8DFF3E8768BD0303031E00000000000000000000000000000000000000084747
      59991313EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7474F6FF1E1E
      F4FF0000F2FF2E2E3272000000000000000000000000000000000808082EA891
      58D6EDBD2FFFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE5CFFF0C12DFFEDB7
      03FFAB9858D60808082E0000000000000000FFFFFFFFFFFFFFFFE2E2E2FF8383
      83FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFEFE
      FEFF838383FFE2E2E2FFFFFFFFFFFFFFFFFF0000000000000000000000000101
      0112222926683C9972C82BE798F525FDA7FF1DFCA4FF1EE996F53A9A73C82229
      2768010101120000000000000000000000000000000000000000000000000000
      0007222224614C4CA9D32B2BF9FF4747FCFF4747FCFF2C2CFCFF0C0CFAFF5252
      8FC11515154B0000000000000000000000000000000000000000000000000303
      031D3C3B397DB49F57DAF8C81EFFFACE26FFF9CB1AFFF9C809FFB5A154DA3C3C
      397D0303031D000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9D9D9DFFBABABAFFFFFFFFFFFFFFFFFFFEFFFDFFFFFFFFFFB9B9B9FF9D9D
      9DFFEDEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000F1011114429342F7429342F74101211440000000F0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000202021B3030357556569BC74141CAE3585889BB2121235F0000
      000E000000000000000000000000000000000000000000000000000000000000
      0000000000020303031F272726655C5A509A5D5B519B28282766040303200000
      000200000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF929090FF474747FF464646FF464646FF464646FF909090FFB5B4
      B6FFFFFFFFFFFFFFFFFFFFFEFFFFFFFFFFFF424D3E000000000000003E000000
      2800000040000000300000000100010000000000800100000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000F00F000000000000F00F000000000000
      E007000000000000C00300000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000C003000000000000E007000000000000
      F00F000000000000F00F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
end
