inherited FrmManImpressoesTela: TFrmManImpressoesTela
  Caption = 'Escolher Impress'#227'o'
  ClientWidth = 707
  ExplicitWidth = 721
  TextHeight = 13
  inherited pnlControles: TPanel
    Width = 707
    ExplicitTop = 379
    ExplicitWidth = 705
    inherited btnCancelar: TcxButton
      Left = 402
      LookAndFeel.SkinName = ''
      ExplicitLeft = 400
    end
    inherited btnConfirmar: TcxButton
      Left = 503
      LookAndFeel.SkinName = ''
      ExplicitLeft = 501
    end
    inherited btnFechar: TcxButton
      Left = 604
      LookAndFeel.SkinName = ''
      ExplicitLeft = 602
    end
  end
  inherited pnlDados: TPanel
    Width = 707
    ExplicitWidth = 705
    ExplicitHeight = 379
    inherited pgcManutencao: TPageControl
      Width = 703
      ExplicitWidth = 701
      ExplicitHeight = 375
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 695
        inherited pnlDadosPrincipais: TPanel
          Width = 695
          Height = 351
          ExplicitWidth = 693
          ExplicitHeight = 347
          object cxgrdCadastro: TcxGrid
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 685
            Height = 347
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            LookAndFeel.NativeStyle = True
            ExplicitWidth = 683
            ExplicitHeight = 343
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FindPanel.InfoText = 'Pesquisa R'#225'pida'
              FindPanel.Position = fppBottom
              FindPanel.ShowClearButton = False
              FindPanel.ShowCloseButton = False
              FindPanel.ShowFindButton = False
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMImpressoes.dsPESQUISA_IMPRESSAO
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.NoDataToDisplayInfoText = 'N'#227'o existem dados a serem exibidos.'
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Preview.Visible = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdCadastroDBTableView1IMP_ID: TcxGridDBColumn
                DataBinding.FieldName = 'IMP_ID'
                Visible = False
              end
              object cxgrdCadastroDBTableView1IMP_DESCRICAO_TELA: TcxGridDBColumn
                DataBinding.FieldName = 'IMP_DESCRICAO_TELA'
                Visible = False
                Width = 178
              end
              object cxgrdCadastroDBTableView1IMP_ARQUIVO: TcxGridDBColumn
                DataBinding.FieldName = 'IMP_ARQUIVO'
                Width = 71
              end
              object cxgrdCadastroDBTableView1REL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'REL_NOME'
                Width = 437
              end
              object cxgrdCadastroDBTableView1IMP_PRINCIPAL: TcxGridDBColumn
                DataBinding.FieldName = 'IMP_PRINCIPAL'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 55
              end
              object cxgrdCadastroDBTableView1IMP_TODOS: TcxGridDBColumn
                DataBinding.FieldName = 'IMP_TODOS'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 56
              end
              object cxgrdCadastroDBTableView1TIPO_IMPRESSAO: TcxGridDBColumn
                DataBinding.FieldName = 'TIPO_IMPRESSAO'
                Visible = False
                Width = 32
              end
              object cxgrdCadastroDBTableView1REL_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'REL_DESCRICAO'
                Visible = False
                Width = 181
              end
              object cxgrdCadastroDBTableView1NOME_PASTA: TcxGridDBColumn
                DataBinding.FieldName = 'NOME_PASTA'
                Visible = False
                Width = 112
              end
              object cxgrdCadastroDBTableView1IMP_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'IMP_USUARIO'
                Visible = False
              end
              object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Visible = False
                Width = 154
              end
              object cxgrdCadastroDBTableView1IMP_USUARIO_ADM: TcxGridDBColumn
                DataBinding.FieldName = 'IMP_USUARIO_ADM'
                Visible = False
                Width = 83
              end
              object cxgrdCadastroDBTableView1USU_NOME_ADM: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME_ADM'
                Visible = False
                Width = 100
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
    Left = 8
    Top = 408
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 16
    Top = 416
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 416
    PixelsPerInch = 96
  end
end
