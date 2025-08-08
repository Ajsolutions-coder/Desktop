inherited FrmManPedidoVendaConfig: TFrmManPedidoVendaConfig
  Caption = 'Configura'#231#227'o da Guia'
  ClientHeight = 181
  ClientWidth = 534
  ExplicitWidth = 540
  ExplicitHeight = 210
  PixelsPerInch = 96
  TextHeight = 13
  object lbl7: TLabel [0]
    Left = 264
    Top = 264
    Width = 16
    Height = 13
    Caption = 'lbl7'
  end
  inherited pnlControles: TPanel
    Top = 121
    Width = 534
    ExplicitTop = 503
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
      Visible = False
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
  end
  inherited pnlDados: TPanel
    Width = 534
    Height = 121
    ExplicitWidth = 534
    ExplicitHeight = 503
    inherited pgcManutencao: TPageControl
      Width = 530
      Height = 117
      ExplicitWidth = 530
      ExplicitHeight = 499
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 522
        ExplicitHeight = 471
        inherited pnlDadosPrincipais: TPanel
          Width = 522
          Height = 89
          ExplicitWidth = 522
          ExplicitHeight = 471
          object grpConfiguracoes: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 10000
            Width = 512
            Height = 253
            Caption = ' | Configura'#231#245'es Gerais | '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            Visible = False
            object Label4: TLabel
              Left = 244
              Top = 61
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
              Left = 376
              Top = 61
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
            object dbcbbPVC_TIPO_ACRESCIMO_ITEM: TJvDBComboBox
              Left = 376
              Top = 77
              Width = 126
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
            object dbcbbPVC_TIPO_DESCONTO_ITEM: TJvDBComboBox
              Left = 244
              Top = 77
              Width = 126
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
              TabOrder = 5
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
              Top = 239
              Caption = 'Destacar Transp. na NF'
              DataBinding.DataField = 'PVC_DESTACA_TRANSPORTADOR_NF'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              Width = 215
            end
            object chckPVC_GERAR_OP: TcxDBCheckBox
              Left = 287
              Top = 101
              Caption = 'Gerar Ordem Produ'#231#227'o'
              DataBinding.DataField = 'PVC_GERAR_OP'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              Width = 215
            end
            object chckPVC_IMPORTAR_ITENS: TcxDBCheckBox
              Left = 10
              Top = 101
              Caption = 'Importar Pedido Compra'
              DataBinding.DataField = 'PVC_IMPORTAR_ITENS'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              TabOrder = 7
              Width = 215
            end
            object chckPVC_ENTREGAR_PARCIAL: TcxDBCheckBox
              Left = 10
              Top = 124
              Caption = 'Entregar Parcial'
              DataBinding.DataField = 'PVC_ENTREGAR_PARCIAL'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              Width = 215
            end
            object chckPVC_BLOQUEAR_FINANCEIRO: TcxDBCheckBox
              Left = 10
              Top = 147
              Caption = 'Bloquear Pend'#234'ncias Financeiras'
              DataBinding.DataField = 'PVC_BLOQUEAR_FINANCEIRO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              TabOrder = 11
              Width = 215
            end
            object chckPVC_BLOQUEAR_ESTOQUE: TcxDBCheckBox
              Left = 287
              Top = 124
              Caption = 'Bloquear Estoque Negativo'
              DataBinding.DataField = 'PVC_BLOQUEAR_ESTOQUE'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              Width = 215
            end
            object chkTodosPedidos: TcxCheckBox
              Left = 10
              Top = 170
              Caption = 'Mostrar Todos os Pedidos'
              ParentFont = False
              Properties.DisplayChecked = 'S'
              Properties.DisplayUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 13
              OnClick = chkTodosPedidosClick
              Width = 215
            end
            object chkFiltrarUsuario: TcxCheckBox
              Left = 287
              Top = 147
              Caption = 'Filtrar Pedidos pelo usu'#225'rio logado'
              ParentFont = False
              Properties.DisplayChecked = 'S'
              Properties.DisplayUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 14
              Width = 215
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
              Top = 193
              Caption = 'Incluir Item sem Tabela de Pre'#231'o'
              DataBinding.DataField = 'PVC_INCLUIR_TABELA_SEM_ITEM'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              Width = 215
            end
            object chckPVC_ALTERAR_TABELA_NO_ITEM: TcxDBCheckBox
              Left = 287
              Top = 170
              Caption = 'Alterar Tabela de Pre'#231'o no Item'
              DataBinding.DataField = 'PVC_ALTERAR_TABELA_NO_ITEM'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              Width = 215
            end
            object chckPVC_VENDA_MENOR_CUSTO: TcxDBCheckBox
              Left = 10
              Top = 216
              Caption = 'Bloquear Pre'#231'o Venda menor que Custo no Item'
              DataBinding.DataField = 'PVC_VENDA_MENOR_CUSTO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              TabOrder = 17
              Width = 271
            end
            object chckPVC_VALIDAR_FINANCA_GRAVAR: TcxDBCheckBox
              Left = 287
              Top = 193
              Caption = 'Validar Financeiro ao Gravar'
              DataBinding.DataField = 'PVC_VALIDAR_FINANCA_GRAVAR'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              Width = 215
            end
            object cxDBCheckBox1: TcxDBCheckBox
              Left = 287
              Top = 216
              Caption = 'Visualiza Bot'#227'o Impress'#227'o OS'
              DataBinding.DataField = 'PVC_BOTAO_IMPRESSAO_OS'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              Width = 215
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
              Left = 287
              Top = 239
              Caption = 'Alterar descri'#231#227'o do item'
              DataBinding.DataField = 'PVC_ALTERA_DESCRICAO_ITEM'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              Width = 215
            end
          end
          object grpImpressao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 512
            Height = 76
            Align = alTop
            Caption = '| Impress'#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl6: TLabel
              Left = 10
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
            object dbcbbPVC_TIPO_IMPRESSAO: TJvDBComboBox
              Left = 9
              Top = 1000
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
              Visible = False
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPVC_ARQUIVO_IMPRESSAO: TcxDBTextEdit
              Left = 10
              Top = 37
              DataBinding.DataField = 'PVC_ARQUIVO_IMPRESSAO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 1
              Width = 467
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
              Top = 1000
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
              Visible = False
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbchkPVC_OCULTAR_EMPRESA: TcxDBCheckBox
              Left = 9
              Top = 10000
              Caption = 'N'#227'o mostrar dados empresa'
              DataBinding.DataField = 'PVC_OCULTAR_EMPRESA'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              Visible = False
              Width = 174
            end
            object chckPVC_MOSTRAR_IMPRESSAO: TcxDBCheckBox
              Left = 9
              Top = 10000
              AutoSize = False
              Caption = 'Mostrar preview impress'#227'o'
              DataBinding.DataField = 'PVC_MOSTRAR_IMPRESSAO'
              DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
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
              TabOrder = 7
              Visible = False
              Height = 21
              Width = 158
            end
            object dbcbbPVC_MODELO_ETIQUETA: TJvDBComboBox
              Left = 176
              Top = 10000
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
              Visible = False
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPVC_COPIAS: TJvDBCalcEdit
              Left = 343
              Top = 10000
              Width = 72
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 5
              Visible = False
              DecimalPlacesAlwaysShown = False
              DataField = 'PVC_COPIAS'
              DataSource = DMPedidoVenda.dsPEDIDO_VENDA_CONFIG
            end
            object dbcbbPVC_TIPO_FOLHA: TJvDBComboBox
              Left = 421
              Top = 10000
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
              Visible = False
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
            Top = 10000
            Width = 512
            Height = 58
            Margins.Top = 0
            Caption = '| Dados do Volume  |                    '
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 2
            Visible = False
            object lbl1: TLabel
              Left = 9
              Top = 16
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
              Left = 159
              Top = 16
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
              Left = 309
              Top = 16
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
              Top = 32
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
              Width = 144
            end
            object dbedtPVC_MARCA: TcxDBTextEdit
              Left = 159
              Top = 32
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
              Width = 144
            end
            object dbedtPVC_NUMERACAO: TcxDBTextEdit
              Left = 309
              Top = 32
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
              Width = 144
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
    Top = 496
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 136
    Top = 504
    PixelsPerInch = 96
  end
  object dlgOpenPicPicture: TOpenPictureDialog
    Filter = 'All (*.fr3)|*.fr3'
    Left = 330
    Top = 65527
  end
end
