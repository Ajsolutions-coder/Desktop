inherited FrmManLiberacaoSenha: TFrmManLiberacaoSenha
  Caption = 'Libera'#231#227'o Senha'
  ClientHeight = 214
  ClientWidth = 525
  ExplicitWidth = 537
  ExplicitHeight = 252
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 154
    Width = 525
    ExplicitTop = 142
    ExplicitWidth = 521
    object lblMsg: TLabel [0]
      Left = 2
      Top = 2
      Width = 256
      Height = 56
      Align = alLeft
      Alignment = taCenter
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      WordWrap = True
      ExplicitHeight = 42
    end
    inherited btnCancelar: TcxButton
      Left = 220
      LookAndFeel.SkinName = ''
      ExplicitLeft = 216
    end
    inherited btnConfirmar: TcxButton
      Left = 321
      LookAndFeel.SkinName = ''
      ExplicitLeft = 317
    end
    inherited btnFechar: TcxButton
      Left = 422
      LookAndFeel.SkinName = ''
      ExplicitLeft = 418
    end
  end
  inherited pnlDados: TPanel
    Width = 525
    Height = 154
    ExplicitWidth = 521
    ExplicitHeight = 142
    inherited pgcManutencao: TPageControl
      Width = 521
      Height = 150
      ExplicitWidth = 517
      ExplicitHeight = 138
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 513
        ExplicitHeight = 122
        inherited pnlDadosPrincipais: TPanel
          Width = 513
          Height = 122
          ExplicitWidth = 509
          ExplicitHeight = 110
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 509
            Height = 118
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 5
            Padding.Top = 5
            Padding.Right = 5
            Padding.Bottom = 5
            ParentBackground = False
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            ExplicitWidth = 505
            ExplicitHeight = 106
            object lblMensagem: TLabel
              AlignWithMargins = True
              Left = 10
              Top = 10
              Width = 489
              Height = 33
              Align = alTop
              Alignment = taCenter
              Caption = 'Digite a senha para libera'#231#227'o:'
              Color = clBtnFace
              Font.Charset = ANSI_CHARSET
              Font.Color = clNavy
              Font.Height = -29
              Font.Name = 'Microsoft Sans Serif'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              ExplicitWidth = 417
            end
            object edtSenha: TEdit
              AlignWithMargins = True
              Left = 10
              Top = 49
              Width = 489
              Height = 63
              Align = alTop
              Alignment = taCenter
              CharCase = ecUpperCase
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlue
              Font.Height = -48
              Font.Name = 'Microsoft Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              PasswordChar = '*'
              TabOrder = 0
              ExplicitWidth = 485
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 232
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
