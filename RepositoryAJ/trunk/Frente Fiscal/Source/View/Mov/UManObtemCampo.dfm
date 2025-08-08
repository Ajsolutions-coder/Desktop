object frmManObtemCampo: TfrmManObtemCampo
  Left = 365
  Top = 160
  Caption = 'OnObtemCampo'
  ClientHeight = 132
  ClientWidth = 509
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -19
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  PixelsPerInch = 96
  TextHeight = 24
  object Edit1: TEdit
    Left = 0
    Top = 50
    Width = 509
    Height = 32
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 32
    ExplicitTop = 72
    ExplicitWidth = 427
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 509
    Height = 50
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
  end
  object pnl1: TPanel
    Left = 0
    Top = 82
    Width = 509
    Height = 50
    Align = alBottom
    Padding.Left = 3
    Padding.Top = 3
    Padding.Right = 3
    Padding.Bottom = 3
    TabOrder = 2
    ExplicitTop = 123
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
      ExplicitLeft = 26
      ExplicitTop = -7
      ExplicitHeight = 48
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
      ExplicitLeft = 392
      ExplicitTop = 1
      ExplicitHeight = 48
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
      ExplicitLeft = 258
      ExplicitTop = -7
      ExplicitHeight = 48
    end
  end
end
