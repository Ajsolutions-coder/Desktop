inherited frmManPedidoCompraCusto: TfrmManPedidoCompraCusto
  Caption = 'Manuten'#231#227'o de Custo de Produtos.'
  ClientHeight = 277
  ClientWidth = 494
  ExplicitWidth = 500
  ExplicitHeight = 306
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 231
    Width = 494
    ExplicitTop = 231
    ExplicitWidth = 494
    inherited btnFechar: TBitBtn
      Left = 362
      ExplicitLeft = 362
    end
    inherited btnConfirmar: TBitBtn
      Left = 361
      ExplicitLeft = 361
    end
    inherited btnCancelar: TBitBtn
      Left = 233
      ExplicitLeft = 233
    end
  end
  inherited pnlDados: TPanel
    Width = 494
    Height = 231
    ExplicitWidth = 494
    ExplicitHeight = 231
    inherited pgcManutencao: TPageControl
      Width = 490
      Height = 227
      ExplicitWidth = 490
      ExplicitHeight = 227
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 482
        ExplicitHeight = 199
        inherited pnlDadosPrincipais: TPanel
          Width = 482
          Height = 199
          ExplicitWidth = 482
          ExplicitHeight = 199
          object grpProduto: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 472
            Height = 108
            Align = alTop
            Caption = '| Dados do Produto |'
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
              Left = 132
              Top = 20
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
            object lbl10: TLabel
              Left = 215
              Top = 62
              Width = 63
              Height = 13
              Caption = 'Pre'#231'o Venda '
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
              Left = 10
              Top = 62
              Width = 58
              Height = 13
              Caption = 'Pre'#231'o Custo'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 132
              Top = 62
              Width = 57
              Height = 13
              Caption = 'Markup (%)'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtPRDC_PRODUTO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'PRDC_PRODUTO'
              DataBinding.DataSource = DMPedidoCompra.dsTB_PRODUTO_CUSTO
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
              Width = 116
            end
            object dbedtPRD_DESCRICAO: TcxDBTextEdit
              Left = 132
              Top = 35
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMPedidoCompra.dsLISTA_PRODUTO_CUSTO
              Enabled = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 326
            end
            object dbedtPRD_PRECO_VENDA: TJvDBCalcEdit
              Left = 215
              Top = 78
              Width = 121
              Height = 21
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDC_PRECO_VENDA'
              DataSource = DMPedidoCompra.dsTB_PRODUTO_CUSTO
            end
            object dbedtPRDC_PRECO_CUSTO: TJvDBCalcEdit
              Left = 10
              Top = 78
              Width = 116
              Height = 21
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDC_PRECO_CUSTO'
              DataSource = DMPedidoCompra.dsTB_PRODUTO_CUSTO
            end
            object dbedt2: TJvDBCalcEdit
              Left = 132
              Top = 78
              Width = 77
              Height = 21
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 4
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDC_LUCRO'
              DataSource = DMPedidoCompra.dsTB_PRODUTO_CUSTO
            end
          end
          object grpUnidadePadrao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 119
            Width = 472
            Height = 75
            Align = alClient
            Caption = '| Novos Valores |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object lbl5: TLabel
              Left = 342
              Top = 21
              Width = 105
              Height = 13
              Caption = 'Pre'#231'o Venda Sugerido'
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
              Left = 10
              Top = 21
              Width = 58
              Height = 13
              Caption = 'Pre'#231'o Custo'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 254
              Top = 21
              Width = 57
              Height = 13
              Caption = 'Markup (%)'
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
              Left = 132
              Top = 21
              Width = 73
              Height = 13
              Caption = 'Custo Adicional'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtPRDC_PRECO_VENDA_SUG: TJvDBCalcEdit
              Left = 342
              Top = 37
              Width = 116
              Height = 21
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRDC_PRECO_VENDA_SUGExit
              DataField = 'PRDC_PRECO_VENDA_SUG'
              DataSource = DMPedidoCompra.dsTB_PRODUTO_CUSTO
            end
            object dbedtPRDC_PRECO_CUSTO_NOVO: TJvDBCalcEdit
              Left = 10
              Top = 37
              Width = 116
              Height = 21
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDC_PRECO_CUSTO_NOVO'
              DataSource = DMPedidoCompra.dsTB_PRODUTO_CUSTO
            end
            object dbedtPRDC_LUCRO_NOVO: TJvDBCalcEdit
              Left = 254
              Top = 37
              Width = 82
              Height = 21
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRDC_LUCRO_NOVOExit
              DataField = 'PRDC_LUCRO_NOVO'
              DataSource = DMPedidoCompra.dsTB_PRODUTO_CUSTO
            end
            object dbedtPRDC_CUSTO_ADICIONAL: TJvDBCalcEdit
              Left = 132
              Top = 37
              Width = 116
              Height = 21
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRDC_CUSTO_ADICIONALExit
              DataField = 'PRDC_CUSTO_ADICIONAL'
              DataSource = DMPedidoCompra.dsTB_PRODUTO_CUSTO
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 416
    Top = 32
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
