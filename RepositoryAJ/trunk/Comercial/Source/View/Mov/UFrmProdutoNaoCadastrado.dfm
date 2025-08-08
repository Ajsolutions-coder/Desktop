object FrmProdutoNaoCadastrado: TFrmProdutoNaoCadastrado
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = '[ESC] Retorna.'
  ClientHeight = 164
  ClientWidth = 861
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object jvgrdnt2: TJvGradient
    Left = 0
    Top = 0
    Width = 861
    Height = 164
    Style = grVertical
    StartColor = clWhite
    EndColor = clSkyBlue
    ExplicitWidth = 929
    ExplicitHeight = 162
  end
  object pnl1: TPanel
    AlignWithMargins = True
    Left = 10
    Top = 10
    Width = 841
    Height = 144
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
      Left = 2
      Top = 2
      Width = 837
      Height = 140
      Align = alClient
      Alignment = taCenter
      AutoSize = False
      Caption = 'Produto n'#227'o foi encontrado.'
      Color = clGray
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -32
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
      WordWrap = True
      ExplicitTop = 53
      ExplicitWidth = 848
      ExplicitHeight = 147
    end
  end
end
