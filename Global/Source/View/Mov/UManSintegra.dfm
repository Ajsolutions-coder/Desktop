inherited FrmManSintegra: TFrmManSintegra
  Caption = 'Manuten'#231#227'o de Sintegra'
  ClientHeight = 528
  ClientWidth = 1046
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1062
  ExplicitHeight = 567
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 468
    Width = 1046
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 468
    ExplicitWidth = 1046
    object lbl11: TLabel [0]
      AlignWithMargins = True
      Left = 5
      Top = 5
      Width = 683
      Height = 50
      Align = alLeft
      AutoSize = False
      Caption = 
        'Observa'#231#227'o: O filtro realizado no Registro 61 (referente a NFC-e' +
        ') '#233' pela Data de Emiss'#227'o.'
      Layout = tlCenter
      ExplicitLeft = 2
      ExplicitTop = 2
      ExplicitHeight = 42
    end
    inherited btnCancelar: TcxButton
      Left = 741
      LookAndFeel.SkinName = ''
      ExplicitLeft = 741
    end
    inherited btnConfirmar: TcxButton
      Left = 842
      LookAndFeel.SkinName = ''
      ExplicitLeft = 842
    end
    inherited btnFechar: TcxButton
      Left = 943
      LookAndFeel.SkinName = ''
      ExplicitLeft = 943
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 1046
    Height = 468
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1046
    ExplicitHeight = 468
    inherited pgcManutencao: TPageControl
      Width = 1042
      Height = 464
      ExplicitWidth = 1042
      ExplicitHeight = 464
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1034
        ExplicitHeight = 436
        inherited pnlDadosPrincipais: TPanel
          Width = 1034
          Height = 436
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 1034
          ExplicitHeight = 436
          object pnlInformacoes: TPanel
            Left = 5
            Top = 2
            Width = 1024
            Height = 100
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            object lbl5: TLabel
              Left = 210
              Top = 11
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
            object lbl6: TLabel
              Left = 10
              Top = 11
              Width = 19
              Height = 13
              Caption = 'M'#234's'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 135
              Top = 11
              Width = 19
              Height = 13
              Caption = 'Ano'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl8: TLabel
              Left = 324
              Top = 11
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
            object lbl9: TLabel
              Left = 209
              Top = 53
              Width = 124
              Height = 13
              Caption = 'Caminho Arquivo Sintegra'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 95
              Top = 54
              Width = 76
              Height = 13
              Caption = 'Data Invent'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 10
              Top = 53
              Width = 50
              Height = 13
              Caption = 'Invent'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object imgSped: TImage
              AlignWithMargins = True
              Left = 848
              Top = 3
              Width = 173
              Height = 94
              Align = alRight
              IncrementalDisplay = True
              Picture.Data = {
                0A544A504547496D616765001D0000FFD8FFE000104A46494600010100000100
                010000FFDB008400090607121210151012121215111616181716171817161717
                17181A1718181B1515181A1D29201A1A251B171721312127292D302E2E181F33
                38332C37282D2E2B010A0A0A0E0D0E1B10101B2F2520262F2D2D2D2D2D2D2D2D
                2D2D2F2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D
                2D2D2D2D2D2D2D2D2DFFC000110800E100E103011100021101031101FFC4001C
                0001000203010101000000000000000000000506030407010208FFC4004C1000
                0103020402050805060C06030000000100020304110506213112411351617181
                07142223324291A1527273B1D134536292C1D215333543828493A2B2B3E1F016
                2494A3C3F1256364FFC4001A0101000301010100000000000000000000000304
                05020106FFC40035110100020103030203060503050000000000010203041112
                05213113413251611422337181A1235291B1F043448215343542C1FFDA000C03
                010002110311003F00EE28080808080808080808080808080808080808080808
                0808080808080808080808080808080808080808080808080808080808080808
                0808080808080808080808080808080808080808080808080808080808080808
                0808080808080808080808080808083154D4B23617C8F6B183773886B47793A2
                0A0E39E5830F8096C3D254BF6F562CCBFD77581F0BAF26623CBD8899403BCA6E
                2D31BD361D0C6DEB98BDFA7C63FDAAB64D661A7994B5C17B3661CE58EDC17438
                6DB9802707BAFD21B7C0AAF3D530EE92349759708CF2E710DABA5309FA71BFA6
                8FC740F1FAA7BD494EA182F3B6EE2DA7BD5718656BDA1CD20B48B8235042BB13
                131BC2098D9F6BD0404040404040404040404040404040404040404041CDB3B7
                959829498291A2A6A76241F54C3D448D5EEFD16F890BC99D9EC46EE7B2E19886
                26F136213BC477BB63DADF523F659DE6EE597A9EA54C7DABDE7F65BC5A699EF2
                B26178153D38F5718E2FA47577C4EDE0B172EAF2E49EF2B94C55AC76492AC944
                041BF8562B240EBB4DDBCDA763F81ED5734BACC9827CF6F921CB82B93F35FA86
                B1B3462461D0FC41E60F6AFA7C39AB9A917AF8655E934B6D2D852B9101010101
                0101010101010101010101010106B6235F153C4E9A67B638982EE738D801F8F6
                20E179B73FD5E2B21A3A16BE2A5F78FB2F91BB7148EF719FA2353CFA8439B353
                1577B24A639B4B672EE55869407101F37D22346F63072EFDD7CEEAB5F7CDDA3B
                43471E08A77958E285CEF65AE777027EE54EB86F6F694B36AD7CCB3FF06CDBF4
                527EA9527D972FB565CFAD4F9B5E48DCDD1CD20F6823EF515A96AF98D9DC5A27
                C3E170E840413D946B8B26E8C9F464FF0010D8FECF82D5E959F8E4E13E255355
                8F7AF2F92EEBE8D9A2020202020202020202020202020202020D0C7719868E07
                D4D43C32360D4F327935A39B89D0041C171BC4AB71D9B8EC61A163888DA7D916
                DC9FCE4BF26EDDA6A6AB554C15DEDFD1362C5379ECBC655CA5C318642CE18FDE
                7BBDE3D67992B1630EA3596E53DA17672530C6DEEBBE1F97218F5238DDD6EDBC
                06CB57074EC548EFDE54EFA8BD930C6002C0003B15E8A563C42199DDED974F1F
                1340D70B39A08EA22EB8B63ADBCC3D8998F0ABE61CBB663A5A7612E68B98C1F6
                8730CBFBDD4363D8B3353D32968DE8B58B5531DACA851D5325609186ED3E1DE0
                83A820E963B2C1C98AD8ED35B342B68B46F0CCA374CD47270CAC77539A7E614B
                A7B71C959FAB8C91BD25D3D7D9B1440404040404040404040404040404041A78
                B62715340FA89DE19146DE2738FDC06E49D801B928392CF4B2E2F23710AF0F8A
                8013E6749B3E61F9C7DB60EE6798D069ABAB6A75118ABBFBFB7D52E3A739D97B
                C132E03C2F99AD6B4001913459AD68D8586C3B3E2A8E0D1CE4B7A99BF484D933
                C563851696B001602C06CB562B11DA153EAFA5D0202020F2C838C6648FCCB1B7
                443482B1A2503909750E23BCB4FC565F53D3C5F1F38F30B7A5C9B4EC935F36D2
                67A18F8A5637ADED1F30A6C15DF2D63EB08F2CED4974E5F64C61010101010101
                010101010101010101073F9D831278ADA907F832275E960235AA92F6150F69DD
                87DC69DC7A4742A3CB9631D66D2EAB5E53B42D18761CE73FCE2703A43ECB7946
                DE4076AAD870DAF6F572F9F68F924B64DA38D7C25C05750BD404040404041C6B
                CBBB832AF0F947B43A4F807C47FDF7A8B35626931F4778E76B44A417C6CB6612
                797CB1B299A57359142D748F738D9AD006E49EFF0092D1E978F9E6DFE5DD5B55
                6DB1ECB2E0F8ABA7679DB83990BF4A78C8B3DED3B4AE6F22FDC3793753A9207D
                25AD15F2CD88DD38174F1EA02020202020202020202020202020A856E38C64D2
                4D37A30D3C4F78079708BDEDF488D2DDB65954CFEAEAF8CF885A9A71C3BC7BA7
                32DD71A8A382A1D60E96264840D817343AC3E2B52156526BD04041F2EBF2411B
                5D8B741ACD1BFA3FCE460C8D1F59ADF49BDF623B5733311E5EB3E1D8A413B78E
                196391BD6C7075BBEDB2F62627C13131E5B975EBC70BF2D751D362D4B4C35E8D
                8DBF7C925CFF0075AD50E6B71C733F4498E37B6CB02F8E9F2D8F0836462B2B8C
                5293E614DC2E998369E6F69911FA40684F56BD6B73456A69B17A97F33E14B3C5
                B2DB8C3ACE0B1BE43E7328B122D1339319D63B4F5F52BDA58BE4FE35FDFC47CA
                15B2ED5FB95FD530AEA110101010101010101010101010106A62B5A2189D21E4
                341D6E3B050EA33462C7379778E937B44392669A674F4B336E4BDCD2EEF703C5
                63DE42F99D2E798D445EDEF3DDA9929FC3DA174F2458809B07A6B6F1B4C2EEC3
                192D1FDDE13E2BEAE19331B2E4BD78202020F085E4C0AA665C9F14D79A260654
                0E6D2632EEC0F6D9CD3DB7EFEB1572E09F8B1CED2969936F8BBA9F0E215ECBB6
                1AF98169E17473B19296387BAE2E01F7EF7159F6EA1970DB8E5AFEAB31A7A5E3
                7AABD160153257F9F554CC91F7B9B3786E43785B61B003451EA7A9532639AD63
                6778F4DC6DBAD0563C7D16DBB94B02639FC0D6DA2692F79E6E24DFD23CC93BAD
                2D1E2B6AB2EF6F11FE6CAD9EF18EBB479974702DA0D97D2C46DD998F50101010
                101010101010101010101052336625D24BD134FA11FCDDCFE1B7C57CE754D4FA
                96F4E3C47F7696971F1AF2F7940ACADD6FE8C591EAC61F5CF81DA52563B89879
                4751B709EA0F16B768017D374FD5C64A71B798666A71719DE1D642D2557A8080
                8083C28289E52B08731871281B79611EBD83F9E846FF00D360B907AAE155D4E9
                AB9ABB4F94B8B24D25014752C9636CAC37638020F615F29931CE3B4D65AD5B6F
                1BB3B5A49000B93A00B9AD6666221ECCED0E8B8261E208433DE3AB8F5B8FE1B7
                82FAED2608C38A2BEFEFF9B1F2E4E76DDBEACA31010101010101010101010101
                01045662C4FA08B4FE31DA37B3ADDE1F82A7ADD4FA18F78F33E1360C5EA59CF8
                3C1245EE46FD9DEBE56627CCB5A3E8D1C67168E9A3E964BDAE1A0017249FFD29
                74FA7B67B71AB8C992291BCA3D99829A78C87B2511386EF89E187B43C0B78DD5
                CFB0EA314F2A22F5F1DBB4AFF9373435EC6C32CAD900D239810788726C96D9FF
                00A5CFB0EFABA7D672FBB9236953CB876EF5F0BA02AFC2BBD5E8202020F99181
                C0B480411623AC1DC20E0D965869AAAAF0D274825718EFF409D07C0B4F8AC1EA
                D86378BC3434979DB8BA3E50C3F8E433387A2CDBB5DFE83EF0B8E95A6E57F567
                DBC3DD5E4DA38C7BAE8BE859C2020202020202020202020202020F89A56B1A5E
                E36681727B1736B4563797B11BCED0E619FF001974501AB78F5929E8E922E6E7
                1D9C47D11B9EB361CD647D9EDA9BFAD93E1F68FA2DFA918E3853CFBA3F06A230
                C2D638F13ED77B8EEE79D5C4F8AC7D4E48C992663C7B2F52BC63EAA9794C90B9
                D040DDDC49B76921A3EF2B57A453B5ACA9ABB7887E81C2281B053454ED1E8C71
                B1807D5681FB16E2834B11CAB47312E7C0C0F3EFB3D5BFF599627C5476C75B79
                8751698F0C34584D4D31B4553D343F9A9C7A43EA4CC1A01D4E69EF095C7C7C13
                6DFCA7219491AB4B4F51B7DE342A4872CA808083C41CDEB72C5AB710C45C3571
                8A38BC18CE91DE26C3FA2567F52AF2C0B1A6B6D785DF2FD318E06B5C2C77B73D
                7AFB79F66DC94BA2C538F0C565C66B45AF3309256D1080808080808080808080
                8080808347136348E294FA967A44589E2236040D48BECD1B9B78C77C7CFB4F87
                513B7853712C1CB8BF12AC68F3877ABA688EA29A33F233385CB9C36B802F6B9A
                BD4327A78276F7EC974F5E578452F956B29B9A62BE2941C5EC99621FF79BF8AF
                A0E91F05BF350D5F987E865B0A2F501010101010639A56B5A5CE20346A49E4B8
                BDE291BCBD88DFB2AF8B63914719ACA8B8A6610218C0BBE790E8DE16FBC49D87
                8AA98B7CF3CEDF0FB7D7EA96D1C2368F3EE95CB3E746132D5D9B34AE2F110B11
                030801B0F17BCE005DCEE6E73ADA595E42974040404040404040404040404040
                41E39A0EE3B505573C4BFC533EB3BEE03F6AC4EB379DAB55ED147799555612FA
                AF9FA95C61654B3DB81E1FE1706FE0402B57A5668A64E33EEADA9A6F5DE1DCB0
                BAE6CF0473B082C918D7B4F63803FB57D132DB6BD0404041E20D7ADAC644D2F7
                B801F33D80732A1CD9A98ABCAD2EA949BCED0A2E66CD31471F9CD538B2981F57
                10FE32770F740EAEB3B059D4E7ACB7298DA91FBACCC4618DA3BCFF0067DE4DC1
                AA2B266E2D88B381C07FC9D2FBB4EC3FCE107F9C23AC5C766CDD688DBB2ABA02
                F5E0808080808080808080808080808080829F9E1BEB233CB84FDFFEAB07AC47
                DEAB4345E2CAD2C55D78F6020822E08B10798EA2BDACCC4EF1E5E4C44F694A64
                4ADF346F9A3DDFF2F726124EB15CDCC4EFD1B9B83CAF6EA5F41A4EA55B4456FE
                7E6CECDA698EF57406B811706E16AC5A27C2A6CF6EBA041E3DC00B9360B99B44
                7936DD0589E668D976C7EB1FD9EC8F1E7E0B3753D4A98FB57BCACE3D35ADE7C3
                97E72CF422710E2259FE8DECC67D6B6DDDB9EC5530E0CBAAB73CB3D93DAF4C51
                B57CA57206469AA656E298ADDCFD0C103858340D5AE7B36681C99E275D16ED69
                158DA3C285AD333BBAD2E9E080808080808080808080808080808080820338D2
                71C2241BC66E7EA9D0FCECB33AA619C98B947985AD2DF8DF6F9A92BE69A62020
                DAA4C4258BD87B80EAE5F03A2B18F55971FC328ED8696F30928F34CE37E03DE3
                F02AE57AAE58413A4A3C9334541DB81BDCDFC4AF2DD5734FC9EC69288CACC424
                935924246FA9B01E1B2A97CF972CED33BA6AE2A53D943C7F36B9EF14B440C92B
                CF0873417124FBB101B9ED5A7A3E9BFF00BE5FE8AD9753ED55DFC9C792D14E5B
                595E0495370E6464F13623BF138FBF25F9EC395CEAB6EB5888ECA1369997525D
                3C1010101010101010101010101010101010107CBD808208B822C47583C97931
                131B48A163D833A075C5CC44E87ABF45CBE635DA2B61B72AFC3FD9A9833C5E36
                9F28959EB220202087C673253D368F7F13FE8375778F21E2AE60D165CBEDB422
                BE7AD7DF740D061B89636EB44CE868EFABDD711FC7794F60D3AEDBADED368A98
                7C779F9B3F2679BBB164BC894986B6F1B78E722CE99E0719EB6B7E837B078DD5
                E4132B4A3C10101010101010101010101010101010101010107CC8C0E05AE008
                3B83A83DEBC9AC5A36922765471DCA926AFA52C3FF00D4F25A3FA2F00DBB883D
                E165E6E958ED3BD7B2DD35568ED2A6D73ABA1243F0CAA36E71F04AD3DC5A49F8
                85527A45FF009937DB2A8D7621893F48709AABF5BDA5A3C6E00F9A929D23F9A5
                CCEB3E50CB1649C76B3499F15244771C5E97C23249F17057F1683163F6416D45
                ACB665AF243414C43E7E2AA946BEB2C2307B221A3BFA45CAE44442099DDD058C
                000680001A0034007500BD78FA40404040404040404040404040404040404040
                40404040404040404040404040404040404040404040404040414DC7B32C9C46
                3A70E201B0E01C4F79FD1ECFC162E7D665C997D2C3FD5771E1AD69CEEACD5E62
                AEA7F593D3D6C515F590D9ED1DAE0D27847785E4E975748E5177B1930CCEDB2E
                F9631E33FA0FB175B89AE1EF0FC54FA0D6DB2CCE3C9E611EA304523957C34B35
                63534750218DDC204424245AE49739B6D797A3F35CF53D464C5C784ECF74B8EB
                7DF74AE2D893E1A07540B1788DA75EB3617F9DD5E8BDBD0E5EFB21E31EA6DF54
                1E0D986412812BCB98ED0DEDA76E8B1749D47246488C93BC4AE65D3578FDDF2B
                AAFA26729980E3934D57673BD0E9256F08B5ACC73DA395FDD0563535396759E9
                EFDBBAEDB15630F2F746663CDF345572C3C33B5AC2037822739AE16078AFC3AE
                EA6D546AA6FF00C2F0E30FA5C7EF796BD0E6C9A5E2E192505B6B873384EBB684
                2CDCD9F578A76B596698F15FBC4359D9E26BDAF55FD8BBF755888D7CC6FBA3FE
                07BACF8E6353C6CA66025AE918E7B8DBD2D386C2D6D3DAD54FADCF97160ACEFF
                007BDD1E0A52F79F92B7519CE6638B0BAA491CDB1170F021B62AAE2B6BB2562D
                59EC96D182B3B4C31FFC7137FF00AFFB077EEA938EBFE6F37D3FC9D4691E7A26
                B9E75E005C4E9ADB5BAD8A6F148E7E76EEA53DE7B2A18E66A90BB8200EB5ECDE
                06973DE7B0720B232EB7366C9C307F55CAE1AD2BCB22BD57986BA00659E9ABA3
                886F21B3DA075B83492077A4E975758E517232619EDB2E395B3279C70B5C412E
                1763C6CE1F8A9B45AEB5EFE965F891E7C1158E55F0CD9BF149206462336323F8
                49E60069769F05635F96D8F0CCD676971A7A45AFB4AA3519A2ADAEB0656483E9
                47097B7BAE1BBACDC13ADCD5E55B76FD166F18693B4C308CF3331ED6CBE73117
                1B34CD096349EAB916525FEDD8E394CB9AFA169DA17DCBD8C79C3487001EDB5E
                DB1079857343ACFB45677F30873E1F4E7B784B92AFABA8588E6694CC7824E169
                2431BA6A073F1DD7CEEA75F97D59F4E7B43471E9E9C7EF795D70FA912C4D907B
                C3E7CFE6B770648C98E2F1EEA37AF1B4C3614AE04041F320B8206E420E4395F1
                975348209486D5C1EAE463F42F0340F6F5B5C2C410BE772D32E933FAB58ED2D2
                ADAB971F1995F23CCF0C8D2C958E687020FBC2C458FF00BB2BB8FAB639F8E36F
                DD05B4978EF1DDAB9432953D2BFA686A6799BC25AD63DCC735809E5C2C06E069
                A9E6ADE1C78267D4C686F6BEDC6C8ECE7F977F576FF98F59BD67C556745EE99C
                CFFC92FF00B267DED5A1FED7FE2AFF00EAFEAA1E29D2C6D154DD69E321B38E6D
                6BF412770235EF585A6D37AD8EFB7985FC99385A1D0F2962A258FA326EE68D0F
                D26F22B5BA6EA7D4A7A76F30A9A9C7C6DCA3C4AB1943F2B1F6D51FE64AA962FF
                00C87F54D7FF00B77465F40CF73BCD1FCA12FD9C3F7C8BE7BABFE2D7FCF76869
                3E197428BD91DC16FD7C4284F95273E7E5307D9C9F7B565757FC385BD1FC5290
                C2730C31C2C8DC1FC4D1636008DCF6AE34BD470E3C55A5B7ECF72E9AF6BCCC37
                1B9A60240F59A9B7B23F15623AA6099DBBA39D26487C672AD31C0183791E19E1
                62E3F216F152751C9C304EDEEE74F5DF246EF8C9B46D11196DE9B8917EA0390F
                150F4AC7118797BCBBD5DA66FB272A278DBA3DCD17E4E2351E2B46F9294F8A76
                578ACCF8851F06CAADA7AB0F8AB62F351239EC80305DBC449E06BF8F604E9A6C
                A94E2D3DB2FA9CBBA6E79229C663B247CA0ED4FF006AEFF03979D4FF00025EE9
                7F11972D62B0C70063DE03B889B58AADD3F57871E1E369DA526A30DED7DE21EE
                67C46967A59212E0FE36D80B1D0EE0EA34B15673F50C1C2622779474D3E4E5DE
                18721C170F946ADD180F236DEDF00A0E9582D5E592D1B6FE126AEF13B5613199
                AB3A2A7758FA4EF41BE3B9F85D5ED666F4B0CCFE8AF829CEF10A3E2F82FF00F1
                A6B40F5903C4CDFB266920F16711F059DA2D2F2D35A67CCEEB39B2ED96223D96
                4C915C1CC7457BFBEDEE3BFECF8AEBA4E5ED38A7CC7773ABAF78BC2D2B654C40
                4182BAAD90C4F9A436631A5CE3D400B92BC99DA377B11BAB3241438A1E09E99A
                E7345DAE36E303F41EDD47C552D3EB69A8B4D364D930DB1C459115BE4DE48C13
                455B2B2DB4738E963EE0ED1C3E6BBC9A1C37F6DBF2299EF57CE4AAC944AC0F6F
                03C9732468371704836ECB8BAC7D2EF8357E9D67B4ADE5DAF8B94B3E73FCBBFA
                B37FCC7A9FACF8AA3D17BA6733FF0024BFEC99F7B5687FB5FF008ABFFABFAB5B
                2853B648E78DED0E63DA1AE69D8B487020F82A3D1FC5FF0044FACF65570F6C98
                7561A3249E0F4E071FE72127D93D65BB151EB31CE9B2C66A787586D1929C2525
                939A454B38858992677EB17BBF6A874B7E7AD8B7CF7FECEF2D78E0E2E8EBE919
                AE779A3F9425FB387FF22F9FEAFF00895FCBFF00AD0D27C32E8517B23B82DEAF
                88509F2A567CFCA69FEA49F7B565757FC385BD1FC52C7479120A88DB33E7AB6B
                9E2E43262D68E5A0B69B29B45A7C7382B3358719B25A2F3B4B6E93C9E5347236
                4E9EB1DC2E0EE174E4B4DB5B385B50AD7D9B0FF2C22F56FF0037CF94BF462A79
                BDC654343BB03DAE6027B388B478A87A8639BE09DBDBBBBD3DB6BA4726D50309
                8AFE934936EC3CD57E959627170F7849ABA4C5B746E69CA95751526682AE3898
                58D6F03E13258B6FA83C62D7BED6E4ADE7D263CF3137438F35A91D90187D14D0
                D47433CAC95CD95803D8CE0047A26DC373B1246FC96167C54C7A9AD29F385FA5
                E6D8A66CB2F940F669FED4FF0081CB5BAA7E04A9E97F110F47939D54DE9856CF
                083A7031B111A73BB9A4DD57E9FA5C5930C5AD1BCEE9B519AD5BED0D0C7F2BD4
                D0B454B6A9D5100204AC918C0F6B5C40E36B9B61A13A8B29355D3F17A73358DA
                5C62D45B9775CB25541313A3E4C2387B8DCDBFDF5A749CD6BE39ACFB1ABA456D
                131EE89CED88032F0136644DB9EF3A9DBA85956EAB926F92B8AA97494DABCE50
                4CF283108BA0E36F07096EB1BCE8458DF4ED5D63C9ACA522B15ED0E6D5C369DE
                65E64FC4E2618CC2F2E8E3218EBDEF6B6C6FD9AAA74B5F4FA88BDE36F9A7B457
                263DA1D582FA8650808315553B6463A378BB1ED2D70EB0458841C8DF0D6E16EE
                8E58A6921669154C4D325D9C84AD6FA4D701A1D2C563E7E9F78BFA9867695DC7
                A8ACD78DDBF1F94673C7031CF73B6B361797FC00DD73CF5F3DB636D3C7758726
                E19317F9CCD1BA31AF035FA3C93BBDC3DDE7A1D54DA2D0CE3B7A993CB8CD9E2D
                1C6BE11B9F9EF656B1C20A891AE803418A192400891C48716836DC6EBDEA3A5C
                99E2387B1A6CB5A6FBAC39A207FF000548C0C7B9E226FA2D05CE362D24068D49
                D0E8ADFA53E8F0F7DB643CA39F2FAB4FC9E48E7C72C8639A305C1A04B1BA371B
                0B92038036D46BDEAAF4FD2E4C1CB9FBA5D4E48BEDB33E7DCBEEAAA70F86DE77
                01E9213D67DE8CF63869DF65773628C949ACA1A5E6B3BC2B9922A5F2D5B2F4D5
                5116B4B9C658648DA34B5B89C0026E564693A7E5C59E2F3E17336A2B6A6D0E94
                B7141CDF373DEDC4881054BC491C21AE644F7B2E0BC105CD1616B8BDF6593D43
                479335E26AB9A7CD5A56625D1982C00EC5AB58DA1527CA8DE51DEE64B4F208A7
                91BC3234F451BE4B1F448BF0836BEBF0543A869EF9E91144FA7C95A4EF280873
                54EC686B61C40346C0534DFBAA8D34BADA578D67B7E69E72E099DE63F67DFF00
                C6153F9AC47FE9A6FDD5DFA1AFFE6FDDE73D3FC9D0E7C39B554469EA012258B8
                5FC9C2E37EC70363D842D7C716E1117F3B7753B4C72DE1CD646D7618FE19A39A
                589BA47550B4BEEDE425636EE6BADBE962B2B374FC94BFA98276FA2DD33D66BC
                7237A0F28124DEAE2323DE74B320797DFB74D3BD79CF5F68E3B7EA71D3C77DC8
                696B23AD89934125A52D7B5CC6B9E1878AEE133C7A2D3A5F7B6AB8FF00A6648B
                56FBEF3BEF2EBED35989858BCA2B64E8E17B21965E194F108D85EE00B1C2F61C
                AEB4B5B86D97171AAB60BC56DBCA53278779A30B98F8CB893C2F696BC6B6F49A
                750744D0E1B61C514B7933DE2F7DE1F59BE073E86A18C697BCC66CD1A9711AD8
                0E6745632D79526211D6769DD5DC8788BB8677182A58D6303887C3231CE2013C
                2C0E1771B5F6ECEB59DA0D365C16B72F12B1A8C95BC46CC5931CEAAA874D2433
                B036EE3D2C4F8C39CED8378C0E2B6BF25C69F4793ED1EAE57593357D38AD57CE
                89BF447C02D75373ACF742EA7AC1551C32BE2999C3208A3748448CF65C5AD17D
                5A6D7FD159BD43496CF1BD3CACE9F2C527BAED96E77494B13DED7B5C5A34782D
                75B97134EA0DB9156F4F5BD71456FE61165989B4F14929D18808080808080808
                0808080808080808080808080808080808080808080808080808080808080808
                0808080808080808080808080808080808080808080808080808080808080808
                0808080808080808080808080808080808080808080808080808080808080808
                0808080808080808080808083FFFD9}
              Stretch = True
              ExplicitLeft = 656
              ExplicitTop = 4
              ExplicitHeight = 167
            end
            object lbl12: TLabel
              Left = 438
              Top = 11
              Width = 103
              Height = 13
              Caption = 'Finalidade do Arquivo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtSIN_DT_INICIO: TJvDBDateEdit
              Left = 210
              Top = 27
              Width = 108
              Height = 21
              DataField = 'SIN_DT_INICIO'
              DataSource = DMSintegra.dsTB_SINTEGRA
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 2
              DisabledTextColor = clWindowText
            end
            object dbcbbSIN_MES: TJvDBComboBox
              Left = 10
              Top = 27
              Width = 119
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'SIN_MES'
              DataSource = DMSintegra.dsTB_SINTEGRA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'JANEIRO'
                'FEVEREIRO'
                'MAR'#199'O'
                'ABRIL'
                'MAIO'
                'JUNHO'
                'JULHO'
                'AGOSTO'
                'SETEMBRO'
                'OUTUBRO'
                'NOVEMBRO'
                'DEZEMBRO')
              ParentFont = False
              TabOrder = 0
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '1'
                '2'
                '3'
                '4'
                '5'
                '6'
                '7'
                '8'
                '9'
                '10'
                '11'
                '12')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnExit = dbcbbSIN_MESExit
            end
            object dbedtSIN_ANO: TcxDBTextEdit
              Left = 135
              Top = 27
              DataBinding.DataField = 'SIN_ANO'
              DataBinding.DataSource = DMSintegra.dsTB_SINTEGRA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              OnExit = dbedtSIN_ANOExit
              Width = 69
            end
            object dbedtSIN_DT_FIM: TJvDBDateEdit
              Left = 324
              Top = 27
              Width = 108
              Height = 21
              DataField = 'SIN_DT_FIM'
              DataSource = DMSintegra.dsTB_SINTEGRA
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 3
              DisabledTextColor = clWindowText
            end
            object edtCaminhoSintegra: TcxTextEdit
              Left = 209
              Top = 69
              AutoSize = False
              ParentFont = False
              Properties.Alignment.Horz = taLeftJustify
              Properties.CharCase = ecUpperCase
              Properties.HideSelection = False
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 7
              Height = 21
              Width = 631
            end
            object dbcbbSIN_FINALIDADE: TJvDBComboBox
              Left = 438
              Top = 27
              Width = 402
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'SIN_FINALIDADE'
              DataSource = DMSintegra.dsTB_SINTEGRA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '1 - Normal.'
                
                  '2 - Retifica'#231#227'o total de arquivo: subtitui'#231#227'o total de informa'#231#245 +
                  'es prestadas pelo '
                'contribuinte referentes a este per'#237'odo.'
                
                  '3 - Retifica'#231#227'o aditiva de arquivo: acr'#233'scimo de informa'#231#245'es n'#227'o' +
                  ' inclu'#237'das em '
                'arquivos j'#225' apresentados.'
                
                  '5 - Desfazimento: arquivo de informa'#231#227'o referente a opera'#231#245'es/pr' +
                  'esta'#231#245'es n'#227'o '
                
                  'efetivadas. Neste caso, o arquivo dever'#225' conter, al'#233'm dos regist' +
                  'ro tipo 10 e '
                
                  'tipo 90, apenas os registros referentes as opera'#231#245'es/presta'#231#245'es ' +
                  'n'#227'o efetivadas.')
              ParentFont = False
              TabOrder = 4
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '1'
                '2'
                '3'
                '5')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtSIN_DATA_INVENTARIO: TJvDBDateEdit
              Left = 96
              Top = 69
              Width = 108
              Height = 21
              Alignment = taCenter
              DataField = 'SIN_DATA_INVENTARIO'
              DataSource = DMSintegra.dsTB_SINTEGRA
              CheckOnExit = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 6
              DisabledTextColor = clWindowText
            end
            object dbedtSIN_COD_INVENTARIO: TJvDBComboEdit
              Left = 10
              Top = 69
              Width = 80
              Height = 21
              DataField = 'SIN_COD_INVENTARIO'
              DataSource = DMSintegra.dsTB_SINTEGRA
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
              TabOrder = 5
              OnButtonClick = dbedtSIN_COD_INVENTARIOButtonClick
              OnExit = dbedtSIN_COD_INVENTARIOExit
            end
          end
          object pnlOpcoes: TPanel
            Left = 5
            Top = 102
            Width = 1024
            Height = 83
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 1
            object grpOpcao: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 151
              Height = 77
              Align = alLeft
              Caption = '| Op'#231#245'es de Gera'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object dbchkSIN_ENTRADA: TDBCheckBox
                Left = 10
                Top = 26
                Width = 120
                Height = 17
                Caption = 'NF-e/NFC-e'
                DataField = 'SIN_ENTRADA'
                DataSource = DMSintegra.dsTB_SINTEGRA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                ValueChecked = 'S'
                ValueUnchecked = 'N'
              end
              object dbchkSIN_CUPONS: TDBCheckBox
                Left = 11
                Top = 46
                Width = 93
                Height = 17
                Caption = 'Cupom Fiscal'
                DataField = 'SIN_CUPONS'
                DataSource = DMSintegra.dsTB_SINTEGRA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 2
                ValueChecked = 'S'
                ValueUnchecked = 'N'
              end
              object dbchkSIN_SAIDA: TDBCheckBox
                Left = 10
                Top = 87
                Width = 120
                Height = 17
                Caption = 'Notas de Sa'#237'da'
                DataField = 'SIN_SAIDA'
                DataSource = DMSintegra.dsTB_SINTEGRA
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                ValueChecked = 'S'
                ValueUnchecked = 'N'
                Visible = False
              end
            end
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 160
              Top = 3
              Width = 311
              Height = 77
              Align = alLeft
              Caption = '| Op'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object dbchkSIN_VALOR_OUTRAS: TDBCheckBox
                Left = 10
                Top = 18
                Width = 171
                Height = 17
                Caption = 'Gerar com Valor de Outras'
                DataField = 'SIN_VALOR_OUTRAS'
                DataSource = DMSintegra.dsTB_SINTEGRA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                ValueChecked = 'S'
                ValueUnchecked = 'N'
              end
              object dbchkSIN_CONVERTER_090: TDBCheckBox
                Left = 10
                Top = 36
                Width = 227
                Height = 17
                Caption = 'Converter CST para 060/090'
                DataField = 'SIN_CONVERTER_090'
                DataSource = DMSintegra.dsTB_SINTEGRA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                ValueChecked = 'S'
                ValueUnchecked = 'N'
              end
              object dbchkSIN_SOMAR_IPI: TDBCheckBox
                Left = 10
                Top = 54
                Width = 290
                Height = 17
                Caption = 'Somar IPI no Pre'#231'o Unit'#225'rio das NF-e Recebidas'
                DataField = 'SIN_SOMAR_IPI'
                DataSource = DMSintegra.dsTB_SINTEGRA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 2
                ValueChecked = 'S'
                ValueUnchecked = 'N'
              end
            end
            object btnGerarSintegra: TBitBtn
              Left = 846
              Top = 9
              Width = 173
              Height = 71
              Caption = 'Gerar Sintegra [F9]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                76060000424D7606000000000000360400002800000018000000180000000100
                08000000000040020000120B0000120B0000000100000000000000000000FFFF
                FF00FF00FF009E6F710065474800B7818300B6808200B37E8000B17D7F00A172
                74007E595A00E1D0CE00D1C1BF00E4D4D200C5B7B500B4817600AE7C7200986D
                6400B8857A00B2807600B7847A00765A540054403C00BA8E8500B5837800B482
                7700B2817600E3CFC900C0AFAA00CF9B8600CE9A8500FAF5F300C5876800CD93
                7700CB9A8200F9F5F300DCA88700FCF7F400FBF6F300916F5900E3B18E009675
                5E00795E4C00D3D0CE00F1E1D500604C3B00D5C7BC00FEF9F500FDF8F400FCF7
                F300EDBD9200ABA29A00ABA39C00FBF3EC0089817900FAEEE200FAEFE400FBF3
                EB0064615E00FEF9F400FDF8F300FFFEFD00D0BFAC00F4E2CE00F8E9D9008A82
                7900FAEFE300E8B27000E7B17000F2D9BA00EED7BB00E4CEB400DDC8AF00EBD8
                C100D4C3AE00EDDBC500D2C3B100BDB0A000F8E7D300F4E3CF00AA9F9200DCCF
                C0009E958A00F9EBDA00F8EAD900F7E9D900F8EADA00FAEFE200746F6900F9EF
                E300FBF4EC00ECA54A00F1D3AA00F3DAB800F3DAB900EDD6B700F5DFC200F4DE
                C100ECD7BB00E4CFB400F4DEC200EAD5BA00EDD8BD00EDDAC100F5E2C900D0C0
                AB00F6E3CB00F5E2CA00F5E3CB00ECDBC400AA9F9000F7E7D200F5E5D000F2E2
                CE00BCB0A000F6E6D200F3E3CF00F8EAD800DDD1C200F9ECDB00F8EDDE00FDF9
                F400FAC57700F9C4770061533E00EECC9900EECC9A00F0D0A100F1D0A200F0D0
                A300F1D4A900F1D4AA00F1D4AB00F1D6B000F4DAB300D6BE9D00F5DBB400F1D6
                B100F1D7B100F0D6B100ECD2AE00F0D8B600CFBA9D00F0D8B700EFD8B800F6E0
                C100F7E3C500DDCDB500D4C4AE00EAD9C100D1C4B200FEF3E300736F6900FFF7
                EB00FDF6EC00ADA8A10074726F00F3D19900EECC9700F1CF9A00EFCD99006C5D
                4500F5D5A300F3D3A200F6D9AC00F3D7AB00F0D4A900EACFA500F8DDB400F6DF
                BC00F0DAB700FEEED400E5D8C300DFD2BE00FDEFD900FCEED800F8EBD600F6E9
                D400E1DACF00F5D49A00F3D19800F0CF9700F0CF9800F3D29B00CBB99B00BFB5
                A300C6BCA900FFFEFC00FFFCF400AEACA600A2A19E00FFFEF900FFFFFD007575
                7400737372000077FF000177FD000476F800077AFD00D1D1D100AFAFAF00A8A8
                A800747474000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000020202020202
                020202020205050505050505050505050505020202020202020202020205AB92
                A988A5A39FB5B6B6B305020202020202020202020206AF6B615E8982807D9E9E
                9D0502020202020202020202021078716D66908984817E9E9D05020202020202
                020202020211B2519694638D89837FA0B405020202020202020202020215BD34
                52503E65458B5C7FB705020202020202020202C3C316C1C3C3417293658F85A6
                A205020202020202020202C3C3C3C3C3C358524D69478F8AA405050505050608
                030A04C3C3C3C3C3C33A98366E4A465DA80505AB92A986A7C3C3C3C3C3C3C3C3
                C3C3C3C3524C6791AA0505AE6A605E8CC3C3C3C3C527C7C6C3C3C3C33376B1AC
                BA050F974E6C645F87C3C3C3A129C7C7C3C3C39C9B2E191412050F99536F6862
                8EC3C3C37C2AC9C9C3C3C3C2BE1C13445B2017BC3856734BC3C3C3C3C42DCAC4
                C3C3C3C3C80E1A7B210217C05A425474C3C3C3C3C3C3C3C3C3C3C3C32B0C181E
                020222012F3557404F9548C3C3C3C3C3C324242424241202020222013D303559
                557049C3C3C3C3C3C30202020202020202022401013D3B3957753FC3C3B809C3
                C3020202020202020202240101013D79393777B0ADB907020202020202020202
                020228010101013D3C9A2C141414060202020202020202020202280101010101
                BBBF1B12435B20020202020202020202020232010101010101010D127A210202
                0202020202020202020232253126261F23230B121D0202020202020202020202
                0202322424242424242424120202020202020202020202020202}
              ParentFont = False
              TabOrder = 0
              OnClick = btnGerarSintegraClick
            end
            object grpGerado: TGroupBox
              AlignWithMargins = True
              Left = 477
              Top = 3
              Width = 363
              Height = 77
              Align = alLeft
              Caption = '| Informa'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object lbl10: TLabel
                Left = 10
                Top = 25
                Width = 66
                Height = 13
                Caption = 'Data Gera'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl1: TLabel
                Left = 171
                Top = 25
                Width = 66
                Height = 13
                Caption = 'Nome Usu'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 124
                Top = 25
                Width = 36
                Height = 13
                Caption = 'Usu'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtSIN_DT_GERACAO: TJvDBDateEdit
                Left = 10
                Top = 41
                Width = 108
                Height = 21
                DataField = 'SIN_DT_GERACAO'
                DataSource = DMSintegra.dsTB_SINTEGRA
                CheckOnExit = True
                DefaultToday = True
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
                DisabledTextColor = clWindowText
              end
              object dbedtSIN_USUARIO: TcxDBTextEdit
                Left = 124
                Top = 41
                DataBinding.DataField = 'SIN_USUARIO'
                DataBinding.DataSource = DMSintegra.dsTB_SINTEGRA
                Enabled = False
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 41
              end
              object edtNomeUsuario: TcxTextEdit
                Left = 171
                Top = 41
                AutoSize = False
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taLeftJustify
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.TextStyle = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                StyleDisabled.TextStyle = []
                TabOrder = 2
                Height = 21
                Width = 182
              end
            end
          end
          object pnlArquivo: TPanel
            Left = 5
            Top = 185
            Width = 1024
            Height = 246
            Align = alClient
            BevelOuter = bvNone
            Caption = 'pnlArquivo'
            TabOrder = 2
            object grpAquivo: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 1018
              Height = 240
              Align = alClient
              Caption = '| Arquivo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              object mmoArquivo: TcxMemo
                Left = 5
                Top = 18
                Align = alClient
                Lines.Strings = (
                  '')
                ParentFont = False
                Properties.ScrollBars = ssBoth
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Height = 217
                Width = 1008
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 272
    Top = 506
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 80
    Top = 506
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 176
    Top = 506
    PixelsPerInch = 96
  end
end
