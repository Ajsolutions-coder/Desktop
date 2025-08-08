inherited FrmCadPlanoContas: TFrmCadPlanoContas
  Caption = 'Sistema de Gest'#227'o - Finamceiro'
  ClientWidth = 730
  OnClose = FormClose
  ExplicitTop = -89
  ExplicitWidth = 736
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 730
    ExplicitWidth = 694
    inherited pnlControles: TPanel
      Width = 720
      ExplicitWidth = 684
      inherited btnFiltrar: TBitBtn
        Left = 731
        Top = 7
        Enabled = False
        Visible = False
        ExplicitLeft = 731
        ExplicitTop = 7
      end
      inherited btnVisualizar: TBitBtn
        Left = 6
        ExplicitLeft = 6
      end
      inherited btnIncluir: TBitBtn
        Left = 107
        ExplicitLeft = 107
      end
      inherited btnAlterar: TBitBtn
        Left = 208
        ExplicitLeft = 208
      end
      inherited btnExcluir: TBitBtn
        Left = 309
        ExplicitLeft = 309
      end
      inherited btnCancelar: TBitBtn
        Left = 726
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 726
        ExplicitTop = 6
      end
      inherited btnImprimir: TBitBtn
        Left = 410
        ExplicitLeft = 410
      end
      inherited btnSair: TBitBtn
        Left = 612
        ExplicitLeft = 612
      end
      inherited btnOpcoes: TcxButton
        Left = 511
        ExplicitLeft = 511
      end
    end
    inherited pnlFiltro: TPanel
      Width = 720
      ExplicitWidth = 684
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 440
        Width = 476
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 625
        Style.IsFontAssigned = True
        ExplicitLeft = 589
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 720
      ExplicitTop = 97
      ExplicitWidth = 684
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
    inherited pnlTitulo: TPanel
      Width = 720
      Caption = 'Cadastro  de Plano de Contas'
      ExplicitWidth = 684
    end
    object cxDBTreeList1: TcxDBTreeList
      Left = 5
      Top = 97
      Width = 720
      Height = 449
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
      ExplicitWidth = 684
      object cxDBTreeList1PLC_CODIGO: TcxDBTreeListColumn
        DataBinding.FieldName = 'PLC_CODIGO'
        Width = 146
        Position.ColIndex = 0
        Position.RowIndex = 0
        Position.BandIndex = 0
        Summary.FooterSummaryItems = <>
        Summary.GroupFooterSummaryItems = <>
      end
      object cxDBTreeList1PLC_DESCRICAO: TcxDBTreeListColumn
        DataBinding.FieldName = 'PLC_DESCRICAO'
        Width = 356
        Position.ColIndex = 2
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
        Position.ColIndex = 3
        Position.RowIndex = 0
        Position.BandIndex = 0
        Summary.FooterSummaryItems = <>
        Summary.GroupFooterSummaryItems = <>
      end
      object cxDBTreeList1PLC_ID: TcxDBTreeListColumn
        DataBinding.FieldName = 'PLC_ID'
        Width = 62
        Position.ColIndex = 1
        Position.RowIndex = 0
        Position.BandIndex = 0
        Summary.FooterSummaryItems = <>
        Summary.GroupFooterSummaryItems = <>
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42445.591783680550000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
