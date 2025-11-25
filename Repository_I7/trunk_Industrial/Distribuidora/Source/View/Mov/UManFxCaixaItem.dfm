inherited frmManFxCaixaItem: TfrmManFxCaixaItem
  Caption = 'Manuten'#231#227'o Fechamento Caixa Item'
  ClientHeight = 158
  ClientWidth = 521
  ExplicitWidth = 527
  ExplicitHeight = 187
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 112
    Width = 521
    ExplicitTop = 112
    ExplicitWidth = 521
    inherited btnFechar: TBitBtn
      Left = 388
      ExplicitLeft = 388
    end
    inherited btnCancelar: TBitBtn
      Left = 263
      ExplicitLeft = 263
    end
    inherited btnConfirmar: TBitBtn
      Left = 388
      ExplicitLeft = 388
    end
  end
  inherited pnlDados: TPanel
    Width = 521
    Height = 112
    ExplicitWidth = 521
    ExplicitHeight = 112
    inherited pgcManutencao: TPageControl
      Width = 517
      Height = 108
      ExplicitWidth = 517
      ExplicitHeight = 108
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 509
        ExplicitHeight = 80
        inherited pnlDadosPrincipais: TPanel
          Width = 509
          Height = 80
          ExplicitWidth = 509
          ExplicitHeight = 80
          object lbl10: TLabel
            Left = 10
            Top = 18
            Width = 83
            Height = 19
            Caption = 'Tipo Moeda'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 339
            Top = 18
            Width = 73
            Height = 19
            Caption = 'Valor (R$)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtFHCI_VALOR_MOEDA: TJvDBCalcEdit
            Left = 339
            Top = 40
            Width = 160
            Height = 31
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -19
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            DecimalPlacesAlwaysShown = False
            DataField = 'FHCI_VALOR_MOEDA'
            DataSource = DMFechamentoCaixa.dsTB_FECHAMENTO_ITEM
          end
          object dbcbbFHCI_ESPECIE_MOEDA: TJvDBComboBox
            Left = 10
            Top = 40
            Width = 323
            Height = 31
            Style = csOwnerDrawFixed
            DataField = 'FHCI_ESPECIE_MOEDA'
            DataSource = DMFechamentoCaixa.dsTB_FECHAMENTO_ITEM
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -19
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 25
            Items.Strings = (
              'BIGOU'
              'SOLU'#199#195'O DELIVERY')
            ParentFont = False
            TabOrder = 0
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'BG'
              'SD')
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
    Left = 64
    Top = 432
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 64
    Top = 480
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 64
    Top = 536
    PixelsPerInch = 96
  end
end
