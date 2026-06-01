inherited FrmManOrdemServicoConf: TFrmManOrdemServicoConf
  Caption = 'Manuten'#231#227'o de Configura'#231#245'es de OS'
  ClientHeight = 408
  ClientWidth = 537
  ExplicitWidth = 553
  ExplicitHeight = 447
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 348
    Width = 537
    ExplicitTop = 348
    ExplicitWidth = 537
    inherited btnCancelar: TcxButton
      Left = 232
      LookAndFeel.SkinName = ''
      ExplicitLeft = 232
    end
    inherited btnConfirmar: TcxButton
      Left = 333
      LookAndFeel.SkinName = ''
      ExplicitLeft = 333
    end
    inherited btnFechar: TcxButton
      Left = 434
      LookAndFeel.SkinName = ''
      ExplicitLeft = 434
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 537
    Height = 348
    ExplicitLeft = -8
    ExplicitTop = 24
    ExplicitWidth = 537
    ExplicitHeight = 348
    inherited pgcManutencao: TcxPageControl
      Width = 533
      Height = 344
      ExplicitTop = 2
      ExplicitWidth = 533
      ExplicitHeight = 344
      ClientRectBottom = 344
      ClientRectRight = 533
      inherited tsDadosPrincipais: TcxTabSheet
        ExplicitTop = 24
        ExplicitWidth = 533
        ExplicitHeight = 320
        inherited pnlDadosPrincipais: TPanel
          Width = 533
          Height = 320
          ExplicitTop = 0
          ExplicitWidth = 533
          ExplicitHeight = 320
          object grpImpressao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 523
            Height = 72
            Align = alTop
            Caption = '| Impress'#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 10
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
            object lbl7: TLabel
              Left = 177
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
              Left = 10
              Top = 37
              Width = 161
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'OSC_TIPO_IMPRESSAO'
              DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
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
              Left = 177
              Top = 37
              DataBinding.DataField = 'OSC_ARQUIVO_IMPRESSAO'
              DataBinding.DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 1
              Width = 301
            end
            object btnArquivo: TBitBtn
              Left = 479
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
          end
          object grpEstoque: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 83
            Width = 523
            Height = 72
            Align = alTop
            Caption = '| Estoque Produto |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object lbl4: TLabel
              Left = 9
              Top = 21
              Width = 83
              Height = 13
              Caption = 'Produto Acabado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 176
              Top = 21
              Width = 57
              Height = 13
              Caption = 'Composi'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 343
              Top = 21
              Width = 74
              Height = 13
              Caption = 'Produto Normal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbOSC_ESTOQUE_PROD_ACABADO: TJvDBComboBox
              Left = 10
              Top = 37
              Width = 161
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'OSC_ESTOQUE_PROD_ACABADO'
              DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'NAO MOVIMENTAR'
                'SIM - AO GRAVAR OS'
                'SIM - AO ENTREGAR OS'
                'SIM - AO FATURAR OS')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                'N'
                'G'
                'E'
                'F')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbOSC_ESTOQUE_PROD_COMPOSICAO: TJvDBComboBox
              Left = 177
              Top = 37
              Width = 161
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'OSC_ESTOQUE_PROD_COMPOSICAO'
              DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'NAO MOVIMENTAR'
                'SIM - AO GRAVAR OS'
                'SIM - AO ENTREGAR OS'
                'SIM - AO FATURAR OS')
              ParentFont = False
              TabOrder = 1
              Values.Strings = (
                'N'
                'G'
                'E'
                'F')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbOSC_ESTOQUE_PROD_NORMAL: TJvDBComboBox
              Left = 344
              Top = 37
              Width = 161
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'OSC_ESTOQUE_PROD_NORMAL'
              DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'NAO MOVIMENTAR'
                'SIM - AO GRAVAR OS'
                'SIM - AO ENTREGAR OS'
                'SIM - AO FATURAR OS')
              ParentFont = False
              TabOrder = 2
              Values.Strings = (
                'N'
                'G'
                'E'
                'F')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object grpFinanceiro: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 239
            Width = 523
            Height = 72
            Align = alTop
            Caption = '| Faturamento |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object lbl2: TLabel
              Left = 10
              Top = 21
              Width = 118
              Height = 13
              Caption = 'Faturar Individualmente '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 177
              Top = 21
              Width = 84
              Height = 13
              Caption = 'Faturar por Setor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbOSC_GERAR_FINANCEIRO: TJvDBComboBox
              Left = 10
              Top = 37
              Width = 161
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'OSC_FATURAR_INDIVIDUAL'
              DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'SIM'
                'N'#195'O')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbOSC_FATURAR_POR_SETOR: TJvDBComboBox
              Left = 177
              Top = 37
              Width = 161
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'OSC_FATURAR_POR_SETOR'
              DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'SIM'
                'N'#195'O')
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
          end
          object gpb1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 161
            Width = 523
            Height = 72
            Align = alTop
            Caption = '| Financeiro |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object lbl8: TLabel
              Left = 10
              Top = 21
              Width = 49
              Height = 13
              Caption = 'Financeiro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl9: TLabel
              Left = 176
              Top = 21
              Width = 65
              Height = 13
              Caption = 'Pedido Venda'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object JvDBComboBox1: TJvDBComboBox
              Left = 10
              Top = 37
              Width = 161
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'OSC_GERAR_FINANCEIRO'
              DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'OPCIONAL'
                'NUNCA'
                'SEMPRE')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                'O'
                'N'
                'S')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object JvDBComboBox2: TJvDBComboBox
              Left = 177
              Top = 37
              Width = 161
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'OSC_GERAR_PEDIDO_VENDA'
              DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'SIM'
                'N'#195'O')
              ParentFont = False
              TabOrder = 1
              Values.Strings = (
                'N'
                'S')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
        end
      end
      object tsBalanca: TcxTabSheet
        Caption = 'Outros'
        ImageIndex = 1
        ExplicitTop = 22
        object pnlOutros: TPanel
          Left = 0
          Top = 0
          Width = 533
          Height = 320
          Align = alClient
          TabOrder = 0
          ExplicitTop = 3
          ExplicitWidth = 505
          ExplicitHeight = 317
          object grpTempo: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 525
            Height = 66
            Align = alTop
            Caption = '| Tempo - em dias |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl18: TLabel
              Left = 10
              Top = 17
              Width = 25
              Height = 13
              Caption = 'Nova'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl20: TLabel
              Left = 77
              Top = 17
              Width = 44
              Height = 13
              Caption = 'Atrasada'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl201: TLabel
              Left = 143
              Top = 17
              Width = 40
              Height = 13
              Caption = 'Aten'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtOSC_DIAS1: TcxDBCalcEdit
              Left = 10
              Top = 33
              DataBinding.DataField = 'OSC_DIAS1'
              DataBinding.DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
              ParentFont = False
              Style.Color = 12320699
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 60
            end
            object dbedtOSC_DIAS2: TcxDBCalcEdit
              Left = 77
              Top = 33
              DataBinding.DataField = 'OSC_DIAS2'
              DataBinding.DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
              ParentFont = False
              Style.Color = 12320767
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 60
            end
            object dbedtOSC_DIAS3: TcxDBCalcEdit
              Left = 143
              Top = 33
              DataBinding.DataField = 'OSC_DIAS3'
              DataBinding.DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
              ParentFont = False
              Style.Color = 13290239
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 60
            end
          end
          object grpImpressao1: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 76
            Width = 525
            Height = 72
            Align = alTop
            Caption = '| Impress'#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object lbl71: TLabel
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
            object dbedtOSC_ARQUIVO_IMP_BALANCA: TcxDBTextEdit
              Left = 10
              Top = 37
              DataBinding.DataField = 'OSC_ARQUIVO_IMP_BALANCA'
              DataBinding.DataSource = DMOrdemServico.dsTB_ORDEM_SERVICO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 0
              Width = 469
            end
            object btnArquivoBal: TBitBtn
              Left = 479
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
              OnClick = btnArquivoBalClick
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 256
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 152
    Top = 408
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 56
    Top = 392
    PixelsPerInch = 96
  end
  object dlgOpenPicPicture: TOpenPictureDialog
    Filter = 'All (*.fr3)|*.fr3'
    Left = 426
    Top = 223
  end
end
