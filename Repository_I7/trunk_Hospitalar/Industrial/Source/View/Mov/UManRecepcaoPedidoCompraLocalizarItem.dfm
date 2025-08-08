object FrmManRecepcaoPedidoCompraLocalizarItem: TFrmManRecepcaoPedidoCompraLocalizarItem
  AlignWithMargins = True
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'FrmManRecepcaoPedidoCompraLocalizarItem'
  ClientHeight = 131
  ClientWidth = 838
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object jvgrdnt1: TJvGradient
    Left = 0
    Top = 0
    Width = 838
    Height = 131
    StartColor = clNavy
    EndColor = 13395456
    ExplicitWidth = 520
    ExplicitHeight = 250
  end
  object pnl1: TPanel
    Left = 0
    Top = 0
    Width = 838
    Height = 131
    Margins.Left = 5
    Margins.Top = 5
    Margins.Right = 5
    Margins.Bottom = 5
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    object lblDescricao: TLabel
      Left = 63
      Top = 14
      Width = 701
      Height = 37
      Caption = 'Informe o c'#243'digo de barras para localizar Item'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -32
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtCodBarras: TEdit
      Left = 55
      Top = 58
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
      OnKeyDown = edtCodBarrasKeyDown
    end
  end
end
