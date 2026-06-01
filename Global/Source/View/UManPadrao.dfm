object FrmManPadrao: TFrmManPadrao
  Left = 0
  Top = 0
  BorderIcons = [biMinimize]
  Caption = 'Manuten'#231#227'o'
  ClientHeight = 439
  ClientWidth = 629
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poMainFormCenter
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 13
  object pnlControles: TPanel
    Left = 0
    Top = 379
    Width = 629
    Height = 60
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ShowCaption = False
    TabOrder = 1
    ExplicitTop = 383
    object btnCancelar: TcxButton
      Left = 425
      Top = 2
      Width = 101
      Height = 56
      Align = alRight
      Caption = 'Cancelar [ESC]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 58
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnCancelarClick
    end
    object btnConfirmar: TcxButton
      Left = 324
      Top = 2
      Width = 101
      Height = 56
      Align = alRight
      Caption = 'Confirmar [F12]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 63
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnConfirmarClick
    end
    object btnFechar: TcxButton
      Left = 526
      Top = 2
      Width = 101
      Height = 56
      Align = alRight
      Caption = 'Fechar [ESC]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 61
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnFecharClick
    end
    object btn1: TBitBtn
      Left = 104
      Top = 11
      Width = 75
      Height = 25
      Caption = 'btn1'
      Enabled = False
      TabOrder = 3
      Visible = False
    end
  end
  object pnlDados: TPanel
    Left = 0
    Top = 0
    Width = 629
    Height = 379
    Align = alClient
    BevelInner = bvRaised
    BevelOuter = bvLowered
    ShowCaption = False
    TabOrder = 0
    object pgcManutencao: TcxPageControl
      Left = 2
      Top = 2
      Width = 625
      Height = 375
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = tsDadosPrincipais
      Properties.CustomButtons.Buttons = <>
      ExplicitTop = 0
      ClientRectBottom = 375
      ClientRectRight = 625
      ClientRectTop = 24
      object tsDadosPrincipais: TcxTabSheet
        Caption = 'Dados Principais'
        object pnlDadosPrincipais: TPanel
          Left = 0
          Top = 0
          Width = 625
          Height = 351
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          DoubleBuffered = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentDoubleBuffered = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          ExplicitTop = -2
        end
      end
    end
  end
  object ACBrEnterTab: TACBrEnterTab
    EnterAsTab = True
    Left = 48
    Top = 168
  end
  object ApplicationEvents: TApplicationEvents
    Left = 48
    Top = 216
  end
  object cxstylrpstryCores: TcxStyleRepository
    Left = 48
    Top = 272
    PixelsPerInch = 96
    object cxstylCor1: TcxStyle
      AssignedValues = [svColor]
      Color = clWindow
    end
    object cxstylCor2: TcxStyle
      AssignedValues = [svColor]
      Color = clGradientInactiveCaption
    end
    object cxstylCor3: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clDefault
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object cxstylCorSel: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 11468799
      TextColor = clBlack
    end
  end
end
