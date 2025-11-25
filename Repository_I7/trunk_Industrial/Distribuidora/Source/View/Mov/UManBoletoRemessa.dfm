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
            Top = 5
            Width = 1148
            Height = 532
            Align = alClient
            Caption = '| Boletos sem Remessa |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object cxgrdCadastro: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 112
              Width = 1138
              Height = 415
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              ExplicitTop = 51
              ExplicitHeight = 476
              object cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                DataController.DataSource = DMBoleto.dsLISTA_BOLETO_SEM_REMESSA
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Filter.AutoDataSetFilter = True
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
              BevelInner = bvRaised
              BevelOuter = bvLowered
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
              ExplicitLeft = 3
              ExplicitTop = 114
              object lbl60: TLabel
                Left = 273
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
                ExplicitLeft = 163
                ExplicitHeight = 19
              end
              object Label1: TLabel
                Left = 278
                Top = 5
                Width = 35
                Height = 23
                Align = alLeft
                Caption = '   '#224'  '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ExplicitLeft = 428
                ExplicitTop = 11
                ExplicitHeight = 19
              end
              object Label3: TLabel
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
                ExplicitLeft = 61
                ExplicitTop = 7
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
                Left = 313
                Top = 5
                Width = 110
                Height = 23
                Align = alLeft
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 3
                ExplicitLeft = 312
                ExplicitTop = 6
                ExplicitHeight = 21
              end
              object edtDataInicial: TJvDateEdit
                Left = 163
                Top = 5
                Width = 110
                Height = 23
                Align = alLeft
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 2
                ExplicitLeft = 162
                ExplicitTop = 6
                ExplicitHeight = 21
              end
            end
            object grpCliente: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 51
              Width = 1138
              Height = 55
              Align = alTop
              Caption = '| Conv'#234'nio |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              ExplicitLeft = 7
              DesignSize = (
                1138
                55)
              object lbl3: TLabel
                Left = 560
                Top = 9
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
              object lbl4: TLabel
                Left = 676
                Top = 9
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
              object Label2: TLabel
                Left = 791
                Top = 9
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
              object edtCodigoConvenio: TJvComboEdit
                Left = 10
                Top = 22
                Width = 44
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
                OnButtonClick = edtCodigoConvenioButtonClick
              end
              object edtDescricaoConvenio: TcxTextEdit
                Left = 57
                Top = 24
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
                TabOrder = 1
                Width = 497
              end
              object edtConvenio: TcxTextEdit
                Left = 560
                Top = 25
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
                Width = 110
              end
              object edtAgencia: TcxTextEdit
                Left = 676
                Top = 25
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
                TabOrder = 3
                Width = 109
              end
              object edtConta: TcxTextEdit
                Left = 791
                Top = 25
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
                Width = 234
              end
              object btnFiltrar: TBitBtn
                Left = 1033
                Top = 13
                Width = 99
                Height = 32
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
                TabOrder = 5
                OnClick = btnFiltrarClick
              end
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
                  Width = 309
                end
                object cxgrdbclmncxgrdbtblvw1BLTR_USUARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'BLTR_USUARIO'
                end
                object cxgrdbclmncxgrdbtblvw1USU_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'USU_NOME'
                  Width = 143
                end
                object cxgrdbtblvw1BOLC_BANCO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLC_BANCO'
                  Width = 45
                end
                object cxgrdbtblvw1BOLC_BANCO_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLC_BANCO_NOME'
                  Width = 187
                end
                object cxgrdbtblvw1BOLC_CEDENTE_AGENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLC_CEDENTE_AGENCIA'
                  Width = 71
                end
                object cxgrdbtblvw1BOLC_CEDENTE_CONTA: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLC_CEDENTE_CONTA'
                  Width = 73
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
                  0000003008060000005702F9870000000467414D410000B18F0BFC610500000F
                  45494441546843CDD909588DF91E07F0B7738A16DBDCB1656D39E328934114D9
                  85612CB71933964C981954479614492AC92D8352880E2334435433592A3744A2
                  48289D68534AA555FBA94E757DEFF3FF9FA5D3AB5C3373E73EF7F73C9F47E73D
                  EFFB7FBFBFFFFB3BD51386F90B4B08864BB08FFFDF95108C9A10CC6C21185F21
                  980821982421984221985619F2353946DE23E79073D5D8EBFC4F2BF02DC3097C
                  CB2C097CCB8404BE656A8460F03B916B4284609608C170D8EBFFA575B49933EF
                  A884937254C2815C408B4ABB56151C53D6A682E31483E3FF6A1748BCA55202DF
                  32F3D8F7F9AFD7A17AEEE843F5DC58BF7A2EFC1A3AF2177370A4510DC14D06F8
                  4D321B57240B102DF90657258B102A99845F240638D5AC8DA3122E8E3473A8A3
                  44C74D880D685119CDBEEF7FA50EBC515D7AA04A557CA04A1507896A29DF1A75
                  8436CC45B2E420F25B63F0AAED365EB64523BB351CCF5ACE20A5E508F550E28D
                  44892B6E4936E0B7A67938291E06FF06D57736C15FCC11FB8B394BD9F7FFC3E5
                  5DAAA6E25DAAE6E15DAAF6D6BB4C0DFB64F6576820B2EE3B14B4C4A1B4F53155
                  D6968AC2D6BB286EBD8FFCD61BC869B982E792F348959CC0A3E64378D0E485F8
                  C69D886DDC84C8064B84D7CFC3B1DA41F0A951A39BE153C3957BEB53C3F5F0AD
                  E5AAB0F3FCAEF22CECCEF12CEC7E6E6F6177EC2DEC86BD4552A7CA4D91DD7C15
                  95AD190A6FDAB250D5F602E5AD22BC6E4DA68DBD905C4366F3AF486B3A8BC78D
                  C791243E847B624FDC6E704674DD3A5CAEB5C485DA7938553516BE157DF06385
                  6A07FB2B55CFEDAF54FDE31F70F73C754FF73C75EC967BA98EB0F295C86BBA85
                  D79227A868C9445D5B11EADA5EA3FE5F25A86ECB4345EB7394B4A4E095240179
                  CDB1C86ABA8AF4C68B48159FC6A386E3B85F7F10F1759E88A9B14754F57A8455
                  7D8D5F2AE7E064B9310E95F687D76BB5762594273BD707954BA6C632972C8DB7
                  2E591AD895A501D76C4D44953B20AFF10E8A9BA5E16BDB8AA05C0D6D65A8692D
                  40654B364A252214353F447E533C721A639021BE84B48610A4D49F4142AD2FE2
                  6AF6E2DA1B7B5C79638D8BE54B71B6742E8425E3E15B341C7B0ABA539EAFA8B7
                  9EAFBA2F63E77B6F398934C73889341B9DD23541EC48D7C485A23548AD0DC5F3
                  FA48E48AEFA0B8E9092A24D9A86B2B457D5B1955DD5A80372DB928918850DC9C
                  82574D0F902B8E4396F81AD2EB23F0B4EE021ED59EC1DD6A5FDC7EE385A80A07
                  84977D87D0D25538FB7A314E144D865FC12878BF1C08B717EA70CF556874CF53
                  1FC3CED965393CD18A777CA205C714A9809CD97850198494EA503CAB8DC28BFA
                  3B286A4CA10D544A72F146F212D52D05A86929A2AFCB9A3350D22C4261D363BC
                  142722A7E11632EAA3915E7719A9B51771BF2A10B115DE882977C3A5928DB850
                  BC1AA75F2DC6B1FC29F0C91D85FD2FF870CFFA082E991AEDB234E2D9393BADCD
                  493D176F49EA09EA614FB8A6E8E1E66B1F249607E1C99B50A4D74421A7EE0E72
                  EB1350D2988ED2A60C9437675395CDB9F47545730ECA9A33F1BA310DAFC48F90
                  D79080ECFA5BC8AC8B417AED1524579DC59D0A7F5C2B71C76F459B105EB401C1
                  F92B71E2E57CF8E54C8477261F9E19BA704EEF012791A694741216B3F376A80D
                  777B7137DCEBF5CCEE5E2F5009BD70FE851D628BFDA984B2D378541906515514
                  5ED425E0657D120A1A1EA3509C8A6279334D39286DCA4471A308C5E234143424
                  53B9F589B4F1B4EA2B78521586C48A9F70A3643FAE143A2334DF0E6773BFC5F1
                  EC2FE09B31097B4523E191A60F97A703E14026A17D1A9E39A66875FDCBA1F5AD
                  DE96D6B77BC346C6E581117ECDDD85ABF95EB8517818774B4E53C9E561785675
                  1D19D5B7905D73172F6AEF23BF3E19AF1A52512C4E4791588422711A4A1A33E9
                  BFA449D26C4EDD3D88AAA3F1B8321CF7CA4E21A6E8002E15B82024CF0E41D956
                  08C85880FDE993E1916208D7273CB83CD1C1D6877D14D3604FF5B064E756D40F
                  317D227EB8DE076B65F6257F8EB06C575CCEF5A2620A0E23BEF80CF5B8FC3252
                  2BA2217A731D1955B7915D7D0FB9B549C8AF7B8297758F51589F86BCDA87C8A9
                  494066F51D3CABBA81A4B20B882B3E8198425F5CC9F7C4AFB93B11FAC211C1D9
                  B6087CB602FEA285D8973205AEC9A3E09CF4099C9274E1705F5B310D1BA522D8
                  B9697D1BF1B186D5A58FC556973F06B1EACADFB03AF26378252EC085E76EF82D
                  CB1B11D9DEB896770437F28578F03A0CC9A59791521E0D51C54D64BCB9839CEA
                  FBC8ACBA8BE4B20824BE0E41524918D22AAE23ADF23A4495D7E9EBB8A253B896
                  7F08BFBDD88D73995BF1D3B3B50814ADC2B1344B1C79BA043F3E9E03B707C670
                  B8AB0BFBBB43B1297E206CE3FAC026AE376CA5C4B671BD35D8F999E5A17D172F
                  0FED8BE5617DB1422E5CCA25D61CE7D2DC11FE7C1F15957D1431B92710FBF22C
                  E20B429058F82B128BC2119EE185334F1D71F1F91E5CCDF1436C7E103D7EBF58
                  8ABC8ECCF54358A60782D31D204C5D07BF47CBE09D341F6E0993B13DDE088E77
                  0CB1356E0436DFD6C3C65BC32088D5C6BA1B1F61ED8D3E58D7EEDD0FF3D7E7FA
                  09BF3ED70F5F9FEF876FE442A49686F4837D94198253DDF173AA3B42453F22E2
                  F92144661D434CCE297ACC2761158E3CB0C6A9C7DB1022F2C4E54C3FDCC80D7A
                  C7952C3F5C48F74450CA36043CB4C681C415D873670176C44EC5E698D15817A9
                  8B5597FB617D942ED647EB626DD410ACB9DA17ABAF9289905A13F937213B3F63
                  71A6FF4D8B33FD6171B63FBE940B96FA4AC626C21801F737E3ECE3DD0879EA8D
                  30D141FCE3B6255CAE2F82579C25FC12AC71F2E1369C4BF5A4229EF94B3DF7C7
                  2599F34F3DA99F1E6DC3E1FBD6D877D712EEB10BB1ED9FD36017F919BE8FD005
                  9D84D0BE58193E002BC3FB5364122CDBDD64E767169D1CF06CD1C90158F493D4
                  62E2144BD000589D37847FFC46043E7082E3D5CFB1E9D20CEC885E04E76B8BE0
                  79D312BEF136087CB01D3F3FD9DBC12F72297B214CDA8E43F76CE0754BDA3C61
                  1F391D3697C66055A81EE8249C934EC1D290FE8A69209320F39C9D9F997F4CBB
                  7AFE316DCC3FAE8D45C2A158241C822F02B5A905D4402C104A2D3DCDC38A6003
                  2C3DF309BE3B6F0CBBF09970BABA081E312BA983B76D712C613B759C48ECC827
                  CE169E375652A479B2096B43C7C1F2BC3EE814C8282641360DF249F82AB87F75
                  87F073FC0769CEF11F04EAF02058048EC0FA73336179DA18F30386E2F32383A4
                  8E4ACD23020661C9493EAC8227C0E6C22CD85E9C09C788BFC33DCA0AEED156D8
                  7F53D02E568003942DB5FBDAB7D4F6CB8B69F304D988656779A05320F7FE69D0
                  543430F3E0E01E330F0E06E53318F30FF3B02E780ED6FD3C07D6BF7C8EE52727
                  60AEDF70981F1A4CCD26FCA4FE7E7C242C4F9960FDB959947D9805ECC32DB0EB
                  8A55BBAB5670958BB4C2D65F2D289B9059B479B2096433E80428F9E2B812E549
                  904E438F0E4F61AAF790BAA9DE433075DF10CC3AA00BAB933360F5D30C7C777A
                  2EAC831760DDD9F9F8EA9831A6EF1F8219C481760B0E1B60D909137C7FC69CDA
                  74C1A2A38B16D82C172AB5F66773ACFBD99C364F36816C86620A64E61E56229F
                  02A9BA0EE14999ED199A69B66728CC3C8762F2DE6158163015968133A9D527E7
                  520BFDC662CA3F864A797534CFD7005F079850AB4FCDC61A6541B3F19DDC69A9
                  6F024DB034D084362FDF08C514C8CCF251E23B18E6ED32D9F91913D7E1B74C5C
                  87C3C46D384CDD8663E141132CF19F462D3F6A8EA547666092C7704CDC3D0C93
                  088F8E48F3737E34A4BE3C6CAAF01571A4A325474CF1F941434A7913E8042899
                  B64FC98F4330BDDD2D767E66DC0E9DA0713B7430CE5907C6CE3A98EE618485FB
                  2753163ED331D76B3CC6BBE85013885D1DD1E66566797D0A7365DE72A360BE4F
                  AAB38DA013A0CC533611742A3A0862E767463BE87E33DA4117A31D75F199A32E
                  4C9C47C2DCD3849AEF3505A63B4762CC765D6A2CE1D4116D5E4EB6097213DD46
                  60929C7B3B336277BBC91E9F74D80832090AEEC331911A467CC3CECF186ED2EB
                  69B849AFD970B31E46C998ED1C8B196EA698E16A0A237B7D7C6AAF4719115B3B
                  A2CDCBC9368118BF838FF1CE7C4C763592726B3785C574D7084ABE11CA9B60BC
                  5307E3A59AC7EFD4E9C9CE4F8B2FD08FE60BF4C1DFA08F911BF4317AB3012639
                  8D87C9F6B11869A74F19101BDF65B849AFDD663D8C75184999388D86C98ED198
                  B66B82946BBBE9845BBB492E4694B1139F926F02B54D1763A4A2D9B915C517F0
                  BEE70B78901BB9E113186F1D83CFB67CAA38D6357D05A34D0630DA6C006387CF
                  60B6C3849AE13A4561A69C5B4753764EA0266C1F8D315BA51B209F86515BF4F0
                  A9D40FECDC8AE20B78DDF8025EAE7230433B3E3EDD68D049E0CE196D32A448E3
                  939C4C31DD652A35C7DDFC3F9AEE32859AE46402E3AD9FD14D20C8345076FAB9
                  23EDF4BBB1737728BE80B7821D8A3C09F6B1AEBC2FFCC2BD5F74A9BD09E935E4
                  7AB20E6BF356B0F3BE537C014F852FE03D6207FB105D859787FC6A9F4597941B
                  516E42A90192E9C3FE56CA17F0CCF8025E0B3BE0FB74363AECF02B7C9675A9B3
                  264CB78D97AF4FB298B173BEB7F8029E0D3BE4FB74165EDE803CFC6A7FAB2E29
                  3741AE9BED360B469B47C9D7B761E7FBA0E20B7801ECA05DE9AC81CEC2AF0BF8
                  E11D9D3531DE61AC7CED0076AE0F2EBE80A7C617F062D8613BF3210D90B07642
                  DB77C89B903730D5D94CBE2EB9F79FFBCF40591381ECC06CBFA701FBA02D0ACA
                  0D2C3FB81493774C94AF49EEF9E7C22B175FC01374F5C1FEBDE177046F579037
                  B1E6F02A4CDC3E81AC47EE2160DFFF4F55DFBE7D391A1A1ADDF457EBCC1E61AB
                  9FC66E8020DFEE7E4F1372B681D698E73187FEC0246BEBAFD299ADAEAEDE4D53
                  53B3EBBF817E68E9E8E870545555D5198621BF3C7DC4304C3FAE3A475B67C5B0
                  2D236CF48B3B6B6282E3384CDB39E5BD0D6C10DAC2EAD04A1A9C7CA7216B9135
                  C9DAE41EB27BF5E47038EAFDFBF7FFE38D686A6A921FDB5A0CC3F4210F826198
                  810CC30C21BD75FFB8DB289D6543F7F0D6EA25F305BC36E5460CEC4660CC1623
                  98381AD30F24F99638DB6D266DCCCCC9948E1CB9865C4BD6206B9135656B937B
                  907B917B6AA9A8A87467E7FAE0E2F1782ADDBA75230B289E8072130CC3E8938F
                  470F5DAD4943BF1CECACBF46E7DA276BF54423ACF54B47D8EA2B9A225F9363E4
                  3D720E39975C43AE95ADA11C5EF104B85CAEBAB6B6F61F7F02F21A387020474B
                  4B4B4D55555543454545DE0CD9A5010CC390C73E98619861B2207A2414474D85
                  D77B542F13827C2D0B4ADE23E79073C935E45AB206598BACD98BCBE56A92CF40
                  9F3E7DFEF8FF4EFEA7EAD7AF9F8A868606574D4D8D34D59DCBE56A70381C2D0E
                  87D383C3E1F4545151E9DD05F21E39879CABC1E572BB9335B4B4B454B5B4B4FE
                  BAC0FFCFF56F46367911644345C80000000049454E44AE426082}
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
                  72650041646F62652046697265776F726B732043533571B5E336000003DF4944
                  4154384F75925D4C936714C7CF5BCAFB52D7AE14843696D6968FB7C50805DA82
                  174C6796C20544C54549B61825DBC26EE6C5902572A3E962A2665E2CD9A29395
                  8A855250602C48948FA19B14191B0364D94849E56BA01370285FB6C5FFD20E0D
                  8CED497E397972CEF99D933C0F01A04D9C3D1B16C8CF4F7AA1569F8652E94664
                  E418B4DA3B484EFE04478FAA0030FFEED9245952A9621645A253CB2C3BFE7CDB
                  36040C06044C2604341AF8C562F8C3C3BD7EB5BA246036CBFE57349F91A19B25
                  FA695EADC6F33367B03A3C8C80D78B80DB0D7F5D1D56CACAB0949A8A05A110CF
                  64B28E95FCFCB84DA2A7870EC54E10F53FE279F83D1E04CF8B402024F2F5F4C0
                  D7D282E5AA2A2C58AD78B26B171E330C6664B2DB387F5EFC4A3447C47845A2CF
                  1EC4C662B1B53524599D9DC5EAF43402E3E3F00F0FC3D7DB8BA5A6263C3D770E
                  8F0F1FC6A45C8E7186C1C3F8F88F5F89BC26936E90E8D9E4B163F08D8E62B1AB
                  0B2B4343589D9A826F6C0C3E8F07CBF7EE61DEE1C08CD58AA9C242781312F03B
                  1146C4E2D127C78FCB69A2A4246C40AFB77613A14FABC5C30B17B0D0D58505B7
                  1B734E27FEBC7811732E17662A2AF0C78913F0EEDB87DF5252301819895F1806
                  030C034F7A7A290D1D3CF8DA8F3A5D4F27115A89F0C3D6AD78505A0A4F713186
                  2C168C141763B4AC0C63274F62A4A808F7B3B3D11315852E22B889105C6070E7
                  CEBBD49990F07A6B74F4747B4C0CBAB3B27093E3D0C2B268974AE13618D09797
                  87FE82020C1414A0CF6241B74E87EF58166D44E858E3AE5239497776EF16DF88
                  8BFBB5492A45EF9123F83E3B1BF544216EC864684F4C4407CFA343A743FBF6ED
                  68E6387C4B84E6607E2D76F27C3FB98B8AD86F78BEBC5A28448BC18006B51A0E
                  225413C149841A86812B8840805A22B88842B18E08D788709D61D0969AFA79E8
                  D5EA8DC6372A386ED52E12A1222202E544B0ADF13511EC4221AE8A44708844A8
                  128B51C571A86418D88303B76CF9AB2D37372524BAC4B2C2AB0A45E325227C45
                  84CB6B31882D22020E85024E8D0635F1F121AAE3E2704522C1658100554AE597
                  1B7E76F39E3D697689646EBDCC161E1E92D4E9F568301AD190998906B319F569
                  6970C8E5A88C8A9A68CAC9D16C1005B9BE6347815D2C5E7CB98D5D22814BAB45
                  A3D188969C1CDC3C7000B7F6EF476346069C4AE5A3DAA4A4375FF66E1005A935
                  99DEB2C5C6FE5C2E14E20AC7C1A552A1292B0BB7F2F2D0595888E6BD7B51ADD7
                  DFAEE1F9CCF57D1B2444C4526E6ED8FB9999F1A712133FF842A1A8B6A954DD95
                  5AED7DA7D1E8AE484FB79F4E4E7EF723954AB1561FF69F228661986092880404
                  D0A76633F78EC512FDB6542A7F8FE7651F12B1EB86320241B0EC9FFBDFB274C1
                  5E08F1CDA60000000049454E44AE426082}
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
                  72650041646F62652046697265776F726B732043533571B5E336000003544944
                  4154384F6D9349489B5D14864F0632D5689C923AE2F0890AA25108E25004938A
                  4A453182607108283825822885E00F2E1A41218BF825124C411087E2C28D29BA
                  306876A69BFC8AEE0407820B5D489792C5FB73EF6FA4D62E5ECE77EFF79EE79E
                  730702407F93DFEFFF288AA25714C5B0D7EB0DAFACAC780381C0C73F7D09BD99
                  585A5AFAE472B9426EB7FB572010C0FAFA3AD6D6D6B0BABA8AE5E5E55F1E8F27
                  248AE2A73FF35E0D9C4EA76F6E6E0EDBDBDB383F3FC7EDED2D2E2F2F118D4671
                  7C7C8C9D9D1D783C1E2C2C2C30F9FE0AB2DBEDDFA6A7A7110A85F0F4F484783C
                  8E8787075C5F5F73682412C1C1C101363737B1B8B808A7D3C9F4ED15C866B359
                  878686B0B5B5C5ABB8BFBFC7E3E3238FB1588C5775767686C3C3436C6C6CC0ED
                  766376761676BB1D0E87C3CA412323238ACECECEE8D4D414C2E1304E4E4E7071
                  7181ABAB2BDCDDDD71F0CDCD0D4E4F4FB1BFBFCFF78BB5E6703860B3D9303838
                  189D9C9C5490C562F96C369BE36D6D6D70B95C0806837C3F98767777B1B7B787
                  A3A3231EFD7E3FE6E7E7313E3E8EFEFE7EF4F6F6A2BBBB3B6EB55A3F93C964FA
                  6E329960341A515959898989090E1C1E1EC6CCCC0CDF5C9FCF07AFD7CB21A3A3
                  A3686F6F47535313CC66339A9B9B59FC4E8220FCACA8A880C562E1B092921294
                  9595A1B1B1117D7D7D181B1BE315B005060606D0D2D282EAEA6AEE65B1A6A686
                  E927E9F5FA1F3939391CC4DA2B2C2C44565616F2F2F2C016A8ABABE36A6868E0
                  89454545DC535C5C0C4110F8C28220FC208D46F345AD56F389F2F27224252521
                  3939F945292929D0E974484B4B436A6A2AD2D3D3919191C1A5D7EB61301858FC
                  42446420A29846A38156AB0511412A95BE482E977360223933339383552A1594
                  4A258B31A55269F8FF3211FDC3001289848312622056457E7E3EAF3821D63683
                  3DFBE75E2E24112989E8F4770833B10A0B0A0AF869D6D7D7F37D62B1AAAA0AD9
                  D9D9CCC37294AF9E0811BD27A27F7F07B1564A4B4B39A0A3A3033D3D3DE8EAEA
                  E227A6D16818E4FD9BB7F60C4B22A255228A33102B9F9D4C6D6D2D5A5B5B39CC
                  6834C6D56A35F3685FE5263EE472B98C88DE11918A883E10D157220A2A148A88
                  56AB8DE874BAA05C2E6773EC1FF3BC93C964B2372026954A259548248ADCDCDC
                  448552224A799634E1631E8542F13266FA0F42A17D4A575DB354000000004945
                  4E44AE426082}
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
      494C010104000800FC0010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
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
end
