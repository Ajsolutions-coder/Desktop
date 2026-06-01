inherited frmManBlocoApto: TfrmManBlocoApto
  Caption = 'Manuten'#231#227'o Bloco Apto'
  ClientHeight = 197
  ClientWidth = 413
  CustomTitleBar.InactiveBackgroundColor = -16777005
  ExplicitWidth = 429
  ExplicitHeight = 236
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 137
    Width = 413
    inherited btnCancelar: TcxButton
      Left = 209
      LookAndFeel.SkinName = ''
    end
    inherited btnConfirmar: TcxButton
      Left = 108
      LookAndFeel.SkinName = ''
    end
    inherited btnFechar: TcxButton
      Left = 310
      LookAndFeel.SkinName = ''
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 413
    Height = 137
    inherited pgcManutencao: TPageControl
      Width = 409
      Height = 133
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 401
        ExplicitHeight = 105
        inherited pnlDadosPrincipais: TPanel
          Width = 401
          Height = 105
          object lbl2: TLabel
            Left = 17
            Top = 15
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 17
            Top = 58
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtBAP_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtBAP_BLOCO: TcxDBTextEdit
            Left = 17
            Top = 31
            DataBinding.DataField = 'BAP_BLOCO'
            DataBinding.DataSource = DMBlocoApto.dsTB_BLOCO_APTO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = True
            Style.Color = clInactiveBorder
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 0
            Width = 121
          end
          object dbedtBAP_DESCRICAO: TcxDBTextEdit
            Left = 17
            Top = 74
            DataBinding.DataField = 'BAP_DESCRICAO'
            DataBinding.DataSource = DMBlocoApto.dsTB_BLOCO_APTO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 373
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 232
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 144
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 376
    PixelsPerInch = 96
  end
end
