inherited frmManClienteConfig: TfrmManClienteConfig
  Caption = 'Configura'#231#227'o de Cliente'
  ClientHeight = 261
  ClientWidth = 596
  ExplicitWidth = 608
  ExplicitHeight = 299
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 201
    Width = 596
    ExplicitTop = 200
    ExplicitWidth = 592
    inherited btnCancelar: TcxButton
      Left = 291
      LookAndFeel.SkinName = ''
      ExplicitLeft = 287
    end
    inherited btnConfirmar: TcxButton
      Left = 392
      LookAndFeel.SkinName = ''
      ExplicitLeft = 388
    end
    inherited btnFechar: TcxButton
      Left = 493
      LookAndFeel.SkinName = ''
      ExplicitLeft = 489
    end
  end
  inherited pnlDados: TPanel
    Width = 596
    Height = 201
    ExplicitWidth = 592
    ExplicitHeight = 200
    inherited pgcManutencao: TPageControl
      Width = 592
      Height = 197
      ExplicitWidth = 588
      ExplicitHeight = 196
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 584
        ExplicitHeight = 169
        inherited pnlDadosPrincipais: TPanel
          Width = 584
          Height = 169
          ExplicitWidth = 580
          ExplicitHeight = 168
          object pnlConfig1: TPanel
            Left = 2
            Top = 2
            Width = 580
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitWidth = 576
            object grpImpressaoConfig: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 181
              Height = 69
              Align = alLeft
              Caption = '| Impress'#227'o |'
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
                Width = 88
                Height = 13
                Caption = 'Tipo de Impress'#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbCLIC_TIPO_IMPRESSAO: TJvDBComboBox
                Left = 10
                Top = 37
                Width = 161
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'CLIC_TIPO_IMPRESSAO'
                DataSource = DMCliente.dsCLIENTE_CONFIG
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
            end
            object grpMostrar: TGroupBox
              AlignWithMargins = True
              Left = 194
              Top = 7
              Width = 168
              Height = 69
              Align = alLeft
              Caption = '| Mostrar | '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object lbl11: TLabel
                Left = 10
                Top = 17
                Width = 38
                Height = 13
                Caption = 'Preview'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl12: TLabel
                Left = 87
                Top = 17
                Width = 54
                Height = 13
                Caption = 'Impressora'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbCLIC_MOSTRAR_PREVIEW: TJvDBComboBox
                Left = 10
                Top = 33
                Width = 71
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'CLIC_MOSTRAR_PREVIEW'
                DataSource = DMCliente.dsCLIENTE_CONFIG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  'SIM'
                  'NAO')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'S'
                  'N')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbcbbCLIC_MOSTRAR_IMP: TJvDBComboBox
                Left = 87
                Top = 33
                Width = 71
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'CLIC_MOSTRAR_IMP'
                DataSource = DMCliente.dsCLIENTE_CONFIG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  'SIM'
                  'NAO')
                ParentFont = False
                TabOrder = 1
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'S'
                  'N')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
            end
            object grpFiltrar: TGroupBox
              AlignWithMargins = True
              Left = 368
              Top = 7
              Width = 121
              Height = 69
              Align = alRight
              Caption = '| Filtrar |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              ExplicitLeft = 364
              object chckCLIC_IMP_CUPOM: TcxDBCheckBox
                Left = 10
                Top = 15
                Caption = 'Cupom Fiscal'
                DataBinding.DataField = 'CLIC_IMP_CUPOM'
                DataBinding.DataSource = DMCliente.dsCLIENTE_CONFIG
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
                TabOrder = 0
              end
              object chckCLIC_IMP_ORCAMENTO: TcxDBCheckBox
                Left = 10
                Top = 31
                Caption = 'Or'#231'amento'
                DataBinding.DataField = 'CLIC_IMP_ORCAMENTO'
                DataBinding.DataSource = DMCliente.dsCLIENTE_CONFIG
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
                TabOrder = 1
              end
              object chckCLIC_IMP_PEDIDO_VENDA: TcxDBCheckBox
                Left = 10
                Top = 47
                Caption = 'Pedido Venda'
                DataBinding.DataField = 'CLIC_IMP_PEDIDO_VENDA'
                DataBinding.DataSource = DMCliente.dsCLIENTE_CONFIG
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
                TabOrder = 2
              end
            end
            object GroupBox1: TGroupBox
              AlignWithMargins = True
              Left = 495
              Top = 7
              Width = 78
              Height = 69
              Align = alRight
              Caption = '| Validar | '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              ExplicitLeft = 491
              DesignSize = (
                78
                69)
              object Label1: TLabel
                Left = 10
                Top = 17
                Width = 38
                Height = 13
                Caption = 'Campos'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbCLIC_VALIDAR_CAMPOS: TJvDBComboBox
                Left = 10
                Top = 33
                Width = 58
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'CLIC_VALIDAR_CAMPOS'
                DataSource = DMCliente.dsCLIENTE_CONFIG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Anchors = [akLeft, akTop, akRight]
                Items.Strings = (
                  'SIM'
                  'NAO')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'S'
                  'N')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
            end
          end
          object pnlConfig2: TPanel
            Left = 2
            Top = 85
            Width = 580
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            ExplicitWidth = 576
            object grpImpressao: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 566
              Height = 69
              Align = alClient
              Caption = '| Arquivo do Recibo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 562
              DesignSize = (
                566
                69)
              object lbl6: TLabel
                Left = 10
                Top = 21
                Width = 322
                Height = 13
                Caption = 'Caminho do Arquivo (ImpressaoTicketItensCompradosClientes.Fr3)'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtCLIC_ARQUIVO_IMPRESSAO: TcxDBTextEdit
                Left = 10
                Top = 37
                Anchors = [akLeft, akTop, akRight]
                DataBinding.DataField = 'CLIC_ARQUIVO_IMPRESSAO'
                DataBinding.DataSource = DMCliente.dsCLIENTE_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                StyleFocused.BorderColor = clWindowFrame
                StyleFocused.BorderStyle = ebs3D
                TabOrder = 0
                ExplicitWidth = 516
                Width = 520
              end
              object btnArquivo: TBitBtn
                Left = 531
                Top = 35
                Width = 25
                Height = 25
                Anchors = [akLeft, akTop, akRight]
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
                OnClick = btnArquivoClick
                ExplicitWidth = 21
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 104
    Top = 408
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 104
    Top = 456
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 104
    Top = 512
    PixelsPerInch = 96
  end
  object dlgOpenPicPicture: TOpenPictureDialog
    Filter = 'All (*.fr3)|*.fr3'
    Left = 466
    Top = 207
  end
end
