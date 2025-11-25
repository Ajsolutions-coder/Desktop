inherited frmManOrdemProducaoConf: TfrmManOrdemProducaoConf
  Caption = 'Configura'#231#227'o Ordem Produ'#231#227'o'
  ClientHeight = 180
  ClientWidth = 268
  ExplicitWidth = 274
  ExplicitHeight = 209
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 134
    Width = 268
    ExplicitTop = 134
    ExplicitWidth = 268
    inherited btnFechar: TBitBtn
      Left = 135
      ExplicitLeft = 135
    end
    inherited btnCancelar: TBitBtn
      Left = 10
      ExplicitLeft = 10
    end
    inherited btnConfirmar: TBitBtn
      Left = 135
      ExplicitLeft = 135
    end
  end
  inherited pnlDados: TPanel
    Width = 268
    Height = 134
    ExplicitWidth = 268
    ExplicitHeight = 134
    inherited pgcManutencao: TPageControl
      Width = 264
      Height = 130
      ExplicitWidth = 264
      ExplicitHeight = 130
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 256
        ExplicitHeight = 102
        inherited pnlDadosPrincipais: TPanel
          Width = 256
          Height = 102
          ExplicitWidth = 256
          ExplicitHeight = 102
          object pnlConfig1: TPanel
            Left = 2
            Top = 2
            Width = 252
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpImpressaoConfig: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 238
              Height = 69
              Align = alClient
              Caption = '| Ao Gravar |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl5: TLabel
                Left = 10
                Top = 21
                Width = 79
                Height = 13
                Caption = 'Escolha a Op'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbOPC_FINALIZAR: TJvDBComboBox
                Left = 10
                Top = 37
                Width = 218
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'OPC_FINALIZAR'
                DataSource = DMOrdemProducao.dsTB_ORDEM_PRODUCAO_CONF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'GRAVAR'
                  'PRODUZIR')
                ParentFont = False
                TabOrder = 0
                Values.Strings = (
                  'N'
                  'P')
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
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
