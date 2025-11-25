inherited frmManSkins: TfrmManSkins
  Caption = 'Configurar apar'#234'ncia do Sistema'
  ClientHeight = 164
  ClientWidth = 526
  ExplicitWidth = 532
  ExplicitHeight = 193
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 118
    Width = 526
    ExplicitTop = 118
    ExplicitWidth = 526
    inherited btnFechar: TBitBtn
      Left = 268
      Top = 2
      Width = 128
      Height = 42
      Align = alRight
      ExplicitLeft = 268
      ExplicitTop = 2
      ExplicitWidth = 128
      ExplicitHeight = 42
    end
    inherited btnCancelar: TBitBtn
      Left = 140
      Top = 2
      Width = 128
      Height = 42
      Align = alRight
      ExplicitLeft = 140
      ExplicitTop = 2
      ExplicitWidth = 128
      ExplicitHeight = 42
    end
    inherited btnConfirmar: TBitBtn
      Left = 396
      Top = 2
      Width = 128
      Height = 42
      Align = alRight
      ExplicitLeft = 396
      ExplicitTop = 2
      ExplicitWidth = 128
      ExplicitHeight = 42
    end
  end
  inherited pnlDados: TPanel
    Width = 526
    Height = 118
    ExplicitWidth = 526
    ExplicitHeight = 118
    inherited pgcManutencao: TPageControl
      Width = 522
      Height = 114
      ExplicitWidth = 522
      ExplicitHeight = 114
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 514
        ExplicitHeight = 86
        inherited pnlDadosPrincipais: TPanel
          Width = 514
          Height = 86
          ExplicitWidth = 514
          ExplicitHeight = 86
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
            Width = 175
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
