inherited FrmManPedidoVendaConfig: TFrmManPedidoVendaConfig
  Caption = 'Configura'#231#227'o de Pedido de Venda'
  ClientHeight = 684
  ClientWidth = 534
  OnClose = FormClose
  ExplicitWidth = 550
  ExplicitHeight = 723
  TextHeight = 13
  object lbl7: TLabel [0]
    Left = 264
    Top = 264
    Width = 16
    Height = 13
    Caption = 'lbl7'
  end
  object lbl10: TLabel [1]
    Left = 259
    Top = 24
    Width = 54
    Height = 13
    Caption = 'Numera'#231#227'o'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  inherited pnlControles: TPanel
    Top = 624
    Width = 534
    ExplicitTop = 624
    ExplicitWidth = 534
    object lbl8: TLabel [0]
      Left = 2
      Top = 2
      Width = 255
      Height = 56
      Align = alLeft
      Alignment = taCenter
      AutoSize = False
      Caption = 
        'Para poder alterar unit'#225'rio, quantidade e comiss'#227'o do vendedor, ' +
        'configure no cadastro de usu'#225'rio.'
      Layout = tlCenter
      WordWrap = True
      ExplicitHeight = 42
    end
    inherited btnCancelar: TcxButton
      Left = 229
      LookAndFeel.SkinName = ''
      ExplicitLeft = 229
    end
    inherited btnConfirmar: TcxButton
      Left = 330
      LookAndFeel.SkinName = ''
      ExplicitLeft = 330
    end
    inherited btnFechar: TcxButton
      Left = 431
      LookAndFeel.SkinName = ''
      ExplicitLeft = 431
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 534
    Height = 624
    ExplicitWidth = 534
    ExplicitHeight = 624
    inherited pgcManutencao: TPageControl
      Width = 530
      Height = 620
      ExplicitWidth = 530
      ExplicitHeight = 620
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 522
        ExplicitHeight = 592
        inherited pnlDadosPrincipais: TPanel
          Width = 522
          Height = 592
          ExplicitWidth = 522
          ExplicitHeight = 592
          object grpConfiguracoes: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 152
            Width = 512
            Height = 366
            Align = alTop
            Caption = ' | Configura'#231#245'es Gerais | '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object Label4: TLabel
              Left = 346
              Top = 61
              Width = 71
              Height = 13
              Caption = 'Tipo Desc Item'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 423
              Top = 61
              Width = 79
              Height = 13
              Caption = 'Tipo Acr'#233's. Item'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 87
              Top = 18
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
            object Label11: TLabel
              Left = 272
              Top = 18
              Width = 128
              Height = 13
              Caption = 'Recalcular Vlr Forma Pagto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 10
              Top = 61
              Width = 64
              Height = 13
              Caption = 'Tipo de Frete'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 9
              Top = 18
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
            object Label7: TLabel
              Left = 424
              Top = 18
              Width = 66
              Height = 13
              Caption = 'Vers'#227'o Tablet'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 244
              Top = 61
              Width = 82
              Height = 13
              Caption = 'Tipo C'#225'lculo Item'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbPVC_TIPO_ACRESCIMO_ITEM: TJvDBComboBox
              Left = 423
              Top = 77
              Width = 79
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
              Left = 346
              Top = 77
              Width = 71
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
              TabOrder = 6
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
            object dbcbbPVC_ENVIA_DESCONTO_NOTA: TJvDBComboBox
              Left = 87
              Top = 34
              Width = 180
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
            object dbcbbPVC_RECALCULAR_FORMA_PAGTO: TJvDBComboBox
              Left = 273
              Top = 34
              Width = 145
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
            object dbcbbPVC_TIPO_FRETE: TJvDBComboBox
              Left = 10
              Top = 77
              Width = 228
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
              TabOrder = 4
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
            object chckPVC_DESTACA_TRANSPORTADOR_NF: TcxDBCheckBox
              Left = 10
              Top = 233
              Caption = 'Destacar Transp. na NF'
              DataBinding.DataField = 'PVC_DESTACA_TRANSPORTADOR_NF'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 14
            end
            object chckPVC_GERAR_OP: TcxDBCheckBox
              Left = 10
              Top = 255
              Caption = 'Gerar Ordem Produ'#231#227'o'
              DataBinding.DataField = 'PVC_GERAR_OP'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 15
            end
            object chckPVC_IMPORTAR_ITENS: TcxDBCheckBox
              Left = 10
              Top = 101
              Caption = 'Importar Pedido Compra'
              DataBinding.DataField = 'PVC_IMPORTAR_ITENS'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 8
            end
            object chckPVC_ENTREGAR_PARCIAL: TcxDBCheckBox
              Left = 10
              Top = 123
              Caption = 'Entregar Parcial'
              DataBinding.DataField = 'PVC_ENTREGAR_PARCIAL'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 9
            end
            object chckPVC_BLOQUEAR_FINANCEIRO: TcxDBCheckBox
              Left = 10
              Top = 145
              Caption = 'Bloquear Pend'#234'ncias Financeiras'
              DataBinding.DataField = 'PVC_BLOQUEAR_FINANCEIRO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 10
            end
            object chckPVC_BLOQUEAR_ESTOQUE: TcxDBCheckBox
              Left = 10
              Top = 277
              Caption = 'Bloquear Estoque Negativo'
              DataBinding.DataField = 'PVC_BLOQUEAR_ESTOQUE'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 16
            end
            object chkTodosPedidos: TcxCheckBox
              Left = 10
              Top = 167
              Caption = 'Mostrar Todos os Pedidos'
              ParentBackground = False
              ParentFont = False
              Properties.DisplayChecked = 'S'
              Properties.DisplayUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 11
              OnClick = chkTodosPedidosClick
            end
            object chkFiltrarUsuario: TcxCheckBox
              Left = 10
              Top = 299
              Caption = 'Filtrar Pedidos pelo usu'#225'rio logado'
              ParentBackground = False
              ParentFont = False
              Properties.DisplayChecked = 'S'
              Properties.DisplayUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 17
            end
            object dbedtPVC_PERCENTUAL_AJUSTE: TJvDBCalcEdit
              Left = 9
              Top = 34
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
            object chckPVC_INCLUIR_TABELA_SEM_ITEM: TcxDBCheckBox
              Left = 10
              Top = 189
              Caption = 'Incluir Item sem Tabela de Pre'#231'o'
              DataBinding.DataField = 'PVC_INCLUIR_TABELA_SEM_ITEM'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 12
            end
            object chckPVC_ALTERAR_TABELA_NO_ITEM: TcxDBCheckBox
              Left = 278
              Top = 189
              Caption = 'Alterar Tabela de Pre'#231'o no Item'
              DataBinding.DataField = 'PVC_ALTERAR_TABELA_NO_ITEM'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 24
            end
            object chckPVC_VENDA_MENOR_CUSTO: TcxDBCheckBox
              Left = 10
              Top = 211
              Caption = 'Bloquear Pre'#231'o Venda menor que Custo no Item'
              DataBinding.DataField = 'PVC_VENDA_MENOR_CUSTO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 13
            end
            object chckPVC_VALIDAR_FINANCA_GRAVAR: TcxDBCheckBox
              Left = 10
              Top = 321
              Caption = 'Validar Financeiro ao Gravar'
              DataBinding.DataField = 'PVC_VALIDAR_FINANCA_GRAVAR'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 18
            end
            object cxDBCheckBox1: TcxDBCheckBox
              Left = 10
              Top = 343
              Caption = 'Visualiza Bot'#227'o Impress'#227'o OS'
              DataBinding.DataField = 'PVC_BOTAO_IMPRESSAO_OS'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 19
            end
            object dbcbbPVC_VERSAO_TABLET: TJvDBComboBox
              Left = 424
              Top = 34
              Width = 78
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_VERSAO_TABLET'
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
              TabOrder = 3
              Values.Strings = (
                'A'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object chckPVC_ALTERA_DESCRICAO_ITEM: TcxDBCheckBox
              Left = 278
              Top = 211
              Caption = 'Alterar descri'#231#227'o do item'
              DataBinding.DataField = 'PVC_ALTERA_DESCRICAO_ITEM'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 25
            end
            object chckPVC_DESCONTO_PROMOCAO: TcxDBCheckBox
              Left = 278
              Top = 101
              Caption = 'Liberar Desconto Item de Promo'#231#227'o'
              DataBinding.DataField = 'PVC_DESCONTO_PROMOCAO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 20
            end
            object chckPVC_DESCONTO_CAPA_ITEM: TcxDBCheckBox
              Left = 278
              Top = 123
              Caption = 'Liberar aplicar desconto na Capa e no Item'
              DataBinding.DataField = 'PVC_DESCONTO_CAPA_ITEM'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 21
            end
            object dbcbbPVC_OPCAO_DESCONTO_ITEM: TJvDBComboBox
              Left = 244
              Top = 77
              Width = 96
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_OPCAO_DESCONTO_ITEM'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'UNITARIO'
                'TOTAL')
              ParentFont = False
              TabOrder = 5
              Values.Strings = (
                'P'
                'M')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object chckPVC_GERAR_NOTA_DEPOIS: TcxDBCheckBox
              Left = 278
              Top = 167
              Caption = 'Gerar NF-e separado do faturamento'
              DataBinding.DataField = 'PVC_GERAR_NOTA_DEPOIS'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 23
            end
            object chckPVC_REPETIR_PRODUTO: TcxDBCheckBox
              Left = 278
              Top = 145
              Caption = 'Liberar repetir produto. '
              DataBinding.DataField = 'PVC_REPETIR_PRODUTO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 22
            end
            object cxDBCheckBox4: TcxDBCheckBox
              Left = 278
              Top = 233
              Caption = 'Alterar Quantidade do Item'
              DataBinding.DataField = 'USU_PEDIDO_QUANTIDADE'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentBackground = False
              ParentFont = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = True
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 26
            end
            object cxDBCheckBox5: TcxDBCheckBox
              Left = 278
              Top = 255
              Caption = 'Alterar Valor Unit'#225'rio do Item'
              DataBinding.DataField = 'USU_PEDIDO_VALOR_UNITARIO'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = True
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 27
            end
            object chckUSU_PEDIDO_ALTERAR_VEND: TcxDBCheckBox
              Left = 278
              Top = 277
              Caption = 'Alterar Vendedor '
              DataBinding.DataField = 'USU_PEDIDO_ALTERAR_VEND'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = True
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 28
            end
            object chckUSU_PEDIDO_COMISSAO: TcxDBCheckBox
              Left = 278
              Top = 299
              Caption = 'Alterar Comiss'#227'o Vendedor'
              DataBinding.DataField = 'USU_PEDIDO_COMISSAO'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = True
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 29
            end
            object chckUSU_PEDIDO_FORMA_PGTO: TcxDBCheckBox
              Left = 278
              Top = 321
              Caption = 'Alterar Forma de Pagamento'
              DataBinding.DataField = 'USU_PEDIDO_FORMA_PGTO'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = True
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 30
            end
          end
          object grpImpressao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 512
            Height = 141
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
            object lbl4: TLabel
              Left = 176
              Top = 62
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
            object Label5: TLabel
              Left = 343
              Top = 62
              Width = 32
              Height = 13
              Caption = 'C'#243'pias'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 421
              Top = 62
              Width = 49
              Height = 13
              Caption = 'Tipo Folha'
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
              Width = 301
            end
            object btnArquivo: TBitBtn
              Left = 477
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
                'C'#211'DIGO'
                'SEQU'#202'NCIA'
                'GRUPO')
              ParentFont = False
              TabOrder = 3
              Values.Strings = (
                'DESCRICAO'
                'CODIGO'
                'SEQUENCIA'
                'GRUPO')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbchkPVC_OCULTAR_EMPRESA: TcxDBCheckBox
              Left = 9
              Top = 119
              Caption = 'N'#227'o mostrar dados empresa'
              DataBinding.DataField = 'PVC_OCULTAR_EMPRESA'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clWindowText
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 8
            end
            object chckPVC_MOSTRAR_IMPRESSAO: TcxDBCheckBox
              Left = 9
              Top = 100
              AutoSize = False
              Caption = 'Mostrar preview impress'#227'o'
              DataBinding.DataField = 'PVC_MOSTRAR_IMPRESSAO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentBackground = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clWindowText
              Style.TransparentBorder = True
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 7
              Height = 21
              Width = 158
            end
            object dbcbbPVC_MODELO_ETIQUETA: TJvDBComboBox
              Left = 176
              Top = 78
              Width = 161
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
              TabOrder = 4
              Values.Strings = (
                'R'
                'F')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPVC_COPIAS: TJvDBCalcEdit
              Left = 343
              Top = 78
              Width = 72
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 5
              DecimalPlacesAlwaysShown = False
              DataField = 'PVC_COPIAS'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
            end
            object dbcbbPVC_TIPO_FOLHA: TJvDBComboBox
              Left = 421
              Top = 78
              Width = 81
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PVC_TIPO_FOLHA'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'A4'
                'RAZ'#195'O'
                '')
              ParentFont = False
              TabOrder = 6
              Values.Strings = (
                'A'
                'R')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object grpVolume: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 521
            Width = 376
            Height = 66
            Margins.Top = 0
            Align = alLeft
            Caption = '| Dados do Volume  |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 2
            object lbl1: TLabel
              Left = 9
              Top = 20
              Width = 36
              Height = 13
              Caption = 'Esp'#233'cie'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 130
              Top = 20
              Width = 29
              Height = 13
              Caption = 'Marca'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 251
              Top = 20
              Width = 54
              Height = 13
              Caption = 'Numera'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPVC_ESPECIE: TcxDBTextEdit
              Left = 9
              Top = 36
              DataBinding.DataField = 'PVC_ESPECIE'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 115
            end
            object dbedtPVC_MARCA: TcxDBTextEdit
              Left = 130
              Top = 36
              DataBinding.DataField = 'PVC_MARCA'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 115
            end
            object dbedtPVC_NUMERACAO: TcxDBTextEdit
              Left = 251
              Top = 36
              DataBinding.DataField = 'PVC_NUMERACAO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 115
            end
          end
          object grpTemporizador: TGroupBox
            AlignWithMargins = True
            Left = 387
            Top = 524
            Width = 130
            Height = 63
            Align = alRight
            Caption = '| Atualizar a cada |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object lbl11: TLabel
              Left = 10
              Top = 20
              Width = 47
              Height = 13
              Caption = 'Segundos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPVC_TEMPO_ATUALIZACAO: TJvDBCalcEdit
              Left = 10
              Top = 36
              Width = 110
              Height = 21
              DecimalPlaces = 0
              DisplayFormat = ',0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxValue = 60.000000000000000000
              MinValue = 1.000000000000000000
              ParentFont = False
              TabOrder = 0
              Value = 1.000000000000000000
              DecimalPlacesAlwaysShown = False
              DataField = 'PVC_TEMPO_ATUALIZACAO'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
            end
          end
        end
      end
      object tsFormasPgto: TTabSheet
        Caption = 'Liberar Formas Pgto'
        ImageIndex = 1
        object pnlIncricaoST: TPanel
          Left = 0
          Top = 0
          Width = 522
          Height = 592
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object cxgrdTributos: TcxGrid
            AlignWithMargins = True
            Left = 8
            Top = 80
            Width = 506
            Height = 504
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvw4: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMPedidoVenda.dsLISTA_PGTO_LIB
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PRDG_GRADE'
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.HideSelection = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              Styles.Selection = cxstylCorSel
              object cxgrdbclmncxgrdbtblvw4PVPL_FORMA_PGTO: TcxGridDBColumn
                Caption = 'C'#243'digo'
                DataBinding.FieldName = 'PVPL_FORMA_PGTO'
              end
              object cxgrdbclmncxgrdbtblvw4FPG_DESCRICAO: TcxGridDBColumn
                Caption = 'Descri'#231#227'o Forma de Pagamento'
                DataBinding.FieldName = 'FPG_DESCRICAO'
                Width = 402
              end
            end
            object cxgrdlvl5: TcxGridLevel
              GridView = cxgrdbtblvw4
            end
          end
          object pnl4: TPanel
            Left = 5
            Top = 2
            Width = 512
            Height = 75
            Align = alTop
            TabOrder = 1
            object grp6: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 504
              Height = 67
              Align = alClient
              Caption = '| Informar as Formas de Pagamento que n'#227'o ser'#227'o bloqueadas |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl9: TLabel
                Left = 11
                Top = 23
                Width = 102
                Height = 13
                Caption = 'Forma de Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object btnExcluirRegistro: TBitBtn
                Left = 469
                Top = 39
                Width = 25
                Height = 21
                Hint = 'Deletar registro selecionado'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000C40E0000C40E00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FF00009A00009AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00009A0000
                  9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                  00009A174AFD103BF400009AFF00FFFF00FFFF00FFFF00FF00009A002CF80031
                  FE00009AFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A2A2A26B6B6BFF00FFFF
                  00FFFF00FFFF00FF6B6B6B9999999999996B6B6BFF00FFFF00FFFF00FFFF00FF
                  00009A1A47F81A4CFF103BF400009AFF00FFFF00FF00009A002CF60031FE002C
                  F600009AFF00FFFF00FFFF00FFFF00FF6B6B6BA2A2A2A9A9A9A2A2A26B6B6BFF
                  00FFFF00FF6B6B6B9999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FF
                  FF00FF00009A1C47F61A4CFF103BF400009A00009A002CF80031FE002CF60000
                  9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9A9A9A2A2A26B
                  6B6B6B6B6B9999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF00009A1D48F61D50FF103DFB0031FE0031FE002CF600009AFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA2A2A2A9A9A9A2
                  A2A2A2A2A29999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FF00009A1A4CFF1342FF103DFB0733F600009AFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9
                  A9A9A2A2A29999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FF00009A214CF81A4CFF1A47F81342FF00009AFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9
                  A9A9A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF00009A2E5BF92E5BF9214CF8214CF81D50FF1D48F600009AFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1
                  B1B1A9A9A9B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FF00009A3664FA386BFF2E5BF900009A00009A2550F41D50FF2550F40000
                  9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1BEBEBEA9A9A96B
                  6B6B6B6B6BA9A9A9B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                  00009A4071FA4071FA325DF100009AFF00FFFF00FF00009A2550F42659FF214C
                  F800009AFF00FFFF00FFFF00FFFF00FF6B6B6BBEBEBEBEBEBEA9A9A96B6B6BFF
                  00FFFF00FF6B6B6BA2A2A2B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FF
                  00009A497AFC3B66F300009AFF00FFFF00FFFF00FFFF00FF00009A2550F41D50
                  FF00009AFF00FFFF00FFFF00FFFF00FF6B6B6BBEBEBEB1B1B16B6B6BFF00FFFF
                  00FFFF00FFFF00FF6B6B6BA9A9A9B1B1B16B6B6BFF00FFFF00FFFF00FFFF00FF
                  FF00FF00009A00009AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00009A0000
                  9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                TabOrder = 1
                OnClick = btnExcluirRegistroClick
              end
              object btnIncluirRegistro: TBitBtn
                Left = 442
                Top = 39
                Width = 25
                Height = 21
                Hint = 'Incluir registro'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                  6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                  0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                  DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                  76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                  1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                  99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                  76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                  A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                  DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                  08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                  0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                  DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                  6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                TabOrder = 0
                OnClick = btnIncluirRegistroClick
              end
              object edtCodigoFormaPgto: TJvComboEdit
                Left = 11
                Top = 39
                Width = 57
                Height = 21
                Alignment = taCenter
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000120B0000120B00000000000000000000FF00FF314B62
                  AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
                  325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
                  106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
                  379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
                  00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
                  9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
                  A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
                  FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
                  DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
                  FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
                  D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
                  F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
                  C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
                  FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
                  DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
                  B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
                  FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
                  D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
                  C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
                  BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
                  F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
                  A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
                  E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
                  6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
                  9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                TabOrder = 2
                Text = ''
                OnButtonClick = edtCodigoFormaPgtoButtonClick
                OnExit = edtCodigoFormaPgtoExit
              end
              object edtDescricaoFormaPgto: TcxTextEdit
                Left = 71
                Top = 39
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 3
                Width = 370
              end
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
    Left = 32
    Top = 696
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 216
    Top = 312
    PixelsPerInch = 96
  end
  object dlgOpenPicPicture: TOpenPictureDialog
    Filter = 'All (*.fr3)|*.fr3'
    Left = 330
    Top = 65527
  end
end
