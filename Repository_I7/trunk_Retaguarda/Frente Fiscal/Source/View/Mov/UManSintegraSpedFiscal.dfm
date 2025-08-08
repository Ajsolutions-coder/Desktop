inherited frmManSintegraSpedFiscal: TfrmManSintegraSpedFiscal
  Caption = 'Gerador de Arquivos'
  ClientHeight = 211
  ClientWidth = 431
  ExplicitWidth = 437
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 156
    Width = 431
    Height = 55
    ExplicitTop = 156
    ExplicitWidth = 431
    ExplicitHeight = 55
    inherited btnFechar: TBitBtn
      Left = 310
      Top = 63
      Height = 36
      Enabled = False
      Visible = False
      ExplicitLeft = 304
      ExplicitTop = 48
      ExplicitHeight = 36
    end
    inherited btnConfirmar: TBitBtn
      Left = 307
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 64
      ExplicitTop = 0
      ExplicitHeight = 36
    end
    inherited btnCancelar: TBitBtn
      Left = 185
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 181
      ExplicitTop = 5
      ExplicitHeight = 36
    end
  end
  inherited pnlDados: TPanel
    Width = 431
    Height = 156
    ExplicitWidth = 431
    ExplicitHeight = 165
    inherited pgcManutencao: TPageControl
      Width = 427
      Height = 152
      ExplicitWidth = 427
      ExplicitHeight = 161
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 419
        ExplicitHeight = 133
        inherited pnlDadosPrincipais: TPanel
          Width = 419
          Height = 124
          ExplicitWidth = 419
          ExplicitHeight = 133
          object grpOpcao: TGroupBox
            Left = 2
            Top = 2
            Width = 415
            Height = 167
            Align = alTop
            Caption = '| Escolha a op'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lblLX: TLabel
              Left = 7
              Top = 35
              Width = 112
              Height = 23
              Caption = '1 - Sintegra'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -19
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lblLMF: TLabel
              Left = 7
              Top = 75
              Width = 139
              Height = 23
              Caption = '2 - Sped Fiscal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -19
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object seOpcao: TSpinEdit
              Left = 264
              Top = 47
              Width = 116
              Height = 39
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -24
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxLength = 1
              MaxValue = 2
              MinValue = 1
              ParentFont = False
              TabOrder = 0
              Value = 1
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 296
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
