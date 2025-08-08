inherited FrmCadProduto: TFrmCadProduto
  Caption = 'Sistema de Gest'#227'o - Comercial'
  ClientHeight = 561
  ClientWidth = 1084
  OnClose = FormClose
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
        Left = 304
        OnClick = btnFiltrarClick
        ExplicitLeft = 304
      end
      inherited btnVisualizar: TBitBtn
        Left = 405
        ExplicitLeft = 405
      end
      inherited btnIncluir: TBitBtn
        Left = 506
        ExplicitLeft = 506
      end
      inherited btnAlterar: TBitBtn
        Left = 607
        ExplicitLeft = 607
      end
      inherited btnExcluir: TBitBtn
        Left = 708
        ExplicitLeft = 708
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
        TabOrder = 5
        Visible = False
        ExplicitLeft = 1103
        ExplicitTop = 14
      end
      inherited btnSair: TBitBtn
        Left = 910
        ExplicitLeft = 910
      end
      inherited btnOpcoes: TcxButton
        Left = 809
        ExplicitLeft = 809
      end
      object grp1: TGroupBox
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
        TabOrder = 9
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
    end
    inherited pnlFiltro: TPanel
      Width = 1074
      ExplicitWidth = 1074
      inherited lb2: TLabel
        Left = 152
        ExplicitLeft = 152
      end
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO'
          'C'#211'DIGO DE BARRAS')
        Text = 'DESCRI'#199#195'O'
        ExplicitWidth = 131
        Width = 131
      end
      inherited edtFiltro: TcxTextEdit
        Left = 152
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitLeft = 152
        ExplicitWidth = 706
        Width = 706
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 978
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 978
        ExplicitHeight = 21
      end
      object chkMostrarInativos: TcxCheckBox
        Left = 864
        Top = 23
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
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1074
      Height = 399
      ExplicitWidth = 1074
      ExplicitHeight = 399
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
              Description = 'RESTAURANTE'
              Value = 'R'
            end
            item
              Description = 'BALAN'#199'A'
              Value = 'B'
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
              Description = 'NORMAL'
              ImageIndex = 0
              Value = 'N'
            end
            item
              Description = 'PRODUTO ACABADO'
              Value = 'P'
            end
            item
              Description = 'SERVI'#199'O'
              Value = 'S'
            end
            item
              Description = 'USO E CONSUMO'
              Value = 'U'
            end
            item
              Description = 'VE'#205'CULO'
              Value = 'V'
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
          Width = 80
        end
        object cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_DESCRICAO'
          Options.Editing = False
          Width = 446
        end
        object cxgrdCadastroDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_CUSTO'
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 88
        end
        object cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_VENDA'
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 86
        end
        object cxgrdCadastroDBTableView1PRD_LUCRO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_LUCRO'
          Visible = False
          OnCustomDrawCell = cxgrdCadastroDBTableView1PRD_LUCROCustomDrawCell
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_ESTOQUE: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_ESTOQUE'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRD_ESTOQUE_NF: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_ESTOQUE_NF'
          Width = 94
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
        object cxgrdCadastroDBTableView1PRDT_FCP_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_FCP_ALIQ'
          Visible = False
          Width = 85
        end
        object cxgrdCadastroDBTableView1PRDT_FCP_ST_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_FCP_ST_ALIQ'
          Visible = False
          Width = 81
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
          Width = 103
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
          Width = 58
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
          Width = 83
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
          Width = 98
        end
        object gridItensDBTableViewCadastroDBTableView1PRD_CODIGO_CARDAPIO: TcxGridDBColumn
          Caption = 'Card'#225'pio'
          DataBinding.FieldName = 'PRD_CODIGO_CARDAPIO'
        end
        object gridItensDBTableViewInventarioDBTableView1NCM_STATUS: TcxGridDBColumn
          Caption = 'Status NCM'
          DataBinding.FieldName = 'NCM_STATUS'
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 1074
      Caption = 'Cadastro de Produtos'
      ExplicitWidth = 1074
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
    Left = 256
    Top = 488
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 248
    Top = 496
  end
  inherited pmOpcoes: TPopupMenu
    object AlterarVriosProdutos2: TMenuItem [0]
      Caption = 'Alterar V'#225'rios Produtos'
      ImageIndex = 8
      OnClick = AlterarVriosProdutos2Click
    end
    object DuplicarProduto1: TMenuItem [1]
      Caption = 'Duplicar Produto'
      ImageIndex = 12
      OnClick = DuplicarProduto1Click
    end
    object EnviarProdutoparaGndola2: TMenuItem [2]
      Caption = 'Enviar Produto para G'#244'ndola'
      ImageIndex = 11
      OnClick = EnviarProdutoparaGndola2Click
    end
    object ExportarProdutoparaoSite2: TMenuItem [3]
      Caption = 'Exportar Produto para o Site'
      ImageIndex = 2
      OnClick = ExportarProdutoparaoSite2Click
    end
    object AjustarEstoque1: TMenuItem [4]
      Caption = 'Ajustar Estoque'
      ImageIndex = 8
      OnClick = AjustarEstoque1Click
    end
    object CriarCdigodeBarrasparaBalana1: TMenuItem [5]
      Caption = 'Criar C'#243'digo de Barras para Balan'#231'a'
      ImageIndex = 13
      OnClick = CriarCdigodeBarrasparaBalana1Click
    end
    object AtualizarGrupoRepasseICMS1: TMenuItem [6]
      Caption = 'Atualizar Grupo Repasse ICMS'
      ImageIndex = 8
      OnClick = AtualizarGrupoRepasseICMS1Click
    end
    object N1: TMenuItem [7]
      Caption = '-'
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42327.395063750000000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
    ImageInfo = <
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0002000000090000000E0000000F000000100000001000000011000000110000
          00110000001200000012000000110000000C0000000300000000000000000000
          00085C3C32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C
          58FFAA6B58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000
          000CAD725EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1
          EDFFF8F1ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000293B02AD5C81
          04FF5B8003FF5A7E03FF597D02FF597C02FF577B01FF567A01FF557801FF5578
          00FF547700FF527600FF537600FF527500FF527500FF253600AD5D8305FFFAF6
          F6FF5C8104FFF9F5F3FF5B7E03FFF8F2F1FFF7F2EFFFA7B677FFF7EFEDFFF6EE
          EBFFA6B475FF547700FFF4ECE7FF537600FFF3EAE5FF527500FF5E8405FFFBF7
          F6FF5C8204FFF9F5F4FF5B8003FFF8F4F2FF597D02FF587C02FF577B01FFA8B6
          77FFF6EEEBFF557800FFF5EDE8FF527600FFF4EBE6FF527500FF608506FFADBE
          7EFFFBF7F6FFACBD7CFF5A8103FFF9F5F2FF5A7E03FF597D02FFA9B878FFF6F1
          EEFF587A02FF547900FFA6B375FFF5EDE8FFA4B273FF537600FF5F8605FFFCF8
          F8FF5E8405FFFBF7F6FF5E8205FFFAF5F3FF5B8003FF5A7E03FFF8F3F0FF597C
          02FF577B01FF567901FFF6EEEAFF537700FFF4ECE8FF527600FF608606FFFBFA
          F9FF608506FFFAF8F7FF5C8305FFFAF7F5FF5C8104FF5C8004FFAAB97AFFF8F2
          F0FFF7F2EFFF587B01FFF6EFECFF547900FFF5EDE9FF547700FF2C3D03AD6086
          06FF5F8506FF5E8505FF5E8405FF5D8305FF5D8304FF5C8104FF5C8004FF5A7E
          03FF597D02FF567B02FF557A01FF567A01FF557900FF273700AD000000000000
          0006C18F7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5
          F0FFFAF4EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B00000000000000000000
          0006C49382FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4
          F2FFFBF5F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B00000000000000000000
          0005C79985FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6
          F4FFFCF6F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A00000000000000000000
          0004C99A89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFE
          FDFFFEFEFDFFFEFDFDFFFEFDFDFFC49382FF0000000800000000000000000000
          000272574DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A
          88FFC99987FFC79887FFC89886FF6F554BC20000000500000000000000000000
          0001000000020000000300000004000000040000000500000005000000050000
          0006000000060000000600000006000000050000000100000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          00090000000E0000000F00000010000000100000001100000011000000110000
          001200000012000000110000000C000000030000000000000000000000085C3C
          32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C58FFAA6B
          58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000000CAD72
          5EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1EDFFF8F1
          ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000000000000000000CB076
          61FFFDFBFAFFD0A27CFFBD7C48FFBB7A46FFB87842FFB67640FFB4743EFFB273
          3CFFAF7138FFAE6F36FFAD6E34FFAB6D32FFA96B31FF4C3115AD0000000BB078
          65FFFDFBFBFFC07E4BFFFAF6F6FFBC7B46FFF9F5F3FFB77841FFB57640FFF7F2
          EFFFB1733BFFAF7138FFF6EEEBFFAC6E34FFF4EDE9FFA86B2FFF0000000AB37B
          68FFFEFCFBFFC0804CFFFBF7F6FFBE7C48FFF9F5F4FFB97A43FFB77841FFF8F2
          F0FFB2733CFFB0723BFFF6F0ECFFAD6F35FFF5EEEAFFA96C31FF00000009B67E
          6BFFFEFDFCFFC1814DFFFBF8F7FFFBF7F6FFFAF6F5FFBA7A46FFB87942FFF9F4
          F1FFB4743EFFB2723BFFF6F1EEFFAD6F36FFF6EEEAFFAB6D32FF00000009B983
          70FFFEFDFCFFC2814FFFFCF8F8FFC0804AFFFBF7F6FFBC7B47FFBA7A45FFF9F4
          F3FFB5753FFFB3743EFFF7F1EFFFF7F0EDFFF6F0ECFFAB6E34FF00000008BC88
          76FFFEFEFDFFC38250FFFBFAF9FFC1804BFFFAF8F7FFBD7D48FFFAF7F5FFFAF5
          F4FFF9F4F2FFB5753EFFF8F2F0FFC79C73FFF6F0EDFFAD6E34FF00000007BF8C
          79FFFEFEFDFFD5A885FFC2824FFFC1814DFFC0804BFFBF7D49FFBC7C48FFBA7A
          45FFB87942FFB67640FFB3743EFFB1733BFFAF7139FF4F3419AD00000006C18F
          7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B000000000000000000000006C493
          82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B000000000000000000000005C799
          85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A000000000000000000000004C99A
          89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
          FDFFFEFDFDFFFEFDFDFFC49382FF000000080000000000000000000000027257
          4DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
          87FFC79887FFC89886FF6F554BC2000000050000000000000000000000010000
          0002000000030000000400000004000000050000000500000005000000060000
          0006000000060000000600000005000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          00090000000E0000000F00000010000000100000001100000011000000110000
          001200000012000000110000000C000000030000000000000000000000085C3C
          32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C58FFAA6B
          58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000000CAD72
          5EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1EDFFF8F1
          ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000000000000000000CB076
          61FFFDFBFAFF726861FF655B54FF635850FF5F564EFF5D534BFF5B5048FF584D
          46FF554B43FF544A41FF52463EFF4F453CFF4E433AFF4C4139FF0000000BB078
          65FFFDFBFBFF746A63FF665C55FFFAF7F6FF625750FF5E544DFFF9F4F2FF5A4F
          47FFF7F1EFFF554B43FF534740FFF7EEECFF4F443CFF4E433AFF0000000AB37B
          68FFFEFCFBFF756D65FF685E56FFFAF7F6FF635850FF60564EFFF8F5F3FF5C50
          4AFFF7F3F0FF564C44FF544A41FFF6EFEDFF50453EFF4E443AFF00000009B67E
          6BFFFEFDFCFF787068FF695F57FFFAF8F7FF645B53FF62584FFF928984FFF8F4
          F2FF8E857EFF584E46FF554B43FFF7EFEEFF52463EFF4F443CFF00000009B983
          70FFFEFDFCFF7A726BFF6B605AFFFBF9F7FF655C54FF645A52FFF9F6F5FF5E54
          4CFFF9F3F2FF5A4F47FF574D45FFF7F0EEFF53473FFF50463EFF00000008BC88
          76FFFEFEFDFF7D736CFFFBF9F8FFFBF9F8FFFAF8F7FF655B54FFF9F7F5FF6055
          4EFFF9F5F3FF5B5048FFF8F2EFFFF7F1EFFFF7F0EDFF52473FFF00000007BF8C
          79FFFEFEFDFF7E746FFF7C736BFF796F69FF756D65FF736962FF6F665FFF6D62
          5AFF695F57FF655B53FF62574FFF5F544DFF5B514AFF594E46FF00000006C18F
          7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B000000000000000000000006C493
          82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B000000000000000000000005C799
          85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A000000000000000000000004C99A
          89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
          FDFFFEFDFDFFFEFDFDFFC49382FF000000080000000000000000000000027257
          4DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
          87FFC79887FFC89886FF6F554BC2000000050000000000000000000000010000
          0002000000030000000400000004000000050000000500000005000000060000
          0006000000060000000600000005000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          000000000000000000030000000C000000120000001400000014000000150000
          0015000000140000000D00000003000000000000000000000000000000000000
          00000000000000000009684A41C2BD8A77FFBE8A77FFBD8A77FFBD8977FFBD89
          77FFBE8977FF674B41C30000000B000000000000000000000000000000030000
          000E0000001500000021C08D7BFFF6EEE9FFF5EDE9FFF5EDE9FFF5ECE8FFF4EC
          E8FFF5ECE7FFBF8D7AFF00000026000000180000000F000000040000000C5E3D
          32C5A76D5AFF9F6654FFC2917EFFF7F0ECFFE2B47CFFE2B379FFE1B076FFE0AE
          71FFF6EEEAFFC2907EFF845444FF895746FF4B3026C70000000E00000011BB7D
          6AFFECD9CCFFE3CEBEFFC59483FFF9F2F0FFE4B984FFE3B781FFE3B47BFFE0B1
          75FFF7F0EDFFC59483FFE0CBBCFFEBD8CBFFB67662FF0000001400000010BE85
          70FFF1E5DAFFECDBD0FF794734FF794734FF794734FF794734FF794734FF7947
          34FF794734FF794734FFEBDBCFFFF1E2D8FFB97B68FF000000130000000EC28B
          77FFF5EEE7FFF2E7DDFFF2E7DEFFF3E7DEFFF2E5DEFFF3E5DEFFF2E7DDFFF2E7
          DDFFF2E7DEFFF2E7DDFFF2E5DEFFF5EDE6FFBC826DFF000000120000000CC793
          7EFFFAF4F1FFCDBEB8FF6E5347FF604236FF603F34FF5E3E33FF5D3E32FF5C3C
          31FF5C3C33FF694B43FFCABCB6FFF9F5F1FFC18874FF000000100000000ACC99
          86FFFDFAFAFF7C5F53FF734F42FF734E42FF734D42FF724D42FF724D41FF714C
          41FF714B40FF714B3FFF72574CFFFDFAFAFFC58F7BFF0000000E00000008CF9F
          8DFFFFFFFFFF79594BFF8E6859FFF9F4F1FFF0E6E0FFF0E5DFFFEFE5DEFFEFE5
          DEFFF6EFEBFF866152FF6F4E42FFFFFFFFFFCA9683FF0000000B00000005AD88
          79E9F5ECE8FF866555FF977161FFFAF6F4FFF2E8E3FFF1E8E1FFF1E7E2FFF1E7
          E1FFF8F2EEFF8E695AFF795A4BFFF5EAE6FFAA8272EA00000008000000020E0B
          094585695DCC947161FFA07A69FFFCF9F8FFF3EBE6FFF4EAE5FFF2EAE5FFF3EA
          E3FFF9F5F3FF977162FF876557FF86675BCE0E0B094800000003000000000000
          0001000000030000000AC89B89FFFDFBFAFFF5EDE8FFF4EDE8FFF5EDE7FFF5EC
          E7FFFBF7F6FFC59685FF00000011000000040000000200000000000000000000
          00000000000000000005CA9E8DFFFEFCFCFFF7F0ECFFF6EFEBFFF7EFEBFFF5EF
          EAFFFCFAF8FFC89A89FF00000009000000000000000000000000000000000000
          00000000000000000003CDA291FFFEFEFDFFFEFDFDFFFEFDFCFFFEFCFCFFFEFC
          FBFFFDFBFAFFCB9F8DFF00000007000000000000000000000000000000000000
          00000000000000000001735A51BFCFA493FFCEA493FFCEA493FFCEA492FFCDA3
          91FFCDA391FF735A50C100000004000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          000A0000000F0000001000000010000000100000001100000011000000110000
          001100000011000000100000000B000000030000000000000000000000093426
          21C15F443AFF634940FFB87C4DFFB97949FFB47343FFB06B3CFFA76335FFA763
          35FF573C35FF5A3D36FF2C1E19C20000000A00000000000000000000000D6E52
          46FF947768FF694E45FFD8B07AFFD7AE76FFD7AB73FFD6A96FFFD5A66CFFD4A5
          69FF5C4039FF674A40FF533830FF0000000E00000000000000000000000C7256
          49FF987C6DFF6F554AFFFFFFFFFFF6EFEAFFF6EFE9FFF6EEE9FFF5EEE9FFF6EE
          E8FF61463EFF705247FF563A32FF0000000F00000000000000000000000B775B
          4DFF9D8272FF755B4FFFFFFFFFFFF7F0EBFFF7F0EBFFF7EFEBFFF6EFEAFFF6EF
          EAFF674D43FF71544AFF583D34FF0000000E00000000000000000000000A7B5F
          4FFFA28776FF7A6053FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBFFF1F1
          F1FF89746DFF8A7168FF5E433AFF0000000C0000000000000000000000097E62
          53FFA78E7CFF977969FF967868FF957866FF84685BFF6F5447FF8F7A72FF0A66
          36FF285C3BFF81736AFF806B62FF0000000C0000000000000000000000088366
          56FFAB9382FF624940FF60463FFF5D453CFF5B433BFF5A423AFF766660FF0966
          36FF29AF7EFF0F6036FF5A6251FF000000160000000300000000000000078669
          58FFAF9788FF664D43FFF3EAE4FFE8D9CEFFE9DFD7FFE5DBD5FFD8CFC9FF0A69
          3AFF4DDCB2FF26C48DFF0B7645FF011C0E9C000000190000000500000006886C
          5BFFB39C8CFF6A5147FFF4ECE6FFEBE3DCFF46916AFF036A37FF036A37FF046A
          37FF39D7A5FF36D6A2FF31D3A0FF189965FF033D1FD50002013A000000058B6F
          5DFFB7A091FF6F554CFFF6EFEAFFEBE4DFFF157D4DFF84EDD1FF51E1B6FF4CDF
          B3FF47DDAFFF43DBACFF3ED9A9FF39D7A6FF31BE8EFF0E653CF6000000048E71
          5FFFBBA595FF74594FFFF7F1ECFFF1EEEBFF178251FFB8F7E7FFB4F5E6FFAFF4
          E4FF85EDD2FF51E1B7FF4CDFB3FF5CE2BBFF65D0AEFF157449F6000000024F40
          36BF8F7260FF785D53FF755C51FFAFA19CFF3A8962FF0C814CFF0C804CFF0C80
          4BFF95F1DAFF64E7C2FF83ECCFFF56B28FFF044929D200020132000000010000
          000200000003000000030000000300000005000000090000000C000000140C74
          46F2AEF6E5FF94E5CEFF329065FD012011910000000F00000003000000000000
          0000000000000000000000000000000000000000000000000000000000070E78
          49F287CBB3FF0E613BE60008044C000000060000000100000000000000000000
          0000000000000000000000000000000000000000000000000000000000050F7A
          4DF102321CAE0000001700000003000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000C24F000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000BD4C000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000BD4C000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000018640C001C620C000000000000000000842405008424
          0500842405008424050084240500000000000000000000000000000000000000
          000000000000000000001C650D001C660E00000000000000000084240500FFC1
          7900E58E4000D36E1A0084240500000000000000000000000000000000000000
          00001B670F001874160018781800187617001A6D12001C650D00832304008424
          0500842305008323040084240500000000000000000000000000000000000000
          00001B670F0019731600187E1C00187B1B001A6C11001C650D00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000018791900187919000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000001B6910001B6910000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00DC1F0000C01F0000DC1F0000DFFF0000DC1F0000C01F0000DC1F0000DFFF
          0000DC1F0000C01F0000DC13000007F3000007C0000007C00000FFF30000FFF3
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100D06A00009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100CC6701009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100CC6701009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D0000000000000000000000000000000000000000009C3B0D009C3B
          0D009C3B0D009C3B0D009C3B0D00000000000000000000000000000000000000
          0000000000000017DD000017DD00000000000017DD000017DD009C3B0D00FFCF
          9200EBA45A00DD882E009C3B0D00000000000000000000000000000000000000
          0000000000000017DD000017DD000017DD000017DD000017DD009B390B009C3B
          0D009C3A0D009B3A0C009C3B0D00000000000000000000000000000000000000
          000000000000000000000017DD000017DD000017DD0000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000017DD000017DD000017DD000017DD000017DD00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000017DD000017DD00000000000017DD000017DD00}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00DC1F0000C01F0000DC1F0000DFFF0000DC1F0000C01F0000DC1F0000DFFF
          0000DC1F0000C01F0000DC1F000007E4000007E0000007F10000FFE00000FFE4
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF848484FF848484FF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF8484
          84FF848484FF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFFFFF
          FFFF9D9D9DFFE6E6E6FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF9D9D
          9DFFE6E6E6FFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FFE6E6
          E6FFFFFFFFFF848484FF848484FF848484FF848484FF00000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFF5F5F5FA6A6A6ADD0505053300000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF6A6A6ADD050505330000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF848484FF848484FF8484
          84FF828282FE848484FF05050533000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000B7818300B781
          8300B7818300B7818300B7818300B7818300B7818300B7818300B7818300B781
          8300B7818300B7818300B7818300000000000000000000000000B7818300FDEF
          D900F4E1C900E4CFB400D1BCA000CDB79800DAC09A00E4C59900E9C89600EDCB
          9600EECC9700F3D19900B7818300000000000000000000000000B4817600FEF3
          E300F8E7D30049464500373C3E0051606100AE9C8200BFA88900D0B48D00E4C3
          9300EDCB9600F3D19900B7818300000000000000000000000000B4817600FFF7
          EB00F9EBDA00B0A598001B617D00097CA80018556F0066625B00A7947900C5AC
          8600DCBD8D00EECD9500B7818300000000000000000000000000BA8E8500FFFC
          F400FAEFE400F2E5D6003872860029799A008D787F00956D6F00795953009D8B
          7300BAA38000D9BC8C00B47F8100000000000000000000000000BA8E8500FFFF
          FD00FBF4EC00FAEFE300A5B3B1007C707800E5A6A300C8929200A47272007657
          510095856C00AF997800A8777900000000000000000000000000CB9A8200FFFF
          FF00FEF9F500FBF3EC00F4EBDF0085787C00EEB7B500DAA6A600C38E8E009E6E
          6E0073564F0093836B00996E6F00000000000000000000000000CB9A8200FFFF
          FF00FFFEFD00FDF8F400FBF3EC00F0E4D900A3797800E9B5B500D9A5A500C48F
          8F009D6D6D00775952008F676900000000000000000000000000DCA88700FFFF
          FF00FFFFFF00FFFEFD00FEF9F400FBF3EB00E8D9CE009E747300E8B5B500D8A4
          A400C18D8D009D6C6C007D555600000000000000000000000000DCA88700FFFF
          FF00FFFFFF00FFFFFF00FFFEFD00FDF9F400FBF3EB00E0CFC500A1767600ECB9
          B900D6A2A200C68E8E00965F5D00585C60000000000000000000E3B18E00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFEFD00FDF8F300FDF6EC00DAC5BC00AC80
          8000F3BCBB00A3878C003392B30019ADCC0019ADCC0000000000E3B18E00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFEFC00FFFEF900E3CFC900AA7A
          7100B2787300469CBA000FCAF40000A4E600021EAA0000009900EDBD9200FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E4D4D200B885
          7A00DCA76A0010A5CF0004A8E6000936C900092CC3000318AE00EDBD9200FCF7
          F400FCF7F300FBF6F300FBF6F300FAF5F300F9F5F300F9F5F300E1D0CE00B885
          7A00CF9B860000000000077DCD004860F100204ADD000416AA00EDBD9200DCA8
          8700DCA88700DCA88700DCA88700DCA88700DCA88700DCA88700DCA88700B885
          7A000000000000000000000000003E4BDB00192DC40000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00FFFF00000007000000070000000700000007000000070000000700000007
          0000000700000007000000030000000100000000000000000000001000000039
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          200000000000000400000000000000000000000000000000000000000000C058
          5900A5787800CBBEBC00F1EDEB00E5E6E500A3575600A53F3F00000000000000
          0000000000000000000000000000000000000000000000000000C4716D00CD64
          6400A46868009D454400E5D9D800FEFEFE00A9585700A53F3F00B55C5D000000
          0000000000000000000000000000000000000000000000000000C4716D00CD64
          6400B57A7A009F555400B1A1A000F1EDEB0005720A0005720A00087F0F000572
          0A00000000000000000000000000000000000000000000000000C16F6B00C058
          5900C8717100CB807F00C3727200CA787800C16F6B00CD64640005720A000C99
          18000A91140005720A0000000000000000000000000000000000B7645E00D09C
          9A00EEDCDC00EEDCDC00EEDCDC00EED8D700EFE3E100D28E8D00AD4C4D000572
          0A000FA31B000A91140005720A00000000000000000000000000B7645E00E6CC
          CA00F3F8F700EAE9E900EAE9E900EAE9E900F2F6F500D28E8D00AD4C4D00B781
          830005720A0011A9200005720A00B7818300B7818300B7818300B7645E00E5C6
          C500E5E6E500DBD7D700DDD9D900DDD9D900EAE9E900D28E8D00AD4C4D00FAE7
          C60005720A001FB6350005720A00F3D29800F9DB9B00B7818300B7645E00E5C6
          C500EAE9E900E5E6E500E5E6E500E5E6E500EFE3E100D5918F0005720A000572
          0A0005720A0033C5520005720A0005720A0005720A00B781830000000000D2B6
          B500EAE9E900E5D9D800E5D9D800E5D9D800EAE9E900C285840005720A0034B3
          510053DB800046D16C002BBB45001EA5300005720A00B7818300000000000000
          00000000000000000000000000000000000000000000CAA39800FDF9F5000572
          0A0048CB700060ED940030B34B0005720A00F6DBAC00B7818300000000000000
          00000000000000000000000000000000000000000000D1A69300FEFEFE00FDF9
          F50005720A003CBB5D0005720A00F5DDC100FBE2BA00B7818300000000000000
          00000000000000000000000000000000000000000000E2B89800FEFEFE00FEFE
          FE00FDF9F50005720A00F9EAD900FDEDD500F4E6C700B7818300000000000000
          00000000000000000000000000000000000000000000E2B89800FEFEFE00FEFE
          FE00FEFEFE00FDF9F500FCF3E800B5837800B5837800B7818300000000000000
          00000000000000000000000000000000000000000000EBC39F00FEFEFE00FEFE
          FE00FEFEFE00FEFEFE00FAF7F400B5837800E8AA6100CD8C6200000000000000
          00000000000000000000000000000000000000000000F0C8A100FAF7F400FAF7
          F400FAF7F400FDF9F500F6F0EF00B5837800D59E7D0000000000000000000000
          00000000000000000000000000000000000000000000EBC39F00DDAE9400E0B3
          9600DCA88700DCA88700DCA88700B58378000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF0080FF0000007F0000003F0000000F00000007000000000000000000000000
          000080000000FE000000FE000000FE000000FE000000FE000000FE010000FE03
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000669A0000669A0000669A0000669A0000669A000066
          9A0000669A0000669A0000669A0000669A0000669A0000000000000000000000
          00000000000000669A002497BF0049E4FF0000BFFF0000BFFF0000BFFF0000BF
          FF0000BFFF0000BFFF0000BFFF0000BFFF00048CBF0000669A00A0502700954B
          2500B17C60001679A5006CDEEC002493BA00206D9500387B9D00387B9D00387B
          9D0000669A00166B9700206D95000388BB0008BCED000173A600AB4E2100FEF4
          E900FEF6EC001177A50094FBFC001E7BA600FEEBD600FEE9D200EEE1CD000066
          9A000BA3D3002679A200FEEBD4001378A60007CCFD000172A500AB4E2100FEF8
          F200FEF8F3001B7FAB0099FFFE002B91B6002F7DA3003E86A70000669A0045DD
          F80027BFE6001D749D002F7EA4000183B60005CEFF000175A900AB4E2100D682
          0000E6B36400477E8A003DA3C20099FFFE0081FFFE0081FFFE0085F8FE006CF0
          FE004FE0F8002EC2E6001BBCE60009CFFF00018FC20000669A00AB4E2100FEFE
          FE00FEFDFB00E6EEF0003F7B8C0000669A0000669A0000669A0098FFFE008DFB
          FE0066E1F20000669A0000669A0000669A00306B8A0000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFD00E6B46600FEFAF600FEF8F100CEDBDD0000669A008FF5
          F80070D8E500267AA300FEEBD600FEE7CD00934F2C0000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFE00D6820000FEFCF900FEF9F300FEF9F300EEEEE9000066
          9A0056BCD2002679A100FEE2C200FEDFBD008F48230000000000AB4E2100D682
          0000D6820000D6820000D6820000D6820000D6820000D7850600E6B46600E6B4
          660000669A00206A8300D6820000D68200008F48230000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFE00D6820000FEFEFE00FEFEFE00FEFDFB00FEFAF500E6B4
          6600FEF7EF00FEEFDE00FEEBD600FEE7CD008E47220000000000AB4E2100E4E4
          E400E4E4E400E4E4E400D6820000E4E4E400E4E4E400E4E4E400E4E4E400D682
          0000E4E2E100E4E0DC00E4DED600E4DACF00944D290000000000AE5C2700AE61
          2200AD5F2000AD5F2000AD5F2000AD5F2000AD5F2000AD5F2000AD5F2100AF62
          2500AE612200AF622500AC602400AA6128008F48230000000000AE5C2700EE97
          3300EE973300EE973300EE973300EE973300EE973300EE973300EE973300EE97
          3300EE973300EE973300EE973300EE973300B95D19000000000000000000CB73
          1A00CC731A00CC731A00CC731A00CC731A00CC731A00CC731A00CC741A00CD75
          1B00CC731800CD751B00CA721A00C8721E000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00F0010000E000000000000000000000000000000000000000000100000001
          000000010000000100000001000000010000000100000001000080030000FFFF
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000070000
          000B0000000C0000000C0000000C0000000C0000000C0000000C0000000C0000
          000C0000000C0000000D0000000D0000000C0000000800000002614339BEB57D
          6BFFB47C6AFFB47B69FFB47B69FFB37A69FFB37A68FFB37A68FFB27967FFB279
          66FFB27866FFB17866FFB27765FFB17765FF5E3F36BF00000007B8816FFFFCF8
          F6FFFCF7F5FFFBF7F4FFFBF7F4FFFBF7F4FFFBF7F3FFFBF6F3FFFAF5F3FFFBF5
          F2FFFBF5F2FFFAF5F1FFFAF5F1FFFAF4F1FFB27867FF0000000BBA8572FFFCF9
          F7FFF8EFEAFFF8EFEAFFF8EFE9FFF8EFE9FFF7EFE9FFF8EFE9FFF7EEE8FFF7EE
          E7FFF7EEE7FFF7EDE7FFF7EDE6FFFBF6F2FFB47B69FF0000000BBC8876FFFDFB
          F9FFF9F1EDFF4E3C35FFF9F1EBFFF8F0EBFFF8F0EBFFF9F0EAFFF8F0EAFFF8EF
          EAFFF8EFEAFF4D3A33FFF7EFE9FFFBF7F5FFB67E6CFF0000000ABF8B79FFFDFB
          FAFFF9F3EFFF58453CFFC3B8B3FF503D36FFD9D0CBFF4F3D36FFC2B7B1FF4E3C
          35FFD9CEC9FF56433AFFF8F0EBFFFCF9F7FFB98270FF00000009C18F7DFFFEFC
          FCFFFAF4F1FF5A473DFFC7BCB6FF5A463DFFDCD3CDFF58453CFFC6BBB6FF5845
          3CFFDBD2CCFF58453BFFF9F1EDFFFDFAF8FFBB8674FF00000008C49482FFFEFD
          FDFFFBF6F3FF5C483EFFC8BEB9FF5B473DFFDDD4D0FF5B463DFFC8BCB7FF5A46
          3CFFDCD3CEFF59453CFFF9F3F0FFFDFBFAFFBD8A77FF00000008C69786FFFEFE
          FDFFFCF7F5FF5D493FFFC9BFBBFF5C493EFFDDD5D2FF5C483EFFC8BEB9FF5B48
          3EFFDDD5D0FF5B483DFFFAF4F1FFFEFCFBFFBF8D7BFF00000007C89B8AFFFFFE
          FEFFFCF8F7FF5E4B40FFCAC0BCFF5E4A40FFDED7D4FF5D4A3FFFCAC0BBFF5D49
          3FFFDDD6D2FF5D493FFFFBF7F4FFFEFDFCFFC39180FF00000006CB9E8DFFFFFF
          FEFFFCFAF9FFFDFAF9FFFCF9F8FFFDF9F7FFFCF9F8FFFCF9F7FFFCF9F7FFFDF8
          F7FFFCF8F6FFFCF8F6FFFCF8F6FFFEFEFDFFC59484FF00000006CDA191FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFFFE
          FEFFFFFEFEFFFFFEFEFFFFFEFEFFFFFEFEFFC89987FF00000005735A51BFCFA3
          93FFCEA393FFCEA292FFCDA292FFCDA191FFCDA090FFCDA08FFFCC9F8FFFCB9F
          8EFFCC9E8EFFCB9D8DFFCB9D8CFFCA9D8CFF71574DC000000003000000020000
          0003000000030000000300000003000000030000000300000003000000030000
          0003000000040000000400000004000000030000000200000001000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000000000000000000000000000000000000000000C0000
          0007000000030000000A00000010000000050000000000000000000000000000
          0000000000030000000C000000100000000F00000008000000021115A0FF0304
          1F470000000B090C467B0C0F94FF000000100000000000000000000000000000
          00000000000A00632FFF00612EFF005929FF002611860000000912168AD40709
          4A8C0000001E0F1373BA090C66BA0000000D0000000000000000000000000000
          00000000000B00622EFF00190C5A001B0D5A005929FF000B052F12186696212A
          BDFF1F28BCFF161BACFF06083F79000000070000000000000000000000000000
          000000000009006934FF001B0D57001D0F5600602DFF0006031C0A0D3451171E
          AEFF05061A43161CAAFF02031633000000020000000000000000000000000000
          000000000007007B3FFF00783EFF007138FF00361B930000000800000009242D
          C1FF1A2083B5131997E10000000A000000000000000000000000000000000000
          000000000006007B3FFF0020105000211250007037FF00070418000000041D26
          89B0242EC1FF0E11619100000005000000000000000000000000000000000000
          000000000004008444FF0022124D001B0F3D00793EFF00100828000000021419
          546B212BC3FF070A314B00000002000000000000000000000000000000000000
          000000000002009653FF009351FF008A49FF0045238C000000030000000E0000
          00140000001700000013000000070000000200000000000000020000000B0000
          0014000000170000001800000019000000190000001300000005A86D49EEB576
          4FFFB5754FFFB5754DFF3220155C0000000600000000000000065837258CB26F
          49FFB16E48FFB06E47FFAF6D46FFB06C46FFAF6B45FF00000011855A3FC0DDB9
          94FFE7C696FFC39469FF623B23B0040302190000000600000004000000135635
          219BCC9F78FFE7C493FFE4BD86FFE1B780FFB3734DFF000000144531236ACD9D
          79FFEFD6B1FFE6C495FFB9865DFF623C23AE2D1B115A0604021E2E1D125C6942
          2AB1C29069FFE6C495FFE8C597FFE3BD88FFB97B55FF000000120202010D9F76
          56D2E1C1A2FFF2DDB9FFEACBA0FFC79D73FFB27C54FFA46740FFB6815AFFCEA2
          7AFFE5C59BFFEFD5AEFFE6C6A2FFEBCDA1FFC0845EFF0000000F000000021D16
          102EB98D6AEAE0C09FFFF5E5C8FFF4E0BBFFF3DEB6FFF2DCB2FFF2DCB4FFF3DD
          B6FFF3DFBEFFDCB894FFBD8B65F5DBB691FFC58F67FF0000000D000000000000
          0002110D0A1D8F6D53B4D7AE89FFEBD4B7FFF5E5CAFFF9ECD2FFF3E2C6FFEAD0
          B0FFD3A984FF8B694EB6110D0925644C388BC9986FFF0000000A000000000000
          000000000001000000043E3125517C61499CA68163CDCEA079F9A68162CD7C60
          499D3E302453000000060000000200000006664F3A8400000004}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          00000000000000000000242424464949498D676767C77C7C7CF07C7C7CF06767
          67C74949498D2424244600000000000000000000000000000000000000000000
          0000111111204848488C646464C14242427F2121213F09090912090909122121
          213F4242427F646464C14848488C111111200000000000000000000000001111
          1120545454A34F4F4F981616162A000000000000000000000000000000000000
          0000000000001616162A4F4F4F98545454A31111112000000000000000004848
          488C4F4F4F980F0D0A1900000000000000000000000000000000000000000000
          000000000000000000000A0C131B4F4F4F984848488C00000000242424466464
          64C128221C42785532A6261B103400000000000000008A8A8AFF8A8A8AFF0000
          0000000000001018343D2D428FA91B1F2C42646464C1242424464949498D4242
          427F51392270B8824DFF825C36B40705030A3E3E3E738A8A8AFF8A8A8AFF0000
          000003050A0C31479CB84463D8FF1E2B5F704242427F4949498D676767C72121
          213F845D37B7B8824DFF4A341F661C1C1C338A8A8AFF3E3E3E73000000000000
          0000000000001B2856664463D8FF31479BB72121213F676767C77C7C7CF00909
          0912A97747EAB8824DFF1610091F8A8A8AFF1C1C1C3300000000000000000000
          000000000000080C1A1F4463D8FF3E5BC6EA090909127C7C7CF07C7C7CF00909
          0912A97747EAB8824DFF1610091F000000000000000000000000000000000000
          000000000000080C1A1F4463D8FF3E5BC6EA090909127C7C7CF0676767C72121
          213F845D37B7B8824DFF4A341F66000000000000000000000000000000000000
          0000000000001B2856664463D8FF31479BB72121213F676767C74949498D4242
          427F51392270B8824DFF8A613ABF251A0F330000000000000000000000000000
          00000C11262D334AA2BF4463D8FF1E2B5F704242427F4949498D242424466464
          64C128221C427F5A35B0B8824DFF8A613ABF4A341F661610091F1610091F4A34
          1F66694A2C921F2B596D2F4495B01B1F2C42646464C124242446000000004848
          488C4F4F4F982F2317447F5A35B0B8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFF61452987131A313E4F4F4F984848488C00000000000000001111
          1120545454A34F4F4F9828221C4251392270845D37B7A97747EAA97747EA845D
          37B75139227028221C424F4F4F98545454A31111112000000000000000000000
          0000111111204848488C646464C14242427F2121213F09090912090909122121
          213F4242427F646464C14848488C111111200000000000000000000000000000
          00000000000000000000242424464949498D676767C77C7C7CF07C7C7CF06767
          67C74949498D2424244600000000000000000000000000000000}
      end>
  end
end
