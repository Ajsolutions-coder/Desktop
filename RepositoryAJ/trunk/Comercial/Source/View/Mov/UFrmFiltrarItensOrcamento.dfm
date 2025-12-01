object FrmFiltrarItensOrcamento: TFrmFiltrarItensOrcamento
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Filtrar itens da Venda'
  ClientHeight = 160
  ClientWidth = 872
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poMainFormCenter
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 13
  object pnl1: TPanel
    AlignWithMargins = True
    Left = 0
    Top = 0
    Width = 872
    Height = 160
    Margins.Left = 0
    Margins.Top = 0
    Margins.Right = 0
    Margins.Bottom = 0
    Align = alClient
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitLeft = -5
    ExplicitTop = -5
    ExplicitHeight = 313
    object jvshp2: TJvShape
      AlignWithMargins = True
      Left = 3
      Top = 3
      Width = 866
      Height = 86
      Align = alTop
      Brush.Color = 16311004
      Shape = stRoundRect
    end
    object lblDescricao: TLabel
      Left = 168
      Top = 27
      Width = 536
      Height = 37
      Caption = 'Por favor, digite o c'#243'digo de barras'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -32
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      StyleElements = [seClient, seBorder]
    end
    object jvshp1: TJvShape
      Left = 0
      Top = 92
      Width = 872
      Height = 65
      Align = alTop
      Shape = stRoundRect
      ExplicitLeft = 408
      ExplicitTop = 128
      ExplicitWidth = 65
    end
    object edtFiltroItem: TEdit
      Left = 72
      Top = 101
      Width = 729
      Height = 47
      Alignment = taCenter
      AutoSize = False
      BevelInner = bvNone
      BevelOuter = bvNone
      BorderStyle = bsNone
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -35
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
end
