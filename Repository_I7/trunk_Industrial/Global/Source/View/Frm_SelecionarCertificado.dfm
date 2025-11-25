object frmSelecionarCertificado: TfrmSelecionarCertificado
  Left = 355
  Top = 229
  ActiveControl = StringGrid1
  Caption = 'Selecionar Certificado'
  ClientHeight = 623
  ClientWidth = 1251
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object StringGrid1: TStringGrid
    Left = 0
    Top = 0
    Width = 1251
    Height = 578
    Align = alClient
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goColSizing]
    TabOrder = 0
    ExplicitWidth = 658
    ExplicitHeight = 192
  end
  object Panel1: TPanel
    Left = 0
    Top = 578
    Width = 1251
    Height = 45
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 192
    ExplicitWidth = 658
    object BitBtn1: TBitBtn
      AlignWithMargins = True
      Left = 1065
      Top = 4
      Width = 88
      Height = 37
      Align = alRight
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 436
      ExplicitTop = 5
      ExplicitHeight = 30
    end
    object BitBtn2: TBitBtn
      AlignWithMargins = True
      Left = 1159
      Top = 4
      Width = 88
      Height = 37
      Align = alRight
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 1
      ExplicitLeft = 548
      ExplicitTop = 5
      ExplicitHeight = 30
    end
  end
end
