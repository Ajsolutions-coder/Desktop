inherited FrmCadPlanoContas: TFrmCadPlanoContas
  Caption = 'Sistema de Gest'#227'o - Finamceiro'
  ClientWidth = 794
  OnClose = FormClose
  ExplicitWidth = 810
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 794
    ExplicitWidth = 794
    inherited pnlControles: TPanel
      Width = 784
      ExplicitWidth = 784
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
      Width = 784
      ExplicitWidth = 784
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 532
        Width = 532
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 677
        Top = 25
        Style.IsFontAssigned = True
        ExplicitLeft = 677
        ExplicitTop = 25
        ExplicitWidth = 104
        ExplicitHeight = 21
        Width = 104
      end
      object chkMostrarInativos: TcxCheckBox
        Left = 677
        Top = 7
        Anchors = [akTop, akRight]
        Caption = 'Mostrar Inativos'
        ParentFont = False
        Properties.Alignment = taLeftJustify
        Properties.FullFocusRect = True
        Properties.OnChange = chkMostrarInativosPropertiesChange
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.BorderColor = clWindowFrame
        StyleFocused.Color = clBtnFace
        StyleFocused.TextStyle = []
        StyleHot.TextStyle = []
        TabOrder = 3
        Width = 104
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
    inherited pnlTitulo: TPanel
      Width = 784
      Caption = 'Cadastro  de Plano de Contas'
      ExplicitWidth = 784
    end
    object cxDBTreeList1: TcxDBTreeList
      Left = 5
      Top = 97
      Width = 784
      Height = 439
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
        Properties.Images = DMBase.ilCirculosStatus
        Properties.Items = <
          item
            Description = 'ATIVO'
            ImageIndex = 0
            Value = 'A'
          end
          item
            Description = 'INATIVO'
            ImageIndex = 2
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
