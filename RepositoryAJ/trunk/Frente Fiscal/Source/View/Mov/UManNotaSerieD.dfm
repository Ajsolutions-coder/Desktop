inherited frmManNotaSerieD: TfrmManNotaSerieD
  Caption = 'Nota Fiscal de Venda a Consumidor'
  ClientHeight = 225
  ClientWidth = 672
  ExplicitWidth = 678
  ExplicitHeight = 254
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 170
    Width = 672
    Height = 55
    ExplicitTop = 170
    ExplicitWidth = 672
    ExplicitHeight = 55
    object lbl1: TLabel [0]
      Left = 10
      Top = 19
      Width = 144
      Height = 16
      Caption = '[Ctrl+F12]: Menu Fiscal'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
    end
    inherited btnFechar: TBitBtn
      Left = 544
      Top = 65
      Height = 36
      Enabled = False
      Visible = False
      ExplicitLeft = 544
      ExplicitTop = 65
      ExplicitHeight = 36
    end
    inherited btnCancelar: TBitBtn
      Left = 426
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 426
      ExplicitTop = 2
      ExplicitHeight = 51
    end
    inherited btnConfirmar: TBitBtn
      Left = 548
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 548
      ExplicitTop = 2
      ExplicitHeight = 51
    end
  end
  inherited pnlDados: TPanel
    Width = 672
    Height = 170
    ExplicitWidth = 672
    ExplicitHeight = 170
    inherited pgcManutencao: TPageControl
      Width = 668
      Height = 166
      Font.Height = -16
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 668
      ExplicitHeight = 166
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Informe os dados'
        Font.Height = -16
        Font.Style = [fsBold]
        ParentFont = False
        ExplicitLeft = 4
        ExplicitTop = 30
        ExplicitWidth = 660
        ExplicitHeight = 132
        inherited pnlDadosPrincipais: TPanel
          Width = 660
          Height = 132
          ExplicitWidth = 660
          ExplicitHeight = 132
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
    Left = 280
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
