inherited FrmManPedidoVendaItem: TFrmManPedidoVendaItem
  Caption = 'Manuten'#231#227'o de Item de Pedido Venda '
  ClientHeight = 212
  ClientWidth = 634
  ExplicitWidth = 640
  ExplicitHeight = 241
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 152
    Width = 634
    ExplicitTop = 152
    ExplicitWidth = 634
    object lblExcedente: TLabel [0]
      Left = 5
      Top = 3
      Width = 351
      Height = 19
      AutoSize = False
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      Visible = False
    end
    object lblDesconto: TLabel [1]
      Left = 5
      Top = 23
      Width = 351
      Height = 19
      AutoSize = False
      Color = clBtnFace
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      Visible = False
    end
    inherited btnCancelar: TcxButton
      Left = 329
      LookAndFeel.SkinName = ''
      ExplicitLeft = 329
    end
    inherited btnConfirmar: TcxButton
      Left = 430
      LookAndFeel.SkinName = ''
      ExplicitLeft = 430
    end
    inherited btnFechar: TcxButton
      Left = 531
      LookAndFeel.SkinName = ''
      ExplicitLeft = 531
    end
  end
  inherited pnlDados: TPanel
    Width = 634
    Height = 152
    ExplicitWidth = 634
    ExplicitHeight = 152
    inherited pgcManutencao: TPageControl
      Width = 630
      Height = 148
      ExplicitWidth = 630
      ExplicitHeight = 148
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 622
        ExplicitHeight = 120
        inherited pnlDadosPrincipais: TPanel
          Width = 622
          Height = 120
          ExplicitWidth = 622
          ExplicitHeight = 120
          object grpItem: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 612
            Height = 110
            Align = alTop
            Caption = '| Dados Item Pedido de Venda |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 10
              Top = 21
              Width = 49
              Height = 13
              Caption = 'Sequ'#234'ncia'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 79
              Top = 21
              Width = 65
              Height = 13
              Caption = 'Procedimento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 10
              Top = 64
              Width = 114
              Height = 13
              Caption = 'Descri'#231#227'o Procedimento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 270
              Top = 21
              Width = 56
              Height = 13
              Caption = 'Quantidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 371
              Top = 23
              Width = 64
              Height = 13
              Caption = 'Valor Unit'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl61: TLabel
              Left = 472
              Top = 23
              Width = 51
              Height = 13
              Caption = 'Valor Total'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPEVI_SEQUENCIA: TcxDBTextEdit
              Left = 10
              Top = 37
              DataBinding.DataField = 'PEVI_SEQUENCIA'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              Enabled = False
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
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 63
            end
            object dbedtPEVI_PROCEDIMENTO: TJvDBComboEdit
              Left = 79
              Top = 37
              Width = 143
              Height = 21
              DataField = 'PEVI_PROCEDIMENTO'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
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
              OnButtonClick = dbedtPEVI_PROCEDIMENTOButtonClick
              OnExit = dbedtPEVI_PROCEDIMENTOExit
              OnKeyDown = dbedtPEVI_PROCEDIMENTOKeyDown
            end
            object edtDescricaoProduto: TcxTextEdit
              Left = 10
              Top = 80
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 591
            end
            object dbedtPEVI_QUANTIDADE: TJvDBCalcEdit
              Left = 270
              Top = 37
              Width = 95
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 3
              DisplayFormat = ',0.000'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPEVI_QUANTIDADEExit
              DataField = 'PEVI_QUANTIDADE'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
            end
            object dbedtPEVI_VALOR_UNITARIO: TJvDBCalcEdit
              Left = 371
              Top = 39
              Width = 95
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 4
              DisplayFormat = ',0.0000'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 4
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPEVI_VALOR_UNITARIOExit
              DataField = 'PEVI_VALOR_UNITARIO'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
            end
            object btnTipoGuia: TcxButton
              Left = 223
              Top = 35
              Width = 41
              Height = 25
              DropDownMenu = pmProcedimento
              Kind = cxbkOfficeDropDown
              OptionsImage.ImageIndex = 38
              OptionsImage.Images = DMBase.ilImagens
              TabOrder = 6
              TabStop = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dbedtPEVI_VALOR_TOTAL: TJvDBCalcEdit
              Left = 472
              Top = 39
              Width = 129
              Height = 21
              DecimalPlaceRound = True
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 5
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPEVI_VALOR_UNITARIOExit
              DataField = 'PEVI_VALOR_TOTAL'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 424
    Top = 536
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 824
    Top = 504
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 480
    Top = 552
    PixelsPerInch = 96
  end
  object pmProcedimento: TPopupMenu
    Images = DMBase.ilImagens
    MenuAnimation = [maBottomToTop]
    Left = 208
    Top = 160
    object mniNovoPlano: TMenuItem
      Caption = 'Novo'
      ImageIndex = 38
      OnClick = mniNovoPlanoClick
    end
    object mniEditarPlano: TMenuItem
      Caption = 'Editar'
      ImageIndex = 23
      OnClick = mniEditarPlanoClick
    end
  end
end
