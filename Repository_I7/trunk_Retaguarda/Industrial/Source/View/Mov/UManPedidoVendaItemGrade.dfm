inherited FrmManPedidoVendaItemGrade: TFrmManPedidoVendaItemGrade
  Caption = 'Grade de Produtos'
  ClientHeight = 466
  ClientWidth = 1028
  OnClose = FormClose
  ExplicitWidth = 1044
  ExplicitHeight = 505
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 406
    Width = 1028
    ExplicitTop = 406
    ExplicitWidth = 1028
    inherited btnConfirmar: TcxButton [0]
      Left = 824
      LookAndFeel.SkinName = ''
      ExplicitLeft = 824
    end
    inherited btnFechar: TcxButton [1]
      Left = 925
      LookAndFeel.SkinName = ''
      ExplicitLeft = 925
    end
    inherited btnCancelar: TcxButton [2]
      Left = 723
      LookAndFeel.SkinName = ''
      ExplicitLeft = 723
    end
  end
  inherited pnlDados: TPanel
    Width = 1028
    Height = 406
    ExplicitWidth = 1028
    ExplicitHeight = 406
    inherited pgcManutencao: TPageControl
      Width = 1024
      Height = 402
      ExplicitWidth = 1024
      ExplicitHeight = 402
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1016
        ExplicitHeight = 374
        inherited pnlDadosPrincipais: TPanel
          Width = 1016
          Height = 374
          ExplicitWidth = 1016
          ExplicitHeight = 374
          object grpFiltro: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 1006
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
              1006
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
              Width = 987
            end
            object chkTodaParte: TcxCheckBox
              Left = 1081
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
            Width = 1006
            Height = 309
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
            object cxgrdPesquisa: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 18
              Width = 996
              Height = 286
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
                Styles.Selection = cxstylCorSel
                object cxgrdbtblvwGridDBPesquisaPRDG_GRADE: TcxGridDBColumn
                  DataBinding.FieldName = 'PRDG_GRADE'
                  Options.Editing = False
                  Options.Focusing = False
                end
                object cxgrdbtblvwGridDBPesquisaPRDG_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRDG_DESCRICAO'
                  Options.Editing = False
                  Options.Focusing = False
                  Width = 273
                end
                object cxgrdbtblvwGridDBPesquisaPRDG_REFERENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'PRDG_REFERENCIA'
                  Options.Editing = False
                  Options.Focusing = False
                  Width = 119
                end
                object cxgrdbtblvwGridDBPesquisaPRDG_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'PRDG_QUANTIDADE'
                  PropertiesClassName = 'TcxCalcEditProperties'
                  Styles.Content = cxstylCor4
                  Width = 92
                end
                object cxgrdbtblvwGridDBPesquisaPRDG_PRECO_VENDA: TcxGridDBColumn
                  DataBinding.FieldName = 'PRDG_PRECO_VENDA'
                  PropertiesClassName = 'TcxCalcEditProperties'
                  Styles.Content = cxstylCor3
                  Width = 107
                end
                object cxgrdbtblvwGridDBPesquisaPRDG_OBS: TcxGridDBColumn
                  DataBinding.FieldName = 'PRDG_OBS'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Styles.Content = cxstylCor1
                  Width = 300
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
