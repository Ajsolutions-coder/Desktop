inherited frmManDescartaValorRecebimento: TfrmManDescartaValorRecebimento
  Caption = 'Descartar Valores'
  ClientHeight = 221
  ClientWidth = 266
  ExplicitWidth = 272
  ExplicitHeight = 250
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 161
    Width = 266
    ExplicitTop = 147
    ExplicitWidth = 266
    inherited btnFechar: TBitBtn
      Left = 20
      ExplicitLeft = 20
      ExplicitTop = 2
      ExplicitHeight = 56
    end
    inherited btnCancelar: TBitBtn
      Left = -102
      ExplicitLeft = -102
      ExplicitTop = 2
      ExplicitHeight = 56
    end
    inherited btnConfirmar: TBitBtn
      Left = 142
      ExplicitLeft = 142
      ExplicitTop = 2
      ExplicitHeight = 56
    end
  end
  inherited pnlDados: TPanel
    Width = 266
    Height = 161
    ExplicitWidth = 266
    ExplicitHeight = 147
    inherited pgcManutencao: TPageControl
      Width = 262
      Height = 157
      ExplicitWidth = 262
      ExplicitHeight = 143
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 254
        ExplicitHeight = 115
        inherited pnlDadosPrincipais: TPanel
          Width = 254
          Height = 129
          ExplicitWidth = 254
          ExplicitHeight = 115
          object chkJuros: TcxCheckBox
            Left = 19
            Top = 21
            Caption = 'Juros e Multa'
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -12
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 0
            Width = 214
          end
          object chkResiduo: TcxCheckBox
            Left = 19
            Top = 69
            Caption = 'Valor em Aberto (Res'#237'duo)'
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -12
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 1
            Width = 206
          end
          object dbedtREC_VALOR_JUROS: TJvDBCalcEdit
            Left = 19
            Top = 44
            Width = 104
            Height = 21
            DecimalPlaceRound = True
            DisplayFormat = ',0.00'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            DisabledTextColor = clDefault
            DecimalPlacesAlwaysShown = True
            DataField = 'REC_VALOR_JUROS'
            DataSource = DMRecebimento.dsDESCARTAR_VALOR
            EmptyIsNull = False
          end
          object dbedtREC_VALOR_MULTA: TJvDBCalcEdit
            Left = 129
            Top = 44
            Width = 104
            Height = 21
            DecimalPlaceRound = True
            DisplayFormat = ',0.00'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            DisabledTextColor = clDefault
            DecimalPlacesAlwaysShown = True
            DataField = 'REC_VALOR_MULTA'
            DataSource = DMRecebimento.dsDESCARTAR_VALOR
            EmptyIsNull = False
          end
          object dbedtVALOR_ABERTO: TJvDBCalcEdit
            Left = 19
            Top = 92
            Width = 214
            Height = 21
            DecimalPlaceRound = True
            DisplayFormat = ',0.00'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
            DisabledTextColor = clDefault
            DecimalPlacesAlwaysShown = True
            DataField = 'VALOR_ABERTO'
            DataSource = DMRecebimento.dsDESCARTAR_VALOR
            EmptyIsNull = False
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 136
    Top = 416
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 136
    Top = 464
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 136
    Top = 520
    PixelsPerInch = 96
  end
end
