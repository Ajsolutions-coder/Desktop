inherited FrmCadPlanoContas: TFrmCadPlanoContas
  Caption = 'Plano de Contas'
  ClientWidth = 794
  OnClose = FormClose
  ExplicitWidth = 810
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 794
    ExplicitWidth = 794
    inherited pnlControles: TPanel
      Width = 784
      ExplicitWidth = 784
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnImprimir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      Width = 784
      ExplicitWidth = 784
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 689
        Style.IsFontAssigned = True
        ExplicitLeft = 689
      end
      inherited btnFiltrar: TcxButton
        Left = 701
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 701
      end
      inherited btnConfigura: TcxButton
        Left = 741
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 741
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 784
      ExplicitWidth = 784
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DmPlanoContas.dsLISTA_PLANO_CONTAS
        object cxgrdCadastroDBTableView1PLC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_ID'
          Width = 51
        end
        object cxgrdbclmnCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_CODIGO'
          Width = 89
        end
        object cxgrdbclmnCadastroDBTableView1PLC_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_DESCRICAO'
          Width = 367
        end
        object cxgrdbclmnCadastroDBTableView1PLC_TIPO_CONTA: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_TIPO_CONTA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'ATVIO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'PASSIVO'
              Value = 'P'
            end
            item
              Description = 'RECEITA'
              Value = 'R'
            end
            item
              Description = 'DESPESAS'
              Value = 'D'
            end>
          Width = 144
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 784
      ExplicitWidth = 784
      inherited acttb1: TActionToolBar
        Width = 782
        ActionManager = actmgrLegenda
        ColorMap.DisabledFontColor = 7171437
        ExplicitWidth = 782
      end
    end
    object cxDBTreeList1: TcxDBTreeList
      Left = 5
      Top = 51
      Width = 784
      Height = 416
      Align = alClient
      Bands = <
        item
        end>
      DataController.DataSource = DmPlanoContas.dsLISTA_PLANO_CONTAS
      DataController.ImageIndexField = 'PLC_CODIGO'
      DataController.ParentField = 'PLC_PAI'
      DataController.KeyField = 'PLC_CODIGO'
      DataController.StateIndexField = 'PLC_CODIGO'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.Insert.Visible = False
      Navigator.Buttons.Append.Visible = True
      Navigator.Buttons.Delete.Visible = False
      Navigator.Buttons.Edit.Visible = False
      Navigator.Buttons.Cancel.Visible = False
      Navigator.Buttons.SaveBookmark.Visible = False
      Navigator.Buttons.GotoBookmark.Visible = False
      Navigator.InfoPanel.Visible = True
      Navigator.Visible = True
      OptionsBehavior.IncSearch = True
      OptionsData.Editing = False
      OptionsData.Deleting = False
      OptionsSelection.CellSelect = False
      OptionsView.ColumnAutoWidth = True
      OptionsView.Indicator = True
      OptionsView.TreeLineStyle = tllsSolid
      ParentFont = False
      PopupMenus.ColumnHeaderMenu.UseBuiltInMenu = True
      PopupMenus.FooterMenu.UseBuiltInMenu = True
      PopupMenus.GroupFooterMenu.UseBuiltInMenu = True
      Preview.Visible = True
      RootValue = -1
      Styles.Content = cxstylCor1
      Styles.ContentEven = cxstylCor2
      TabOrder = 4
      object cxDBTreeList1PLC_CODIGO: TcxDBTreeListColumn
        DataBinding.FieldName = 'PLC_CODIGO'
        Width = 139
        Position.ColIndex = 0
        Position.RowIndex = 0
        Position.BandIndex = 0
        Summary.FooterSummaryItems = <>
        Summary.GroupFooterSummaryItems = <>
      end
      object cxDBTreeList1PLC_STATUS: TcxDBTreeListColumn
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Images = DMBase.ilImagens
        Properties.Items = <
          item
            Description = 'ATIVO'
            ImageIndex = 30
            Value = 'A'
          end
          item
            Description = 'INATIVO'
            ImageIndex = 31
            Value = 'I'
          end>
        Properties.ShowDescriptions = False
        DataBinding.FieldName = 'PLC_STATUS'
        Width = 53
        Position.ColIndex = 1
        Position.RowIndex = 0
        Position.BandIndex = 0
        Summary.FooterSummaryItems = <>
        Summary.GroupFooterSummaryItems = <>
      end
      object cxDBTreeList1PLC_DESCRICAO: TcxDBTreeListColumn
        DataBinding.FieldName = 'PLC_DESCRICAO'
        Width = 357
        Position.ColIndex = 3
        Position.RowIndex = 0
        Position.BandIndex = 0
        Summary.FooterSummaryItems = <>
        Summary.GroupFooterSummaryItems = <>
      end
      object cxDBTreeList1PLC_TIPO_CONTA: TcxDBTreeListColumn
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'ATIVO'
            ImageIndex = 0
            Value = 'A'
          end
          item
            Description = 'PASSIVO'
            Value = 'P'
          end
          item
            Description = 'RECEITAS'
            Value = 'R'
          end
          item
            Description = 'DESPESAS'
            Value = 'D'
          end>
        DataBinding.FieldName = 'PLC_TIPO_CONTA'
        Width = 142
        Position.ColIndex = 4
        Position.RowIndex = 0
        Position.BandIndex = 0
        Summary.FooterSummaryItems = <>
        Summary.GroupFooterSummaryItems = <>
      end
      object cxDBTreeList1PLC_ID: TcxDBTreeListColumn
        DataBinding.FieldName = 'PLC_ID'
        Width = 79
        Position.ColIndex = 2
        Position.RowIndex = 0
        Position.BandIndex = 0
        Summary.FooterSummaryItems = <>
        Summary.GroupFooterSummaryItems = <>
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 794
    ExplicitWidth = 794
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42445.591783680550000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  object actmgrLegenda: TActionManager
    ActionBars = <
      item
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = act
                Caption = '&Ativo'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Inativo'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = act3
            Caption = '&Inativo'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = act
                Caption = '&Ativo'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Inativo'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = act3
            Caption = '&Inativo'
            ImageIndex = 31
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilImagens
    Left = 704
    Top = 352
    StyleName = 'Platform Default'
    object act: TAction
      Category = 'Legenda'
      Caption = 'Ativo'
      ImageIndex = 30
      OnExecute = actExecute
    end
    object act3: TAction
      Category = 'Legenda'
      Caption = 'Inativo'
      ImageIndex = 31
      OnExecute = act3Execute
    end
  end
end
