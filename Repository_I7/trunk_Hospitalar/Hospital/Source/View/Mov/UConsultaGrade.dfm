object FrmConsultaGrade: TFrmConsultaGrade
  Left = 0
  Top = 0
  BorderIcons = [biMaximize]
  BorderStyle = bsSingle
  Caption = 'Manuten'#231#227'o de Venda - Pesquisa de Grade de Produtos'
  ClientHeight = 484
  ClientWidth = 665
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object edtFiltro: TEdit
    Left = 0
    Top = 0
    Width = 665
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
  object cxgrdItens: TcxGrid
    Left = 0
    Top = 53
    Width = 665
    Height = 431
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object cxgrdbtblvwItensDBTableView1: TcxGridDBTableView
      OnKeyDown = cxgrdbtblvwItensDBTableView1KeyDown
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = DMProduto.dsPESQUISA_PRODUTO_GRADE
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
      object cxgrdbclmnItensDBTableView1PRDG_GRADE: TcxGridDBColumn
        DataBinding.FieldName = 'PRDG_GRADE'
        Width = 71
      end
      object cxgrdbclmnItensDBTableView1GRA_DESCRICAO: TcxGridDBColumn
        DataBinding.FieldName = 'GRA_DESCRICAO'
        Width = 390
      end
      object cxgrdbclmnItensDBTableView1PRDG_REFERENCIA: TcxGridDBColumn
        DataBinding.FieldName = 'PRDG_REFERENCIA'
        Width = 157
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
