object frmModernDialog: TfrmModernDialog
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Mensagem'
  ClientHeight = 220
  ClientWidth = 440
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 15
  object pbIcon: TPaintBox
    Left = 185
    Top = 20
    Width = 70
    Height = 70
    OnPaint = pbIconPaint
  end
  object lblMessage: TLabel
    Left = 30
    Top = 100
    Width = 380
    Height = 50
    Alignment = taCenter
    AutoSize = False
    Caption = 'Mensagem'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -14
    Font.Name = 'Segoe UI Semibold'
    Font.Style = []
    ParentFont = False
    WordWrap = True
  end
  object btn1: TButton
    Left = 70
    Top = 170
    Width = 95
    Height = 35
    Caption = 'OK'
    TabOrder = 0
    Visible = False
  end
  object btn2: TButton
    Left = 175
    Top = 170
    Width = 95
    Height = 35
    Caption = 'Cancelar'
    TabOrder = 1
    Visible = False
  end
  object btn3: TButton
    Left = 280
    Top = 170
    Width = 95
    Height = 35
    Caption = 'Cancelar'
    TabOrder = 2
    Visible = False
  end
end
