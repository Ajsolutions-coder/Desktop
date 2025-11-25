inherited FrmManProdutoPromocao: TFrmManProdutoPromocao
  Caption = 'Promo'#231#227'o por Qtde'
  ClientHeight = 227
  ClientWidth = 421
  ExplicitWidth = 427
  ExplicitHeight = 256
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 181
    Width = 421
    ExplicitTop = 181
    ExplicitWidth = 421
    inherited btnFechar: TBitBtn
      Left = 289
      ExplicitLeft = 289
    end
    inherited btnCancelar: TBitBtn
      Left = 160
      ExplicitLeft = 160
    end
    inherited btnConfirmar: TBitBtn
      Left = 288
      ExplicitLeft = 288
    end
  end
  inherited pnlDados: TPanel
    Width = 421
    Height = 181
    ExplicitWidth = 421
    ExplicitHeight = 181
    inherited pgcManutencao: TPageControl
      Width = 417
      Height = 177
      ExplicitWidth = 417
      ExplicitHeight = 177
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 409
        ExplicitHeight = 149
        inherited pnlDadosPrincipais: TPanel
          Width = 409
          Height = 149
          ExplicitWidth = 409
          ExplicitHeight = 149
          object grpProduto: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 399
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
              Left = 111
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
            object dbedtPRDG_PRODUTO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'PRDM_PRODUTO'
              DataBinding.DataSource = DMPromocao.dsTB_PRODUTO_PROMOCAO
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
              Top = 36
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMPromocao.dsTB_PRODUTO_PROMOCAO
              Enabled = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 278
            end
          end
          object grpPromocao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 76
            Width = 399
            Height = 68
            Align = alClient
            Caption = '| Dados Promo'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object Label9: TLabel
              Left = 266
              Top = 20
              Width = 77
              Height = 13
              Caption = 'Pre'#231'o Promo'#231#227'o'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl23: TLabel
              Left = 10
              Top = 20
              Width = 54
              Height = 13
              Caption = 'Qtde Inicial'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label1: TLabel
              Left = 138
              Top = 20
              Width = 49
              Height = 13
              Caption = 'Qtde Final'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtPRDM_VALOR_PROM: TJvDBCalcEdit
              Left = 266
              Top = 36
              Width = 123
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDM_VALOR_PROM'
              DataSource = DMPromocao.dsTB_PRODUTO_PROMOCAO
            end
            object dbedtPRDM_QTDE_INI: TJvDBCalcEdit
              Left = 10
              Top = 36
              Width = 122
              Height = 21
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDM_QTDE_INI'
              DataSource = DMPromocao.dsTB_PRODUTO_PROMOCAO
            end
            object dbedtPRDM_QTDE_FIM: TJvDBCalcEdit
              Left = 138
              Top = 36
              Width = 122
              Height = 21
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDM_QTDE_FIM'
              DataSource = DMPromocao.dsTB_PRODUTO_PROMOCAO
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 216
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
