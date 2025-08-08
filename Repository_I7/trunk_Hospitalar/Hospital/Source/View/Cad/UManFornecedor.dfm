inherited FrmManFornecedor: TFrmManFornecedor
  Caption = 'Manuten'#231#227'o de M'#233'dico'
  ClientHeight = 461
  ClientWidth = 734
  OnClose = FormClose
  ExplicitWidth = 740
  ExplicitHeight = 490
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 401
    Width = 734
    ExplicitTop = 401
    ExplicitWidth = 734
    inherited btnCancelar: TcxButton
      LookAndFeel.SkinName = ''
    end
    inherited btnConfirmar: TcxButton
      Left = 530
      LookAndFeel.SkinName = ''
      ExplicitLeft = 530
    end
    inherited btnFechar: TcxButton
      Left = 631
      LookAndFeel.SkinName = ''
      ExplicitLeft = 631
    end
  end
  inherited pnlDados: TPanel
    Width = 734
    Height = 401
    ExplicitWidth = 734
    ExplicitHeight = 401
    inherited pgcManutencao: TPageControl
      Width = 730
      Height = 397
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitWidth = 730
      ExplicitHeight = 397
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 722
        ExplicitHeight = 369
        inherited pnlDadosPrincipais: TPanel
          Width = 722
          Height = 369
          ExplicitWidth = 722
          ExplicitHeight = 369
          object grpFornecedor: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 712
            Height = 108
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
              Left = 497
              Top = 61
              Width = 63
              Height = 13
              Caption = 'Dt Inst/ Nasc'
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
            object Label24: TLabel
              Left = 595
              Top = 60
              Width = 21
              Height = 13
              Caption = 'CBO'
              FocusControl = dbedtFOR_DOC_EXTERIOR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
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
              Width = 476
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
              Left = 497
              Top = 76
              Width = 92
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
              TabOrder = 7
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
              OnExit = dbcbbFOR_TIPO_PESSOAExit
            end
            object dbedtFOR_DOC_EXTERIOR: TcxDBTextEdit
              Left = 595
              Top = 76
              DataBinding.DataField = 'FOR_DOC_EXTERIOR'
              DataBinding.DataSource = DMFornecedor.dsTB_FORNECEDOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 8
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
              Properties.EditMask = ';0;_'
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
            Top = 110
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
            Top = 258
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
        end
      end
      object tsObservacao: TTabSheet
        Caption = 'Observa'#231#227'o'
        ImageIndex = 4
        object pnlObservacao: TPanel
          Left = 0
          Top = 0
          Width = 722
          Height = 369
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
            Height = 359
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
              Height = 336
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
          Height = 369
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
            Top = 308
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
            TabOrder = 0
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
            Height = 303
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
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
    Left = 224
    Top = 528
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
      494C010108001800040110001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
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
