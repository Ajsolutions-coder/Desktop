inherited FrmManProdutoComposicao: TFrmManProdutoComposicao
  Caption = 'Manuten'#231#227'o de Composi'#231#227'o de Produto'
  ClientHeight = 291
  ClientWidth = 615
  ExplicitWidth = 621
  ExplicitHeight = 320
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 231
    Width = 615
    ExplicitTop = 221
    ExplicitWidth = 615
    inherited btnCancelar: TcxButton
      Left = 310
      LookAndFeel.SkinName = ''
      ExplicitLeft = 310
    end
    inherited btnConfirmar: TcxButton
      Left = 411
      LookAndFeel.SkinName = ''
      ExplicitLeft = 411
    end
    inherited btnFechar: TcxButton
      Left = 512
      LookAndFeel.SkinName = ''
      ExplicitLeft = 512
    end
  end
  inherited pnlDados: TPanel
    Width = 615
    Height = 231
    ExplicitWidth = 615
    ExplicitHeight = 221
    inherited pgcManutencao: TPageControl
      Width = 611
      Height = 227
      ExplicitWidth = 611
      ExplicitHeight = 217
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 603
        ExplicitHeight = 189
        inherited pnlDadosPrincipais: TPanel
          Width = 603
          Height = 199
          ExplicitWidth = 603
          ExplicitHeight = 189
          object grpProduto: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 593
            Height = 65
            Align = alTop
            Caption = '| Produto |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 10
              Top = 19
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
            object lbl2: TLabel
              Left = 111
              Top = 19
              Width = 87
              Height = 13
              Caption = 'Descri'#231#227'o Produto'
              FocusControl = dbedtPRD_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPRDC_PRODUTO: TcxDBTextEdit
              Left = 10
              Top = 35
              DataBinding.DataField = 'PRDC_PRODUTO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO_COMPOSICAO
              ParentFont = False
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
              Width = 95
            end
            object dbedtPRD_DESCRICAO: TcxDBTextEdit
              Left = 111
              Top = 35
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
              Enabled = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 470
            end
          end
          object grpUnidade: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 76
            Width = 593
            Height = 118
            Align = alClient
            Caption = '| Dados Grade |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitHeight = 108
            object lbl40: TLabel
              Left = 10
              Top = 22
              Width = 51
              Height = 13
              Caption = 'Mat. Prima'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 111
              Top = 22
              Width = 114
              Height = 13
              Caption = 'Descri'#231#227'o Mat'#233'ria Prima'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 180
              Top = 74
              Width = 56
              Height = 13
              Caption = 'Quantidade'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 296
              Top = 74
              Width = 27
              Height = 13
              Caption = 'Pre'#231'o'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 412
              Top = 74
              Width = 51
              Height = 13
              Caption = 'Valor Total'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl8: TLabel
              Left = 135
              Top = 74
              Width = 42
              Height = 13
              Caption = 'Unidade '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 468
              Top = 22
              Width = 85
              Height = 13
              Caption = 'Inicio Composi'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl10: TLabel
              Left = 10
              Top = 74
              Width = 76
              Height = 13
              Caption = 'Tipo de Produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 528
              Top = 74
              Width = 32
              Height = 13
              Caption = 'Ordem'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtPRDC_MATERIA_PRIMA: TJvDBComboEdit
              Left = 10
              Top = 38
              Width = 95
              Height = 21
              DataField = 'PRDC_MATERIA_PRIMA'
              DataSource = DMProduto.dsTB_PRODUTO_COMPOSICAO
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
              TabOrder = 0
              OnButtonClick = dbedtPRDC_MATERIA_PRIMAButtonClick
              OnExit = dbedtPRDC_MATERIA_PRIMAExit
              OnKeyDown = dbedtPRDC_MATERIA_PRIMAKeyDown
            end
            object edtDescricaoMatPrima: TcxTextEdit
              Left = 111
              Top = 38
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 1
              Width = 351
            end
            object dbedtPRDC_QUANTIDADE: TJvDBCalcEdit
              Left = 180
              Top = 90
              Width = 110
              Height = 21
              Flat = False
              ParentFlat = False
              DecimalPlaces = 4
              DisplayFormat = ',0.0000'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 5
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRDC_QUANTIDADEExit
              DataField = 'PRDC_QUANTIDADE'
              DataSource = DMProduto.dsTB_PRODUTO_COMPOSICAO
            end
            object edtValorTotal: TJvCalcEdit
              Left = 412
              Top = 90
              Width = 110
              Height = 21
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 7
              DisabledTextColor = clBlack
              DecimalPlacesAlwaysShown = True
            end
            object edtPrecoMatPrima: TJvCalcEdit
              Left = 296
              Top = 90
              Width = 110
              Height = 21
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 6
              DisabledTextColor = clBlack
              DecimalPlacesAlwaysShown = True
            end
            object dbedtPRDC_DT_INICIO: TJvDBDateEdit
              Left = 468
              Top = 38
              Width = 113
              Height = 21
              DataField = 'PRDC_DT_INICIO'
              DataSource = DMProduto.dsTB_PRODUTO_COMPOSICAO
              CheckOnExit = True
              DefaultToday = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 2
              DisabledTextColor = clWindowText
            end
            object dbedtPRD_UN_VENDA: TcxDBTextEdit
              Left = 135
              Top = 90
              DataBinding.DataField = 'PRD_UN_VENDA'
              DataBinding.DataSource = DMProduto.dsLISTA_PRODUTO_COMPOSICAO
              Enabled = False
              Properties.CharCase = ecUpperCase
              Style.TextStyle = []
              StyleDisabled.TextColor = clBlack
              TabOrder = 4
              Width = 39
            end
            object dbcbbPRDC_TIPO_PRODUTO: TJvDBComboBox
              Left = 10
              Top = 90
              Width = 119
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'PRDC_TIPO_PRODUTO'
              DataSource = DMProduto.dsTB_PRODUTO_COMPOSICAO
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'NORMAL'
                'BALAN'#199'A'
                'GRADE'
                'VE'#205'CULO'
                'SERVI'#199'O'
                'MAT'#201'RIA PRIMA'
                'USO E CONSUMO'
                'PRODUTO ACABADO')
              ParentFont = False
              TabOrder = 3
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'N'
                'B'
                'G'
                'V'
                'S'
                'M'
                'U'
                'P')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPRDC_ORDEM: TJvDBCalcEdit
              Left = 528
              Top = 90
              Width = 53
              Height = 21
              Flat = False
              ParentFlat = False
              DecimalPlaces = 0
              DisplayFormat = ',0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 8
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRDC_QUANTIDADEExit
              DataField = 'PRDC_ORDEM'
              DataSource = DMProduto.dsTB_PRODUTO_COMPOSICAO
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 216
    Top = 240
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 128
    Top = 240
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 32
    Top = 240
    PixelsPerInch = 96
  end
end
