object FormMenuTEF: TFormMenuTEF
  Left = 563
  Top = 293
  Caption = 'Selecione uma op'#231#227'o'
  ClientHeight = 361
  ClientWidth = 608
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
    Left = 283
    Top = 50
    Width = 5
    Height = 261
    Align = alRight
    Visible = False
  end
  object lbOpcoes: TListBox
    Left = 0
    Top = 50
    Width = 283
    Height = 261
    Align = alClient
    ExtendedSelect = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemHeight = 24
    ParentFont = False
    TabOrder = 0
    OnClick = lbOpcoesClick
    OnKeyPress = lbOpcoesKeyPress
  end
  object pTitulo: TPanel
    Left = 0
    Top = 0
    Width = 608
    Height = 50
    Align = alTop
    Caption = 'pTitulo'
    TabOrder = 1
  end
  object Panel2: TPanel
    Left = 0
    Top = 311
    Width = 608
    Height = 50
    Align = alBottom
    TabOrder = 2
    object btOK: TBitBtn
      AlignWithMargins = True
      Left = 477
      Top = 4
      Width = 127
      Height = 42
      Align = alRight
      Caption = '&OK'
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 480
      ExplicitTop = 1
      ExplicitHeight = 48
    end
    object btCancel: TBitBtn
      AlignWithMargins = True
      Left = 351
      Top = 4
      Width = 120
      Height = 42
      Align = alRight
      Caption = 'Cancelar'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 2
      ExplicitLeft = 360
      ExplicitTop = 8
      ExplicitHeight = 35
    end
    object btVoltar: TBitBtn
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 117
      Height = 42
      Align = alLeft
      Caption = 'Voltar'
      Kind = bkRetry
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object mOpcao: TMemo
    Left = 288
    Top = 50
    Width = 320
    Height = 261
    Align = alRight
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Courier'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Visible = False
    WordWrap = False
  end
end
