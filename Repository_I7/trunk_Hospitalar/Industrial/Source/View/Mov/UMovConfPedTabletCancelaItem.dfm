object frmConfPedTabletEstornaItem: TfrmConfPedTabletEstornaItem
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsNone
  ClientHeight = 153
  ClientWidth = 879
  Color = clNavy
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
  object pnl1: TPanel
    Left = 7
    Top = 10
    Width = 865
    Height = 131
    TabOrder = 0
    object lblDescricao: TLabel
      Left = 123
      Top = 14
      Width = 628
      Height = 37
      Caption = 'Informe o c'#243'digo de barras para cancelar'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -32
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtFiltroItem: TEdit
      Left = 72
      Top = 67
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
