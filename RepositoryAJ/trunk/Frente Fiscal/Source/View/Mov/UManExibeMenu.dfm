object frmManExibeMenu: TfrmManExibeMenu
  Left = 506
  Top = 178
  Caption = 'OnExibeMenu'
  ClientHeight = 360
  ClientWidth = 509
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -19
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 24
  object Splitter1: TSplitter
    Left = 237
    Top = 50
    Width = 5
    Height = 260
    Align = alRight
    Visible = False
    ExplicitHeight = 261
  end
  object ListBox1: TListBox
    Left = 0
    Top = 50
    Width = 237
    Height = 260
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemHeight = 24
    ParentFont = False
    TabOrder = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 509
    Height = 50
    Align = alTop
    TabOrder = 1
  end
  object Panel2: TPanel
    Left = 0
    Top = 310
    Width = 509
    Height = 50
    Align = alBottom
    Padding.Left = 3
    Padding.Top = 3
    Padding.Right = 3
    Padding.Bottom = 3
    TabOrder = 2
    object BitBtn1: TBitBtn
      Left = 139
      Top = 4
      Width = 122
      Height = 42
      Align = alRight
      Caption = 'Confirmar [F12]'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Kind = bkOK
      Layout = blGlyphTop
      NumGlyphs = 2
      ParentFont = False
      Spacing = 1
      TabOrder = 0
    end
    object BitBtn2: TBitBtn
      Left = 261
      Top = 4
      Width = 122
      Height = 42
      Align = alRight
      Caption = 'Cancelar [ESC]'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Kind = bkCancel
      Layout = blGlyphTop
      NumGlyphs = 2
      ParentFont = False
      Spacing = 1
      TabOrder = 2
    end
    object BitBtn3: TBitBtn
      Left = 383
      Top = 4
      Width = 122
      Height = 42
      Align = alRight
      Caption = 'Repetir [F11]'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Kind = bkRetry
      Layout = blGlyphTop
      NumGlyphs = 2
      ParentFont = False
      Spacing = 1
      TabOrder = 1
    end
  end
  object Memo1: TMemo
    Left = 242
    Top = 50
    Width = 267
    Height = 260
    Align = alRight
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Courier'
    Font.Style = []
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 3
    Visible = False
    WordWrap = False
  end
end
