inherited FrmManProdutoPromocao: TFrmManProdutoPromocao
  Caption = 'Promo'#231#227'o por Qtde'
  ClientHeight = 238
  ClientWidth = 421
  ExplicitWidth = 427
  ExplicitHeight = 267
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 178
    Width = 421
    ExplicitTop = 167
    ExplicitWidth = 421
    inherited btnCancelar: TcxButton
      Left = 116
      LookAndFeel.SkinName = ''
      ExplicitLeft = 116
    end
    inherited btnConfirmar: TcxButton
      Left = 217
      LookAndFeel.SkinName = ''
      ExplicitLeft = 217
    end
    inherited btnFechar: TcxButton
      Left = 318
      LookAndFeel.SkinName = ''
      ExplicitLeft = 318
    end
  end
  inherited pnlDados: TPanel
    Width = 421
    Height = 178
    ExplicitWidth = 421
    ExplicitHeight = 167
    inherited pgcManutencao: TPageControl
      Width = 417
      Height = 174
      ExplicitWidth = 417
      ExplicitHeight = 163
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 409
        ExplicitHeight = 135
        inherited pnlDadosPrincipais: TPanel
          Width = 409
          Height = 146
          ExplicitWidth = 409
          ExplicitHeight = 135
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
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO_PROMOCAO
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
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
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
            Height = 65
            Align = alClient
            Caption = '| Dados Promo'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitHeight = 54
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
              DataSource = DMProduto.dsTB_PRODUTO_PROMOCAO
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
              DataSource = DMProduto.dsTB_PRODUTO_PROMOCAO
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
              DataSource = DMProduto.dsTB_PRODUTO_PROMOCAO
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
