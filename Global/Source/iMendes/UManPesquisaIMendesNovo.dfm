inherited FrmManPesquisaIMendesNovo: TFrmManPesquisaIMendesNovo
  Caption = 'Pesquisa Produto iMendes'
  ClientHeight = 613
  ClientWidth = 1056
  ExplicitWidth = 1072
  ExplicitHeight = 652
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 553
    Width = 1056
    ExplicitTop = 553
    ExplicitWidth = 1056
    inherited btnCancelar: TcxButton
      Left = 751
      LookAndFeel.SkinName = ''
      ExplicitLeft = 751
    end
    inherited btnConfirmar: TcxButton
      Left = 852
      LookAndFeel.SkinName = ''
      ExplicitLeft = 852
    end
    inherited btnFechar: TcxButton
      Left = 953
      LookAndFeel.SkinName = ''
      ExplicitLeft = 953
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 1056
    Height = 553
    ExplicitWidth = 1056
    ExplicitHeight = 553
    inherited pgcManutencao: TPageControl
      Width = 1052
      Height = 549
      ExplicitWidth = 1052
      ExplicitHeight = 549
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1044
        ExplicitHeight = 521
        inherited pnlDadosPrincipais: TPanel
          Width = 1044
          Height = 521
          ExplicitWidth = 1044
          ExplicitHeight = 521
          object Panel1: TPanel
            Left = 2
            Top = 2
            Width = 1040
            Height = 49
            Align = alTop
            ParentBackground = False
            TabOrder = 0
            DesignSize = (
              1040
              49)
            object lbl1: TLabel
              Left = 127
              Top = 5
              Width = 140
              Height = 13
              Caption = 'Digite a descri'#231#227'o do produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 10
              Top = 5
              Width = 65
              Height = 13
              Caption = 'Tipo Consulta'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnBuscarProduto: TcxButton
              Left = 914
              Top = 1
              Width = 125
              Height = 47
              Align = alRight
              Caption = 'Consultar [F4]'
              LookAndFeel.NativeStyle = True
              LookAndFeel.SkinName = ''
              OptionsImage.ImageIndex = 44
              OptionsImage.Images = DMBase.ilOpcoes
              OptionsImage.Layout = blGlyphTop
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnBuscarProdutoClick
            end
            object edtPesquisa: TcxTextEdit
              Left = 127
              Top = 21
              Anchors = [akLeft, akTop, akRight]
              Properties.CharCase = ecUpperCase
              Properties.LookupItemsSorted = True
              TabOrder = 0
              Width = 781
            end
            object cbbTipo: TJvComboBox
              Left = 10
              Top = 21
              Width = 111
              Height = 21
              Style = csOwnerDrawFixed
              ItemHeight = 15
              TabOrder = 2
              Text = 'CONTEM'
              Items.Strings = (
                'CONTEM'
                'INICIA COM'
                'TERMINA COM'
                'IGUAL A')
              ItemIndex = 0
            end
          end
          object cxGrid1: TcxGrid
            Left = 2
            Top = 51
            Width = 1040
            Height = 468
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            LookAndFeel.NativeStyle = True
            LookAndFeel.ScrollbarMode = sbmHybrid
            LookAndFeel.SkinName = 'UserSkin'
            object cxGridDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FindPanel.ApplyInputDelay = 2000
              FindPanel.InfoText = 'Pesquisa R'#225'pida'
              FindPanel.Position = fppBottom
              FindPanel.ShowClearButton = False
              FindPanel.ShowCloseButton = False
              FindPanel.ShowFindButton = False
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataModeController.GridModeBufferCount = 50
              DataController.DataSource = DMImendesNovo.dsRETORNO_PRODUTO
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Filter.AutoDataSetFilter = True
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PRD_ID'
                  Sorted = True
                end
                item
                  Kind = skCount
                  Column = cxGridDBTableView1IMENDES_ID
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Digite para pesquisar'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracDelayed
              OptionsBehavior.IncSearch = True
              OptionsCustomize.ColumnHiding = True
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsCustomize.DataRowFixing = True
              OptionsCustomize.DataRowSizing = True
              OptionsCustomize.GroupRowSizing = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.CheckBoxPosition = cbpIndicator
              OptionsSelection.ShowCheckBoxesDynamically = True
              OptionsView.NoDataToDisplayInfoText = 'N'#227'o existem dados a serem exibidos.'
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.GroupFooters = gfAlwaysVisible
              OptionsView.GroupRowStyle = grsOffice11
              OptionsView.Indicator = True
              Preview.Visible = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxGridDBTableView1IMENDES_ID: TcxGridDBColumn
                DataBinding.FieldName = 'IMENDES_ID'
                Width = 108
              end
              object cxGridDBTableView1IMENDES_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'IMENDES_DESCRICAO'
                Width = 748
              end
              object cxGridDBTableView1IMENDES_BARRAS: TcxGridDBColumn
                Caption = 'C'#243'digo de Barras'
                DataBinding.FieldName = 'IMENDES_BARRAS'
                Width = 138
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
