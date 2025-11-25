inherited FrmManFCI: TFrmManFCI
  Caption = 'Manuten'#231#227'o de FCI- Ficha de Conte'#250'do de Importa'#231#227'o'
  ClientHeight = 596
  ClientWidth = 1267
  ExplicitWidth = 1273
  ExplicitHeight = 625
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 550
    Width = 1267
    ExplicitTop = 550
    ExplicitWidth = 1267
    inherited btnFechar: TBitBtn
      Left = 1134
      ExplicitLeft = 1134
    end
    inherited btnCancelar: TBitBtn
      Left = 1006
      ExplicitLeft = 1006
    end
    inherited btnConfirmar: TBitBtn
      Left = 1134
      ExplicitLeft = 1134
    end
  end
  inherited pnlDados: TPanel
    Width = 1267
    Height = 550
    ExplicitWidth = 1267
    ExplicitHeight = 550
    inherited pgcManutencao: TPageControl
      Width = 1263
      Height = 546
      ExplicitWidth = 1263
      ExplicitHeight = 546
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1255
        ExplicitHeight = 518
        inherited pnlDadosPrincipais: TPanel
          Width = 1255
          Height = 518
          ExplicitWidth = 1255
          ExplicitHeight = 518
          object grpCabecalho: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 1245
            Height = 62
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Cabe'#231'alho |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label4: TLabel
              Left = 10
              Top = 15
              Width = 38
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label5: TLabel
              Left = 276
              Top = 15
              Width = 64
              Height = 13
              Caption = 'Data Emiss'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 374
              Top = 15
              Width = 33
              Height = 13
              Caption = 'Vers'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 825
              Top = 15
              Width = 83
              Height = 13
              Caption = 'C'#243'digo Recep'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 977
              Top = 15
              Width = 104
              Height = 13
              Caption = 'Data e hora recep'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 1098
              Top = 15
              Width = 105
              Height = 13
              Caption = 'Data e hora valida'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label21: TLabel
              Left = 439
              Top = 15
              Width = 19
              Height = 13
              Caption = 'M'#234's'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 567
              Top = 15
              Width = 19
              Height = 13
              Caption = 'Ano'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 623
              Top = 15
              Width = 53
              Height = 13
              Caption = 'Data Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 724
              Top = 15
              Width = 48
              Height = 13
              Caption = 'Data Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 116
              Top = 15
              Width = 31
              Height = 13
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtFCI_ID: TcxDBTextEdit
              Left = 10
              Top = 31
              DataBinding.DataField = 'FCI_ID'
              DataBinding.DataSource = DMFCI.dsTB_FCI
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 100
            end
            object dbedtFCI_DT_EMISSAO: TJvDBDateEdit
              Left = 276
              Top = 31
              Width = 92
              Height = 21
              DataField = 'FCI_DT_EMISSAO'
              DataSource = DMFCI.dsTB_FCI
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 2
              DisabledTextColor = clWindowText
            end
            object dbcbbFCI_VERSAO: TJvDBComboBox
              Left = 374
              Top = 31
              Width = 59
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FCI_VERSAO'
              DataSource = DMFCI.dsTB_FCI
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                '1.0')
              ParentFont = False
              TabOrder = 3
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '1.0')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtFCI_COD_RECEPCAO: TcxDBTextEdit
              Left = 825
              Top = 31
              DataBinding.DataField = 'FCI_COD_RECEPCAO'
              DataBinding.DataSource = DMFCI.dsTB_FCI
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 146
            end
            object dbedtFCI_DT_RECEPCAO: TcxDBTextEdit
              Left = 977
              Top = 31
              DataBinding.DataField = 'FCI_DT_RECEPCAO'
              DataBinding.DataSource = DMFCI.dsTB_FCI
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              Width = 115
            end
            object dbedtFCI_DT_VALIDACAO: TcxDBTextEdit
              Left = 1098
              Top = 31
              DataBinding.DataField = 'FCI_DT_VALIDACAO'
              DataBinding.DataSource = DMFCI.dsTB_FCI
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 10
              Width = 137
            end
            object dbcbbFCI_MES: TJvDBComboBox
              Left = 439
              Top = 31
              Width = 122
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FCI_MES'
              DataSource = DMFCI.dsTB_FCI
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'JANEIRO'
                'FEVEREIRO'
                'MAR'#199'O'
                'ABRIL'
                'MAIO'
                'JUNHO'
                'JULHO'
                'AGOSTO'
                'SETEMBRO'
                'OUTUBRO'
                'NOVEMBRO'
                'DEZEMBRO')
              ParentFont = False
              TabOrder = 4
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '1'
                '2'
                '3'
                '4'
                '5'
                '6'
                '7'
                '8'
                '9'
                '10'
                '11'
                '12')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnExit = dbcbbFCI_MESExit
            end
            object dbedtFCI_ANO: TcxDBTextEdit
              Left = 567
              Top = 31
              DataBinding.DataField = 'FCI_ANO'
              DataBinding.DataSource = DMFCI.dsTB_FCI
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              OnExit = dbedtFCI_ANOExit
              Width = 50
            end
            object dbedtFCI_DT_INICIAL: TJvDBDateEdit
              Left = 623
              Top = 31
              Width = 95
              Height = 21
              DataField = 'FCI_DT_INICIAL'
              DataSource = DMFCI.dsTB_FCI
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 6
              DisabledTextColor = clWindowText
            end
            object dbedtFCI_DT_FINAL: TJvDBDateEdit
              Left = 724
              Top = 31
              Width = 95
              Height = 21
              DataField = 'FCI_DT_FINAL'
              DataSource = DMFCI.dsTB_FCI
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 7
              DisabledTextColor = clWindowText
            end
            object dbcbbPEV_STATUS: TJvDBComboBox
              Left = 116
              Top = 31
              Width = 154
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FCI_STATUS'
              DataSource = DMFCI.dsTB_FCI
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'N'#195'O GERADO'
                'AGUARDANDO RETORNO'
                'RETORNO PROCESSADO'
                'CANCELADO')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'R'
                'P'
                'C')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 297
            Width = 1245
            Height = 185
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alClient
            Caption = '|Insumos / Mat'#233'ria Prima dos Produtos Industrializados|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object cxgrdInsumos: TcxGrid
              Left = 2
              Top = 15
              Width = 1241
              Height = 168
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwInsumos: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = DMFCI.dsLISTA_FCI_INSUMOS
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'FCII_PRODUTO'
                    Column = cxgrdbtblvwInsumosFCII_INSUMO
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Clique aqui para definir filtro'
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracImmediately
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Inserting = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                Styles.Selection = cxstylCorSel
                object cxgrdbtblvwInsumosFCII_INSUMO: TcxGridDBColumn
                  DataBinding.FieldName = 'FCII_INSUMO'
                  PropertiesClassName = 'TcxButtonEditProperties'
                  Properties.Buttons = <
                    item
                      Default = True
                      Glyph.Data = {
                        C6040000424DC60400000000000036040000280000000C0000000C0000000100
                        08000000000090000000120B0000120B00000001000000000000FFFFFF00FFFF
                        FE00FFFFEF00FEFCFA00FFFCF300FFFBF500FFFBF200FFFCEF00FEF9EF00FFF9
                        F100FEF1E300F0DE9000F4D59900D2CBC200E3D08900F0C7A100D6BFBA00E3C7
                        9400D6BDBD00EAC0A00000BDF800D0BBB300F1B3B200E5BA9E00EBBB9200E2B6
                        9900D1BB9100C3B4A600E4AEAE00D3B98C00E0B39600E2ADAD00E0B29600C5AD
                        A500D7AD9600D0AA9E0039B2B400CCB07E00BDB37900C1A69F00CFA69600D0A6
                        9600D69EA000C4A97E00C49F9900CBA08900C89F8D00C8979700B8959E00A39A
                        89002C9EA5002996C400C1968B00C1948C00C5929200CC97690097968000B58A
                        8B00BA8A8700618D9900A58E7300B7818300BC818200B68278001073DE00B27E
                        7F007F7E8C0095846C009D61D60083825900BE776000CF58AA00CD59A900CD58
                        AA00CA55A7000D678D00D547B600BD4EA0001A48D100825D5A00746349005D60
                        5800273CDB00615D5B00B125F3000B5979007B595400B33D9B000041BD008C4C
                        5E00D210F000FF00FF00E609DE00BA07EA00011EB10000099C00000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000003A2323292E2E2D2D2B48000035023151381A110C0B4900003407
                        1B554B533C1D0E4700002C050A3B423E4F43264A00002801090D39163D56454D
                        00002200030415361C41505700001900000006212F1F3F595C00170000000008
                        272A3032335A13000000000010462414585F0F030303030312374440525E181E
                        20202020254C5B544E5D}
                      Kind = bkGlyph
                    end>
                  Properties.ReadOnly = True
                  Properties.OnButtonClick = cxgrdbtblvwInsumosFCII_INSUMOPropertiesButtonClick
                  Options.ShowEditButtons = isebAlways
                  Width = 92
                end
                object cxgrdbtblvwInsumosPRD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Options.Editing = False
                  Width = 297
                end
                object cxgrdbtblvwInsumosFCII_UNIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'FCII_UNIDADE'
                  Options.Editing = False
                  Width = 28
                end
                object cxgrdbtblvwInsumosFCII_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'FCII_QUANTIDADE'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                  Width = 92
                end
                object cxgrdbtblvwInsumosFCII_VALOR_COMPRA: TcxGridDBColumn
                  DataBinding.FieldName = 'FCII_VALOR_COMPRA'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                  Width = 95
                end
                object cxgrdbtblvwInsumosFCII_QTDE_COMPRA: TcxGridDBColumn
                  DataBinding.FieldName = 'FCII_QTDE_COMPRA'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                  Width = 96
                end
                object cxgrdbtblvwInsumosFCII_VALOR_MEDIO: TcxGridDBColumn
                  DataBinding.FieldName = 'FCII_VALOR_MEDIO'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                  Width = 89
                end
                object cxgrdbtblvwInsumosFCII_VALOR_IMPORTADO: TcxGridDBColumn
                  DataBinding.FieldName = 'FCII_VALOR_IMPORTADO'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                  Width = 92
                end
                object cxgrdbtblvwInsumosFCII_IMPORTACAO: TcxGridDBColumn
                  DataBinding.FieldName = 'FCII_IMPORTACAO'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                  Width = 96
                end
                object cxgrdbtblvwInsumosFCII_ICMS_ORIGEM: TcxGridDBColumn
                  DataBinding.FieldName = 'FCII_ICMS_ORIGEM'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Items = <
                    item
                      Description = '0 - NACIONAL, EXCETO AS INDICADAS NOS C'#211'DIGOS 3, 4, 5 E 8.'
                      ImageIndex = 0
                      Value = '0'
                    end
                    item
                      Description = 
                        '1 - ESTRANGEIRA - IMPORTA'#199#195'O DIRETA, EXCETO A INDICADA NO C'#211'DIGO' +
                        ' 6.'
                      Value = '1'
                    end
                    item
                      Description = 
                        '2 - ESTRANGEIRA - ADQUIRIDA NO MERCADO INTERNO, EXCETO A INDICAD' +
                        'A NO C'#211'DIGO 7.'
                      Value = '2'
                    end
                    item
                      Description = 
                        '3 - NACIONAL, MERCADORIA OU BEM COM CONTE'#218'DO DE IMPORTA'#199#195'O SUPER' +
                        'IOR A 40% E INFERIOR OU IGUAL A 70%.'
                      Value = '3'
                    end
                    item
                      Description = 
                        '4 - NACIONAL, CUJA PRODU'#199#195'O TENHA SIDO FEITA EM CONFORMIDADE COM' +
                        ' OS PROCESSOS PRODUTIVOS B'#193'SICOS DE QUE TRATAM AS LEGISLA'#199#213'ES CI' +
                        'TADAS NOS AJUSTES.'
                      Value = '4'
                    end
                    item
                      Description = 
                        '5 - NACIONAL, MERCADORIA OU BEM COM CONTE'#218'DO DE IMPORTA'#199#195'O INFER' +
                        'IOR OU IGUAL A 40%.'
                      Value = '5'
                    end
                    item
                      Description = 
                        '6 - ESTRANGEIRA - IMPORTA'#199#195'O DIRETA, SEM SIMILAR NACIONAL, CONST' +
                        'ANTE EM LISTA DA CAMEX E G'#193'S NATURAL.'
                      Value = '6'
                    end
                    item
                      Description = 
                        '7 - ESTRANGEIRA - ADQUIRIDA NO MERCADO INTERNO, SEM SIMILAR NACI' +
                        'ONAL, CONSTANTE EM LISTA DA CAMEX E G'#193'S NATURAL.'
                      Value = '7'
                    end
                    item
                      Description = 
                        '8 - NACIONAL, MERCADORIA OU BEM COM CONTE'#218'DO DE IMPORTA'#199#195'O SUPER' +
                        'IOR A 70%.'
                      Value = '8'
                    end>
                  Options.Editing = False
                  Width = 554
                end
              end
              object cxGridLevel1: TcxGridLevel
                GridView = cxgrdbtblvwInsumos
              end
            end
          end
          object pnlControlesItens: TPanel
            Left = 2
            Top = 482
            Width = 1251
            Height = 34
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlControlesItens'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 2
            object btnGerarArquivo: TBitBtn
              Left = 346
              Top = 2
              Width = 172
              Height = 30
              Align = alLeft
              Caption = 'Gerar Arquivo [F9]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36100000424D3610000000000000360000002800000020000000200000000100
                2000000000000010000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FF848484FF848484FF8484
                84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
                84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
                84FF000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFF848484FF848484FF848484FF848484FF848484FF848484FF848484FF7777
                77E6000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFF848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDDDDDFF8A8A8AFA2626
                264A000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFF848484FFFFFFFFFFFFFFFFFFFFFFFFFFDDDDDDFF8A8A8AFA2E2E2E4A0000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFF848484FFFFFFFFFFFFFFFFFFDDDDDDFF8B8B8BFB2E2E2E4A000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFF848484FFFFFFFFFFDDDDDDFF8B8B8BFB2E2E2E4A00000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFF848484FFDDDDDDFF8B8B8BFB2E2E2E4A0000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFF848484FF8B8B8BFB2E2E2E4A000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000848484FF848484FF848484FF8484
                84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
                84FF767676E32626264A00000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000}
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Spacing = 2
              TabOrder = 0
              OnClick = btnGerarArquivoClick
            end
            object btnLimpar: TBitBtn
              Left = 174
              Top = 2
              Width = 172
              Height = 30
              Align = alLeft
              Caption = ' Limpar [F7]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                B60D0000424DB60D000000000000360000002800000030000000180000000100
                180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FF1878EB1877E91674E11372DAFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFACACACAAAAAAA6A6A6A2A2A2FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1877E31878EB1776E61573
                DE1370D8116ED10F6BCBFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA8A8A8
                ACACACA9A9A9A4A4A4A1A1A19D9D9D999999FF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FF1574C91C7DE21877EA1675E31473DD136FD5116DCF0F6AC90D68C20C65BC
                0A63B6FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF9C9C9CAAAAAAABABABA7A7A7A3A3A39F9F9F9B9B9B97
                97979494949090908C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF116EC51F82D32E97E23AA6EE37A3F237A3
                F22286E1106CCC0E69C60D67C00B64BA0A62B4085EAD065CA70559A0FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF989898A6A6A6B6B6B6
                C1C1C1C1C1C1C1C1C1AEAEAE9A9A9A9696969292928E8E8E8B8B8B8787878383
                837F7F7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF19
                7ACE2991DE37A3EB41B0F445B4F84CBDFE4DBFFF3AA6F22184D90F6AC10A63B7
                0960B1075DAB065BA505599E035698035493FF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFA1A1A1B1B1B1BEBEBEC7C7C7CBCBCBD0D0D0D1D1D1C2C2C2AA
                AAAA9494948D8D8D8989898585858181817D7D7D797979767676FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF1473C7248AD9339EE73EACF23BA6EF2C8EDE41AC
                F24CBDFF48B7FE3EA9F443B1FF2990E20B64B4075DA9055AA304589C03559603
                5493FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BACACACBABABAC4C4C4
                C2C2C2B3B3B3C6C6C6D1D1D1CECECEC5C5C5CCCCCCB3B3B38C8C8C8484848080
                807C7C7C787878767676FF00FFFF00FFFF00FFFF00FFFF00FF0B647801500A13
                70CA36A0FA2F96E62483DA1B6DC44DBFFF43B1F82E95E53AA4F241AFFF3EAAFE
                38A1F639A3FF3097F3116CB8035495035493FF00FFFF00FFFF00FFFF00FFFF00
                FF7272725555559B9B9BC3C3C3B8B8B8ADADAD9E9E9ED1D1D1CACACAB7B7B7C2
                C2C2CBCBCBC9C9C9C3C3C3C7C7C7BDBDBD929292777777767676FF00FFFF00FF
                FF00FFFF00FF01500A0F6C652D659D01500A0A4BAA1978E1166AD43DAAFC43B1
                F82687DD2582D742B0FF3EAAFC3097E938A3FC37A0FF37A0FF37A0FF2386D9FF
                00FFFF00FFFF00FFFF00FFFF00FF7D7D7D707070999999555555878787A8A8A8
                A1A1A1C8C8C8CACACAAFAFAFACACACCCCCCCC8C8C8B9B9B9C5C5C5C6C6C6C6C6
                C6C6C6C6ABABABFF00FFFF00FFFF00FFFF00FF004D00096C10188940339EEB27
                84DD2482E601500A01500A1357B51B79E11160C0379FF2349AF62486DD3096ED
                38A1FF37A0FF37A0FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7B7B7B9393
                93838383BCBCBCAFAFAFC2C2C27D7D7D7D7D7D929292BCBCBC969696C1C1C1C0
                C0C0AEAEAEBBBBBBC6C6C6C6C6C6C6C6C6FF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF08680D20A4383CDE6745F67821AA41198366288BC21C6DC93092F20150
                0A01500A165CAF176DC41C77D3349AF437A0FE37A0FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FF909090949494BCBCBCCACACA9797979F9F9FBABABA
                A1A1A1BDBDBD7D7D7D7D7D7D9292929B9B9BA4A4A4C0C0C0C5C5C5C6C6C6FF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF06640C1F9F353ADA6546F67939E5632A
                CF481BB82E0D9C16067B15167D733397DE267FDA2F95F42886E301500A2C8FEE
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8D8D8D919191B9B9
                B9CACACABDBDBDACACAC9999998F8F8F929292A0A0A0C7C7C7C0C0C0BDBDBDB2
                B2B27D7D7DB9B9B9FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                1C9A3136D45E46F6793AE7652BD14A1CBA310FA41A048E070082000082000178
                030C812921959960A7D31E7AD9FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FF8E8E8EB5B5B5CACACABEBEBEADADAD9B9B9B8F8F8F919191
                9393939393938F8F8F777777909090CACACAA8A8A8FF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF1890290C721321AA392DD34D1EBC3310
                A61C05900800820000820001870409971518B43F1BB4450F8B26FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF868686919191AFAF
                AFC1C1C19D9D9D8F8F8F9191919393939393939292929191919696969797977E
                7E7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF004B001AA62D11A71E06910A00820000810001870307951313AB
                3218AB3E0F8B26FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FF7979799191918C8C8C919191939393939393
                9292929191918F8F8F9292927E7E7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF004B0023AB3D32DA560FA41A00
                8001005E00005C00026B04067611015503FF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF797979BCBC
                BCB5B5B58888889393938282826F6F6F8282826D6D6D585858FF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                004B001A962D35DE5A13AA20018101005500FF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FF7979798A8A8AB8B8B88E8E8E6C6C6C7E7E7EFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF004B0013842036E15E15AD23018202005500FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7979797E7E7EBABABA9191
                916D6D6D7E7E7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF08680D
                38E36217B128028803005500FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF8D8D8DBCBCBC9494947070707E7E7EFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF02550335DA5B19B52B028904005F00FF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7F7F7FB7B7B79797977171718383
                83FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF035C061BB82F
                038B05005E00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FF8686869999999B9B9B828282FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF0F8B19037F06005100FF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7E7E7E9595957C7C7CFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              TabOrder = 1
              OnClick = btnLimparClick
            end
            object btnCarregarProdutos: TBitBtn
              Left = 2
              Top = 2
              Width = 172
              Height = 30
              Align = alLeft
              Caption = 'Carregar Produtos [F2]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                B60D0000424DB60D000000000000360000002800000030000000180000000100
                180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0977110977110977
                11097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770CFFFFFF0EA41B0EA5
                1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770DFFFFFF0EA41B0EA5
                1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF08780EFFFFFF10A61F0EA51B0EA51B097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF686868FFFFFF838383818181818181686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF08780EFFFFFF17AB2911A8
                2111A821097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                FFFFFF898989848484848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09771109771109771109771109
                771109771108780EFFFFFF1DB13218AD2A18AD2A08780E097711097711097711
                097711097711097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6868686868
                68686868686868686868686868686868FFFFFF8F8F8F8A8A8A8A8A8A68686868
                6868686868686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FF
                097711FFFFFF52DD7E4CD87546D46D41CF663CCC5F36C65529BA4324B53B1FB1
                3319AC2B1BB02F17AC2812A8210EA51C0EA51B0EA51B0EA51B097711FF00FFFF
                00FFFF00FFFF00FF686868FFFFFFBFBFBFBABABAB5B5B5B0B0B0ACACACA6A6A6
                9999999494949090908A8A8A8D8D8D8989898585858181818181818181818181
                81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFF52DD7E4CD87546D46D41
                CF663CCC5F36C65530BE4C2BBA4426B63D20B2361BB02F17AC2812A8210EA51C
                0EA51B0EA51C0EA51C097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFBFBF
                BFBABABAB5B5B5B0B0B0ACACACA6A6A69F9F9F9A9A9A9696969191918D8D8D89
                8989858585818181818181818181818181686868FF00FFFF00FFFF00FFFF00FF
                097711FFFFFF56E08551DA7C4CD67546D26D42CE663CC95E37C55631C04F2CBC
                4827B74022B4381EB03219AC2B13A8230FA41D0EA31B0EA41B097711FF00FFFF
                00FFFF00FFFF00FF686868FFFFFFC3C3C3BDBDBDB9B9B9B4B4B4B0B0B0AAAAAA
                A6A6A6A0A0A09C9C9C9797979393938F8F8F8A8A8A8585858181818080808181
                81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFF38C55833C1512EBE4AFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFF097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA6A6A6A2A2A29E9E9EFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FF
                FF00FF09771109771109771109771109771109771108780EFFFFFF3FCC633BC9
                5C3BC95C08780E097711097711097711097711097711097711FF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FF686868686868686868686868686868686868686868
                FFFFFFADADADAAAAAAAAAAAA6868686868686868686868686868686868686868
                68FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF097711FFFFFF46D36E42D06842D068097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFB4B4B4B1B1B1B1B1B1686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF4DD87749D5
                7149D571097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                FFFFFFBABABAB7B7B7B7B7B7686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF097711FFFFFF54DD8150DB7B50DB7B097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC0C0C0BDBDBDBDBDBD686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF59E28957E1
                855EE890097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                FFFFFFC5C5C5C4C4C4CBCBCB686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF097711FFFFFF5AE38A5CE58C5EE890097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC6C6C6C8C8C8CBCBCB686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFF
                FFFFFFFF097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                FFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FF097711097711097711097711FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF686868686868686868686868FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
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
              Spacing = 2
              TabOrder = 2
              OnClick = btnCarregarProdutosClick
            end
            object btnRetorno: TBitBtn
              Left = 518
              Top = 2
              Width = 172
              Height = 30
              Align = alLeft
              Caption = 'Processar Retorno [F8]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                76060000424D7606000000000000360400002800000018000000180000000100
                08000000000040020000120B0000120B0000000100000000000000000000FFFF
                FF005D508600F8F7FB00F0EFF30097969900E7E6E900D1CFD40093909600918F
                9300BAB8BC009291930083828400EEEDEF00C6C5C700C2BFC400969298006B69
                6C0088868900A09EA100938E95008B888C00928F93007D797E00969297008F8B
                90008E898F00CAC5CB00FF00FF00C0B8C00088838800D1CAD100C9C2C900BDB7
                BD00D5CFD500C5BFC500C2BCC200C1BBC100A4A0A400C4C0C40098959800E6E2
                E600D9D5D9009C999C00EEEBEE00EBE9EB00ACABAC008B788A008C838B009283
                9000C7C0C600E1DAE000D4CFD300A79FA500D5D1D400CEC7CC00CECBCD00968E
                920088818300754945007B4D49008E5D590080504B0097665D0093635B009C64
                5800A0675B009D6A5F00955C4B00A7746200AE8A7900D1926D00CF916D00D39A
                730086838100D89F7500F7F0EB00DA986300E98B2D00E0A66F00FFF4E900B4B3
                B200FFCA8E00FFCB9100FFD09C00FFEBD500E2D9CF00FFC78700FFCE9500FFCF
                9800FFD39D00FFD39F00FFD4A100FFD5A500FFD7A600FFD8AB00FFD9AC00FFDA
                B000FFDCB200FFDDB500FFDDB600FFDEB800FFE0BB00FFE1BD00FFE2BF00FFE3
                C200FFE5C500FFE5C600FFE6C700FFE7CB00FFE9CE00FFE9D000FFEAD100FFEB
                D300FFEED900FFEEDA00FFEFDC00FFF0DE00FFF3E500FFF4E700FFF6EB00FFF8
                F000B6B1AB00FEB04A00FFE9CC00FFEED700FFF2E100FFF3E300FFF8EF00FFF6
                E900FFFAF300FFFBF500FFFDF900FFFEFC00EAE9E600FBFAF600797A75008182
                81004596490058905A0014961C00418946008A8E8C00595B5A00666968005873
                72006F737300707272004B4C4C00727373008384840082838300466366006063
                6400656869003B3D3E00484A4B005254550051535400505253004C4E4F004B4D
                4E005557580096989900E1E9EE00E5EDF3002893EE006C7277002691F2002651
                79001985F300187EE5001E89F2001A78D4001974CE002492FA00606B76004C4D
                4E0057585900747576001276E600147EF200157DED00115FB7000F56A4001881
                EF001679E1001466BB004A7AB00048678A007398C10088A7CA0097B3D100C4D4
                E5000A72F2000956B5000D75EF000D72EB000C60C5000F5EBB000C4C99000E50
                9D000F3F7A001E4F8B002762A700204E86001A3F6B002860A0003A6CA5002E51
                7A00355880004C79AD004B627D000752B600053A82000A6CE7000962D1000741
                8C000951AB00073B8200094CA100083A7E000C4FA3000B4084000B3E81000F42
                8700194A8900275EA30022487A00034BB60003419A000540910006397F00073A
                8000747679004F50520078797B00A4A5A700F5F6F900686C8100555558004F4F
                510057575900A0A0A300EEEEF100E3E3E600EBEBED006C6C6D00FBFBFC00CFCF
                D0008E8E8F0081818200FEFEFE009393930089898900797979001C1C1C1C1C1C
                1C1C1C1C1C1C3D3D3D3D3D3D3D3D3D3D3D3D1C1C1C1C1C1C1C1C1C1C1C1C406E
                6763605D5A595352573E1C1C1C1C1C9C9C9C9C1C1C1C40746D6966625F5C5458
                523E1C1C1C1C9CF017A0899C9C9C3F50726F6C6864615E5B593E1C1C1C9C11F2
                0CA0312F4A8843827675557C6A66635F5D3E1C1C9C1526EB1AA08B8DB0EF4585
                79817E73706D6965613E1C9C191F169F14A08A8C9802450184828077757D6E6B
                673E9C191F21169E18B13091A9E1CBCCBCC08782787F74716D3E9C2221210BE9
                CDA1D2D9C7ABACAAB4C3D0A48380777E723E9C20212108DBE6DDDCBAAFA8AEB7
                B7C6D5CFA5844C56563C9C371D2116DBD7D8B6AFA6C9E4BFC1BFE3E7D3018651
                7A3B9C1F241D09DBD7C4B9A8B8D149010101EEBED601414242449C22232408DB
                D7C5AAADE8EA4B0101010101C001427B4E4E9C2A1B3210DBD7C2B5ACBBE04601
                010101010101424F4D1C9C33383205DBE5D5DADEC8DFD4484747474747464249
                1C1C9C29343328CAE2CEBDEFA7FFFA969C1C1C1C1C1C1C1C1C1C9C2C2D0E13A2
                ED9B97FEFAFEFD979C1C1C1C1C1C1C1C1C1C9C0D512B139DF6928F94B2F70BFA
                9C1C1C1C1C1C1C1C1C1C9C2CFB36F99993EC8E2EF3B3B2F19C1C1C1C1C1C1C1C
                1C1C9CF838FCF50A2812EC95909AA3A39C1C1C1C1C1C1C1C1C1C9C01F8F4F406
                2A272E181E393A9C1C1C1C1C1C1C1C1C1C1C9C0101EE030DF5070F25359C9C1C
                1C1C1C1C1C1C1C1C1C1C1C9C9C01010104291B9C9C1C1C1C1C1C1C1C1C1C1C1C
                1C1C1C1C1CA09C9C9C9C9C1C1C1C1C1C1C1C1C1C1C1C1C1C1C1C}
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Spacing = 2
              TabOrder = 3
              OnClick = btnRetornoClick
            end
          end
          object GroupBox2: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 64
            Width = 1245
            Height = 233
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Produtos Industrializados |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object cxgrdCadastro: TcxGrid
              Left = 2
              Top = 15
              Width = 1241
              Height = 216
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdCadastroDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                OnFocusedRecordChanged = cxgrdCadastroDBTableView1FocusedRecordChanged
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = DMFCI.dsLISTA_FCI_PRODUTO
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'FLPC_COL_OCORRENCIA'
                    Column = cxgrdCadastroDBTableView1FCIP_PRODUTO
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Clique aqui para definir filtro'
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracImmediately
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Inserting = False
                OptionsView.CellAutoHeight = True
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                Styles.Selection = cxstylCorSel
                object cxgrdCadastroDBTableView1FCIP_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'FCIP_PRODUTO'
                  PropertiesClassName = 'TcxButtonEditProperties'
                  Properties.Buttons = <
                    item
                      Default = True
                      Glyph.Data = {
                        C6040000424DC60400000000000036040000280000000C0000000C0000000100
                        08000000000090000000120B0000120B00000001000000000000FFFFFF00FFFF
                        FE00FFFFEF00FEFCFA00FFFCF300FFFBF500FFFBF200FFFCEF00FEF9EF00FFF9
                        F100FEF1E300F0DE9000F4D59900D2CBC200E3D08900F0C7A100D6BFBA00E3C7
                        9400D6BDBD00EAC0A00000BDF800D0BBB300F1B3B200E5BA9E00EBBB9200E2B6
                        9900D1BB9100C3B4A600E4AEAE00D3B98C00E0B39600E2ADAD00E0B29600C5AD
                        A500D7AD9600D0AA9E0039B2B400CCB07E00BDB37900C1A69F00CFA69600D0A6
                        9600D69EA000C4A97E00C49F9900CBA08900C89F8D00C8979700B8959E00A39A
                        89002C9EA5002996C400C1968B00C1948C00C5929200CC97690097968000B58A
                        8B00BA8A8700618D9900A58E7300B7818300BC818200B68278001073DE00B27E
                        7F007F7E8C0095846C009D61D60083825900BE776000CF58AA00CD59A900CD58
                        AA00CA55A7000D678D00D547B600BD4EA0001A48D100825D5A00746349005D60
                        5800273CDB00615D5B00B125F3000B5979007B595400B33D9B000041BD008C4C
                        5E00D210F000FF00FF00E609DE00BA07EA00011EB10000099C00000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000000000000000000000000000000000000000000000000000000000
                        0000000000003A2323292E2E2D2D2B48000035023151381A110C0B4900003407
                        1B554B533C1D0E4700002C050A3B423E4F43264A00002801090D39163D56454D
                        00002200030415361C41505700001900000006212F1F3F595C00170000000008
                        272A3032335A13000000000010462414585F0F030303030312374440525E181E
                        20202020254C5B544E5D}
                      Kind = bkGlyph
                    end>
                  Properties.ReadOnly = True
                  Properties.OnButtonClick = cxgrdCadastroDBTableView1FCIP_PRODUTOPropertiesButtonClick
                  Options.ShowEditButtons = isebAlways
                  Width = 94
                end
                object cxgrdCadastroDBTableView1FCIP_NOME_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'FCIP_NOME_PRODUTO'
                  Options.Editing = False
                  Options.Focusing = False
                  Width = 290
                end
                object cxgrdCadastroDBTableView1FCIP_CI_ATUAL: TcxGridDBColumn
                  DataBinding.FieldName = 'FCIP_CI_ATUAL'
                  Options.Editing = False
                  Options.Focusing = False
                  Styles.Content = cxstylCor3
                  Width = 74
                end
                object cxgrdCadastroDBTableView1FCIP_NCM: TcxGridDBColumn
                  DataBinding.FieldName = 'FCIP_NCM'
                  Options.Editing = False
                  Options.Focusing = False
                  Width = 89
                end
                object cxgrdCadastroDBTableView1FCIP_GTIN: TcxGridDBColumn
                  DataBinding.FieldName = 'FCIP_GTIN'
                  Options.Editing = False
                  Options.Focusing = False
                end
                object cxgrdCadastroDBTableView1FCIP_UNIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'FCIP_UNIDADE'
                  Options.Editing = False
                  Options.Focusing = False
                  Width = 81
                end
                object cxgrdCadastroDBTableView1FCIP_VALOR_SAIDA_INTERESTADUAL: TcxGridDBColumn
                  DataBinding.FieldName = 'FCIP_VALOR_SAIDA_INTERESTADUAL'
                  Options.Editing = False
                  Options.Focusing = False
                  Styles.Content = cxstylCor3
                  Width = 114
                end
                object cxgrdCadastroDBTableView1FCIP_VALOR_PARCELA_IMPORTACAO: TcxGridDBColumn
                  DataBinding.FieldName = 'FCIP_VALOR_PARCELA_IMPORTACAO'
                  PropertiesClassName = 'TcxCalcEditProperties'
                  Properties.OnEditValueChanged = cxgrdCadastroDBTableView1FCIP_VALOR_PARCELA_IMPORTACAOPropertiesEditValueChanged
                  Styles.Content = cxstylCorEdicao
                  Width = 115
                end
                object cxgrdCadastroDBTableView1FCIP_CONTEUDO_IMPORTACAO: TcxGridDBColumn
                  DataBinding.FieldName = 'FCIP_CONTEUDO_IMPORTACAO'
                  PropertiesClassName = 'TcxCalcEditProperties'
                  Properties.OnEditValueChanged = cxgrdCadastroDBTableView1FCIP_CONTEUDO_IMPORTACAOPropertiesEditValueChanged
                  Styles.Content = cxstylCorEdicao
                  Width = 71
                end
                object cxgrdCadastroDBTableView1FCIP_CODIGO_FCI: TcxGridDBColumn
                  DataBinding.FieldName = 'FCIP_CODIGO_FCI'
                  Options.Editing = False
                  Options.Focusing = False
                end
              end
              object cxgrdCadastroLevel1: TcxGridLevel
                GridView = cxgrdCadastroDBTableView1
              end
            end
          end
        end
      end
      object tsArquivo: TTabSheet
        Caption = 'Arquivo'
        ImageIndex = 1
        object pnlObservacao: TPanel
          Left = 0
          Top = 0
          Width = 1255
          Height = 518
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlObservacao'
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object grp3: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 1245
            Height = 260
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Arquivo Gerado|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object dbmmoFCI_ARQUIVO: TcxDBMemo
              AlignWithMargins = True
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'FCI_ARQUIVO'
              DataBinding.DataSource = DMFCI.dsTB_FCI
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ScrollBars = ssVertical
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 210
              Width = 1235
            end
            object dbedtFCI_CAMINHO_ARQUIVO: TcxDBTextEdit
              AlignWithMargins = True
              Left = 5
              Top = 234
              Align = alBottom
              DataBinding.DataField = 'FCI_CAMINHO_ARQUIVO'
              DataBinding.DataSource = DMFCI.dsTB_FCI
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 1235
            end
          end
          object GroupBox3: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 262
            Width = 1245
            Height = 254
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alClient
            Caption = '| Arquivo Retorno|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object dbmmoFCI_ARQ_RETORNO: TcxDBMemo
              AlignWithMargins = True
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'FCI_ARQ_RETORNO'
              DataBinding.DataSource = DMFCI.dsTB_FCI
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ScrollBars = ssVertical
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 204
              Width = 1235
            end
            object dbedtFCI_CAMINHO_ARQ_RETORNO: TcxDBTextEdit
              AlignWithMargins = True
              Left = 5
              Top = 228
              Align = alBottom
              DataBinding.DataField = 'FCI_CAMINHO_ARQ_RETORNO'
              DataBinding.DataSource = DMFCI.dsTB_FCI
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 1235
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 40
    Top = 576
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 576
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 120
    Top = 256
    PixelsPerInch = 96
    object cxstylCorEdicao: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clDefault
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object dlgOpen: TOpenDialog
    DefaultExt = 'ret'
    Left = 72
    Top = 400
  end
end
