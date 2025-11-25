inherited frmManBorderoNegociacaoAlterar: TfrmManBorderoNegociacaoAlterar
  Caption = 'Border'#244' de Negocia'#231#227'o'
  ClientHeight = 140
  ClientWidth = 379
  ExplicitWidth = 385
  ExplicitHeight = 169
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 94
    Width = 379
    inherited btnFechar: TBitBtn
      Left = 246
    end
    inherited btnCancelar: TBitBtn
      Left = 121
    end
    inherited btnConfirmar: TBitBtn
      Left = 246
    end
  end
  inherited pnlDados: TPanel
    Width = 379
    Height = 94
    inherited pgcManutencao: TPageControl
      Width = 375
      Height = 90
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 367
          Height = 62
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
            Width = 105
            Height = 16
            Caption = 'Valor recebimento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtREC_DT_VENCIMENTO: TJvDBDateEdit
            Left = 11
            Top = 29
            Width = 190
            Height = 27
            DataField = 'REC_DT_VENCIMENTO'
            DataSource = DMBorderoNegociacao.dsLISTA_RECEBIMENTO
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
          object dbedtREC_VALOR: TJvDBCalcEdit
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
            DataField = 'REC_VALOR'
            DataSource = DMBorderoNegociacao.dsLISTA_RECEBIMENTO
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
