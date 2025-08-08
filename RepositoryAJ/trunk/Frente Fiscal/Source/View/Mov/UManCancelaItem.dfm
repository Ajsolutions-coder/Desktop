inherited frmManCancelaItem: TfrmManCancelaItem
  Caption = 'Manuten'#231#227'o Cupom Fiscal - Cancelamento de Item'
  ClientHeight = 525
  ClientWidth = 1078
  OnClose = FormClose
  ExplicitWidth = 1084
  ExplicitHeight = 554
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 470
    Width = 1078
    Height = 55
    ExplicitTop = 470
    ExplicitWidth = 1078
    ExplicitHeight = 55
    object lblMenuFiscal: TLabel [0]
      Left = 12
      Top = 19
      Width = 144
      Height = 16
      Caption = '[Ctrl+F12]: Menu Fiscal'
      Color = clBtnFace
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
    end
    inherited btnFechar: TBitBtn
      Left = 945
      Top = 66
      Enabled = False
      Visible = False
      ExplicitLeft = 945
      ExplicitTop = 66
    end
    inherited btnCancelar: TBitBtn
      Left = 832
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 832
      ExplicitTop = 2
      ExplicitHeight = 51
    end
    inherited btnConfirmar: TBitBtn
      Left = 954
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 954
      ExplicitTop = 2
      ExplicitHeight = 51
    end
  end
  inherited pnlDados: TPanel
    Width = 1078
    Height = 470
    ExplicitWidth = 1078
    ExplicitHeight = 470
    inherited pgcManutencao: TPageControl
      Width = 1074
      Height = 466
      Font.Height = -16
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 1074
      ExplicitHeight = 466
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Digite o C'#243'digo do Produto'
        Font.Height = -16
        Font.Style = [fsBold]
        ParentFont = False
        ExplicitLeft = 4
        ExplicitTop = 30
        ExplicitWidth = 1066
        ExplicitHeight = 432
        inherited pnlDadosPrincipais: TPanel
          Width = 1066
          Height = 432
          ExplicitWidth = 1066
          ExplicitHeight = 432
          object pnlFiltro: TPanel
            Left = 2
            Top = 2
            Width = 1062
            Height = 51
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            TabOrder = 0
            object edtFiltro: TcxTextEdit
              AlignWithMargins = True
              Left = 5
              Top = 5
              Align = alClient
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.OnChange = edtFiltroPropertiesChange
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -21
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 1052
            end
          end
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 53
            Width = 1062
            Height = 377
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataSource = DMCupomFiscal.dsLISTA_CUPOM_ITENS
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'NCM_CODIGO'
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdCadastroDBTableView1CFII_SEQUENCIAL: TcxGridDBColumn
                Caption = 'Seq.'
                DataBinding.FieldName = 'CFII_SEQUENCIAL'
                Width = 45
              end
              object cxgrdCadastroDBTableView1CFII_PRODUTO: TcxGridDBColumn
                Caption = 'C'#243'digo Digitado'
                DataBinding.FieldName = 'CFII_PRODUTO_DIGITADO'
                Width = 131
              end
              object cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                Caption = 'Descri'#231'ao'
                DataBinding.FieldName = 'PRD_DESCRICAO'
                Width = 478
              end
              object cxgrdCadastroDBTableView1CFII_UNIDADE: TcxGridDBColumn
                Caption = 'Unid.'
                DataBinding.FieldName = 'CFII_UNIDADE'
                Width = 55
              end
              object cxgrdCadastroDBTableView1CFII_QUANTIDADE: TcxGridDBColumn
                Caption = 'Quantidade'
                DataBinding.FieldName = 'CFII_QUANTIDADE'
                Width = 107
              end
              object cxgrdCadastroDBTableView1CFII_VALOR_UNITARIO: TcxGridDBColumn
                Caption = 'Pre'#231'o Venda'
                DataBinding.FieldName = 'CFII_VALOR_UNITARIO'
                Width = 107
              end
              object cxgrdCadastroDBTableView1CFII_VALOR_TOTAL: TcxGridDBColumn
                Caption = 'Valor Item'
                DataBinding.FieldName = 'CFII_VALOR_TOTAL'
                Width = 107
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdCadastroDBTableView1
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 530
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 578
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 549
    PixelsPerInch = 96
  end
end
