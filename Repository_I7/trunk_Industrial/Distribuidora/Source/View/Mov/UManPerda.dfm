inherited FrmManPerda: TFrmManPerda
  Caption = 'Manuten'#231#227'o de Perda (Quebra/Uso Consumo)'
  ClientHeight = 263
  ClientWidth = 605
  ExplicitWidth = 611
  ExplicitHeight = 292
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 217
    Width = 605
    ExplicitTop = 211
    ExplicitWidth = 597
    inherited btnFechar: TBitBtn
      Left = 473
      ExplicitLeft = 465
    end
    inherited btnCancelar: TBitBtn
      Left = 349
      ExplicitLeft = 341
    end
    inherited btnConfirmar: TBitBtn
      Left = 472
      ExplicitLeft = 464
    end
  end
  inherited pnlDados: TPanel
    Width = 605
    Height = 217
    ExplicitWidth = 597
    ExplicitHeight = 211
    inherited pgcManutencao: TPageControl
      Width = 601
      Height = 213
      ExplicitWidth = 593
      ExplicitHeight = 207
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 585
        ExplicitHeight = 179
        inherited pnlDadosPrincipais: TPanel
          Width = 593
          Height = 185
          ParentFont = False
          ExplicitLeft = -3
          ExplicitWidth = 585
          ExplicitHeight = 204
          object lblCodigo: TLabel
            Left = 10
            Top = 10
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
          object Label1: TLabel
            Left = 10
            Top = 52
            Width = 64
            Height = 13
            Caption = 'C'#243'd. Produto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 115
            Top = 53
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
          object lbl30: TLabel
            Left = 427
            Top = 10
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
          object lbl42: TLabel
            Left = 273
            Top = 10
            Width = 66
            Height = 13
            Caption = 'Tipo da Perda'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 115
            Top = 10
            Width = 77
            Height = 13
            Caption = 'Status da Perda'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl23: TLabel
            Left = 427
            Top = 52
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
          object lbl1: TLabel
            Left = 494
            Top = 52
            Width = 64
            Height = 13
            Caption = 'Valor Unit'#225'rio'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtPRD_ID: TcxDBTextEdit
            Left = 10
            Top = 25
            DataBinding.DataField = 'PRD_ID'
            DataBinding.DataSource = DMPerda.dsTB_PERDA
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
            Width = 99
          end
          object dbedtPRD_PRODUTO: TJvDBComboEdit
            Left = 10
            Top = 67
            Width = 99
            Height = 21
            DataField = 'PRD_PRODUTO'
            DataSource = DMPerda.dsTB_PERDA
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
            TabOrder = 4
            OnButtonClick = dbedtPRD_PRODUTOButtonClick
            OnExit = dbedtPRD_PRODUTOExit
            OnKeyDown = dbedtPRD_PRODUTOKeyDown
          end
          object dbedtPRD_DT_EMISSAO: TJvDBDateEdit
            Left = 427
            Top = 25
            Width = 149
            Height = 21
            DataField = 'PRD_DT_EMISSAO'
            DataSource = DMPerda.dsTB_PERDA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 3
          end
          object dbcbbPRD_TIPO: TJvDBComboBox
            Left = 273
            Top = 25
            Width = 148
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'PRD_TIPO'
            DataSource = DMPerda.dsTB_PERDA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'QUEBRA'
              'USO CONSUMO')
            ParentFont = False
            TabOrder = 2
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'Q'
              'U')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbcbbPRD_STATUS: TJvDBComboBox
            Left = 115
            Top = 25
            Width = 152
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'PRD_STATUS'
            DataSource = DMPerda.dsTB_PERDA
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'ABERTO'
              'CANCELADO'
              'FATURADO')
            ParentFont = False
            TabOrder = 1
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'A'
              'F')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtPRD_QUANTIDADE: TJvDBCalcEdit
            Left = 427
            Top = 67
            Width = 61
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
            DecimalPlacesAlwaysShown = True
            OnExit = dbedtPRD_QUANTIDADEExit
            DataField = 'PRD_QUANTIDADE'
            DataSource = DMPerda.dsTB_PERDA
          end
          object edtDescricaoProduto: TcxTextEdit
            Left = 115
            Top = 68
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 5
            Width = 306
          end
          object pnlInferior: TPanel
            Left = 2
            Top = 98
            Width = 589
            Height = 85
            Align = alBottom
            BevelOuter = bvNone
            Caption = 'pnlInferior'
            TabOrder = 8
            ExplicitLeft = 5
            ExplicitTop = 195
            ExplicitWidth = 986
            object grpObservacao: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 450
              Height = 79
              Align = alClient
              Caption = '| Observa'#231#227'o |'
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
              ExplicitWidth = 719
              object dbmmoPRD_OBSERVACAO: TcxDBMemo
                Left = 5
                Top = 18
                Align = alClient
                DataBinding.DataField = 'PRD_OBSERVACAO'
                DataBinding.DataSource = DMPerda.dsTB_PERDA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                ExplicitWidth = 709
                Height = 56
                Width = 440
              end
            end
            object grpTotais: TGroupBox
              AlignWithMargins = True
              Left = 459
              Top = 3
              Width = 127
              Height = 79
              Align = alRight
              Caption = '| Totais |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ExplicitLeft = 450
              DesignSize = (
                127
                79)
              object lbl8: TLabel
                Left = 11
                Top = 21
                Width = 65
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Valor Perda'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ExplicitLeft = 15
              end
              object dbedtPRD_VALOR_TOTAL: TcxDBCurrencyEdit
                Left = 11
                Top = 37
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'PRD_VALOR_TOTAL'
                DataBinding.DataSource = DMPerda.dsTB_PERDA
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.BorderColor = clWindowFrame
                Style.BorderStyle = ebsFlat
                Style.Color = clCream
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clBlack
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.HotTrack = True
                Style.Shadow = False
                Style.TextColor = clBlue
                Style.IsFontAssigned = True
                TabOrder = 0
                ExplicitLeft = 15
                Width = 107
              end
            end
          end
          object dbedtPRD_VALOR_UNITARIO: TJvDBCalcEdit
            Left = 494
            Top = 67
            Width = 82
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
            DisabledTextColor = clDefault
            DecimalPlacesAlwaysShown = True
            DataField = 'PRD_VALOR_UNITARIO'
            DataSource = DMPerda.dsTB_PERDA
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 576
    Top = 304
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
