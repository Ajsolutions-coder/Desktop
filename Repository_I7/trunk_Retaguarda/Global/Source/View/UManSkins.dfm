inherited frmManSkins: TfrmManSkins
  Caption = 'Configurar apar'#234'ncia do Sistema'
  ClientHeight = 177
  ClientWidth = 526
  ExplicitWidth = 540
  ExplicitHeight = 212
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 117
    Width = 526
    ExplicitTop = 100
    ExplicitWidth = 524
    inherited btnCancelar: TcxButton
      Left = 140
      Width = 128
      LookAndFeel.SkinName = ''
      ExplicitLeft = 138
      ExplicitWidth = 128
    end
    inherited btnConfirmar: TcxButton
      Left = 396
      Width = 128
      LookAndFeel.SkinName = ''
      ExplicitLeft = 394
      ExplicitWidth = 128
    end
    inherited btnFechar: TcxButton
      Left = 268
      Width = 128
      LookAndFeel.SkinName = ''
      ExplicitLeft = 266
      ExplicitWidth = 128
    end
  end
  inherited pnlDados: TPanel
    Width = 526
    Height = 117
    ExplicitWidth = 524
    ExplicitHeight = 100
    inherited pgcManutencao: TPageControl
      Width = 522
      Height = 113
      ExplicitWidth = 520
      ExplicitHeight = 96
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 514
        ExplicitHeight = 85
        inherited pnlDadosPrincipais: TPanel
          Width = 514
          Height = 85
          ExplicitWidth = 512
          ExplicitHeight = 68
          object Label1: TLabel
            Left = 10
            Top = 11
            Width = 66
            Height = 13
            Caption = 'Escolho o skin'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 258
            Top = 59
            Width = 180
            Height = 13
            Caption = 'Tamanho da Fonte do Grid Pr'#233'-Venda'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object cbbSkin: TComboBox
            Left = 10
            Top = 26
            Width = 492
            Height = 21
            TabOrder = 0
            OnChange = cbbSkinChange
          end
          object chkVariosEXE: TcxCheckBox
            Left = 10
            Top = 55
            Caption = 'Abrir v'#225'rias inst'#226'ncias do EXE'
            ParentFont = False
            Properties.DisplayChecked = 'S'
            Properties.DisplayUnchecked = 'N'
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clNavy
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 1
          end
          object edtFonteGrid: TJvCalcEdit
            Left = 441
            Top = 55
            Width = 61
            Height = 21
            TabOrder = 2
            DecimalPlacesAlwaysShown = False
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 88
    Top = 312
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 40
    Top = 320
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 64
    Top = 304
    PixelsPerInch = 96
  end
end
