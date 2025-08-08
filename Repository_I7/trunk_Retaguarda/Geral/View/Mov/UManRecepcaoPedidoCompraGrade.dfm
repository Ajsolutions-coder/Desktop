object FrmManRecepcaoPedidoCompraGrade: TFrmManRecepcaoPedidoCompraGrade
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Manuten'#231#227'o de Recep'#231#227'o de Pedido - Escolher Grade do Produto'
  ClientHeight = 451
  ClientWidth = 699
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object edtFiltro: TEdit
    Left = 0
    Top = 0
    Width = 699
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
    ExplicitWidth = 689
  end
  object cxgrdItensGrade: TcxGrid
    Left = 0
    Top = 53
    Width = 699
    Height = 398
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitLeft = -40
    ExplicitTop = 59
    object cxgrdbtblvwItensDBTableView1: TcxGridDBTableView
      OnKeyDown = cxgrdbtblvwItensDBTableView1KeyDown
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = DMRecepcaoPedidoCompra.dsPESQUISA_GRADE_ITEM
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
      object cxgrdbclmnItensDBTableView1PDCI_SEQUENCIA: TcxGridDBColumn
        DataBinding.FieldName = 'PDCI_SEQUENCIA'
        Width = 68
      end
      object cxgrdbclmnItensDBTableView1PDCI_GRADE: TcxGridDBColumn
        DataBinding.FieldName = 'PDCI_GRADE'
        Width = 76
      end
      object cxgrdbclmnItensDBTableView1GRA_DESCRICAO: TcxGridDBColumn
        DataBinding.FieldName = 'GRA_DESCRICAO'
        Width = 379
      end
      object cxgrdbclmnItensDBTableView1PDCI_REFERENCIA: TcxGridDBColumn
        DataBinding.FieldName = 'PDCI_REFERENCIA'
        Width = 139
      end
    end
    object cxgrdlvlItensLevel1: TcxGridLevel
      GridView = cxgrdbtblvwItensDBTableView1
    end
  end
  object ACBrEnterTab: TACBrEnterTab
    Left = 232
    Top = 392
  end
  object ApplicationEvents: TApplicationEvents
    Left = 40
    Top = 392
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
