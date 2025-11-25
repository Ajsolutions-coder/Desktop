inherited FrmCadProduto: TFrmCadProduto
  Caption = 'Sistema de Gest'#227'o - Comercial'
  ClientHeight = 561
  ClientWidth = 1084
  OnClose = FormClose
  ExplicitTop = -127
  ExplicitWidth = 1100
  ExplicitHeight = 600
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1084
    Height = 561
    ExplicitWidth = 1084
    ExplicitHeight = 561
    inherited pnlControles: TPanel
      Top = 496
      Width = 1074
      ExplicitTop = 496
      ExplicitWidth = 1074
      object bvl1: TBevel [0]
        Left = 249
        Top = 2
        Width = 2
        Height = 55
      end
      inherited btnFiltrar: TBitBtn
        Left = 255
        Top = 6
        TabOrder = 1
        OnClick = btnFiltrarClick
        ExplicitLeft = 255
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 356
        Top = 6
        TabOrder = 2
        ExplicitLeft = 356
        ExplicitTop = 6
      end
      inherited btnIncluir: TBitBtn
        Left = 457
        Top = 6
        TabOrder = 3
        ExplicitLeft = 457
        ExplicitTop = 6
      end
      inherited btnAlterar: TBitBtn
        Left = 558
        Top = 6
        TabOrder = 4
        ExplicitLeft = 558
        ExplicitTop = 6
      end
      inherited btnExcluir: TBitBtn
        Left = 659
        Top = 6
        TabOrder = 5
        ExplicitLeft = 659
        ExplicitTop = 6
      end
      inherited btnCancelar: TBitBtn
        Left = 1106
        Top = 14
        Enabled = False
        TabOrder = 6
        Visible = False
        ExplicitLeft = 1106
        ExplicitTop = 14
      end
      inherited btnImprimir: TBitBtn
        Left = 1103
        Top = 14
        Enabled = False
        TabOrder = 7
        Visible = False
        ExplicitLeft = 1103
        ExplicitTop = 14
      end
      inherited btnSair: TBitBtn
        Left = 861
        Top = 6
        ExplicitLeft = 861
        ExplicitTop = 6
      end
      object grp1: TGroupBox [9]
        Left = 5
        Top = 2
        Width = 239
        Height = 53
        Align = alLeft
        Caption = '| Legenda |'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object lbl1: TLabel
          Left = 14
          Top = 37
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
        object lbl2: TLabel
          Left = 64
          Top = 37
          Width = 42
          Height = 13
          Caption = 'INATIVO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object img1: TImage
          Left = 77
          Top = 16
          Width = 18
          Height = 18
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
        object img2: TImage
          Left = 21
          Top = 16
          Width = 18
          Height = 18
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
        object lbl3: TLabel
          Left = 119
          Top = 37
          Width = 45
          Height = 13
          Caption = 'LIGA'#199#195'O'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl4: TLabel
          Left = 172
          Top = 37
          Width = 59
          Height = 13
          Caption = 'PROMO'#199#195'O'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object img5: TImage
          Left = 193
          Top = 16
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
        object Image1: TImage
          Left = 132
          Top = 16
          Width = 18
          Height = 18
          AutoSize = True
          Center = True
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
            00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
            097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
            72650041646F62652046697265776F726B732043533571B5E3360000032B4944
            4154384F6D925D28F37114C7FFCB6E76B1D2A356E4D69D0BB951AE45796D26B2
            9277B591B791B7212143489A10851B170899970B89BC2569CF104F8C301461A4
            9194EF73CEAFFCDBF3B0FAEE777EBFFDCEE77CCFF94D02F0A3DEDFDFD5373737
            DAABABAB72D6F5F5B596A4FEE92EEBDBC1D9D999FFF1F1B185D63F2E97EB9592
            4140D0CAF11F8A2D4F4F4FFEFFE7FDB3D9D9D9D192DC878787B8BDBDC5F3F3B3
            D0C3C383D81318A7A7A7703A9D6E92D63B570E969797B5241C1C1CC0E3F1E0F3
            F313D41E5E5E5EF0F8F82883C82D1C0E07EC763B4B86892F9BCD16303535F5BA
            B1B181FBFB7B91CC90B7B7371974777787F3F3731C1D1D61777717EBEBEB585B
            5B7BDDDADA0A9041232323D6F1F171704B7C99AB733243586EB75B9CD1DCB0B7
            B787CDCD4D2C2D2D616161018B8B8B5601B25AAD9ADEDEDE8B818101F1E3FEFE
            3E4E4E4E707979C9B31033A1571367EC6475755500A6A7A7C1C549179393931A
            A9B5B555DFD6D6F661B158402BE850D89E9D9D1509DBDBDB621E0C595959C1CC
            CC0CA8030C0E0E62686888F5313C3CAC976A6A6ACC75757520201A1A1A505F5F
            8F96961690538C8D8D09E0DCDC1CE6E7E73131312120DDDDDDE8E8E840575797
            884966A9A8A8C85452520276D4D9D989EAEA6A984C26D4D6D68A3DB58DBEBE3E
            F4F7F7A3A7A707CDCDCDE0C25CB4B1B151A8A9A9C924E5E4E444E6E6E67A38D9
            6C36233F3F1F46A351AC5404E5E5E5A8A8A84055559588F95E5959997C5E5959
            E921454A5AAD56999A9AFA3B232303797979484B4B437A7A3A32333385B2B3B3
            65283B67487171B13863151414D8B3B2B294E2F91312128C242426260AE9743A
            24252521252545800A0B0B851376C16220BBE6E254D420FF8FC2C3C395313131
            761262636385E2E2E2909C9C2C83BEDAA336505A5A0A1A0917B38786862A6510
            8B9203494E6F10B52CDAE57678B8FC9A3458D11A39779281C0AF7C19C48A8A8A
            D2444747DB18141F1F0FBD5E0F83C1205C30A4BDBD5DB448105B7070B0C63B57
            0E542A95441F2549151616A68B888818A5561D64DF450FE0A25938E861464342
            42747C87EF2A148AEF20969F9F9F80C93F4AD22F5F5FDF201F1F9F208EBDCE95
            6AB55AF1B50720FD0589EB4C83E89D66B70000000049454E44AE426082}
          Proportional = True
        end
      end
      inherited btnOpcoes: TcxButton
        Left = 760
        Top = 6
        TabOrder = 9
        ExplicitLeft = 760
        ExplicitTop = 6
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1074
      ExplicitWidth = 1074
      inherited lb2: TLabel
        Left = 152
        ExplicitLeft = 152
      end
      inherited cbbFiltro: TcxComboBox
        Top = 22
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO'
          'C'#211'DIGO DE BARRAS')
        Text = 'DESCRI'#199#195'O'
        ExplicitTop = 22
        ExplicitWidth = 131
        Width = 131
      end
      inherited edtFiltro: TcxTextEdit
        Left = 152
        Top = 22
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitLeft = 152
        ExplicitTop = 22
        ExplicitWidth = 629
        Width = 629
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 785
        Top = 22
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 785
        ExplicitTop = 22
        ExplicitHeight = 21
      end
      object chkMostrarInativos: TcxCheckBox
        Left = 867
        Top = 22
        Anchors = [akTop, akRight]
        Caption = 'Mostrar Inativos'
        ParentFont = False
        Properties.Alignment = taLeftJustify
        Properties.FullFocusRect = True
        Properties.OnChange = chkMostrarInativosPropertiesChange
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.BorderColor = clWindowFrame
        StyleFocused.Color = clBtnFace
        StyleFocused.TextStyle = []
        StyleHot.TextStyle = []
        TabOrder = 3
        Width = 110
      end
      object chkTabelaPreco: TcxCheckBox
        Left = 976
        Top = 24
        Anchors = [akTop, akRight]
        Caption = 'Tabela Pre'#231'o'
        ParentFont = False
        Properties.Alignment = taLeftJustify
        Properties.FullFocusRect = True
        Properties.OnChange = chkTabelaPrecoPropertiesChange
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.BorderColor = clWindowFrame
        StyleFocused.Color = clBtnFace
        StyleFocused.TextStyle = []
        StyleHot.TextStyle = []
        TabOrder = 4
        Width = 88
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Top = 148
      Width = 1074
      Height = 348
      ExplicitTop = 148
      ExplicitWidth = 1074
      ExplicitHeight = 348
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataModeController.GridModeBufferCount = 50
        DataController.DataSource = DMProduto.dsLISTA_PRODUTO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'PRD_ID'
            Column = cxgrdCadastroDBTableView1PRD_STATUS
            Sorted = True
          end>
        FilterRow.ApplyChanges = fracDelayed
        OnColumnHeaderClick = cxgrdCadastroDBTableView1ColumnHeaderClick
        object cxgrdCadastroDBTableView1PRD_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 2
              Value = 'I'
            end
            item
              Description = 'LIGA'#199#195'O'
              ImageIndex = 3
              Value = 'L'
            end
            item
              Description = 'PROMO'#199#195'O'
              ImageIndex = 1
              Value = 'P'
            end>
          Properties.PopupAlignment = taCenter
          Properties.ShowDescriptions = False
          Options.Editing = False
          Width = 49
        end
        object cxgrdbclmnCadastroDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_TIPO_PRODUTO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'NORMAL'
              ImageIndex = 0
              Value = 'N'
            end
            item
              Description = 'VE'#205'CULO'
              Value = 'V'
            end
            item
              Description = 'SERVI'#199'O'
              Value = 'S'
            end
            item
              Description = 'GRADE'
              Value = 'G'
            end
            item
              Description = 'MAT'#201'RIA PRIMA'
              Value = 'M'
            end
            item
              Description = 'USO E CONSUMO'
              Value = 'U'
            end
            item
              Description = 'BALAN'#199'A'
              Value = 'B'
            end
            item
              Description = 'PRODUTO ACABADO'
              Value = 'P'
            end
            item
              Description = 'RESTAURANTE'
              Value = 'R'
            end>
          Properties.PopupAlignment = taCenter
          Options.Editing = False
          Width = 98
        end
        object cxgrdCadastroDBTableView1PRD_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_ID'
          Options.Editing = False
          Width = 71
        end
        object cxgrdCadastroDBTableView1PRD_COD_BARRAS: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_COD_BARRAS'
          Options.Editing = False
          Width = 104
        end
        object cxgrdCadastroDBTableView1PRD_REFERENCIA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_REFERENCIA'
          Visible = False
          Width = 92
        end
        object cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_DESCRICAO'
          Options.Editing = False
          Width = 376
        end
        object cxgrdCadastroDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_CUSTO'
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 70
        end
        object cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_VENDA'
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 70
        end
        object cxgrdCadastroDBTableView1PRD_LUCRO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_LUCRO'
          OnCustomDrawCell = cxgrdCadastroDBTableView1PRD_LUCROCustomDrawCell
          Options.Editing = False
          Width = 85
        end
        object cxgrdCadastroDBTableView1PRD_LIMITE_DESCONTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_LIMITE_DESCONTO'
          Visible = False
          Styles.Content = cxstylCor3
          Width = 97
        end
        object cxgrdCadastroDBTableView1PRD_NCM: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_NCM'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRDT_ICMS_CST: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_ICMS_CST'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRDT_ICMS_CSOSN: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_ICMS_CSOSN'
          Visible = False
          Width = 44
        end
        object cxgrdbclmnCadastroDBTableView1PRDT_CEST: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_CEST'
          Visible = False
          Options.Editing = False
          Width = 64
        end
        object cxgrdCadastroDBTableView1PRDT_ICMS_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_ICMS_ALIQ'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRDT_GRUPO_TRIB: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_GRUPO_TRIB'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PGRU_DESCRICAO'
          Visible = False
          Options.Editing = False
          Width = 106
        end
        object cxgrdCadastroDBTableView1PMAR_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PMAR_DESCRICAO'
          Visible = False
          Options.Editing = False
          Width = 117
        end
        object cxgrdCadastroDBTableView1PRD_GRUPO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_GRUPO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_SUBGRUPO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_SUBGRUPO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_MARCA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_MARCA'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_UN_COMPRA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_UN_COMPRA'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_UN_VENDA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_UN_VENDA'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1UN_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'UN_DESCRICAO'
          Visible = False
          Width = 135
        end
        object cxgrdCadastroDBTableView1PRD_PESO_LIQUIDO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PESO_LIQUIDO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_PESO_BRUTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PESO_BRUTO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_METRAGEM_CUBICA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_METRAGEM_CUBICA'
          Visible = False
        end
        object cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_ESTOQUE_MINIMO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdbclmnCadastroDBTableView1PRD_LIGACAO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_LIGACAO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdbclmnCadastroDBTableView1PLIG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PLIG_DESCRICAO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRDT_PIS_NAT: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_PIS_NAT'
          Visible = False
        end
        object cxgrdCadastroDBTableView1PRDT_PIS_CST_SAI: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_PIS_CST_SAI'
          Visible = False
          Width = 85
        end
        object cxgrdCadastroDBTableView1PRDT_PIS_ALIQ_SAI: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_PIS_ALIQ_SAI'
          Visible = False
          Width = 108
        end
        object cxgrdCadastroDBTableView1PRDT_PIS_CST_ENT: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_PIS_CST_ENT'
          Visible = False
          Width = 90
        end
        object cxgrdCadastroDBTableView1PRDT_PIS_ALIQ_ENT: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_PIS_ALIQ_ENT'
          Visible = False
          Width = 91
        end
        object cxgrdCadastroDBTableView1PRDT_CONFINS_NAT: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_CONFINS_NAT'
          Visible = False
        end
        object cxgrdCadastroDBTableView1PRDT_CONFINS_CST_SAI: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_CONFINS_CST_SAI'
          Visible = False
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_CONFINS_ALIQ_SAI: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_CONFINS_ALIQ_SAI'
          Visible = False
        end
        object cxgrdCadastroDBTableView1PRDT_CONFINS_CST_ENT: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_CONFINS_CST_ENT'
          Visible = False
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_CONFINS_ALIQ_ENT: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_CONFINS_ALIQ_ENT'
          Visible = False
        end
        object cxgrdCadastroDBTableView1PRDT_FCP_ST_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_FCP_ST_ALIQ'
          Visible = False
          Width = 74
        end
        object cxgrdCadastroDBTableView1PRDT_FCP_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_FCP_ALIQ'
          Visible = False
          Width = 73
        end
        object cxgrdCadastroDBTableView1PRD_BALANCA_CODIGO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_BALANCA_CODIGO'
          Visible = False
          Width = 91
        end
        object cxgrdCadastroDBTableView1PRD_BALANCA_TECLA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_BALANCA_TECLA'
          Visible = False
          Width = 80
        end
        object cxgrdCadastroDBTableView1PRD_BALANCA_TIPO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_BALANCA_TIPO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'PESO'
              ImageIndex = 0
              Value = '0'
            end
            item
              Description = 'UNIDADE'
              Value = '1'
            end
            item
              Description = 'EAN'
              Value = '2'
            end>
          Visible = False
          Width = 81
        end
        object cxgrdCadastroDBTableView1PRDT_TIPO_PRODUTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_TIPO_PRODUTO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = '00 - MERCADORIA PARA REVENDA'
              ImageIndex = 0
              Value = '00'
            end
            item
              Description = '01 - MAT'#201'RIA-PRIMA'
              Value = '01'
            end
            item
              Description = '02 - EMBALAGEM'
              Value = '02'
            end
            item
              Description = '03 - PRODUTO EM PROCESSO'
              Value = '03'
            end
            item
              Description = '04 - PRODUTO ACABADO'
              Value = '04'
            end
            item
              Description = '05 - SUBPRODUTO'
              Value = '05'
            end
            item
              Description = '06 - PRODUTO INTERMEDI'#193'RIO'
              Value = '06'
            end
            item
              Description = '07 - MATERIAL DE USO E CONSUMO'
              Value = '07'
            end
            item
              Description = '08 - ATIVO IMOBILIZADO'
              Value = '08'
            end
            item
              Description = '09 - SERVI'#199'OS'
              Value = '09'
            end
            item
              Description = '10 - OUTROS INSUMOS'
              Value = '10'
            end
            item
              Description = '99 - OUTRAS'
              Value = '99'
            end>
          Visible = False
          Width = 225
        end
        object cxgrdCadastroDBTableView1PRD_CONTROLA_ESTOQUE: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_CONTROLA_ESTOQUE'
          Visible = False
        end
        object gridItensDBTableView1PRD_PRECO_TABELA: TcxGridDBColumn
          Caption = 'Tabela R$'
          DataBinding.FieldName = 'PRD_PRECO_TABELA'
          Styles.Content = cxstylCor3
          Width = 70
        end
        object gridItensDBTableView1PRD_MARKUP_TABELA: TcxGridDBColumn
          Caption = 'Markup T(%)'
          DataBinding.FieldName = 'PRD_MARKUP_TABELA'
          OnCustomDrawCell = gridItensDBTableView1PRD_MARKUP_TABELACustomDrawCell
          Width = 70
        end
        object cxgrdCadastroDBTableView1PRD_ESTOQUE: TcxGridDBColumn
          Caption = 'Est. Dep'#243'sito'
          DataBinding.FieldName = 'PRD_ESTOQUE'
          Width = 85
        end
        object cxgrdCadastroDBTableView1PRD_ESTOQUE_NF: TcxGridDBColumn
          Caption = 'Est. Loja'
          DataBinding.FieldName = 'PRD_ESTOQUE_NF'
          Width = 85
        end
        object cxgrdCadastroDBTableView1PRD_EXPORTAR: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_EXPORTAR'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Visible = False
          Width = 56
        end
        object cxgrdCadastroDBTableView1PRDT_ICMS_VALOR_RET: TcxGridDBColumn
          Caption = 'Vlr ICMS Substituto'
          DataBinding.FieldName = 'PRDT_ICMS_VALOR_RET'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_ST_BC_RET: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_ST_BC_RET'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_ST_VALOR_RET: TcxGridDBColumn
          Caption = 'Vlr ST Retido'
          DataBinding.FieldName = 'PRDT_ST_VALOR_RET'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_FCP_ST_BC_RET: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_FCP_ST_BC_RET'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_FCP_ST_ALIQ_RET: TcxGridDBColumn
          Caption = 'Al'#237'q. FCP ST Retido'
          DataBinding.FieldName = 'PRDT_FCP_ST_ALIQ_RET'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_FCP_ST_VALOR_RET: TcxGridDBColumn
          Caption = 'Vlr FCP ST Retido'
          DataBinding.FieldName = 'PRDT_FCP_ST_VALOR_RET'
          Width = 102
        end
        object cxgrdCadastroDBTableView1NCM_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'NCM_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 2
              Value = 'I'
            end>
          Properties.ShowDescriptions = False
          Width = 62
        end
        object gridItensDBTableView1PRD_CAIXA_MASTER: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_CAIXA_MASTER'
          Visible = False
          Width = 65
        end
        object cxgrdbclmnPRD_ESPECIAL: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_ESPECIAL'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              Value = 'N'
            end>
          Visible = False
          Width = 56
        end
        object cxgrdbclmnPRD_PRECO_VENDA_ATACADO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_VENDA_ATACADO'
          Visible = False
          Width = 76
        end
        object cxgrdbclmnPRD_PRECO_VENDA_VAREJO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_VENDA_VAREJO'
          Visible = False
          Width = 70
        end
        object cxgrdbclmnPRD_PRECO_VENDA_SHOPPING: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_VENDA_SHOPPING'
          Visible = False
          Width = 70
        end
        object cxgrdbclmnPRD_VALOR_PROM: TcxGridDBColumn
          Caption = 'Vlr Promo'#231#227'o'
          DataBinding.FieldName = 'PRD_VALOR_PROM'
          Visible = False
          Width = 70
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 1074
      Caption = 'Cadastro de Produtos'
      ExplicitWidth = 1074
    end
    object pnlTabela: TPanel
      Left = 5
      Top = 97
      Width = 1074
      Height = 51
      Align = alTop
      BevelInner = bvRaised
      BevelOuter = bvLowered
      TabOrder = 4
      Visible = False
      object lblTabela: TLabel
        Left = 15
        Top = 6
        Width = 90
        Height = 13
        Caption = 'Tabela de Pre'#231'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label1: TLabel
        Left = 787
        Top = 6
        Width = 82
        Height = 13
        Caption = 'Tipo da Tabela'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 968
        Top = 6
        Width = 76
        Height = 13
        Caption = 'Porcentagem'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object edtCodigoTabela: TJvComboEdit
        Left = 15
        Top = 22
        Width = 59
        Height = 21
        Alignment = taCenter
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Glyph.Data = {
          36060000424D3606000000000000360000002800000020000000100000000100
          18000000000000060000120B0000120B00000000000000000000FF00FF314B62
          AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
          325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
          106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
          379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
          00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
          9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
          A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
          FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
          DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
          FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
          D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
          F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
          C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
          FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
          DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
          B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
          FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
          D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
          C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
          BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
          F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
          A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
          E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
          6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
          9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
        NumGlyphs = 2
        ParentFont = False
        TabOrder = 0
        Text = ''
        OnButtonClick = edtCodigoTabelaButtonClick
        OnExit = edtCodigoTabelaExit
      end
      object edtDescricaoTabelaPreco: TcxTextEdit
        Left = 82
        Top = 22
        Enabled = False
        ParentFont = False
        Properties.AutoSelect = False
        Properties.HideSelection = False
        StyleDisabled.Color = clWindow
        StyleDisabled.TextColor = clBackground
        TabOrder = 1
        Width = 699
      end
      object edtTipoTabela: TcxTextEdit
        Left = 787
        Top = 22
        Enabled = False
        ParentFont = False
        Properties.AutoSelect = False
        Properties.HideSelection = False
        StyleDisabled.Color = clWindow
        StyleDisabled.TextColor = clBackground
        TabOrder = 2
        Width = 175
      end
      object edtPorcentagem: TcxCalcEdit
        Left = 968
        Top = 22
        EditValue = '0'
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.UseLeftAlignmentOnEditing = False
        Style.BorderStyle = ebsOffice11
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.HotTrack = True
        Style.Shadow = False
        Style.ButtonTransparency = ebtNone
        StyleDisabled.TextColor = clBackground
        StyleHot.ButtonStyle = btsDefault
        TabOrder = 3
        Width = 96
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 384
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 896
    Top = 240
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 752
    Top = 280
  end
  inherited pmOpcoes: TPopupMenu
    object AlterarVarios: TMenuItem [0]
      Caption = 'Alterar V'#225'rios'
      ImageIndex = 8
      OnClick = AlterarVariosClick
    end
    object DuplicarProduto: TMenuItem [1]
      Caption = 'Duplicar Produto'
      ImageIndex = 7
      OnClick = DuplicarProdutoClick
    end
    object Gondola: TMenuItem [2]
      Caption = 'Enviar para G'#244'ndola'
      ImageIndex = 11
      OnClick = GondolaClick
    end
    object mniEnviartodososprodutosparaGndola1: TMenuItem [3]
      Caption = 'Enviar todos os produtos para G'#244'ndola'
      ImageIndex = 11
      OnClick = mniEnviartodososprodutosparaGndola1Click
    end
    object AjustarEstoque1: TMenuItem [4]
      Caption = 'Ajustar Estoque'
      ImageIndex = 8
      OnClick = AjustarEstoque1Click
    end
    object AtualizarGrupoRepasseICMS1: TMenuItem [5]
      Caption = 'Atualizar Grupo Repasse ICMS'
      OnClick = AtualizarGrupoRepasseICMS1Click
    end
    object N1: TMenuItem [6]
      Caption = '-'
    end
    object ExportaProdutosSite1: TMenuItem
      Caption = 'Exporta Produtos Site'
      OnClick = ExportaProdutosSite1Click
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42327.395063750000000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
