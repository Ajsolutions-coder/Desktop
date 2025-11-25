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
        object img2: TImage
          Left = 21
          Top = 16
          Width = 18
          Height = 18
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
            72650041646F62652046697265776F726B732043533571B5E336000003D34944
            4154384F6D937B50945518C61FBEDD36207576D08676415192DB0283C6AD1D99
            C1A930114DCA19271830A2B1262E4D4D51018BB610970519E412882C5E682C60
            DDB2B18464D4E226A8C04854080618AE1808A45C0286E9693E1C40C23F9E79CF
            FB9EE7FD9D73E69C0392789CF00BED718D31B8C2025C65015A18830EDAFFDFB7
            E05F56B838AEC28FE3277061C224AB9FE2EAE619AE6C9AA1F4F20CD1306D42FD
            F4095C9E715DD6B724310C44C1707756757194C95D93AC304D537F6B8A493726
            F97ADB383D1B1ED0B2E63E51F5F72CCE8D443D168492EE6894DCE4BEBA219A26
            663935FB2F3B4667586DFA87A537C7A96DBFCFB79B471870698856DFDC21CA4D
            44F9EDE82520645F7783AE8D01C61E5EFA738C3746A6D83F36C38EE129360E4C
            F26CEF184B7F1B6542D310436AEEF039431F2DF55D447117A1EF765B04C5D719
            ACD29A99FC533FF5AD833CDB35CADA5B0FD87A77822D03136C368DD3D839CAB4
            C60146FED0C7E7CB3A699DD74E49662BA16B35CC31105DAD424CF5B0C5FB35DC
            75B48D07ABFF605E5D3FCBAE0DB0B0E1368F36995879FD2F16369AF8DE77DD0C
            3AD64E55F655AE4969A445523D115F3B8C845A15106E8C43D86922C4408419E9
            975ACB7D252D7C29AB81C10557F851E5AF4CF8B6939F1A7F6758692BD5BA06CA
            3F384FC9BBE7681E5B4D445511D1557140E071BDE495935C1D5A4E617719B1AB
            8CD2D74E511169A45FC279EECEF899AF66D63138AB8EFE072FF0D9D8EF2909A9
            24F65610620C3588D203EAFC5C33BF2FE810728A2E615FF3C9178B09BF420A2F
            14F3993D65748EA8A0E31B15747EB39236215F51BABD94D8A627C418788CD871
            5C542EA0CA88804BC6ACB57F01EDB61DA1E09145781C22C4B8E91005CF1C0A5E
            3914BC0F139E3984570EE1934BF8E612EA3C429D3F0B755E04609D288752D363
            E99842B96B1A617B80B0FB6C51EBB594397DCEA7DC33E6B4C24347996B3AE198
            4A38A5112EE93D704A933FBC7E45A2164A0DA56B930845E282CC941AAEDC984C
            9BCD3A6EF0CDE6069F6CAEF7C9A662938E2B3626D3CC2689506AB48BEFC82669
            15949A3E11F6A82CECB55CEB9945957F1EBD028BE8BDA3885EDB0BE77285878E
            82D8238F5BB5F48B2835EE506AEECD43C4D5AC5C52E9B02587BE3B8FF0E5D093
            0C0AFF9241E165F40C2C1277740FF28FDD97FDB58747FCC4018AF8261124D81E
            E0D36EE974DD9ACFAD7B4AB9F79D0A86C59EA65F7009E54EDA26C8621C96F4CE
            0FA452A9C40C78028015D6BCB51FD61F9E91DA26F6CA9D5306EDBC33071DB764
            F7DA6ED69E8155E47ED1237A25128964194894B9B9B92000D28549D8AF8364A7
            1A085003C2BAF9BAE891C964C2A3BDFF014CFDD626C282C2710000000049454E
            44AE426082}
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
            72650041646F62652046697265776F726B732043533571B5E336000003604944
            4154384F6D934B48626114C76FE4A68510130433CC76762DA24DE03A26484BAE
            496120F6B0A0075959646F2223352A24948A829C4D0B938A9E8B90A21721E158
            51839934E9158ACA222A64A0FF703E984B33CDE27FEFF9CE3DE777CEF9BEFB71
            00B8FF2991484863B1181F8D465B488220F0822048FF8DFBA3778E7038FC3118
            0C5AC2E1F08F4824F22C080262B118044120FB472C16B3DCDFDF7FFC37EFAF85
            CFE7E37D3E5FFCE4E40457575778787860BABDBD65EB482482F3F3738442A178
            2814E2FF0BF27ABDBCD7EBC5F1F1319E9E9EF0FAFA8A442281C7C747DCDDDD89
            A0603088402000BFDF4F1261ECB1B4B4F4696E6EEE796767073737372C99202F
            2F2F22E8FAFA1A171717383D3DC5C1C101B6B7B7B1B5B5F5BCB7B7F74904B95C
            2E87DBED068D44C1549D9209428AC7E3CC170E8771787888DDDD5DACAFAF6375
            75156B6B6B0E0672381CE94EA7F3E7C4C404FB78747484B3B3335C5E5ED25EB0
            3D8946A3CC479D6C6E6E32C0FCFC3CA8B8DBEDFEE9F178D239ABD55A62B3D97E
            592C16D86C36783C1ED6F6E2E2224BD8DFDF67FB41908D8D0D2C2C2CC0E57261
            727212535353A45FD3D3D3255C47474767777737AC562B7A7B7BD1D3D3838181
            01381C0ECCCCCC30E0F2F232565656303B3BCB2076BB1D43434318191961B6DD
            6EEFE40C0683B1B1B111D4D1F0F030DADBDB61341AD1D5D5C5D64EA713636363
            181F1FC7E8E828FAFBFB4185A9685F5F1F93D96C36727ABDFE6B6565E5132577
            7676A2B6B616353535EC6D3018D0D2D282D6D656B4B5B5319BE29A9B9B45BFC9
            647A32994C5F399EE7251A8DE67B696929AAAAAAA0D56AA1D3E9505656C65451
            512142A97382343434301FA9AEAECE5F5E5E2E61C7AF542A6B944A25542A1553
            616121D46A358A8B8B19A8BEBE9E75425D9008485D53719D4E572DFE4732994C
            2297CBFD72B91C0A8582293F3F1F45454522E8CF782693094D4D4DD0EBF554CC
            9F959525F9EB8A28148ACF0A8522F416A4D168D8B8340E6D2E9DA6D96C66A3A9
            54AA904C26FBFCEEAE91727373D3F3F2F2960854505080929212545757B32E08
            323838C84654A9544B191919E96F734523252585E3384EC2715C4A767676614E
            4ECE37B95C1E50ABD511AD561BD1E974019EE7BF65666616520CC5262525BD07
            91D2D2D2184CFCC8711F525353BF2427277F21FB8D5F22954A93DEE6FE0689EB
            4C83969F491C0000000049454E44AE426082}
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
          'C'#211'DIGO DE BARRAS'
          'REFER'#202'NCIA')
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
        object cxgrdbclmnPRD_PRECO_VENDA_SHOPPING1: TcxGridDBColumn
          Caption = 'Pre'#231'o a Prazo'
          DataBinding.FieldName = 'PRD_PRECO_VENDA_SHOPPING'
          Width = 76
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
        object cxgrdbclmnPRD_CUSTO1: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_CUSTO1'
          Visible = False
          Width = 70
        end
        object cxgrdbclmnPRD_CUSTO2: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_CUSTO2'
          Visible = False
          Width = 70
        end
        object cxgrdbclmnPRD_FORNECEDOR: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_FORNECEDOR'
          Visible = False
        end
        object cxgrdbclmnFOR_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_RSOCIAL_NOME'
          Visible = False
          Width = 329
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
