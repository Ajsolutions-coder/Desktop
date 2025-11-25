inherited frmManEnviarXMLContador: TfrmManEnviarXMLContador
  Caption = 'Enviar XML por E-Mail'
  ClientHeight = 571
  ClientWidth = 1173
  OnClose = FormClose
  ExplicitWidth = 1185
  ExplicitHeight = 609
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 511
    Width = 1173
    ExplicitTop = 510
    ExplicitWidth = 1169
    object lblStatus: TLabel [0]
      AlignWithMargins = True
      Left = 89
      Top = 5
      Width = 559
      Height = 50
      Align = alClient
      Alignment = taCenter
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      ExplicitLeft = 86
      ExplicitTop = 2
      ExplicitWidth = 811
      ExplicitHeight = 42
    end
    inherited btnCancelar: TcxButton
      Left = 781
      Width = 130
      LookAndFeel.SkinName = ''
      ExplicitLeft = 777
      ExplicitWidth = 130
    end
    inherited btnConfirmar: TcxButton
      Left = 911
      Width = 130
      LookAndFeel.SkinName = ''
      ExplicitLeft = 907
      ExplicitWidth = 130
    end
    inherited btnFechar: TcxButton
      Left = 1041
      Width = 130
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1037
      ExplicitWidth = 130
    end
    inherited btn1: TBitBtn
      TabOrder = 4
    end
    object grpMarcar: TGroupBox
      AlignWithMargins = True
      Left = 5
      Top = 2
      Width = 78
      Height = 53
      Margins.Top = 0
      Align = alLeft
      Caption = ' Selecionar '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      object btnMarcar: TBitBtn
        Left = 12
        Top = 22
        Width = 25
        Height = 21
        Hint = 'Marcar Todos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          00000000000000000002000000070000000C0000001000000012000000110000
          000E000000080000000200000000000000000000000000000000000000000000
          000100000004000101120D2A1D79184E36C6216B4BFF216B4BFF216C4BFF1A53
          3AD20F2F21840001011500000005000000010000000000000000000000000000
          0005050F0A351C5B40DC24805CFF29AC7EFF2CC592FF2DC894FF2DC693FF2AAE
          80FF258560FF1A563DD405110C3D00000007000000010000000000000003040E
          0A31206548ED299D74FF2FC896FF2EC996FF56D4ACFF68DAB5FF3BCD9DFF30C9
          96FF32CA99FF2BA479FF227050F805110C3D00000005000000000000000A1A57
          3DD02EA57CFF33CA99FF2EC896FF4CD2A8FF20835CFF00673BFF45BE96FF31CB
          99FF31CB98FF34CC9CFF31AD83FF1B5C41D300010113000000020B23185E2E8A
          66FF3BCD9EFF30CA97FF4BD3A9FF349571FF87AF9DFFB1CFC1FF238A60FF45D3
          A8FF36CF9FFF33CD9BFF3ED0A3FF319470FF0F32237F00000007184D37B63DB3
          8CFF39CD9FFF4BD5A9FF43A382FF699782FFF8F1EEFFF9F3EEFF357F5DFF56C4
          A1FF43D5A8FF3ED3A4FF3CD1A4FF41BC95FF1B5C43CD0000000B1C6446DF4BCA
          A4FF44D2A8FF4FB392FF4E826AFFF0E9E6FFC0C3B5FFEFE3DDFFCEDDD4FF1B75
          4FFF60DCB8FF48D8ACFF47D6AAFF51D4ACFF247A58F80000000E217050F266D9
          B8FF46D3A8FF0B6741FFD2D2CBFF6A8F77FF116B43FF73967EFFF1E8E3FF72A2
          8BFF46A685FF5EDFBAFF4CD9AFFF6BE2C2FF278460FF020604191E684ADC78D9
          BEFF52DAB1FF3DBA92FF096941FF2F9C76FF57DEB8FF2D9973FF73967EFFF0EA
          E7FF4F886CFF5ABB9AFF5BDEB9FF7FE2C7FF27835FF80000000C19523BAB77C8
          B0FF62E0BCFF56DDB7FF59DFBAFF5CE1BDFF5EE2BEFF5FE4C1FF288C67FF698E
          76FFE6E1DCFF176B47FF5FD8B4FF83D5BDFF1E674CC60000000909201747439C
          7BFF95ECD6FF5ADFBAFF5EE2BDFF61E4BFFF64E6C1FF67E6C5FF67E8C7FF39A1
          7EFF1F6D4AFF288B64FF98EFD9FF4DAC8CFF1036286D00000004000000041C5F
          46B578C6ADFF9AEED9FF65E5C0FF64E7C3FF69E7C6FF6BE8C8FF6CE9C9FF6BEA
          C9FF5ED6B6FF97EDD7FF86D3BBFF237759D20102010C0000000100000001030A
          0718247B5BDA70C1A8FFB5F2E3FF98F0DAFF85EDD4FF75EBCEFF88EFD6FF9CF2
          DDFFBAF4E7FF78CDB3FF2A906DEA0615102E0000000200000000000000000000
          0001030A07171E694FB844AB87FF85D2BBFFA8E6D6FFC5F4EBFFABE9D8FF89D8
          C1FF4BB692FF237F60CB05130E27000000030000000000000000000000000000
          000000000001000000030A241B411B60489D258464CF2C9D77EE258867CF1F71
          56B00E3226560000000600000002000000000000000000000000}
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = btnMarcarClick
      end
      object btnDesmarcar: TBitBtn
        Left = 40
        Top = 22
        Width = 25
        Height = 21
        Hint = 'Desmarcar Todos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000020000000A00000010000000090000000200000000000000000000
          00020000000A000000120000000C000000030000000000000000000000000000
          00020000000F0F0742921D0F7EEF0603347A0000000E00000002000000020000
          000F0804347C1D0F7EF00F084194000000120000000200000000000000000000
          0008120B47923233AFFF3648CCFF1D1EA5FF0603357A0000000F0000000F0703
          357C1F20A5FF3747CCFF2D2FAEFF120B46950000000B00000000000000000000
          000C281C8DF1596CD8FF3B51D3FF3A4FD2FF1E22A6FF0602347D0502357E2022
          A6FF3A50D3FF3A50D3FF4C5FD4FF291D8CF10000001000000000000000000000
          0006130F3C734D4FBAFF667EE0FF415AD6FF415AD7FF1F24A7FF2529A8FF415A
          D7FF415AD7FF5B72DEFF484AB8FF130F3C790000000900000000000000000000
          00010000000A16123F73585CC1FF758DE6FF4A64DBFF4A65DBFF4A65DBFF4A64
          DBFF6983E3FF5356C0FF16123F780000000C0000000200000000000000000000
          0000000000010000000A191643755D63C7FF6783E5FF5774E2FF5774E2FF5774
          E2FF565CC6FF1916437A0000000D000000020000000000000000000000000000
          00000000000100000009100E3D734A50BEFF7492EBFF6383E7FF6483E7FF6383
          E7FF3840B6FF0B0839780000000C000000020000000000000000000000000000
          0001000000071413416E555CC5FF85A1EFFF7897EDFF9CB6F4FF9DB7F5FF7997
          EEFF7796EDFF414ABCFF0E0C3C730000000A0000000100000000000000000000
          00041818456B636CCFFF93AFF3FF83A1F1FFA6BFF7FF676DCAFF7E87DDFFAFC7
          F8FF83A3F2FF83A1F1FF5058C4FF121040710000000600000000000000000000
          00065759C3EFAFC6F6FF8EADF4FFABC4F8FF6F76D0FF1817456F24244F70868E
          E1FFB5CCF9FF8DACF4FFA1B8F4FF5758C3EF0000000900000000000000000000
          000331326B8695A0EAFFC0D3F9FF7880D7FF1C1C496B00000006000000072527
          526C8B93E6FFC1D3F9FF949EE9FF303168870000000500000000000000000000
          00010000000431336B825E62CBEC1F204D680000000500000001000000010000
          00052728536B5E62CBEC31326883000000070000000100000000000000000000
          0000000000000000000200000004000000020000000100000000000000000000
          0001000000030000000500000004000000010000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = btnDesmarcarClick
      end
    end
    object btnNFe: TcxButton
      Left = 651
      Top = 2
      Width = 130
      Height = 56
      Align = alRight
      Caption = 'Visualizar XML'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 89
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnNFeClick
      ExplicitLeft = 647
    end
  end
  inherited pnlDados: TPanel
    Width = 1173
    Height = 511
    ExplicitWidth = 1169
    ExplicitHeight = 510
    inherited pgcManutencao: TPageControl
      Width = 1169
      Height = 507
      ExplicitWidth = 1165
      ExplicitHeight = 506
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1161
        ExplicitHeight = 479
        inherited pnlDadosPrincipais: TPanel
          Width = 1161
          Height = 479
          ExplicitWidth = 1157
          ExplicitHeight = 478
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 77
            Width = 1157
            Height = 400
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 1153
            ExplicitHeight = 399
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              ScrollbarAnnotations.CustomAnnotations = <>
              OnCustomDrawCell = cxgrdCadastroDBTableView1CustomDrawCell
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = DMNotaFiscalEmitida.dsLISTA_XMLCONTADOR
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <
                item
                  Position = spFooter
                  Column = cxgrdCadastroDBTableView1NF_SERIE
                end>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'NF_ID'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'NF_VALOR_TOTAL'
                  Column = cxgrdCadastroDBTableView1NF_VALOR_TOTAL
                end
                item
                  Kind = skCount
                  Column = cxgrdCadastroDBTableView1NF_ID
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
              object cxgrdCadastroDBTableView1NF_SELECIONADO: TcxGridDBColumn
                Caption = 'Sel.'
                DataBinding.FieldName = 'NF_SELECIONADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.FullFocusRect = True
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'F'
                Properties.OnChange = cxgrdCadastroDBTableView1NF_SELECIONADOPropertiesChange
                Width = 35
              end
              object cxgrdbclmnCadastroDBTableView1NF_XML_VALIDADO: TcxGridDBColumn
                Caption = 'Assinado'
                DataBinding.FieldName = 'NF_XML_VALIDADO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    ImageIndex = 0
                    Value = 'S'
                  end
                  item
                    ImageIndex = 2
                    Value = 'N'
                  end>
                Properties.ShowDescriptions = False
                Width = 54
              end
              object cxgrdCadastroDBTableView1NF_ID: TcxGridDBColumn
                Caption = 'C'#243'digo'
                DataBinding.FieldName = 'NF_ID'
                Options.Editing = False
                Width = 68
              end
              object cxgrdCadastroDBTableView1NF_MODELO: TcxGridDBColumn
                Caption = 'Modelo'
                DataBinding.FieldName = 'NF_MODELO'
                Options.Editing = False
                Width = 43
              end
              object cxgrdCadastroDBTableView1NF_SERIE: TcxGridDBColumn
                Caption = 'S'#233'rie'
                DataBinding.FieldName = 'NF_SERIE'
                Options.Editing = False
                Width = 39
              end
              object cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn
                Caption = 'N'#186' NF-e/NFC-e'
                DataBinding.FieldName = 'NF_NUMERO'
                Options.Editing = False
                Width = 83
              end
              object cxgrdCadastroDBTableView1NF_DT_EMISSAO: TcxGridDBColumn
                Caption = 'Dt. Emiss'#227'o'
                DataBinding.FieldName = 'NF_DT_EMISSAO'
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VALOR_TOTAL: TcxGridDBColumn
                Caption = 'Valor Total'
                DataBinding.FieldName = 'NF_VALOR_TOTAL'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 92
              end
              object cxgrdCadastroDBTableView1NF_DESTINATARIO: TcxGridDBColumn
                Caption = 'Destinat'#225'rio'
                DataBinding.FieldName = 'NF_DESTINATARIO'
                Options.Editing = False
                Width = 307
              end
              object cxgrdbclmnNFE_CAMINHO_XML: TcxGridDBColumn
                Caption = 'Nome arquivo XML'
                DataBinding.FieldName = 'NFE_CAMINHO_XML'
                Width = 336
              end
              object cxgrdCadastroDBTableView1NOP_CFOP: TcxGridDBColumn
                Caption = 'CFOP'
                DataBinding.FieldName = 'NOP_CFOP'
                Options.Editing = False
                Width = 46
              end
              object cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn
                Caption = 'Descri'#231#227'o CFOP'
                DataBinding.FieldName = 'NOP_DESCRICAO_NF'
                Options.Editing = False
                Width = 295
              end
              object cxgrdCadastroDBTableView1NF_DATA_SAIDA: TcxGridDBColumn
                Caption = 'Dt. Sa'#237'da'
                DataBinding.FieldName = 'NF_DATA_SAIDA'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_HORA_SAIDA: TcxGridDBColumn
                Caption = 'Hora Sa'#237'da'
                DataBinding.FieldName = 'NF_HORA_SAIDA'
                Visible = False
                Options.Editing = False
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdCadastroDBTableView1
            end
          end
          object pnl5: TPanel
            Left = 2
            Top = 2
            Width = 1157
            Height = 75
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            ExplicitWidth = 1153
            object grpModelo: TGroupBox
              AlignWithMargins = True
              Left = 348
              Top = 7
              Width = 106
              Height = 61
              Align = alLeft
              Caption = '| Modelo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object cbbFormaEmissao: TJvComboBox
                Left = 10
                Top = 32
                Width = 86
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'NF-E'
                Items.Strings = (
                  'NF-E'
                  'NFC-E'
                  'CT-E')
                ItemIndex = 0
              end
            end
            object grpSerie: TGroupBox
              AlignWithMargins = True
              Left = 460
              Top = 7
              Width = 106
              Height = 61
              Align = alLeft
              Caption = '| S'#233'rie |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object edtSerie: TcxTextEdit
                Left = 10
                Top = 32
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
                TabOrder = 0
                Width = 86
              end
            end
            object grpAgrupar: TGroupBox
              AlignWithMargins = True
              Left = 572
              Top = 7
              Width = 106
              Height = 61
              Align = alLeft
              Caption = '| Agrupar por |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 4
              object cbbAgrupar: TJvComboBox
                Left = 10
                Top = 32
                Width = 86
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'NENHUM'
                OnChange = cbbAgruparChange
                Items.Strings = (
                  'NENHUM'
                  'SERIE'
                  'EMISSAO'
                  'CFOP')
                ItemIndex = 0
              end
            end
            object grpTipo: TGroupBox
              AlignWithMargins = True
              Left = 217
              Top = 7
              Width = 125
              Height = 61
              Align = alLeft
              Caption = '| Tipo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cbbTipo: TJvComboBox
                Left = 10
                Top = 32
                Width = 105
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'SAIDA'
                OnChange = cbbTipoChange
                Items.Strings = (
                  'ENTRADA'
                  'SAIDA'
                  'CANCELADAS'
                  'INUTILIZADAS')
                ItemIndex = 1
              end
            end
            object grpExportar: TGroupBox
              AlignWithMargins = True
              Left = 684
              Top = 7
              Width = 351
              Height = 61
              Align = alLeft
              Caption = '| Exportar xml recebidos para software de Terceiros |'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 5
              Visible = False
              object edtExportar: TJvComboEdit
                Left = 10
                Top = 32
                Width = 331
                Height = 21
                ImageKind = ikEllipsis
                TabOrder = 0
                Text = ''
                OnButtonClick = edtExportarButtonClick
              end
            end
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 204
              Height = 61
              Align = alLeft
              Caption = '| Informe o per'#237'odo da consulta |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              object lbl3: TLabel
                Left = 10
                Top = 17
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
              object lbl4: TLabel
                Left = 105
                Top = 17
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
              object edtDataInicial: TJvDateEdit
                Left = 10
                Top = 32
                Width = 89
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
              end
              object edtDataFinal: TJvDateEdit
                Left = 105
                Top = 32
                Width = 89
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
              end
            end
            object btnSelecionar: TcxButton
              Left = 1038
              Top = 4
              Width = 109
              Height = 67
              Align = alLeft
              Caption = '[F2] - Filtrar'
              LookAndFeel.NativeStyle = True
              LookAndFeel.SkinName = ''
              OptionsImage.ImageIndex = 90
              OptionsImage.Images = DMBase.ilControles
              OptionsImage.Layout = blGlyphTop
              TabOrder = 6
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnSelecionarClick
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  object dxComponentPrinter: TdxComponentPrinter
    CurrentLink = dxComponentPrinterLink1
    Version = 0
    Left = 56
    Top = 336
    PixelsPerInch = 96
    object dxComponentPrinterLink1: TdxGridReportLink
      Active = True
      Component = cxgrdCadastro
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 6350
      PrinterPage.GrayShading = True
      PrinterPage.Header = 6350
      PrinterPage.Margins.Bottom = 12700
      PrinterPage.Margins.Left = 12700
      PrinterPage.Margins.Right = 12700
      PrinterPage.Margins.Top = 12700
      PrinterPage.PageSize.X = 210000
      PrinterPage.PageSize.Y = 297000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ReportDocument.CreationDate = 45974.685184687500000000
      OptionsDetails.StartFromFocusedView = True
      OptionsSize.AutoWidth = True
      OptionsView.Caption = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object JvSelectDirectory1: TJvSelectDirectory
    Left = 368
    Top = 336
  end
end
