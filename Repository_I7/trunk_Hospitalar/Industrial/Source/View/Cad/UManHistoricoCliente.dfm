inherited FrmManHistoricoCliente: TFrmManHistoricoCliente
  Caption = 'Hist'#243'rico de Clientes'
  ClientHeight = 630
  ClientWidth = 859
  OnClose = FormClose
  ExplicitTop = -96
  ExplicitWidth = 865
  ExplicitHeight = 659
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 584
    Width = 859
    ExplicitTop = 584
    ExplicitWidth = 859
    inherited btnFechar: TBitBtn
      Left = 726
      ExplicitLeft = 726
    end
    inherited btnCancelar: TBitBtn
      Left = 464
      Top = 6
      ExplicitLeft = 464
      ExplicitTop = 6
    end
    inherited btnConfirmar: TBitBtn
      Left = 592
      Top = 6
      ExplicitLeft = 592
      ExplicitTop = 6
    end
  end
  inherited pnlDados: TPanel
    Width = 859
    Height = 584
    ExplicitWidth = 859
    ExplicitHeight = 584
    inherited pgcManutencao: TPageControl
      Width = 855
      Height = 580
      ExplicitWidth = 855
      ExplicitHeight = 580
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 847
        ExplicitHeight = 552
        inherited pnlDadosPrincipais: TPanel
          Width = 847
          Height = 552
          ExplicitWidth = 847
          ExplicitHeight = 552
          object gpbRecebimentos: TGroupBox
            AlignWithMargins = True
            Left = 7
            Top = 75
            Width = 354
            Height = 271
            Caption = '| Recebimentos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label49: TLabel
              Left = 74
              Top = 64
              Width = 42
              Height = 13
              Caption = 'Vencidos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label50: TLabel
              Left = 87
              Top = 38
              Width = 29
              Height = 13
              Caption = 'Pagos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label51: TLabel
              Left = 67
              Top = 90
              Width = 49
              Height = 13
              Caption = 'Em aberto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 298
              Top = 18
              Width = 24
              Height = 13
              Caption = 'Qtde'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 179
              Top = 18
              Width = 24
              Height = 13
              Caption = 'Valor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 83
              Top = 116
              Width = 33
              Height = 13
              Caption = 'Normal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 75
              Top = 142
              Width = 41
              Height = 13
              Caption = 'Previs'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 92
              Top = 168
              Width = 24
              Height = 13
              Caption = 'Total'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 52
              Top = 193
              Width = 64
              Height = 13
              Caption = 'Prorroga'#231#245'es'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 152
              Top = 221
              Width = 116
              Height = 13
              Caption = 'M'#233'dia de dias em atraso'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtRECEBIMENTOS_VENCIDOS: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 60
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'RECEBIMENTOS_VENCIDOS'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 0
              Width = 145
            end
            object dbedtRECEBIMENTOS_BAIXADOS: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 34
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'RECEBIMENTOS_BAIXADOS'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlack
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 1
              Width = 145
            end
            object dbedtRECEBIMENTOS_ABERTOS: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 86
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'RECEBIMENTOS_ABERTOS'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 2
              Width = 145
            end
            object dbedtQTD_REC_BAIXADOS: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 34
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'QTD_REC_BAIXADOS'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 3
              Width = 55
            end
            object dbedtQTD_REC_VENCIDOS: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 60
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'QTD_REC_VENCIDOS'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 4
              Width = 55
            end
            object dbedtQTD_REC_ABERTO: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 86
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'QTD_REC_ABERTO'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 5
              Width = 55
            end
            object dbedtRECEBIMENTO_ABERTO_N: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 112
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'RECEBIMENTO_ABERTO_S'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 6
              Width = 145
            end
            object dbedtQTD_REC_ABERTO_N: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 112
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'QTD_REC_ABERTO_S'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 7
              Width = 55
            end
            object dbedtRECEBIMENTO_ABERTO_S: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 138
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'RECEBIMENTO_ABERTO_N'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 8
              Width = 145
            end
            object dbedtQTD_REC_ABERTO_S: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 138
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'QTD_REC_ABERTO_N'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 9
              Width = 55
            end
            object dbedtVALOR_TOTAL_RECEBIMENTOS: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 164
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'VALOR_TOTAL_RECEBIMENTOS'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 10
              Width = 145
            end
            object dbedtQTR_RECEBIMENTOS: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 164
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'QTR_RECEBIMENTOS'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 11
              Width = 55
            end
            object dbedtVALOR_PROROGADO: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 190
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'VALOR_PROROGADO'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 12
              Width = 145
            end
            object dbedtQTD_REC_PRORROGADO: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 190
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'QTD_REC_PRORROGADO'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 13
              Width = 55
            end
            object cxDBCurrencyEdit14: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 217
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'MEDIA_DIAS'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 14
              Width = 55
            end
          end
          object pnlFiltro: TPanel
            Left = 2
            Top = 2
            Width = 843
            Height = 71
            Margins.Top = 0
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlFiltro'
            ShowCaption = False
            TabOrder = 1
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 5
              Width = 833
              Height = 61
              Align = alClient
              Caption = '| Cliente |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                833
                61)
              object edtCodigoCliente: TJvComboEdit
                Left = 13
                Top = 29
                Width = 118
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
                OnButtonClick = edtCodigoClienteButtonClick
                OnExit = edtCodigoClienteExit
              end
              object edtNomeCliente: TcxTextEdit
                Left = 137
                Top = 29
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                Style.TextColor = clBlack
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBlack
                TabOrder = 1
                Width = 658
              end
            end
          end
          object gpbCompras: TGroupBox
            AlignWithMargins = True
            Left = 367
            Top = 75
            Width = 474
            Height = 271
            Caption = '| Compras |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object Label8: TLabel
              Left = 56
              Top = 64
              Width = 61
              Height = 13
              Caption = 'Maior Fatura'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 44
              Top = 38
              Width = 73
              Height = 13
              Caption = 'Primeira Fatura'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 53
              Top = 90
              Width = 64
              Height = 13
              Caption = #218'ltima Fatura'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 413
              Top = 18
              Width = 24
              Height = 13
              Caption = 'Qtde'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label12: TLabel
              Left = 179
              Top = 18
              Width = 24
              Height = 13
              Caption = 'Valor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label13: TLabel
              Left = 58
              Top = 142
              Width = 59
              Height = 13
              Caption = 'Total Fatura'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 46
              Top = 168
              Width = 71
              Height = 13
              Caption = #218'ltimos 30 dias'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 27
              Top = 221
              Width = 90
              Height = 13
              Caption = 'Valor M'#233'dio Pedido'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 53
              Top = 116
              Width = 64
              Height = 13
              Caption = #218'ltimo Pedido'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label18: TLabel
              Left = 312
              Top = 18
              Width = 23
              Height = 13
              Caption = 'Data'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label32: TLabel
              Left = 28
              Top = 193
              Width = 89
              Height = 13
              Caption = 'Pedidos em aberto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtVALOR_MAIOR_FATURA: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 60
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'VALOR_MAIOR_FATURA'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 0
              Width = 145
            end
            object dbedtVALOR_PRIMEIRA_FATURA: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 34
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'VALOR_PRIMEIRA_FATURA'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 1
              Width = 145
            end
            object dbedtVALOR_ULTIMA_FATURA: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 86
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'VALOR_ULTIMA_FATURA'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 2
              Width = 145
            end
            object dbedtVALOR_TOTAL_FATURA: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 138
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'VALOR_TOTAL_FATURA'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 3
              Width = 145
            end
            object dbedtQTD_TOTAL_FATURA: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 400
              Top = 138
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'QTD_TOTAL_FATURA'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 4
              Width = 55
            end
            object dbedtTOTAL_ULTIMO_MES: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 164
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'TOTAL_ULTIMO_MES'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 5
              Width = 145
            end
            object cxDBCurrencyEdit24: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 400
              Top = 164
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'QTD_ULTIMO_MES'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 6
              Width = 55
            end
            object dbedtVALOR_MEDIO: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 217
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'VALOR_MEDIO'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 7
              Width = 145
            end
            object dbedtTOTAL_ULTIMO_PEDIDO: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 112
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'TOTAL_ULTIMO_PEDIDO'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 8
              Width = 145
            end
            object dbedtDT_MAIOR_FATURA: TcxDBDateEdit
              Left = 274
              Top = 60
              DataBinding.DataField = 'DT_MAIOR_FATURA'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlue
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.Shadow = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 9
              Width = 111
            end
            object dbedtDT_ULTIMA_FATURA: TcxDBDateEdit
              Left = 274
              Top = 86
              DataBinding.DataField = 'DT_ULTIMA_FATURA'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlue
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 10
              Width = 111
            end
            object dbedtDT_ULTIMO_PEDIDO: TcxDBDateEdit
              Left = 274
              Top = 112
              DataBinding.DataField = 'DT_ULTIMO_PEDIDO'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlue
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 11
              Width = 111
            end
            object dbedtDT_PRIMEIRA_FATURA: TcxDBDateEdit
              Left = 274
              Top = 34
              DataBinding.DataField = 'DT_PRIMEIRA_FATURA'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlue
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.Shadow = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 12
              Width = 111
            end
            object dbedtVALOR_PEDIDO: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 190
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'VALOR_PEDIDO'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 13
              Width = 145
            end
            object dbedtQTD_PEDIDO: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 400
              Top = 190
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'QTD_PEDIDO'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 14
              Width = 55
            end
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 7
            Top = 352
            Width = 354
            Height = 193
            Caption = '| Cheques |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object Label17: TLabel
              Left = 64
              Top = 63
              Width = 52
              Height = 13
              Caption = 'Devolvidos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label19: TLabel
              Left = 57
              Top = 37
              Width = 59
              Height = 13
              Caption = 'Prorrogados'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label20: TLabel
              Left = 73
              Top = 89
              Width = 43
              Height = 13
              Caption = 'Baixados'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label21: TLabel
              Left = 298
              Top = 18
              Width = 24
              Height = 13
              Caption = 'Qtde'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label22: TLabel
              Left = 179
              Top = 18
              Width = 24
              Height = 13
              Caption = 'Valor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label23: TLabel
              Left = 61
              Top = 115
              Width = 55
              Height = 13
              Caption = 'A depositar'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label24: TLabel
              Left = 92
              Top = 141
              Width = 24
              Height = 13
              Caption = 'Total'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCHR_DEV_VALOR: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 60
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'CHR_DEV_VALOR'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 0
              Width = 145
            end
            object dbedtCHR_PRORROGADO_VALOR: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 34
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'CHR_PRORROGADO_VALOR'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 1
              Width = 145
            end
            object dbedtCHR_BX_VALOR: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 86
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'CHR_BX_VALOR'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 2
              Width = 145
            end
            object dbedtCHR_PRORROGADO_QTDE: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 34
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'CHR_PRORROGADO_QTDE'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 3
              Width = 55
            end
            object dbedtCHR_DEV_QTDE: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 60
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'CHR_DEV_QTDE'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 4
              Width = 55
            end
            object dbedtCHR_BX_QTDE: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 86
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'CHR_BX_QTDE'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 5
              Width = 55
            end
            object dbedtCHR_ABERTO_VALOR: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 112
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'CHR_ABERTO_VALOR'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 6
              Width = 145
            end
            object dbedtCHR_ABERTO_QTDE: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 112
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'CHR_ABERTO_QTDE'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 7
              Width = 55
            end
            object dbedtCHR_TOTAL_VALOR: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 123
              Top = 138
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'CHR_TOTAL_VALOR'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 8
              Width = 145
            end
            object dbedtCHR_TOTAL_QTDE: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 282
              Top = 138
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'CHR_TOTAL_QTDE'
              DataBinding.DataSource = DMHistoricoCliente.dsHistorico
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '0'
              Properties.EditFormat = '0'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 9
              Width = 55
            end
          end
          object GroupBox2: TGroupBox
            AlignWithMargins = True
            Left = 367
            Top = 352
            Width = 473
            Height = 193
            Caption = '| Limite de Cr'#233'dito  (Todas as Empresas) |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
            object cxgrdLimiteCredito: TcxGrid
              Left = 2
              Top = 15
              Width = 469
              Height = 176
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              ExplicitTop = 0
              ExplicitWidth = 707
              ExplicitHeight = 406
              object cxgrdbtblvwLimiteCredito: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DMHistoricoCliente.dsLISTA_CLIENTE_LIMITE
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'CLIL_EMPRESA'
                    Column = cxgrdbtblvwLimiteCreditoCLIL_EMPRESA
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'CLIL_LIMITE_CREDITO'
                    Column = cxgrdbtblvwLimiteCreditoCLIL_LIMITE_CREDITO
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'LIMITE_DISPONIVEL'
                    Column = cxgrdbtblvwLimiteCreditoLIMITE_DISPONIVEL
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'LIMITE_UTILIZADO'
                    Column = cxgrdbtblvwLimiteCreditoLIMITE_UTILIZADO
                  end>
                DataController.Summary.SummaryGroups = <>
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.HideSelection = True
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdbtblvwLimiteCreditoCLIL_EMPRESA: TcxGridDBColumn
                  DataBinding.FieldName = 'CLIL_EMPRESA'
                  Width = 62
                end
                object cxgrdbtblvwLimiteCreditoEMP_FANTASIA: TcxGridDBColumn
                  DataBinding.FieldName = 'EMP_FANTASIA'
                  Width = 147
                end
                object cxgrdbtblvwLimiteCreditoCLIL_LIMITE_CREDITO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLIL_LIMITE_CREDITO'
                  Styles.Content = cxstylCor3
                  Width = 116
                end
                object cxgrdbtblvwLimiteCreditoLIMITE_UTILIZADO: TcxGridDBColumn
                  DataBinding.FieldName = 'LIMITE_UTILIZADO'
                  Styles.Content = cxstylCor3
                  Width = 106
                end
                object cxgrdbtblvwLimiteCreditoLIMITE_DISPONIVEL: TcxGridDBColumn
                  DataBinding.FieldName = 'LIMITE_DISPONIVEL'
                  Styles.Content = cxstylCor3
                  Width = 111
                end
              end
              object cxGridLevel8: TcxGridLevel
                GridView = cxgrdbtblvwLimiteCredito
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 544
    Top = 56
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 632
    Top = 56
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 712
    Top = 56
    PixelsPerInch = 96
  end
end
