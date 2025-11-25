inherited FrmManCotacao: TFrmManCotacao
  Caption = 'Manuten'#231#227'o de Cota'#231#227'o'
  ClientHeight = 153
  ClientWidth = 396
  ExplicitWidth = 402
  ExplicitHeight = 182
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 107
    Width = 396
    ExplicitTop = 107
    ExplicitWidth = 396
    inherited btnFechar: TBitBtn
      Left = 263
      ExplicitLeft = 263
    end
    inherited btnCancelar: TBitBtn
      Left = 138
      ExplicitLeft = 138
    end
    inherited btnConfirmar: TBitBtn
      Left = 263
      ExplicitLeft = 263
    end
  end
  inherited pnlDados: TPanel
    Width = 396
    Height = 107
    ExplicitWidth = 396
    ExplicitHeight = 107
    inherited pgcManutencao: TPageControl
      Width = 392
      Height = 103
      ExplicitWidth = 392
      ExplicitHeight = 103
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 384
        ExplicitHeight = 75
        inherited pnlDadosPrincipais: TPanel
          Width = 384
          Height = 75
          ExplicitWidth = 384
          ExplicitHeight = 75
          object Label1: TLabel
            Left = 10
            Top = 10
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
          object lbl11: TLabel
            Left = 137
            Top = 10
            Width = 26
            Height = 13
            Caption = 'Data '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 255
            Top = 13
            Width = 70
            Height = 13
            Caption = 'Cota'#231#227'o Dollar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtCTC_ID: TcxDBTextEdit
            Left = 10
            Top = 29
            DataBinding.DataField = 'CTC_ID'
            DataBinding.DataSource = DMCotacao.dsTB_COTACAO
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
          object dbedtCTC_DATA: TJvDBDateEdit
            Left = 137
            Top = 29
            Width = 112
            Height = 21
            DataField = 'CTC_DATA'
            DataSource = DMCotacao.dsTB_COTACAO
            CheckOnExit = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 1
            DisabledTextColor = clWindowText
          end
          object dbedtCTC_VALOR: TJvDBCalcEdit
            Left = 255
            Top = 29
            Width = 113
            Height = 21
            DecimalPlaces = 4
            DisplayFormat = ',0.0000'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            ZeroEmpty = False
            DecimalPlacesAlwaysShown = True
            DataField = 'CTC_VALOR'
            DataSource = DMCotacao.dsTB_COTACAO
            EmptyIsNull = True
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 232
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 280
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 336
    PixelsPerInch = 96
  end
end
