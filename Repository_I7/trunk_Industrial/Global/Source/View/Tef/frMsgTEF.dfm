object FrmMsgTEF: TFrmMsgTEF
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'Mensagens TEF'
  ClientHeight = 562
  ClientWidth = 688
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  KeyPreview = True
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 13
  object pnlFundo: TPanel
    Left = 0
    Top = 0
    Width = 688
    Height = 562
    Align = alClient
    Caption = 'pnlFundo'
    Color = clHighlightText
    ParentBackground = False
    ShowCaption = False
    TabOrder = 0
    ExplicitWidth = 684
    ExplicitHeight = 561
    object pgcTEF: TPageControl
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 680
      Height = 492
      Margins.Bottom = 0
      ActivePage = tsQrCode
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 676
      ExplicitHeight = 491
      object tsMsg: TTabSheet
        Caption = 'tsMsg'
        object pnlMensagemTEF: TPanel
          Left = 0
          Top = 0
          Width = 672
          Height = 464
          Align = alClient
          BevelOuter = bvNone
          BevelWidth = 2
          Color = clWindow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentBackground = False
          ParentFont = False
          TabOrder = 0
          ExplicitWidth = 668
          ExplicitHeight = 463
          object pMensagemOperador: TPanel
            Left = 0
            Top = 0
            Width = 672
            Height = 215
            Align = alClient
            BevelOuter = bvNone
            Color = clWhite
            ParentBackground = False
            TabOrder = 0
            Visible = False
            ExplicitWidth = 668
            ExplicitHeight = 214
            object lTituloMsgOperador: TLabel
              Left = 0
              Top = 0
              Width = 672
              Height = 13
              Align = alTop
              Caption = 'Mensagem Operador'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              ExplicitWidth = 117
            end
            object lMensagemOperador: TLabel
              Left = 0
              Top = 13
              Width = 672
              Height = 202
              Align = alClient
              Alignment = taCenter
              Caption = 'lMensagemOperador '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -40
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              WordWrap = True
              ExplicitWidth = 405
              ExplicitHeight = 46
            end
          end
          object pMensagemCliente: TPanel
            Left = 0
            Top = 215
            Width = 672
            Height = 249
            Align = alBottom
            BevelOuter = bvNone
            TabOrder = 1
            Visible = False
            ExplicitTop = 214
            ExplicitWidth = 668
            object lTituloMensagemCliente: TLabel
              Left = 0
              Top = 0
              Width = 672
              Height = 13
              Align = alTop
              Caption = 'Mensagem Cliente'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              ExplicitWidth = 104
            end
            object lMensagemCliente: TLabel
              Left = 0
              Top = 13
              Width = 672
              Height = 236
              Align = alClient
              Alignment = taCenter
              Caption = 'lMensagemCliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -40
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              WordWrap = True
              ExplicitWidth = 346
              ExplicitHeight = 46
            end
          end
        end
      end
      object tsQrCode: TTabSheet
        Caption = 'tsQrCode'
        ImageIndex = 1
        object pnlQrCode: TPanel
          Left = 0
          Top = 0
          Width = 672
          Height = 464
          Align = alClient
          BevelOuter = bvNone
          Caption = 'pnlQrCode'
          ShowCaption = False
          TabOrder = 0
          object imgQRCode: TImage
            Left = 0
            Top = 19
            Width = 672
            Height = 432
            Align = alClient
            Center = True
            Proportional = True
            Stretch = True
            ExplicitLeft = 9
            ExplicitTop = 9
            ExplicitWidth = 327
            ExplicitHeight = 100
          end
          object lblQrCod: TLabel
            AlignWithMargins = True
            Left = 3
            Top = 3
            Width = 666
            Height = 13
            Align = alTop
            Caption = 'Escaneie o Qrcode'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            ExplicitWidth = 109
          end
          object lblImprimir: TLabel
            Left = 0
            Top = 451
            Width = 672
            Height = 13
            Align = alBottom
            Alignment = taCenter
            Caption = 'Imprimir QrCode [F7]'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            ExplicitWidth = 116
          end
          object lblGerandoQrCode: TLabel
            Left = 0
            Top = 19
            Width = 672
            Height = 432
            Align = alClient
            Alignment = taCenter
            Caption = 'Gerando Qrcode. Aguarde ...'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -19
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
            WordWrap = True
            ExplicitWidth = 274
            ExplicitHeight = 24
          end
        end
      end
    end
    object btnFechar: TcxButton
      Left = 1
      Top = 496
      Width = 686
      Height = 65
      Align = alBottom
      Caption = 'Fechar [ESC]'
      LookAndFeel.NativeStyle = True
      OptionsImage.ImageIndex = 0
      OptionsImage.Images = DMBase.ilControle48
      TabOrder = 1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnFecharClick
      ExplicitTop = 495
      ExplicitWidth = 682
    end
  end
end
