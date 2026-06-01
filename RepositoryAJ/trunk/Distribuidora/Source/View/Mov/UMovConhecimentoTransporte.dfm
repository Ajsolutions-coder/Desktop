inherited FrmMovConhecimentoTransporte: TFrmMovConhecimentoTransporte
  Caption = 'Sistema de Gest'#227'o - Documentos Fiscais'
  ClientWidth = 1184
  OnClose = FormClose
  ExplicitWidth = 1200
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1184
    ExplicitWidth = 1184
    ExplicitHeight = 464
    inherited pnlControles: TPanel
      Width = 1174
      ExplicitTop = 399
      ExplicitWidth = 1174
      inherited btnFiltrar: TBitBtn
        Width = 105
        DoubleBuffered = True
        OnClick = btnFiltrarClick
        ExplicitWidth = 105
      end
      inherited btnVisualizar: TBitBtn
        Left = 113
        Width = 105
        DoubleBuffered = True
        ExplicitLeft = 113
        ExplicitWidth = 105
      end
      inherited btnIncluir: TBitBtn
        Left = 219
        Width = 105
        DoubleBuffered = True
        ExplicitLeft = 219
        ExplicitWidth = 105
      end
      inherited btnAlterar: TBitBtn
        Left = 325
        Width = 105
        DoubleBuffered = True
        ExplicitLeft = 325
        ExplicitWidth = 105
      end
      inherited btnExcluir: TBitBtn
        Left = 431
        Width = 105
        DoubleBuffered = True
        ExplicitLeft = 431
        ExplicitWidth = 105
      end
      inherited btnCancelar: TBitBtn
        Left = 1083
        Top = 6
        Width = 105
        DoubleBuffered = True
        Enabled = False
        TabOrder = 10
        Visible = False
        ExplicitLeft = 1083
        ExplicitTop = 6
        ExplicitWidth = 105
      end
      inherited btnImprimir: TBitBtn
        Left = 747
        Width = 105
        DoubleBuffered = True
        TabOrder = 9
        ExplicitLeft = 747
        ExplicitWidth = 105
      end
      inherited btnSair: TBitBtn
        Left = 954
        Width = 105
        DoubleBuffered = True
        ExplicitLeft = 954
        ExplicitWidth = 105
      end
      inherited btnOpcoes: TcxButton
        Left = 853
        ExplicitLeft = 853
      end
      object btnImportar: TBitBtn
        Left = 538
        Top = 5
        Width = 105
        Height = 50
        Caption = 'Import. NFe [F7]'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        Glyph.Data = {
          B60D0000424DB60D000000000000360000002800000030000000180000000100
          180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8E5D
          598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E
          5D59FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FF9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F
          9F9F9F9F9F9F9F9E9E9EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FF93635BFFE9CEFFE1BDFFDDB5FFD9ACFFD5A5
          FFD39DFFCF98FFCB91FFCA8EFFC78780504BFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1E2E2E2DDDDDDDB
          DBDBD9D9D9D6D6D6D4D4D4D2D2D2D1D1D1CFCFCFCDCDCD969696FF00FFFF00FF
          FF00FFFF00FFFF00FF484A4B484A4B484A4B484A4BFF00FFFF00FFFF00FF9363
          5BFFEFDCFFE7CBFFE3C2FFE0BBFFDCB2FFD8ABFFD4A1FFD09CFFCE95FFCA8E80
          504BFF00FFFF00FFFF00FFFF00FFFF00FF979797979797979797979797FF00FF
          FF00FFFF00FFA1A1A1E6E6E6E2E2E2DFDFDFDDDDDDDBDBDBD8D8D8D6D6D6D4D4
          D4D1D1D1D0D0D0969696FF00FFFF00FFFF00FFFF00FF484A4B5555587D797E4C
          4E4F818281484A4B484A4B484A4B97665DFFF4E9FFEED9FFE9D0FFE6C7FFE2BF
          FFDDB6FFDAB0FFD7A6FFD39FFFCF9880504BFF00FFFF00FFFF00FFFF00FF9797
          97A0A0A0B9B9B99A9A9ABCBCBC979797979797979797A3A3A3E9E9E9E5E5E5E3
          E3E3E0E0E0DEDEDEDBDBDBD9D9D9D7D7D7D5D5D5D3D3D3969696FF00FFFF00FF
          FF00FF484A4B6B696C5757598382844C4E4F9283908B788A868381797A759D6A
          5FFFFAF3FFF3E5FFF0DEFFEBD5FFE9CCFFE5C5FFE0BBFFDDB5FFD8ABFFD5A580
          504BFF00FFFF00FFFF00FF979797ADADADA1A1A1BDBDBD9A9A9AC2C2C2BCBCBC
          BDBDBDB6B6B6A5A5A5EBEBEBE9E9E9E7E7E7E4E4E4E2E2E2E0E0E0DDDDDDDBDB
          DBD9D9D9D6D6D6969696FF00FFFF00FF484A4B8B888CA4A0A44F50528E898F4C
          4E4F58905A418946606B76686C81A77462FFFEFCFFF8F0FFF6E9FFF2E1FFEEDA
          FFEAD1FFE7CBFFE3C2FFDEB8FFDAB080504BFF00FFFF00FF979797C2C2C2D0D0
          D09C9C9CC2C2C29A9A9AB3B3B3A8A8A8AEAEAEB3B3B3A7A7A7EBEBEBEBEBEBE9
          E9E9E8E8E8E6E6E6E3E3E3E1E1E1DFDFDFDCDCDCDADADA969696FF00FF484A4B
          8F8B90D1CAD1928F93505253938E954C4E4F45964914961C4663665D5086A774
          62FFFFFFFFFDF9FFFAF3FFF8EFFFF4E7FFF0DEFFEED7FFE9CEFFE5C6FFE1BD80
          504BFF00FF979797C4C4C4E9E9E9C5C5C59C9C9CC6C6C69A9A9AAEAEAE9A9A9A
          9F9F9FADADADABABABEBEBEBEBEBEBEBEBEBEBEBEBE9E9E9E7E7E7E4E4E4E2E2
          E2E0E0E0DDDDDD969696484A4B8F8B90D1CAD1BDB7BD928F935153549692974C
          4D4E8C838B5873722651790F42871E4F8B2762A74A7AB097B3D1FBFAF6FFFAF3
          FFF6EBFFF3E3FFEFDCFFEBD3FFE7CB80504B979797C4C4C4E9E9E9DDDDDDC6C6
          C69D9D9DC8C8C89A9A9AC0C0C0AAAAAA9999999393939B9B9BA8A8A8B8B8B8DA
          DADAEBEBEBEBEBEBEAEAEAE8E8E8E6E6E6E4E4E4E2E2E2969696484A4BD5CFD5
          BDB7BDBDB7BD929193073A80204E864B4D4E35588007418C0F5EBB187EE51E89
          F21985F31276E60956B53A6CA5E1E9EEFFFBF5FFF8EFFFF4E7FFF2E1FFEED980
          504B979797EBEBEBDDDDDDDEDEDEC6C6C68C8C8C9A9A9A999999A1A1A1909090
          A2A2A2B2B2B2B8B8B8B7B7B7AFAFAF9D9D9DAFAFAFE3E3E3EBEBEBEBEBEBE9E9
          E9E7E7E7E5E5E5969696484A4BC9C2C9BDB7BDBDB7BD939096073B8203419A08
          3A7E094CA11679E12492FA2691F21974CE115FB7115FB70C60C50752B62860A0
          E5EDF3FFFDF9F7F0EBE2D9CFE2D9CF7B4D49979797E4E4E4DEDEDEDEDEDEC7C7
          C78D8D8D9191918C8C8C979797B0B0B0BEBEBEBDBDBDADADADA2A2A2A2A2A2A3
          A3A39C9C9CA6A6A6E5E5E5EBEBEBE8E8E8DBDBDBDADADA949494484A4BCEC7CC
          C0B8C0BDB7BD928F93073B820A6CE70962D1157DED2492FA2893EE0E509D2248
          7A88A7CAC4D4E588A7CA275EA30540914C79ADFFFFFFEAE9E6B4B3B2B6B1AB75
          4945979797E7E7E7DFDFDFDEDEDEC6C6C68D8D8DABABABA5A5A5B3B3B3BCBCBC
          BCBCBC999999989898D3D3D3EDEDEDD3D3D3A6A6A6909090B8B8B8EBEBEBE3E3
          E3C6C6C6C4C4C4909090484A4BD1CAD1C2BCC2C0B8C0918F93073B820A6CE70D
          75EF1881EF2691F20F56A42E517AD39A73FFFFFFFFFFFFFFFFFFF5F6F97398C1
          053A82FFFFFF9C6458A0675BA0675B955C4B979797E9E9E9E1E1E1DFDFDFC6C6
          C68C8C8CABABABAFAFAFB5B5B5BBBBBB9C9C9C9D9D9DBABABAEBEBEBEBEBEBEB
          EBEBEBEBEBCACACA8C8C8CEBEBEBA2A2A2A5A5A5A5A5A59C9C9C484A4BD5CFD5
          C5BFC5C2BCC2939096073B820A6CE70D72EB1985F31A78D406397F747679D89F
          75FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF97B3D1FFFFFFA0675BFEB04AE98B2DE9
          8B2D979797EBEBEBE2E2E2E1E1E1C7C7C78C8C8CABABABAEAEAEB6B6B6AFAFAF
          8B8B8BB5B5B5BDBDBDEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBDADADAEBEBEBA5A5
          A5B9B9B9AAAAAAA7A7A7484A4BD9D5D9CAC5CBC7C0C6969298073B820A6CE70A
          72F2147EF21E89F21466BB0B3E81AE8A79FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFA0675BE0A66FDA9863FF00FF979797EEEEEEE5E5E5E3E3E3C8C8
          C88C8C8CABABABAFAFAFB4B4B4B9B9B9A5A5A58E8E8EAEAEAEEBEBEBEBEBEBEB
          EBEBEBEBEBEBEBEBEBEBEBEBEBEBA5A5A5BEBEBEB8B8B8FF00FF484A4BE1DAE0
          CECBCDC7C0C6979699073B82034BB60752B60951AB0C4FA30C4C990B40844B62
          7DCF916DD1926DD1926DD1926DD1926DD1926DAE8A79A0675BD39A73FF00FFFF
          00FF979797F1F1F1E8E8E8E3E3E3C9C9C98C8C8C9999999C9C9C9A9A9A999999
          979797909090949494B8B8B8B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B8B8B8A5A5
          A5BCBCBCFF00FFFF00FF484A4BE6E2E6D4CFD3E1DAE09895980F3F7A194A891A
          3F6B48678A686C816C72777979798E8E8F838484484A4BFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797F6F6F6EBEBEBF1F1F1C9C9
          C98F8F8F9898988F8F8FACACACB2B2B2B2B2B2B7B7B7C4C4C4BDBDBD979797FF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF484A4BEEEBEE
          EBE9EBC6C5C7A09EA1555758A4A5A73B3D3E8283838989898E8E8F8989899393
          93828383484A4BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FF979797FAFAFAF8F8F8E5E5E5CECECEA0A0A0D2D2D28D8D8DBDBDBDC0C0C0
          C4C4C4C0C0C0C7C7C7BDBDBD979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FF484A4BEEEDEFB4B3B29C999CA09EA1525455EBEBED6F
          7373595B5A4B4C4C5758596C6C6D9291938E8E8F484A4BFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797FAFAFADADADACCCCCCCECE
          CE9E9E9EF9F9F9B2B2B2A3A3A3989898A1A1A1AFAFAFC6C6C6C4C4C4979797FF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF484A4BEEEBEE
          818182D5D1D4CFCFD060636470727278797B8A8E8CACABACA0A0A37475765758
          594F4F51484A4BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FF979797F9F9F9BCBCBCECECECEAEAEAA8A8A8B2B2B2B7B7B7C2C2C2D5D5D5
          D0D0D0B4B4B4A1A1A19C9C9C979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FF484A4BFBFBFCCECBCDFEFEFEE3E3E6BAB8BC98959888
          868978797B727373666968656869969899969899484A4BFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797FFFFFFE8E8E8FFFFFFF6F6
          F6DEDEDEC9C9C9C0C0C0B7B7B7B2B2B2ABABABABABABC9C9C9C9C9C9979797FF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF484A4BFFFFFF
          FBFBFCEEEEF1EEEEF1E7E6E9D9D5D9C4C0C4ACABAC969297888388968E928881
          83484A4BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FF979797FFFFFFFFFFFFFBFBFBFBFBFBF7F7F7EEEEEEE2E2E2D5D5D5C7C7C7
          BFBFBFC6C6C6BEBEBE979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FF484A4BFFFFFFFFFFFFF5F6F9F8F7FBEEEDEFE3E3E6D1
          CFD4C2BFC4C1BBC1A79FA5484A4B484A4BFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797FFFFFFFFFFFFFFFFFFFFFF
          FFFBFBFBF5F5F5EBEBEBE2E2E2E0E0E0D0D0D0979797979797FF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF484A4B
          484A4BFFFFFFFFFFFFFFFFFFF0EFF3E6E2E6CAC5CB484A4B484A4BFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FF979797979797FFFFFFFFFFFFFFFFFFFCFCFCF5F5F5E5E5E5979797
          979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4C4E4F484A4B484A4B484A4B48
          4A4B484A4BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9A9A9A9797
          97979797979797979797979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
        Layout = blGlyphTop
        NumGlyphs = 2
        ParentFont = False
        Spacing = 2
        TabOrder = 5
        OnClick = btnImportarClick
      end
      object btnCTE: TcxButton
        Left = 645
        Top = 5
        Width = 100
        Height = 50
        Caption = 'CT-e [F9]'
        DropDownMenu = pmCTe
        Kind = cxbkDropDownButton
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D460E00000000000036000000280000001E0000001E000000010020000000
          000000000000C40E0000C40E0000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000001D1B04471210022A000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000010101514901B9332E02760000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000231F02476156
          02CA766800FF685D02E21F1D0342000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000443B02817D6B00FF806F00FF7D70
          00FF6D5F03EF140F022F00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          02270A0E00600D10006B020502603D3D0FF56C5E03FF7B6900FF7A6500FF5C4E
          04BB000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000E1D059E203E00F01F5821FF1F6F
          41FF204A11DA14390CED263106FF574501FF7A6B00FF736703DA000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000102305A5214000C81741339C128494E707303A3A00000000090E
          01114A6302E7243D01FF453A00FF745F01FD2F27055A00000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000060B04412348
          01E40A0E0A220F7D8FED0622242B000000000000000028210843977F02F98486
          00FF2B4C00FF3F3800FF796802FF615809B01C1A09350606040A040403060000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000172E07B0131E0052093644730E5F
          669F00000000040402061211051C7F7406CE978100FF957600FF897C00FF2D4A
          00FF4C4800FF7E6900FF826B04FF6F5C05E86B6004DA0E0E031A000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000010101071E3E06CC0603000710606ABA0626293B000000002C29
          0642A29306F8A59400FFA59300FF9A8300FFA18900FF8F8A00FF274000FF5A49
          00FF8C7C00FF877700FF7B6400FF514203AD0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000407
          03251D3B04BA0000000013656EBE030B0B0E0000000050490573B09E00FFAF9C
          00FFAD9C00FFAA9600FF977A00FFA18100FF747A00FF2D3F00FF786500FF8F7F
          00FF867400FF7B6701FF23210544000000000000000000000000000000000000
          00000000000000000000000000000000000000000000040A0030193503A80202
          020213626AB0000000000000000040380A5CB39C02FFB09800FFA68D00FF9D85
          00FFA08900FFA18800FFA48800FF4B5F00FF474600FF897900FF8E7E00FF7F6A
          00FF4B3F04A30000000000000000000000000000000000000000000000000000
          0000000000000000000000000000040A002F1A3405A302020202146066AD0000
          000000000000857809B0B9A000FFB8A646FFC2BAAEFFC1BCADFFB2AD7DFF9D8F
          13FFA58E00FF8F8200FF314800FF716100FF918100FF867400FF6C5B05E20304
          0305000000000000000000000000000000000000000000000000000000000000
          000000000000050903251B3605A8000000000A5462A22B2A0E3BA29310D2C3AE
          04FFC9BA31FFE4E8F5FFD7D18DFFC1B043FFC6BB86FFC5C6CCFF9D9233FFA687
          00FF526100FF464600FF897600FF856F00FF7D6D08F10B0B0712000000000000
          0000000000000000000000000000000000000000000000000000000000000304
          020C1E3807AC0000000000465F8B7A7F32BBCDB321FFC8AF1FFFD4C672FFDEDF
          E1FFBDA800FFBCA600FFAB9000FFBDAF49FFAB9E42FFA58B00FF867B01FF3140
          00FF786200FF8E7E00FF877804F90C0B06130000000000000000000000000000
          000000000000000000000000000000000000000000000000000019320CA23735
          0E5638574795B4AF45FFCDB53CFFC8B235FFD0BF62FFE0E1E1FFCFC786FFD0C9
          84FFC9BF84FFBCAD74FFB6A868FF998119FFA48F00FF435A00FF625800FF9081
          00FF897901FF60570CB80F0E061C000000000000000000000000000000000000
          00001E1B072A23200A30000000000D0D090D56630CE590911FFFD2B633FFC9B5
          42FFC6B646FFC7B644FFC7B53EFFE2DFD2FFDAD7C6FFD5CA7EFFD6CF7FFFCFC8
          7CFFD7D9D8FFA49B68FFA48600FF606D00FF454600FF8D7D00FF8D7D00FF8170
          00FF5F510AC50000000000000000000000001211041B4D470E72A99807EFB7A4
          06FF56490B7C7C6C1D969D9312FF5E710FFFCFB639FFC4B74CFFC4B84FFFC5B8
          4FFFC3B13CFFCDBF6DFFD9D8CCFFBFAD2CFFBA9F00FFB7A200FFD4D4BFFFABA2
          77FFA07F00FF7A7900FF364000FF847000FF8C7A00FF837200FF735D01FF362F
          08720000000018170726887806D8A79001FFAC9300FFB39800FFBDA602FFC1A6
          10FFC2A41DFF485E02FFAF9F2EFFC4B03EFFC1AD3EFFBFAB3CFFC0AD3EFFBFA7
          2CFFD2C57CFFDBDAD3FFCDC0A5FFD8D2B8FFD4D5D8FFA08D23FFAC9500FF908D
          00FF314100FF765D00FF856A00FF7C6500FF755B00FF6E5901F8201B044A443B
          0F729C8603FEA99000FFAD9600FFB9A600FFBEAC00FFC4B104FFD5B935FF7776
          12FF6D7F1CFFD2BF4DFFBEAD33FFC1B141FFC6BA51FFC8B847FFC7B12FFFCAB7
          3AFFD3C965FFCBC067FFB29B1DFFA99100FFAD9900FF978E00FF324700FF7566
          00FF867000FF7D6700FF755C00FF705B02FE3D340D85151408218F8102E89C8F
          0FFFBAB36FFFCBC797FFD2CB8DFFC9B93AFFC9B220FFC5AF34FF435E02FFC4C4
          8DFFD8CF9FFFC7B954FFC5B646FFC7B542FFCAB439FFC7B11DFFC1AD00FFBBA8
          00FFA78700FFAC9700FFAB9700FF988E00FF314900FF6E5E00FF897500FF8576
          00FF745D00FF736201FC2622065500000000211E01468F8E7ADDCACEE0FFC6C5
          C7FFD3D3DAFFE9EAFAFFD3C97EFFD5BA2EFF83810CFF8CA491FFF5F6FFFFD1C6
          7EFFC5B236FFC9B43DFFC9B331FFC5B116FFC1AF00FFBEAC00FFAD9301FFAA94
          00FFAB9500FF928C00FF2E4500FF705C00FF8B7600FF857700FF5B5007B51C1B
          033B000000000000000000000000888990B7C2C3C4FFAE9E1BFF90820AFFC6C3
          AFFFD6D3B6FFCAB42DFFC7AF21FF969750FFE9ECFEFFD5CBA5FFC6AD2AFFC9B3
          32FFC7B222FFC3B003FFBFAE00FFBAA800FFB3A100FFA38B01FFA89301FF7B7F
          05F12B4000FF736001F47E6E06F74B44078E0000000000000000000000000000
          0000000000006565678EBDBEC5FFB6A727FFAE9B00FFAA9900FFBBA700FFC3AF
          01FFCAB41EFFC1AE29FFDCDEDDFFE1DEDAFFC8B02AFFC5B111FFC3B003FFC1B0
          00FFBCAA00FFB6A200FFB09D00FFA38E00FF856F09C81E390B8F161C0093183D
          3A62144343B00000000000000000000000000000000000000000000000002020
          202EB9BBC4FFB7B17FFFB09C00FFB5A300FFC5B84EFFC2AF26FFBA9C0AFFB89E
          00FFCCC79DFFECEFFFFFC2B848FFBDAA00FFBFAB00FFB39902FFB39C00FFB29E
          01FF887A06CA5C51048D1F1D092D193C03D503000016105E6BBD06191D5B0000
          00000000000000000000000000000000000000000000000000004A4A4B68BABB
          C3FFB9B48AFFBAB590FFD3D7F0FFC8BE9AFFB5A43DFDD6D0BEFED6D3C4FFE1E2
          E7FFCBCFC1FFD2D1B7FFC2B46DFFB89C00FFB19602FF44360658000000000000
          0000193900A4141F009D10424D78175158DD0100000200000000000000000000
          000000000000000000000000000000000000000000002A2A2A3B71737D998183
          8DA777777C9DAB9729FD948713F2B7B7B4F4D6D7DBFFD9DADAFFD4D3D2FFCCCB
          CEFF939B8BFF647300FF878B04FF23492F8C1227035A204201C51D4721FF1B53
          60CB18525BEE0707082B00000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000008060012AB99
          00FF9E8C00FF8F831DFFD9DBDFFFE7E8EAFFE0E0DDFFDFDDD8FFBEC3C2FF556B
          45FF27480CFD1B470AEB1D3B06E9112F1CEE133F4CD7112D319E040000190000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000E0D04157C7007BF8C7E06D68B82
          1ECBD5D5D6F5E5E6E8FFDFE0E1F8D5D6D7EDDCDDE0ECD9D6D0F13D3832540000
          0001000000000101040400000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000909060D07080808777877859FA0
          A0B2666666723738383E3535343C4D4E50520000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000}
        OptionsImage.Layout = blGlyphTop
        OptionsImage.Spacing = 0
        TabOrder = 6
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnCTeClick
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1174
      ExplicitTop = 5
      ExplicitWidth = 1174
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMConhecimentoTransp.dsLISTA_CONHECIMENTO_TRANSPORTE
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'CTE_STATUS'
            Column = cxgrdCadastroDBTableView1CTE_STATUS
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'CTE_VALOR_CARGA'
            Column = cxgrdCadastroDBTableView1CTE_VALOR_CARGA
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'CTE_VALOR_TOTAL'
            Column = cxgrdCadastroDBTableView1CTE_VALOR_TOTAL
          end>
        OptionsData.Editing = True
        OptionsSelection.CellSelect = True
        object cxgrdCadastroDBTableView1CTE_SELECIONADO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_SELECIONADO'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 31
        end
        object cxgrdCadastroDBTableView1CTE_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'DIGITADO'
              ImageIndex = 0
              Value = 'D'
            end
            item
              Description = 'TRANSMITIDO'
              ImageIndex = 1
              Value = 'T'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 2
              Value = 'C'
            end
            item
              Description = 'DENEGADO'
              ImageIndex = 3
              Value = 'N'
            end
            item
              Description = 'ENVIADO POR EMAIL'
              ImageIndex = 4
              Value = 'E'
            end
            item
              Description = 'PENDENTE DE RETORNO'
              ImageIndex = 6
              Value = 'S'
            end
            item
              Description = 'GERADO'
              ImageIndex = 5
              Value = 'G'
            end>
          Properties.ShowDescriptions = False
          Options.Editing = False
          Width = 50
        end
        object cxgrdCadastroDBTableView1CTE_ID: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ID'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_MODELO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_MODELO'
          Options.Editing = False
          Width = 66
        end
        object cxgrdCadastroDBTableView1CTE_SERIE: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_SERIE'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_NUMERO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_NUMERO'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_DT_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_DT_EMISSAO'
          Options.Editing = False
          Width = 72
        end
        object cxgrdCadastroDBTableView1CTE_VALOR_CARGA: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_VALOR_CARGA'
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 82
        end
        object cxgrdCadastroDBTableView1CTE_VALOR_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_VALOR_TOTAL'
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 80
        end
        object cxgrdCadastroDBTableView1CTE_TIPO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_TIPO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'NORMAL'
              ImageIndex = 0
              Value = '0'
            end
            item
              Description = 'COMPLEMENTO'
              Value = '1'
            end
            item
              Description = 'ANULA'#199#195'O'
              Value = '2'
            end
            item
              Description = 'SUBSTITUTO'
              Value = '3'
            end>
          Options.Editing = False
          Width = 84
        end
        object cxgrdCadastroDBTableView1CTE_MODALIDADE: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_MODALIDADE'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'RODOVI'#193'RIO'
              ImageIndex = 0
              Value = '1'
            end
            item
              Description = 'A'#201'REO'
              Value = '2'
            end
            item
              Description = 'AQUAVI'#193'RIO'
              Value = '3'
            end
            item
              Description = 'FERROVI'#193'RIO'
              Value = '4'
            end
            item
              Description = 'DUTOVI'#193'RIO'
              Value = '5'
            end
            item
              Description = 'MULTIMODAL'
              Value = '6'
            end>
          Options.Editing = False
          Width = 79
        end
        object cxgrdCadastroDBTableView1CTE_REMETENTE: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_REMETENTE'
          Options.Editing = False
          Width = 68
        end
        object cxgrdCadastroDBTableView1REM_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'REM_NOME'
          Options.Editing = False
          Width = 205
        end
        object cxgrdCadastroDBTableView1CTE_DESTINATARIO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_DESTINATARIO'
          Options.Editing = False
          Width = 78
        end
        object cxgrdCadastroDBTableView1DEST_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'DEST_NOME'
          Options.Editing = False
          Width = 196
        end
        object cxgrdCadastroDBTableView1CTE_IND_TOMADOR: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_IND_TOMADOR'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taLeftJustify
          Properties.Items = <
            item
              Description = 'REMETENTE'
              ImageIndex = 0
              Value = '0'
            end
            item
              Description = 'EXPEDIDOR'
              Value = '1'
            end
            item
              Description = 'RECEBEDOR'
              Value = '2'
            end
            item
              Description = 'DESTINAT'#193'RIO'
              Value = '3'
            end
            item
              Description = 'OUTROS'
              Value = '4'
            end>
          FooterAlignmentHorz = taLeftJustify
          GroupSummaryAlignment = taLeftJustify
          Options.Editing = False
          Width = 76
        end
        object cxgrdCadastroDBTableView1CTE_TOMARDOR: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_TOMARDOR'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
          Options.Editing = False
          Width = 228
        end
        object cxgrdCadastroDBTableView1CTE_IND_LOTACAO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_IND_LOTACAO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = '0'
            end
            item
              Description = 'N'#195'O'
              Value = '1'
            end>
          Options.Editing = False
          Width = 72
        end
        object cxgrdCadastroDBTableView1CTE_TIPO_SERV: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_TIPO_SERV'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'NORMAL'
              ImageIndex = 0
              Value = '0'
            end
            item
              Description = 'SUBCONTRATA'#199#195'O'
              Value = '1'
            end
            item
              Description = 'REDESPACHO'
              Value = '2'
            end
            item
              Description = 'REDESPACHO INTERMEDI'#193'RIO'
              Value = '3'
            end
            item
              Description = 'SERVI'#199'O VINCULADO MULTIMODAL'
              Value = '4'
            end
            item
              Description = 'TRANSPORTE DE PESSOAS'
              Value = '6'
            end
            item
              Description = 'TRANSPORTE DE VALORES'
              Value = '7'
            end
            item
              Description = 'EXCESSO DE BAGAGEM'
              Value = '8'
            end>
          Options.Editing = False
          Width = 145
        end
        object cxgrdCadastroDBTableView1CTE_CIDADE_EMIT: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_CIDADE_EMIT'
          Options.Editing = False
          Width = 102
        end
        object cxgrdCadastroDBTableView1CTE_COD_MUN_EMIT: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_COD_MUN_EMIT'
          Options.Editing = False
          Width = 135
        end
        object cxgrdCadastroDBTableView1CTE_DESC_CIDADE_EMIT: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_DESC_CIDADE_EMIT'
          Options.Editing = False
          Width = 282
        end
        object cxgrdCadastroDBTableView1CTE_UF_EMIT: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_UF_EMIT'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_CIDADE_ORIG: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_CIDADE_ORIG'
          Options.Editing = False
          Width = 85
        end
        object cxgrdCadastroDBTableView1CTE_COD_MUN_ORIG: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_COD_MUN_ORIG'
          Options.Editing = False
          Width = 126
        end
        object cxgrdCadastroDBTableView1CTE_DESC_CIDADE_ORIG: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_DESC_CIDADE_ORIG'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_CARGA: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_CARGA'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_CARGA_ORDEM: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_CARGA_ORDEM'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_UF_ORIG: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_UF_ORIG'
          Options.Editing = False
          Width = 63
        end
        object cxgrdCadastroDBTableView1CTE_CIDADE_DEST: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_CIDADE_DEST'
          Options.Editing = False
          Width = 91
        end
        object cxgrdCadastroDBTableView1CTE_COD_MUN_DEST: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_COD_MUN_DEST'
          Options.Editing = False
          Width = 128
        end
        object cxgrdCadastroDBTableView1CTE_DESC_CIDADE_DEST: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_DESC_CIDADE_DEST'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_UF_DEST: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_UF_DEST'
          Options.Editing = False
          Width = 78
        end
        object cxgrdCadastroDBTableView1CTE_RETIRA: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_RETIRA'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_NATUREZA_OPERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_NATUREZA_OPERACAO'
          Options.Editing = False
          Width = 127
        end
        object cxgrdCadastroDBTableView1CTE_DESC_NAT_OP: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_DESC_NAT_OP'
          Options.Editing = False
          Width = 263
        end
        object cxgrdCadastroDBTableView1CTE_CFOP: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_CFOP'
          Options.Editing = False
          Width = 55
        end
        object cxgrdCadastroDBTableView1CTE_EXPEDIDOR: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_EXPEDIDOR'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_RECEBEDOR: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_RECEBEDOR'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_VALOR_RECEBER: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_VALOR_RECEBER'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_EMITIR_RECEBER: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_EMITIR_RECEBER'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_VEICULO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_VEICULO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_RNTRC: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_RNTRC'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_OBSERVACAO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_OBSERVACAO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_CST: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_CST'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_BC: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_BC'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_ALIQ'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_VALOR'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_VALOR_ORIGEM: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_VALOR_ORIGEM'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_RED_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_RED_ALIQ'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_CRED_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_CRED_ALIQ'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_CRED_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_CRED_VALOR'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_BC_DEST: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_BC_DEST'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_ALIQ_DEST: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_ALIQ_DEST'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_ALIQ_INTER: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_ALIQ_INTER'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_PARTILHA: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_PARTILHA'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_VALOR_DEST: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_VALOR_DEST'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_ICMS_VALOR_DIFAL: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_ICMS_VALOR_DIFAL'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_FCP_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_FCP_ALIQ'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_FCP_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_FCP_VALOR'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_PROD_PRED: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_PROD_PRED'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_OUT_CAT: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_OUT_CAT'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_CHAVE_ACESSO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_CHAVE_ACESSO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_COD_RETORNO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_COD_RETORNO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_MSG_RETORNO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_MSG_RETORNO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1CTE_FORMA_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'CTE_FORMA_EMISSAO'
          Visible = False
          Options.Editing = False
        end
      end
    end
    inherited pnlLegenda: TPanel
      Width = 1174
      ExplicitTop = 343
      ExplicitWidth = 1174
      inherited grpLegenda: TGroupBox
        Width = 1164
        ExplicitWidth = 1164
        object lblAberto: TLabel
          Left = 315
          Top = 32
          Width = 49
          Height = 13
          Caption = 'DIGITADA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label3: TLabel
          Left = 718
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
          Left = 522
          Top = 32
          Width = 69
          Height = 13
          Caption = 'TRANSMITIDA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 387
          Top = 32
          Width = 119
          Height = 13
          Caption = 'PENDENTE DE RETORNO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object img4: TImage
          Left = 330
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
          Left = 547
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
          Left = 740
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
        object Image1: TImage
          Left = 437
          Top = 13
          Width = 18
          Height = 18
          AutoSize = True
          Center = True
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
            00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
            097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
            72650041646F62652046697265776F726B732043533571B5E336000003954944
            4154384F6D946B4C935718804F0B02AD0A3F4408ACB2CE293A50862211DD2633
            C1859B8641452D43B63F236313B36546B4206326C625BB3A8D2EF107CB509299
            2C5B66C6CCFCB10D25EAE67059DC904B5BE868A180655C6A55DA676F8B370C4D
            9E9ED373DEF739EF39DFF9AA8059F82111BFB19E80E102E87AC128EDB27A6849
            9C3D1EF5F8401843861ADCCA8A27162656C164A6F0B4F4E7C2589495D1E49A50
            DCCCBC474413450BE9D4B76115C1F82770D72674C32D2966E20CFCF73E0C6581
            331C5C716DF80A16CE22FA3B82CBFA4BB41BC1D72543F2F14FC26DE97B2F8BB8
            053C8D30D800B617245C0B376265E252C474FE7DD1CF497B6991D287CFC19D11
            110C4A2BF8A42AEF75D992E48C7C0B8E432229862B09705152DB97EE7D28EAB0
            C4D3A4B1D2BA1546AF4AF9BF4AFBA708E48CBD76D95627DC1491E314741C84AB
            3BE0FC22F85EAA3AA7B762AB8B9F1635A7EDE7A89AE2F802F8E3B09CC179D982
            9C4B4F33FCF531743741E749A9E21DF8A900BE4B85E618F852034D61539C5DB9
            7F5AF4C58A560E6A02D44A850764F29703F063257CB55656AE82560B5CA815C9
            EBF0F54638210FE34389FD54F84CF9392DF921916581034BEC14479F873D7AA8
            96807D517024031AA5822639935342E326194B91C5E47CEB24E6BD107E3E4A70
            8444537B165F9BAA9CEB0F9CD84EE0C816FC150AFF6B8A40750C81BA64A85F06
            0DCB45B0581689842A11ECBAC76E111D5A7E2D241AAF7EE6D858B126E07D379D
            C9B796325E24576A9B62B254D8AEC56BD672AB2C0C9F59E1DBA1B8FD8A502EEC
            54DC795513B86B493D16128D3498D206722387DD45D1B80B75B85F52B8731543
            7982B4C385618C94E8B969124AE7E129D1E1D9A2428C96EA86270E97A44D9F91
            7CF5E5279EB4662A6C590AFB3A698560DBF76224FD857138B71A719506798A01
            930157FE7CFAB31583A644799C8F5CC8FE7D1506EB73D19EAE67155D19C26A45
            F79A30AC39F1F4BE9C8CA36C358E9D9938CA856D2BB0E72660CB8EF6B86ACA0C
            334441FA4CA91BACEBE78F77A78B44443DEBF5D80B9EC4615E85F38D1C9CD5F9
            B8DEDECCBF156BB1E5C48FD9739FD8703F77862888F3CDBC949E1CC3C59E3511
            B2CD287A0B92428903BBF319AA35E3AADA84B528B9CD6E4A915BF9302FC8838E
            56ABD5C84F8DDAF5C1BCB3C559E5BF67279EBE9E6BBCD29197F4CF0D73C66FED
            A6F4E66FF25756A825EB629452E11A8D66CEACA220415930E8C164E5E7D18B74
            E1716AC9467927EE8D293547E21EFB3F42FD0F83F157EAF81ECFAF0000000049
            454E44AE426082}
          Proportional = True
        end
        object Label5: TLabel
          Left = 602
          Top = 32
          Width = 101
          Height = 13
          Caption = 'ENVIADA POR EMAIL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Image2: TImage
          Left = 643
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
        object img1: TImage
          Left = 814
          Top = 13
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
        object lbl1: TLabel
          Left = 796
          Top = 32
          Width = 54
          Height = 13
          Caption = 'DENEGADA'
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
    Width = 1184
    Caption = 'CT-e'
    ExplicitWidth = 1184
    object grpMarcar: TGroupBox
      AlignWithMargins = True
      Left = 5
      Top = 2
      Width = 78
      Height = 37
      Margins.Top = 0
      Margins.Bottom = 0
      Align = alLeft
      Caption = ' Selecionar '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object btnDesmarcar: TBitBtn
        Left = 40
        Top = 13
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
        Top = 13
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
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 1136
    Top = 464
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 176
    Top = 416
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 1104
    Top = 464
    PixelsPerInch = 96
  end
  inherited cxGridPopupMenu1: TcxGridPopupMenu
    Left = 1128
    Top = 456
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 1144
    Top = 456
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42761.565941620370000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited pmOpcoes: TPopupMenu
    Left = 1112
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
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF0000009A0000009A00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF0000009A0000009A00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000009A00174AFD00103BF40000009A00FF00FF00FF00FF00FF00FF00FF00
          FF0000009A00002CF8000031FE0000009A00FF00FF00FF00FF00FF00FF00FF00
          FF0000009A001A47F8001A4CFF00103BF40000009A00FF00FF00FF00FF000000
          9A00002CF6000031FE00002CF60000009A00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF0000009A001C47F6001A4CFF00103BF40000009A0000009A00002C
          F8000031FE00002CF60000009A00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF0000009A001D48F6001D50FF00103DFB000031FE000031
          FE00002CF60000009A00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF0000009A001A4CFF001342FF00103DFB000733
          F60000009A00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF0000009A00214CF8001A4CFF001A47F8001342
          FF0000009A00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF0000009A002E5BF9002E5BF900214CF800214CF8001D50
          FF001D48F60000009A00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF0000009A003664FA00386BFF002E5BF90000009A0000009A002550
          F4001D50FF002550F40000009A00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000009A004071FA004071FA00325DF10000009A00FF00FF00FF00FF000000
          9A002550F4002659FF00214CF80000009A00FF00FF00FF00FF00FF00FF00FF00
          FF0000009A00497AFC003B66F30000009A00FF00FF00FF00FF00FF00FF00FF00
          FF0000009A002550F4001D50FF0000009A00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF0000009A0000009A00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF0000009A0000009A00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000060000
          000A0000000A0000000A0000000A0000000B0000000B0000000B0000000B0000
          000B0000000B0000000B0000000B0000000B00000007000000027E5D52BDAF82
          72FFAF8272FFAE8172FFAE8072FFAE8071FFAE8071FFAE8070FFAD8070FFAD7F
          70FFAD7F70FFAC7F6FFFAC7F6FFFAD7E6FFF7C5B4FBE00000007B28577FFFCF8
          F6FFFCF8F5FFFBF7F6FFFBF7F5FFFBF7F5FFFBF7F5FFFBF6F4FFFBF6F4FFFBF6
          F3FFFBF6F3FFFBF6F3FFFAF5F2FFFAF5F2FFAE8072FF0000000AB5897AFFFCF9
          F7FF2672CBFF256EC8FF236BC5FFF8EEEAFFF7EFEAFFFCF7F5FFFBF7F4FFFBF7
          F5FFFBF7F5FFFBF7F4FFF7EFEAFFFBF6F3FFB18475FF0000000AB68C7EFFFDFA
          F8FF3186DAFF4F9DE1FF2875CDFFF8EFEAFFF7EEEAFF966555FFB18475FFB084
          75FFB08475FFB18474FFF7EEE9FFFBF7F5FFB28778FF00000009B98F81FFFDFB
          F9FF3592E2FF338FDEFF2A7FD6FFF7EFEBFFF7EFEBFFF7EFEAFFF7EFEAFFF8EF
          EAFFF8EFEAFFF7EFEAFFF7EFEAFFFBF7F6FFB58A7CFF00000009BB9385FFFDFB
          FAFFF7F0EBFFF8EFEBFFF8F0EBFFF7EFEBFFF7EFEBFFF7F0EBFFF8EFEBFFF7EF
          EAFFF8EFEAFFF7EFEAFFF8EFEBFFFCF9F7FFB88E7FFF00000008BE9688FFFEFC
          FBFFD18D51FFCE874EFFCC844BFFF8EFEBFFF8F0EBFFFBF7F5FFFBF7F5FFFBF7
          F5FFFBF7F5FFFCF7F5FFF8EFEBFFFCF9F8FFBA9183FF00000007C0998BFFFEFC
          FCFFDEA164FFE3B380FFD49053FFF8F0ECFFF8F0ECFF9C6B5DFFB68B7DFFB58B
          7CFFB68A7CFFB58A7CFFF8EFEBFFFDFAF9FFBD9587FF00000007C29C8EFFFEFD
          FCFFE3A86DFFE1A66AFFDA985CFFF8F0ECFFF8F0ECFFF8F0ECFFF8F0ECFFF8F0
          ECFFF8EFECFFF8EFEBFFF8F0ECFFFDFBFAFFC0978AFF00000006C49E91FFFEFE
          FDFFF9F0EDFFF8F1EDFFF9F0EDFFF9F0EDFFF8F1EDFFF8F0EDFFF8F1ECFFF8F0
          EDFFF8F0ECFFF8F0ECFFF8F0ECFFFDFCFBFFC29B8DFF00000006C6A093FFFFFE
          FEFF5865CCFF5661C9FF535DC6FFF8F1EDFFF8F0EDFFFCF8F6FFFCF8F6FFFCF8
          F6FFFCF8F6FFFCF8F6FFF8F0EDFFFEFCFBFFC49E90FF00000005C7A396FFFFFE
          FEFF6A7CDAFF8694E2FF5968CEFFF9F1EDFFF9F1EEFFA27164FFBA9184FFBA91
          83FFB99083FFB99082FFF8F1EDFFFEFDFCFFC5A093FF00000005C8A497FFFFFF
          FFFF6E86E0FF6D82DEFF5F73D6FFF9F2EEFFF9F1EEFFF9F2EEFFF8F1EEFFF8F1
          EEFFF9F1EDFFF8F1EDFFF8F1EDFFFEFDFDFFC7A295FF00000004CAA699FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFEFEFFFFFE
          FEFFFFFEFEFFFFFEFEFFFFFEFEFFFEFEFEFFC8A497FF00000003967C72BECAA7
          9AFFCAA79AFFCAA79AFFCAA79AFFCAA79AFFCAA699FFCAA699FFCAA699FFCAA6
          99FFCAA699FFCAA699FFCAA699FFCAA699FF967B70BF00000002}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000080000
          000C0000000E0000000E0000000E0000000E0000000E0000000E0000000F0000
          000F0000000F0000000E000000090000000200000000000000007B5246BFB47D
          6CFFB37D6BFFB37C6BFFB37C6AFFB27B69FFB27A69FFB17A68FFB07968FFB078
          67FFB07766FFAF7765FF7E5548C1000000090000000000000000B88474FFF5ED
          EAFFF6EDE8FFF5ECE8FFF6ECE7FFF5ECE8FFF6ECE7FFF5ECE8FFF5ECE8FFF5EC
          E8FFF6EDE8FFF5EDEAFFB17A69FF0000000D0000000000000000BA8877FFC9A8
          9CFFF7F0EEFFF7EEEBFFF7EEEBFFF7ECEBFFF7EEEBFFF7EEEBFFF7EEEBFFF7EE
          EBFFF7F0EEFFC9A79CFFB47E6DFF0000000D0000000000000000BC8B7AFFEBDB
          D5FFD1B3A9FFFAF4F1FFF7F0EDFFEDE2DEFFE3D3CEFFE1D3CEFFEEE4E0FFFAF4
          F1FFD1B3A9FFE5CFC7FFB68271FF0000000B0000000000000000BE8E7EFFF8F0
          ECFFE3CCC4FFDBC1B9FFEEE3E0FFAF8D81FF8F6050FFA17D70FFDFCFCAFFD5B9
          B1FFE3CCC3FFF0E1DAFFB88675FF0000000A0000000000000000BF9180FFF7F0
          EDFFF0E3DDFFD2B6ACFFAA8273FFEDE4E0FFFFFFFFFFEAE0DDFF956B5EFFC1A1
          96FFEBDCD6FFF1E2DDFFBA8978FF000000090000000000000000C09383FFF8F2
          EFFFD8C0B8FFBC998DFFF9F6F5FFF9F5F3FFF6EDECFFF9F4F3FFF8F4F3FFA382
          74FFC1A599FFEFE1DBFFBB8D7CFF000000080000000000000000C09485FFD4BC
          B2FFEADEDAFFFEFDFDFFFDFAF9FFFCF9F8FFFCF9F8FFFCF9F8FFFDFAF9FFFEFD
          FDFFE1D4CFFFDAC9C3FFDFCAC2FF000000070000000000000000B88A7BFFF0E7
          E3FFFFFEFEFF7879E0FF3737D1FF3334CDFF3131CBFF2F2FC9FF2B2BC5FF2929
          C4FF2626C2FF2425BFFF2222BCFF2020BBFF1E1EB8FF14147CAD977C73BFCCAA
          9DFFE6D4CEFF3C3DD3FFFAF6F6FF3636D0FF3233CCFF3030CAFFF8F2F1FFF7F2
          EFFF6B69D1FF2526C2FFF6EEEBFF2121BCFF1F1FBBFF1D1EB9FF000000020000
          0002000000033E3ED4FFFBF7F6FF3738D2FF3536D0FF3232CCFFF8F4F2FF2D2E
          C7FFF7F2EFFF2728C2FFF6F0ECFF2223BDFF2121BCFF1E1EB9FF000000000000
          0000000000004040D7FFFBF8F7FFFBF7F6FF7574DCFF3435CDFFF9F5F2FF2F2F
          CAFFF8F3F0FF292AC4FFF6F1EEFFF6EFECFF2222BDFF2020BBFF000000000000
          0000000000004042D9FFFCF8F8FF3C3CD3FFFBF7F6FF3637D0FFFAF5F3FF3030
          CAFFF8F3F1FF2B2BC5FFF7F1EFFF2526C2FF2323BFFF2121BCFF000000000000
          0000000000004243D9FFFBFAF9FFFCF8F8FF7878DFFF3838D2FFFAF7F5FFFAF5
          F4FF706FD7FF2D2EC7FFF8F2F0FFF7F2EFFFF6F0EDFF2222BDFF000000000000
          0000000000002E2E94AD4242D8FF4040D7FF3D3ED4FF3A3AD3FF3737D0FF3435
          CDFF3132CBFF2F2FC9FF2B2CC7FF292AC4FF2727C2FF181982AD}
      end>
  end
  object pmCTe: TPopupMenu
    Images = ilOpcoes
    Left = 952
    Top = 144
    object Transmitir: TMenuItem
      Caption = 'Transmitir pendentes'
      ImageIndex = 13
      OnClick = TransmitirClick
    end
    object Inutilizar: TMenuItem
      Caption = 'Inutilizar Numera'#231#227'o'
      ImageIndex = 12
      OnClick = InutilizarClick
    end
    object EnviarEmail1: TMenuItem
      Caption = 'Enviar Email'
      ImageIndex = 14
      OnClick = EnviarEmail1Click
    end
    object SalvarXML1: TMenuItem
      Caption = 'Salvar XML'
      OnClick = SalvarXML1Click
    end
  end
  object jvsdPastaSalvarXml: TJvSelectDirectory
    ClassicDialog = False
    Left = 232
    Top = 215
  end
end
