inherited frmManTipoApto: TfrmManTipoApto
  Caption = 'Manuten'#231#227'o Tipo Apartamento'
  ClientHeight = 186
  ExplicitWidth = 639
  ExplicitHeight = 215
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 140
    ExplicitTop = 140
  end
  inherited pnlDados: TPanel
    Height = 140
    ExplicitHeight = 140
    inherited pgcManutencao: TPageControl
      Height = 136
      ExplicitHeight = 136
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 108
        inherited pnlDadosPrincipais: TPanel
          Height = 108
          ExplicitHeight = 108
          object lbl1: TLabel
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
          object lbl2: TLabel
            Left = 17
            Top = 58
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtTAP_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 455
            Top = 58
            Width = 57
            Height = 13
            Caption = 'Abreviatura'
            FocusControl = dbedtTAP_ABREV
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtTAP_DESCRICAO: TcxDBTextEdit
            Left = 17
            Top = 74
            DataBinding.DataField = 'TAP_DESCRICAO'
            DataBinding.DataSource = DMTipoApto.dsTB_TIPO_APTO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 432
          end
          object dbedtTAP_ID: TcxDBTextEdit
            Left = 17
            Top = 31
            DataBinding.DataField = 'TAP_ID'
            DataBinding.DataSource = DMTipoApto.dsTB_TIPO_APTO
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
          object dbedtTAP_ABREV: TcxDBTextEdit
            Left = 455
            Top = 74
            DataBinding.DataField = 'TAP_ABREV'
            DataBinding.DataSource = DMTipoApto.dsTB_TIPO_APTO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 2
            Width = 150
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 262
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 310
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 366
    PixelsPerInch = 96
  end
end
