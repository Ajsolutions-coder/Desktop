object frmConsultaConferenciaPedidoTablet: TfrmConsultaConferenciaPedidoTablet
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Minas Rio Auto Servi'#231'o. - Consulta itens Pedido Tablet. '
  ClientHeight = 500
  ClientWidth = 1251
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 13
  object edtFiltro: TEdit
    Left = 0
    Top = 0
    Width = 1251
    Height = 53
    Align = alTop
    Alignment = taCenter
    CharCase = ecUpperCase
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -37
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnChange = edtFiltroChange
    OnKeyDown = edtFiltroKeyDown
  end
  object gridItens: TcxGrid
    Left = 0
    Top = 53
    Width = 1251
    Height = 447
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object gridItensDBTableView1: TcxGridDBTableView
      OnKeyDown = gridItensDBTableView1KeyDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = DMRecepcaoPedido.dtsPESQUISA_PEDIDO_ITEM
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.NoDataToDisplayInfoText = 'N'#227'o h'#225' dados a serem exibidos.'
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      Styles.Content = cxstylCor1
      Styles.ContentEven = cxstylCor2
      Styles.Header = cxstyl1
      object gridItensDBTableView1REPI_PRODUTO: TcxGridDBColumn
        DataBinding.FieldName = 'REPI_PRODUTO'
        Width = 105
      end
      object gridItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn
        DataBinding.FieldName = 'PRD_DESCRICAO'
        Width = 719
      end
      object gridItensDBTableView1REPI_VALOR_UNITARIO: TcxGridDBColumn
        DataBinding.FieldName = 'REPI_VALOR_UNITARIO'
        Width = 145
      end
      object gridItensDBTableView1REPI_QUANTIDADE: TcxGridDBColumn
        DataBinding.FieldName = 'REPI_QUANTIDADE'
        Width = 124
      end
      object gridItensDBTableView1REPI_QTDE_VENDIDA: TcxGridDBColumn
        Caption = 'Qtd. Vendida'
        DataBinding.FieldName = 'REPI_QTDE_VENDIDA'
        Width = 139
      end
    end
    object gridItensLevel1: TcxGridLevel
      GridView = gridItensDBTableView1
    end
  end
  object cxstylrpstryCores: TcxStyleRepository
    Left = 136
    Top = 392
    PixelsPerInch = 96
    object cxstylCor1: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWindow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxstylCor2: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clGradientInactiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxstylCor3: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clDefault
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object cxstyl1: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
end
