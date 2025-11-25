inherited frmManBorderoNegociacaoPagAlterar: TfrmManBorderoNegociacaoPagAlterar
  Caption = 'Border'#244' de Negocia'#231#227'o Pagamento'
  ClientHeight = 140
  ClientWidth = 379
  ExplicitWidth = 385
  ExplicitHeight = 169
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 94
    Width = 379
    ExplicitTop = 94
    ExplicitWidth = 379
    inherited btnFechar: TBitBtn
      Left = 246
      ExplicitLeft = 246
    end
    inherited btnCancelar: TBitBtn
      Left = 121
      ExplicitLeft = 121
    end
    inherited btnConfirmar: TBitBtn
      Left = 246
      ExplicitLeft = 246
    end
  end
  inherited pnlDados: TPanel
    Width = 379
    Height = 94
    ExplicitWidth = 379
    ExplicitHeight = 94
    inherited pgcManutencao: TPageControl
      Width = 375
      Height = 90
      ExplicitWidth = 375
      ExplicitHeight = 90
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 367
        ExplicitHeight = 62
        inherited pnlDadosPrincipais: TPanel
          Width = 367
          Height = 62
          ExplicitWidth = 367
          ExplicitHeight = 62
          object Label2: TLabel
            Left = 11
            Top = 10
            Width = 97
            Height = 16
            Caption = 'Data Vencimento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl13: TLabel
            Left = 207
            Top = 10
            Width = 98
            Height = 16
            Caption = 'Valor pagamento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtPAG_DT_VENCIMENTO: TJvDBDateEdit
            Left = 11
            Top = 29
            Width = 190
            Height = 27
            DataField = 'PAG_DT_VENCIMENTO'
            DataSource = DMBorderoNegociacaoPag.dsLISTA_PAGAMENTO
            CheckOnExit = True
            DefaultToday = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 0
          end
          object dbedtPAG_VALOR: TJvDBCalcEdit
            Left = 207
            Top = 29
            Width = 149
            Height = 27
            DecimalPlaceRound = True
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            DisabledTextColor = clBlack
            DecimalPlacesAlwaysShown = True
            DataField = 'PAG_VALOR'
            DataSource = DMBorderoNegociacaoPag.dsLISTA_PAGAMENTO
            EmptyIsNull = False
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 176
    Top = 272
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 160
    Top = 336
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 336
    PixelsPerInch = 96
  end
end
