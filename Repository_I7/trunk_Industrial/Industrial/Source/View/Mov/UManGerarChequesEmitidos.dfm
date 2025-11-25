inherited FrmManGerarChequesEmitidos: TFrmManGerarChequesEmitidos
  Caption = 'Gerar Cheques Emitidos'
  ClientHeight = 500
  ClientWidth = 654
  OnClose = FormClose
  ExplicitWidth = 660
  ExplicitHeight = 529
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 454
    Width = 654
    ExplicitTop = 454
    ExplicitWidth = 654
    inherited btnFechar: TBitBtn
      Left = 521
      ExplicitLeft = 521
    end
    inherited btnCancelar: TBitBtn
      Left = 396
      ExplicitLeft = 396
    end
    inherited btnConfirmar: TBitBtn
      Left = 521
      ExplicitLeft = 521
    end
  end
  inherited pnlDados: TPanel
    Width = 654
    Height = 454
    ExplicitWidth = 654
    ExplicitHeight = 454
    inherited pgcManutencao: TPageControl
      Width = 650
      Height = 450
      ExplicitWidth = 650
      ExplicitHeight = 450
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 642
        ExplicitHeight = 422
        inherited pnlDadosPrincipais: TPanel
          Width = 642
          Height = 422
          ExplicitWidth = 642
          ExplicitHeight = 422
          object pnlGerarParcela: TPanel
            Left = 2
            Top = 179
            Width = 165
            Height = 241
            Align = alLeft
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlGerarParcela'
            ShowCaption = False
            TabOrder = 2
            object Label1: TLabel
              Left = 10
              Top = 5
              Width = 64
              Height = 13
              Caption = 'Valor '#224' Pagar'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblCheques: TLabel
              Left = 10
              Top = 89
              Width = 69
              Height = 13
              Caption = 'Valor Cheques'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 10
              Top = 131
              Width = 85
              Height = 13
              Caption = 'Data Base Vencto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 10
              Top = 47
              Width = 26
              Height = 13
              Caption = 'Fator'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 111
              Top = 131
              Width = 20
              Height = 13
              Caption = 'Dias'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnGerarCheques: TBitBtn
              AlignWithMargins = True
              Left = 5
              Top = 202
              Width = 155
              Height = 34
              Align = alBottom
              Caption = 'Gerar  [F2]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                F2010000424DF201000000000000760000002800000024000000130000000100
                0400000000007C01000000000000000000001000000000000000000000000000
                80000080000000808000800000008000800080800000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333334433333
                3333333333388F3333333333000033334224333333333333338338F333333333
                0000333422224333333333333833338F33333333000033422222243333333333
                83333338F3333333000034222A22224333333338F33F33338F33333300003222
                A2A2224333333338F383F3338F33333300003A2A222A222433333338F8333F33
                38F33333000034A22222A22243333338833333F3338F333300004222A2222A22
                2433338F338F333F3338F3330000222A3A2224A22243338F3838F338F3338F33
                0000A2A333A2224A2224338F83338F338F3338F300003A33333A2224A2224338
                333338F338F3338F000033333333A2224A2243333333338F338F338F00003333
                33333A2224A2233333333338F338F83300003333333333A2224A333333333333
                8F338F33000033333333333A222433333333333338F338F30000333333333333
                A224333333333333338F38F300003333333333333A223333333333333338F8F3
                000033333333333333A3333333333333333383330000}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 0
              TabOrder = 5
              OnClick = btnGerarChequesClick
            end
            object edtValorTotal: TJvCalcEdit
              Left = 10
              Top = 21
              Width = 147
              Height = 21
              DisplayFormat = ',0.00'
              TabOrder = 0
              DecimalPlacesAlwaysShown = True
            end
            object cbbFator: TJvComboBox
              Left = 10
              Top = 63
              Width = 147
              Height = 21
              Style = csOwnerDrawVariable
              CharCase = ecUpperCase
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              ParentFont = False
              TabOrder = 1
              Text = 'POR VALOR'
              OnChange = cbbFatorChange
              Items.Strings = (
                'POR VALOR'
                'QTDE CHEQUES')
              ItemIndex = 0
            end
            object edtDias: TJvCalcEdit
              Left = 111
              Top = 147
              Width = 46
              Height = 21
              DecimalPlaces = 0
              DisplayFormat = ',0'
              TabOrder = 4
              DecimalPlacesAlwaysShown = True
            end
            object edtValor: TJvCalcEdit
              Left = 10
              Top = 105
              Width = 146
              Height = 21
              DisplayFormat = ',0.00'
              TabOrder = 2
              DecimalPlacesAlwaysShown = True
            end
            object edtDataBase: TJvDateEdit
              Left = 10
              Top = 147
              Width = 95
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
            object chkSistema: TcxCheckBox
              Left = 10
              Top = 175
              Caption = 'Sistema'
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              State = cbsChecked
              Style.TextColor = clNavy
              TabOrder = 6
              Width = 146
            end
          end
          object pnlTopo: TPanel
            Left = 2
            Top = 2
            Width = 638
            Height = 53
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlTopo'
            ShowCaption = False
            TabOrder = 0
            object Label5: TLabel
              Left = 119
              Top = 5
              Width = 38
              Height = 13
              Caption = 'Ag'#234'ncia'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 10
              Top = 5
              Width = 29
              Height = 13
              Caption = 'Conta'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 215
              Top = 5
              Width = 29
              Height = 13
              Caption = 'Banco'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label19: TLabel
              Left = 270
              Top = 5
              Width = 59
              Height = 13
              Caption = 'Nome Banco'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 535
              Top = 5
              Width = 78
              Height = 13
              Caption = 'Pr'#243'ximo N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtBanco: TcxTextEdit
              Left = 215
              Top = 21
              Enabled = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 49
            end
            object edtAgencia: TcxTextEdit
              Left = 119
              Top = 21
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBackground
              TabOrder = 1
              Width = 90
            end
            object edtConta: TJvComboEdit
              Left = 10
              Top = 21
              Width = 103
              Height = 21
              Alignment = taCenter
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
              Text = ''
              OnButtonClick = edtContaButtonClick
              OnExit = edtContaExit
              OnKeyDown = edtContaKeyDown
            end
            object edtNomeBanco: TcxTextEdit
              Left = 270
              Top = 21
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBackground
              TabOrder = 3
              Width = 259
            end
            object edtNumeroCheque: TcxTextEdit
              Left = 535
              Top = 21
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBackground
              TabOrder = 4
              OnKeyPress = edtNumeroChequeKeyPress
              Width = 94
            end
          end
          object pnlClient: TPanel
            Left = 167
            Top = 179
            Width = 473
            Height = 241
            Align = alClient
            BevelOuter = bvNone
            Caption = 'pnlClient'
            ShowCaption = False
            TabOrder = 3
            object cxgrdCheques: TcxGrid
              Left = 0
              Top = 0
              Width = 473
              Height = 241
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvw1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DMChequeEmitido.dsCHEQUES
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'CHQ_NUMERO'
                    Column = cxgrdbtblvw1CHQ_NUMERO
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'CHQ_VALOR'
                    Column = cxgrdbtblvw1CHQ_VALOR
                  end>
                DataController.Summary.SummaryGroups = <>
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Inserting = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdbtblvw1CHQ_NUMERO: TcxGridDBColumn
                  DataBinding.FieldName = 'CHQ_NUMERO'
                end
                object cxgrdbtblvw1CHQ_VALOR: TcxGridDBColumn
                  DataBinding.FieldName = 'CHQ_VALOR'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                  Width = 100
                end
                object cxgrdbtblvw1CHQ_DT_VENCTO: TcxGridDBColumn
                  DataBinding.FieldName = 'CHQ_DT_VENCTO'
                  Width = 96
                end
                object cxgrdbtblvw1CHQ_SISTEMA: TcxGridDBColumn
                  DataBinding.FieldName = 'CHQ_SISTEMA'
                  PropertiesClassName = 'TcxCheckBoxProperties'
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Width = 57
                end
              end
              object cxgrdlvl1: TcxGridLevel
                GridView = cxgrdbtblvw1
              end
            end
          end
          object pnlNominal: TPanel
            Left = 2
            Top = 55
            Width = 638
            Height = 124
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlNominal'
            ShowCaption = False
            TabOrder = 1
            object Label8: TLabel
              Left = 10
              Top = 6
              Width = 37
              Height = 13
              Caption = 'Nominal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 10
              Top = 48
              Width = 58
              Height = 13
              Caption = 'Observa'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtNominal: TcxTextEdit
              Left = 10
              Top = 21
              ParentFont = False
              Properties.AutoSelect = False
              Properties.CharCase = ecUpperCase
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 619
            end
            object mmoObservacao: TcxMemo
              AlignWithMargins = True
              Left = 10
              Top = 64
              Margins.Left = 8
              Margins.Right = 7
              Align = alBottom
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              Height = 55
              Width = 619
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 16
    Top = 464
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 16
    Top = 472
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 24
    Top = 464
    PixelsPerInch = 96
  end
end
