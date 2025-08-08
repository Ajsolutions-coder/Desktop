inherited FrmManPedidoVendaItemGrade: TFrmManPedidoVendaItemGrade
  Caption = 'Grade de Produtos'
  ClientWidth = 578
  OnClose = FormClose
  ExplicitWidth = 590
  ExplicitHeight = 476
  TextHeight = 13
  inherited pnlControles: TPanel
    Width = 578
    ExplicitWidth = 578
    inherited btnCancelar: TcxButton
      Left = 317
      LookAndFeel.SkinName = ''
      ExplicitLeft = 317
    end
    inherited btnConfirmar: TcxButton
      Left = 445
      Top = 6
      LookAndFeel.SkinName = ''
      ExplicitLeft = 445
      ExplicitTop = 6
    end
    inherited btnFechar: TcxButton
      Left = 446
      LookAndFeel.SkinName = ''
      ExplicitLeft = 446
    end
  end
  inherited pnlDados: TPanel
    Width = 578
    ExplicitWidth = 578
    inherited pgcManutencao: TPageControl
      Width = 574
      Height = 374
      ExplicitWidth = 574
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 566
        ExplicitHeight = 346
        inherited pnlDadosPrincipais: TPanel
          Width = 566
          Height = 346
          ExplicitWidth = 566
          object grpFiltro: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 556
            Height = 61
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Filtros |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            DesignSize = (
              556
              61)
            object lbllb2: TLabel
              Left = 10
              Top = 15
              Width = 69
              Height = 13
              Caption = 'Valor Pesquisa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtFiltro: TcxTextEdit
              Left = 10
              Top = 30
              Anchors = [akLeft, akTop, akRight]
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.OnChange = edtFiltroPropertiesChange
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 537
            end
            object chkTodaParte: TcxCheckBox
              Left = 631
              Top = 38
              Anchors = [akTop, akRight]
              Caption = 'Toda Parte'
              ParentFont = False
              Properties.Alignment = taLeftJustify
              Properties.FullFocusRect = True
              State = cbsChecked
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
              TabOrder = 1
              Visible = False
            end
          end
          object grpResultado: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 63
            Width = 556
            Height = 281
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alClient
            BiDiMode = bdLeftToRight
            Caption = '| Resultados da Busca|'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentBackground = False
            ParentBiDiMode = False
            ParentColor = False
            ParentFont = False
            TabOrder = 1
            ExplicitHeight = 297
            object cxgrdPesquisa: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 18
              Width = 546
              Height = 274
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = DMPedidoVenda.dsPRODUTO_GRADE
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Digite aqui para pesquisar'
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracDelayed
                OptionsData.Deleting = False
                OptionsData.Inserting = False
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdbtblvwGridDBPesquisaPRDG_GRADE: TcxGridDBColumn
                  DataBinding.FieldName = 'PRDG_GRADE'
                  Options.Editing = False
                  Options.Focusing = False
                end
                object cxgrdbtblvwGridDBPesquisaPRDG_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRDG_DESCRICAO'
                  Options.Editing = False
                  Options.Focusing = False
                  Width = 277
                end
                object cxgrdbtblvwGridDBPesquisaPRDG_REFERENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'PRDG_REFERENCIA'
                  Options.Editing = False
                  Options.Focusing = False
                  Width = 81
                end
                object cxgrdbtblvwGridDBPesquisaPRDG_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'PRDG_QUANTIDADE'
                  PropertiesClassName = 'TcxCalcEditProperties'
                  Styles.Content = cxstylCor4
                  Width = 92
                end
              end
              object cxgrdlvlGridLevelPesquisa: TcxGridLevel
                GridView = cxgrdbtblvwGridDBPesquisa
              end
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
    object cxstylCor4: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
end
