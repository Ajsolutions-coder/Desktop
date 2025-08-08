object FrmProdutoNaoCadastrado: TFrmProdutoNaoCadastrado
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Tecle [ESC] para sair.'
  ClientHeight = 191
  ClientWidth = 834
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
    Width = 834
    Height = 191
    Style = grVertical
    StartColor = clWhite
    EndColor = clSilver
    ExplicitWidth = 929
    ExplicitHeight = 162
  end
  object pnl1: TPanel
    AlignWithMargins = True
    Left = 10
    Top = 10
    Width = 814
    Height = 171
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
    ExplicitHeight = 121
    object lblDescricao: TLabel
      Left = 2
      Top = 47
      Width = 810
      Height = 122
      Align = alClient
      Alignment = taCenter
      AutoSize = False
      Caption = 'Produto n'#227'o cadastrado'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -32
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      WordWrap = True
      ExplicitTop = 44
      ExplicitHeight = 72
    end
    object Label1: TLabel
      Left = 2
      Top = 2
      Width = 810
      Height = 45
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = 'ATEN'#199#195'O'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -32
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
  end
end
