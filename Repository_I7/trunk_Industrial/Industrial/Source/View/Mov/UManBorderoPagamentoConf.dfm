inherited FrmManBorderoPagamentoConf: TFrmManBorderoPagamentoConf
  Caption = 'Configura'#231#227'o de Border'#244' Pagamento'
  ClientHeight = 316
  ClientWidth = 490
  ExplicitWidth = 496
  ExplicitHeight = 345
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 270
    Width = 490
    ExplicitTop = 270
    ExplicitWidth = 490
    inherited btnFechar: TBitBtn
      Left = 357
      ExplicitLeft = 357
    end
    inherited btnCancelar: TBitBtn
      Left = 232
      ExplicitLeft = 232
    end
    inherited btnConfirmar: TBitBtn
      Left = 357
      ExplicitLeft = 357
    end
  end
  inherited pnlDados: TPanel
    Width = 490
    Height = 270
    ExplicitWidth = 490
    ExplicitHeight = 270
    inherited pgcManutencao: TPageControl
      Width = 486
      Height = 266
      ExplicitWidth = 486
      ExplicitHeight = 266
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 478
        ExplicitHeight = 238
        inherited pnlDadosPrincipais: TPanel
          Width = 478
          Height = 238
          ExplicitWidth = 478
          ExplicitHeight = 238
          object lbl5: TLabel
            Left = 10
            Top = 10
            Width = 128
            Height = 13
            Caption = 'O que fazer com Diferen'#231'a'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 167
            Top = 10
            Width = 90
            Height = 13
            Caption = 'Ordernar Relat'#243'rio'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbcbbBPC_TIPO_TROCO: TJvDBComboBox
            Left = 10
            Top = 26
            Width = 151
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'BPC_TIPO_TROCO'
            DataSource = DMBorderoPagamento.dsBORDERO_PAG_CONFIG
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'SEMPRE PERGUNTAR'
              'GERAR CR'#201'DITO'
              'RECEBER TROCO')
            ParentFont = False
            TabOrder = 0
            Values.Strings = (
              'P'
              'C'
              'T')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbcbbBPC_ORDEM_RELATORIO: TJvDBComboBox
            Left = 167
            Top = 26
            Width = 151
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'BPC_ORDEM_RELATORIO'
            DataSource = DMBorderoPagamento.dsBORDERO_PAG_CONFIG
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'SEQUENCIAL'
              'VALOR CRESCENTE'
              'VALOR DECRESCENTE')
            ParentFont = False
            TabOrder = 1
            Values.Strings = (
              'S'
              'C'
              'D')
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
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
