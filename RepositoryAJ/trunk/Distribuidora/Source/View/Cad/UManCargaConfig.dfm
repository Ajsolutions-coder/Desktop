inherited frmManCargaConfig: TfrmManCargaConfig
  Caption = 'Configura'#231#227'o de Carga'
  ClientHeight = 328
  ExplicitHeight = 367
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 268
    ExplicitTop = 247
    inherited btnCancelar: TcxButton
      LookAndFeel.SkinName = ''
    end
    inherited btnConfirmar: TcxButton
      LookAndFeel.SkinName = ''
    end
    inherited btnFechar: TcxButton
      LookAndFeel.SkinName = ''
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Height = 268
    ExplicitHeight = 247
    inherited pgcManutencao: TPageControl
      Height = 264
      ExplicitHeight = 243
      inherited tsDadosPrincipais: TTabSheet
        ExplicitHeight = 236
        inherited pnlDadosPrincipais: TPanel
          Height = 236
          ExplicitHeight = 215
          object grpImpressao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 607
            Height = 111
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
            object Label3: TLabel
              Left = 10
              Top = 64
              Width = 145
              Height = 13
              Caption = 'Ordem de impress'#227'o romaneio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbCARGC_TIPO_IMPRESSAO: TJvDBComboBox
              Left = 10
              Top = 37
              Width = 161
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CARGC_TIPO_IMPRESSAO'
              DataSource = DMCarga.dsCARGA_CONFIG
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
            object dbedtCARGC_ARQUIVO_IMPRESAO: TcxDBTextEdit
              Left = 177
              Top = 37
              DataBinding.DataField = 'CARGC_ARQUIVO_IMPRESAO'
              DataBinding.DataSource = DMCarga.dsCARGA_CONFIG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 1
              Width = 399
            end
            object btnArquivo: TBitBtn
              Left = 576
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
            object dbcbbCARGC_ORDEM_ROMANEIO: TJvDBComboBox
              Left = 10
              Top = 80
              Width = 161
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CARGC_ORDEM_ROMANEIO'
              DataSource = DMCarga.dsCARGA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'NORMAL'
                'CLIENTE')
              ParentFont = False
              TabOrder = 3
              Values.Strings = (
                'NORMAL'
                'CLIENTE')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object grpConfiguracoes: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 122
            Width = 607
            Height = 109
            Align = alClient
            Caption = ' | Configura'#231#245'es Gerais | '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitHeight = 88
            object Label9: TLabel
              Left = 9
              Top = 19
              Width = 79
              Height = 13
              Caption = 'Enviar Email NFe'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 173
              Top = 19
              Width = 104
              Height = 13
              Caption = 'Tipo de Carga Padr'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 337
              Top = 19
              Width = 112
              Height = 13
              Caption = 'Filtrar Status do Pedido'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblDeletar: TLabel
              Left = 461
              Top = 19
              Width = 114
              Height = 13
              Caption = 'Permitir Deletar Pedido?'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 9
              Top = 62
              Width = 108
              Height = 13
              Caption = 'Alterar carga faturada'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbCARGC_ENVIAR_EMAIL: TJvDBComboBox
              Left = 9
              Top = 35
              Width = 158
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CARGC_ENVIAR_EMAIL'
              DataSource = DMCarga.dsCARGA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'AUTOMATICO'
                'MANUAL')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                'A'
                'M')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbCARGC_TIPO_CARGA: TJvDBComboBox
              Left = 173
              Top = 35
              Width = 158
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CARGC_TIPO_CARGA'
              DataSource = DMCarga.dsCARGA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'PEDIDOS'
                'PRODUTOS')
              ParentFont = False
              TabOrder = 1
              Values.Strings = (
                'PEDIDOS'
                'PRODUTOS')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbCARGC_STATUS_PEDIDO: TJvDBComboBox
              Left = 337
              Top = 35
              Width = 118
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CARGC_STATUS_PEDIDO'
              DataSource = DMCarga.dsCARGA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'TODOS'
                'ABERTO'
                'FATURADO')
              ParentFont = False
              TabOrder = 2
              Values.Strings = (
                'T'
                'A'
                'F')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbCARGC_STATUS_PEDIDOChange
            end
            object dbcbbCARGC_DELETAR_PEDIDO: TJvDBComboBox
              Left = 461
              Top = 35
              Width = 118
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CARGC_DELETAR_PEDIDO'
              DataSource = DMCarga.dsCARGA_CONFIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'TODOS'
                'ABERTO'
                'FATURADO')
              ParentFont = False
              TabOrder = 3
              Values.Strings = (
                'T'
                'A'
                'F')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbCARGC_ALTERAR_FATURADO: TJvDBComboBox
              Left = 9
              Top = 78
              Width = 158
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CARGC_ALTERAR_FATURADO'
              DataSource = DMCarga.dsCARGA_CONFIG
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
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 272
    Top = 360
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 160
    Top = 376
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 64
    Top = 384
    PixelsPerInch = 96
  end
  object dlgOpenPicPicture: TOpenPictureDialog
    Filter = 'All (*.fr3)|*.fr3'
    Left = 314
    Top = 15
  end
end
