inherited FrmMovFechamentoCxFin: TFrmMovFechamentoCxFin
  Caption = 'Sistema de Gest'#227'o - Financeiro'
  ClientHeight = 611
  ClientWidth = 1034
  OnClose = FormClose
  ExplicitTop = -99
  ExplicitWidth = 1050
  ExplicitHeight = 650
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1034
    Height = 611
    ExplicitWidth = 1034
    ExplicitHeight = 611
    inherited pnlControles: TPanel
      Top = 546
      Width = 1024
      ExplicitTop = 546
      ExplicitWidth = 1024
      inherited btnFiltrar: TBitBtn
        Left = 153
        OnClick = btnFiltrarClick
        ExplicitLeft = 153
      end
      inherited btnVisualizar: TBitBtn
        Left = 256
        ExplicitLeft = 256
      end
      inherited btnIncluir: TBitBtn
        Left = 359
        ExplicitLeft = 359
      end
      inherited btnAlterar: TBitBtn
        Left = 917
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 917
        ExplicitTop = 6
      end
      inherited btnExcluir: TBitBtn
        Left = 809
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 809
        ExplicitTop = 6
      end
      inherited btnCancelar: TBitBtn
        Left = 462
        ExplicitLeft = 462
      end
      inherited btnImprimir: TBitBtn
        Left = 565
        ExplicitLeft = 565
      end
      inherited btnSair: TBitBtn
        Left = 769
        ExplicitLeft = 769
      end
      inherited btnOpcoes: TcxButton
        Left = 668
        ExplicitLeft = 668
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1024
      Height = 444
      ExplicitWidth = 1024
      ExplicitHeight = 444
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMFechamentoCxFin.dsLISTA_FECHAMENTO_CX_FIN
        object cxgrdbclmnCadastroDBTableView1FCX_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 1
              Value = 'A'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 2
              Value = 'C'
            end>
          Properties.ShowDescriptions = False
          Width = 46
        end
        object cxgrdbclmnCadastroDBTableView1FCX_ID: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_ID'
        end
        object cxgrdbclmnCadastroDBTableView1FCX_DT_FECHAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_DT_FECHAMENTO'
          Width = 88
        end
        object cxgrdbclmnCadastroDBTableView1FCX_CAIXA: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_CAIXA'
        end
        object cxgrdbclmnCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CAX_DESCRICAO'
          Width = 196
        end
        object cxgrdbclmnCadastroDBTableView1FCX_VALOR_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_VALOR_TOTAL'
          Styles.Content = cxstylCor3
          Width = 98
        end
        object cxgrdbclmnCadastroDBTableView1FCX_VALOR_CAIXA: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_VALOR_CAIXA'
          Styles.Content = cxstylCor3
          Width = 89
        end
        object cxgrdbclmnCadastroDBTableView1FCX_VALOR_DIFERENCA: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_VALOR_DIFERENCA'
          Styles.Content = cxstylCor3
          Width = 95
        end
        object cxgrdbclmnCadastroDBTableView1FCX_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_DT_LANCAMENTO'
          Visible = False
        end
        object cxgrdbclmnCadastroDBTableView1FCX_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_USUARIO'
        end
        object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 189
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 1024
      Caption = 'Movimenta'#231#227'o de Fechamento de Caixa'
      ExplicitWidth = 1024
    end
    inherited pnlLegenda: TPanel
      Top = 490
      Width = 1024
      ExplicitTop = 490
      ExplicitWidth = 1024
      inherited grpLegenda: TGroupBox
        Width = 1014
        ExplicitWidth = 1014
        object lbl1: TLabel
          Left = 517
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
        object lbl2: TLabel
          Left = 437
          Top = 32
          Width = 31
          Height = 13
          Caption = 'ATIVO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object img5: TImage
          Left = 443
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
          Left = 539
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
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.439865185190000000
      BuiltInReportLink = True
    end
  end
  inherited pmOpcoes: TPopupMenu
    object N1: TMenuItem
      Caption = '-'
    end
    object ImprimirCaixaporPerodo1: TMenuItem
      Caption = 'Imprimir Caixa por Per'#237'odo'
      ImageIndex = 3
      OnClick = ImprimirCaixaporPerodo1Click
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
