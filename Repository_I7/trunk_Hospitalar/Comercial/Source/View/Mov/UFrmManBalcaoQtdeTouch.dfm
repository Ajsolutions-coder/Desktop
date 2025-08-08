inherited frmManBalcaoQtdeTouch: TfrmManBalcaoQtdeTouch
  Caption = 'PDV Touch - Manuten'#231#227'o de Quantidade'
  ClientHeight = 486
  ClientWidth = 381
  ExplicitWidth = 387
  ExplicitHeight = 515
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 431
    Width = 381
    Height = 55
    ExplicitTop = 431
    ExplicitWidth = 381
    ExplicitHeight = 55
    inherited btnFechar: TBitBtn
      Left = 249
      Top = 63
      Enabled = False
      Visible = False
      ExplicitLeft = 249
      ExplicitTop = 63
    end
    inherited btnCancelar: TBitBtn
      Left = 257
      Top = 73
      Height = 51
      Caption = 'Sair [ESC]'
      Enabled = False
      TabStop = False
      Visible = False
      OnClick = nil
      ExplicitLeft = 257
      ExplicitTop = 73
      ExplicitHeight = 51
    end
    inherited btnConfirmar: TBitBtn
      Left = 257
      Top = 2
      Height = 51
      Align = alRight
      Layout = blGlyphTop
      Spacing = 2
      ExplicitLeft = 257
      ExplicitTop = 2
      ExplicitHeight = 51
    end
    object btnExcluir: TBitBtn
      Left = 135
      Top = 2
      Width = 122
      Height = 51
      Align = alRight
      Caption = 'Excluir [F10]'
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
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAA6BF0
        B477F0BA7FF0B77BEFB276F0AD6EEEAC6DEFAF6FEEAC6DFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FF9292929999999C9C9C9B9B9B989898959595939393959595939393FF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFF6CE97FAE2B1FAE2B1F8D7A3F4CA92F0BC81EFB073EFAF
        6FF2B77AF3C086F4C58BF2BF84EFAF72EEAC6DFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9CBCBCBCBCBCBC5C5C5BCBCBC
        B2B2B2AAAAAA9595959B9B9BA0A0A0A3A3A39F9F9F969696939393FF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFAE2B1FFFCD4FEF7CEFB
        E5B6F8D7A3F3C991F7BF86F4B175F0AD6EFFBF8BFFCC9FFFD9ADFFE2B4FBE5B6
        F3C187EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5
        B5DBDBDBD8D8D8CECECEC5C5C5BBBBBBB8B8B8ADADAD959595A7A7A7B0B0B0B6
        B6B6B8B8B8B8B8B8A1A1A1939393FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFCF2C6FFFFD8FEF3C9FBE5B5F8D7A3F8CB95D0C284E2C18AF4C0
        8F7EAD5558A54182B763E9E1B4FFF7CFFFF6CAF2BC82EEAC6DFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFBFBFBFDDDDDDD6D6D6CDCDCDC5C5C5BFBFBF
        A5A5A5B1B1B1B0B0B09595958F8F8F9B9B9BB5B5B5C3C3C3C1C1C19E9E9E9393
        93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF6D09AFFFFD9FEF7CEFA
        E5B6F7D7A4FFCE9CA4BB6F3199283C9C2D007B000079000078001F931BD3E5B4
        FFFFE0F8DAA9EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAAAA
        AADDDDDDD8D8D8CDCDCDC5C5C5C4C4C4B3B3B39797978888886060605F5F5F5E
        5E5E818181B4B4B4CACACAB1B1B1939393FF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFEEAB6CEEA969F4CA92FEF2C6FCEFC2F7DAA6FFCB97BAC07B018002007B
        00017F010481030D890B00760033A02EFBFCE0FAD4A0EEAC6DFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FF939393919191A6A6A6D5D5D5D3D3D3C6C6C6C2C2C2
        B8B8B86E6E6E6060606363636767677272725D5D5D898989C9C9C9AEAEAE9393
        93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAB6CEEAA6BEDA667EFB476F6
        D39EFAE2B1FFDEB0C9CE91068305007B000A8609B1DAABEBF6E9EEAC6D028103
        99C174FEB781EEAC6DEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9393939292
        92909090989898ACACACCBCBCBCDCDCDC0C0C07676766060606E6E6EB1B1B1CA
        CACAA8A8A8666666858585A2A2A2939393939393FF00FFFF00FFFF00FFFF00FF
        FF00FFEEAD6FEFAF72EEAD6FEEAA6BEEA969EFAF6FF8BD86D3CC930281030078
        000079006DBD6AFBFEFAFFFFFF7DC5794A9A2FFAB57EEEAA6BEEAC6DFF00FFFF
        00FFFF00FFFF00FFFF00FF949494969696949494929292919191959595A2A2A2
        C1C1C17272725E5E5E5F5F5F9E9E9ED3D3D3D6D6D68989895252529F9F9F9292
        92939393FF00FFFF00FFFF00FFFF00FFFF00FFF2B57AF3B780F2B67EF2B57BF2
        B278F0B176F4AD72E3BC8745A74145A9424FAF4C67B760E7F3E2FFFFFFFFFFFF
        B1CC95E5B174EEAA6BEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9B9E9E
        9E9C9C9C9B9B9B9A9A9A989898989898C2C2C2A2A2A29090909393939A9A9AC6
        C6C6D6D6D6D6D6D6989898939393929292939393FF00FFFF00FFFF00FFFF00FF
        EEAC6DF6C08CF7C190F7C08EF6BF8BF6BD89F4BC87F7BB84E2C693FAF6EDFFFF
        FFFFFFFFEEF4E9CAE6C5C0E2BCB1DCADC7D3A3F3B67DEEAB6CEEAC6DFF00FFFF
        00FFFF00FFFF00FF939393A4A4A4A6A6A6A5A5A5A4A4A4A3A3A3A1A1A1A1A1A1
        A0A0A0CDCDCDD6D6D6D6D6D6CECECEC3C3C3C1C1C1BBBBBBB7B7B79C9C9C9393
        93939393FF00FFFF00FFFF00FFFF00FFF2B278FBCBA1FBCBA1FBC99EFAC99CFA
        C699F8C598FFC698CBC48B62B65BFFFFFFFFFFFFA3D59E0D880C038003007B00
        429D30FEC295F0B073F0B073FF00FFFF00FFFF00FFFF00FF9A9A9AAFAFAFAFAF
        AFAEAEAEACACACABABABAAAAAAADADADB4B4B4A8A8A8D6D6D6D6D6D6B6B6B672
        72726666666060608B8B8BABABAB979797979797FF00FFFF00FFFF00FFFF00FF
        F4C08BFED8B2FCD4ADFCD3ABFCD0A9FCD0A9FCD0A9FFCEA6F7D5B221921A66BA
        63FFFFFFFFFFFF83C67E007B00007B00379C2CFECCA4F4B57DF4B57DFF00FFFF
        00FFFF00FFFF00FFA3A3A3B7B7B7B5B5B5B4B4B4B3B3B3B3B3B3B3B3B3B3B3B3
        C2C2C2818181ABABABD6D6D6D6D6D6ABABAB606060606060898989B1B1B19D9D
        9D9D9D9DFF00FFFF00FFFF00FFFF00FFFAD1A3FFE2BCFEDEB7FEDDB6FEDCB5FE
        DAB4FED9B2FED7AFFFDEC28BBF7200790038A13462B75E1F951E017E01007B00
        2F9927FCD5B4F8BD8AF8BD8AEEAC6DFF00FFFF00FFFF00FFAFAFAFBCBCBCB9B9
        B9B9B9B9B8B8B8B8B8B8B7B7B7B6B6B6C6C6C6AEAEAE5F5F5F8D8D8D9F9F9F82
        8282636363606060878787B7B7B7A4A4A4A4A4A4939393FF00FFFF00FFEFB274
        FEE7BFFEEDC5FEEAC2FEE9C0FEE7BFFEE5BDFEE5BDFEE3BBFFE2BCFBE9CB39A0
        31007300007600007B00007B000A8709269721F8DDBCFCC99AFCC99AEEAC6DFF
        00FFFF00FF979797BCBCBCBFBFBFBEBEBEBDBDBDBCBCBCBCBCBCBCBCBCBBBBBB
        BCBCBCC0C0C08C8C8C5C5C5C5D5D5D6060606060606F6F6F848484B9B9B9ADAD
        ADADADAD939393FF00FFFF00FFF3BF84FFF7CFFFF7CFFFF6CCFFF2CAFFF2C9FF
        F0C7FFEFC7FFEEC6FEEDC4FFEDCAE9E9C252AD48138B110986083FA436CADEB1
        7EBF6CEEE2BAFFD7ABFFD7ABEEAC6DFF00FFFF00FFA0A0A0C3C3C3C3C3C3C2C2
        C2C1C1C1C1C1C1C0C0C0C0C0C0C0C0C0BEBEBEC1C1C1C3C3C39696967777776E
        6E6E8E8E8EBEBEBEA4A4A4B4B4B4B5B5B5B5B5B5939393FF00FFFF00FFF6D09A
        FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFF8D1FFF8D0FFF8D0FFF7CFFFF6CCFFF8
        D1FFF8DAF0F0CCEAEEC6FFF3D4FFF2D0FFF2D0FCEDC7FCE6BBFCE6BBEEAC6DFF
        00FFFF00FFAAAAAAC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C4C4C4C4C4C4C4C4C4
        C3C3C3C2C2C2C4C4C4CECECEC8C8C8C6C6C6CCCCCCC4C4C4C4C4C4BFBFBFBABA
        BABABABA939393FF00FFFF00FFFAE2B1FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FF
        FBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFED5FFFFD9FFFFDCFFFFD9FFFFD9FFFCD4
        FFF8D0FFF7CFFEF3C9FEF3C9F2B77AFF00FFFF00FFB5B5B5C7C7C7C5C5C5C5C5
        C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6C7C7C7C8C8C8C7
        C7C7C7C7C7C5C5C5C4C4C4C3C3C3C0C0C0C0C0C09B9B9BFF00FFFF00FFFBEABD
        FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFCD4FFFED5FFFFD9FFFFD9FCF2
        C6F7D499F4C481F4C481F6D095FBE6B6FFF6CCFFFFD8FFFED5FFFED5F3C086FF
        00FFFF00FFBBBBBBC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6
        C7C7C7C7C7C7BFBFBFAAAAAA9F9F9F9F9F9FA8A8A8B8B8B8C2C2C2C7C7C7C6C6
        C6C6C6C6A0A0A0FF00FFFF00FFF4CA92FEFBD3FFFFD9FFFFD8FFFED5FFFCD4FF
        FBD3FEF7CEFBEBBBF8D9A1F3C07EEEA75CEB9D4EEB9D4EEB9D4EEBA159EFAF6F
        F8C188FCD9A7FFF2C9FFF2C9F3C991FF00FFFF00FFA6A6A6C4C4C4C7C7C7C7C7
        C7C6C6C6C5C5C5C5C5C5C2C2C2BABABAAEAEAE9D9D9D8B8B8B83838383838383
        8383898989959595A3A3A3B2B2B2C1C1C1C1C1C1A5A5A5FF00FFFF00FFFF00FF
        F0BA7FF6CE97F4CB95F4C68FF3C28AF2BD83EFB274EEA965EDA45CEDA058EDA1
        55EDA154EDA154EDA359EEAA69F3B579F8BD86FABC84FBC48CF7BF86F8BD86FF
        00FFFF00FFFF00FF9C9C9CA9A9A9A7A7A7A5A5A5A2A2A29F9F9F9797978F8F8F
        8B8B8B8989898787878787878787878989899191919B9B9BA2A2A2A2A2A2A6A6
        A6A2A2A2A2A2A2FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEDA355EEA762F0B073F8BC83
        FAC089FAC088FABF87FABF87F8BD86FF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8787878E
        8E8E979797A1A1A1A4A4A4A4A4A4A3A3A3A3A3A3A2A2A2FF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFF4B67AFAC088FAC088FAC088FAC088FAC088FAC089FF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9C9C9CA4A4A4A4A4A4A4A4A4A4A4
        A4A4A4A4A4A4A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FAC088FAC088FAC088FAC088FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFA4A4A4A4A4A4A4A4A4A4A4A4FF00FFFF00FF}
      Layout = blGlyphTop
      NumGlyphs = 2
      ParentFont = False
      Spacing = 2
      TabOrder = 3
      OnClick = btnExcluirClick
    end
  end
  inherited pnlDados: TPanel
    Width = 381
    Height = 431
    ExplicitWidth = 381
    ExplicitHeight = 431
    inherited pgcManutencao: TPageControl
      Width = 377
      Height = 427
      ExplicitWidth = 377
      ExplicitHeight = 427
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 369
        ExplicitHeight = 399
        inherited pnlDadosPrincipais: TPanel
          Width = 369
          Height = 399
          ExplicitWidth = 369
          ExplicitHeight = 399
          object pnlFoto: TPanel
            Left = 2
            Top = 2
            Width = 295
            Height = 292
            Align = alLeft
            TabOrder = 0
            object imgFoto: TImage
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 287
              Height = 194
              Align = alClient
              Center = True
              Proportional = True
              Stretch = True
              OnClick = imgFotoClick
              ExplicitLeft = 3
              ExplicitTop = 2
              ExplicitWidth = 379
              ExplicitHeight = 210
            end
            object pnlDescricao: TPanel
              Left = 1
              Top = 201
              Width = 293
              Height = 90
              Align = alBottom
              TabOrder = 0
              object lblDescricao: TLabel
                Left = 1
                Top = 1
                Width = 291
                Height = 88
                Align = alClient
                Alignment = taCenter
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                Layout = tlCenter
                ExplicitWidth = 4
                ExplicitHeight = 16
              end
            end
          end
          object pnlBotoes: TPanel
            Left = 297
            Top = 2
            Width = 70
            Height = 292
            Align = alClient
            TabOrder = 1
            ExplicitLeft = 299
            ExplicitTop = 0
            object btnDiminui5: TBitBtn
              Left = 1
              Top = 1
              Width = 68
              Height = 48
              Align = alTop
              Caption = '-5'
              Font.Charset = ANSI_CHARSET
              Font.Color = clRed
              Font.Height = -37
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              OnClick = btnDiminui5Click
            end
            object btnDiminui3: TBitBtn
              Left = 1
              Top = 49
              Width = 68
              Height = 48
              Align = alTop
              Caption = '-3'
              Font.Charset = ANSI_CHARSET
              Font.Color = clRed
              Font.Height = -37
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              OnClick = btnDiminui3Click
            end
            object btnDiminui1: TBitBtn
              Left = 1
              Top = 97
              Width = 68
              Height = 48
              Align = alTop
              Caption = '-1'
              Font.Charset = ANSI_CHARSET
              Font.Color = clRed
              Font.Height = -37
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              OnClick = btnDiminui1Click
            end
            object btnAumenta1: TBitBtn
              Left = 1
              Top = 145
              Width = 68
              Height = 48
              Align = alTop
              Caption = '+1'
              Font.Charset = ANSI_CHARSET
              Font.Color = clGreen
              Font.Height = -37
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              NumGlyphs = 2
              ParentFont = False
              Spacing = 0
              TabOrder = 3
              OnClick = btnAumenta1Click
            end
            object btnAumenta3: TBitBtn
              Left = 1
              Top = 193
              Width = 68
              Height = 48
              Align = alTop
              Caption = '+3'
              Font.Charset = ANSI_CHARSET
              Font.Color = clGreen
              Font.Height = -37
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              NumGlyphs = 2
              ParentFont = False
              Spacing = 0
              TabOrder = 4
              OnClick = btnAumenta3Click
            end
            object btnAumenta5: TBitBtn
              Left = 1
              Top = 241
              Width = 68
              Height = 48
              Align = alTop
              Caption = '+5'
              Font.Charset = ANSI_CHARSET
              Font.Color = clGreen
              Font.Height = -37
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              Spacing = 0
              TabOrder = 5
              OnClick = btnAumenta5Click
            end
          end
          object pnl1: TPanel
            Left = 2
            Top = 294
            Width = 365
            Height = 103
            Align = alBottom
            TabOrder = 2
            object grpObservacao: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 357
              Height = 95
              Align = alClient
              Caption = '| Observa'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object mmoObservacao: TcxMemo
                AlignWithMargins = True
                Left = 5
                Top = 18
                Align = alClient
                Properties.CharCase = ecUpperCase
                Properties.MaxLength = 500
                Properties.ReadOnly = False
                TabOrder = 0
                Height = 72
                Width = 347
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 232
    Top = 384
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 168
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 383
    PixelsPerInch = 96
  end
end
