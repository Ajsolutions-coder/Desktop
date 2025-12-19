inherited FrmManNotaFiscalInutilizada: TFrmManNotaFiscalInutilizada
  Caption = 'Manuten'#231#227'o de Notas Fiscais Inutilizadas'
  ClientHeight = 486
  ClientWidth = 705
  ExplicitWidth = 717
  ExplicitHeight = 524
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 426
    Width = 705
    ExplicitTop = 425
    ExplicitWidth = 701
    inherited btnCancelar: TcxButton
      AlignWithMargins = True
      Left = 385
      Top = 5
      Height = 50
      Enabled = False
      LookAndFeel.SkinName = ''
      Visible = False
      ExplicitLeft = 381
      ExplicitTop = 5
      ExplicitHeight = 50
    end
    inherited btnConfirmar: TcxButton
      AlignWithMargins = True
      Left = 492
      Top = 5
      Height = 50
      Enabled = False
      LookAndFeel.SkinName = ''
      Visible = False
      ExplicitLeft = 488
      ExplicitTop = 5
      ExplicitHeight = 50
    end
    inherited btnFechar: TcxButton
      AlignWithMargins = True
      Left = 599
      Top = 5
      Height = 50
      LookAndFeel.SkinName = ''
      ExplicitLeft = 595
      ExplicitTop = 5
      ExplicitHeight = 50
    end
    inherited btn1: TBitBtn
      TabOrder = 4
    end
    object btnEnviar: TBitBtn
      AlignWithMargins = True
      Left = 257
      Top = 5
      Width = 122
      Height = 50
      Hint = 'Enviar Inutiliza'#231#227'o Pendente'
      Align = alRight
      Caption = 'Enviar [F12]'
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
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 3
      OnClick = btnEnviarClick
      ExplicitLeft = 253
    end
  end
  inherited pnlDados: TPanel
    Width = 705
    Height = 426
    ExplicitWidth = 701
    ExplicitHeight = 425
    inherited pgcManutencao: TPageControl
      Width = 701
      Height = 422
      ParentFont = False
      ExplicitWidth = 697
      ExplicitHeight = 421
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Notas Fiscais Inutilizadas'
        ParentFont = False
        ExplicitWidth = 693
        ExplicitHeight = 394
        inherited pnlDadosPrincipais: TPanel
          Width = 693
          Height = 394
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentFont = False
          ExplicitWidth = 689
          ExplicitHeight = 393
          object pnlNFeCabecalho: TPanel
            Tag = 50
            Left = 5
            Top = 5
            Width = 683
            Height = 32
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'NFe - Nota Fiscal Eletr'#244'nica'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 679
          end
          object pnlInutilizacao: TPanel
            Left = 5
            Top = 92
            Width = 683
            Height = 94
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 679
            object lbl2: TLabel
              Left = 8
              Top = 5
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
            object lbl1: TLabel
              Left = 94
              Top = 5
              Width = 34
              Height = 13
              Caption = 'Modelo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 161
              Top = 5
              Width = 24
              Height = 13
              Caption = 'S'#233'rie'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 240
              Top = 5
              Width = 67
              Height = 13
              Caption = 'N'#250'mero Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 377
              Top = 5
              Width = 62
              Height = 13
              Caption = 'N'#250'mero Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 8
              Top = 47
              Width = 57
              Height = 13
              Caption = 'Justificativa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnInutilizar: TBitBtn
              Left = 514
              Top = 21
              Width = 159
              Height = 63
              Caption = 'Inutilizar [F9]'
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
              TabOrder = 6
              OnClick = btnInutilizarClick
            end
            object edtModelo: TJvCalcEdit
              Left = 94
              Top = 21
              Width = 61
              Height = 21
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxValue = 99.000000000000000000
              ParentFont = False
              TabOrder = 1
              DecimalPlacesAlwaysShown = False
            end
            object edtSerie: TJvCalcEdit
              Left = 161
              Top = 21
              Width = 73
              Height = 21
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxValue = 999.000000000000000000
              ParentFont = False
              TabOrder = 2
              DecimalPlacesAlwaysShown = False
            end
            object edtNrInicial: TJvCalcEdit
              Left = 240
              Top = 21
              Width = 131
              Height = 21
              DecimalPlaces = 0
              DisplayFormat = ',0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              DecimalPlacesAlwaysShown = False
            end
            object edtNrFinal: TJvCalcEdit
              Left = 377
              Top = 21
              Width = 131
              Height = 21
              DecimalPlaces = 0
              DisplayFormat = ',0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 4
              DecimalPlacesAlwaysShown = False
            end
            object edtAno: TJvCalcEdit
              Left = 8
              Top = 21
              Width = 80
              Height = 21
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = False
            end
            object edtJustificativa: TcxTextEdit
              Left = 8
              Top = 63
              Properties.CharCase = ecUpperCase
              TabOrder = 5
              Width = 500
            end
          end
          object pnlDadosNFe: TPanel
            Tag = 50
            Left = 5
            Top = 37
            Width = 683
            Height = 55
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'NFe - Nota Fiscal Eletr'#244'nica'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 2
            ExplicitWidth = 679
            DesignSize = (
              683
              55)
            object Label1: TLabel
              Left = 8
              Top = 6
              Width = 82
              Height = 13
              Caption = 'Tipo Ambiente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object grpStatus: TGroupBox
              Left = 132
              Top = 6
              Width = 509
              Height = 41
              Caption = 'Status de Servi'#231'o SEFAZ - MG'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                509
                41)
              object lblStatus: TLabel
                Left = 37
                Top = 18
                Width = 399
                Height = 13
                AutoSize = False
                Caption = 'STATUS N'#195'O VERIFICADO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object imgVerde: TImage
                Left = 12
                Top = 16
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
              object imgVermelho: TImage
                Left = 12
                Top = 16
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
              object btnStatus: TBitBtn
                Left = 448
                Top = 8
                Width = 57
                Height = 30
                Anchors = [akTop, akRight]
                Caption = 'Status'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                OnClick = btnStatusClick
              end
            end
            object btnConfNFe: TBitBtn
              Left = 643
              Top = 14
              Width = 30
              Height = 30
              Hint = 'Configura'#231#245'es NF-e'
              Anchors = [akLeft, akBottom]
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                56050000424D5605000000000000160300002800000018000000180000000100
                08000000000040020000120B0000120B0000B8000000B8000000FF00FF00E3C2
                C600B68E8A0092695900E9DCD400735E4C00958A7800726B4B00C6C0A4004D5C
                35002D461600234612003E6A3000124508004E87420096B79000094102004F8B
                49000546020007490300024300000084000000830000007D0000007500000074
                000000520000005100000049000000480000004400000040000000350000018E
                0100176B1600018B030001830400035404000F5F100003930900039009000B95
                1100086C0D0006990F00079812000C7413000A9F19000D97180001680D00028A
                12000CA01C000A6B1400117B1C000EA323000FA924000D911F00017513000167
                12000A741C000D8F230011B12C000AA1250011B12D0011B02D0011A92C000B6A
                1C0013B02F00159D2D0018A432001CAF3B0017B43A001CBB41000256170030E3
                5F00076520000B9630001EC14A002ED55B0037DC650047FE7B001ACC510020C7
                520024C9550026CE5A0028D15C0035E76B0034E0670037E56B003AEA6F003FF2
                760041F4750046FF7F0014B2460023D15B002BD763002DD5620030DE680030DD
                690035E76F003CF0760041FB7E0041F4790043F87E0045FB7E0047FE81001C9E
                4A0032DC6C0047FF86004DFF8A0051FF930002532200047E3500035323001FC0
                5F002BCF6A002ACB6E0032CA750027BB6C0036BA74000968370034CC7E000F6D
                430022AA6F0040D493000F8F6300179D720044C1990021A17F0054CCB500CAFB
                FF00D8FBFF0066B0BA00A7E5F00096EDFE0095EAFB00B7F0FB00CAF6FF0011D0
                FF002ED7FF0036D7FC004EDEFF004CBDD80070E2FF00A4EDFE00C5F4FF000FCE
                FF0013C9FC0019B1DA0065D7F70064CEEB0095DEF200C0F0FE000CC0FB0049C9
                F20048C6EF005BD3F7000AB2EB0036AAD1003CB7E3000BB7F8000FB4F4000FAC
                E9001C9ED30023A3D80030B0E6001195CF0016A1E0001DA1DA0026A9E200CFF0
                FF000FA1E9001598DA0018A0E60020A4E90032B4F60013A1ED00004B8200004A
                810000477B0000467A000045790000427300FFFFFF0000000000000000000000
                1C1C00000000000000000000000000000000000000001C1C1A1C1C1C00000000
                0000000000000000000000001C1C1815151C24181C1C1C000000000000000000
                000000001C242321211C23161719301CB000000000000000000000001C272827
                271C316F481B38B1AEB2200000000000000000001C2C2C2B2B1C7DB1B5706EB2
                ADB1391DB0B00000000000001C322E2E2E1C7FB08BB3B3A1A6A2B0B094B00000
                000000001C363536361C3DB29A8A919FAAACA89E9DB00000000000001C42403F
                3F1C4B79B28C93B2B1B0ABA8B0000000000000001C46463C6983B1B2869BB32A
                293BB0ACA3B0B000000000001C4C473E76B082888795B433372FB1AFA7A499B0
                000000001C514C4C4C1CB0B0878FB34A4177B2A0A5B0B000000000001C535253
                531C507AB08196B3B4B39298B0000000000000001C5E545E531C78B09797888F
                8E8C8A919CB00000000000001C605F61611C80B097B0B084858DB0B089B00000
                000000001C555662611C7BB0B07175B090B05C7CB0B00000000000001C635763
                631C6473724974B0A9B05D1C00000000000000001C66656B6B1C6D4F5A586A7E
                B078551C00000000000000001C665647341C454D5A6866586157591C00000000
                000000001C66260C0F0F11223A434D595B66671C0000000000000000101F0505
                0201B604080E222D444E6C1C000000000000000000001012100B090601040803
                0A251C1C00000000000000000000000000001E100D0907100000000000000000
                0000000000000000000000000010141300000000000000000000}
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              OnClick = btnConfNFeClick
            end
            object edtAmbiente: TcxTextEdit
              Left = 8
              Top = 22
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 120
            end
          end
          object cxgrdNotasInutilizadas: TcxGrid
            Left = 5
            Top = 186
            Width = 683
            Height = 203
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            ExplicitWidth = 679
            ExplicitHeight = 202
            object cxGridDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMNotaFiscalEmitida.dsLISTA_NOTA_FISCAL_NFE_INUT
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'NFEIN_DT_LANCAMENTO'
                  Column = cxGridDBTableView1NFEIN_MODELO
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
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
              object cxgrdbclmnNFEIN_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'NFEIN_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'DIGITADA'
                    ImageIndex = 0
                    Value = 'D'
                  end
                  item
                    Description = 'TRANSMITIDA'
                    ImageIndex = 1
                    Value = 'T'
                  end>
                Properties.ShowDescriptions = False
                Width = 43
              end
              object cxGridDBTableView1NFEIN_MODELO: TcxGridDBColumn
                DataBinding.FieldName = 'NFEIN_MODELO'
                Width = 45
              end
              object cxGridDBTableView1NFEIN_SERIE: TcxGridDBColumn
                DataBinding.FieldName = 'NFEIN_SERIE'
                Width = 52
              end
              object cxGridDBTableView1NFEIN_NR_INICIAL: TcxGridDBColumn
                DataBinding.FieldName = 'NFEIN_NR_INICIAL'
                Width = 69
              end
              object cxGridDBTableView1NFEIN_NR_FINAL: TcxGridDBColumn
                DataBinding.FieldName = 'NFEIN_NR_FINAL'
                Width = 66
              end
              object cxGridDBTableView1NFEIN_ANO: TcxGridDBColumn
                DataBinding.FieldName = 'NFEIN_ANO'
                Width = 60
              end
              object cxGridDBTableView1NFEIN_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'NFEIN_DT_LANCAMENTO'
                Width = 127
              end
              object cxGridDBTableView1NFEIN_JUSTIFICATIVA: TcxGridDBColumn
                DataBinding.FieldName = 'NFEIN_JUSTIFICATIVA'
                Width = 219
              end
              object cxGridDBTableView1NFEIN_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'NFEIN_USUARIO'
              end
              object cxGridDBTableView1USU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 226
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 248
    Top = 496
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 328
    Top = 497
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 168
    Top = 495
    PixelsPerInch = 96
  end
end
