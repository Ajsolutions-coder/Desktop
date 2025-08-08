inherited frmManRecepcaoPedidoConfig: TfrmManRecepcaoPedidoConfig
  Caption = 'Configura'#231#227'o Recep'#231#227'o de Pedido'
  ClientHeight = 147
  ClientWidth = 386
  ExplicitWidth = 392
  ExplicitHeight = 176
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 101
    Width = 386
    inherited btnFechar: TBitBtn
      Left = 253
    end
    inherited btnCancelar: TBitBtn
      Left = 128
    end
    inherited btnConfirmar: TBitBtn
      Left = 253
    end
  end
  inherited pnlDados: TPanel
    Width = 386
    Height = 101
    inherited pgcManutencao: TPageControl
      Width = 382
      Height = 97
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 374
          Height = 69
          object grpVersao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 181
            Height = 59
            Align = alLeft
            Caption = '| Vers'#227'o Tablet |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitHeight = 70
            object dbcbbPVC_TIPO_IMPRESSAO: TJvDBComboBox
              Left = 10
              Top = 27
              Width = 161
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_TIPO_IMPRESSAO'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ANTIGA'
                'NOVA')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                'A'
                'N')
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
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 120
    Top = 264
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 168
    Top = 296
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
