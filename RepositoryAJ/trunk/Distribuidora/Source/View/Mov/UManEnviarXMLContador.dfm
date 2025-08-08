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
      object btnDesmarcar: TBitBtn
        Left = 39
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
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333333333000033338833333333333333333F333333333333
          0000333911833333983333333388F333333F3333000033391118333911833333
          38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
          911118111118333338F3338F833338F3000033333911111111833333338F3338
          3333F8330000333333911111183333333338F333333F83330000333333311111
          8333333333338F3333383333000033333339111183333333333338F333833333
          00003333339111118333333333333833338F3333000033333911181118333333
          33338333338F333300003333911183911183333333383338F338F33300003333
          9118333911183333338F33838F338F33000033333913333391113333338FF833
          38F338F300003333333333333919333333388333338FFF830000333333333333
          3333333333333333333888330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = btnDesmarcarClick
      end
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
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333330000333333333333333333333333F33333333333
          00003333344333333333333333388F3333333333000033334224333333333333
          338338F3333333330000333422224333333333333833338F3333333300003342
          222224333333333383333338F3333333000034222A22224333333338F338F333
          8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
          33333338F83338F338F33333000033A33333A222433333338333338F338F3333
          0000333333333A222433333333333338F338F33300003333333333A222433333
          333333338F338F33000033333333333A222433333333333338F338F300003333
          33333333A222433333333333338F338F00003333333333333A22433333333333
          3338F38F000033333333333333A223333333333333338F830000333333333333
          333A333333333333333338330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = btnMarcarClick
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
      ReportDocument.CreationDate = 45663.794279583340000000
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
