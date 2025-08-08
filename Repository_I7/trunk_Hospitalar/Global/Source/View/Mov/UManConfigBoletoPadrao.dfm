inherited frmManConfigBoletoPadrao: TfrmManConfigBoletoPadrao
  Caption = 'Configura'#231#227'o de Boleto Banc'#225'rio'
  ClientHeight = 471
  ClientWidth = 1032
  ExplicitWidth = 1038
  ExplicitHeight = 500
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 411
    Width = 1032
    ExplicitTop = 411
    ExplicitWidth = 1032
    inherited btnCancelar: TcxButton
      Left = 727
      LookAndFeel.SkinName = ''
      ExplicitLeft = 727
    end
    inherited btnConfirmar: TcxButton
      Left = 828
      LookAndFeel.SkinName = ''
      ExplicitLeft = 828
    end
    inherited btnFechar: TcxButton
      Left = 929
      LookAndFeel.SkinName = ''
      ExplicitLeft = 929
    end
  end
  inherited pnlDados: TPanel
    Width = 1032
    Height = 411
    ExplicitWidth = 1032
    ExplicitHeight = 411
    inherited pgcManutencao: TPageControl
      Width = 1028
      Height = 407
      ExplicitWidth = 1028
      ExplicitHeight = 407
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Escolha a conta padr'#227'o'
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1020
        ExplicitHeight = 379
        inherited pnlDadosPrincipais: TPanel
          Width = 1020
          Height = 379
          ExplicitWidth = 1020
          ExplicitHeight = 379
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 2
            Width = 1016
            Height = 375
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataSource = DMBoleto.dsLISTA_BOLETO_CONF
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnsQuickCustomization = True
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
              Styles.Selection = cxstylCorSel
              object cxgrdCadastroDBTableView1BOLC_PADRAO: TcxGridDBColumn
                DataBinding.FieldName = 'BOLC_PADRAO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 51
              end
              object cxgrdCadastroDBTableView1BOLC_ID: TcxGridDBColumn
                DataBinding.FieldName = 'BOLC_ID'
                Width = 55
              end
              object cxgrdCadastroDBTableView1BOLC_CEDENTE_CONVENIO: TcxGridDBColumn
                DataBinding.FieldName = 'BOLC_CEDENTE_CONVENIO'
                Width = 85
              end
              object cxgrdCadastroDBTableView1BOLC_CARTEIRA: TcxGridDBColumn
                DataBinding.FieldName = 'BOLC_CARTEIRA'
                Width = 51
              end
              object cxgrdCadastroDBTableView1AGENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'AGENCIA'
                Width = 67
              end
              object cxgrdCadastroDBTableView1CONTA: TcxGridDBColumn
                DataBinding.FieldName = 'CONTA'
                Width = 74
              end
              object cxgrdCadastroDBTableView1BOLC_BANCO: TcxGridDBColumn
                DataBinding.FieldName = 'BOLC_BANCO'
                Width = 50
              end
              object cxgrdCadastroDBTableView1BOLC_BANCO_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'BOLC_BANCO_NOME'
                Width = 229
              end
              object cxgrdCadastroDBTableView1BOLC_CEDENTE_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'BOLC_CEDENTE_NOME'
                Width = 213
              end
              object cxgrdCadastroDBTableView1BOLC_CEDENTE_CNPJ_CPF: TcxGridDBColumn
                DataBinding.FieldName = 'BOLC_CEDENTE_CNPJ_CPF'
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
    Left = 208
    Top = 456
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 112
    Top = 440
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 432
    PixelsPerInch = 96
  end
end
