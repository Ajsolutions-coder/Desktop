inherited frmManBorderoRecebimentoConf: TfrmManBorderoRecebimentoConf
  Caption = 'Configura'#231#227'o de Border'#244' de Recebimentos'
  ClientHeight = 418
  ClientWidth = 703
  ExplicitWidth = 709
  ExplicitHeight = 447
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 372
    Width = 703
    ExplicitTop = 393
    ExplicitWidth = 703
    inherited btnFechar: TBitBtn
      Left = 571
      ExplicitLeft = 571
    end
    inherited btnCancelar: TBitBtn
      Left = 442
      ExplicitLeft = 442
    end
    inherited btnConfirmar: TBitBtn
      Left = 570
      ExplicitLeft = 570
    end
  end
  inherited pnlDados: TPanel
    Width = 703
    Height = 372
    ExplicitWidth = 703
    ExplicitHeight = 393
    inherited pgcManutencao: TPageControl
      Width = 699
      Height = 368
      ExplicitWidth = 699
      ExplicitHeight = 389
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 691
        ExplicitHeight = 361
        inherited pnlDadosPrincipais: TPanel
          Width = 691
          Height = 340
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 691
          ExplicitHeight = 361
          object pnl1: TPanel
            Left = 5
            Top = 5
            Width = 681
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpMostrar: TGroupBox
              AlignWithMargins = True
              Left = 151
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
              object dbcbbECF_ORCAMENTO_MOSTRAR_PREVIEW: TJvDBComboBox
                Left = 10
                Top = 33
                Width = 71
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'BRC_MOSTRAR_PREVIEW'
                DataSource = DMBorderoRecebimento.dsBORDERO_RECEBIMENTO_CONFIG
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
              object dbcbbECF_ORCAMENTO_MOSTRAR_IMP: TJvDBComboBox
                Left = 87
                Top = 33
                Width = 71
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'BRC_MOSTRAR_IMPRESSORA'
                DataSource = DMBorderoRecebimento.dsBORDERO_RECEBIMENTO_CONFIG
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
            object grpImpressaoConfig: TGroupBox
              AlignWithMargins = True
              Left = 325
              Top = 7
              Width = 349
              Height = 69
              Align = alLeft
              Caption = '| Configura'#231#245'es de Impress'#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object lbl1: TLabel
                Left = 261
                Top = 21
                Width = 66
                Height = 13
                Caption = 'Imprimir Itens'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 177
                Top = 21
                Width = 73
                Height = 13
                Caption = 'Imprimir Recibo'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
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
              object dbcbbBRC_TIPO_IMPRESSAO: TJvDBComboBox
                Left = 10
                Top = 37
                Width = 161
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'BRC_TIPO_IMPRESSAO'
                DataSource = DMBorderoRecebimento.dsBORDERO_RECEBIMENTO_CONFIG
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
              object dbcbbBRC_IMPRIME_RECIBO: TJvDBComboBox
                Left = 177
                Top = 37
                Width = 78
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'BRC_IMPRIME_RECIBO'
                DataSource = DMBorderoRecebimento.dsBORDERO_RECEBIMENTO_CONFIG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'SIM'
                  'NAO')
                ParentFont = False
                TabOrder = 1
                Values.Strings = (
                  'S'
                  'N')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbcbbBRC_IMPRIME_ITENS_DOCUMENTO: TJvDBComboBox
                Left = 261
                Top = 37
                Width = 78
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'BRC_IMPRIME_ITENS_DOCUMENTO'
                DataSource = DMBorderoRecebimento.dsBORDERO_RECEBIMENTO_CONFIG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'SIM'
                  'NAO')
                ParentFont = False
                TabOrder = 2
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
            object grpTipo: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 138
              Height = 69
              Align = alLeft
              Caption = '| Tipo Recebimento | '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl4: TLabel
                Left = 10
                Top = 17
                Width = 31
                Height = 13
                Caption = 'Op'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbBRC_TIPO_RECEBIMENTO: TJvDBComboBox
                Left = 10
                Top = 33
                Width = 118
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'BRC_TIPO_RECEBIMENTO'
                DataSource = DMBorderoRecebimento.dsBORDERO_RECEBIMENTO_CONFIG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  'ANTIGO'
                  'NOVO')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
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
          object pnl2: TPanel
            Left = 5
            Top = 88
            Width = 681
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object grpImpressao: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 667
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
              object dbedtBRC_ARQUIVO_IMPRESSAO: TcxDBTextEdit
                Left = 10
                Top = 37
                DataBinding.DataField = 'BRC_ARQUIVO_IMPRESSAO'
                DataBinding.DataSource = DMBorderoRecebimento.dsBORDERO_RECEBIMENTO_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                StyleFocused.BorderColor = clWindowFrame
                StyleFocused.BorderStyle = ebs3D
                TabOrder = 0
                Width = 622
              end
              object btnArquivo: TBitBtn
                Left = 632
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
                TabOrder = 1
                OnClick = btnArquivoClick
              end
            end
          end
          object pnl3: TPanel
            Left = 5
            Top = 171
            Width = 681
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 2
            object grpItens: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 667
              Height = 69
              Align = alClient
              Caption = '| Arquivo de Itens Comprados |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl2: TLabel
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
              object dbedtBRC_ARQUIVO_IMPRESSAO_ITENS: TcxDBTextEdit
                Left = 10
                Top = 37
                DataBinding.DataField = 'BRC_ARQUIVO_IMPRESSAO_ITENS'
                DataBinding.DataSource = DMBorderoRecebimento.dsBORDERO_RECEBIMENTO_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                StyleFocused.BorderColor = clWindowFrame
                StyleFocused.BorderStyle = ebs3D
                TabOrder = 0
                Width = 622
              end
              object btnArquivoItensComprados: TBitBtn
                Left = 632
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
                TabOrder = 1
                OnClick = btnArquivoItensCompradosClick
              end
            end
          end
          object pnl4: TPanel
            Left = 5
            Top = 254
            Width = 681
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 3
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 667
              Height = 69
              Align = alClient
              Caption = '| Arquivo do Restante |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl7: TLabel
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
              object dbedtBRC_ARQUIVO_IMPRESSAO_RESTANTE: TcxDBTextEdit
                Left = 10
                Top = 37
                DataBinding.DataField = 'BRC_ARQUIVO_IMPRESSAO_RESTANTE'
                DataBinding.DataSource = DMBorderoRecebimento.dsBORDERO_RECEBIMENTO_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                StyleFocused.BorderColor = clWindowFrame
                StyleFocused.BorderStyle = ebs3D
                TabOrder = 0
                Width = 622
              end
              object btnArquivoRestante: TBitBtn
                Left = 632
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
                TabOrder = 1
                OnClick = btnArquivoRestanteClick
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 240
    Top = 438
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 336
    Top = 438
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 424
    Top = 438
    PixelsPerInch = 96
  end
  object dlgOpenPicPicture: TOpenPictureDialog
    Filter = 'All (*.fr3)|*.fr3'
    Left = 578
    Top = 438
  end
end
