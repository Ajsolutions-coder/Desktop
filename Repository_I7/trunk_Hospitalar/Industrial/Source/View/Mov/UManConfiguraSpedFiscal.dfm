inherited frmManConfiguraSpedFiscal: TfrmManConfiguraSpedFiscal
  Caption = 'Configura'#231#227'o Sped Fiscal'
  ClientHeight = 229
  ClientWidth = 607
  ExplicitWidth = 613
  ExplicitHeight = 258
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 183
    Width = 607
    ExplicitTop = 183
    ExplicitWidth = 607
    inherited btnFechar: TBitBtn
      Left = 475
      ExplicitLeft = 475
    end
    inherited btnCancelar: TBitBtn
      Left = 346
      ExplicitLeft = 346
    end
    inherited btnConfirmar: TBitBtn
      Left = 474
      ExplicitLeft = 474
    end
  end
  inherited pnlDados: TPanel
    Width = 607
    Height = 183
    ExplicitWidth = 607
    ExplicitHeight = 183
    inherited pgcManutencao: TPageControl
      Width = 603
      Height = 179
      ExplicitWidth = 603
      ExplicitHeight = 179
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 595
        ExplicitHeight = 151
        inherited pnlDadosPrincipais: TPanel
          Width = 595
          Height = 151
          ExplicitLeft = 16
          ExplicitWidth = 595
          ExplicitHeight = 151
          object grpPerfil: TGroupBox
            Left = 8
            Top = 12
            Width = 201
            Height = 66
            Align = alCustom
            Caption = ' | Perfil de gera'#231#227'o do arquivo | '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 10
              Top = 20
              Width = 24
              Height = 13
              Caption = 'Perfil'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object cbbSPFC_PERFIL: TJvDBComboBox
              Left = 10
              Top = 36
              Width = 181
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'SPFC_PERFIL'
              DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'PERFIL A'
                'PERFIL B'
                'PERFIL C')
              ParentFont = False
              TabOrder = 0
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'B'
                'C')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object grp1: TGroupBox
            Left = 8
            Top = 85
            Width = 578
            Height = 58
            Align = alCustom
            Caption = ' | Blocos referentes | '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object dbchkSPFC_GER_REG_NF: TDBCheckBox
              Left = 10
              Top = 24
              Width = 105
              Height = 17
              Caption = 'Notas Fiscais'
              DataField = 'SPFC_GER_REG_NF'
              DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ValueChecked = 'S'
              ValueUnchecked = 'N'
            end
            object dbchkSPFC_GER_REG_CUPONS: TDBCheckBox
              Left = 125
              Top = 24
              Width = 105
              Height = 17
              Caption = 'Cupom Fiscal'
              DataField = 'SPFC_GER_REG_CUPONS'
              DataSource = DMSpedFiscal.dsSPED_FISCAL_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ValueChecked = 'S'
              ValueUnchecked = 'N'
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 224
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 136
    Top = 400
    PixelsPerInch = 96
  end
end
