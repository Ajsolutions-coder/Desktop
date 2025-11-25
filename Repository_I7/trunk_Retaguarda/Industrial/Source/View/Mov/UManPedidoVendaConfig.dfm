inherited FrmManPedidoVendaConfig: TFrmManPedidoVendaConfig
  Caption = 'Configura'#231#227'o de Pedido de Venda'
  ClientHeight = 594
  ClientWidth = 563
  ExplicitWidth = 569
  ExplicitHeight = 623
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 548
    Width = 563
    ExplicitTop = 548
    ExplicitWidth = 563
    inherited btnFechar: TBitBtn
      Left = 431
      ExplicitLeft = 431
    end
    inherited btnCancelar: TBitBtn
      Left = 302
      ExplicitLeft = 302
    end
    inherited btnConfirmar: TBitBtn
      Left = 430
      ExplicitLeft = 430
    end
  end
  inherited pnlDados: TPanel
    Width = 563
    Height = 548
    ExplicitWidth = 563
    ExplicitHeight = 548
    inherited pgcManutencao: TPageControl
      Width = 559
      Height = 544
      ExplicitWidth = 559
      ExplicitHeight = 544
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 551
        ExplicitHeight = 516
        inherited pnlDadosPrincipais: TPanel
          Width = 551
          Height = 516
          ExplicitWidth = 551
          ExplicitHeight = 516
          object grpConfiguracoes: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 235
            Width = 541
            Height = 275
            Align = alTop
            Caption = ' | Configura'#231#245'es Gerais | '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object Label1: TLabel
              Left = 9
              Top = 21
              Width = 31
              Height = 13
              Caption = 'Ajuste'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 87
              Top = 21
              Width = 94
              Height = 13
              Caption = 'Enviar Desconto NF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 252
              Top = 62
              Width = 114
              Height = 13
              Caption = 'Destacar Transp. na NF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 373
              Top = 62
              Width = 126
              Height = 13
              Caption = 'Alterar Valor Unit. do Item'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 9
              Top = 105
              Width = 126
              Height = 13
              Caption = 'Alterar Descri'#231#227'o do Item:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 173
              Top = 105
              Width = 97
              Height = 13
              Caption = 'Tipo Desconto Item:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 337
              Top = 105
              Width = 100
              Height = 13
              Caption = 'Tipo Acr'#233'scimo Item:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl1: TLabel
              Left = 9
              Top = 147
              Width = 110
              Height = 13
              Caption = 'Gerar Ordem Produ'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 173
              Top = 147
              Width = 117
              Height = 13
              Caption = 'Importar Pedido Compra'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 337
              Top = 147
              Width = 76
              Height = 13
              Caption = 'Entregar Parcial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 9
              Top = 187
              Width = 156
              Height = 13
              Caption = 'Bloquear Pend'#234'ncias Financeiras'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 173
              Top = 187
              Width = 130
              Height = 13
              Caption = 'Bloquear Estoque Negativo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 337
              Top = 187
              Width = 130
              Height = 13
              Caption = 'Modelo Impress'#227'o Etiqueta'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 356
              Top = 21
              Width = 140
              Height = 13
              Caption = 'Recalcular Valor Forma Pagto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label13: TLabel
              Left = 9
              Top = 229
              Width = 151
              Height = 13
              Caption = 'Recalcular Comiss'#227'o Supervisor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 10
              Top = 62
              Width = 68
              Height = 13
              Caption = 'Tipo de Frete:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPVC_PERCENTUAL_AJUSTE: TJvDBCalcEdit
              Left = 9
              Top = 37
              Width = 72
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = False
              DataField = 'PVC_PERCENTUAL_AJUSTE'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
            end
            object dbcbbPVC_ENVIA_DESCONTO_NOTA: TJvDBComboBox
              Left = 87
              Top = 37
              Width = 263
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_ENVIA_DESCONTO_NOTA'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'N'#195'O ENVIA'
                'ENVIA DESCONTO RATEADO'
                'ENVIA TOTAL DE  DESCONTO')
              ParentFont = False
              TabOrder = 1
              Values.Strings = (
                'N'
                'R'
                'T')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_DESTACA_TRANSPORTADOR_NF: TJvDBComboBox
              Left = 252
              Top = 78
              Width = 115
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_DESTACA_TRANSPORTADOR_NF'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              TabOrder = 4
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_ALTERA_VALOR_ITEM: TJvDBComboBox
              Left = 373
              Top = 78
              Width = 158
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_ALTERA_VALOR_ITEM'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              TabOrder = 5
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_ALTERA_DESCRICAO_ITEM: TJvDBComboBox
              Left = 9
              Top = 122
              Width = 158
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_ALTERA_DESCRICAO_ITEM'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'SIM '
                'N'#195'O')
              ParentFont = False
              TabOrder = 6
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_TIPO_ACRESCIMO_ITEM: TJvDBComboBox
              Left = 337
              Top = 122
              Width = 194
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_TIPO_ACRESCIMO_ITEM'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'R$'
                '%'
                'TOTAL')
              ParentFont = False
              TabOrder = 7
              Values.Strings = (
                'V'
                'P'
                'T')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_TIPO_DESCONTO_ITEM: TJvDBComboBox
              Left = 173
              Top = 122
              Width = 158
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_TIPO_DESCONTO_ITEM'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'R$'
                '%'
                'TOTAL')
              ParentFont = False
              TabOrder = 8
              Values.Strings = (
                'V'
                'P'
                'T')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_GERAR_OP: TJvDBComboBox
              Left = 9
              Top = 163
              Width = 158
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_GERAR_OP'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'SIM '
                'N'#195'O')
              ParentFont = False
              TabOrder = 9
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_IMPORTAR_ITENS: TJvDBComboBox
              Left = 173
              Top = 163
              Width = 158
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_IMPORTAR_ITENS'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'SIM '
                'N'#195'O')
              ParentFont = False
              TabOrder = 10
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_ENTREGAR_PARCIAL: TJvDBComboBox
              Left = 337
              Top = 163
              Width = 194
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_ENTREGAR_PARCIAL'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'SIM '
                'N'#195'O')
              ParentFont = False
              TabOrder = 11
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_BLOQUEAR_FINANCEIRO: TJvDBComboBox
              Left = 9
              Top = 203
              Width = 158
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_BLOQUEAR_FINANCEIRO'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'SIM '
                'N'#195'O')
              ParentFont = False
              TabOrder = 12
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_BLOQUEAR_ESTOQUE: TJvDBComboBox
              Left = 173
              Top = 203
              Width = 158
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_BLOQUEAR_ESTOQUE'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'SIM '
                'N'#195'O')
              ParentFont = False
              TabOrder = 13
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_MODELO_ETIQUETA: TJvDBComboBox
              Left = 337
              Top = 203
              Width = 194
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_MODELO_ETIQUETA'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'RDPRINT'
                'FAST REPORT')
              ParentFont = False
              TabOrder = 14
              Values.Strings = (
                'R'
                'F')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_RECALCULAR_FORMA_PAGTO: TJvDBComboBox
              Left = 357
              Top = 37
              Width = 174
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_RECALCULAR_FORMA_PAGTO'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'PERGUNTAR'
                'SEMPRE'
                'NUNCA')
              ParentFont = False
              TabOrder = 2
              Values.Strings = (
                'P'
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_RECALCULA_SUPERVISOR: TJvDBComboBox
              Left = 10
              Top = 245
              Width = 145
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_RECALCULA_SUPERVISOR'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'PERGUNTAR'
                'SEMPRE'
                'NUNCA')
              ParentFont = False
              TabOrder = 15
              Values.Strings = (
                'P'
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPVC_TIPO_FRETE: TJvDBComboBox
              Left = 9
              Top = 78
              Width = 236
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_TIPO_FRETE'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                '0 - CONTRAT. POR REMETENTE'
                '1 - CONTRAT. POR DESTINAT'#193'RIO'
                '2 - CONTRAT. POR TERCEIROS'
                '3 - TRANSP. PR'#211'PRIO POR CONTA  REM.'
                '4 - TRANSP. PR'#211'PRIO POR CONTA  DEST.'
                '9 - SEM FRETE')
              ParentFont = False
              TabOrder = 3
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1'
                '2'
                '3'
                '4'
                '9')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object grpImpressao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 541
            Height = 113
            Align = alTop
            Caption = '| Impress'#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl5: TLabel
              Left = 9
              Top = 21
              Width = 20
              Height = 13
              Caption = 'Tipo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 176
              Top = 21
              Width = 96
              Height = 13
              Caption = 'Caminho do Arquivo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label12: TLabel
              Left = 9
              Top = 62
              Width = 68
              Height = 13
              Caption = 'Ordenar Itens'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 176
              Top = 62
              Width = 106
              Height = 13
              Caption = 'Caminho Gera'#231#227'o PDF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbPVC_TIPO_IMPRESSAO: TJvDBComboBox
              Left = 9
              Top = 37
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
                'TEXTO (RDPRINT)'
                'WINDOWS (FASTREPORT)')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                'R'
                'F')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPVC_ARQUIVO_IMPRESSAO: TcxDBTextEdit
              Left = 176
              Top = 37
              DataBinding.DataField = 'PVC_ARQUIVO_IMPRESSAO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 1
              Width = 330
            end
            object btnArquivo: TBitBtn
              Left = 506
              Top = 35
              Width = 25
              Height = 25
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF078DBE
                078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078D
                BE078DBEFF00FFFF00FF078DBE25A1D172C7E785D7FA66CDF965CDF965CDF965
                CDF965CDF865CDF965CDF866CEF939ADD8078DBEFF00FFFF00FF078DBE4CBCE7
                39A8D1A0E2FB6FD4FA6FD4F96ED4FA6FD4F96FD4FA6FD4FA6FD4FA6ED4F93EB1
                D984D7EB078DBEFF00FF078DBE72D6FA078DBEAEEAFC79DCFB79DCFB79DCFB79
                DCFB79DCFB7ADCFB79DCFA79DCFA44B5D9AEF1F9078DBEFF00FF078DBE79DDFB
                1899C79ADFF392E7FB84E4FB83E4FC83E4FC84E4FC83E4FC83E4FB84E5FC48B9
                DAB3F4F9078DBEFF00FF078DBE82E3FC43B7DC65C3E0ACF0FD8DEBFC8DEBFC8D
                EBFD8DEBFD8DEBFC8DEBFD0C85184CBBDAB6F7F96DCAE0078DBE078DBE8AEAFC
                77DCF3229CC6FDFFFFC8F7FEC9F7FEC9F7FEC9F7FEC8F7FE0C85183CBC5D0C85
                18DEF9FBD6F6F9078DBE078DBE93F0FE93F0FD1697C5078DBE078DBE078DBE07
                8DBE078DBE0C851852D97F62ED9741C4650C8518078DBE078DBE078DBE9BF5FE
                9AF6FE9AF6FE9BF5FD9BF6FE9AF6FE9BF5FE0C851846CE6C59E48858E18861EB
                9440C1650C8518FF00FF078DBEFEFEFEA0FBFFA0FBFEA0FBFEA1FAFEA1FBFE0C
                85180C85180C85180C851856E18447CD6E0C85180C85180C8518FF00FF078DBE
                FEFEFEA5FEFFA5FEFFA5FEFF078CB643B7DC43B7DC43B7DC0C85184EDD7936BA
                540C8518FF00FFFF00FFFF00FFFF00FF078DBE078DBE078DBE078DBEFF00FFFF
                00FFFF00FFFF00FF0C851840D0650C8518FF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85182AB7432DBA490C85
                18FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF0C851821B5380C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C85180C8518FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C
                85180C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              Spacing = 2
              TabOrder = 2
              OnClick = btnArquivoClick
            end
            object dbcbbPVC_ORDEM_ITENS_IMP: TJvDBComboBox
              Left = 9
              Top = 78
              Width = 161
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_ORDEM_ITENS_IMP'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'DESCRI'#199#195'O'
                'SEQU'#202'NCIA'
                'GRUPO')
              ParentFont = False
              TabOrder = 3
              Values.Strings = (
                'DESCRICAO'
                'SEQUENCIA'
                'GRUPO')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPVC_CAMINHO_PDF: TcxDBTextEdit
              Left = 176
              Top = 78
              DataBinding.DataField = 'PVC_CAMINHO_PDF'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 4
              Width = 330
            end
            object btnCaminhoPDF: TBitBtn
              Left = 506
              Top = 76
              Width = 25
              Height = 25
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF078DBE
                078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078D
                BE078DBEFF00FFFF00FF078DBE25A1D172C7E785D7FA66CDF965CDF965CDF965
                CDF965CDF865CDF965CDF866CEF939ADD8078DBEFF00FFFF00FF078DBE4CBCE7
                39A8D1A0E2FB6FD4FA6FD4F96ED4FA6FD4F96FD4FA6FD4FA6FD4FA6ED4F93EB1
                D984D7EB078DBEFF00FF078DBE72D6FA078DBEAEEAFC79DCFB79DCFB79DCFB79
                DCFB79DCFB7ADCFB79DCFA79DCFA44B5D9AEF1F9078DBEFF00FF078DBE79DDFB
                1899C79ADFF392E7FB84E4FB83E4FC83E4FC84E4FC83E4FC83E4FB84E5FC48B9
                DAB3F4F9078DBEFF00FF078DBE82E3FC43B7DC65C3E0ACF0FD8DEBFC8DEBFC8D
                EBFD8DEBFD8DEBFC8DEBFD0C85184CBBDAB6F7F96DCAE0078DBE078DBE8AEAFC
                77DCF3229CC6FDFFFFC8F7FEC9F7FEC9F7FEC9F7FEC8F7FE0C85183CBC5D0C85
                18DEF9FBD6F6F9078DBE078DBE93F0FE93F0FD1697C5078DBE078DBE078DBE07
                8DBE078DBE0C851852D97F62ED9741C4650C8518078DBE078DBE078DBE9BF5FE
                9AF6FE9AF6FE9BF5FD9BF6FE9AF6FE9BF5FE0C851846CE6C59E48858E18861EB
                9440C1650C8518FF00FF078DBEFEFEFEA0FBFFA0FBFEA0FBFEA1FAFEA1FBFE0C
                85180C85180C85180C851856E18447CD6E0C85180C85180C8518FF00FF078DBE
                FEFEFEA5FEFFA5FEFFA5FEFF078CB643B7DC43B7DC43B7DC0C85184EDD7936BA
                540C8518FF00FFFF00FFFF00FFFF00FF078DBE078DBE078DBE078DBEFF00FFFF
                00FFFF00FFFF00FF0C851840D0650C8518FF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85182AB7432DBA490C85
                18FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF0C851821B5380C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C85180C8518FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C
                85180C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              Spacing = 2
              TabOrder = 5
              OnClick = btnCaminhoPDFClick
            end
          end
          object grp1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 124
            Width = 541
            Height = 105
            Align = alTop
            Caption = '| Arquivos Auxiliares |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object Label14: TLabel
              Left = 10
              Top = 22
              Width = 151
              Height = 13
              Caption = 'Caminho do Arquivo de Espelho'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 10
              Top = 62
              Width = 154
              Height = 13
              Caption = 'Caminho do Arquivo de Cota'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPVC_ARQUIVO_ESPELHO: TcxDBTextEdit
              Left = 10
              Top = 38
              DataBinding.DataField = 'PVC_ARQUIVO_ESPELHO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 0
              Width = 495
            end
            object btnEspelho: TBitBtn
              Left = 506
              Top = 36
              Width = 25
              Height = 25
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF078DBE
                078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078D
                BE078DBEFF00FFFF00FF078DBE25A1D172C7E785D7FA66CDF965CDF965CDF965
                CDF965CDF865CDF965CDF866CEF939ADD8078DBEFF00FFFF00FF078DBE4CBCE7
                39A8D1A0E2FB6FD4FA6FD4F96ED4FA6FD4F96FD4FA6FD4FA6FD4FA6ED4F93EB1
                D984D7EB078DBEFF00FF078DBE72D6FA078DBEAEEAFC79DCFB79DCFB79DCFB79
                DCFB79DCFB7ADCFB79DCFA79DCFA44B5D9AEF1F9078DBEFF00FF078DBE79DDFB
                1899C79ADFF392E7FB84E4FB83E4FC83E4FC84E4FC83E4FC83E4FB84E5FC48B9
                DAB3F4F9078DBEFF00FF078DBE82E3FC43B7DC65C3E0ACF0FD8DEBFC8DEBFC8D
                EBFD8DEBFD8DEBFC8DEBFD0C85184CBBDAB6F7F96DCAE0078DBE078DBE8AEAFC
                77DCF3229CC6FDFFFFC8F7FEC9F7FEC9F7FEC9F7FEC8F7FE0C85183CBC5D0C85
                18DEF9FBD6F6F9078DBE078DBE93F0FE93F0FD1697C5078DBE078DBE078DBE07
                8DBE078DBE0C851852D97F62ED9741C4650C8518078DBE078DBE078DBE9BF5FE
                9AF6FE9AF6FE9BF5FD9BF6FE9AF6FE9BF5FE0C851846CE6C59E48858E18861EB
                9440C1650C8518FF00FF078DBEFEFEFEA0FBFFA0FBFEA0FBFEA1FAFEA1FBFE0C
                85180C85180C85180C851856E18447CD6E0C85180C85180C8518FF00FF078DBE
                FEFEFEA5FEFFA5FEFFA5FEFF078CB643B7DC43B7DC43B7DC0C85184EDD7936BA
                540C8518FF00FFFF00FFFF00FFFF00FF078DBE078DBE078DBE078DBEFF00FFFF
                00FFFF00FFFF00FF0C851840D0650C8518FF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85182AB7432DBA490C85
                18FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF0C851821B5380C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C85180C8518FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C
                85180C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              Spacing = 2
              TabOrder = 1
              OnClick = btnEspelhoClick
            end
            object dbedtPVC_ARQUIVO_COTACAO: TcxDBTextEdit
              Left = 10
              Top = 78
              DataBinding.DataField = 'PVC_ARQUIVO_COTACAO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 2
              Width = 495
            end
            object btnCotacao: TBitBtn
              Left = 506
              Top = 76
              Width = 25
              Height = 25
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF078DBE
                078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078D
                BE078DBEFF00FFFF00FF078DBE25A1D172C7E785D7FA66CDF965CDF965CDF965
                CDF965CDF865CDF965CDF866CEF939ADD8078DBEFF00FFFF00FF078DBE4CBCE7
                39A8D1A0E2FB6FD4FA6FD4F96ED4FA6FD4F96FD4FA6FD4FA6FD4FA6ED4F93EB1
                D984D7EB078DBEFF00FF078DBE72D6FA078DBEAEEAFC79DCFB79DCFB79DCFB79
                DCFB79DCFB7ADCFB79DCFA79DCFA44B5D9AEF1F9078DBEFF00FF078DBE79DDFB
                1899C79ADFF392E7FB84E4FB83E4FC83E4FC84E4FC83E4FC83E4FB84E5FC48B9
                DAB3F4F9078DBEFF00FF078DBE82E3FC43B7DC65C3E0ACF0FD8DEBFC8DEBFC8D
                EBFD8DEBFD8DEBFC8DEBFD0C85184CBBDAB6F7F96DCAE0078DBE078DBE8AEAFC
                77DCF3229CC6FDFFFFC8F7FEC9F7FEC9F7FEC9F7FEC8F7FE0C85183CBC5D0C85
                18DEF9FBD6F6F9078DBE078DBE93F0FE93F0FD1697C5078DBE078DBE078DBE07
                8DBE078DBE0C851852D97F62ED9741C4650C8518078DBE078DBE078DBE9BF5FE
                9AF6FE9AF6FE9BF5FD9BF6FE9AF6FE9BF5FE0C851846CE6C59E48858E18861EB
                9440C1650C8518FF00FF078DBEFEFEFEA0FBFFA0FBFEA0FBFEA1FAFEA1FBFE0C
                85180C85180C85180C851856E18447CD6E0C85180C85180C8518FF00FF078DBE
                FEFEFEA5FEFFA5FEFFA5FEFF078CB643B7DC43B7DC43B7DC0C85184EDD7936BA
                540C8518FF00FFFF00FFFF00FFFF00FF078DBE078DBE078DBE078DBEFF00FFFF
                00FFFF00FFFF00FF0C851840D0650C8518FF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85182AB7432DBA490C85
                18FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF0C851821B5380C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C85180C8518FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C
                85180C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              Spacing = 2
              TabOrder = 3
              OnClick = btnArquivoClick
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 408
    Top = 65528
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 416
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 160
    Top = 416
    PixelsPerInch = 96
  end
  object dlgOpenPicPicture: TOpenPictureDialog
    Filter = 'All (*.fr3)|*.fr3'
    Left = 314
    Top = 15
  end
  object JvSelectDirectory1: TJvSelectDirectory
    Left = 480
    Top = 8
  end
end
