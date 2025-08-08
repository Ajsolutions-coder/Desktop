inherited frmManBorderoRecebimentoConf: TfrmManBorderoRecebimentoConf
  Caption = 'Configura'#231#227'o de Border'#244' de Recebimentos'
  ClientHeight = 515
  ClientWidth = 834
  ExplicitWidth = 846
  ExplicitHeight = 553
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 455
    Width = 834
    ExplicitTop = 442
    ExplicitWidth = 830
    object lblTipoRecebimento: TLabel [0]
      Left = 2
      Top = 2
      Width = 527
      Height = 56
      Align = alLeft
      Alignment = taCenter
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      WordWrap = True
      ExplicitHeight = 42
    end
    inherited btnCancelar: TcxButton
      Left = 529
      LookAndFeel.SkinName = ''
      ExplicitLeft = 525
    end
    inherited btnConfirmar: TcxButton
      Left = 630
      LookAndFeel.SkinName = ''
      ExplicitLeft = 626
    end
    inherited btnFechar: TcxButton
      Left = 731
      LookAndFeel.SkinName = ''
      ExplicitLeft = 727
    end
  end
  inherited pnlDados: TPanel
    Width = 834
    Height = 455
    ExplicitWidth = 830
    ExplicitHeight = 442
    inherited pgcManutencao: TPageControl
      Width = 830
      Height = 451
      ExplicitWidth = 826
      ExplicitHeight = 438
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 822
        ExplicitHeight = 423
        inherited pnlDadosPrincipais: TPanel
          Width = 822
          Height = 423
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 818
          ExplicitHeight = 410
          object pnl1: TPanel
            Left = 5
            Top = 5
            Width = 812
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitWidth = 808
            object grpMostrar: TGroupBox
              AlignWithMargins = True
              Left = 284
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
              TabOrder = 2
              object lbl11: TLabel
                Left = 10
                Top = 21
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
                Top = 21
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
                Top = 37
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
                Top = 37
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
              Left = 458
              Top = 7
              Width = 350
              Height = 69
              Align = alLeft
              Caption = '| Configura'#231#245'es de Impress'#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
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
              Width = 204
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
                Top = 21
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
                Top = 37
                Width = 184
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
                  'RESTANTE EM UMA NOTA'
                  'BX AT'#201' O VLR PG MOD 1 '
                  'BX AT'#201' O VLR PG MOD 2 ')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'A'
                  'N'
                  'B')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
                OnChange = dbcbbBRC_TIPO_RECEBIMENTOChange
              end
            end
            object grpVencimento: TGroupBox
              AlignWithMargins = True
              Left = 217
              Top = 7
              Width = 61
              Height = 69
              Align = alLeft
              Caption = '| Vcto |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBackground = False
              ParentColor = False
              ParentFont = False
              TabOrder = 1
              object lbl10: TLabel
                Left = 8
                Top = 21
                Width = 20
                Height = 13
                Caption = 'Dias'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object dbcbbBRC_VENCIMENTO: TJvDBComboBox
                Left = 10
                Top = 37
                Width = 41
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'BRC_VENCIMENTO'
                DataSource = DMBorderoRecebimento.dsBORDERO_RECEBIMENTO_CONFIG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  '0'
                  '30')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  '0'
                  '30')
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
            Width = 812
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            ExplicitWidth = 808
            object grpImpressao: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 798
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
              ExplicitWidth = 794
              object lbl6: TLabel
                Left = 10
                Top = 21
                Width = 237
                Height = 13
                Caption = 'Caminho do Arquivo (ImpressaoTicketRecibo.Fr3)'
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
                Width = 752
              end
              object btnArquivo: TBitBtn
                Left = 762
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
            Width = 812
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 2
            ExplicitWidth = 808
            object grpItens: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 798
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
              ExplicitWidth = 794
              object lbl2: TLabel
                Left = 10
                Top = 21
                Width = 262
                Height = 13
                Caption = 'Caminho do Arquivo (ImpressaoTicketReciboItens.Fr3)'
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
                Width = 752
              end
              object btnArquivoItensComprados: TBitBtn
                Left = 762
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
            Width = 812
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 3
            ExplicitWidth = 808
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 798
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
              ExplicitWidth = 794
              object lbl7: TLabel
                Left = 10
                Top = 21
                Width = 281
                Height = 13
                Caption = 'Caminho do Arquivo (ImpressaoTicketReciboRestante.Fr3)'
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
                Width = 752
              end
              object btnArquivoRestante: TBitBtn
                Left = 762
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
          object Panel4: TPanel
            Left = 5
            Top = 337
            Width = 812
            Height = 81
            Align = alClient
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBackground = False
            TabOrder = 4
            ExplicitWidth = 808
            ExplicitHeight = 68
            object GroupBox3: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 381
              Height = 67
              Align = alLeft
              Caption = ' | Configura'#231#227'o de Impress'#227'o Extra | '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitHeight = 54
              object Label1: TLabel
                Left = 10
                Top = 21
                Width = 51
                Height = 13
                Caption = 'Print Mode'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbECF_IMPRIMIR_PRINT_MODE: TJvDBComboBox
                Left = 10
                Top = 37
                Width = 361
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'ECF_IMPRIMIR_PRINT_MODE'
                DataSource = DMOrcamentoConfig.dsTB_ECF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  'DEFAULT - (PADRAO)'
                  'SPLIT BIG PAGES - (DIVIDIR PAGINA GRANDE)'
                  'JOIN SMALL PAGES - (JUNTAR PEQUENAS PAGINAS)'
                  'SCALE - (REGUA)')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  '0'
                  '1'
                  '2'
                  '3')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
            end
            object grpRestante: TGroupBox
              AlignWithMargins = True
              Left = 394
              Top = 7
              Width = 255
              Height = 67
              Align = alLeft
              Caption = '| Descri'#231#227'o restante das notinhas |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ExplicitHeight = 54
              object dbedtBRC_DESCRICAO_RESTANTE: TcxDBTextEdit
                Left = 10
                Top = 37
                DataBinding.DataField = 'BRC_DESCRICAO_RESTANTE'
                DataBinding.DataSource = DMBorderoRecebimento.dsBORDERO_RECEBIMENTO_CONFIG
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 0
                Width = 235
              end
            end
            object grpPlanoContas: TGroupBox
              AlignWithMargins = True
              Left = 655
              Top = 7
              Width = 150
              Height = 67
              Align = alClient
              Caption = '| Plano de Contas | '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              ExplicitWidth = 146
              ExplicitHeight = 54
              object Label2: TLabel
                Left = 10
                Top = 20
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
              object dbcbbBRC_LOCAL_PLANO_CONTAS: TJvDBComboBox
                Left = 10
                Top = 36
                Width = 130
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'BRC_LOCAL_PLANO_CONTAS'
                DataSource = DMBorderoRecebimento.dsBORDERO_RECEBIMENTO_CONFIG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  'BORDERO'
                  'CADASTRO')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'B'
                  'C')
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
