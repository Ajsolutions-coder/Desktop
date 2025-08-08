inherited FrmManBoletoRemessa: TFrmManBoletoRemessa
  Caption = 'Manuten'#231#227'o de Boletos Banc'#225'rios - Arquivo de Remessa'
  ClientHeight = 620
  ClientWidth = 1170
  OnClose = FormClose
  ExplicitWidth = 1176
  ExplicitHeight = 649
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 574
    Width = 1170
    ExplicitTop = 574
    ExplicitWidth = 1170
    object btnCancelarRemessa: TBitBtn [0]
      Left = 832
      Top = 7
      Width = 161
      Height = 30
      Anchors = [akRight, akBottom]
      Caption = 'Cancelar Remessa [10]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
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
      TabOrder = 4
      OnClick = btnCancelarRemessaClick
    end
    object btnGerarRemessa: TBitBtn [1]
      Left = 832
      Top = 7
      Width = 161
      Height = 30
      Anchors = [akRight, akBottom]
      Caption = 'Gerar Remessa [F12]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        06060000424D0606000000000000C60300002800000018000000180000000100
        08000000000040020000120B0000120B0000E4000000E400000000000000FFFF
        FF00B3B2B500ACABAE00FAF9FC00F4F3F600C9C8CB00A7A5A900DCDADE00A9A8
        AA009A999B00EDECEE00D3D2D400C3C2C400C1C0C200B5B4B600B2B1B300AEAD
        AF00ABA8AD00A9A6AB0085838600A8A6A9009F9DA000A8A5A900A5A2A600A29F
        A30094919500B4B1B500EBE8EC00D0CDD100A39FA400DEDADF00D5D1D600A8A3
        A900CDC8CE00FF00FF00CEC8CE00ACA7AC00DFD9DF00DCD6DC00D5D0D500D3CE
        D300D2CDD200D0CBD000CFCACF00CCC7CC00CBC6CB009F9B9F00D7D2D700E7E3
        E700DBD7DB00B7B4B700ADAAAD00E2DFE200D1CED100F3F1F300F0EEF000BEBC
        BE00B0AEB000F1F0F100948C9300988C9600D4CED300E8E3E700DAD5D900D9D4
        D800EDE9EC00DEDADD00BAB3B800DFDCDE00ABA4A8009F999B00FFFEFE00ABAA
        AA00A09F9F009C9B9B0097969600939292008E8D8D00A67A7600A4787400A67B
        7700A67B7800F1D5C100D1752100D98C4700DB945300ECC19B00EFCDAF00F9EE
        E400E1A04B00E3A75A00E4A95D00E6B06800E6B16C00E6B26E00FFF6EA00FFE9
        C800FFEED500FFF0DA00FFF1DC00FFF3E200FFF5E600FFF7EC00FFF8EE00FFF9
        F000FFFBF500FFFDFA00FFE5BC00FFE6BD00FFE6BE00FFE7C100FFE7C200FFE8
        C300FFE9C500FFE9C700FFEBCA00FFEBCC00FFECCE00FFEDD100FFEED300FFF0
        D800FFF4E300FFFAF200FFEBC900FFF0D700FFF2DC00FFF3DF00FFF4E100FFF5
        E400FFF6E700FFFCF700FFF8EB00FFFDF900FFFEFC008B8C8B0068966A00579B
        5B007476750080838200A1A4A300898C8C0066686800FDFFFF00ABADAD006667
        6700BDBEBE009FA0A0009B9C9C009A9B9B008B8C8C008A8B8B00888989006F72
        73007F828300B4E8FF00B9EAFF005557580067696A0065676800646667006365
        6600616364007B7D7E00707273006F7172006E7071006D6F70006C6E6F006B6D
        6E00ABADAE00A2DFFF0035A5FC0037A7FC003BAAFD003CABFD002497F9002699
        FA00299BFA002B9DFA002E9FFB0033A3FB006A9AC300188DF700198EF7001B8F
        F8001D91F8001F93F8002194F900125BA3004D86BC00749FC800EAF0F6006465
        66005A5B5C007273740066676800919293008D8E8F006A6B6D0091929400B7B8
        BA00F1F2F40070707300FCFCFF00F2F2F500BDBDC000F8F8FA00F1F1F300EAEA
        EC00E9E9EB00BBBBBD00B8B8BA00FCFCFD00DADADB0099999A0086868700D8D8
        D800A9A9A900A5A5A500A3A3A300A0A0A0009E9E9E0099999900959595009191
        91008F8F8F0085858500232323232323232323504F4F4F4F4F4F4F4F4F4F4F4F
        4F502323232323232323235165647978767C726F6E6C6C6C6C4F2323232323A1
        A1A2C251846680647D787561716F6D6C6C4F23232323A1CB1A8E87517B686081
        7F6362777573716F6D51232323A114C30A8E3D516B6A7B5A5B5B5B5B5B5A7472
        70512323A11933C71E9188510186856A696782657E7D7876745123A1182717A9
        219F89510101485C5E5E5E5E5F5D647D7751A118272E17A809A03C5101010101
        486B837BCC5358576352A1262E2D15A711A04E51010101010101866B59565554
        7A52A1282D2D15A710A04E510101010101010148C0BFB6BE6751A141222D17A6
        0FC1E25101010101010101018F9C9BAB6A51A1322B2407A5D4A14D5151515151
        51515151515151515151A11F2A2B13A5D3A04C98E3E3E198C223232323232323
        2323A13520291299CEC4DEE04CE2DFE1A223BD23232323232323A13F403E03A4
        0E9FDDDF4B4CDC95A1BDB7BD232323232323A142433134A40E9E494BE24DDB94
        BDB9B8B7BD2323232323A137380C1BA4C99D0A93DB4ADABDB1B0BCBBBABD2323
        2323A1370D3A02A73B8D8A91C3D8BDBDBDB4B3B2BDBDBD232323A13BD745D6A3
        97C58C920FC6C3C7BDADACB5BD2323232323A1D5D948D1063416C8968B9AAA90
        BDAFAFAEBD2323232323A101D5CDCA0B353639252F4647A123BDBDAFAFBDBDBD
        BDBDA10101CF04D0D2081D2C44A1A123232323BDBDBDBDBD232323A1A1010101
        051C30A1A1232323232323232323232323232323239EA1A1A1A1A12323232323
        23232323232323232323}
      ParentFont = False
      Spacing = 0
      TabOrder = 3
      OnClick = btnGerarRemessaClick
    end
    inherited btnFechar: TBitBtn
      Left = 999
      Top = 7
      Width = 161
      ExplicitLeft = 999
      ExplicitTop = 7
      ExplicitWidth = 161
    end
    inherited btnCancelar: TBitBtn
      Left = 224
      Top = 6
      Enabled = False
      Visible = False
      ExplicitLeft = 224
      ExplicitTop = 6
    end
    inherited btnConfirmar: TBitBtn
      Left = 352
      Top = 6
      Enabled = False
      Visible = False
      ExplicitLeft = 352
      ExplicitTop = 6
    end
    object btnConfEnvio: TBitBtn
      Left = 665
      Top = 7
      Width = 161
      Height = 30
      Anchors = [akRight, akBottom]
      Caption = 'Confirmar Envio [F12]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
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
      TabOrder = 5
      OnClick = btnConfEnvioClick
    end
  end
  inherited pnlDados: TPanel
    Width = 1170
    Height = 574
    ExplicitWidth = 1170
    ExplicitHeight = 574
    inherited pgcManutencao: TPageControl
      Width = 1166
      Height = 570
      OnChange = pgcManutencaoChange
      ExplicitWidth = 1166
      ExplicitHeight = 570
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1158
        ExplicitHeight = 542
        inherited pnlDadosPrincipais: TPanel
          Width = 1158
          Height = 542
          ExplicitWidth = 1158
          ExplicitHeight = 542
          object grp5: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 56
            Width = 1148
            Height = 481
            Align = alClient
            Caption = '| Boletos sem Remessa |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object cxgrdCadastro: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 51
              Width = 1138
              Height = 425
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                DataController.DataSource = DMBoleto.dsLISTA_BOLETO_SEM_REMESSA
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'BOL_ID'
                    Column = cxgrdbclmnCadastroDBTableView1BOL_STATUS
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'BOL_VALOR_DOCUMENTO'
                    Column = cxgrdbclmnCadastroDBTableView1BOL_VALOR_DOCUMENTO
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracDelayed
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
                object cxgrdbtblvwCadastroDBTableView1BOL_SELECIONADO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_SELECIONADO'
                  PropertiesClassName = 'TcxCheckBoxProperties'
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Width = 28
                end
                object cxgrdbclmnCadastroDBTableView1BOL_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_STATUS'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = ilBoleto
                  Properties.Items = <
                    item
                      Description = 'ABERTO'
                      ImageIndex = 0
                      Value = 'A'
                    end
                    item
                      Description = 'CANCELADO'
                      ImageIndex = 1
                      Value = 'C'
                    end
                    item
                      Description = 'BAIXADO'
                      ImageIndex = 2
                      Value = 'B'
                    end
                    item
                      Description = 'ENVIADO'
                      ImageIndex = 3
                      Value = 'E'
                    end>
                  Properties.ShowDescriptions = False
                  Options.Editing = False
                  Width = 46
                end
                object cxgrdbclmnCadastroDBTableView1BOL_RECEBIMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_RECEBIMENTO'
                  Options.Editing = False
                  Width = 76
                end
                object cxgrdbclmnCadastroDBTableView1BOL_DOCUMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_DOCUMENTO'
                  Options.Editing = False
                  Width = 85
                end
                object cxgrdbclmnCadastroDBTableView1BOL_DT_DOCUMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_DT_DOCUMENTO'
                  Options.Editing = False
                  Width = 90
                end
                object cxgrdbclmnCadastroDBTableView1BOL_DT_VENCIMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_DT_VENCIMENTO'
                  Options.Editing = False
                  Width = 84
                end
                object cxgrdbclmnCadastroDBTableView1BOL_VALOR_DOCUMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_VALOR_DOCUMENTO'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                  Width = 94
                end
                object cxgrdbtblvwCadastroDBTableView1REC_CLIENTE: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_CLIENTE'
                  Options.Editing = False
                  Width = 67
                end
                object cxgrdbclmnCadastroDBTableView1BOL_SACADO_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_SACADO_NOME'
                  Options.Editing = False
                  Width = 297
                end
                object cxgrdbclmnCadastroDBTableView1BOL_SACADO_CNPJ_CPF: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_SACADO_CNPJ_CPF'
                  Options.Editing = False
                  Width = 114
                end
                object cxgrdbtblvwCadastroDBTableView1BOL_CARTEIRA: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_CARTEIRA'
                  Options.Editing = False
                  Width = 54
                end
                object cxgrdbtblvwCadastroDBTableView1BOLC_BANCO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLC_BANCO'
                  Options.Editing = False
                  Width = 51
                end
                object cxgrdbtblvwCadastroDBTableView1BOLC_BANCO_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLC_BANCO_NOME'
                  Options.Editing = False
                  Width = 215
                end
                object cxgrdbtblvwCadastroDBTableView1AGENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'AGENCIA'
                  Options.Editing = False
                  Width = 80
                end
                object cxgrdbtblvwCadastroDBTableView1CONTA: TcxGridDBColumn
                  DataBinding.FieldName = 'CONTA'
                  Options.Editing = False
                  Width = 76
                end
              end
              object cxgrdlvlCadastroLevel1: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView1
              end
            end
            object pnlTituloItens: TPanel
              Tag = 50
              Left = 2
              Top = 15
              Width = 1144
              Height = 33
              Align = alTop
              Alignment = taLeftJustify
              BevelInner = bvLowered
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 1
              object lbl57: TLabel
                Left = 55
                Top = 5
                Width = 108
                Height = 23
                Align = alLeft
                Caption = '   Filtrar: De  '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ExplicitHeight = 19
              end
              object lbl60: TLabel
                Left = 163
                Top = 5
                Width = 5
                Height = 23
                Align = alLeft
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ExplicitHeight = 19
              end
              object Label1: TLabel
                Left = 271
                Top = 5
                Width = 35
                Height = 19
                Caption = '   '#224'  '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object btnDesmarcar: TBitBtn
                Left = 30
                Top = 5
                Width = 25
                Height = 23
                Hint = 'Desmarcar Todos'
                Align = alLeft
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
                Left = 5
                Top = 5
                Width = 25
                Height = 23
                Hint = 'Marcar Todos'
                Align = alLeft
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
              object edtDataFinal: TJvDateEdit
                Left = 312
                Top = 6
                Width = 110
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 2
              end
              object edtDataInicial: TJvDateEdit
                Left = 162
                Top = 6
                Width = 110
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 3
              end
              object btnFiltrar: TBitBtn
                Left = 434
                Top = 4
                Width = 99
                Height = 27
                Caption = 'Filtrar [F1]'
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
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFABA7A68C8888C09596FF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBC9E9E9EBEBE
                  BEFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFACA8A7
                  86868A2A669A4B7BA0C09494FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFBDBDBD9C9C9C767676898989BEBEBEFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF9B9D9D5492C22E99FF1B7CCB557A97C19595FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB0B0B09F9F9FAAAAAA8787
                  878A8A8ABFBFBFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF3DADFF
                  57C1FF4DB1FF3196FA197CC9537997C19495FF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFB2B2B2BFBFBFBABABAA9A9A9858585898989BEBEBEFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FF41ABFF5DBFFE4DAFFF3196FA197BC85A
                  7A97C29594FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB4B4B4C1C1C1BABA
                  BAA9A9A98484848C8C8CBFBFBFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FF42ABFE5CC0FE4DAFFF3096FA197AC8587A96C19494FF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFB4B4B4C1C1C1BABABAA9A9A98484848B8B8BBEBEBE
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF42ACFE5CC0FE4DAFFF2E
                  94FA187AC75F7C97BB9396FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB4B4
                  B4C1C1C1BABABAA8A8A88383838F8F8FBBBBBBFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FF44ADFE5CBFFE4DB0FF2D94F81979C6437397FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5B5C1C1C1BABABAA6A6A6838383
                  818181FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF46AEFE5C
                  BFFE4CB0FF3F97ED577B94FF00FFFF00FFFF00FFAE837EAE837EAE837EAE837E
                  AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFB6B6B6C1C1C1B9B9B9AAAAAA898989FF00FFFF00FFFF00FFA1A1A1A1
                  A1A1A1A1A1A1A1A1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF46AFFE66C5FFA3CCF1BEB3AB867170A980
                  7AAE837EE5D8BDFFFFE2FFFFE2FFFFE0EEDFC6AE837EAE837EFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB6B6B6C6C6C6CACACA
                  B4B4B47B7B7B979797A1A1A1D1D1D1F0F0F0F0F0F0EFEFEFDADADAA1A1A1A1A1
                  A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFDCBFB8C69E8ED8BDA3FFFFDDFFFFDDFFFFDBFFFFDAFFFFDB
                  FFFFDDFFFFE9DEC9B7AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFCACACAAAAAAABDBDBDEEEEEEEEEEEEED
                  EDEDECECECEDEDEDEEEEEEF4F4F4CACACAA1A1A1FF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE857FDEC0A5FFF3
                  C1FCF1C8FFFFDAFFFFD9FFFFDAFFFFE0FFFFE4FFFFEFFFFFFFDDCAC8AE837EFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  A2A2A2C1C1C1E0E0E0E2E2E2ECECECECECECECECECEFEFEFF1F1F1F7F7F7FFFF
                  FFD2D2D2A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFAE837EFFEFB9F5D4A5FBF0C6FFFFDBFFFFDAFFFFDDFFFFEB
                  FFFFF5FFFFFBFFFFFDFFFFFEAE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1DCDCDCCDCDCDE0E0E0EDEDEDEC
                  ECECEEEEEEF5F5F5FAFAFAFDFDFDFEFEFEFEFEFEA1A1A1FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EECD5B4F8D6A2F2C9
                  97FCEDC4FFFFDBFFFFDAFFFFE0FFFFF0FFFFFEFFFFFDFFFFF5FFFFEBE1D3B8AE
                  837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                  D0D0D0CDCDCDC4C4C4E0E0E0EDEDEDECECECEFEFEFF7F7F7FEFEFEFEFEFEFAFA
                  FAF5F5F5CCCCCCA1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFAE837EFFF3BFF4CB95F0C18EF9E5BAFEFDD7FFFFDCFFFFDFFFFFEC
                  FFFFF8FFFFF8FFFFECFFFFE0FFFFE3AE837EFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFA1A1A1DFDFDFC4C4C4BFBFBFD9D9D9EAEAEAED
                  EDEDEFEFEFF5F5F5FBFBFBFBFBFBF5F5F5EFEFEFF1F1F1A1A1A1FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EFFF4C0F3C994EEB8
                  84F5D5A5FDF3CBFFFFDCFFFFDDFFFFE2FFFFE8FFFFE9FFFFE2FFFFDDFFFFE3AE
                  837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                  DFDFDFC3C3C3B9B9B9CDCDCDE4E4E4EDEDEDEEEEEEF0F0F0F3F3F3F4F4F4F0F0
                  F0EEEEEEF1F1F1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFAE837EFFF5C3F6D19CEEB27DF1C593F7E0B3FDF7D0FFFFDCFFFFDD
                  FFFFDDFFFFDDFFFFDBFFFFDAFFFFE1AE837EFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFA1A1A1E1E1E1C9C9C9B5B5B5C2C2C2D5D5D5E6
                  E6E6EDEDEDEEEEEEEEEEEEEEEEEEEDEDEDECECECF0F0F0A1A1A1FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EECD5B4FDE6B2F3C9
                  96F2C792F3D09CF8E3B5FCF5CDFFFFDAFFFFDCFFFFDBFFFFDBFFFFDCE2D3B8AE
                  837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                  D0D0D0D7D7D7C4C4C4C2C2C2C7C7C7D6D6D6E4E4E4ECECECEDEDEDEDEDEDEDED
                  EDEDEDEDCDCDCDA1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFAE837EFFFED0FCF0D6F8E0BEF4CF9DF3CD9AF6D8AAFBEABF
                  FDF4CBFCF7CFFEF8D1FFFFDEAE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1E7E7E7E9E9E9DBDBDBC8C8C8C6
                  C6C6D0D0D0DDDDDDE4E4E4E5E5E5E7E7E7EEEEEEA1A1A1FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EE0CAB2FFFF
                  FFFEF9F2F8E1BEF1C48DEEBA85F1C491F4D1A1F8DEB0FFF7C6DDC7AEAE837EFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  A1A1A1C9C9C9FFFFFFF8F8F8DBDBDBBFBFBFB9B9B9C1C1C1CACACAD4D4D4E2E2
                  E2C5C5C5A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFAE837ED9C6C0FFFFFFFFF7D7F8DAA6F4CB95F5CD99
                  F9D9A6FFF1BBDEC2A9AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1CCCCCCFFFFFFEBEBEBCF
                  CFCFC4C4C4C7C7C7CFCFCFDDDDDDC3C3C3A1A1A1FF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE83
                  7EAE837EE8D5B4FFF9C5FFF5C0FFF5C2EED8B7AE837EAE837EFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFA1A1A1A1A1A1CECECEE2E2E2DFDFDFE0E0E0D2D2D2A1A1A1A1A1
                  A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EAE837EAE837EAE837E
                  AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1A1
                  A1A1A1A1A1A1A1A1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                TabOrder = 4
                OnClick = btnFiltrarClick
              end
            end
          end
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1154
            Height = 51
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 0
            DesignSize = (
              1154
              51)
            object Label3: TLabel
              Left = 488
              Top = 5
              Width = 45
              Height = 13
              Caption = 'Conv'#234'nio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 186
              Top = 5
              Width = 38
              Height = 13
              Caption = 'Ag'#234'ncia'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 70
              Top = 5
              Width = 59
              Height = 13
              Caption = 'N'#186' da Conta'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 272
              Top = 5
              Width = 29
              Height = 13
              Caption = 'Banco'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 10
              Top = 5
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 604
              Top = 5
              Width = 75
              Height = 13
              Caption = 'Tipo Ocorr'#234'ncia'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtConfBoleto: TJvComboEdit
              Left = 10
              Top = 21
              Width = 54
              Height = 21
              Alignment = taCenter
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 0
              Text = ''
              OnButtonClick = edtConfBoletoButtonClick
              OnEnter = edtConfBoletoEnter
              OnExit = edtConfBoletoExit
            end
            object edtBanco: TcxTextEdit
              Left = 272
              Top = 21
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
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
              TabOrder = 3
              Width = 210
            end
            object edtConvenio: TcxTextEdit
              Left = 488
              Top = 21
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 4
              Width = 110
            end
            object edtAgencia: TcxTextEdit
              Left = 186
              Top = 21
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 2
              Width = 80
            end
            object edtConta: TcxTextEdit
              Left = 70
              Top = 21
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 1
              Width = 110
            end
            object pnlDadosProtesto: TPanel
              Left = 920
              Top = 1
              Width = 232
              Height = 48
              Color = 13565951
              ParentBackground = False
              TabOrder = 7
              object lbl1: TLabel
                Left = 14
                Top = 4
                Width = 87
                Height = 13
                Caption = 'Protesto Tipo Dias'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl41: TLabel
                Left = 121
                Top = 4
                Width = 83
                Height = 13
                Caption = 'Dias Ap'#243's Vencto'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object jvTipoDias: TJvComboBox
                Left = 14
                Top = 20
                Width = 101
                Height = 21
                TabOrder = 0
                Text = ''
                Items.Strings = (
                  'Corridos'
                  'Uteis')
              end
              object edtDias: TJvCalcEdit
                Left = 121
                Top = 20
                Width = 99
                Height = 21
                TabOrder = 1
                DecimalPlacesAlwaysShown = False
                OnExit = edtDiasExit
              end
            end
            object chkAltera: TCheckBox
              Left = 796
              Top = 21
              Width = 108
              Height = 17
              CustomHint = BalloonHint1
              Caption = 'Alterar Protesto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 6
              OnClick = chkAlteraClick
              OnMouseMove = chkAlteraMouseMove
            end
            object cbbTipoOcorrencia: TJvComboBox
              Left = 604
              Top = 21
              Width = 133
              Height = 21
              TabOrder = 5
              Text = 'Registrar'
              Items.Strings = (
                'Registrar'
                'Sustar Protesto')
              ItemIndex = 0
            end
          end
        end
      end
      object tsArquivosGerados: TTabSheet
        Caption = 'Arquivos de Remessa Gerados'
        ImageIndex = 1
        object pnl1: TPanel
          Left = 0
          Top = 0
          Width = 1158
          Height = 542
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object grp1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 1148
            Height = 475
            Align = alClient
            Caption = '| Arquivos de Remessa |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object cxgrdArquivosRemessa: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 18
              Width = 1138
              Height = 452
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvw1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                DataController.DataSource = DMBoleto.dsLISTA_REMESSA_BOLETO
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'BOL_ID'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'BOL_VALOR_DOCUMENTO'
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracDelayed
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                Styles.Selection = cxstylCorSel
                object cxgrdbclmncxgrdbtblvw1BLTR_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'BLTR_STATUS'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = ilBoleto
                  Properties.Items = <
                    item
                      Description = 'GERADO'
                      ImageIndex = 0
                      Value = 'G'
                    end
                    item
                      Description = 'ENVIADO'
                      ImageIndex = 3
                      Value = 'E'
                    end
                    item
                      Description = 'CANCELADO'
                      ImageIndex = 1
                      Value = 'C'
                    end>
                  Properties.ShowDescriptions = False
                  Width = 56
                end
                object cxgrdbclmncxgrdbtblvw1BLTR_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'BLTR_ID'
                end
                object cxgrdbtblvw1BLTR_NR_REMESSA: TcxGridDBColumn
                  DataBinding.FieldName = 'BLTR_NR_REMESSA'
                  Width = 70
                end
                object cxgrdbclmncxgrdbtblvw1BLTR_DT_EMISSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'BLTR_DT_EMISSAO'
                  Width = 77
                end
                object cxgrdbclmncxgrdbtblvw1BLTR_DT_LANCAMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BLTR_DT_LANCAMENTO'
                  Width = 133
                end
                object cxgrdbclmncxgrdbtblvw1BLTR_ARQUIVO: TcxGridDBColumn
                  DataBinding.FieldName = 'BLTR_ARQUIVO'
                  Width = 256
                end
                object cxgrdbclmncxgrdbtblvw1BLTR_USUARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'BLTR_USUARIO'
                end
                object cxgrdbclmncxgrdbtblvw1USU_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'USU_NOME'
                  Width = 107
                end
                object cxgrdbtblvw1BOLC_BANCO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLC_BANCO'
                  Width = 45
                end
                object cxgrdbtblvw1BOLC_BANCO_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLC_BANCO_NOME'
                  Width = 103
                end
                object cxgrdbtblvw1BOLC_CEDENTE_AGENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLC_CEDENTE_AGENCIA'
                  Width = 71
                end
                object cxgrdbtblvw1BOLC_CEDENTE_CONTA: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLC_CEDENTE_CONTA'
                  Width = 73
                end
                object cxgrdbclmncxgrdbtblvw1BLTR_PROTESTO_TIPO: TcxGridDBColumn
                  Caption = 'Tipo Protesto'
                  DataBinding.FieldName = 'BLTR_PROTESTO_TIPO'
                  Width = 71
                end
                object cxgrdbclmncxgrdbtblvw1BLTR_PROTESTO_DIAS: TcxGridDBColumn
                  Caption = 'Dias Protesto'
                  DataBinding.FieldName = 'BLTR_PROTESTO_DIAS'
                  Width = 75
                end
              end
              object cxgrdlvl1: TcxGridLevel
                GridView = cxgrdbtblvw1
              end
            end
          end
          object pnlLegenda: TPanel
            Left = 2
            Top = 483
            Width = 1154
            Height = 57
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 1
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 1144
              Height = 50
              Align = alClient
              Caption = '| Legenda |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                1144
                50)
              object lblAberto: TLabel
                Left = 470
                Top = 35
                Width = 42
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'GERADO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 614
                Top = 35
                Width = 61
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'CANCELADO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object img4: TImage
                Left = 481
                Top = 16
                Width = 18
                Height = 18
                Anchors = [akTop, akRight]
                Center = True
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
                  0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
                  91494441546843CDDA09588FE9FA077095286B732C236B0989C9321185B1946D
                  2CA71963CB6499610A59B294A4929CB2A610598A9A21AA115AFC434914095151
                  4A44A5B4EFFBF13DF7F3FCDEDF12329899F33FF7757DAEDFF63ECF7BDFF77BBF
                  BFBAA4D9DF1947D04C81115EFEEF0625A9480C890B0924B12493D40BD873F61E
                  FB8C1DC38E551496FFFF84C79B66F26416F1252594103E115BE34B66117961DB
                  FF4E1CAC919F72B0563E9E40CCBD4E4EAA5E0E876435C8E130D70C87FF2DE5C1
                  BCE1E2C91461FBBF2FF6952B0C22E1AEE50A70AD68CCAD521E07AA14E153AD85
                  73B586B8583B0DA1B5B311543B037EB57AF8AD560B9E35AA54AC020ED4D0B184
                  1A216980D08470324838DD5F1BBB0B9BCFD95DD4BC92600F532CE252A204BF8A
                  4988ABDD838CFA30BC6CB886E70DA148AD0FC0A3BA9388AF3BC0DDA975464CAD
                  2D226A57E25CF5141CABEC09B78AE6EF3481549239C269FF7C38E72ACA1107F2
                  C6F9B522760876E52B23B86C095ED44522B7FE1EF7BAE10132EB6F20BBFE1615
                  7305697517F1B8F6341ED41EC5DD9A7DB85DED84A8AACD08AF5A8DE00A630494
                  4FC1A1D2AED85BA2C89BB1B74441EC0D717029559013D2F8BC70CC6C294F4E6D
                  CF6C89ED992DB03D4BC4336F04526B8250509F2C51D8F004450D4F91579F8857
                  F571BCB0A7B5979052F33B12AABD71AFEA30622BF7E166A523AE555823B46C19
                  2E941AE34CE91478160D854BBE0A76E6376F645741F353E4F36F70FB674A8E04
                  5BC59E2BC13F6F019E5547E055ED7DE4D7A5A0AC218BBC42F9BF7350DCF00CF9
                  F58F9153178F97B5D17856138E27D54148AA3A8B07952770B7E2306E95EF4154
                  9923C24A2C1052FC0BFC8B7EC06F0513712C4F07FB723BC3E995A2540EE728A4
                  F3696193A23CD7E689F21B822DC436B51542F2D6E359D57564D788922FA5E465
                  A3A2E1354AEA5FA0A02E15B9B589C8AAB9838CEA28A4558521B9F23C122A7C11
                  5F7E12D1A52E882CD98E4B8516B858688AB37973E09D3B09477286C125AB17B6
                  BD68C939BEE4DE90B9425A1F175689AD86902AABA45660369133598BF1A0D40F
                  8FCB83915E4945545311B5A9D4FD5C9453E24C31255F58978E1C4A3EBB86AE42
                  F56D3A36124F2A2F21A93C100FCBCEE06EE949DC2876C1B5422784E4AF47C0EB
                  25F0CB5D08EF573371346B145C5F0C84F3F32EB07BAA04FB74892A9A8421427A
                  7F1CEBEFB78EDA70BF3536C48BB8A719E2768117E28BFDF0A834044FCBAF23AB
                  2A9E1750509B8EC2DAE728AE7B8192BA2CFEFA754D32726A1291597D0FCF2B63
                  90561181E4F25024955DA0269CC5AD220F84E73B232CCF0EE77356E14CF6229C
                  783913873246636FFA40EC7AAA09FB275F80A640EA89729490DE87634D6CDB99
                  6B63DB82BBD316B6F1BD71F5D55EC4E479E17EA11F924A429056761DE9E5D1C8
                  A94A426E7532F26A52B9829A74FE3ABF268D8A48C1ABAA04BCACBC8B6715D148
                  2D8F404A5918924A2F22AEC81BD7F3DD7029C71EE7B25623206B257C3216E0E8
                  F3A9704D1B09E7144D3826ABC33AA90D6812444493305348F3FDB1F2463B8595
                  37DB3D32BFD90E5C743B9C7E6A8EF06C372EFA35DD8805FE482CA2AB50168DE7
                  E5B17851710F99950F902D2EA63A8D1E53E8358D5165027D4EDF4824BD9CAE04
                  159E507C11F78BFC11937F1C577276E162A635FC32CCE19DFE230EA77E0B9764
                  3D6C4FEC0F87040DD83CEC029A06C84CC323D2F42F87A611ED8D4DAFB58799C0
                  E6B6367E4FDF82A00C275CC9DC8F1B3927B8B83C7F3C2ABA8CE4E208A496DCC0
                  D352FADE2F8FC3CB0A2AA432095995740353F2395529FC9115C98A4D2BBB89C4
                  E250DC2B08C0CDD79E08CBDA8DF32F6CE0FBCC1C5EA926704F9E865D49A3E010
                  3F00B6F7FBC0E6BE1AD6DD51914C8305D7C65848F7DDF8394C25F0E7CB2A582A
                  D8113719FEA9B6B890EEC485BDD88FA8EC93DCBD3C9AE7FC502416522145D790
                  5A7C13E9A5B1C828BB8FE7657455CA13F0ACF40ED24AA291527C9D0ABE82D8D7
                  6710997D1461992EB898E148CDD90CBFA71BE093BA1C1E8FE6C32D713A76C48F
                  866DDC4058C7F68555AC3AD6DF52954CC32A914021DDC6F16360076593F31D2A
                  4D2E7400B3F0E23FB028B8039C62A6E1CC633B9C7BE28CC054675C7A76005732
                  8EE0F62B7FC4E55E407C1E15917F15C985D791567C0B29453710F73A1031AF7C
                  119BE38F84FCCB4828B88C44C25E476679E252C63E9C7BBA15A752D6E1F8A3A5
                  F0485C884309C638F0701676DE9B08BBDB3A587F431D16377A607554172C8F54
                  8159647B7AE42A89B290B634E6F9759C4930CFBF23E68B0588D8841BE054823D
                  021EEFE042520F222CFD28C29F7B23EA852F62327F474C560002929D70F2E106
                  9C7DBC0D4169AE08CFF0E2EFDFCA1661AF83D35DE19FE2009FA4F538F260195C
                  EFCE8573EC54D8458F82659436365C1F807591FDB0E65A6FAC8AE88915E1AA58
                  76E50B2CBDA2428F12EFDECC3F9CEA7484E087D39D305BCC57640EB108D187CF
                  037BFC4AFC127722F0F13E043F3984B0344FFEDEDEE8853870DB149EF736C237
                  D11117525C7125DDEB1D179FB8E24C9223BCE237C2FD8E2976C7CCC7B6EBD3B0
                  297C0CD6840DC2B260752CBCD009BF84A8E39750752C0DE98EC5411DB128884D
                  84C8E2E07F1C11D29686D1C9CE57098CBC3BE33B311F91EF0566813A70BFB506
                  DEF7B6C2F7A133FC13F7E05FD78C617379069C228DE11A6D8A637736E2D40347
                  2EF0919BC863379C179C7EE8C81DBFBB11FB6F9962C70D63D8874FC7C6FFFB06
                  E6C183F153A03AF8249005015F92CE1C9B0463A9AB42DAD29871ECCB4704338E
                  8BCC643CDFE2F5254C4E0F805BD42A78DCB6C286A0C9587D7E1C3685CE80F5A5
                  1970BC6A0C972833FACC12BFDEDFDEC86F62F1DB7124D612FB6E9AC12942543C
                  63113C1666E78760A15F6FF049206C0AE6F876964C039B04C163216D694C3DA4
                  5A4C30F5B02A661CE941BAE35B0F556E1AD705D38E88CC39D107F37DB430E764
                  5F2C39AD03F380F1B00A9A0187B005DC9E6BCB7128DA923BCCC434B63772391C
                  AF2CE058F1AC094BFDBE86F1690DF029104826419806F1249062216D514C74EB
                  DA8A80DBDF15461EFDF0CBA9F1303EA183A9EE3D30F940579183225318F7AE98
                  754C13263EC361766602969F1D8F0D81FF847D8809EC434DB0EBEA0AA9F015D8
                  CD2DE7B65EFA91B3BC309317CFB046CCF5EE033E05621F9E865642FACD9A8DDF
                  D3AD0D01B7B71BA6EEEF83653E13B1ECD78930FD6D32E61D1B8E49AEBD60B0AF
                  1B67C8B88AFCF3707F187BEA52C113380B7F2358041861CB4513A92013D88A05
                  9B60DDEF469C99EF045E3C6B026B069F0019DFD23448C84E82681ADA08E98B62
                  8C73F73282313BBA63C26E75981C1B0793E3E3B0E4C42498FA4CC332EFA9F8FE
                  900EC6EEEA8E71CC6EA969FBB530F7A82E7E3A69C0AD3E63D4D85923AC11F313
                  59FAAB0135C88017CF9AC09A219902C1249A0609F114889409694B437F5B8F14
                  027DC71E18B5BD27E6BA8F81B1078D1159746C1237DD752846FFAB8788536353
                  5CB4F083BB2EB7C8D3108B6579196289D80991D91EBA984358F1E24648A64030
                  81A641C285AEBE548A90B634746D7B4510E8DAF5C208327D8F2E66B97DC3CD3B
                  68803907C641CFA117466EED093DC6A13156FCC49D03B8EFF68F90F89E39D0D8
                  2C3279CF004EB6097C02647C43D320B1B33BC64A4508694BE3EB4D6A5E045F5B
                  AB41878C75D0C6F45DA338A3BD6331C9691886D9A871C3992D8DF1E205139CBE
                  82812C67B18130D821F2BE46F0099045D3C027824F45235E42DAD218B45E7D36
                  C1A00DEA184C74ADFBC3C051979BEA341A2336F7C7104B756E2863D5182F5E4C
                  6882D848BB7ED013B397D267B64A8D72E8DBA8116C1224ECE9EA733D99D942DA
                  D218B0BA775B5233604D6F0C14E86F1E8A71762330CE7604B42D34F095456F4E
                  9B59D7182F5E4C6802336C932686596B6294ADB6889DD4E8B78CD8D28F133742
                  B6093A9BE9EA8BD490B642DA8D437385462881E64A0DF42783D66841CF6A1874
                  2D87A2BF39BD47B49855EFA2E2A5A8F8A1EBFB73BA5683A0BB6910BED9325CC4
                  566A2C6327A567A3CDE9586972E226701BE9EA8B840AE9BE1B9A2BFAFC4420D6
                  7F655FE8AC1B82C16BBF92BCD7342A5CA0BD5A0BDA54BCCEFAC1D0DFA4CB8DB3
                  1D2D315ECCAEB1D19B8773C32D0761C83A5103C4D330702D5D7D919F8574DF0D
                  4AA40549974D6C80B926BE5AA52579FD47B4570FE058E17A562330D6660C37D1
                  DEE00F8DB519CDE959E9D2FAC1BC090C9B06CE5C239DB410D27D7F5012F3DF4E
                  8A5D89B7DF6BCA87929FBEFDDB26498B10AD61EBD93E6F356FBE9066D34107C9
                  91BB328B3E5A53C98B93FC7E875193640B912D42A60096D3C7FD5B291DA84FEA
                  84851FE57DA3F376F2F3F7CE6DD2FB8A18B17198787F968BBE90DEC7052D3013
                  167F94F7252F2E409CFC22379326C916C1D619DA4DA0F91F28DEDF4C48EBD382
                  16BA8B13FC234D75FFEDE497B9FFFC8EF715316CFD50F1DEEE423A9F1EB45891
                  84091B7DD0C714C092353FB2FC1DE222C4058CB1D617EFCBCEFDE7FE18C83620
                  1EC2864DFA94022CBCD64AC816306FCF1C8CDA3452BC273BE75FF7974CDA6C05
                  79EF8DFDA9C96FF2B1941017B178FF428CB41CCEF663E758219CF6AF898E1D3B
                  CA2B2B2BB7D058A466D86FB946826CF262ECEBEE73AEC0720F534C7198C87F60
                  B2BD3516AA192A2929B568D5AAD59FFF03B99A9A9A7CF3E6CD95E829FBE5E90B
                  D24941495E556D7ECFB5FDCC34B2DF57C4F00D5FE39BCDA33F58C04A62B26F01
                  4F9C7DD3B0BDD89E6C6F760EE15C6DE5E5E5953A77EEFCF9855017D88FEDD644
                  8574245D4877A2D6B2438B816A737B6CEBB3B4771C25DF205B8896793F0C59AB
                  0DDD0D3AFC86645F898676E37961FA7485D8C8B1356C2DDB83EDC5F614F666E7
                  60E762E76C2D2727D7921E3F2FFAF4E923D7A2450BB681E40A104911448368B6
                  516FADD7E3BB6ED61A8BD52EF55DDA3BB19FA9462E8D83A428F69CBDC73E63C7
                  B063D91AB656D8433679C91550505050525555FDF3A3D4A54B17F9D6AD5B2BD2
                  38295347C4C5B02E7D49D865EF467A1296486FA221AF28D7A7FDC076BA0C7BCE
                  DE133E63C7B063D91AB696EDC1F6627BB6A3A45BB17B404545E5EFFBEF079D3A
                  7592A39B5A4191828A6A492755A6796D4DDA90B65464FB26B0CFD831EC58655A
                  D792ED41CD694EFEBBFF5FE27F239A35FB0F46367911F3CB50AC000000004945
                  4E44AE426082}
                Proportional = True
                Stretch = True
              end
              object img7: TImage
                Left = 636
                Top = 16
                Width = 18
                Height = 18
                Anchors = [akTop, akRight]
                AutoSize = True
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                  00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000003D44944
                  4154384F65936D4C535718C76F0BB4D69541414A635FA4056E8B1104FAA21F9C
                  CE2CC007898A8B9A6C314AB6C57D991F862CD12F1A161335F3C3922D3A595BB1
                  2F1426B02ED8282F433729323606C8B21948E56DA01370286FB6B7FEF7DCA610
                  3A6FF2CBB9E73CE7F99D27E73E9701F03AE7CFC771A5A5D9AF349AB3502AFD48
                  4E1E85567B1739399FE1E85135ED11FC3F2766C2B3A856A72D4824679644A2B1
                  971B3782DBBA159CC9042E230321A914A184844048A3A9E0CC66D9DABC18C95C
                  61A17E86617E9DD368F0F2DC39841F3E04170880F3FB11AAAFC7F2E9D358CCCB
                  C37C7C3C5EC864EDCBA5A5AAD744CF0F1E948F334CDF1396456868889680571C
                  171105BBBB11F4F9B0E47462BEAA0ACFB66FC7538100D332D91D5CBC28E5F323
                  925986110424922F1EC9E55868698948C23333084F4D811B1B43882A0BF6F460
                  D1EBC5F30B17F0F4D0214CA4A7638C648F75BA4F57450193493FC0302F268E1D
                  437064040B9D9D581E1C44787212C1D15104A9C2A5FBF731E770609A2A9A3C7C
                  1881CC4CFC45E9C352E9C8B31327D299F18A8AB87E83A1AA8B167BB55A3CBE74
                  09F3249AA77B9975BBF1CFE5CB98F578306DB3E1EF932711D8BB177FE6E66220
                  3919BF5345FDC4504141253378E0C01BBFE8F5DD1D246A217EDEB0018F2A2B31
                  74FC38068B8A304CE3085DF2E8A953182E2FC7831D3BD09D92824EDAEB27F802
                  06B66CB9C7746466BED9929A3AD5969686AE6DDB704B2C864F24425B5212FCF4
                  E97BF7EC415F5919FA895E1277E9F5F891E2AD24688F724FA99C60EEEEDC29BD
                  A952FDE1A5C49E2347F0139DD840419E9B3219DAB2B2D04E5FB29D046D9B36A1
                  990EFA8162CD7C3C3A76B06C1FE32F2F177DCFB2D52EEA0D1F55D0483DE4A0A0
                  8B7013B574071E1EA1107534F710FC584F7C47DCA0586B5EDE9791AFD66034BE
                  65138BC3768904B675EB504D1BAC51BE25EC74C8758A39082775B793AAAA2181
                  9D62AEF5EBFF6D2D29C98D88AE8844F1D7158AA62B14F886B81A1D79AC247628
                  1470D32F52ABD34570A954B8969888AB54A553A9FC7AB58F789A77EDCAB72726
                  CEAE9559131222927A83018D46231A2D16349ACD68C8CF87831AB2262565DC5B
                  5C9C1123E2B9B17973995D2A5D58A986C4F0506F3591C4575C8C5BFBF7E3F6BE
                  7D682A2C845BA97C52979DFDF64A6E8C88A7CE647AC72A97FF564DF7728DEEC2
                  A356C34B6D719BDAA0833ABA79F76EB80C863BB52C6B599B1723A147C49494C4
                  7D68B1E8CE64657DF49542E1B2AAD55D355AED03B7D1E8B71514D8CFE6E4BCFF
                  895AAD88EE8F5BCD5D79E111D0C30709212D309F9BCDE2F78A8A52DF4D4A4AFF
                  8065651FD341AB89F4A30B85FC367E0EE63FB274C15EA29EEFBC000000004945
                  4E44AE426082}
              end
              object lbl5: TLabel
                Left = 543
                Top = 35
                Width = 45
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'ENVIADO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object img2: TImage
                Left = 557
                Top = 16
                Width = 18
                Height = 18
                Anchors = [akTop, akRight]
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                  00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E3360000032A4944
                  4154384F6D925928EC7114C7FF86660633C63EF6ACA1642BC97253B6D01519A5
                  C856945D8994E696874B511E30230DA564CB8317231E4CCC9BF13277C49BB234
                  79E0411E350FDF7BCECFCC745D7EF5E9FC97733EBFF35B2400DFB2BABA5AB5BC
                  BC6C20AC0683C1BAB2B262585B5BABFA2E97F9F2617E7EFEE7CCCC8C656161E1
                  8D0AB1B9B9898D8D0D984C262C2D2DBD2D2E2E5A48FEF3FFBA4F2F53535346BD
                  5E8FDDDD5D5C5F5FE3F1F111B7B7B7B0DBED383F3FC7FEFE3E4884D9D959C6F8
                  6FADF7617878787D6C6C0C168B05EFEFEF70B95C787979C1FDFDBD90DA6C369C
                  9C9C607B7B1B737373A04999F54FA2EEEE6E5D5757177676764417CFCFCF787D
                  7D15D1E9748AAEAEAEAE707A7A8AADAD2DD0B2313131019A1C2323233A21EAED
                  ED95373434D847474761B55A717171819B9B1BDCDDDDE1E9E949881F1E1EE070
                  38707C7C2CF68B9746025003E8ECECB40F0D0DC9A5CACACAB68A8A0A576D6D2D
                  689361369BC57E30070707383C3CC4D9D999887492989E9EC6C0C000DADBDBD1
                  D2D282A6A626974EA76B930A0A0AF608E4E6E6223B3B1B83838342D8D3D383F1
                  F171B1B946A311740584A4AFAF0F757575282B2B033580F2F2728E7B526A6AEA
                  65565616A833214B4B4B434646064A4B4BD1DADA8AFEFE7ED1014FD0D1D181EA
                  EA6AE4E5E5895C8EF9F9F9CCA514191979141B1B2B44BCBCA4A424444747233E
                  3E1E3C41515191A0A4A444142627278B9C949414501362628A47524040C0A4BF
                  BFBFF890999909954A85A0A0202F1A8D06C1C1C1080D0D45484808C2C2C2101E
                  1E2EA026A0D56A394E4A34B484938450ABD5748E12643299173F3F3F21F41447
                  444408B152A98442A1E0E8A4A8FDB84C92F48B053E3E3E42E48145DC45424282
                  E8D8032F9B65EE7CBDF742D250100E2EF6C049DC616262A238CDE2E262B14F1C
                  737272101313C3395CA3F08ADCB228E20F4B1816F152D2D3D385A0BEBE1ECDCD
                  CD686C6C1427465BC192286FBDE7C12D531126C2C5226E9F4FA6B0B010353535
                  424612171D0EE7A83FD57A1E68537DE96720A1247E10BF09B35C2EB7D1126D24
                  35530E7FE37F9C13E84BE38B88A113905127F2B8B8B88F9F922423346E649E3C
                  CEA1E17D0720FD0542A17D4AE6751EDD0000000049454E44AE426082}
                Proportional = True
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 136
    Top = 576
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 576
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 184
    Top = 576
    PixelsPerInch = 96
  end
  object ilBoleto: TImageList
    ColorDepth = cd32Bit
    Left = 240
    Top = 576
    Bitmap = {
      494C010104000800140110001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000002000000001002000000000000020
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000100070207021A020A042D040A042D0207021A000000070000
      0000000000000000000000000000000000000000000000000000000000000000
      000100000000000000000202060C06060C1D03030F2303030B19000003080000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000301000A0A02002316020044160301440A0300230300000A0000
      0000000000000000000000000000000000000000000000000000000000000000
      000100000000000000020000000A00000019000000190000000A000000020000
      0000000000010000000000000000000000000000000000000000000000000000
      000107170946123713961D5320CE2C662FE43A6E3BE439673BCE214123960716
      0845000000010000000000000000000000000000000000000000000000000000
      000006060C180D0D36680C0C63AB151582D020208EDB2E2E88CD2424639F0C0C
      2D54010105080000000000000000000000000000000000000000000000000200
      000721070056490F00A96A1904DD7C2912ED863825ED7F3E2CDD57251BA92107
      0356010000070000000000000000000000000000000000000000000000000000
      00000000002D0000007C000000BA080808D3121212D3131313BA0909097C0000
      002D000000000000000000000000000000000000000000000000010101061234
      1481226625FC226A25FF317333FF47844AFF5F9360FF73A375FF6FA071FF4782
      4AFD103412820001000600000000000000000000000000000000000000000808
      1C28101074B905059BFF04049FFF1C1CA8FF3939B3FF5252BDFF5757BFFF3838
      B0FF1313669E03030C12000000000000000000000000000000000700000E490F
      009B7A1700FF7C1700FF85270FFF933F2BFFA15743FFAD6D5DFFAE6A59FF9442
      2EFF4910049B0500000E00000000000000000000000000000000000000000000
      0057000000E9000000FF0B0B0BFF242424FF3E3E3EFF535353FF4B4B4BFF1E1E
      1EE9020202570000000000000000000000000000000000010002153D15922369
      26FF226925FF216725FF307131FF438044FF548C57FF639765FF6C9D6EFF6497
      65FF3C7B3FFF123B1592000000020000000000000000000000000707161F0E0E
      87D6000099FF000098FF07079DFF1D1DA6FF3131AEFF4141B4FF4A4AB6FF4242
      B5FF2121A8FF111175B70303070B000000000000000004000007511100A97B19
      00FF7B1900FF7A1700FF81220BFF8D3621FF984934FF9D5541FFA25A49FFA158
      46FF8D361CFF511101A9010000070000000000000000000000000000005D0000
      00FF000000FF000000FF0B0B0BFF242424FF393939FF4A4A4AFF515151FF3F3F
      3FFF141414FF0101015D0000000000000000000000000A1E0A4B236724FF2267
      24FF246826FF216623FF276A28FF3B753AFF488249FF50864FFF4E854EFF4E85
      4EFF437C43FF2A6C2BFF091B074B0000000000000000000003050F0F6AA80000
      98FF000098FF000099FF00009AFF0D0D9FFF2121A6FF2929A9FF2B2BA9FF2B2B
      AAFF1C1CA5FF08089DFF0D0D497300000000000000002D0900607B1800FF7A17
      00FF7A1800FF7A1600FF7C1901FF832912FF8D3723FF903D2AFF8F3D29FF903C
      29FF8A321DFF7D1B04FF2B06006000000000000000000000002A000000F30000
      00FF000000FF000000FF020202FF161616FF272727FF2F2F2FFF2D2D2DFF2C2C
      2CFF191919FF010101F30000002A0000000001010006194A1AB8276B29FF266B
      29FF226824FF246927FF206824FF246C29FF307434FF35783BFF3A7B3EFF387B
      3DFF2C7433FF226E2BFF194E1EB801010106000000000909294007079CFD0000
      99FF01019AFF00009AFF00009AFF00009AFF09099FFF0F0FA2FF1111A3FF1010
      A4FF0707A1FF00009CFF0A0A91E40707161F06000011631400CF802007FF7D1E
      05FF7A1700FF7C1B00FF7B1900FF7D1B01FF83250AFF872B0FFF872E13FF872C
      10FF832205FF801F00FF6A1A00CF070100110000000300000093020202FF0404
      04FF000000FF000000FF000000FF040404FF111111FF171717FF181818FF1515
      15FF090909FF020202FF0101019300000003061A0A3D1F6E2CF3348243FF3281
      40FF1C742CFF1E762EFF1D7831FF227C35FF267E3AFF26803CFF217D36FF1F7D
      36FF1D7D36FF1C7D36FF1D7834F3061F0C3D020206090F0F699D0B0BA6FF2626
      B0FF0909A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0101AAFF151560852E0B0059852603FE943E1BFF8F37
      13FF852500FF882A00FF882900FF8B2A00FF8A2C00FF8B2F00FF8C2E00FF8C30
      00FF8E3000FF8F3300FF8F3400FE3212005900000017060606DE1C1C1CFF1D1D
      1DFF050505FF090909FF090909FF080808FF0B0B0BFF0E0E0EFF0F0F0FFF1111
      11FF0F0F0FFF121212FF0F0F0FDE010101170A3A177321883FFF469D60FF3B98
      57FF128334FF17883BFF359855FF47A264FF47A266FF46A365FF349955FF1A8D
      41FF158D40FF198F42FF199043FF0C411E7304041219111198DB2424B8FF5B5B
      CBFF1414B4FF0000A9FF0A0AB2FF1F1FBAFF2222BBFF2222BBFF1313B8FF0000
      B1FF0000B2FF0000B4FF0000B3FF1B1B9BD156210097973E08FFA75C2BFFA151
      1AFF933600FF953900FF9F4B10FFA75A21FFA75C23FFA85C21FFA14F10FF9942
      00FF9C4400FF9D4700FF9D4800FF5D2B009704040445171717F2424242FF4040
      40FF161616FF151515FF242424FF333333FF353535FF343434FF252525FF1D1D
      1DFF212121FF232323FF212121F2090909450A46207A1E964AFF239B51FF1295
      45FF229B51FF32A45EFF4DB174FF6CBF8DFF72C293FF6DC190FF54B67BFF2CA7
      5CFF129B4AFF149E4CFF16A050FF0A4D277A0202151D1111ADEC1E1EC0FF2121
      C1FF0404B7FF1010BCFF2525C4FF4848CFFF5353D1FF5353D2FF3E3ECDFF1313
      C3FF0000BBFF0000BDFF0000BEFF1818B0E6663000A2A35106FFA6550DFFA34B
      00FFA75409FFAA5C11FFB77330FFC28A4EFFC48E54FFC58C50FFBC7B38FFAF61
      0FFFA85400FFAB5900FFAC5A00FF6D3900A20B0B0B572A2A2AF53D3D3DFF2C2C
      2CFF292929FF323232FF505050FF696969FF6D6D6DFF6B6B6BFF555555FF3636
      36FF2C2C2CFF323232FF303030F5121212570733194F119F50FA0AA04BFF38B4
      6EFF8DD4AEFF86D2A8FF6DCA97FF8AD5ACFF9EDCBBFF8ED7B0FF65CA93FF39BB
      74FF1BB060FF14B05DFF11AF5BFA05371D4F060611141818A0CB0000BDFF0606
      BDFF6464DCFF9494E7FF5C5CDBFF6868DEFF8383E3FF7C7CE3FF5656DCFF2727
      D0FF0404C7FF0000C7FF0000C9FF1D1D9BBD4D2A0070AE5D00FFAC5A01FFBC77
      26FFD3A66AFFD2A265FFCE9C58FFD7AE75FFDDB886FFD9B17AFFCF9A53FFC181
      25FFB96E06FFB96E06FFBA6E01FF523100700A0A0A33333333F02E2E2EFF4747
      47FF919191FF888888FF777777FF939393FF9E9E9EFF979797FF797979FF5757
      57FF434343FF454545FF424242F00D0D0D33010F061404944BD139C37CFFA3E4
      C2FFAEE9CCFFC2F0D9FFC6F1DBFFC1EED9FFC6F2DBFFA9E9C9FF7BDCADFF55D4
      96FF31CC80FF14C46EFF09A258D101100814020203030909637B0505CCFF7A7A
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7777E7FF4F4F
      E0FF2626D9FF0202D2FF0101D4FF1010505C190E0023A86200E6C88B29FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB46DFFD49F
      43FFCD8D20FFC78307FFB27300E61C1200230303030A363636CB5C5C5CFFAEAE
      AEFFC8C8C8FFD2D2D2FFCBCBCBFFC6C6C6FFCECECEFFB9B9B9FF9A9A9AFF7C7C
      7CFF666666FF595959FF454545CB0303030A0000000000552A6E21D180FFAAED
      CFFFDFF6EBFFDAF8EAFFE4FCF1FFE0FAEFFFCDF5E3FFB5F3D5FF8EEBBFFF62E1
      A7FF29D788FF07D477FF025B336E000000000000000000001F250808C9ED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7A7A
      EEFF3A3AE4FF0101DEFF0A0AADC5050509090000000069420087D39720FFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C67BFFE0B3
      54FFD89C1FFFD49200FF704E008700000000000000002121216B6D6D6DFFCACA
      CAFFE2E2E2FFE6E6E6FFEFEFEFFFEBEBEBFFE3E3E3FFD1D1D1FFB3B3B3FF9696
      96FF757575FF666666FF2A2A2A6B0000000000000000000C050E00A453C72DE0
      90FFD7F9EAFFFFFFFFFFFEFCFDFFDBF8EBFFBFF5DDFFAAF3D1FF80EDBDFF3EE5
      9DFF07E284FF00B062C7000D080E000000000000000000000000000065741212
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7474
      F1FF1818E9FF0000E8FF0A0A41460000000000000000160F001AB57900D9E3B0
      38FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC76EFFE6B5
      3BFFE1A605FFBE8A00D91712001A00000000000000000404040D4B4B4BCC8E8E
      8EFFF0F0F0FFFFFFFFFFF2F2F2FFE3E3E3FFD8D8D8FFCACACAFFB3B3B3FF9595
      95FF787878FF5C5C5CCC0707070D000000000000000000000000001A0D1E00A8
      54BD26EE97FF8BF9CBFFCBFBE8FFC5FAE3FFA0F7D3FF72F6BFFF32F3A2FF06F1
      8DFF00B165BD001D111E00000000000000000000000000000000010108080000
      8B991717EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7878F6FF2222
      F4FF0202F2FF09096C7200000000000000000000000000000000281B002EBD84
      00D6EDBD34FFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE61FFF0C132FFEDB7
      08FFC69600D62A1F002E000000000000000000000000000000000F0F0F275C5C
      5CD6999999FFD8D8D8FFEEEEEEFFE3E3E3FFD3D3D3FFBFBFBFFFA3A3A3FF8989
      89FF6C6C6CD61414142700000000000000000000000000000000000000000011
      07120061316803C36FC81EF198F528FDA7FF20FCA4FF10F395F500C573C80065
      3A6800120A120000000000000000000000000000000000000000000000000000
      070700005C610606CAD32F2FF9FF4B4BFCFF4B4BFCFF3030FCFF1010FAFF0505
      BDC10707484B0000000000000000000000000000000000000000000000001A13
      001D7553007DCFA007DAF8C823FFFACE2BFFF9CB1FFFF9C80EFFD4A601DA785E
      007D1B15001D0000000000000000000000000000000000000000000000000C0C
      0C1C4343438B818181EAA3A3A3FFACACACFFA6A6A6FF9C9C9CFF868686EA4D4D
      4D8B0F0F0F1B0000000000000000000000000000000000000000000000000000
      000000000000000F060F00422544007442740074437400442744000F090F0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000004041A1B070774751010C7C70D0DE3E31515BBBB0C0C5F5F0303
      0E0E000000000000000000000000000000000000000000000000000000000000
      0000020100021E17001F634E00659878009A997A009B66510066201A00200202
      0002000000000000000000000000000000000000000000000000000000000000
      0000020202041717172C4C4C4C88707070C4717171C4505050881A1A1A2C0303
      030400000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000200000000100010000000000000100000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E817000000000000F00F
      000000000000E007000000000000C00300000000000080010000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000080010000000000008001000000000000C003
      000000000000E007000000000000F00F00000000000000000000000000000000
      000000000000}
  end
  object BalloonHint1: TBalloonHint
    Left = 480
    Top = 256
  end
end
