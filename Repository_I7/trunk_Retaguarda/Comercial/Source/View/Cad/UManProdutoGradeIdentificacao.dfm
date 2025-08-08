inherited frmManProdutoGradeIdentificacao: TfrmManProdutoGradeIdentificacao
  Caption = 'Grade Descri'#231#227'o'
  ClientHeight = 223
  ClientWidth = 580
  ExplicitWidth = 586
  ExplicitHeight = 252
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 177
    Width = 580
    ExplicitTop = 177
    ExplicitWidth = 503
    inherited btnFechar: TBitBtn
      Left = 447
      ExplicitLeft = 370
    end
    inherited btnCancelar: TBitBtn
      Left = 322
      ExplicitLeft = 245
    end
    inherited btnConfirmar: TBitBtn
      Left = 447
      ExplicitLeft = 370
    end
  end
  inherited pnlDados: TPanel
    Width = 580
    Height = 177
    ExplicitWidth = 503
    ExplicitHeight = 177
    inherited pgcManutencao: TPageControl
      Width = 576
      Height = 173
      ExplicitWidth = 499
      ExplicitHeight = 173
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 491
        ExplicitHeight = 145
        inherited pnlDadosPrincipais: TPanel
          Width = 568
          Height = 145
          ExplicitWidth = 491
          ExplicitHeight = 145
          object grpProduto: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 558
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
            ExplicitWidth = 481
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
              Left = 71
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
            object dbedtPRDGI_PRODUTO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'PRDGI_PRODUTO'
              DataBinding.DataSource = DMProduto.dsTB_PROD_QTDE_GRADE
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
              Width = 55
            end
            object dbedtPRD_DESCRICAO: TcxDBTextEdit
              Left = 71
              Top = 36
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
              Enabled = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 477
            end
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 76
            Width = 558
            Height = 65
            Align = alTop
            Caption = '| Grade |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 481
            object Label2: TLabel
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
            object Label3: TLabel
              Left = 71
              Top = 20
              Width = 78
              Height = 13
              Caption = 'Descri'#231#227'o Grade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 223
              Top = 20
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label9: TLabel
              Left = 377
              Top = 20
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
            object lbl3: TLabel
              Left = 452
              Top = 20
              Width = 60
              Height = 13
              Caption = 'Pre'#231'o Venda'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl19: TLabel
              Left = 300
              Top = 20
              Width = 59
              Height = 13
              Caption = 'Dependente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPRDGI_GRADE: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'PRDGI_GRADE'
              DataBinding.DataSource = DMProduto.dsTB_PROD_QTDE_GRADE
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
              Width = 55
            end
            object dbedtPRDGI_QUANTIDADE: TJvDBCalcEdit
              Left = 377
              Top = 36
              Width = 69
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
              TabOrder = 4
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDGI_QUANTIDADE'
              DataSource = DMProduto.dsTB_PROD_QTDE_GRADE
            end
            object dbedtPRDGI_DESCRICAO: TcxDBTextEdit
              Left = 223
              Top = 36
              DataBinding.DataField = 'PRDGI_DESCRICAO'
              DataBinding.DataSource = DMProduto.dsTB_PROD_QTDE_GRADE
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 71
            end
            object dbedtGRA_DESCRICAO: TcxDBTextEdit
              Left = 71
              Top = 36
              DataBinding.DataField = 'GRA_DESCRICAO'
              DataBinding.DataSource = DMProduto.dsLISTA_PRODUTO_GRADE
              Enabled = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 146
            end
            object dbedtPRDGI_PRECO_VENDA: TJvDBCalcEdit
              Left = 452
              Top = 36
              Width = 96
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
              TabOrder = 5
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDGI_PRECO_VENDA'
              DataSource = DMProduto.dsTB_PROD_QTDE_GRADE
            end
            object dbcbbPRDGI_DEPENDENTE: TJvDBComboBox
              Left = 300
              Top = 36
              Width = 71
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PRDGI_DEPENDENTE'
              DataSource = DMProduto.dsTB_PROD_QTDE_GRADE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ItemHeight = 15
              Items.Strings = (
                'NAO'
                'SIM')
              ParentFont = False
              TabOrder = 3
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'N'
                'S')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 176
    Top = 336
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 72
    Top = 344
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 328
    PixelsPerInch = 96
  end
end
