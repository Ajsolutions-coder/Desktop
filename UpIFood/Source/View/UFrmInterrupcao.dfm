object FrmInterrupcao: TFrmInterrupcao
  Left = 0
  Top = 0
  BorderIcons = [biMinimize, biMaximize]
  Caption = 'Incluir Interrup'#231#227'o'
  ClientHeight = 180
  ClientWidth = 394
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlInterrupcao: TPanel
    Left = 0
    Top = 0
    Width = 394
    Height = 180
    Align = alClient
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Caption = 'pnlInterrupcao'
    ShowCaption = False
    TabOrder = 0
    ExplicitLeft = 200
    ExplicitTop = 160
    ExplicitWidth = 185
    ExplicitHeight = 41
    object lbl1: TLabel
      Left = 10
      Top = 10
      Width = 83
      Height = 13
      Caption = 'In'#237'cio interrup'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 10
      Top = 52
      Width = 82
      Height = 13
      Caption = 'Final Interrupc'#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 10
      Top = 94
      Width = 32
      Height = 13
      Caption = 'Motivo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edtMotivo: TcxTextEdit
      Left = 10
      Top = 110
      TabOrder = 0
      Text = 'Fechado temporariamente por excesso de pedidos'
      Width = 373
    end
    object edtDtInicio: TJvDateEdit
      Left = 10
      Top = 26
      Width = 84
      Height = 21
      ShowNullDate = False
      TabOrder = 1
    end
    object edtDtFim: TJvDateEdit
      Left = 10
      Top = 68
      Width = 84
      Height = 21
      ShowNullDate = False
      TabOrder = 2
    end
    object cxtmdtHrInicio: TcxTimeEdit
      Left = 97
      Top = 26
      Properties.TimeFormat = tfHourMin
      TabOrder = 3
      Width = 84
    end
    object cxtmdtHrFim: TcxTimeEdit
      Left = 97
      Top = 67
      Properties.TimeFormat = tfHourMin
      TabOrder = 4
      Width = 84
    end
    object Panel7: TPanel
      Left = 2
      Top = 144
      Width = 390
      Height = 34
      Align = alBottom
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Caption = 'pnlTopo'
      ShowCaption = False
      TabOrder = 5
      ExplicitLeft = 5
      ExplicitTop = 158
      ExplicitWidth = 389
      object btnExcluirInterrupcoes: TcxButton
        Left = 132
        Top = 2
        Width = 128
        Height = 30
        Align = alRight
        Caption = 'Cancelar [ESC]'
        LookAndFeel.NativeStyle = True
        OptionsImage.ImageIndex = 4
        OptionsImage.Images = DMBase.ilControles
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnExcluirInterrupcoesClick
        ExplicitLeft = 48
        ExplicitTop = -8
        ExplicitHeight = 33
      end
      object btnIncluirInterrupcao: TcxButton
        Left = 260
        Top = 2
        Width = 128
        Height = 30
        Align = alRight
        Caption = 'Salvar [F12]'
        LookAndFeel.NativeStyle = True
        OptionsImage.ImageIndex = 55
        OptionsImage.Images = DMBase.ilControles
        TabOrder = 1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnIncluirInterrupcaoClick
        ExplicitLeft = 125
        ExplicitTop = 0
        ExplicitHeight = 33
      end
    end
  end
end
