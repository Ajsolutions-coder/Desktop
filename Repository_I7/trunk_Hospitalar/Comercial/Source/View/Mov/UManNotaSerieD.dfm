inherited frmManNotaSerieD: TfrmManNotaSerieD
  Caption = 'frmManNotaSerieD'
  ClientHeight = 218
  ClientWidth = 673
  ExplicitWidth = 679
  ExplicitHeight = 247
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 172
    Width = 673
    inherited btnFechar: TBitBtn
      Left = 541
    end
    inherited btnConfirmar: TBitBtn
      Left = 540
    end
    inherited btnCancelar: TBitBtn
      Left = 412
    end
  end
  inherited pnlDados: TPanel
    Width = 673
    Height = 172
    inherited pgcManutencao: TPageControl
      Width = 669
      Height = 168
      Font.Height = -16
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 669
      ExplicitHeight = 168
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Informe os dados'
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 661
          Height = 134
          object lbl2: TLabel
            Left = 10
            Top = 16
            Width = 145
            Height = 19
            Caption = 'N'#250'mero da Venda'
          end
          object lbl3: TLabel
            Left = 285
            Top = 16
            Width = 120
            Height = 19
            Caption = 'Data da Venda'
          end
          object edtNumero: TJvCalcEdit
            Left = 10
            Top = 38
            Width = 269
            Height = 89
            Alignment = taCenter
            DecimalPlaces = 0
            DisplayFormat = ',0'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -67
            Font.Name = 'Tahoma'
            Font.Style = []
            MaxLength = 6
            MaxValue = 999999.000000000000000000
            ParentFont = False
            ShowButton = False
            TabOrder = 0
            DecimalPlacesAlwaysShown = False
            OnExit = edtNumeroExit
            OnKeyDown = edtNumeroKeyDown
          end
          object edtDataVenda: TJvDateEdit
            Left = 285
            Top = 38
            Width = 363
            Height = 89
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -67
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = False
            ShowNullDate = False
            TabOrder = 1
            OnExit = edtDataVendaExit
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 416
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 152
    Top = 416
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 104
    Top = 416
    PixelsPerInch = 96
  end
end
