inherited frmManEnviarXMLContador: TfrmManEnviarXMLContador
  Caption = 'Enviar XML por E-Mail'
  ClientHeight = 571
  ClientWidth = 1173
  OnClose = FormClose
  ExplicitWidth = 1179
  ExplicitHeight = 600
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 525
    Width = 1173
    ExplicitTop = 525
    ExplicitWidth = 1173
    object lblStatus: TLabel [0]
      AlignWithMargins = True
      Left = 89
      Top = 5
      Width = 429
      Height = 36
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
    inherited btnFechar: TBitBtn
      Left = 1041
      Top = 2
      Width = 130
      Height = 42
      Align = alRight
      ExplicitLeft = 1041
      ExplicitTop = 2
      ExplicitWidth = 130
      ExplicitHeight = 42
    end
    inherited btnCancelar: TBitBtn
      Left = 781
      Top = 2
      Width = 130
      Height = 42
      Align = alRight
      ExplicitLeft = 781
      ExplicitTop = 2
      ExplicitWidth = 130
      ExplicitHeight = 42
    end
    inherited btnConfirmar: TBitBtn
      Left = 911
      Top = 2
      Width = 130
      Height = 42
      Align = alRight
      ExplicitLeft = 911
      ExplicitTop = 2
      ExplicitWidth = 130
      ExplicitHeight = 42
    end
    object grpMarcar: TGroupBox
      AlignWithMargins = True
      Left = 5
      Top = 2
      Width = 78
      Height = 39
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
        Top = 16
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
        Top = 16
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
    object btnExportar: TBitBtn
      Left = 651
      Top = 2
      Width = 130
      Height = 42
      Align = alRight
      Caption = 'Exportar Excel'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        200000000000000400000000000000000000000000000000000005394A72078D
        BEFF078DBEFF078DBEFF078DBEFF078DBEFF078DBEFF078DBEFF078DBEFF078D
        BEFF078DBEFF0C8518FF078DBEFF000000000000000000000000078DBEFF0E92
        C2FF76C5E2FF9BDFFAFF67CEF9FF67CEF9FF67CEF9FF67CEF9FF67CEF8FF67CE
        F9FF0C8518FF3CBC5DFF0C8518FF1999C9FF0000000000000000078DBEFF30A9
        D7FF33A4CDFFBEECFCFF73D8FAFF73D7F9FF73D8FAFF73D8F9FF73D7FAFF0C85
        18FF52D97FFF62ED97FF41C465FF0C8518FF078DBEFF00000000078DBEFF72D6
        FAFF078DBEFFD3E7EDFF95BAC4FF95BBC4FF95BBC4FF95BAC4FF0C8518FF46CE
        6CFF59E488FF58E188FF61EB94FF40C165FF0C8518FF00100055078DBEFF79DD
        FBFF098DBDFFB2E1EBFFCEF2EDFFB6E0DAFFB2DCD4FF0C8518FF0C8518FF0C85
        18FF0C8518FF56E184FF47CD6EFF0C8518FF0C8518FF0C8518FF078DBEFF82E3
        FCFF248AB1FF62BAD7FFDEF9F3FF67CADCFF62C6D2FF67CADCFF67CADCFFB2D9
        CCFF0C8518FF4EDD79FF36BA54FF0C8518FFC9F0F3FF078DBEFF078DBEFF8AEA
        FCFF76858FFF1C98C5FFFFFFFFFFDFFDFEFFDAFBFEFFE1FCFEFFDDF9FCFFD8F4
        F7FF0C8518FF40D065FF0C8518FFEAFEFEFFD2F3F8FF078DBEFF078DBEFF93F0
        FEFFB4867AFF098EBFFF078DBEFF078DBEFF078DBEFF078DBEFF078DBEFF0C85
        18FF2AB743FF2DBA49FF0C8518FF078DBEFF078DBEFF078DBEFF078DBEFF9BF5
        FEFFBA8D7DFFFEF9F2FF078DBBFF8EF1FEFF94EBFFFFBEF4FFFF84D6EDFF0C85
        18FF21B538FF0C8518FF8C5D5CFF000000000000000000000000078DBEFFFEFE
        FEFFC29581FFFEFCF9FF078DBBFF4FD0E6FF3EB2CEFF43B4CEFF0C8518FF0C85
        18FF0C8518FFFEDFBFFF8C5D5CFF00000000000000000000000000161F4F078D
        BEFFCA9B83FFFEFEFDFF078DBBFF56DDF2FF0C8518FF0C8518FF0C8518FF0E80
        AAFFD2C1ADFFFEE3C8FF8C5D5CFF000000000000000000000000000000000000
        0000D1A286FFFEFEFDFF078DBBFF6AF4FEFF4DF4FFFF9CFBFFFF5CD1F0FF0E80
        AAFFAFA19FFFBAA9AAFF8C5D5CFF000000000000000000000000000000000000
        0000D8A98AFFFEFEFDFF078DBBFFF0FFFFFFC6FFFFFFB1FFFFFF9FFEFEFF0E80
        AAFF9C7066FFB48176FFB17F74FF000000000000000000000000000000000000
        0000DFB08DFFFEFEFEFFFEFEFEFF078DBBFF078DBBFF078DBBFF078DBBFF8A63
        5BFFE2AE6BFFE49B42FFE49B42FF000000000000000000000000000000000000
        0000E4B58EFFFEFEFEFFFEFEFEFFFEFEFEFFFEFDFCFFFEFBF8FFFEFBF8FFAD7C
        71FFEBB56FFFE49B42FF00000000000000000000000000000000000000000000
        0000E8B890FFDCA887FFDCA887FFDCA887FFDCA887FFDCA887FFDCA887FFB481
        76FFF0B25EFF0000000000000000000000000000000000000000}
      ParentFont = False
      TabOrder = 4
      OnClick = btnExportarClick
    end
    object btnNFe: TBitBtn
      Left = 521
      Top = 2
      Width = 130
      Height = 42
      Align = alRight
      Caption = 'XML NFC-e/NF-e'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        0E070000424D0E0700000000000036040000280000001A0000001A0000000100
        080000000000D8020000F92D0000F92D00000001000000000000FFFFFF00F5FF
        FF00FFFCF800CCFFFF00D7FCFD00FFF8F700A0FFFF00B2FCFF00F6F7F800C9FA
        F700F7F6F200FFF5F0007BFEF400FFF2EE00FCEBFF00FFF2E800F1EFEF00E6EC
        EF00FFEFDB00E6F0DD00F4EAEB00F5E8E600FFEBD800FFE8E0002AF4FF00FFED
        C800E7E6E500DCECD1007FE7FF00D9E6E400CEDFFD009FE4FF00FFE8D000FFE5
        D400A1E0FF00F0E5D1008EE7EB00B5DFF70066E5FF004AE8FD0067E3FF00D7E8
        C900FFE5C50095DDFF00B9E0E700C9E7CB00C8DEE700D6DEE500F0DDDD001DE9
        F900DCDDDE00E5DEDB00F7DCDA00FFDECE00C8E0D800FFE0BE00E0D6EC00DADD
        D500A6DBED00FFDCC500E6DCCE004DDCFC0078DCEE00F0DCC700EED7D200F3D9
        C700FFDEB600E9D7D000F2DBBB00D6D6D400DDDBBF004FDDEB00DFD7CF00CBD4
        DB005BD5FE00FFD6BC002DE8C600FFD6B60066D9E100F6D5BD00B4D4D900E7DB
        B000C2D7C500C6DDAF00FFD6AE004AD7EA00F8D2B5003DD4EE0085DBBA00CBD1
        BC00F3D2AD00CCCCCC00C7D8A300FFD0AD00E0CAC800D7DC8F00F8CBB800BFD8
        A20070D0D400F5D2A000F8CEA500FFCCA500D6C9BE00B7D4A40047CEDC00F6C9
        B400BAD69D00C7C6C50083CCC200E6C8A800E7C1BA00F2C4AE00CCCC9900D8C6
        AB00EDC6A40084C1D800B6D09700B1C8AD00FFC59800BEBFBD00F5BABC00EDBC
        B100C1BCBE0093BCCB00EBB9B000DAC09400BFC97F00B4C19C00ECB6AE00BDC5
        8D00B8B6B600E7B4AC00DEB1B70056C0A700DEB1AD00A1C57900E8B1A500E6AC
        B1003EBBAF00CDBD7800D3ACB000B2B0AD00E2B0980017BDAC00DFAAA700ECAE
        9200AFADA900AFBE6C00D3B08D00CFB3830074B1A30074C16800A4A8AC00CAB0
        850095BD6900C5B27E00AAAC9300C5A993002BBB8D0084BE6400C2AD8300CCA6
        9400DBA29900BBB36B00B2A59B00C7A68B008FB95900A6B45E0025AE9D00B0A0
        9300AAAA6900CC99990078B651004BAD7A00BD9E85009CB34800B1A471009999
        990095B04900A5A36C00AC988800B498830064A6700092A563008F949A009790
        960079AC410056A85100AD907F00B89273009F90840076AA3A0073A44C0081A7
        3D0078A935006AA73E008AA146008C8B8C006CAF1B009BA03C009197580044A0
        4F0074A72B00879C430082A2300069A2330084A2260079A4240072A030008A85
        8200659D3A00789F2A0064A41800899E20001DA1360098807500609F21007391
        4900887E7F006C9C1E00479B2B00877F7700997E6D00599E1800958166005F9B
        130066961A00579C0B00639224001F952F0051961600A96F7700539900005A92
        0F003A8B3300658D1E0043980600807266005A9402006F90090048940000568D
        1200778706004B8A0000856D500058821500388903003B8300007F7900006C60
        5300347502002B58000000000000000000000000000000000000000000000000
        00000032100517424B000000000000000000000067720000000000537F9C8245
        32414D4D4D3B000000000000000000003B4300000029C3E2D2EAC0672E404B4D
        4D4D160000000000000000005C43000000CDF5460C4C97DBBB6C494F42422A00
        0000000000000000735C000053E9710318060046BFD68584644D3B0000000000
        000000003A5C00006AC133266815000002B2F6B38056424D1600000000000000
        3A5C000061C14528623402000535C7F3B0835A425D5D4D000000000041700000
        53CA591C4E430B000B000A9FF7E09042425D763B00000000557300001BC2811F
        471D0F0000321A14C3FAAE78562A5454000000006D20000000A6B2253D090500
        82B46D3551D4DB907937376521000000726B0000006ACF524A24001DF9BD6464
        4D8BE8C4896F4254210000003D4300000013C1932B57041482664343435ED9F6
        AA8956542100000072610000000074CA757B36001A1A14140A0AB9FBD4A07C54
        4D00000073740000000000ACCC916E0098D76F4D2001B1F4CFD0A160544B0000
        726B00164B5D3570E3AF883011D1B56F1211DAAB5FF0C8834B543B000000005D
        5D4D4D35A7F0A37C15118248087ADE3F12D3F1A569375D000000164254544220
        20BAEC9590230005489D7219177EF0C8804D4D0000000035376472421635D8E6
        94A27242724D2A4D3544D4EB8E4B3F000000006B1541BCAE6D8488DFD8949072
        422A4D5D4D21AFEF963A2F0000000098770082ED3CB8E763C6DB948672545464
        2A055CD5A83D2E0000000082C50011DD4849F9A299E9E19B806F4D4F390113CE
        AD55500000000045B13245BEA9001D778C7DD3EEB7732208300E2DF2B6572C00
        00000000458D6B82D70077BE5E0D239AF0D68F3E1E38CBF88A27040000000000
        0098005BD1007AA4923200005CACDCE5C9E4F39E310600000000000000320000
        4500000045000000000046748787580C07000000000000000000000000000000
        000000000000000000000000000000000000}
      ParentFont = False
      TabOrder = 5
      OnClick = btnNFeClick
    end
  end
  inherited pnlDados: TPanel
    Width = 1173
    Height = 525
    ExplicitWidth = 1173
    ExplicitHeight = 525
    inherited pgcManutencao: TPageControl
      Width = 1169
      Height = 521
      ExplicitWidth = 1169
      ExplicitHeight = 521
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1161
        ExplicitHeight = 493
        inherited pnlDadosPrincipais: TPanel
          Width = 1161
          Height = 493
          ExplicitWidth = 1161
          ExplicitHeight = 493
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 77
            Width = 1157
            Height = 414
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
                  'CT-E'
                  'TODOS')
                ItemIndex = 0
              end
            end
            object btnSelecionar: TBitBtn
              AlignWithMargins = True
              Left = 1041
              Top = 7
              Width = 109
              Height = 61
              Align = alRight
              Caption = '[F2] - Filtrar'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                76060000424D7606000000000000360400002800000018000000180000000100
                0800000000004002000000000000000000000001000000000000FF00FF00004B
                0000004E000000580000005E0000015D0400055E080000620000006600000260
                050001690200006F000004640A0005670D00076A0F0000730000007600000376
                08000C731500760376000A4A52000D5862000D5A6400C47B0000FF7E00000081
                0000018603000289060003810800048E0A0005910E00078612000A8C1B001080
                1E0007961300099816000A9A19000C9D1D00149110001488230019932B001C9A
                3100189D33001E9E34000DA021000EA324000FA4280010A5280011A72C001CA9
                2F0013AB300015AD35001DA5390016B0390018B23D0020A5390019B641001BB8
                45001CB845001DBB49001FBF4D0023AC400032A54B0028B4450027B548002EBB
                550028CC4F0021C2500023C5530026C9560029CD5A0033CC580034CC59002FD7
                51002FD850002DD35E002FD7620031D9640034DD670036E16A003BE76F003EEB
                730041EF760045F67B0045F67F0047F87E00DAAB1F00E0B73B00E0B83B00E2AB
                6F00E3C15200E5C65B00E7C96600FC00FC00FF78FF0000A6BD0045F6800049FB
                80004BFE820000B1CA0000C4E00000C9E30000CCE90000D7F40054E6F7007FFA
                F800EDD78A00EFDC9800F6E9BD00FA95FA0081FFFE00F8F2D400FFFFFF000000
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
                0000000000000000000000000000000000000000000000000000000001010101
                0000000000000000000000000000000000000005426049190100000000000000
                0000000000000000000000054260491901000000000000000000000000000000
                0000000542604919010000000000000000000000000000000000000542544919
                0100000000000000000000000000000000000005426049190100000000000000
                0000000000000000000000053E41312601000000000000000000000000000000
                0000052A443830241C0100000000000000000000000000000005344B44363023
                1B100100000000000000000000000000053D4F463C362C221B19100100000000
                00000000000000053F524E463C322C1E1919191001000000000000000000053F
                61514E443832242219191919100100000000000000053F6155504C443830241D
                191919191910010000000000052A482A2A210E0D0D0505050505050808101001
                00000005010105050A101F206E66635F143F372A271201010100050510101717
                17172430326E656465155461616161480601000508175B5A5856173032386E67
                6767154837285E010100000000596B6A5C5817010101016E67150101015E5E13
                0000000000596F6C6A5A170000000000680000006D5E5D13130000000059706F
                6B5B1800000000000000006D6D5D5D5D13130000000059595959000000000000
                000000006D6D5D131300000000000000000000000000000000000000006D5E13
                000000000000000000000000000000000000000000005E000000}
              Layout = blGlyphTop
              ParentFont = False
              Spacing = 2
              TabOrder = 6
              OnClick = btnSelecionarClick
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
                  'INUTILIZADAS'
                  'TODOS')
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
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 5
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
    object dxComponentPrinterLink1: TdxGridReportLink
      Active = True
      Component = cxgrdCadastro
      PageNumberFormat = pnfNumeral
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
      ReportDocument.CreationDate = 45936.663149317130000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      OptionsDetails.StartFromFocusedView = True
      OptionsSize.AutoWidth = True
      OptionsView.Caption = False
      BuiltInReportLink = True
    end
  end
  object JvSelectDirectory1: TJvSelectDirectory
    Left = 368
    Top = 336
  end
end
