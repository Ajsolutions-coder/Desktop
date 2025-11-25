object FrmFiltrarItensOrcamento: TFrmFiltrarItensOrcamento
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'Filtrar itens Orcamento'
  ClientHeight = 148
  ClientWidth = 884
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poMainFormCenter
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object jvgrdnt2: TJvGradient
    Left = 0
    Top = 0
    Width = 884
    Height = 148
    Style = grVertical
    StartColor = clWhite
    EndColor = clSilver
    ExplicitLeft = 6
    ExplicitTop = 6
    ExplicitWidth = 555
    ExplicitHeight = 269
  end
  object pnl1: TPanel
    AlignWithMargins = True
    Left = 10
    Top = 10
    Width = 864
    Height = 128
    Margins.Left = 10
    Margins.Top = 10
    Margins.Right = 10
    Margins.Bottom = 10
    Align = alClient
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object lblDescricao: TLabel
      Left = 137
      Top = 14
      Width = 578
      Height = 37
      Caption = 'Informe o c'#243'digo de barras para filtrar'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -32
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtFiltroItem: TEdit
      Left = 73
      Top = 57
      Width = 729
      Height = 47
      Alignment = taCenter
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
