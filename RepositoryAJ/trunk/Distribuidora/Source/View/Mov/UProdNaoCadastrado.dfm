object frmProdNaoCadastrado: TfrmProdNaoCadastrado
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsNone
  Caption = 'frmProdNaoCadastrado'
  ClientHeight = 153
  ClientWidth = 1107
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
    Left = 8
    Top = 8
    Width = 1091
    Height = 137
    TabOrder = 0
    object lblMensagem: TLabel
      Left = 1
      Top = 1
      Width = 1089
      Height = 76
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = 'Aten'#231#227'o! Produto n'#227'o cadastrado!'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -40
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlBottom
    end
    object lbl2: TLabel
      Left = 1
      Top = 77
      Width = 1089
      Height = 59
      Align = alClient
      Alignment = taCenter
      AutoSize = False
      Caption = 'Tecle ESC para retornar '#224' venda.'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -24
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitTop = 95
      ExplicitHeight = 41
    end
  end
end
