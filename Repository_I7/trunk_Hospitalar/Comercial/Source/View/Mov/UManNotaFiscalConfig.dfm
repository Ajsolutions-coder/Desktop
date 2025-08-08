inherited FrmManNotaFiscalConfig: TFrmManNotaFiscalConfig
  Caption = 'Configura'#231#227'o de Nota Fiscal'
  ClientHeight = 285
  ClientWidth = 479
  ExplicitWidth = 485
  ExplicitHeight = 314
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 239
    Width = 479
    ExplicitTop = 239
    ExplicitWidth = 479
    inherited btnFechar: TBitBtn
      Left = 347
      ExplicitLeft = 347
    end
    inherited btnConfirmar: TBitBtn
      Left = 346
      ExplicitLeft = 346
    end
    inherited btnCancelar: TBitBtn
      Left = 218
      ExplicitLeft = 218
    end
  end
  inherited pnlDados: TPanel
    Width = 479
    Height = 239
    ExplicitWidth = 479
    ExplicitHeight = 239
    inherited pgcManutencao: TPageControl
      Width = 475
      Height = 235
      ExplicitWidth = 475
      ExplicitHeight = 235
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 467
        ExplicitHeight = 207
        inherited pnlDadosPrincipais: TPanel
          Width = 467
          Height = 207
          ExplicitWidth = 467
          ExplicitHeight = 207
          object Label3: TLabel
            Left = 16
            Top = 13
            Width = 3
            Height = 13
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 12
            Top = 15
            Width = 108
            Height = 13
            Caption = 'Obrigar Alterar Custos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 151
            Top = 15
            Width = 113
            Height = 13
            Caption = 'Convers'#227'o de unidades'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbcbbNFC_OBRIGAR_CUSTOS: TJvDBComboBox
            Left = 12
            Top = 31
            Width = 133
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'NFC_OBRIGAR_CUSTOS'
            DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL_CONFIG
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'SIM'
              'N'#195'O')
            ParentFont = False
            TabOrder = 0
            Values.Strings = (
              'S'
              'N')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbcbbNFC_CONVERSAO_UNIDADE: TJvDBComboBox
            Left = 151
            Top = 31
            Width = 183
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'NFC_CONVERSAO_UNIDADE'
            DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL_CONFIG
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'USAR CONVERS'#195'O'
              'ENTRADA COM UN DE VENDA')
            ParentFont = False
            TabOrder = 1
            Values.Strings = (
              'C'
              'V')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 72
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 72
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 72
    Top = 400
    PixelsPerInch = 96
  end
end
