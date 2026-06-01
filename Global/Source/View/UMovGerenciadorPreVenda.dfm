inherited frmMovGerenciadorPreVenda: TfrmMovGerenciadorPreVenda
  Caption = 'Movimenta'#231#227'o de Pr'#233'-Venda'
  ClientHeight = 671
  ClientWidth = 1413
  WindowState = wsMaximized
  OnClose = FormClose
  ExplicitWidth = 1429
  ExplicitHeight = 710
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1413
    Height = 630
    ExplicitWidth = 1134
    ExplicitHeight = 630
    inherited pnlControles: TPanel
      Top = 565
      Width = 1403
      ExplicitTop = 565
      ExplicitWidth = 1124
      inherited btnFiltrar: TBitBtn
        Left = 360
        Width = 100
        DoubleBuffered = True
        OnClick = btnFiltrarClick
        ExplicitLeft = 360
        ExplicitWidth = 100
      end
      inherited btnVisualizar: TBitBtn
        Left = 461
        Width = 100
        DoubleBuffered = True
        ExplicitLeft = 461
        ExplicitWidth = 100
      end
      inherited btnIncluir: TBitBtn
        Left = 209
        Top = 84
        Width = 100
        DoubleBuffered = True
        Enabled = False
        Visible = False
        ExplicitLeft = 209
        ExplicitTop = 84
        ExplicitWidth = 100
      end
      inherited btnAlterar: TBitBtn
        Left = 310
        Top = 84
        Width = 100
        DoubleBuffered = True
        Enabled = False
        Visible = False
        ExplicitLeft = 310
        ExplicitTop = 84
        ExplicitWidth = 100
      end
      inherited btnExcluir: TBitBtn
        Left = 1027
        Top = 85
        DoubleBuffered = True
        Enabled = False
        TabOrder = 7
        Visible = False
        ExplicitLeft = 1027
        ExplicitTop = 85
      end
      inherited btnCancelar: TBitBtn
        Left = 512
        Top = 84
        Width = 100
        DoubleBuffered = True
        Enabled = False
        TabOrder = 4
        Visible = False
        ExplicitLeft = 512
        ExplicitTop = 84
        ExplicitWidth = 100
      end
      inherited btnImprimir: TBitBtn
        Left = 622
        Top = 85
        Width = 100
        DoubleBuffered = True
        Enabled = False
        TabOrder = 5
        Visible = False
        ExplicitLeft = 622
        ExplicitTop = 85
        ExplicitWidth = 100
      end
      inherited btnSair: TBitBtn
        Left = 663
        Width = 100
        DoubleBuffered = True
        TabOrder = 6
        ExplicitLeft = 663
        ExplicitWidth = 100
      end
      inherited btnOpcoes: TcxButton
        Left = 562
        TabOrder = 8
        ExplicitLeft = 562
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1403
      Height = 504
      ExplicitTop = 5
      ExplicitWidth = 1124
      ExplicitHeight = 504
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMOrcamento.dsLISTA_ORCAMENTO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            FieldName = 'ORC_ID'
            Column = cxgrdCadastroDBTableView1ORC_STATUS
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'ORC_VALOR_TOTAL'
            Column = cxgrdCadastroDBTableView1ORC_VALOR_TOTAL
          end>
        object cxgrdCadastroDBTableView1ORC_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'DIGITADO'
              ImageIndex = 0
              Value = 'D'
            end
            item
              Description = 'FECHADO'
              ImageIndex = 1
              Value = 'F'
            end
            item
              Description = 'IMPORTADO'
              ImageIndex = 4
              Value = 'I'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 2
              Value = 'C'
            end>
          Properties.ShowDescriptions = False
          Width = 45
        end
        object cxgrdCadastroDBTableView1ORC_TIPO_MOVIMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_TIPO_MOVIMENTO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'VENDA'
              ImageIndex = 0
              Value = 'V'
            end
            item
              Description = 'OR'#199'AMENTO'
              Value = 'O'
            end>
          Visible = False
          Width = 101
        end
        object cxgrdCadastroDBTableView1ORC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_ID'
        end
        object cxgrdCadastroDBTableView1ORC_DT_EMISSAO: TcxGridDBColumn
          Caption = 'Data e Hora Emiss'#227'o'
          DataBinding.FieldName = 'ORC_DT_LANCAMENTO'
          Width = 144
        end
        object cxgrdCadastroDBTableView1ORC_NR_ITENS: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_NR_ITENS'
          Width = 70
        end
        object cxgrdCadastroDBTableView1ORC_VALOR_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_VALOR_TOTAL'
          Styles.Content = cxstylCor3
          Width = 90
        end
        object cxgrdCadastroDBTableView1ORC_CLIENTE: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_CLIENTE'
        end
        object cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
          Width = 318
        end
        object cxgrdCadastroDBTableView1ECF_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'ECF_DESCRICAO'
          Width = 105
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 112
        end
        object cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn
          DataBinding.FieldName = 'VDR_FANTASIA_APELIDO'
          Width = 116
        end
        object cxgrdCadastroDBTableView1ORC_DT_FATURAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_DT_FATURAMENTO'
        end
        object cxgrdCadastroDBTableView1ORC_SUB_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_SUB_TOTAL'
          Styles.Content = cxstylCor3
          Width = 85
        end
        object cxgrdCadastroDBTableView1ORC_DESCONTO_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_DESCONTO_VALOR'
          Styles.Content = cxstylCor3
          Width = 87
        end
        object cxgrdCadastroDBTableView1ORC_ACRESCIMO_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_ACRESCIMO_VALOR'
          Styles.Content = cxstylCor3
          Width = 90
        end
        object cxgrdCadastroDBTableView1ORC_PERC_COMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_PERC_COMISSAO'
        end
        object cxgrdCadastroDBTableView1ORC_VALOR_COMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_VALOR_COMISSAO'
        end
        object cxgrdCadastroDBTableView1ORC_NR_NF: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_NR_NF'
          Width = 90
        end
        object gridItensDBTableView1ORC_ECF: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_ECF'
        end
      end
    end
    inherited pnlLegenda: TPanel
      Top = 509
      Width = 1403
      ExplicitTop = 509
      ExplicitWidth = 1124
      inherited grpLegenda: TGroupBox
        Width = 788
        Align = alLeft
        ExplicitWidth = 788
        object lblAberto: TLabel
          Left = 173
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
        object Label3: TLabel
          Left = 554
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
        object Label2: TLabel
          Left = 303
          Top = 32
          Width = 48
          Height = 13
          Caption = 'FECHADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object img4: TImage
          Left = 189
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
        object img5: TImage
          Left = 318
          Top = 13
          Width = 18
          Height = 18
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
            00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
            097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
            72650041646F62652046697265776F726B732043533571B5E336000003C94944
            4154384F6D920D4CD47518C71FFE779D40EA6EA78D0E5094E2ED80A10112930D
            5761E24B526E2E181AD1ACC54BAB15156FD941BC1CC88C9750E4CE977396C779
            65B384646A711C1E2AC7242A04030C4F0C844B39E8B8DDFAF6FB5F3B88E17FFB
            ECF93ECFFF79BEBF67FFFF8F003C12FA19FE741D59741575748DD1C5742FFC1F
            D5CBB3B870C92AA31FACC7E9E2B459D46EC38A4E3B9619ED105EB1830CB3666A
            9F3D4E57ECA18BE61624DAD10CD2DE73C82E5950D43F038D7916CADB3614DE9C
            C1ABDD56441A1EC2B3F501A8F92F079D9FCC58303B271A0732A9F116F6EAC761
            9E76C0E6F807BD163B5ACC7F4375CB0A79CF03BCD9398984CBE3907C7D1774DA
            CCB893B9C088AA6E8491A21B09BA415CFE630A37276D1899B2A377C2868ED119
            9C1B9A82EA570BF28CE3486EBD8B67B4C3F054F6831A18CA81B079A35CBD5652
            DA89A21F47A0348DE15CBF056DB71FC2746F1A5DA3D3E8345BA1EBB3A0B46314
            E9DF0FE359751FBC6A7A20A830811426ADD383325B6494D532E1F16E2B761CE9
            C6FE96DF51A31F81FAFA28EA0D7770C46846D38D3F51DF61C63BDF0E60DBD11E
            C8AAAE616571073C0ADB41B96D1394D72623DAA3CBA1D433A0642D285587B892
            36EC6DECC20B950624D55DC5074DBF20EF9B3E7CACFB0DA92A1362150688DFBB
            00C1DBE7E19EDD02CA68066536E710251E530A5E3A811529A7C1ED548376A821
            7CE514A4E9CC34EF027696FF84972BF448AAD4237EFF453C95FD1D04C94DA0DD
            1A76388B296C8114AD9228B6B6DA2DEE0B04249F4248EA5758F27C0328AE1EDC
            730D7872971AC1691A04BEA641F0EB4DF049FE12C22D2AD06625888F8947415B
            8FF15413C9CAD328A4DCE1155F07BFCD87C1455482220E30585C77005CE44170
            518CE8CF414C13D3B4A11A14C388AD61D43A584C23F2CA179377C1A0676031C4
            A1A520DF4F407E9FCEB3460E51D067783CBCDCC9D2080544A165A0C0125010EB
            0F291B6451FCDFEF97E6CB991984AB0AC1F41C6EACB6ECE922F8AC57606D4C15
            D66EA8C21A86749D024B59DDCD87F57B17C8E7EF914FE1725618E6CDFE8F87BF
            1CAB222B218BAF4154E221446F3D84A82DF5CE5CCA36E3F81971CEF23923A7F0
            2E0867DC7799F0A749424A10B0F12062B61FC68B2927B06DCF49861A91CC946D
            749FC41F86CFCDBB8433917E1440D25C236FC4B16FF54458194237D562D32E15
            76BFA5416AF619C42535421C243792282B60C1AC4B088542811BD163ECAE4B68
            E51BFBC8EBFDB342DFFC217170F1985F74C558E0C6AA21DFF5F2B32449DFC7F7
            F0BD02F62C32E2717777E73822E1DC4BF25F4D82EDB144090C6EB5ABCEF78844
            22CE9503A07F014CFDD626CFF7A7C00000000049454E44AE426082}
          Proportional = True
        end
        object img7: TImage
          Left = 576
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
        object Label5: TLabel
          Left = 425
          Top = 31
          Width = 61
          Height = 13
          Caption = 'IMPORTADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Image2: TImage
          Left = 447
          Top = 13
          Width = 18
          Height = 18
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
            00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
            097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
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
      object grpTroco: TGroupBox
        Left = 793
        Top = 2
        Width = 605
        Height = 49
        Align = alClient
        Caption = '| Troco |'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        ExplicitWidth = 326
        object dbedtORC_VALOR_TROCO: TcxDBCurrencyEdit
          AlignWithMargins = True
          Left = 5
          Top = 15
          Margins.Top = 0
          Margins.Bottom = 0
          Align = alClient
          DataBinding.DataField = 'ORC_VALOR_TROCO'
          DataBinding.DataSource = DMOrcamento.dsLISTA_ORCAMENTO
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          Properties.EditFormat = ',0.00'
          Properties.ReadOnly = True
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clNavy
          Style.Font.Height = -24
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.TextColor = clRed
          Style.TextStyle = [fsBold]
          Style.IsFontAssigned = True
          StyleDisabled.TextColor = clRed
          TabOrder = 0
          ExplicitWidth = 316
          Width = 595
        end
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1413
    Caption = 'Movimenta'#231#227'o de Pr'#233'-Venda'
    ExplicitWidth = 1134
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 264
    Top = 272
  end
  inherited ACBrEnterTab: TACBrEnterTab
    EnterAsTab = False
    Left = 160
    Top = 272
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 56
    Top = 272
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42999.364911111110000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
