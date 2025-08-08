inherited FrmManSaldoPlanoContasRealizado: TFrmManSaldoPlanoContasRealizado
  Caption = 'Plano de contas realizados'
  ClientHeight = 519
  ClientWidth = 1210
  OnClose = FormClose
  ExplicitWidth = 1226
  ExplicitHeight = 558
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 459
    Width = 1210
    ExplicitTop = 474
    ExplicitWidth = 1214
    inherited btnCancelar: TcxButton
      Left = 276
      Top = -2
      LookAndFeel.SkinName = ''
      ExplicitLeft = 276
      ExplicitTop = -2
    end
    inherited btnConfirmar: TcxButton
      Left = 448
      Top = 6
      LookAndFeel.SkinName = ''
      ExplicitLeft = 448
      ExplicitTop = 6
    end
    inherited btnFechar: TcxButton
      Left = 1081
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1081
    end
    inherited btn1: TBitBtn
      TabOrder = 4
    end
    object btnImprimir: TBitBtn
      Left = 954
      Top = 8
      Width = 122
      Height = 30
      Anchors = [akRight, akBottom]
      Caption = 'Imprimir [F8]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        B60D0000424DB60D000000000000360000002800000030000000180000000100
        180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FF817E7FABA9AA8682826F6C6DFF00FFFF00
        FF7F7D7EB6B6B6C2C1C19A9797807D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797BCBCBC9B9B9B
        878787FF00FFFF00FF969696C6C6C6CFCFCFADADAD969696FF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF817E7FA4A1A3EB
        EAEAF0EFEF9591918682822A292A2D2C2D535152817F7FAAA9A9CFCECED7D7D7
        BAB7B78C898AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FF979797B6B6B6EFEFEFF3F3F3A8A8A8A4A4A45E5E5E616161808080A2A2A2BD
        BDBDD9D9D9E0E0E0C8C8C8A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FF807E7F938F90DAD9D9FFFEFEFBFAFAEAE9E9918F8F8784841E1D1F0707
        080D0D0E1717182E2D2E524F51828080B5B4B4D9D8D8C7C6C67D7879FF00FFFF
        00FFFF00FFFF00FFFF00FF979797A7A7A7E2E2E2FEFEFEFBFBFBEEEEEEA6A6A6
        A5A5A55151513030303A3A3A4949496262627F7F7FA2A2A2C4C4C4E1E1E1D3D3
        D3939393FF00FFFF00FFFF00FFFF00FF828081CCC9C9FBFAFAFAF8F8F6F4F4FA
        F8F8E0DDDE8C89898C89896665663A393A1E1D1F0F0F0F0A0A0A0C0C0D161618
        2D2C2D585455787676FF00FFFF00FFFF00FFFF00FFFF00FF999999D6D6D6FBFB
        FBFAFAFAF7F7F7FAFAFAE6E6E6A1A1A1A9A9A98E8E8E6C6C6C5151513C3C3C34
        34343939394848486161618383839C9C9CFF00FFFF00FFFF00FF757072B4B0B0
        F3F0F0F8F6F6F0EFEFF0EFEFDAD9D9A5A4A4807E7F6F6C6D737070827F808F8A
        8C8886866D6C6C45444526252611111209090A181718706D6EFF00FFFF00FFFF
        00FF8C8C8CC2C2C2F5F5F5F9F9F9F3F3F3F3F3F3E2E2E2B7B7B7979797878787
        8B8B8B989898AAAAAAA6A6A69494947575755A5A5A4040403333334949499595
        95FF00FFFF00FFFF00FF757072E5E5E5EBEBEBE7E5E5CECCCC9C98987E797A90
        8E8EB7B6B68E8A8A797676726E6F6E6A6C726F6F7E797A8A88878A8888787677
        4F4E4F373738726F6FFF00FFFF00FFFF00FF8C8C8CEBEBEBF0F0F0ECECECD8D8
        D8AEAEAE949494A5A5A5C6C6C6A2A2A29090908989898686868A8A8A949494A7
        A7A7A8A8A89C9C9C7D7D7D6B6B6B979797FF00FFFF00FFFF00FF757072D4D3D3
        C2C1C1918F8F7A7778918F8FBBBABBC9CBC9D1CFCFD8D7D7BDBBBBA7A4A4918F
        8F827F80767273706D6E6F6C6D7875758681818C8989787676FF00FFFF00FFFF
        00FF8C8C8CDDDDDDCFCFCFA6A6A6919191A6A6A6C9C9C9D6D6D6DBDBDBE0E0E0
        CBCBCBB8B8B8A6A6A69898988D8D8D8888888787878F8F8F9B9B9BA1A1A19090
        90FF00FFFF00FFFF00FF7570728784867A7878939191B7B7B7C4C6C6C0C0C0BA
        BABADEDDDDF3F0F0EFEFEFE7E5E5D7D4D4C1C0C0ADABAB9A97978A88887D7979
        737070706D6E6C6869FF00FFFF00FFFF00FF8C8C8C9D9D9D929292A8A8A8C7C7
        C7D2D2D2CECECEC9C9C9E5E5E5F5F5F5F3F3F3ECECECDFDFDFCECECEBEBEBEAD
        ADADA0A0A09393938B8B8B888888848484FF00FFFF00FFFF00FF757072959193
        BAB7B7C1C1C1BCBCBCBBBBBBB6B6B6CFCFCFF0EFEFA19EA0A395A0B4B0B1CCCB
        CBD8D8D8D9D9D9CECECEC0C0C0B0AFAFA09E9E959191797677FF00FFFF00FFFF
        00FF8C8C8CA8A8A8C8C8C8CFCFCFCBCBCBCACACAC6C6C6DADADAF3F3F3B3B3B3
        B0B0B0C2C2C2D7D7D7E1E1E1E2E2E2D9D9D9CECECEC0C0C0B3B3B3A8A8A89090
        90FF00FFFF00FFFF00FF757072BBBBBBBDBDBDBBBBBBBBBBBBB7B7B7CBCBCBF0
        EFEF9A95978187804B9C4F878C86817D7F848282959393A9A7A7BDBCBCC4C4C4
        C4C4C4C1C1C1828181FF00FFFF00FFFF00FF8C8C8CCACACACCCCCCCACACACACA
        CAC7C7C7D7D7D7F3F3F3ACACAC9B9B9B8B8B8BA0A0A09797979B9B9BA9A9A9BA
        BABACBCBCBD1D1D1D1D1D1CFCFCF999999FF00FFFF00FFFF00FFFF00FF989697
        C2C2C2BDC0C0C0C0C0D4D4D4DAD9D98E8A8A969395E9E9E7B7E7BADDE2DDD7D3
        D4F69A829C989A8886867D7879827F809693939693958C8889FF00FFFF00FFFF
        00FFFF00FFACACACD0D0D0CDCDCDCDCDCDDDDDDDE1E1E1A1A1A1AAAAAAEDEDED
        DADADAE7E7E7DEDEDEC9C9C9AEAEAE9E9E9E939393989898AAAAAAAAAAAAA1A1
        A1FF00FFFF00FFFF00FFFF00FFFF00FF8A8889A9A7A7BBBABAA3A0A0817F7FAB
        A9A9F0EFEFF0EFEFF0E9EFE3E0E0DDDADAD9D9D9D8D8D8CECECEC0C0C0000000
        000000000000000000000000FF00FFFF00FFFF00FFFF00FF9F9F9FB9B9B9C7C7
        C7B3B3B3969696BABABAF2F2F2F2F2F2F0F0F0E7E7E7E3E3E3E1E1E1E1E1E1D9
        D9D9CECECE3E3E3E3E3E3E3E3E3E3E3E3E3E3E3EFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FF706D6E939191C4C4C4ADADAD808181A7A7A7C6C4C4D4D3D3D8D7
        D7D4D4D4D1D1D1D3D3D3CBCBCB0000007875760008E1FF00FF000000FF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FF858585A4A4A4CDCDCDBBBBBB959595B7B7B7
        CFCFCFDBDBDBDEDEDEDCDCDCDBDBDBDCDCDCD7D7D7484848A5A5A5949494FF00
        FF535353FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF868284EFF0F0F0EFEECE
        C9C7959191919393A0A4A5B7BCBDBABDBDBDC0C0BDBDBDA3A1A3807E7F000003
        0007E1FF00FF0008E1000161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9696
        96EDEDEDECECECCFCFCFA2A2A2A2A2A2B1B1B1C4C4C4C6C6C6CACACACACACAB4
        B4B4969696595959949494FF00FF949494666666FF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFE2C0BDFFDACEFFD3C1FEC9B7F6C6B6EFC4B6E7C4BBDEC7
        C1D4CCC9C2C2C2A5A4A5FF00FF000000FF00FFFF00FFFF00FF0004D6FF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFD1D1D1E2E2E2DCDCDCD7D7D7D5D5D5
        D2D2D2D2D2D2D2D2D2D3D3D3CCCCCCB5B5B5FF00FF575757FF00FFFF00FFFF00
        FF919191FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD3A09CFFD7C6FF
        CCBAFFC1AFFFB7A1FFAF95FFA78EFFA488FB9C81DDB5B0FF00FFFF00FF000000
        0000000000000000000002510004E0FF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFBBBBBBDBDBDBD5D5D5CFCFCFCBCBCBC5C5C5C4C4C4C3C3C3C1C1C1CDCDCDFF
        00FFFF00FF3E3E3E4444443E3E3E4242425D5D5D808080FF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFD4A19CFFDDCCFFCCBAFFC1AFFFBAA4FEB098FEA98FFFA0
        84F49078FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0000C000
        02E1FF00FFFF00FFFF00FFFF00FFFF00FFBABABADBDBDBD2D2D2CCCCCCC8C8C8
        C3C3C3C0C0C0BEBEBEB8B8B8FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FF747474818181FF00FFFF00FFFF00FFFF00FFFF00FFDEADA5FFDDCCFF
        CCBAFFC1AFFFBAA4FEB098FEA98FFFA186E58976FF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFC1C1C1D9D9D9D0D0D0CACACAC6C6C6C0C0C0BEBEBEBDBDBDB0B0B0FF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFD8ABA5FFD9C9FFCCBAFFC1AFFFBAA4FEB098FEA98FFFA1
        86F69A82FF00FFFF00FFFF00FF000000000000000000000000000000FF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFBDBDBDD7D7D7CFCFCFC9C9C9C4C4C4
        BFBFBFBDBDBDBDBDBDBCBCBCFF00FFFF00FFFF00FF3D3D3D3E3E3E3E3E3E3E3E
        3E3E3E3EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFD7C6FF
        CCBAFFC1AFFFBAA4FEB098FFA98FF69A82F69A82FF00FFFF00FFFF00FF000000
        FF00FF0008E1FF00FF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFBCBCBCD6D6D6CFCFCFC9C9C9C5C5C5C0C0C0BFBFBFB9B9B9BDBDBDFF00FFFF
        00FFFF00FF474747FF00FF939393FF00FF535353FF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFD7A7A1FFE7D9FFD7C6FFCCBAFFC1AFFEBAA4FEB198FFAB90F69A
        82FF00FFFF00FFFF00FFFF00FF0000030007E1FF00FF0008E1000264FF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFBEBEBEE0E0E0D7D7D7D0D0D0CACACAC5C5C5
        C1C1C1C1C1C1BBBBBBFF00FFFF00FFFF00FFFF00FF595959939393FF00FF9393
        93656565FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFEBDDFFDDCCFF
        D4C0FFC9B5FFC0A9FFB79EE79684F69A82FF00FFFF00FFFF00FFFF00FF000000
        FF00FFFF00FFFF00FF0004D6FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1
        C1E4E4E4DBDBDBD4D4D4D0D0D0CBCBCBC7C7C7B5B5B5BEBEBEFF00FFFF00FFFF
        00FFFF00FF575757FF00FFFF00FFFF00FF909090FF00FFFF00FFFF00FFFF00FF
        FF00FFC08886D8ABA5D7A49ED7A198D79D93D7978FD79589D38C82F69A82FF00
        FFFF00FFFF00FFFF00FFFF00FF0000000000000000000000000002510004E0FF
        00FFFF00FFFF00FFFF00FFAFAFAFC3C3C3BDBDBDB9B9B9B6B6B6B4B4B4B2B2B2
        AEAEAEBEBEBEFF00FFFF00FFFF00FFFF00FFFF00FF3F3F3F4444443E3E3E4242
        425D5D5D808080FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FF0000C00002E1FF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF747474818181}
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 3
      OnClick = btnImprimirClick
    end
  end
  inherited pnlDados: TPanel
    Width = 1210
    Height = 459
    ExplicitWidth = 1214
    ExplicitHeight = 474
    inherited pgcManutencao: TPageControl
      Width = 1210
      Height = 456
      ExplicitWidth = 1210
      ExplicitHeight = 470
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1202
        ExplicitHeight = 428
        inherited pnlDadosPrincipais: TPanel
          Width = 1202
          Height = 428
          ExplicitWidth = 1202
          ExplicitHeight = 442
          object pnlPesquisaPlanoContas: TPanel
            Left = 2
            Top = 2
            Width = 1198
            Height = 65
            Margins.Top = 0
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlFiltro'
            ShowCaption = False
            TabOrder = 0
            object rgFiltrarLocalizar: TRadioGroup
              AlignWithMargins = True
              Left = 390
              Top = 2
              Width = 91
              Height = 58
              Margins.Top = 0
              Align = alLeft
              Caption = '| Op'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ItemIndex = 0
              Items.Strings = (
                'Filtrar'
                'Localizar')
              ParentFont = False
              TabOrder = 2
            end
            object grpPesquisa: TGroupBox
              AlignWithMargins = True
              Left = 487
              Top = 2
              Width = 435
              Height = 58
              Margins.Top = 0
              Align = alLeft
              Caption = '| Pesquisa R'#225'pida |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              DesignSize = (
                435
                58)
              object edtFiltro: TcxTextEdit
                Left = 5
                Top = 25
                Anchors = [akLeft, akTop, akRight]
                Properties.CharCase = ecUpperCase
                Properties.OnChange = edtFiltroPropertiesChange
                TabOrder = 0
                Width = 423
              end
            end
            object GroupBox16: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 2
              Width = 267
              Height = 58
              Margins.Top = 0
              Align = alLeft
              Caption = '| Per'#237'odo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object Label23: TLabel
                Left = 10
                Top = 15
                Width = 56
                Height = 13
                Caption = 'Data  Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label25: TLabel
                Left = 137
                Top = 15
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
              object edtDataInicial: TJvDateEdit
                Left = 10
                Top = 30
                Width = 121
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
              end
              object edtDataFinal: TJvDateEdit
                Left = 137
                Top = 30
                Width = 121
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
              end
            end
            object btnFiltrar: TBitBtn
              AlignWithMargins = True
              Left = 278
              Top = 5
              Width = 106
              Height = 55
              Align = alLeft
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
              TabOrder = 1
              OnClick = btnFiltrarClick
            end
            object GroupBox1: TGroupBox
              AlignWithMargins = True
              Left = 928
              Top = 2
              Width = 261
              Height = 58
              Margins.Top = 0
              Align = alClient
              Caption = '| Exibir |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 4
              ExplicitWidth = 265
              object chkReceita: TcxCheckBox
                Left = 2
                Top = 34
                Caption = 'Receitas'
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkReceitaPropertiesEditValueChanged
                State = cbsChecked
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 2
              end
              object chkDespesas: TcxCheckBox
                Left = 126
                Top = 34
                Caption = 'Despesas'
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkDespesasPropertiesEditValueChanged
                State = cbsChecked
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 3
              end
              object chkMostrarZerados: TcxCheckBox
                Left = 2
                Top = 15
                Caption = 'Mostrar Zerados'
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkMostrarZeradosPropertiesEditValueChanged
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
              end
              object chkMovBanc: TcxCheckBox
                Left = 126
                Top = 15
                Caption = 'Mostrar Mov. Banc'#225'ria'
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkDespesasPropertiesEditValueChanged
                State = cbsChecked
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 1
              end
            end
          end
          object pgcSaldoRealizado: TPageControl
            Left = 2
            Top = 67
            Width = 1194
            Height = 358
            ActivePage = tsAnalitico
            Align = alClient
            TabOrder = 1
            OnChange = pgcSaldoRealizadoChange
            ExplicitWidth = 1198
            ExplicitHeight = 373
            object tsSintetico: TTabSheet
              Caption = 'Sint'#233'tico'
              object pnlSintetico: TPanel
                Left = 0
                Top = 0
                Width = 1190
                Height = 345
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlSintetico'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object cxDBTreeList1: TcxDBTreeList
                  Left = 2
                  Top = 2
                  Width = 1186
                  Height = 341
                  Align = alClient
                  Bands = <
                    item
                    end>
                  DataController.DataSource = DMMovContaRealizado.dsSALDO_PLNO_CONTAS_REALIZADO
                  DataController.ImageIndexField = 'CONTA_CODIGO'
                  DataController.ParentField = 'CONTA_PAI'
                  DataController.KeyField = 'CONTA_CODIGO'
                  DataController.StateIndexField = 'CONTA_CODIGO'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Navigator.Buttons.CustomButtons = <>
                  Navigator.Buttons.Insert.Visible = False
                  Navigator.Buttons.Append.Visible = True
                  Navigator.Buttons.Delete.Visible = False
                  Navigator.Buttons.Edit.Visible = False
                  Navigator.Buttons.Cancel.Visible = False
                  Navigator.Buttons.SaveBookmark.Visible = False
                  Navigator.Buttons.GotoBookmark.Visible = False
                  Navigator.InfoPanel.Visible = True
                  Navigator.Visible = True
                  OptionsBehavior.IncSearch = True
                  OptionsData.Editing = False
                  OptionsData.Deleting = False
                  OptionsSelection.CellSelect = False
                  OptionsView.ColumnAutoWidth = True
                  OptionsView.Indicator = True
                  OptionsView.TreeLineStyle = tllsSolid
                  ParentFont = False
                  PopupMenus.ColumnHeaderMenu.UseBuiltInMenu = True
                  PopupMenus.FooterMenu.UseBuiltInMenu = True
                  PopupMenus.GroupFooterMenu.UseBuiltInMenu = True
                  Preview.Visible = True
                  RootValue = -1
                  ScrollbarAnnotations.CustomAnnotations = <>
                  Styles.Content = cxstylCor1
                  Styles.Selection = cxstylCorSel
                  Styles.ContentEven = cxstylCor2
                  TabOrder = 0
                  object cxDBTreeList1CONTA_ID: TcxDBTreeListColumn
                    DataBinding.FieldName = 'CONTA_ID'
                    Width = 80
                    Position.ColIndex = 2
                    Position.RowIndex = 0
                    Position.BandIndex = 0
                    Summary.FooterSummaryItems = <>
                    Summary.GroupFooterSummaryItems = <>
                  end
                  object cxDBTreeList1CONTA_CODIGO: TcxDBTreeListColumn
                    DataBinding.FieldName = 'CONTA_CODIGO'
                    Width = 181
                    Position.ColIndex = 0
                    Position.RowIndex = 0
                    Position.BandIndex = 0
                    Summary.FooterSummaryItems = <>
                    Summary.GroupFooterSummaryItems = <>
                  end
                  object cxDBTreeList1CONTA_DESC: TcxDBTreeListColumn
                    DataBinding.FieldName = 'CONTA_DESC'
                    Width = 625
                    Position.ColIndex = 1
                    Position.RowIndex = 0
                    Position.BandIndex = 0
                    Summary.FooterSummaryItems = <>
                    Summary.GroupFooterSummaryItems = <>
                  end
                  object cxDBTreeList1CONTA_TIPO: TcxDBTreeListColumn
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Items = <
                      item
                        Description = 'ATIVO'
                        ImageIndex = 0
                        Value = 'A'
                      end
                      item
                        Description = 'PASSIVO'
                        Value = 'P'
                      end
                      item
                        Description = 'RECEITAS'
                        Value = 'R'
                      end
                      item
                        Description = 'DESPESAS'
                        Value = 'D'
                      end>
                    DataBinding.FieldName = 'CONTA_TIPO'
                    Width = 150
                    Position.ColIndex = 3
                    Position.RowIndex = 0
                    Position.BandIndex = 0
                    Summary.FooterSummaryItems = <>
                    Summary.GroupFooterSummaryItems = <>
                  end
                  object cxDBTreeList1CONTA_VALOR: TcxDBTreeListColumn
                    Styles.Content = cxstylCor3
                    DataBinding.FieldName = 'CONTA_VALOR'
                    Width = 136
                    Position.ColIndex = 4
                    Position.RowIndex = 0
                    Position.BandIndex = 0
                    Summary.FooterSummaryItems = <>
                    Summary.GroupFooterSummaryItems = <>
                  end
                end
              end
            end
            object tsAnalitico: TTabSheet
              Caption = 'Anal'#237'tico'
              ImageIndex = 1
              object pnlAnalitico: TPanel
                Left = 0
                Top = 0
                Width = 1190
                Height = 345
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlAnalitico'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object cxgrdCadastro: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1186
                  Height = 341
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  object cxgrdCadastroDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    ScrollbarAnnotations.CustomAnnotations = <>
                    DataController.DataModeController.SmartRefresh = True
                    DataController.DataSource = DMMovContaRealizado.dsLISTA_MOV_CONTA_REALIZADO
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoGroupsAlwaysExpanded]
                    DataController.Summary.DefaultGroupSummaryItems = <
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'VALOR'
                        Column = cxgrdCadastroDBTableView1VALOR
                      end
                      item
                        Format = ',0'
                        Kind = skCount
                        Position = spFooter
                        FieldName = 'COD_DOC'
                        Column = cxgrdCadastroDBTableView1COD_DOC
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        Position = spFooter
                        FieldName = 'VALOR'
                        Column = cxgrdCadastroDBTableView1VALOR
                      end>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'AGRUPAR'
                        Column = cxgrdCadastroDBTableView1COD_DOC
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'VALOR'
                        Column = cxgrdCadastroDBTableView1VALOR
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsCustomize.ColumnsQuickCustomization = True
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Editing = False
                    OptionsData.Inserting = False
                    OptionsSelection.CellSelect = False
                    OptionsView.Footer = True
                    OptionsView.GroupByBox = False
                    OptionsView.GroupFooters = gfVisibleWhenExpanded
                    OptionsView.Indicator = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    Styles.Selection = cxstylCorSel
                    object cxgrdCadastroDBTableView1COD_DOC: TcxGridDBColumn
                      DataBinding.FieldName = 'COD_DOC'
                    end
                    object cxgrdCadastroDBTableView1DOCUMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'DOCUMENTO'
                      Width = 86
                    end
                    object cxgrdCadastroDBTableView1COD_PESSOA: TcxGridDBColumn
                      DataBinding.FieldName = 'COD_PESSOA'
                      Width = 93
                    end
                    object cxgrdCadastroDBTableView1RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'RSOCIAL_NOME'
                      Width = 187
                    end
                    object cxgrdCadastroDBTableView1DT_EMISSAO: TcxGridDBColumn
                      Caption = 'Dt. Inclus'#227'o'
                      DataBinding.FieldName = 'DT_EMISSAO'
                      Width = 73
                    end
                    object cxgrdCadastroDBTableView1DT_VENCIMENTO: TcxGridDBColumn
                      Caption = 'Dt. Vcto'
                      DataBinding.FieldName = 'DT_VENCIMENTO'
                      Width = 73
                    end
                    object cxgrdCadastroDBTableView1MOVR_DT_EMISSAO: TcxGridDBColumn
                      Caption = 'Dt. Pgto'
                      DataBinding.FieldName = 'MOVR_DT_EMISSAO'
                      Width = 73
                    end
                    object cxgrdCadastroDBTableView1VALOR: TcxGridDBColumn
                      Caption = 'Valor Pago'
                      DataBinding.FieldName = 'VALOR'
                      Styles.Content = cxstylCor3
                      Width = 115
                    end
                    object cxgrdCadastroDBTableView1MCR_SISTEMA: TcxGridDBColumn
                      Caption = 'Tipo'
                      DataBinding.FieldName = 'MCR_SISTEMA'
                      Width = 35
                    end
                    object cxgrdCadastroDBTableView1MOVR_TIPO: TcxGridDBColumn
                      Caption = 'Tipo Doc.'
                      DataBinding.FieldName = 'MOVR_TIPO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Items = <
                        item
                          Description = 'RECEITAS'
                          ImageIndex = 0
                          Value = 'R'
                        end
                        item
                          Description = 'DESPESAS'
                          Value = 'D'
                        end>
                      GroupIndex = 0
                      Width = 110
                    end
                    object cxgrdCadastroDBTableView1MOVR_DOC_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'MOVR_DOC_ORIGEM'
                      Width = 106
                    end
                    object cxgrdCadastroDBTableView1MOVR_DOC_ID_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'MOVR_DOC_ID_ORIGEM'
                      Width = 92
                    end
                    object cxgrdCadastroDBTableView1MOVR_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'MOVR_ORIGEM'
                      Width = 124
                    end
                    object cxgrdCadastroDBTableView1MOVR_ID_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'MOVR_ID_ORIGEM'
                      Width = 89
                    end
                    object cxgrdCadastroDBTableView1MOVR_MOVIMENTO_CONTA: TcxGridDBColumn
                      DataBinding.FieldName = 'MOVR_MOVIMENTO_CONTA'
                    end
                    object cxgrdCadastroDBTableView1AGRUPAR: TcxGridDBColumn
                      DataBinding.FieldName = 'AGRUPAR'
                      Visible = False
                      GroupIndex = 1
                      IsCaptionAssigned = True
                    end
                    object cxgrdCadastroDBTableView1MOVR_SEQUENCIA: TcxGridDBColumn
                      DataBinding.FieldName = 'MOVR_SEQUENCIA'
                    end
                  end
                  object cxgrdCadastroLevel1: TcxGridLevel
                    GridView = cxgrdCadastroDBTableView1
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
