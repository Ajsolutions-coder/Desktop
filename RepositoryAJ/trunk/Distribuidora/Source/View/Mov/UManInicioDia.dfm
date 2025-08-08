inherited frmManInicioDia: TfrmManInicioDia
  Caption = 'Manuten'#231#227'o In'#237'cio Dia'
  ClientHeight = 152
  ClientWidth = 269
  ExplicitWidth = 275
  ExplicitHeight = 181
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 106
    Width = 269
    ExplicitTop = 106
    ExplicitWidth = 269
    inherited btnFechar: TBitBtn
      Left = 136
      ExplicitLeft = 136
    end
    inherited btnCancelar: TBitBtn
      Left = 11
      ExplicitLeft = 11
    end
    inherited btnConfirmar: TBitBtn
      Left = 139
      Top = 6
      ExplicitLeft = 139
      ExplicitTop = 6
    end
  end
  inherited pnlDados: TPanel
    Width = 269
    Height = 106
    ExplicitWidth = 269
    ExplicitHeight = 106
    inherited pgcManutencao: TPageControl
      Width = 265
      Height = 102
      ExplicitWidth = 265
      ExplicitHeight = 102
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 257
        ExplicitHeight = 74
        inherited pnlDadosPrincipais: TPanel
          Width = 257
          Height = 74
          ExplicitWidth = 257
          ExplicitHeight = 74
          object grpDadosVenda: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 247
            Height = 64
            Align = alClient
            Caption = '| Dados do '#250'ltimo Caixa |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl44: TLabel
              Left = 123
              Top = 20
              Width = 93
              Height = 13
              Caption = 'Valor a Transportar'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lblDataCadastro: TLabel
              Left = 10
              Top = 20
              Width = 85
              Height = 13
              Caption = 'Data '#218'ltimo Caixa'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object edtDataUltimo: TJvDateEdit
              Left = 10
              Top = 37
              Width = 107
              Height = 21
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 0
            end
            object edtValorFechamento: TJvCalcEdit
              Left = 123
              Top = 37
              Width = 114
              Height = 21
              DisplayFormat = ',0.00'
              TabOrder = 1
              DecimalPlacesAlwaysShown = False
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 248
    Top = 408
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 144
    Top = 384
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 64
    Top = 384
    PixelsPerInch = 96
  end
end
