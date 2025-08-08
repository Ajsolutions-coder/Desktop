inherited frmManSkins: TfrmManSkins
  Caption = 'Configurar apar'#234'ncia do Sistema'
  ClientHeight = 169
  ClientWidth = 481
  ExplicitWidth = 487
  ExplicitHeight = 198
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 123
    Width = 481
    ExplicitTop = 89
    ExplicitWidth = 481
    inherited btnFechar: TBitBtn
      Left = 348
      ExplicitLeft = 348
    end
    inherited btnCancelar: TBitBtn
      Left = 223
      ExplicitLeft = 223
    end
    inherited btnConfirmar: TBitBtn
      Left = 348
      ExplicitLeft = 348
    end
  end
  inherited pnlDados: TPanel
    Width = 481
    Height = 123
    ExplicitWidth = 481
    ExplicitHeight = 89
    inherited pgcManutencao: TPageControl
      Width = 477
      Height = 119
      ExplicitWidth = 477
      ExplicitHeight = 85
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 469
        ExplicitHeight = 57
        inherited pnlDadosPrincipais: TPanel
          Width = 469
          Height = 91
          ExplicitWidth = 469
          ExplicitHeight = 57
          object Label1: TLabel
            Left = 10
            Top = 11
            Width = 66
            Height = 13
            Caption = 'Escolho o skin'
          end
          object cbbSkin: TComboBox
            Left = 10
            Top = 26
            Width = 449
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
            Width = 311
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
