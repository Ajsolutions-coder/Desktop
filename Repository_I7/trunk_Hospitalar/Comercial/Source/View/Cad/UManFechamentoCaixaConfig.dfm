inherited frmManFechamentoCaixaConfig: TfrmManFechamentoCaixaConfig
  Caption = 'Configura'#231#227'o de Fechamento de Caixa'
  ClientHeight = 197
  ClientWidth = 655
  ExplicitWidth = 661
  ExplicitHeight = 226
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 151
    Width = 655
    ExplicitTop = 151
    ExplicitWidth = 655
    inherited btnFechar: TBitBtn
      Left = 523
      ExplicitLeft = 523
    end
    inherited btnConfirmar: TBitBtn
      Left = 522
      ExplicitLeft = 522
    end
    inherited btnCancelar: TBitBtn
      Left = 398
      ExplicitLeft = 398
    end
  end
  inherited pnlDados: TPanel
    Width = 655
    Height = 151
    ExplicitWidth = 655
    ExplicitHeight = 151
    inherited pgcManutencao: TPageControl
      Width = 651
      Height = 147
      ExplicitWidth = 651
      ExplicitHeight = 147
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 643
        ExplicitHeight = 119
        inherited pnlDadosPrincipais: TPanel
          Width = 643
          Height = 119
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 643
          ExplicitHeight = 119
          object grpImpressao: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 8
            Width = 627
            Height = 132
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
              Left = 9
              Top = 64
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
            object lbl11: TLabel
              Left = 176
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
              Left = 253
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
            object dbcbbFCG_TIPO_IMPRESSAO: TJvDBComboBox
              Left = 9
              Top = 37
              Width = 161
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FCG_TIPO_IMPRESSAO'
              DataSource = DMFechamentoCaixa.dsTB_FX_CX_CONFIG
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
            object dbedtFCG_ARQUIVO_IMPRESSAO: TcxDBTextEdit
              Left = 9
              Top = 80
              DataBinding.DataField = 'FCG_ARQUIVO_IMPRESSAO'
              DataBinding.DataSource = DMFechamentoCaixa.dsTB_FX_CX_CONFIG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 1
              Width = 583
            end
            object btnArquivo: TBitBtn
              Left = 592
              Top = 78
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
            object dbcbbFCG_MOSTRAR_PREVIEW: TJvDBComboBox
              Left = 176
              Top = 37
              Width = 71
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'FCG_MOSTRAR_PREVIEW'
              DataSource = DMFechamentoCaixa.dsTB_FX_CX_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'SIM'
                'N'#195'O')
              ParentFont = False
              TabOrder = 3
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
            object dbcbbFCG_MOSTRAR_IMP: TJvDBComboBox
              Left = 253
              Top = 37
              Width = 71
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'FCG_MOSTRAR_IMP'
              DataSource = DMFechamentoCaixa.dsTB_FX_CX_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'SIM'
                'N'#195'O')
              ParentFont = False
              TabOrder = 4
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
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 273
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 321
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 377
    PixelsPerInch = 96
  end
  object dlgOpenPicPicture: TOpenPictureDialog
    Filter = 'All (*.fr3)|*.fr3'
    Left = 498
    Top = 39
  end
end
