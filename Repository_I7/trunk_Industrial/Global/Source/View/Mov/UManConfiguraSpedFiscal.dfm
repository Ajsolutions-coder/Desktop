inherited frmManConfiguraSpedFiscal: TfrmManConfiguraSpedFiscal
  Anchors = [akLeft, akTop, akBottom]
  Caption = 'Configura'#231#227'o Sped Fiscal'
  ClientHeight = 500
  ClientWidth = 637
  ExplicitWidth = 643
  ExplicitHeight = 529
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 454
    Width = 637
    ExplicitTop = 454
    ExplicitWidth = 637
    inherited btnFechar: TBitBtn
      Left = 505
      ExplicitLeft = 505
    end
    inherited btnCancelar: TBitBtn
      Left = 376
      ExplicitLeft = 376
    end
    inherited btnConfirmar: TBitBtn
      Left = 504
      ExplicitLeft = 504
    end
  end
  inherited pnlDados: TPanel
    Width = 637
    Height = 454
    ExplicitWidth = 637
    ExplicitHeight = 454
    inherited pgcManutencao: TPageControl
      Width = 633
      Height = 450
      ExplicitWidth = 633
      ExplicitHeight = 450
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 625
        ExplicitHeight = 422
        inherited pnlDadosPrincipais: TPanel
          Width = 625
          Height = 422
          ExplicitWidth = 625
          ExplicitHeight = 422
          object grpPerfil: TGroupBox
            Left = 8
            Top = 12
            Width = 201
            Height = 71
            Align = alCustom
            Caption = '| Perfil de gera'#231#227'o do arquivo | '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 10
              Top = 20
              Width = 24
              Height = 13
              Caption = 'Perfil'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object cbbSPFC_PERFIL: TJvDBComboBox
              Left = 10
              Top = 36
              Width = 181
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'SPFC_PERFIL'
              DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'PERFIL A'
                'PERFIL B'
                'PERFIL C')
              ParentFont = False
              TabOrder = 0
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'B'
                'C')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object grp1: TGroupBox
            Left = 215
            Top = 12
            Width = 401
            Height = 71
            Align = alCustom
            Caption = '| Blocos referentes | '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object dbchkSPFC_GER_REG_NF: TDBCheckBox
              Left = 10
              Top = 20
              Width = 105
              Height = 17
              Caption = 'Notas Fiscais'
              DataField = 'SPFC_GER_REG_NF'
              DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ValueChecked = 'S'
              ValueUnchecked = 'N'
            end
            object dbchkSPFC_GER_REG_CUPONS: TDBCheckBox
              Left = 10
              Top = 43
              Width = 364
              Height = 17
              Caption = 'Cupom Fiscal -> Informe o CFOP para ST'
              DataField = 'SPFC_GER_REG_CUPONS'
              DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              ValueChecked = 'S'
              ValueUnchecked = 'N'
            end
            object dbedtSPFC_CFOP_ST: TJvDBComboEdit
              Left = 258
              Top = 41
              Width = 78
              Height = 21
              DataField = 'SPFC_CFOP_ST'
              DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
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
              TabOrder = 3
              OnButtonClick = dbedtSPFC_CFOP_STButtonClick
            end
            object dbchkSPFC_CONVERTER_CST: TDBCheckBox
              Left = 121
              Top = 20
              Width = 224
              Height = 17
              Caption = 'Converter CST 010 e 070 para 060?'
              DataField = 'SPFC_CONVERTER_CST'
              DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ValueChecked = 'S'
              ValueUnchecked = 'N'
            end
          end
          object grp2: TGroupBox
            Left = 8
            Top = 89
            Width = 608
            Height = 329
            Caption = '| Regime Especial |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object grpE111: TGroupBox
              Left = 10
              Top = 91
              Width = 291
              Height = 74
              Caption = '| Inform'#231#245'es do registro E111 |'
              TabOrder = 2
              object lbl2: TLabel
                Left = 10
                Top = 36
                Width = 159
                Height = 13
                Caption = 'C'#243'digo ajuste apura'#231#227'o/dedu'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtSPFC_CODIGO_AJUSTE_E111: TcxDBTextEdit
                Left = 175
                Top = 32
                DataBinding.DataField = 'SPFC_CODIGO_AJUSTE_E111'
                DataBinding.DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 0
                Width = 105
              end
            end
            object grpE116: TGroupBox
              Left = 307
              Top = 91
              Width = 291
              Height = 74
              Caption = '| Informa'#231#245'es do registro E116 |'
              TabOrder = 3
              object Label2: TLabel
                Left = 10
                Top = 24
                Width = 188
                Height = 13
                Caption = 'C'#243'digo do ICMS recolhido ou a recolher'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label3: TLabel
                Left = 111
                Top = 51
                Width = 87
                Height = 13
                Caption = 'C'#243'digo da Receita'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtSPFC_CODIGO_ICMS_E116: TcxDBTextEdit
                Left = 204
                Top = 20
                DataBinding.DataField = 'SPFC_CODIGO_ICMS_E116'
                DataBinding.DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 0
                Width = 76
              end
              object dbedtSPFC_CODIGO_RECEITA_E116: TcxDBTextEdit
                Left = 204
                Top = 47
                DataBinding.DataField = 'SPFC_CODIGO_RECEITA_E116'
                DataBinding.DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 1
                Width = 76
              end
            end
            object grp1900: TGroupBox
              Left = 10
              Top = 171
              Width = 291
              Height = 74
              Caption = '| Inform'#231#245'es do registro 1900 |'
              TabOrder = 4
              object Label4: TLabel
                Left = 10
                Top = 25
                Width = 109
                Height = 13
                Caption = 'Indicador de Apura'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label5: TLabel
                Left = 20
                Top = 51
                Width = 99
                Height = 13
                Caption = 'Desc. Complementar'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtSPFC_INDICADOR_APURACAO_1900: TcxDBTextEdit
                Left = 125
                Top = 21
                DataBinding.DataField = 'SPFC_INDICADOR_APURACAO_1900'
                DataBinding.DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 0
                Width = 155
              end
              object dbedtSPFC_DESCRICAO_APURACAO_1900: TcxDBTextEdit
                Left = 125
                Top = 47
                DataBinding.DataField = 'SPFC_DESCRICAO_APURACAO_1900'
                DataBinding.DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 1
                Width = 155
              end
            end
            object grpGeral: TGroupBox
              Left = 10
              Top = 29
              Width = 291
              Height = 56
              Caption = '| Geral |'
              TabOrder = 0
              object lbl44: TLabel
                Left = 10
                Top = 24
                Width = 39
                Height = 13
                Caption = 'Al'#237'quota'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 124
                Top = 25
                Width = 73
                Height = 13
                Caption = 'Dia Vencimento'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object dbedtSPFC_ALIQUOTA_APURACAO: TJvDBCalcEdit
                Left = 55
                Top = 20
                Width = 63
                Height = 21
                Color = clCream
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ShowButton = False
                TabOrder = 0
                DisabledTextColor = clDefault
                DisabledColor = clCream
                DecimalPlacesAlwaysShown = True
                DataField = 'SPFC_ALIQUOTA_APURACAO'
                DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
              end
              object dbedtSPFC_VENCIMENTO_APURACAO: TJvDBCalcEdit
                Left = 204
                Top = 21
                Width = 76
                Height = 21
                Color = clCream
                DecimalPlaces = 0
                DisplayFormat = ',0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                MaxValue = 1.000000000000000000
                MinValue = 31.000000000000000000
                ParentFont = False
                ShowButton = False
                TabOrder = 1
                DisabledTextColor = clDefault
                DisabledColor = clCream
                DecimalPlacesAlwaysShown = True
                DataField = 'SPFC_VENCIMENTO_APURACAO'
                DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
              end
            end
            object grp1921: TGroupBox
              Left = 307
              Top = 171
              Width = 291
              Height = 74
              Caption = '| Inform'#231#245'es do registro 1921 |'
              TabOrder = 5
              object Label1: TLabel
                Left = 10
                Top = 36
                Width = 176
                Height = 13
                Caption = 'C'#243'd ajuste sub_apura'#231#227'o e dedu'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtSPFC_CODIGO_AJUSTE_1921: TcxDBTextEdit
                Left = 192
                Top = 32
                DataBinding.DataField = 'SPFC_CODIGO_AJUSTE_1921'
                DataBinding.DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 0
                Width = 88
              end
            end
            object grp1926: TGroupBox
              Left = 10
              Top = 251
              Width = 291
              Height = 74
              Caption = '| Informa'#231#245'es do registro 1926'
              TabOrder = 6
              object Label6: TLabel
                Left = 10
                Top = 24
                Width = 188
                Height = 13
                Caption = 'C'#243'digo do ICMS recolhido ou a recolher'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label7: TLabel
                Left = 111
                Top = 51
                Width = 87
                Height = 13
                Caption = 'C'#243'digo da Receita'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtSPFC_CODIGO_ICMS_1926: TcxDBTextEdit
                Left = 204
                Top = 20
                DataBinding.DataField = 'SPFC_CODIGO_ICMS_1926'
                DataBinding.DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 0
                Width = 76
              end
              object dbedtSPFC_CODIGO_RECEITA_1926: TcxDBTextEdit
                Left = 204
                Top = 47
                DataBinding.DataField = 'SPFC_CODIGO_RECEITA_1926'
                DataBinding.DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 1
                Width = 76
              end
            end
            object grpNatureza: TGroupBox
              Left = 307
              Top = 29
              Width = 291
              Height = 56
              Caption = '| Tipo NF-e Devolu'#231#227'o | '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object chkSPFC_NATUREZA_OPERACAO: TDBCheckBox
                Left = 10
                Top = 17
                Width = 263
                Height = 17
                Caption = 'Buscar da Natureza de Opera'#231#227'o'
                DataField = 'SPFC_NATUREZA_OPERACAO'
                DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                ValueChecked = 'S'
                ValueUnchecked = 'N'
              end
              object chkSPFC_INFORMAR_DEVOLUCAO: TDBCheckBox
                Left = 10
                Top = 35
                Width = 263
                Height = 17
                Caption = 'Informar Valores de ST no arquivo'
                DataField = 'SPFC_INFORMAR_DEVOLUCAO'
                DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                ValueChecked = 'S'
                ValueUnchecked = 'N'
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 216
    Top = 502
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 72
    Top = 510
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 160
    Top = 518
    PixelsPerInch = 96
  end
end
