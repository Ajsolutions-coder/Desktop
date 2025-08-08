inherited frmManRecepcaoPedidoConfig: TfrmManRecepcaoPedidoConfig
  Caption = 'Configura'#231#227'o de Recep'#231#227'o de Pedido de Venda'
  ClientHeight = 204
  ClientWidth = 613
  ExplicitWidth = 619
  ExplicitHeight = 233
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 158
    Width = 613
    ExplicitTop = 158
    ExplicitWidth = 613
    inherited btnFechar: TBitBtn
      Left = 480
      ExplicitLeft = 480
    end
    inherited btnCancelar: TBitBtn
      Left = 355
      ExplicitLeft = 355
    end
    inherited btnConfirmar: TBitBtn
      Left = 480
      ExplicitLeft = 480
    end
  end
  inherited pnlDados: TPanel
    Width = 613
    Height = 158
    ExplicitWidth = 613
    ExplicitHeight = 158
    inherited pgcManutencao: TPageControl
      Width = 609
      Height = 154
      ExplicitWidth = 609
      ExplicitHeight = 154
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 601
        ExplicitHeight = 126
        inherited pnlDadosPrincipais: TPanel
          Width = 601
          Height = 126
          ExplicitWidth = 601
          ExplicitHeight = 126
          object grpCadastros: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 591
            Height = 116
            Align = alTop
            Caption = '| Op'#231#227'o de Exportar |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 0
            object lbl4: TLabel
              Left = 10
              Top = 20
              Width = 97
              Height = 13
              Caption = 'Habilitar Exporta'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 10
              Top = 64
              Width = 82
              Height = 13
              Caption = 'Empresa Padr'#227'o:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbRPC_OUTRA_EMPRESA: TJvDBComboBox
              Left = 10
              Top = 36
              Width = 114
              Height = 22
              Style = csOwnerDrawVariable
              DataField = 'RPC_OUTRA_EMPRESA'
              DataSource = DMRecepcaoPedido.dsPED_REC_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'N'#195'O'
                'SIM')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                'N'
                'S')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbRPC_EMPRESA_PADRAO: TcxDBLookupComboBox
              Left = 10
              Top = 80
              DataBinding.DataField = 'RPC_EMPRESA_PADRAO'
              DataBinding.DataSource = DMRecepcaoPedido.dsPED_REC_CONFIG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'EMP_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'EMP_FANTASIA'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMEmpresa.dsPESQUISA_EMPRESA
              TabOrder = 1
              Width = 572
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 176
    Top = 288
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 64
    Top = 320
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 184
    Top = 336
    PixelsPerInch = 96
  end
end
