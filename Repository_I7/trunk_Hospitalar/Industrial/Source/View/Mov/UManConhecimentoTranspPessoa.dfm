inherited FrmManConhecimentoTranspPessoas: TFrmManConhecimentoTranspPessoas
  Caption = 'Manuten'#231#227'o de Pessoas Envolidas com CT-e'
  ClientHeight = 432
  ClientWidth = 651
  OnClose = FormClose
  ExplicitWidth = 657
  ExplicitHeight = 461
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 386
    Width = 651
    ExplicitTop = 386
    ExplicitWidth = 651
    inherited btnFechar: TBitBtn
      Left = 519
      ExplicitLeft = 519
    end
    inherited btnCancelar: TBitBtn
      Left = 390
      ExplicitLeft = 390
    end
    inherited btnConfirmar: TBitBtn
      Left = 518
      ExplicitLeft = 518
    end
  end
  inherited pnlDados: TPanel
    Width = 651
    Height = 386
    ExplicitWidth = 651
    ExplicitHeight = 386
    inherited pgcManutencao: TPageControl
      Width = 647
      Height = 382
      ExplicitWidth = 647
      ExplicitHeight = 382
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 639
        ExplicitHeight = 354
        inherited pnlDadosPrincipais: TPanel
          Width = 639
          Height = 354
          ExplicitWidth = 639
          ExplicitHeight = 354
          object grpCliente: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 629
            Height = 110
            Align = alTop
            Caption = '| Cliente |'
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
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label2: TLabel
              Left = 318
              Top = 60
              Width = 71
              Height = 13
              Caption = 'Nome Fantasia'
              Color = clBtnFace
              FocusControl = dbedtCTP_FANTASIA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label3: TLabel
              Left = 15
              Top = 60
              Width = 97
              Height = 13
              Caption = 'Raz'#227'o Social / Nome'
              Color = clBtnFace
              FocusControl = dbedtCTP_NOME
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label4: TLabel
              Left = 144
              Top = 18
              Width = 54
              Height = 13
              Caption = 'CNPJ / CPF'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label5: TLabel
              Left = 308
              Top = 18
              Width = 111
              Height = 13
              Caption = 'Inscri'#231#227'o Estadual / RG'
              Color = clBtnFace
              FocusControl = dbedtCTP_IE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object btnConsultarCNPJCPF: TSpeedButton
              Left = 277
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
            end
            object Label6: TLabel
              Left = 464
              Top = 18
              Width = 86
              Height = 13
              Caption = 'Inscri'#231#227'o Suframa'
              Color = clBtnFace
              FocusControl = dbedtCTP_ISUF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtCTP_FANTASIA: TcxDBTextEdit
              Left = 318
              Top = 76
              DataBinding.DataField = 'CTP_FANTASIA'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 5
              Width = 297
            end
            object dbedtCTP_NOME: TcxDBTextEdit
              Left = 15
              Top = 76
              DataBinding.DataField = 'CTP_NOME'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Color = clWhite
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 4
              Width = 297
            end
            object dbedtCTP_IE: TcxDBTextEdit
              Left = 308
              Top = 34
              DataBinding.DataField = 'CTP_IE'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              Width = 150
            end
            object dbedtCTP_ID: TcxDBTextEdit
              Left = 15
              Top = 34
              DataBinding.DataField = 'CTP_ID'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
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
              Width = 123
            end
            object dbedtCTP_ISUF: TcxDBTextEdit
              Left = 464
              Top = 34
              DataBinding.DataField = 'CTP_ISUF'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 3
              Width = 151
            end
            object dbmskCTP_CNPJ_CPF: TcxDBMaskEdit
              Left = 144
              Top = 34
              DataBinding.DataField = 'CTP_CNPJ_CPF'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.EditMask = ';0;_'
              Style.TextStyle = []
              TabOrder = 1
              OnEnter = dbmskCTP_CNPJ_CPFEnter
              OnExit = dbmskCTP_CNPJ_CPFExit
              Width = 131
            end
          end
          object grpEndereco: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 121
            Width = 629
            Height = 154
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
              FocusControl = dbedtCTP_ENDERECO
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
              FocusControl = dbedtCTP_COMPLEMENTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 515
              Top = 20
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              FocusControl = dbedtCTP_NUMERO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 318
              Top = 62
              Width = 28
              Height = 13
              Caption = 'Bairro'
              FocusControl = dbedtCTP_BAIRRO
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
              Left = 515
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
            object dbedtCTP_ENDERECO: TcxDBTextEdit
              Left = 15
              Top = 36
              DataBinding.DataField = 'CTP_ENDERECO'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              Width = 494
            end
            object dbedtCTP_COMPLEMENTO: TcxDBTextEdit
              Left = 15
              Top = 77
              DataBinding.DataField = 'CTP_COMPLEMENTO'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              Width = 297
            end
            object dbedtCTP_NUMERO: TcxDBTextEdit
              Left = 515
              Top = 36
              DataBinding.DataField = 'CTP_NUMERO'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              Width = 100
            end
            object dbedtCTP_BAIRRO: TcxDBTextEdit
              Left = 318
              Top = 77
              DataBinding.DataField = 'CTP_BAIRRO'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 3
              Width = 297
            end
            object dbcbbCTP_CIDADE: TcxDBLookupComboBox
              Left = 15
              Top = 120
              DataBinding.DataField = 'CTP_CIDADE'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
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
              Properties.ListSource = DMCidade.dsPESQUISA_CIDADE
              TabOrder = 4
              OnExit = dbcbbCTP_CIDADEExit
              Width = 345
            end
            object dbedtCTP_UF: TcxDBTextEdit
              Left = 366
              Top = 120
              DataBinding.DataField = 'CTP_UF'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleDisabled.TextColor = clBlack
              TabOrder = 5
              Width = 34
            end
            object dbedtCTP_COD_MUNICIPIO: TcxDBTextEdit
              Left = 406
              Top = 120
              DataBinding.DataField = 'CTP_COD_MUNICIPIO'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleDisabled.TextColor = clBlack
              TabOrder = 6
              Width = 103
            end
            object dbmskCTP_CEP: TcxDBMaskEdit
              Left = 515
              Top = 120
              DataBinding.DataField = 'CTP_CEP'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              ParentFont = False
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IncrementalSearch = False
              Properties.EditMask = '00000\-999;0;_'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 100
            end
          end
          object grpContato: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 281
            Width = 629
            Height = 68
            Align = alClient
            Caption = '| Contato |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object Label13: TLabel
              Left = 464
              Top = 18
              Width = 42
              Height = 13
              Caption = 'Telefone'
              FocusControl = dbedtCTP_TELEFONE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 15
              Top = 18
              Width = 24
              Height = 13
              Caption = 'Email'
              FocusControl = dbedtCTP_EMAIL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCTP_TELEFONE: TcxDBTextEdit
              Left = 464
              Top = 34
              DataBinding.DataField = 'CTP_TELEFONE'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              Width = 151
            end
            object dbedtCTP_EMAIL: TcxDBTextEdit
              Left = 15
              Top = 34
              DataBinding.DataField = 'CTP_EMAIL'
              DataBinding.DataSource = DMConhecimentoTranspPessoa.dsTB_CONHECIMENTO_TRANSP_PESSOA
              ParentFont = False
              TabOrder = 0
              Width = 443
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 32
    Top = 440
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 424
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 88
    Top = 432
    PixelsPerInch = 96
  end
end
