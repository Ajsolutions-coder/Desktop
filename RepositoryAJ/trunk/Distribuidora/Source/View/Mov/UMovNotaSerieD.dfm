inherited frmMovNotaSerieD: TfrmMovNotaSerieD
  Caption = 'Nota S'#233'rie D'
  ClientHeight = 607
  ClientWidth = 856
  OnClose = FormClose
  ExplicitWidth = 872
  ExplicitHeight = 646
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 856
    Height = 566
    ExplicitWidth = 856
    ExplicitHeight = 566
    inherited pnlControles: TPanel
      Top = 501
      Width = 846
      ExplicitTop = 501
      ExplicitWidth = 846
      inherited btnFiltrar: TBitBtn
        Left = 12
        DoubleBuffered = True
        OnClick = btnFiltrarClick
        ExplicitLeft = 12
      end
      inherited btnVisualizar: TBitBtn
        Left = 115
        DoubleBuffered = True
        ExplicitLeft = 115
      end
      inherited btnIncluir: TBitBtn
        Left = 218
        DoubleBuffered = True
        ExplicitLeft = 218
      end
      inherited btnAlterar: TBitBtn
        Left = 321
        DoubleBuffered = True
        ExplicitLeft = 321
      end
      inherited btnExcluir: TBitBtn
        Left = 456
        Top = 79
        DoubleBuffered = True
        Enabled = False
        Visible = False
        ExplicitLeft = 456
        ExplicitTop = 79
      end
      inherited btnCancelar: TBitBtn
        Left = 424
        DoubleBuffered = True
        ExplicitLeft = 424
      end
      inherited btnImprimir: TBitBtn
        Left = 527
        Top = 6
        DoubleBuffered = True
        ExplicitLeft = 527
        ExplicitTop = 6
      end
      inherited btnSair: TBitBtn
        Left = 731
        DoubleBuffered = True
        ExplicitLeft = 731
      end
      inherited btnOpcoes: TcxButton
        Left = 630
        ExplicitLeft = 630
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 846
      Height = 440
      ExplicitTop = 5
      ExplicitWidth = 846
      ExplicitHeight = 440
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        OnFocusedRecordChanged = cxgrdCadastroDBTableView1FocusedRecordChanged
        DataController.DataSource = DMNotaSerieD.dsLISTA_SERIE_D
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0.00'
            Kind = skSum
            Column = cxgrdCadastroDBTableView1NFC_SUB_TOTAL
          end
          item
            Format = ',0.00'
            Kind = skSum
            Column = cxgrdCadastroDBTableView1NFC_VALOR_DESCONTO
          end
          item
            Format = ',0.00'
            Kind = skSum
            Column = cxgrdCadastroDBTableView1NFC_VALOR_TOTAL
          end
          item
            Format = ',0.00'
            Kind = skSum
            Column = cxgrdCadastroDBTableView1NFC_VALOR_ACRESCIMO
          end>
        object cxgrdCadastroDBTableView1NFC_SITUACAO: TcxGridDBColumn
          DataBinding.FieldName = 'NFC_SITUACAO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'DIGITADO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 2
              Value = 'C'
            end>
          Properties.ShowDescriptions = False
          Width = 50
        end
        object cxgrdCadastroDBTableView1NFC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'NFC_ID'
          Width = 75
        end
        object cxgrdCadastroDBTableView1NFC_NUMERO: TcxGridDBColumn
          Caption = 'N'#250'mero'
          DataBinding.FieldName = 'NFC_NUMERO'
        end
        object cxgrdCadastroDBTableView1NFC_DT_VENDA: TcxGridDBColumn
          DataBinding.FieldName = 'NFC_DT_VENDA'
          Width = 92
        end
        object cxgrdCadastroDBTableView1NFC_SUB_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'NFC_SUB_TOTAL'
          Width = 72
        end
        object cxgrdCadastroDBTableView1NFC_VALOR_DESCONTO: TcxGridDBColumn
          DataBinding.FieldName = 'NFC_VALOR_DESCONTO'
          Width = 72
        end
        object cxgrdCadastroDBTableView1NFC_VALOR_ACRESCIMO: TcxGridDBColumn
          DataBinding.FieldName = 'NFC_VALOR_ACRESCIMO'
          Width = 72
        end
        object cxgrdCadastroDBTableView1NFC_VALOR_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'NFC_VALOR_TOTAL'
          Width = 72
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 239
        end
      end
    end
    inherited pnlLegenda: TPanel
      Top = 445
      Width = 846
      ExplicitTop = 445
      ExplicitWidth = 846
      inherited grpLegenda: TGroupBox
        Width = 836
        ExplicitWidth = 836
        object img4: TImage
          Left = 349
          Top = 13
          Width = 18
          Height = 18
          Center = True
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
            00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
            097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
            72650041646F62652046697265776F726B732043533571B5E336000003FC4944
            4154384F6D920D50D3651CC79F99069C62D3111808C236C63B020201E345A001
            CE898A57888B324A848DF79C146F0113227543921709042C22E5802EBBCACA82
            65992198C22912D14905BAE55D3430DE846FCFC6DD0ECCFFDDE7FFFB3DBFE7F7
            FBDC73CFFF4F003C96CF418C4E8144568148AB29B5346FA7B5C7F5EAF85FA176
            7E154B31450A8FCF90BEAA39A2AD7FB80675F326A89E27DACA79D24763610318
            AC47E7962DCA344F088B354453336E83AE291906E75A3130FB11AECE1CC7C5A9
            24343FF042C58411941344A3D4AE102E9D3524F9BF1A097386093E508BA09EBD
            898585054C3CBC8BD1991EDCFEF73C7A27DFC337E33968B9BF0D8A7B6628195B
            81D2B1270D32FDEB8D1B6B2CD2AF31B42787423034D109F5F420B473F7F0F7EC
            08EE4EF7637852857E6D07BAEE1F45DBD80154DFE1A3F0172672078DB405C3C6
            160651A2CA589179D9125FFEA1C04F9AB3B83DDE8991C95E68A687A09E1AC4EF
            0FAE61E09FAFF19DBA066D77327172200205D7EDF07A8F29B27A572BF422713B
            8B29FE9839BCFF530B54F624E0C26F55F861F42CAEABBFC0E5D173F871B4157D
            7F7D854B7FBE8FD6C11C54DD1043DE1D844397B8907499E160E7DA6189EA2926
            D97DC63C667793F9F48E4626A29BD6A1F8E20B68FE598E77542FA3FCFBD770AE
            BF0CE707AAD0715389535733F0D6B7221CF8C41EFBDACCF162BB39C41DAC694A
            0C11BCBB212BAAD20AB10D6ED85EB31111954F23A68E83575BFC90F7D95E283A
            5351DE958E72551A0A2F8891DA118A3D4D3610D59B616783057635EAC922FC23
            1BA58125560B71B5C148688C8240C14540A9392295F688AF0F4672B308C91F6E
            87A4458457CE844254C9439872039E2BB784E08425222A2C1704159652E2956D
            1BEC916DA30D937B22FA58107CF3D8F0CEDD44B1817F011B5B8F3821B4C419E1
            6FBB2048CE855F21AD175BC3BFC81A01726BF0E5D65A4A30591DEECC7090B2BB
            DD321CE123DB0CC714369CD3387A9CD26CE19AC1864FB62BF8B99EE0E7792228
            7F0BFC725CE121E360B3CC9646BB6E9B582E43FFF979C9DC040A1C253CE8E222
            5424E5C1F7900FC2F242115514816D459188A431342F04BEB22D74DF9EF6B113
            0CFF91ABC489E120E15EA160295E591E08CBDF8A9DA53BB04FB91762451CE214
            B1741D8DC03703743D5788E35A8641A483162D28B71CA48B12277ABA6765DEF4
            0402FD70524D22D2EB5220AD4D464CD92EB8A7BBDC328B5FA7FFAB97897470F6
            DBADE71DE4B4E945295474D81B427914E2CBC548AB4F416643069E3FBA07EEA9
            2E6D2482AC5F3A6B484C4C4C087D56518CAD84CF44B35FDA749A97C8E9F14877
            1B093CEC3F12921DD8E391E47E9A196E1AADEBD1F532188B77BC4CA483C562E9
            642B0D9B8430098BD812230ACD97D4579A9A9AEAEF661190FF004C33D7C87DD5
            60A40000000049454E44AE426082}
          Proportional = True
        end
        object lblAberto: TLabel
          Left = 333
          Top = 32
          Width = 50
          Height = 13
          Caption = 'DIGITADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object img7: TImage
          Left = 425
          Top = 13
          Width = 18
          Height = 18
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
            00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
            097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
            72650041646F62652046697265776F726B732043533571B5E336000003984944
            4154384F6D945B4C535914864F29855E24F5525BB1DC14A549A1201A8D26CE44
            128D89B74463A22F2624C6E88BF14163225E62944C7C1EE303524A0D6DB133A4
            838E9DC15405839DB68E514A48880A2935A288889072117A9C7FFE73024D893C
            FC3967EDB5D677D65E7BED2300585C0E473E8A8AAE202FAF133A5D9CEF9D2829
            B902A7337FB1F81F16A8CC69B3B9665A1062B3CB9621595A0A71E34688454510
            B55A24B3B262C9E2E21A292E3D2F1D208867CF1ABE6834E13102666EDCC0F7DE
            5E7C7FF30662672766BD5ECC5CBE8CA9CD9B91C8CCC4C4F2E5619C3E6D580CA4
            1AD46AC3437979487675D104FE9B9C84D8D78764248219BF1FD30E07262E5DC2
            D7EDDBF1392303232B56843139A992F253A05861E1F97E8D06132D2D10878721
            7EFA04716808C98101CCF6F4E05B2884299F0FE3B5B5F87CE810DE9BCD78C7F4
            8FEBD79F4F81BED6D599BA158A78FCC0014C85F9916010DFA25119928CC530CB
            ED4D1334EE7663E4DA357C387204FD6BD6E035AB7AABD5C613F5F52619D45D51
            71214CE68B952B3178FD3AC6DBDA9078FA14A3ECCBF0CD9B1875B93062B7E3FD
            B973E8DFBF1FBD361BBAD9C7570A05BA087BCD7C19F4BCACEC593B418FA90EA5
            12FD67CEE0EDC993E8AEAA42DFA95318A8A941FCE245F49D38819E1D3BF0AFD1
            882063FFA1425494F9322860300C06962E4568CB163C649FFEA233C067A8B212
            2FF7EC41D7C18388B22F2F77ED42C86AC593EC6C3C628CF4E127543037775006
            FDBD766DB49533123E7C18CF18EC63C93E063CD0EB1158B70E8F2D16598FD897
            076A35EED3F7A7E49F5387C5129541F7ADD65B2E26FBB9F77B1C3C179D9E3935
            73DDCB3EC8A22DE9B739FD4EB5D0FFB0B4F4960CEAA8AE2E7764678F39753A34
            B26C3B031AD2E464DF9AE873495AB2042E5675475AA7DC6AF55890F9324892CB
            6CB6D7D1713B4D92DD407093C9846656DACCAD497273869C3939B8CD6ADCAB57
            DBA5FC14A8FDD83173634ECE683ACCCEABD0C413F29694C0C7FBF607AF87A496
            B232B87273E1D4EB4703478F9A178024DDDBB6EDA7469D2E310F73F0003C8585
            F0F1F4FC3B77A26DEF5EB4EDDB8756C25849C2B761C3CFF3B90B4092BCBB7757
            388CC6483DAB71B0179EFC7CB44A63C13168E744FB395B1E8B2572B7B2D2969E
            B700A25028D4822068B2AAAA56D596971FFFD564BADB5050F0FC4E4141AF67D3
            A64883CDE6F9C56AAD168A8B0D8C532995CAD4AF64014892E46450D6BC2D5CBD
            AA576BB54661EB567D6A4D1032552A55C6BC0D40F81F9B66DA4F7A12A4D50000
            000049454E44AE426082}
          Proportional = True
        end
        object lbl1: TLabel
          Left = 403
          Top = 32
          Width = 61
          Height = 13
          Caption = 'CANCELADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 856
    Caption = 'Movimenta'#231#227'o Nota Fiscal S'#233'rie D'
    ExplicitWidth = 856
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 264
    Top = 192
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 168
    Top = 192
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 72
    Top = 192
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.622592835650000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
