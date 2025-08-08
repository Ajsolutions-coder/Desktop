inherited FrmManNCMCalcMVA: TFrmManNCMCalcMVA
  Caption = 'Calcular MVA Ajustado'
  ClientHeight = 202
  ClientWidth = 272
  ExplicitWidth = 278
  ExplicitHeight = 231
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 156
    Width = 272
    ExplicitTop = 156
    ExplicitWidth = 272
    inherited btnFechar: TBitBtn
      Left = 139
      ExplicitLeft = 139
    end
    inherited btnCancelar: TBitBtn
      Left = 14
      ExplicitLeft = 14
    end
    inherited btnConfirmar: TBitBtn
      Left = 139
      ExplicitLeft = 139
    end
  end
  inherited pnlDados: TPanel
    Width = 272
    Height = 156
    ExplicitWidth = 272
    ExplicitHeight = 156
    inherited pgcManutencao: TPageControl
      Width = 268
      Height = 152
      ExplicitWidth = 268
      ExplicitHeight = 152
      inherited tsDadosPrincipais: TTabSheet
        inherited pnlDadosPrincipais: TPanel
          Width = 260
          Height = 124
          ExplicitLeft = 192
          ExplicitTop = 9
          ExplicitWidth = 260
          ExplicitHeight = 124
          object lbl12: TLabel
            Left = 15
            Top = 12
            Width = 97
            Height = 13
            Caption = 'ICMS Interestadual:'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label1: TLabel
            Left = 44
            Top = 39
            Width = 68
            Height = 13
            Caption = 'ICMS Interno:'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label2: TLabel
            Left = 48
            Top = 66
            Width = 64
            Height = 13
            Caption = 'MVA Original:'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label3: TLabel
            Left = 41
            Top = 93
            Width = 71
            Height = 13
            Caption = 'MVA Ajustada:'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtNCMT_MVA_ICMS_INTERESTADUAL: TJvDBCalcEdit
            Left = 124
            Top = 9
            Width = 108
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            DecimalPlacesAlwaysShown = True
            OnExit = dbedtNCMT_MVA_ICMS_INTERESTADUALExit
            DataField = 'NCMT_MVA_ICMS_INTERESTADUAL'
            DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
          end
          object dbedtNCMT_MVA_ICMS_INTERNO: TJvDBCalcEdit
            Left = 124
            Top = 36
            Width = 108
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            DecimalPlacesAlwaysShown = True
            OnExit = dbedtNCMT_MVA_ICMS_INTERNOExit
            DataField = 'NCMT_MVA_ICMS_INTERNO'
            DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
          end
          object dbedtNCMT_MVA_ORIGINAL: TJvDBCalcEdit
            Left = 124
            Top = 63
            Width = 108
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            DecimalPlacesAlwaysShown = True
            OnExit = dbedtNCMT_MVA_ORIGINALExit
            DataField = 'NCMT_MVA_ORIGINAL'
            DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
          end
          object dbedtNCMT_MVA_AJUSTADO: TJvDBCalcEdit
            Left = 124
            Top = 90
            Width = 108
            Height = 21
            DisplayFormat = ',0.00'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            DisabledTextColor = clBlack
            DecimalPlacesAlwaysShown = True
            DataField = 'NCMT_MVA_AJUSTADO'
            DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 64
    Top = 320
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 64
    Top = 368
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 64
    Top = 424
    PixelsPerInch = 96
  end
end
