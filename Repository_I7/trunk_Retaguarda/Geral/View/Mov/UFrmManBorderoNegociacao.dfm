inherited frmManBorderoNegociacao: TfrmManBorderoNegociacao
  Caption = 'Manuten'#231#227'o de Border'#244's de Negocia'#231#227'o'
  ClientHeight = 744
  ClientWidth = 1068
  OnClose = FormClose
  ExplicitTop = -222
  ExplicitWidth = 1074
  ExplicitHeight = 773
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 698
    Width = 1068
    ExplicitTop = 698
    ExplicitWidth = 1068
    inherited btnFechar: TBitBtn
      Left = 936
      ExplicitLeft = 936
    end
    inherited btnCancelar: TBitBtn
      Left = 811
      ExplicitLeft = 811
    end
    inherited btnConfirmar: TBitBtn
      Left = 935
      ExplicitLeft = 935
    end
  end
  inherited pnlDados: TPanel
    Width = 1068
    Height = 698
    ExplicitWidth = 1068
    ExplicitHeight = 698
    inherited pgcManutencao: TPageControl
      Width = 1064
      Height = 694
      ExplicitWidth = 1064
      ExplicitHeight = 694
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1056
        ExplicitHeight = 666
        inherited pnlDadosPrincipais: TPanel
          Width = 1056
          Height = 666
          ExplicitWidth = 1056
          ExplicitHeight = 666
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1052
            Height = 51
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 363
              Top = 7
              Width = 33
              Height = 13
              Caption = 'Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 15
              Top = 7
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 138
              Top = 7
              Width = 64
              Height = 13
              Caption = 'Data Emiss'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 259
              Top = 7
              Width = 31
              Height = 13
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 469
              Top = 7
              Width = 97
              Height = 13
              Caption = 'Nome / Raz'#227'o Social'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtBDN_ID: TcxDBTextEdit
              Left = 15
              Top = 22
              DataBinding.DataField = 'BDN_ID'
              DataBinding.DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 117
            end
            object dbedtBDN_DT_EMISSAO: TJvDBDateEdit
              Left = 138
              Top = 22
              Width = 115
              Height = 21
              DataField = 'BDN_DT_EMISSAO'
              DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
              ReadOnly = True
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
              TabOrder = 1
              DisabledTextColor = clWindowText
            end
            object dbcbbBDN_STATUS: TJvDBComboBox
              Left = 259
              Top = 22
              Width = 98
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'BDN_STATUS'
              DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'ABERTO'
                'FECHADO'
                'CANCELADO')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'F'
                'C')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbBDN_CLIENTE: TJvDBComboEdit
              Left = 363
              Top = 22
              Width = 100
              Height = 21
              DataField = 'BDN_CLIENTE'
              DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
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
              ParentFont = False
              TabOrder = 3
              OnButtonClick = dbcbbBDN_CLIENTEButtonClick
              OnExit = dbcbbBDN_CLIENTEExit
              OnKeyDown = dbcbbBDN_CLIENTEKeyDown
              DisabledTextColor = clWindowText
            end
            object edtRazaoSocial: TcxTextEdit
              Left = 469
              Top = 22
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.TextColor = clBlack
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBlack
              TabOrder = 4
              Width = 573
            end
          end
          object pnlRecebimento: TPanel
            Left = 2
            Top = 53
            Width = 1052
            Height = 259
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            ShowCaption = False
            TabOrder = 1
            object pnlControleRecebimentos: TPanel
              Left = 2
              Top = 223
              Width = 1048
              Height = 34
              Align = alBottom
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlControleRecebimentos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowCaption = False
              TabOrder = 0
              object btnExcluir: TBitBtn
                Left = 173
                Top = 2
                Width = 112
                Height = 30
                Align = alLeft
                Caption = 'Excluir [F9]'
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
                NumGlyphs = 2
                ParentFont = False
                Spacing = 2
                TabOrder = 1
                OnClick = btnExcluirClick
              end
              object btnSelecionar: TBitBtn
                Left = 2
                Top = 2
                Width = 171
                Height = 30
                Align = alLeft
                Caption = 'Sel. Recebimentos [F8]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  B60D0000424DB60D000000000000360000002800000030000000180000000100
                  180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FF92635DA46769A46769A46769A46769A46769A46769A46769A46769A467
                  69A46769A46769A46769A46769A46769A46769A46769A46769A46769FF00FFFF
                  00FFFF00FFFF00FFFF00FF8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C
                  8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C
                  8C8C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF92635DFEDCB6FEDCB6FEDCB6FE
                  D7ADFED7ADFED4A6FED4A6FED4A6FED09EFED09EFED09EFED09EFECB96FECB96
                  FECB96FECB96FECB969F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                  E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E1D5D5D5D5D5D5D5D5D5D5
                  D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                  FF00FF92635DFEE0BDFEDCB6FEDCB6FEDCB6FED7ADFED7ADFED7ADFED4A6FED4
                  A6FED09EFED09EFED09EFED09EFED09EFECB96FECB96FECB969F6F60FF00FFFF
                  00FFFF00FFFF00FFFF00FF939393E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5
                  D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5
                  D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF936560FEE1C1FEE0BDFEE0BDFE
                  DCB6FEDCB6FED7ADFED7ADFED4A6FED4A6FED4A6FED4A6008100FED09EFED09E
                  FECB96FED09EFECB969F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                  E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E18C
                  8C8CD5D5D5D5D5D5D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                  FF00FF92635DFEE1C1FEE1C1FEE0BDFEE0BDFEDCB6FEDCB6FED8AEFED8AEFED7
                  ADFED4A6008100008100008100FED09EFED09EFECB96FECB969F6F60FF00FFFF
                  00FFFF00FFFF00FFFF00FF939393E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5D5D5
                  E1E1E1D5D5D5D5D5D5D5D5D58C8C8C8C8C8C8C8C8CD5D5D5D5D5D5D5D5D5D5D5
                  D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF936560FEE6CDFEE1C1D58127D5
                  8127D58127D58127D58127D58127FED7AD008100327725648E43008100548437
                  FED09EFED09EFED09E9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                  E1E1E1E19A9A9A9393939A9A9A9A9A9A9A9A9A9A9A9AE1E1E18C8C8CA2A2A2B9
                  B9B98C8C8CB0B0B0D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                  FF00FF936560FEE9CFFEE6CDFEE1C1FEE1C1FEE0BDFEE0BDFEE0BDFEDCB6FEDC
                  B6008100F6D3A7FED7ADAFB174008100008100FED09EFED09E9F6F60FF00FFFF
                  00FFFF00FFFF00FFFF00FF939393E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1
                  E1E1E1E1E1E1E1E1E18C8C8CD5D5D5E1E1E1AEAEAE8C8C8C8C8C8CD5D5D5D5D5
                  D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF9F6F60FEEAD4FEEAD4FEE6CDFE
                  E6CDFEE1C1FEE1C1FEE0BDFEE0BDFEDCB6FEDCB6FED8AEFED7ADFED7ADEECE9E
                  008100008100FED09E9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF9A9A9AE9E9
                  E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5
                  D5D5E1E1E1D5D5D58C8C8C8C8C8CD5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                  FF00FF9F6F60FFEBD8FEEAD4FEE9CFFEE6CDFEE6CDFEE1C1FEE1C1FEE0BDFEDE
                  BCFEDCB6FED8AEFEDCB6FED7ADFED7ADFED7ADFED4A6FED09E9F6F60FF00FFFF
                  00FFFF00FFFF00FFFF00FF9A9A9AE9E9E9E9E9E9E1E1E1E9E9E9E1E1E1E1E1E1
                  E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E1D5D5
                  D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFA17265FFEBD8FFEBD8FEEAD4FE
                  EAD4FEE6CDFEE6CDFEE1C1FEE6CDFEDEBCFEDEBCFEDEBC008100FEDCB6FED7AD
                  FED7ADFED7ADFED4A69F6F60FF00FFFF00FFFF00FFFF00FFFF00FF9A9A9AE9E9
                  E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E18C
                  8C8CD5D5D5E1E1E1D5D5D5D5D5D5E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                  FF00FFA17265FEF2E5FFEBD8FFEBD8FEEAD4FEEAD4FEE6CDFEE6CDFEE1C1FEE1
                  C1FEE1C1008100008100008100FEDCB6FED7ADFED7ADFED7AD9F6F60FF00FFFF
                  00FFFF00FFFF00FFFF00FF9A9A9AE9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E9E9E9
                  E1E1E1E1E1E1E1E1E1E1E1E18C8C8C8C8C8C8C8C8CE1E1E1E1E1E1D5D5D5D5D5
                  D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFAC7969FEF2E5FEF2E5D58127D5
                  8127D58127D58127D58127D58127FEE6CD008100327A2964934C00810054893E
                  FED8AEFEDCB6FED7AD9F6F60FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                  F1E9E9E99A9A9A9A9A9A9A9A9A9A9A9AA2A2A29A9A9AE1E1E18C8C8CA2A2A2B9
                  B9B9939393B0B0B0E1E1E1E1E1E1D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                  FF00FFB17E6BFEF4EAFEF2E5FEF2E5FEEFE0FFEBD8FFEBD8FEEAD4FEEAD4FEE6
                  CD008100F6E0C0FEE1C1AFBA84008100008100FED8AEFEDCB6A07063FF00FFFF
                  00FFFF00FFFF00FFFF00FFA2A2A2E9E9E9F1F1F1F1F1F1E9E9E9E9E9E9E9E9E9
                  E9E9E9E9E9E9E1E1E1939393E1E1E1E1E1E1E1E1E18C8C8C8C8C8CD5D5D5E1E1
                  E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFB6816CFEF4EAFEF4EAFEF2E5FE
                  F2E5FEF2E5FFEBD8FFEBD8FEEAD4FEEAD4FEE6CDFEE6CDFEE1C1FEE1C1EED9B5
                  008100008100FEDCB69F6F60FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                  F1F1F1F1E9E9E9F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E9
                  E9E9E1E1E1E1E1E18C8C8C8C8C8CE1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                  FF00FFBB846EFFF8EFFFF8EFFEF4EAFEF2E5FEF2E5FEF2E5FFEBD8FEEFE0FEEA
                  D4FEEAD4FEE9CFFEE6CDFEE6CDFEE1C1FEE1C1FEE0BDFEE0BD896A63FF00FFFF
                  00FFFF00FFFF00FFFF00FFAEAEAEE9E9E9F1F1F1F1F1F1E9E9E9F1F1F1E9E9E9
                  E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1
                  E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFC0896FFFF8EFFFF8EFFFF8EFFF
                  F8EFFEF2E5FEF2E5FEF2E5FEEFE0FFEBD8FEEAD4FEEAD4008100FEE6CDFEE6CD
                  FEE1C1FEE1C1FEE1C1806762FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                  F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9E993
                  9393E1E1E1E1E1E1E1E1E1E1E1E1E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                  FF00FFC58C70FEFDFAFFF8EFFFF8EFFFF8EFFFF8EFFEF2E5FEF2E5FEF2E5FEEF
                  E0FEEFE0008100008100008100FEE6CDFEE6CDFEE6CDFEE1C1846964FF00FFFF
                  00FFFF00FFFF00FFFF00FFAEAEAEF1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9
                  F1F1F1F1F1F1E9E9E9E9E9E98C8C8C8C8C8C939393E9E9E9E1E1E1E1E1E1E1E1
                  E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFCB9173FEFDFAFEFDFAD58127D5
                  8127D58127D58127D58127D58127FEF2E5008100327A29649956008100548F47
                  FEE6CDFEE6CDFEE1C19F6F60FF00FFFF00FFFF00FFFF00FFFF00FFAEAEAEF1F1
                  F1F1F1F19A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9AF1F1F1939393AEAEAEC4
                  C4C48C8C8CB9B9B9E9E9E9E9E9E9E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                  FF00FFCB9173FEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8EFFFF8EFFEF4EAFEF2
                  E5008100F7EEDAFFEBD8AFC497008100008100FEE6CDFEE6CDA46769FF00FFFF
                  00FFFF00FFFF00FFFF00FFB0B0B0F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1
                  F1F1F1F1F1F1E9E9E98C8C8CE1E1E1E9E9E9E9E9E99393938C8C8CE1E1E1E1E1
                  E1939393FF00FFFF00FFFF00FFFF00FFFF00FFD49875FEFDFAFEFDFAFEFDFAFE
                  FDFAFEFDFAFFF8EFFFF8EFFFF8EFFEF4EAFEF4EAFEF2E5FEF2E5FEF2E5EFE6CF
                  008100008100FEE9CF846964FF00FFFF00FFFF00FFFF00FFFF00FFB0B0B0F1F1
                  F1F1F1F1F4F4F4F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9F1F1F1F1
                  F1F1E9E9E9E1E1E18C8C8C939393E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                  FF00FFD49875FEFDFAFEFDFAFEFDFAFEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8
                  EFFEF4EAFEF4EAFEF2E5FEF2E5FEEFE0FFEBD8FFEBD8FEEAD4846964FF00FFFF
                  00FFFF00FFFF00FFFF00FFB0B0B0F1F1F1F4F4F4F4F4F4F4F4F4F1F1F1F1F1F1
                  F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9
                  E98C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFD49875FEFDFAFEFDFAFEFDFAFE
                  FDFAFEFDFAFEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8EFFEF4EAFEF2E5FEF2E5
                  FEF2E5FEEFE0FFEBD8846964FF00FFFF00FFFF00FFFF00FFFF00FFB0B0B0F1F1
                  F1F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1
                  F1F1F1F1F1F1F1F1E9E9E9E9E9E9E9E9E98C8C8CFF00FFFF00FFFF00FFFF00FF
                  FF00FFCF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                  68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68846964FF00FFFF
                  00FFFF00FFFF00FFFF00FFAEAEAEB0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0
                  B0B0B0AEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                  AE9A9A9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                Spacing = 2
                TabOrder = 0
                OnClick = btnSelecionarClick
              end
            end
            object cxgrdRecebimentos: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 5
              Width = 1042
              Height = 215
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              object cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DMBorderoNegociacao.dsLISTA_BORDERO_NEG_ITEM
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Kind = skSum
                    Column = cxgrdbtblvwRecebimentosDBTableView1BRI_VALOR_JUROS
                  end
                  item
                    Kind = skSum
                    Column = cxgrdbtblvwRecebimentosDBTableView1FC_VALOR_TOTAL
                  end
                  item
                    Kind = skCount
                    Column = cxgrdbtblvwRecebimentosDBTableView1BRI_SEQUENCIAL
                  end>
                DataController.Summary.SummaryGroups = <>
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                Styles.Selection = cxstylCorSel
                object cxgrdbtblvwRecebimentosDBTableView1BRI_SEQUENCIAL: TcxGridDBColumn
                  DataBinding.FieldName = 'BNI_SEQUENCIAL'
                  Width = 36
                end
                object cxgrdbtblvwRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_STATUS'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = ilBorderoRecebimento
                  Properties.Items = <
                    item
                      Description = 'ABERTO'
                      ImageIndex = 0
                      Value = 'AB'
                    end
                    item
                      Description = 'CANCELADO'
                      ImageIndex = 1
                      Value = 'CN'
                    end
                    item
                      Description = 'BAIXADO'
                      ImageIndex = 2
                      Value = 'BX'
                    end
                    item
                      Description = 'PARCIALMENTE BAIXADO'
                      ImageIndex = 3
                      Value = 'PB'
                    end
                    item
                      Description = 'NEGOCIADO'
                      ImageIndex = 13
                      Value = 'BN'
                    end>
                  Properties.PopupAlignment = taCenter
                  Properties.ShowDescriptions = False
                  Width = 43
                end
                object cxgrdbtblvwRecebimentosDBTableView1REC_TIPO: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_TIPO'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = ilBorderoRecebimento
                  Properties.Items = <
                    item
                      Description = 'DUPLICATA'
                      ImageIndex = 4
                      Value = 'DP'
                    end
                    item
                      Description = 'JUROS'
                      ImageIndex = 5
                      Value = 'JR'
                    end
                    item
                      Description = 'CR'#201'DITO'
                      ImageIndex = 6
                      Value = 'CR'
                    end>
                  Properties.PopupAlignment = taCenter
                  Properties.ShowDescriptions = False
                  Width = 37
                end
                object cxgrdbtblvwRecebimentosDBTableView1BRI_RECEBIMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BNI_RECEBIMENTO'
                  Width = 95
                end
                object cxgrdbtblvwRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_DOCUMENTO'
                  Width = 100
                end
                object cxgrdbtblvwRecebimentosDBTableView1REC_SISTEMA: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_SISTEMA'
                  PropertiesClassName = 'TcxCheckBoxProperties'
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Width = 50
                end
                object cxgrdbtblvwRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_DT_EMISSAO'
                  Width = 100
                end
                object cxgrdbtblvwRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                  Width = 100
                end
                object cxgrdbtblvwRecebimentosDBTableView1BRI_VALOR_JUROS: TcxGridDBColumn
                  DataBinding.FieldName = 'BNI_VALOR_JUROS'
                  Width = 115
                end
                object cxgrdbtblvwRecebimentosDBTableView1FC_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'FC_VALOR_TOTAL'
                  Styles.Content = cxstylCor3
                  Width = 115
                end
                object cxgrdbtblvwRecebimentosDBTableView1BRI_VALOR_ABERTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BNI_VALOR_ABERTO'
                  Styles.Content = cxstylCor3
                  Width = 115
                end
                object cxgrdbtblvwRecebimentosDBTableView1BRI_VALOR_RECEBIDO: TcxGridDBColumn
                  DataBinding.FieldName = 'BNI_VALOR_RECEBIDO'
                  Styles.Content = cxstylCor3
                  Width = 115
                end
              end
              object cxgrdlvlRecebimentosLevel1: TcxGridLevel
                GridView = cxgrdbtblvwRecebimentosDBTableView1
              end
            end
          end
          object pgcNegociacao: TPageControl
            Left = 2
            Top = 312
            Width = 1052
            Height = 276
            ActivePage = tsNegociar
            Align = alBottom
            TabOrder = 2
            object tsNegociar: TTabSheet
              Caption = 'Renegociar'
              object pnlNovoRecebimento: TPanel
                Left = 0
                Top = 0
                Width = 1044
                Height = 248
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object grp1: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 5
                  Width = 156
                  Height = 238
                  Align = alLeft
                  Caption = '| Novo Recebimento |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  object lbl9: TLabel
                    Left = 3
                    Top = 25
                    Width = 48
                    Height = 13
                    Caption = 'Parcelas'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbl10: TLabel
                    Left = 81
                    Top = 25
                    Width = 53
                    Height = 13
                    Caption = 'Intervalo'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object btnGerarRecebimento: TBitBtn
                    Left = 3
                    Top = 74
                    Width = 143
                    Height = 81
                    Caption = 'Gerar [F2]'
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
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF035C08035C08035807025206024D0502
                      4804014303014103014103014103014103014103014103014103014103014103
                      014103014103013802013802FF00FFFF00FFFF00FFFF00FF9090909090908F8F
                      8F8C8C8C8A8A8A88888886868685858585858585858585858585858585858585
                      8585858585858585858585848484828282828282FF00FFFF00FFFF00FF05750E
                      056B0C06781205750F04700D036C0B0368080264060263060263060263060263
                      06026306026306026306026306026306026406026406014E04013402013802FF
                      00FFFF00FF9A9A9A9797979B9B9B9A9A9A989898969696949494929292919191
                      9191919191919191919191919191919191919191919191919292929292928A8A
                      8A7F7F7F828282FF00FFFF00FF05750E0DA0280EAC2B0CA9230AA61E08A51A07
                      A31505A11103A10D03A00C03A00C03A00C03A00C03A00C03A00C03A00C03A00C
                      03A00C03A40C03970B024E04013802FF00FFFF00FF9A9A9AACACACB0B0B0AEAE
                      AEACACACAAAAAAA9A9A9A7A7A7A6A6A6A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5
                      A5A5A5A5A5A5A5A5A5A5A5A7A7A7A3A3A38A8A8A828282FF00FFFF00FF098817
                      12AD3611AF330EAB2B0CAA260AA92109A71C07A51705A31304A10FFFFFFF03A0
                      0C03A00C03A00C03A00C03A00C03A00C03A00C03A40C03A40C026406014103FF
                      00FFFF00FFA2A2A2B3B3B3B3B3B3B0B0B0AEAEAEADADADACACACAAAAAAA8A8A8
                      A7A7A7FFFFFFA5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A7A7A7A7A7
                      A7929292848484FF00FFFF00FF0A8F1A16AD3D13AF3911AB320FAA2C0DA7270C
                      A62209A41D08A31906A113FFFFFF039E0C039E0C039E0C039E0C039E0C039E0C
                      039E0C03A00C03A00C026406014103FF00FFFF00FFA5A5A5B4B4B4B3B3B3B1B1
                      B1B0B0B0AEAEAEADADADABABABAAAAAAA8A8A8FFFFFFA5A5A5A5A5A5A5A5A5A5
                      A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5929292858585FF00FFFF00FF0B961E
                      1AB04718B04316AC3B13AB3511AA3084D897B6E7C0FFFFFFFFFFFFFFFFFFC5ED
                      C98CD99516AA20039E0C039E0C039E0C039E0C03A00C03A00C026306014103FF
                      00FFFF00FFA7A7A7B7B7B7B6B6B6B4B4B4B3B3B3B1B1B1E9E9E9FCFCFCFFFFFF
                      FFFFFFFFFFFFFFFFFFECECECB3B3B3A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5
                      A5919191858585FF00FFFF00FF0C981F20B45220B4521CB14618AD3E14AC37FF
                      FFFFEDFAEF48C25F0BA621FFFFFF41BF53EBF8EDFFFFFF2EB539039E0B039E0C
                      039E0C03A00C03A00C026306014103FF00FFFF00FFA9A9A9BBBBBBBBBBBBB8B8
                      B8B5B5B5B3B3B3FFFFFFFFFFFFCFCFCFACACACFFFFFFCBCBCBFFFFFFFFFFFFC1
                      C1C1A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5919191858585FF00FFFF00FF0C981F
                      29B85A2ABA5D24B6541EB24A19B142FFFFFF88D99D0FA92E0DA728FFFFFF0AA5
                      1F7FD58CFFFFFFD8F2DA039E0D039E0C039E0C03A00C03A00C026306014103FF
                      00FFFF00FFA9A9A9C0C0C0C1C1C1BDBDBDBABABAB7B7B7FFFFFFEAEAEAB0B0B0
                      AEAEAEFFFFFFACACACE7E7E7FFFFFFFFFFFFA5A5A5A5A5A5A5A5A5A5A5A5A5A5
                      A5919191858585FF00FFFF00FF0C981F35BD6636BF682DBA5E24B7561FB44DFF
                      FFFF43C06713AB3510AA30FFFFFF0CA72581D791FFFFFFFFFFFF06A113039E0F
                      039E0C03A00C03A00C026306014103FF00FFFF00FFA9A9A9C6C6C6C7C7C7C2C2
                      C2BEBEBEBABABAFFFFFFCDCDCDB3B3B3B1B1B1FFFFFFAEAEAEE7E7E7FFFFFFFF
                      FFFFA8A8A8A5A5A5A5A5A5A5A5A5A5A5A5919191858585FF00FFFF00FF0C981F
                      47C57448C57635BD6625B75825B7584BC77623B55016AD3E13AC37FFFFFF3DBD
                      59EDFAEFFFFFFFFFFFFF08A31906A015059F1003A10D03A00C026306014103FF
                      00FFFF00FFA9A9A9CFCFCFCFCFCFC6C6C6BEBEBEBEBEBED2D2D2BCBCBCB4B4B4
                      B3B3B3FFFFFFC9C9C9FFFFFFFFFFFFFFFFFFAAAAAAA8A8A8A7A7A7A6A6A6A5A5
                      A5919191858585FF00FFFF00FF0C981F58CB8259CB8441C16E29B85A29B85A22
                      B5541CB24E54C77999E0B0FFFFFFFFFFFFFFFFFFFFFFFFEDFAEF0AA52009A41B
                      07A31605A31304A10D026406014203FF00FFFF00FFA9A9A9D7D7D7D7D7D7CCCC
                      CCC0C0C0C0C0C0BCBCBCB9B9B9D4D4D4F1F1F1FFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFACACACAAAAAAA9A9A9A8A8A8A7A7A7929292858585FF00FFFF00FF0C981F
                      64CE8B66D08E47C5742DBA5E2DBA5D45C573CEF0DAFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFEDFAF04AC2650DA7270BA62109A41D07A51806A113036909024804FF
                      00FFFF00FFA9A9A9DBDBDBDDDDDDCFCFCFC2C2C2C2C2C2CFCFCFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCFAEAEAEACACACABABABAAAAAAA8A8
                      A8949494888888FF00FFFF00FF0C981F6BD0906DD3954DC67830BB602EBA5FC0
                      EDD1FFFFFFFFFFFFFFFFFFFFFFFFBBEACB6CD08B1EB14311AA330FA92E0DA728
                      0BA6230AA71F08A51A046E0C025005FF00FFFF00FFA9A9A9DFDFDFE0E0E0D2D2
                      D2C4C4C4C3C3C3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEDFDFDFB9B9B9B1
                      B1B1B0B0B0AEAEAEACACACACACACAAAAAA9797978B8B8BFF00FFFF00FF0C981F
                      6FD39573D49852C77D34BC6434BC64FFFFFFFFFFFFEFFAF365CF8CFFFFFF1CB2
                      4E18B14716B04114AD3B12AD3510AA300EA92A0CAA260AA92105740F035807FF
                      00FFFF00FFA9A9A9E1E1E1E2E2E2D4D4D4C6C6C6C6C6C6FFFFFFFFFFFFFFFFFF
                      DCDCDCFFFFFFB9B9B9B7B7B7B5B5B5B3B3B3B3B3B3B1B1B1AFAFAFAEAEAEADAD
                      AD9999998F8F8FFF00FFFF00FF0C981F73D39678D59D58CB8238BF683CC06BFF
                      FFFFFFFFFF92DEAF20B452FFFFFF1FB2501DB250FFFFFF38BF6216AD3E13AC38
                      11AB320FAC2D0DA728067A11035F09FF00FFFF00FFA9A9A9E2E2E2E5E5E5D7D7
                      D7C8C8C8CACACAFFFFFFFFFFFFEFEFEFBBBBBBFFFFFFBABABAB9B9B9FFFFFFC8
                      C8C8B4B4B4B3B3B3B1B1B1B1B1B1AEAEAE9C9C9C929292FF00FFFF00FF0C981F
                      76D49980D8A163CE8A3EC06C48C575CAEFD8FFFFFFA6E5BF29B85AFFFFFF23B5
                      555ACB83FFFFFF4AC4751AB04716AF4014AD3B12AD3510AA3008801604680AFF
                      00FFFF00FFA9A9A9E3E3E3E7E7E7DBDBDBCBCBCBCFCFCFFFFFFFFFFFFFF7F7F7
                      C0C0C0FFFFFFBCBCBCD8D8D8FFFFFFD0D0D0B7B7B7B5B5B5B3B3B3B3B3B3B1B1
                      B19F9F9F959595FF00FFFF00FF0C981F79D59C87DAA772D39541C16E48C57556
                      CA81D5F3E1FFFFFF9AE1B5FFFFFF8CDCAAEFFAF3FFFFFF74D3971DB2501AB049
                      17AF4215AF3E13AC370A871A056F0CFF00FFFF00FFA9A9A9E5E5E5EAEAEAE2E2
                      E2CCCCCCCFCFCFD6D6D6FFFFFFFFFFFFF2F2F2FFFFFFECECECFFFFFFFFFFFFE2
                      E2E2B9B9B9B7B7B7B5B5B5B4B4B4B3B3B3A3A3A3989898FF00FFFF00FF0C981F
                      78D5998CDCAA87DAA558CB8252C77D4BC57742C2707FD7A092DEAFFFFFFF92DE
                      AF8CDCAA6BD1922BBA5C1FB2501DB2501AB24B18B14616AF400A8B1D05780DFF
                      00FFFF00FFA9A9A9E5E5E5ECECECEAEAEAD7D7D7D4D4D4D1D1D1CDCDCDE7E7E7
                      EFEFEFFFFFFFEFEFEFECECECDFDFDFC1C1C1BABABAB9B9B9B8B8B8B7B7B7B5B5
                      B5A4A4A49B9B9BFF00FFFF00FF0C981F6FD39589DCA993DEAF8CDCAA86DAA57F
                      D7A075D4986BD0905ECC87FFFFFF46C47337BD662BBA5C23B5551FB2501DB250
                      1CB44E1CB44E19B1490C932206810FFF00FFFF00FFA9A9A9E1E1E1ECECECEFEF
                      EFECECECEAEAEAE7E7E7E3E3E3DFDFDFD9D9D9FFFFFFCFCFCFC7C7C7C1C1C1BC
                      BCBCBABABAB9B9B9B9B9B9B9B9B9B7B7B7A7A7A79E9E9EFF00FFFF00FF0C991F
                      62CE8B7AD79F89DCA990DDAD90DDAD8CDCAA86DAA57AD79F6FD39560CE894FC7
                      7B3FC16E2FBB6325B8591FB6551EB5531CB4511EB5531CB5520E9826078911FF
                      00FFFF00FFAAAAAADBDBDBE5E5E5ECECECEEEEEEEEEEEEECECECEAEAEAE5E5E5
                      E1E1E1DBDBDBD3D3D3CBCBCBC4C4C4BFBFBFBBBBBBBABABAB9B9B9BABABABABA
                      BAAAAAAAA1A1A1FF00FFFF00FF0C991F17AB4060CE896ED19278D59979D59C79
                      D59C74D3976DD19263CE8A56C98048C5753ABF682DBA5D24B7561FB5521DB250
                      1CB44E1CB45118AD44099518078911FF00FFFF00FFAAAAAAB4B4B4DBDBDBE0E0
                      E0E5E5E5E5E5E5E5E5E5E2E2E2E0E0E0DBDBDBD6D6D6CFCFCFC8C8C8C2C2C2BE
                      BEBEBABABAB9B9B9B9B9B9B9B9B9B5B5B5A6A6A6A1A1A1FF00FFFF00FFFF00FF
                      0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C98
                      1F0C981F0C981F0C981F0C981F0D98200C981F0C981F089215089215FF00FFFF
                      00FFFF00FFFF00FFA9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9
                      A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9AAAAAAA9A9A9A9A9A9A5A5
                      A5A5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    Layout = blGlyphTop
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 2
                    OnClick = btnGerarRecebimentoClick
                  end
                  object btnCancelarRecebimento: TBitBtn
                    Left = 3
                    Top = 157
                    Width = 143
                    Height = 81
                    Caption = 'Cancelar [F11]'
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
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E
                      00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00006E0019EB0008C900006EFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF00006E0001D90004E100006EFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A59696966B6B6BFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B9696969999996B6B6BFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0019EB0019EB0019EB00
                      07C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0001D60008EA
                      0008EA0006EA00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9
                      A9A9A9A9A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B
                      6B6B9696969999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00006E0014D90021EB0019EB0019EB0008C900006EFF00FFFF00FFFF00
                      FFFF00FF00006E0001D60008EA0006EA0008EA0007C900006EFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A99696966B6B6B
                      FF00FFFF00FFFF00FFFF00FF6B6B6B969696999999A5A5A59999999696966B6B
                      6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0014D60019EB00
                      19EB0019EB0008C900006EFF00FFFF00FF00006E0004E10008EA0008EA0008EA
                      0007C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                      6BA5A5A5A9A9A9A9A9A9A9A9A99999996B6B6BFF00FFFF00FF6B6B6B99999999
                      9999A5A5A59999999696966B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00006E0014D60021EB0019EB0019EB0014D600006E0000
                      6E0004E10006EA0006EA0008EA0007C900006EFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9
                      9999996B6B6B6B6B6B999999999999A5A5A59999999696966B6B6BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00
                      14D60021EB0019EB0019EB0014D90006EA0008EA0006EA0008EA0001D900006E
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9A5A5A5999999A5A5A599999999
                      99999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF00006E001AD60021EB0019EB0012EB0008
                      EA0008EA0008EA0001D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1
                      A9A9A9A5A5A5A5A5A5999999A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF00006E0019DE0019EB0012EB0019EB0012EB000ED600006EFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A5A5A5A5A5A5A5A5A59999996B
                      6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0020E70021EB0019EB0019
                      EB0019EB0014D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9
                      A9A9A9A9A9A9A9A9A9A5A5A5A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00
                      006E032AE70129EB0021EB0021EB0021EB0019EB0021EB0014D600006EFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1B1B1A9A9A9A9A9A9A9A9A9A9A9A9A5
                      A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF00006E0428DC0931EB0129EB0129EB0019DE001A
                      D60129EB0021EB0021EB0014D600006EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9B9B9B9B1B1B1
                      B1B1B1A9A9A9A9A9A9B1B1B1A9A9A9A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E092FE009
                      31EB0931EB0E39EB0121D700006E00006E001AD60129EB0021EB0021EB0014D6
                      00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A9A9A96B6B6B6B6B6BA5A5A5B1B1B1B1
                      B1B1A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00006E0E36E0123EEB123EEB0E39EB0220CC00006EFF00FFFF00
                      FF00006E0015CC0129EB0021EB0021EB001AD600006EFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A5A5A5
                      6B6B6BFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A9A9A9A5A5A56B6B6BFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E143FE61543EB123EEB12
                      3EEB0220CC00006EFF00FFFF00FFFF00FFFF00FF00006E0015CC0129EB0129EB
                      0021EB0019DE00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB9B9
                      B9C0C0C0B9B9B9C0C0C0A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FF6B6B6B99
                      9999B1B1B1B1B1B1A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00006E1846EA1846EA1846EA0220CC00006EFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF00006E0015CC0129EB0129EB0019DE00006EFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6BC0C0C0C0C0C0C0C0C0A5A5A56B6B6BFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A5A5A56B6B
                      6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E1842E20A28C900
                      006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0018CD
                      0121D700006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                      6BB9B9B9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF6B6B6BA5A5A5A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    Layout = blGlyphTop
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 3
                    OnClick = btnCancelarRecebimentoClick
                  end
                  object dbedtBDN_PARCELAS: TJvDBCalcEdit
                    Left = 3
                    Top = 41
                    Width = 65
                    Height = 27
                    Alignment = taCenter
                    CheckOnExit = True
                    DecimalPlaceRound = True
                    DecimalPlaces = 0
                    DisplayFormat = ',0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -16
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    DataField = 'BDN_PARCELAS'
                    DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
                  end
                  object dbedtBDN_INTERVALO: TJvDBCalcEdit
                    Left = 81
                    Top = 41
                    Width = 65
                    Height = 27
                    Alignment = taCenter
                    CheckOnExit = True
                    DecimalPlaceRound = True
                    DecimalPlaces = 0
                    DisplayFormat = ',0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -16
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 1
                    DecimalPlacesAlwaysShown = True
                    DataField = 'BDN_INTERVALO'
                    DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
                  end
                end
                object cxgrdNovoRecebimento: TcxGrid
                  AlignWithMargins = True
                  Left = 167
                  Top = 5
                  Width = 674
                  Height = 238
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  object cxgrdbtblvw1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    DataController.DataSource = DMBorderoNegociacao.dsLISTA_RECEBIMENTO
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'REC_ID'
                        Column = cxgrdbtblvw1REC_STATUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'VALOR_DOCUMENTO'
                        Column = cxgrdbtblvw1VALOR_DOCUMENTO
                      end>
                    DataController.Summary.SummaryGroups = <>
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Inserting = False
                    OptionsView.Footer = True
                    OptionsView.GroupByBox = False
                    OptionsView.Indicator = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    Styles.Selection = cxstylCorSel
                    object cxgrdbtblvw1REC_STATUS: TcxGridDBColumn
                      Caption = 'Status'
                      DataBinding.FieldName = 'REC_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilBorderoRecebimento
                      Properties.Items = <
                        item
                          Description = 'ABERTO'
                          ImageIndex = 0
                          Value = 'AB'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 1
                          Value = 'CN'
                        end
                        item
                          Description = 'BAIXADO'
                          ImageIndex = 2
                          Value = 'BX'
                        end
                        item
                          Description = 'PARCIALMENTE BAIXADO'
                          ImageIndex = 3
                          Value = 'PB'
                        end>
                      Properties.ShowDescriptions = False
                      Options.Editing = False
                      Width = 44
                    end
                    object cxgrdbtblvw1REC_TIPO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_TIPO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'DUPLICATA'
                          ImageIndex = 15
                          Value = 'DP'
                        end
                        item
                          Description = 'JUROS'
                          ImageIndex = 16
                          Value = 'JR'
                        end
                        item
                          Description = 'CR'#201'DITO'
                          ImageIndex = 17
                          Value = 'CR'
                        end>
                      Properties.ShowDescriptions = False
                      Options.Editing = False
                      Width = 35
                    end
                    object cxgrdbtblvw1REC_ID: TcxGridDBColumn
                      Caption = 'C'#243'digo'
                      DataBinding.FieldName = 'REC_ID'
                      Options.Editing = False
                      Width = 88
                    end
                    object cxgrdbtblvw1REC_DOCUMENTO: TcxGridDBColumn
                      Caption = 'Documento'
                      DataBinding.FieldName = 'REC_DOCUMENTO'
                      PropertiesClassName = 'TcxTextEditProperties'
                    end
                    object cxgrdbtblvw1REC_SISTEMA: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_SISTEMA'
                      PropertiesClassName = 'TcxCheckBoxProperties'
                      Properties.ValueChecked = 'S'
                      Properties.ValueUnchecked = 'N'
                      Width = 55
                    end
                    object cxgrdbtblvw1REC_DT_EMISSAO: TcxGridDBColumn
                      Caption = 'Data Emiss'#227'o'
                      DataBinding.FieldName = 'REC_DT_EMISSAO'
                      Options.Editing = False
                      Width = 84
                    end
                    object cxgrdbtblvw1REC_DT_VENCIMENTO: TcxGridDBColumn
                      Caption = 'Data Vencimento'
                      DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                      PropertiesClassName = 'TcxDateEditProperties'
                      Properties.ImmediatePost = True
                      Width = 99
                    end
                    object cxgrdbtblvw1VALOR_DOCUMENTO: TcxGridDBColumn
                      Caption = 'Valor do Documento'
                      DataBinding.FieldName = 'VALOR_DOCUMENTO'
                      Options.Editing = False
                      Styles.Content = cxstylCor3
                      Width = 110
                    end
                  end
                  object cxgrdlvl1: TcxGridLevel
                    GridView = cxgrdbtblvw1
                  end
                end
                object btnManutencao: TBitBtn
                  Left = 847
                  Top = 5
                  Width = 194
                  Height = 238
                  Caption = 'Manuten'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    B6250000424DB625000000000000360000002800000050000000280000000100
                    1800000000008025000000000000000000000000000000000000FFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFF76767276767276767276767276767276767276767276767276
                    7672767672FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9D
                    9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9DFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF767672767672767672
                    767672767672767672767672767672767672767672FFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D
                    9D9D9D9D9D9D9D9D9D9D9D9D9DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFF767672767672E6E2E2E6DEDEE6DEDEE6DEDEE6DEDEE6E2E276
                    7672767672FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9D
                    9D9D9D9D9DB8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B89D9D9D9D9D9DFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF92
                    8E8E8E8A8A8E8A8AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF767672767672D6D2CE
                    DAD6D6DAD6D6DAD6D6DAD6D6D6D2CE767672767672FFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFF8E8E8A8E8E8A928E8EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA3A3A3A2A2A2A2A2A2
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9D9D9D9D9D9DB4B4B4B5B5B5B5B5B5B5B5
                    B5B5B5B5B4B4B49D9D9D9D9D9DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA3A3A3A3
                    A3A3A3A3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF928E8E8E8A8A8E8A8AFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFF767672767672D6D2CEDAD6D6DAD6D6DAD6D6DAD6D6D6D2CE76
                    7672767672FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8E8E8A8E8E8A928E8EFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFA3A3A3A2A2A2A2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9D
                    9D9D9D9D9DB4B4B4B5B5B5B5B5B5B5B5B5B5B5B5B4B4B49D9D9D9D9D9DFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFA3A3A3A3A3A3A3A3A3FFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8E8A8A8E8A8AA2
                    9E9EDEDADADEDADA96928E96928E8A8A867E7A7A7E7A7A726E6E726E6E6A6666
                    6E6E6E6E6E6E6E6E6E6E6E6E6A6666726E6E726E6E7E7A7A7E7A7A8E8A8A9692
                    8E96928EDEDADADEDADAA29E9E8E8A8A8E8A8AFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA2A2A2A2A2A2A7A7A7B6B6B6B6B6B6
                    A4A4A4A4A4A4A2A2A29E9E9E9E9E9E9B9B9B9B9B9B9999999B9B9B9B9B9B9B9B
                    9B9B9B9B9999999B9B9B9B9B9B9E9E9E9E9E9EA2A2A2A4A4A4A4A4A4B6B6B6B6
                    B6B6A7A7A7A2A2A2A2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFF8E8A8A8E8A8AA29E9EDEDADADEDADA96928E96928E8A8A
                    867E7A7A7E7A7A726E6E726E6E6A66666E6E6E6E6E6E6E6E6E6E6E6E6A666672
                    6E6E726E6E7E7A7A7E7A7A8E8A8A96928E96928EDEDADADEDADAA29E9E8E8A8A
                    8E8A8AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFA2A2A2A2A2A2A7A7A7B6B6B6B6B6B6A4A4A4A4A4A4A2A2A29E9E9E9E9E9E9B
                    9B9B9B9B9B9999999B9B9B9B9B9B9B9B9B9B9B9B9999999B9B9B9B9B9B9E9E9E
                    9E9E9EA2A2A2A4A4A4A4A4A4B6B6B6B6B6B6A7A7A7A2A2A2A2A2A2FFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8A86868A86869A96929A9692D6
                    D6D2B2AEAEB2AEAE7E7E7A7E7E7A5E5E5A4242424242425652525652527A7676
                    8A86868A86868A86868A86867A76765652525652524242424242425E5E5A7E7E
                    7A7E7E7AB2AEAEB2AEAED6D6D69A96969A96968A86868A8686FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFA1A1A1A1A1A1A5A5A5A5A5A5B5B5B5ABABABABABAB
                    9F9F9F9F9F9F9797979090909090909494949494949D9D9DA1A1A1A1A1A1A1A1
                    A1A1A1A19D9D9D9494949494949090909090909797979F9F9F9F9F9FABABABAB
                    ABABB5B5B5A5A5A5A5A5A5A1A1A1A1A1A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFF868282868282D6D6D2D6D6D2B6B2AE7A7A767A7A763E3E3A3E3E3A5252
                    4E9E9A9A9E9A9AEAEAEAEAEAEAFAFAFAFEFEFEFEFEFEFEFEFEFEFEFEFAFAFAEA
                    EAEAEAEAEAA29E9AA29E9A52524E3E3E3A3E3E3A7E7A7A7E7A7AB6B2AED6D6D6
                    D6D6D6868282868282FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA0A0A0A0A0
                    A0B5B5B5B5B5B5ACACAC9E9E9E9E9E9E8F8F8F8F8F8F949494A6A6A6A6A6A6BA
                    BABABABABABEBEBEBFBFBFBFBFBFBFBFBFBFBFBFBEBEBEBABABABABABAA7A7A7
                    A7A7A79494948F8F8F8F8F8F9E9E9E9E9E9EACACACB5B5B5B5B5B5A0A0A0A0A0
                    A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF868282868282D6D6D2D6D6D2B6
                    B2AE7A7A767A7A763E3E3A3E3E3A52524E9E9A9A9E9A9AEAEAEAEAEAEAFAFAFA
                    FEFEFEFEFEFEFEFEFEFEFEFEFAFAFAEAEAEAEAEAEAA29E9AA29E9A52524E3E3E
                    3A3E3E3A7E7A7A7E7A7AB6B2AED6D6D6D6D6D6868282868282FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFA0A0A0A0A0A0B5B5B5B5B5B5ACACAC9E9E9E9E9E9E
                    8F8F8F8F8F8F949494A6A6A6A6A6A6BABABABABABABEBEBEBFBFBFBFBFBFBFBF
                    BFBFBFBFBEBEBEBABABABABABAA7A7A7A7A7A79494948F8F8F8F8F8F9E9E9E9E
                    9E9EACACACB5B5B5B5B5B5A0A0A0A0A0A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFF8E8E8A8E8E8AA29E9E5A5A565A5A56767272767272CAC6
                    C6E6E6E2E6E6E2EAE6E6EAE6E6EAEAEAF2EEEEF2EEEEF2EEEEF2EEEEEAEAEAEA
                    E6E6EAE6E6E6E6E6E6E6E6CAC6C67672727672725A5A565A5A56A6A29E928E8A
                    928E8AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFA3A3A3A3A3A3A7A7A79696969696969C9C9C9C9C9CB1B1B1B9B9B9B9B9B9B9
                    B9B9B9B9B9BABABABBBBBBBBBBBBBBBBBBBBBBBBBABABAB9B9B9B9B9B9B9B9B9
                    B9B9B9B1B1B19C9C9C9C9C9C969696969696A8A8A8A3A3A3A3A3A3FFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8E8E8A8E8E8AA2
                    9E9E5A5A565A5A56767272767272CAC6C6E6E6E2E6E6E2EAE6E6EAE6E6EAEAEA
                    F2EEEEF2EEEEF2EEEEF2EEEEEAEAEAEAE6E6EAE6E6E6E6E6E6E6E6CAC6C67672
                    727672725A5A565A5A56A6A29E928E8A928E8AFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA3A3A3A3A3A3A7A7A7969696969696
                    9C9C9C9C9C9CB1B1B1B9B9B9B9B9B9B9B9B9B9B9B9BABABABBBBBBBBBBBBBBBB
                    BBBBBBBBBABABAB9B9B9B9B9B9B9B9B9B9B9B9B1B1B19C9C9C9C9C9C96969696
                    9696A8A8A8A3A3A3A3A3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFF8682828682826E6A6A767272767272C6C6C2C6C6C2DEDE
                    DAE2E2DEE2E2DEC6C2C2C6C2C2767672767672767672767672767672767672C6
                    C2C2C6C2C2E2E2DEE2E2DEDEDEDAC6C6C2C6C6C27672727672726E6A6A868282
                    868282FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFA0A0A0A0A0A09A9A9A9C9C9C9C9C9CB1B1B1B1B1B1B7B7B7B8B8B8B8B8B8B0
                    B0B0B0B0B09D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9DB0B0B0B0B0B0B8B8B8
                    B8B8B8B7B7B7B1B1B1B1B1B19C9C9C9C9C9C9A9A9AA0A0A0A0A0A0FFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7A76767A76765A
                    5A56AEAAA6AEAAA6D6D2D2D6D2D2DEDADABEBEBABEBEBA868282868282FFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF868282868282BEBEBABEBEBADEDADAD6D6
                    D2D6D6D2AEAAA6AEAAA65A5A567A76767A7676FFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9D9D9D9D9D9D969696AAAAAAAAAAAA
                    B4B4B4B4B4B4B6B6B6AFAFAFAFAFAFA0A0A0A0A0A0FFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFA0A0A0A0A0A0AFAFAFAFAFAFB6B6B6B5B5B5B5B5B5AAAAAAAA
                    AAAA9696969D9D9D9D9D9DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFF7A76767A76765A5A56AEAAA6AEAAA6D6D2D2D6D2D2DEDA
                    DABEBEBABEBEBA868282868282FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF86
                    8282868282BEBEBABEBEBADEDADAD6D6D2D6D6D2AEAAA6AEAAA65A5A567A7676
                    7A7676FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FF9D9D9D9D9D9D969696AAAAAAAAAAAAB4B4B4B4B4B4B6B6B6AFAFAFAFAFAFA0
                    A0A0A0A0A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA0A0A0A0A0A0AFAFAF
                    AFAFAFB6B6B6B5B5B5B5B5B5AAAAAAAAAAAA9696969D9D9D9D9D9DFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFF7676727676727676727676727676726E6A666E6A667A
                    7676C6C2BEC6C2BED2CECED2CECEBABAB6868282868282FFFFFFFFFFFF9A9692
                    8A86868A86868A86868A86869A9696FFFFFFFFFFFF868282868282BEBAB6D6D2
                    CED6D2CEC6C2BEC6C2BE7A7A766E6A6A6E6A6A76767276767276767276767276
                    76729D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9A9A9A9A9A9A9D9D9DB0B0B0B0B0B0
                    B3B3B3B3B3B3AEAEAEA0A0A0A0A0A0FFFFFFFFFFFFA5A5A5A1A1A1A1A1A1A1A1
                    A1A1A1A1A5A5A5FFFFFFFFFFFFA0A0A0A0A0A0AEAEAEB4B4B4B4B4B4B0B0B0B0
                    B0B09E9E9E9A9A9A9A9A9A9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D767672767672
                    7676727676727676726E6A666E6A667A7676C6C2BEC6C2BED2CECED2CECEBABA
                    B6868282868282FFFFFFFFFFFF9A96928A86868A86868A86868A86869A9696FF
                    FFFFFFFFFF868282868282BEBAB6D6D2CED6D2CEC6C2BEC6C2BE7A7A766E6A6A
                    6E6A6A7676727676727676727676727676729D9D9D9D9D9D9D9D9D9D9D9D9D9D
                    9D9A9A9A9A9A9A9D9D9DB0B0B0B0B0B0B3B3B3B3B3B3AEAEAEA0A0A0A0A0A0FF
                    FFFFFFFFFFA5A5A5A1A1A1A1A1A1A1A1A1A1A1A1A5A5A5FFFFFFFFFFFFA0A0A0
                    A0A0A0AEAEAEB4B4B4B4B4B4B0B0B0B0B0B09E9E9E9A9A9A9A9A9A9D9D9D9D9D
                    9D9D9D9D9D9D9D9D9D9D767672767672AAA6A6AEAAA6AEAAA6726E6A726E6AA2
                    9E9EBEBAB6BEBAB6C6C2BEC6C2BE767672FFFFFFFFFFFF9A96969A96968A8A86
                    AAA6A6AAA6A6AAA6A6AAA6A68A8A869A96969A9696FFFFFFFFFFFF767672C6C2
                    BEC6C2BEBEBABABEBABAA29E9E726E6E726E6EB2AEAAB2AEAAAEAAA676767276
                    76729D9D9D9D9D9DA9A9A9AAAAAAAAAAAA9B9B9B9B9B9BA7A7A7AEAEAEAEAEAE
                    B0B0B0B0B0B09D9D9DFFFFFFFFFFFFA5A5A5A5A5A5A2A2A2A9A9A9A9A9A9A9A9
                    A9A9A9A9A2A2A2A5A5A5A5A5A5FFFFFFFFFFFF9D9D9DB0B0B0B0B0B0AEAEAEAE
                    AEAEA7A7A79B9B9B9B9B9BABABABABABABAAAAAA9D9D9D9D9D9D767672767672
                    BAB6B6C2BEBEC2BEBE868282868282B6B2B2B2AEAEB2AEAEB2AEAAB2AEAA7676
                    72FFFFFFFFFFFF8A8A868A8A86B2AEAACAC6C6CAC6C6CAC6C6CAC6C6B2AEAA8A
                    8A868A8A86FFFFFFFFFFFF767672B6B2AEB6B2AEB6B2AEB6B2AEBAB6B28A8686
                    8A8686C6C2BEC6C2BEBEBAB67676727676729D9D9D9D9D9DADADADAFAFAFAFAF
                    AFA0A0A0A0A0A0ACACACABABABABABABABABABABABAB9D9D9DFFFFFFFFFFFFA2
                    A2A2A2A2A2ABABABB1B1B1B1B1B1B1B1B1B1B1B1ABABABA2A2A2A2A2A2FFFFFF
                    FFFFFF9D9D9DACACACACACACACACACACACACADADADA1A1A1A1A1A1B0B0B0B0B0
                    B0AEAEAE9D9D9D9D9D9D767672767672BAB6B6C2BEBEC2BEBE868282868282B6
                    B2B2B2AEAEB2AEAEB2AEAAB2AEAA767672FFFFFFFFFFFF8A8A868A8A86B2AEAA
                    CAC6C6CAC6C6CAC6C6CAC6C6B2AEAA8A8A868A8A86FFFFFFFFFFFF767672B6B2
                    AEB6B2AEB6B2AEB6B2AEBAB6B28A86868A8686C6C2BEC6C2BEBEBAB676767276
                    76729D9D9D9D9D9DADADADAFAFAFAFAFAFA0A0A0A0A0A0ACACACABABABABABAB
                    ABABABABABAB9D9D9DFFFFFFFFFFFFA2A2A2A2A2A2ABABABB1B1B1B1B1B1B1B1
                    B1B1B1B1ABABABA2A2A2A2A2A2FFFFFFFFFFFF9D9D9DACACACACACACACACACAC
                    ACACADADADA1A1A1A1A1A1B0B0B0B0B0B0AEAEAE9D9D9D9D9D9D767672767672
                    BEBAB6C6C2BEC6C2BE9E9A969E9A96CAC6C6B2AEAAB2AEAAAEAAA6AEAAA67676
                    72FFFFFFFFFFFF8E8A8A8E8A8ABAB6B2DEDAD6DEDAD6DEDAD6DEDAD6BAB6B28E
                    8A8A8E8A8AFFFFFFFFFFFF767672B2AEAAB2AEAAB2AEAAB2AEAACECAC69E9A9A
                    9E9A9AC6C2C2C6C2C2C2BEBA7676727676729D9D9D9D9D9DAEAEAEB0B0B0B0B0
                    B0A6A6A6A6A6A6B1B1B1ABABABABABABAAAAAAAAAAAA9D9D9DFFFFFFFFFFFFA2
                    A2A2A2A2A2ADADADB6B6B6B6B6B6B6B6B6B6B6B6ADADADA2A2A2A2A2A2FFFFFF
                    FFFFFF9D9D9DABABABABABABABABABABABABB2B2B2A6A6A6A6A6A6B0B0B0B0B0
                    B0AFAFAF9D9D9D9D9D9D767672767672BEBAB6C6C2BEC6C2BE9E9A969E9A96CA
                    C6C6B2AEAAB2AEAAAEAAA6AEAAA6767672FFFFFFFFFFFF8E8A8A8E8A8ABAB6B2
                    DEDAD6DEDAD6DEDAD6DEDAD6BAB6B28E8A8A8E8A8AFFFFFFFFFFFF767672B2AE
                    AAB2AEAAB2AEAAB2AEAACECAC69E9A9A9E9A9AC6C2C2C6C2C2C2BEBA76767276
                    76729D9D9D9D9D9DAEAEAEB0B0B0B0B0B0A6A6A6A6A6A6B1B1B1ABABABABABAB
                    AAAAAAAAAAAA9D9D9DFFFFFFFFFFFFA2A2A2A2A2A2ADADADB6B6B6B6B6B6B6B6
                    B6B6B6B6ADADADA2A2A2A2A2A2FFFFFFFFFFFF9D9D9DABABABABABABABABABAB
                    ABABB2B2B2A6A6A6A6A6A6B0B0B0B0B0B0AFAFAF9D9D9D9D9D9D767672767672
                    D2CECEDAD6D6DAD6D6BEBEBABEBEBAD2CECEAEAAAAAEAAAA9E9A9A9E9A9A7676
                    72FFFFFFFFFFFFA29E9EA29E9E928E8EC2BEBEC2BEBEC2BEBEC2BEBE928E8EA2
                    9E9EA29E9EFFFFFFFFFFFF767672A29E9AA29E9AB2AEAAB2AEAAD6D2CEC2BEBE
                    C2BEBEDAD6D6DAD6D6D6D2D27676727676729D9D9D9D9D9DB3B3B3B5B5B5B5B5
                    B5AFAFAFAFAFAFB3B3B3AAAAAAAAAAAAA6A6A6A6A6A69D9D9DFFFFFFFFFFFFA7
                    A7A7A7A7A7A3A3A3AFAFAFAFAFAFAFAFAFAFAFAFA3A3A3A7A7A7A7A7A7FFFFFF
                    FFFFFF9D9D9DA7A7A7A7A7A7ABABABABABABB4B4B4AFAFAFAFAFAFB5B5B5B5B5
                    B5B4B4B49D9D9D9D9D9D767672767672767672767672767672C6C6C2C6C6C2DE
                    DADABEBAB6BEBAB68A86868A868696928E8A86868A8686FFFFFFFFFFFFA29E9E
                    928E8A928E8A928E8A928E8AA29E9EFFFFFFFFFFFF8A8A868A8A869692928A86
                    868A8686BEBABABEBABADEDEDACAC6C6CAC6C676767276767276767276767276
                    76729D9D9D9D9D9D9D9D9D9D9D9D9D9D9DB1B1B1B1B1B1B6B6B6AEAEAEAEAEAE
                    A1A1A1A1A1A1A4A4A4A1A1A1A1A1A1FFFFFFFFFFFFA7A7A7A3A3A3A3A3A3A3A3
                    A3A3A3A3A7A7A7FFFFFFFFFFFFA2A2A2A2A2A2A4A4A4A1A1A1A1A1A1AEAEAEAE
                    AEAEB7B7B7B1B1B1B1B1B19D9D9D9D9D9D9D9D9D9D9D9D9D9D9D767672767672
                    767672767672767672C6C6C2C6C6C2DEDADABEBAB6BEBAB68A86868A86869692
                    8E8A86868A8686FFFFFFFFFFFFA29E9E928E8A928E8A928E8A928E8AA29E9EFF
                    FFFFFFFFFF8A8A868A8A869692928A86868A8686BEBABABEBABADEDEDACAC6C6
                    CAC6C67676727676727676727676727676729D9D9D9D9D9D9D9D9D9D9D9D9D9D
                    9DB1B1B1B1B1B1B6B6B6AEAEAEAEAEAEA1A1A1A1A1A1A4A4A4A1A1A1A1A1A1FF
                    FFFFFFFFFFA7A7A7A3A3A3A3A3A3A3A3A3A3A3A3A7A7A7FFFFFFFFFFFFA2A2A2
                    A2A2A2A4A4A4A1A1A1A1A1A1AEAEAEAEAEAEB7B7B7B1B1B1B1B1B19D9D9D9D9D
                    9D9D9D9D9D9D9D9D9D9DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF827E7E827E7ED6
                    D2D2DEDAD6DEDAD68682828682827E7A7A96928E96928E8A8A868A8A86FFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8E8A8A8E8A8A96928E96928E7E7A7A8682
                    82868282DEDADADEDADAD6D2D2827E7E827E7EFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9F9F9F9F9F9FB4B4B4B6B6B6B6B6B6
                    A0A0A0A0A0A09E9E9EA4A4A4A4A4A4A2A2A2A2A2A2FFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFA2A2A2A2A2A2A4A4A4A4A4A49E9E9EA0A0A0A0A0A0B6B6B6B6
                    B6B6B4B4B49F9F9F9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFF827E7E827E7ED6D2D2DEDAD6DEDAD68682828682827E7A
                    7A96928E96928E8A8A868A8A86FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8E
                    8A8A8E8A8A96928E96928E7E7A7A868282868282DEDADADEDADAD6D2D2827E7E
                    827E7EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FF9F9F9F9F9F9FB4B4B4B6B6B6B6B6B6A0A0A0A0A0A09E9E9EA4A4A4A4A4A4A2
                    A2A2A2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA2A2A2A2A2A2A4A4A4
                    A4A4A49E9E9EA0A0A0A0A0A0B6B6B6B6B6B6B4B4B49F9F9F9F9F9FFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF928E8E928E8EBA
                    B6B2EAE6E6EAE6E6BEBEBABEBEBA7672726E6A6A6E6A6A7E7A7A7E7A7A767672
                    767672767672767672767672767672827E7A827E7A726E6A726E6A767272C2BE
                    BEC2BEBEEAE6E6EAE6E6BAB6B6928E8E928E8EFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA3A3A3A3A3A3ADADADB9B9B9B9B9B9
                    AFAFAFAFAFAF9C9C9C9A9A9A9A9A9A9E9E9E9E9E9E9D9D9D9D9D9D9D9D9D9D9D
                    9D9D9D9D9D9D9D9F9F9F9F9F9F9B9B9B9B9B9B9C9C9CAFAFAFAFAFAFB9B9B9B9
                    B9B9ADADADA3A3A3A3A3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFF9A96929A9692DAD6D6EEEAEAEEEAEAEEEEEAEEEEEABEBA
                    B66A66666A66665A5A5A5A5A5A5252524242424242424242424242425252525A
                    5A5A5A5A5A6A66666A6666BEBABAF2EEEEF2EEEEEEEEEAEEEEEADEDADA9A9696
                    9A9696FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFA5A5A5A5A5A5B5B5B5BABABABABABABBBBBBBBBBBBAEAEAE99999999999996
                    9696969696949494909090909090909090909090949494969696969696999999
                    999999AEAEAEBBBBBBBBBBBBBBBBBBBBBBBBB6B6B6A5A5A5A5A5A5FFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9A96929A9692DA
                    D6D6EEEAEAEEEAEAEEEEEAEEEEEABEBAB66A66666A66665A5A5A5A5A5A525252
                    4242424242424242424242425252525A5A5A5A5A5A6A66666A6666BEBABAF2EE
                    EEF2EEEEEEEEEAEEEEEADEDADA9A96969A9696FFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA5A5A5A5A5A5B5B5B5BABABABABABA
                    BBBBBBBBBBBBAEAEAE9999999999999696969696969494949090909090909090
                    90909090949494969696969696999999999999AEAEAEBBBBBBBBBBBBBBBBBBBB
                    BBBBB6B6B6A5A5A5A5A5A5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFF8E8A8A8E8A8AFEFEFEFEFEFEDED6D6EAE6E6EAE6E6F6F6F2F6F6F2F6F6
                    F2EAE6E6EAE6E69E9A9A9E9A9A6662624E4A4A4E4A4A4E4A4A4E4A4A6662629E
                    9A9A9E9A9AEEEAE6EEEAE6F6F6F6F6F6F6F6F6F6EAE6E6EAE6E6DEDADAFEFEFE
                    FEFEFE8E8E8A8E8E8AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA2A2A2A2A2
                    A2BFBFBFBFBFBFB6B6B6B9B9B9B9B9B9BDBDBDBDBDBDBDBDBDB9B9B9B9B9B9A6
                    A6A6A6A6A6989898929292929292929292929292989898A6A6A6A6A6A6BABABA
                    BABABABDBDBDBDBDBDBDBDBDB9B9B9B9B9B9B6B6B6BFBFBFBFBFBFA3A3A3A3A3
                    A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8E8A8A8E8A8AFEFEFEFEFEFEDE
                    D6D6EAE6E6EAE6E6F6F6F2F6F6F2F6F6F2EAE6E6EAE6E69E9A9A9E9A9A666262
                    4E4A4A4E4A4A4E4A4A4E4A4A6662629E9A9A9E9A9AEEEAE6EEEAE6F6F6F6F6F6
                    F6F6F6F6EAE6E6EAE6E6DEDADAFEFEFEFEFEFE8E8E8A8E8E8AFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFA2A2A2A2A2A2BFBFBFBFBFBFB6B6B6B9B9B9B9B9B9
                    BDBDBDBDBDBDBDBDBDB9B9B9B9B9B9A6A6A6A6A6A69898989292929292929292
                    92929292989898A6A6A6A6A6A6BABABABABABABDBDBDBDBDBDBDBDBDB9B9B9B9
                    B9B9B6B6B6BFBFBFBFBFBFA3A3A3A3A3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFF928E8E928E8EBAB6B2BAB6B2FEFEFEEAE2E2EAE2E2F2EEEEF2EEEECAC6
                    C6EAEAEAEAEAEAFAFAFAFAFAFAFAF6F6F6F6F6F6F6F6F6F6F6F6F6F6FAF6F6FA
                    FAFAFAFAFAEAEAEAEAEAEACAC6C6F2EEEEF2EEEEEAE6E6EAE6E6FEFEFEBAB6B6
                    BAB6B6928E8E928E8EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA3A3A3A3A3
                    A3ADADADADADADBFBFBFB9B9B9B9B9B9BBBBBBBBBBBBB1B1B1BABABABABABABE
                    BEBEBEBEBEBDBDBDBDBDBDBDBDBDBDBDBDBDBDBDBDBDBDBEBEBEBEBEBEBABABA
                    BABABAB1B1B1BBBBBBBBBBBBB9B9B9B9B9B9BFBFBFADADADADADADA3A3A3A3A3
                    A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF928E8E928E8EBE
                    BAB6FEFEFEFEFEFEA29E9EA29E9E969692868282868282EAEAEAEAEAEAFEFEFE
                    FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEEAEAEAEAEAEA8682828682829A9692A29E
                    9EA29E9EFEFEFEFEFEFEBEBABA96928E96928EFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA3A3A3A3A3A3AEAEAEBFBFBFBFBFBF
                    A7A7A7A7A7A7A5A5A5A0A0A0A0A0A0BABABABABABABFBFBFBFBFBFBFBFBFBFBF
                    BFBFBFBFBFBFBFBABABABABABAA0A0A0A0A0A0A5A5A5A7A7A7A7A7A7BFBFBFBF
                    BFBFAEAEAEA4A4A4A4A4A4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFF928E8E928E8EBEBAB6FEFEFEFEFEFEA29E9EA29E9E9696
                    92868282868282EAEAEAEAEAEAFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEEA
                    EAEAEAEAEA8682828682829A9692A29E9EA29E9EFEFEFEFEFEFEBEBABA96928E
                    96928EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFA3A3A3A3A3A3AEAEAEBFBFBFBFBFBFA7A7A7A7A7A7A5A5A5A0A0A0A0A0A0BA
                    BABABABABABFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBABABABABABAA0A0A0
                    A0A0A0A5A5A5A7A7A7A7A7A7BFBFBFBFBFBFAEAEAEA4A4A4A4A4A4FFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF96
                    928E96928E96928EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF767672767672F2EEEE
                    F2EEEEF2EEEEF2EEEEF2EEEEF6F2EE767672767672FFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFF96928E96928E969292FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA4A4A4A4A4A4A4A4A4
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9D9D9D9D9D9DBBBBBBBBBBBBBBBBBBBBBB
                    BBBBBBBBBCBCBC9D9D9D9D9D9DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA4A4A4A4
                    A4A4A4A4A4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF96928E96928E96928EFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFF767672767672F2EEEEF2EEEEF2EEEEF2EEEEF2EEEEF6F2EE76
                    7672767672FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF96928E96928E969292FFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFA4A4A4A4A4A4A4A4A4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9D
                    9D9D9D9D9DBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBCBCBC9D9D9D9D9D9DFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFA4A4A4A4A4A4A4A4A4FFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF767672767672FEFEFE
                    FEFEFEFEFEFEFEFEFEFEFEFEFEFEFE767672767672FFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9D9D9D9D9D9DBFBFBFBFBFBFBFBFBFBFBF
                    BFBFBFBFBFBFBF9D9D9D9D9D9DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFF76767276767276767276767276767276767276767276767276
                    7672767672FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9D
                    9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9DFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF767672767672767672
                    767672767672767672767672767672767672767672FFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D
                    9D9D9D9D9D9D9D9D9D9D9D9D9DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
                  Layout = blGlyphTop
                  NumGlyphs = 2
                  ParentFont = False
                  Spacing = 5
                  TabOrder = 2
                  OnClick = btnManutencaoClick
                end
              end
            end
            object tsCessaoTitulo: TTabSheet
              Caption = 'Cess'#227'o de T'#237'tulos'
              ImageIndex = 1
              object Panel1: TPanel
                Left = 0
                Top = 0
                Width = 1044
                Height = 248
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object pnlREc: TPanel
                  Left = 2
                  Top = 2
                  Width = 1040
                  Height = 244
                  Align = alClient
                  BevelOuter = bvNone
                  Caption = 'pnlREc'
                  ShowCaption = False
                  TabOrder = 0
                  object Panel2: TPanel
                    Left = 0
                    Top = 210
                    Width = 1040
                    Height = 34
                    Align = alBottom
                    BevelInner = bvRaised
                    BevelOuter = bvLowered
                    Caption = 'pnlControleRecebimentos'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ShowCaption = False
                    TabOrder = 0
                    object btnIncluirRec: TBitBtn
                      Left = 119
                      Top = 2
                      Width = 117
                      Height = 30
                      Align = alLeft
                      Caption = 'Incluir [F2]'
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
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0977110977110977
                        11097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770CFFFFFF0EA41B0EA5
                        1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                        FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770DFFFFFF0EA41B0EA5
                        1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                        FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FF08780EFFFFFF10A61F0EA51B0EA51B097711FF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FF686868FFFFFF838383818181818181686868FF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF08780EFFFFFF17AB2911A8
                        2111A821097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                        FFFFFF898989848484848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09771109771109771109771109
                        771109771108780EFFFFFF1DB13218AD2A18AD2A08780E097711097711097711
                        097711097711097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6868686868
                        68686868686868686868686868686868FFFFFF8F8F8F8A8A8A8A8A8A68686868
                        6868686868686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FF
                        097711FFFFFF52DD7E4CD87546D46D41CF663CCC5F36C65529BA4324B53B1FB1
                        3319AC2B1BB02F17AC2812A8210EA51C0EA51B0EA51B0EA51B097711FF00FFFF
                        00FFFF00FFFF00FF686868FFFFFFBFBFBFBABABAB5B5B5B0B0B0ACACACA6A6A6
                        9999999494949090908A8A8A8D8D8D8989898585858181818181818181818181
                        81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFF52DD7E4CD87546D46D41
                        CF663CCC5F36C65530BE4C2BBA4426B63D20B2361BB02F17AC2812A8210EA51C
                        0EA51B0EA51C0EA51C097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFBFBF
                        BFBABABAB5B5B5B0B0B0ACACACA6A6A69F9F9F9A9A9A9696969191918D8D8D89
                        8989858585818181818181818181818181686868FF00FFFF00FFFF00FFFF00FF
                        097711FFFFFF56E08551DA7C4CD67546D26D42CE663CC95E37C55631C04F2CBC
                        4827B74022B4381EB03219AC2B13A8230FA41D0EA31B0EA41B097711FF00FFFF
                        00FFFF00FFFF00FF686868FFFFFFC3C3C3BDBDBDB9B9B9B4B4B4B0B0B0AAAAAA
                        A6A6A6A0A0A09C9C9C9797979393938F8F8F8A8A8A8585858181818080808181
                        81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFFFFFFFFFFFF
                        FFFFFFFFFFFFFFFFFFFFFF38C55833C1512EBE4AFFFFFFFFFFFFFFFFFFFFFFFF
                        FFFFFFFFFFFFFFFFFF097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFFFFF
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA6A6A6A2A2A29E9E9EFFFFFFFF
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FF
                        FF00FF09771109771109771109771109771109771108780EFFFFFF3FCC633BC9
                        5C3BC95C08780E097711097711097711097711097711097711FF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FF686868686868686868686868686868686868686868
                        FFFFFFADADADAAAAAAAAAAAA6868686868686868686868686868686868686868
                        68FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FF097711FFFFFF46D36E42D06842D068097711FF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFB4B4B4B1B1B1B1B1B1686868FF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF4DD87749D5
                        7149D571097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                        FFFFFFBABABAB7B7B7B7B7B7686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FF097711FFFFFF54DD8150DB7B50DB7B097711FF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC0C0C0BDBDBDBDBDBD686868FF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF59E28957E1
                        855EE890097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                        FFFFFFC5C5C5C4C4C4CBCBCB686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FF097711FFFFFF5AE38A5CE58C5EE890097711FF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC6C6C6C8C8C8CBCBCB686868FF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFF
                        FFFFFFFF097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                        FFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FF097711097711097711097711FF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FF686868686868686868686868FF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                      NumGlyphs = 2
                      ParentFont = False
                      Spacing = 2
                      TabOrder = 0
                      OnClick = btnIncluirRecClick
                    end
                    object btnAlterarRec: TBitBtn
                      Left = 236
                      Top = 2
                      Width = 117
                      Height = 30
                      Align = alLeft
                      Caption = 'Alterar [F3]'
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
                        FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                        6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                        A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                        9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                        9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                        F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                        7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                        00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                        C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                        FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                        A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                        9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                        D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                        C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                        F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                        75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                        00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                        A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                        FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                        2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                        9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                        DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                        BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                        FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                        53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                        00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                        8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                        FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                        6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                        9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                        E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                        A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                        FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                        3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                        00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                        A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                        FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                        41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                        865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                        EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                        73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                        FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                        6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                        00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                        BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                        FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                        E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                        62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                        F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                        6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                        FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                        8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                        00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                        CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                        FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                        EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                        533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                        FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                        A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                        FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                        A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                        00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                        BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                        FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                        F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                        8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                        FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                        BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                        96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                        00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                        F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                        6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                        FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                        028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                        FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                        D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                        B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                        00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                        F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                        856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                        FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                        00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                        94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                        C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                        0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                        FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                        89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                        0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                        9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                        CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                        689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                        00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                        AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                        C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
                      NumGlyphs = 2
                      ParentFont = False
                      Spacing = 2
                      TabOrder = 1
                      OnClick = btnAlterarRecClick
                    end
                    object btnExcluirRec: TBitBtn
                      Left = 353
                      Top = 2
                      Width = 117
                      Height = 30
                      Align = alLeft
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
                      NumGlyphs = 2
                      ParentFont = False
                      Spacing = 2
                      TabOrder = 2
                      OnClick = btnExcluirRecClick
                    end
                    object btnVisualizarRec: TBitBtn
                      Left = 2
                      Top = 2
                      Width = 117
                      Height = 30
                      Align = alLeft
                      Caption = 'Visualizar [F4]'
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
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                        A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                        7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                        93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                        B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                        76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                        35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                        93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                        A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                        886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                        CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                        4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                        7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                        1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                        FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                        F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                        669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                        E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                        971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                        EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                        3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                        D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                        8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                        4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                        C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                        739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                        969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                        E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                        F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                        39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                        F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                        8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                        84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                        A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                        70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                        C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                        B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                        D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                        35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                        86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                        8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                        00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                        FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                        B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                        7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                        6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                        6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                      NumGlyphs = 2
                      ParentFont = False
                      Spacing = 2
                      TabOrder = 3
                      OnClick = btnVisualizarRecClick
                    end
                  end
                  object cxgrdCessaoTitulo: TcxGrid
                    AlignWithMargins = True
                    Left = 3
                    Top = 3
                    Width = 1034
                    Height = 204
                    Align = alClient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 1
                    object cxgrdbtblvwCessaoTitulo: TcxGridDBTableView
                      Navigator.Buttons.CustomButtons = <>
                      DataController.DataSource = DMBorderoNegociacao.dsLISTA_CESSAO_TITULO
                      DataController.Summary.DefaultGroupSummaryItems = <>
                      DataController.Summary.FooterSummaryItems = <
                        item
                          Format = ',0'
                          Kind = skCount
                          FieldName = 'REC_ID'
                          Column = cxGridDBColumn1
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'VALOR_DOCUMENTO'
                          Column = cxGridDBColumn7
                        end>
                      DataController.Summary.SummaryGroups = <>
                      OptionsData.CancelOnExit = False
                      OptionsData.Deleting = False
                      OptionsData.DeletingConfirmation = False
                      OptionsData.Inserting = False
                      OptionsView.Footer = True
                      OptionsView.GroupByBox = False
                      OptionsView.Indicator = True
                      Styles.Content = cxstylCor1
                      Styles.ContentEven = cxstylCor2
                      Styles.Selection = cxstylCorSel
                      object cxGridDBColumn1: TcxGridDBColumn
                        Caption = 'Status'
                        DataBinding.FieldName = 'REC_STATUS'
                        PropertiesClassName = 'TcxImageComboBoxProperties'
                        Properties.Images = ilBorderoRecebimento
                        Properties.Items = <
                          item
                            Description = 'ABERTO'
                            ImageIndex = 0
                            Value = 'AB'
                          end
                          item
                            Description = 'CANCELADO'
                            ImageIndex = 1
                            Value = 'CN'
                          end
                          item
                            Description = 'BAIXADO'
                            ImageIndex = 2
                            Value = 'BX'
                          end
                          item
                            Description = 'PARCIALMENTE BAIXADO'
                            ImageIndex = 3
                            Value = 'PB'
                          end>
                        Properties.ShowDescriptions = False
                        Options.Editing = False
                        Width = 50
                      end
                      object cxGridDBColumn2: TcxGridDBColumn
                        Caption = 'C'#243'digo'
                        DataBinding.FieldName = 'REC_ID'
                        Options.Editing = False
                        Width = 88
                      end
                      object cxGridDBColumn3: TcxGridDBColumn
                        Caption = 'Documento'
                        DataBinding.FieldName = 'REC_DOCUMENTO'
                        PropertiesClassName = 'TcxTextEditProperties'
                      end
                      object cxGridDBColumn4: TcxGridDBColumn
                        DataBinding.FieldName = 'REC_SISTEMA'
                        PropertiesClassName = 'TcxCheckBoxProperties'
                        Properties.ValueChecked = 'S'
                        Properties.ValueUnchecked = 'N'
                        Width = 58
                      end
                      object cxGridDBColumn5: TcxGridDBColumn
                        Caption = 'Data Emiss'#227'o'
                        DataBinding.FieldName = 'REC_DT_EMISSAO'
                        Options.Editing = False
                        Width = 100
                      end
                      object cxGridDBColumn6: TcxGridDBColumn
                        Caption = 'Data Vencimento'
                        DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                        PropertiesClassName = 'TcxDateEditProperties'
                        Properties.ImmediatePost = True
                        Width = 100
                      end
                      object cxGridDBColumn7: TcxGridDBColumn
                        Caption = 'Valor do Documento'
                        DataBinding.FieldName = 'VALOR_DOCUMENTO'
                        Options.Editing = False
                        Styles.Content = cxstylCor3
                        Width = 117
                      end
                      object cxgrdbtblvwCessaoTituloREC_CLIENTE: TcxGridDBColumn
                        DataBinding.FieldName = 'REC_CLIENTE'
                      end
                      object cxgrdbtblvwCessaoTituloCLI_RSOCIAL_NOME: TcxGridDBColumn
                        DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                        Width = 294
                      end
                    end
                    object cxGridLevel1: TcxGridLevel
                      GridView = cxgrdbtblvwCessaoTitulo
                    end
                  end
                end
              end
            end
          end
          object pnlTotais: TPanel
            Left = 2
            Top = 588
            Width = 1052
            Height = 76
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlTotais'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 3
            object GroupBox1: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 2
              Width = 1042
              Height = 69
              Margins.Top = 0
              Align = alClient
              Caption = '| Totalizadores |'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object Label2: TLabel
                Left = 163
                Top = 20
                Width = 73
                Height = 13
                Caption = 'Valor Cr'#233'dito'
                FocusControl = dbedtBDN_VALOR_CREDITO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label5: TLabel
                Left = 26
                Top = 20
                Width = 96
                Height = 13
                Caption = 'Total Negocia'#231#227'o'
                FocusControl = dbedtBDN_VALOR
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label9: TLabel
                Left = 437
                Top = 20
                Width = 89
                Height = 13
                Caption = 'Valor '#224' Receber'
                FocusControl = dbedtBDN_VALOR_RECEBER
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label10: TLabel
                Left = 574
                Top = 20
                Width = 105
                Height = 13
                Caption = 'Valor Renegociado'
                FocusControl = dbedtFC_TOTAL_DIFERENCA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label11: TLabel
                Left = 848
                Top = 20
                Width = 54
                Height = 13
                Caption = 'Diferen'#231'a'
                FocusControl = dbedtBDN_VALOR_NEGOCIADO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label4: TLabel
                Left = 300
                Top = 20
                Width = 63
                Height = 13
                Caption = 'Valor Juros'
                FocusControl = dbedtBDN_VALOR_JUROS
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label1: TLabel
                Left = 711
                Top = 20
                Width = 113
                Height = 13
                Caption = 'Total Cess'#227'o T'#237'tulos'
                FocusControl = dbedtFC_TOTAL_DIFERENCA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object dbedtBDN_VALOR_CREDITO: TcxDBCurrencyEdit
                Left = 163
                Top = 36
                DataBinding.DataField = 'BDN_VALOR_CREDITO'
                DataBinding.DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
                ParentFont = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clOlive
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 1
                Width = 131
              end
              object dbedtBDN_VALOR: TcxDBCurrencyEdit
                Left = 26
                Top = 36
                DataBinding.DataField = 'BDN_VALOR'
                DataBinding.DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
                ParentFont = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 131
              end
              object dbedtBDN_VALOR_RECEBER: TcxDBCurrencyEdit
                Left = 437
                Top = 36
                DataBinding.DataField = 'BDN_VALOR_RECEBER'
                DataBinding.DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
                ParentFont = False
                Properties.DisplayFormat = ',0.00; -,0.00'
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clGreen
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 2
                Width = 131
              end
              object dbedtFC_TOTAL_DIFERENCA: TcxDBCurrencyEdit
                Left = 848
                Top = 36
                DataBinding.DataField = 'FC_TOTAL_DIFERENCA'
                DataBinding.DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
                ParentFont = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 4
                Width = 131
              end
              object dbedtBDN_VALOR_NEGOCIADO: TcxDBCurrencyEdit
                Left = 574
                Top = 36
                DataBinding.DataField = 'BDN_VALOR_NEGOCIADO'
                DataBinding.DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
                ParentFont = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clBlue
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 3
                Width = 131
              end
              object dbedtBDN_VALOR_JUROS: TcxDBCurrencyEdit
                Left = 300
                Top = 36
                DataBinding.DataField = 'BDN_VALOR_JUROS'
                DataBinding.DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
                ParentFont = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clMaroon
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 5
                Width = 131
              end
              object dbedtBDN_VALOR_CESSAO_TITULO: TcxDBCurrencyEdit
                Left = 711
                Top = 36
                DataBinding.DataField = 'BDN_VALOR_CESSAO_TITULO'
                DataBinding.DataSource = DMBorderoNegociacao.dsTB_BORDERO_NEG
                ParentFont = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clBlue
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 6
                Width = 131
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 8
    Top = 724
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 64
    Top = 716
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 160
    Top = 788
    PixelsPerInch = 96
  end
  object ilBorderoRecebimento: TImageList
    ColorDepth = cd32Bit
    Left = 609
    Top = 216
    Bitmap = {
      494C01010E001800A00110001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000004000000001002000000000000040
      000000000000000000000000000000000000383838FF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF383838FF0000000000000000000000000000
      000100000000000000020000000A00000019000000190000000A000000020000
      0000000000010000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      00000000002D0000007C000000BA080808D3121212D3131313BA0909097C0000
      002D000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFDFD
      FEFF9B9CF1FFFFFFFFFFFFFFFEFFFEFEFEFFFEFEFEFFFFFFFEFFFFFFFFFF9B9C
      F2FFFDFDFEFFFFFFFEFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0057000000E9000000FF0B0B0BFF242424FF3E3E3EFF535353FF4B4B4BFF1E1E
      1EE9020202570000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFAFAFEFFC0C0
      F9FF2E2FEDFFD8D9F8FFFFFFFFFFFEFEFEFFFEFEFEFFFFFFFFFFD8D9F9FF2E2F
      EEFFC0C0F8FFFAFAFEFFFFFFFFFF2F2F2FFF00000000000000000000005D0000
      00FF000000FF000000FF0B0B0BFF242424FF393939FF4A4A4AFF515151FF3F3F
      3FFF141414FF0101015D00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFF9D9EF1FF2829
      ECFF0000EEFF0000ECFF2728ECFFDFE0F9FFDFE0F9FF2728ECFF0000ECFF0000
      EEFF2828EDFF9D9EF2FFFFFFFFFF2F2F2FFF000000000000002A000000F30000
      00FF000000FF000000FF020202FF161616FF272727FF2F2F2FFF2D2D2DFF2C2C
      2CFF191919FF010101F30000002A000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFDCDC
      F8FF0000ECFF0000EFFF0000ECFF3030ECFF3030ECFF0000ECFF0000EFFF0000
      ECFFDCDCF9FFFFFFFFFFFFFFFFFF2F2F2FFF0000000300000093020202FF0404
      04FF000000FF000000FF000000FF040404FF111111FF171717FF181818FF1515
      15FF090909FF020202FF01010193000000030000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFF2C2CECFF0000EDFF0000EFFF0000ECFF0000ECFF0000EFFF0000EDFF2C2C
      ECFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2FFF00000017060606DE1C1C1CFF1D1D
      1DFF050505FF090909FF090909FF080808FF0B0B0BFF0E0E0EFF0F0F0FFF1111
      11FF0F0F0FFF121212FF0F0F0FDE010101170000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFEFEFEFFFFFF
      FFFFDDDDF8FF3333EAFF0000EDFF0000EEFF0000EEFF0000EDFF3333EBFFDDDD
      F8FFFFFFFEFFFEFEFEFFFFFFFFFF2F2F2FFF04040445171717F2424242FF4040
      40FF161616FF151515FF242424FF333333FF353535FF343434FF252525FF1D1D
      1DFF212121FF232323FF212121F2090909450000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFEFEFEFFFFFF
      FFFFDDDDF8FF3333EBFF0000ECFF0000EEFF0000EEFF0000EDFF3333EBFFDDDD
      F8FFFFFFFEFFFEFEFEFFFFFFFFFF2F2F2FFF0B0B0B572A2A2AF53D3D3DFF2C2C
      2CFF292929FF323232FF505050FF696969FF6D6D6DFF6B6B6BFF555555FF3636
      36FF2C2C2CFF323232FF303030F5121212570000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFF2C2CECFF0000EDFF0000EEFF0000ECFF0000ECFF0000EEFF0000EDFF2C2C
      ECFFFFFFFFFFFFFFFEFFFFFFFFFF2F2F2FFF0A0A0A33333333F02E2E2EFF4747
      47FF919191FF888888FF777777FF939393FF9E9E9EFF979797FF797979FF5757
      57FF434343FF454545FF424242F00D0D0D330000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFDDDD
      F9FF0000EBFF0000EFFF0000ECFF3030ECFF3030ECFF0000EDFF0000EFFF0000
      EBFFDCDCF9FFFFFFFFFFFFFFFFFF2F2F2FFF0303030A363636CB5C5C5CFFAEAE
      AEFFC8C8C8FFD2D2D2FFCBCBCBFFC6C6C6FFCECECEFFB9B9B9FF9A9A9AFF7C7C
      7CFF666666FF595959FF454545CB0303030A0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFF9D9EF1FF2A29
      EDFF0000EEFF0000ECFF2827ECFFDFDFF8FFDFDFF8FF2827ECFF0000ECFF0000
      EEFF2828EDFF9D9EF2FFFFFFFFFF2F2F2FFF000000002121216B6D6D6DFFCACA
      CAFFE2E2E2FFE6E6E6FFEFEFEFFFEBEBEBFFE3E3E3FFD1D1D1FFB3B3B3FF9696
      96FF757575FF666666FF2A2A2A6B000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFAFAFEFFC0C0
      F8FF2E2EEEFFD8D8F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD8D8F9FF2E2E
      EEFFC0C0F8FFFAFAFEFFFFFFFFFF2F2F2FFF000000000404040D4B4B4BCC8E8E
      8EFFF0F0F0FFFFFFFFFFF2F2F2FFE3E3E3FFD8D8D8FFCACACAFFB3B3B3FF9595
      95FF787878FF5C5C5CCC0707070D000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFEFFFDFD
      FEFF9A9BF0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9A9B
      F1FFFDFDFEFFFFFFFFFFFFFFFFFF2F2F2FFF00000000000000000F0F0F275C5C
      5CD6999999FFD8D8D8FFEEEEEEFFE3E3E3FFD3D3D3FFBFBFBFFFA3A3A3FF8989
      89FF6C6C6CD61414142700000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2FFF0000000000000000000000000C0C
      0C1C4343438B818181EAA3A3A3FFACACACFFA6A6A6FF9C9C9CFF868686EA4D4D
      4D8B0F0F0F1B0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000383838FF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF383838FF0000000000000000000000000000
      0000020202041717172C4C4C4C88707070C4717171C4505050881A1A1A2C0303
      0304000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FD0606FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0606FF0606FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0606FDFF3606CCFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF3606CCFF060606FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF060606FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFDCE
      CEFFFD3939FFFD7979FFFFFFFFFFFFFFFFFFFDDEDEFFFD7979FFFD7979FFFD79
      79FFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFF3939FDFF4949FDFFCECEFDFFFFFFFFFFFFFFFFFF7979FDFF7979FDFF7979
      FDFF7979FDFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFF5E39FDFF6C49FDFFD7CEFDFFFFFFFFFFE4DEFDFF9879FDFF9879FDFF9879
      FDFF9879FDFFCBBEFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF8E8E8EFF393939FF494949FFCECECEFFFFFFFFFFFFFFFFFF9E9E9EFF7979
      79FFBEBEBEFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFD09
      09FFFD4949FFFF0000FFFD7979FFFFFFFFFFFDBEBEFFFF0000FFFD1919FFFD29
      29FFFD2929FFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF7979
      FDFF4949FDFF0909FDFF0909FDFFFFFFFFFFFFFFFFFF7979FDFF5959FDFF0000
      FFFF7979FDFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF9879
      FDFF6C49FDFF3809FDFF3809FDFFFFFFFFFFE4DEFDFF2E00FFFF4519FDFF5E39
      FDFF5E39FDFFB09EFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF000000FF494949FF090909FF090909FFFFFFFFFFFFFFFFFF9E9E9EFF0000
      00FFBEBEBEFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD8E8EFFFF00
      00FFFFFFFFFFFD1919FFFD1919FFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFF0000FFFD5959FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF0909
      FDFFFFFFFFFF9E9EFDFF0000FFFF9E9EFDFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF3809
      FDFFFFFFFFFFB09EFDFF2E00FFFFB09EFDFFFFFFFFFF4519FDFF4519FDFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF191919FFFFFFFFFF9E9E9EFF000000FF9E9E9EFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD4949FFFF00
      00FFFFFFFFFFFDCECEFFFDCECEFFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFD1919FFFD1919FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFCECEFDFF0000
      FFFFFFFFFFFFFFFFFFFFBEBEFDFFFFFFFFFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFD7CEFDFF2E00
      FFFFFFFFFFFFFFFFFFFFCBBEFDFFFFFFFFFFFFFFFFFFD7CEFDFF2E00FFFF4519
      FDFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFCECE
      CEFF696969FFFFFFFFFFFFFFFFFFBEBEBEFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD3939FFFF00
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFD3939FFFF0000FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFCBBEFDFF2E00
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD7CEFDFF3809
      FDFFB09EFDFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFBEBE
      BEFF797979FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD3939FFFF00
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFD3939FFFF0000FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFCBBEFDFF2E00
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4DE
      FDFF2E00FFFFE4DEFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFBEBE
      BEFF797979FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD7979FFFF00
      00FFFFFFFFFFFD9E9EFFFD7979FFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFF0000FFFD3939FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF0000
      FFFFFFFFFFFFDEDEFDFF7979FDFFBEBEFDFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF2E00
      FFFFFFFFFFFFE4DEFDFF9879FDFFCBBEFDFFFFFFFFFFB09EFDFFE4DEFDFFFFFF
      FFFF2E00FFFF9879FDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF494949FFFFFFFFFFDEDEDEFF797979FFBEBEBEFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFDCECEFFFF00
      00FFFDCECEFFFF0000FFFD4949FFFFFFFFFFFDBEBEFFFF0000FFFD5959FFFD9E
      9EFFFF0000FFFDAEAEFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF4949
      FDFFCECEFDFF4949FDFF0000FFFFCECEFDFFFFFFFFFFBEBEFDFF8E8EFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF6C49
      FDFFD7CEFDFF6C49FDFF2E00FFFFD7CEFDFFD7CEFDFF2E00FFFF7859FDFFFFFF
      FFFF2E00FFFFB09EFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF000000FFCECECEFF494949FF000000FFCECECEFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFDBEBEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFBEBEFDFFDEDEFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFCBBEFDFFE4DEFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCBBE
      FDFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFBEBEBEFFDEDEDEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0606FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0606FF0606FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0606FDFF3606CCFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF3606CCFF060606FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF060606FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF066606FF006000FF006000FF0060
      00FF006000FF006000FF006000FF006000FF006000FF006000FF006000FF0060
      00FF006000FF006000FF006000FF066606FFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFB9B9B9FF9C9C9CFFE0A769FFD78A
      39FFD78A39FFD78A39FFE7BA8EFFFFFFFFFFFFFFFFFFE0A769FFD78A39FFD78A
      39FFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFFFFF
      FFFF5959FDFFFFFFFFFFFFFFFFFF3939FDFF3939FDFFCECEFDFF7979FDFF3939
      FDFFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFBED8
      E3FF398AB0FF4993B7FF9EC3D7FFFFFFFFFFFFFFFFFF9EC3D7FF398AB0FF69A7
      C3FF398AB0FF398AB0FF658A9AFFB9B9B9FF006000FFFFFFFFFFFFFFFFFFCEE0
      CEFF398A39FF79B179FFFFFFFFFFFFFFFFFFFFFFFFFF79B179FF9EC39EFFFFFF
      FFFFAECDAEFF79B179FFDEEBDEFF006000FF8D8D8DFFBDBDBDFFD78A39FFCC61
      00FFCC6100FFCC6100FFCC6100FFD38029FFFFFFFFFFD78A39FFCC6100FFCC61
      00FFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFFFFFFFFFFFFFF
      FFFF0000FFFF3939FDFFFFFFFFFF0000FFFF0000FFFFAEAEFDFF0909FDFF0000
      FFFFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFF9EC3D7FF0061
      99FF006199FF006199FF006199FF599DBDFFFFFFFFFF79B1CAFF006199FF398A
      B0FF006199FF006199FFA5B1B7FF8D8D8DFF006000FFFFFFFFFFFFFFFFFF0968
      09FF499349FF006100FF79B179FFFFFFFFFFFFFFFFFF006100FF398A39FFFFFF
      FFFF096809FF197219FFFFFFFFFF006000FF464646FFFFFFFFFFD78A39FFCC61
      00FFD78A39FFCC6100FFCC6100FFCC6100FFE7BA8EFFD78A39FFCC6100FFCC61
      00FFF0D8BEFFFFFFFFFFFFFFFFFF464646FF464646FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF4949FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF464646FF464646FFFFFFFFFF09689DFF0061
      99FF69A7C3FF2980AAFF006199FF006199FFCEE0EAFF79B1CAFF006199FF398A
      B0FF006199FF4993B7FFFFFFFFFF464646FF006000FFFFFFFFFF8EBA8EFF0061
      00FFFFFFFFFF197219FF197219FFFFFFFFFFFFFFFFFF006100FF398A39FFFFFF
      FFFF006100FF9EC39EFFFFFFFFFF006000FF414141FFFFFFFFFFD78A39FFCC61
      00FFFFFFFFFFF0D8BEFFCC6100FFCC6100FFD78A39FFD78A39FFCC6100FFCC61
      00FFCC6100FFD38029FFFFFFFFFF414141FF414141FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF3939FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF414141FF414141FFBED8E3FF006199FF0061
      99FFFFFFFFFFFFFFFFFF006199FF006199FF79B1CAFF79B1CAFF006199FF398A
      B0FF006199FF599DBDFFFFFFFFFF414141FF006000FFFFFFFFFF499349FF0061
      00FFFFFFFFFFCEE0CEFFCEE0CEFFFFFFFFFFFFFFFFFF006100FF398A39FFDEEB
      DEFF298029FFFFFFFFFFFFFFFFFF006000FF414141FFFFFFFFFFD78A39FFCC61
      00FFFFFFFFFFFFFFFFFFCC6100FFCC6100FFD78A39FFD78A39FFCC6100FFCC61
      00FFCC6100FFCC6100FFE7BA8EFF414141FF414141FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF5959FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF414141FF414141FFBED8E3FF006199FF0061
      99FFFFFFFFFFFFFFFFFF398AB0FF79B1CAFFBED8E3FF79B1CAFF006199FF398A
      B0FF006199FF006199FFCEE0EAFF414141FF006000FFFFFFFFFF398A39FF0061
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF006100FF096809FF1972
      19FF599D59FFFFFFFFFFFFFFFFFF006000FF464646FFFFFFFFFFD78A39FFCC61
      00FFF0D8BEFFDA9349FFCC6100FFCC6100FFDD9D59FFD78A39FFCC6100FFCC61
      00FFCC6100FFCC6100FFE3B179FF464646FF464646FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF5959FDFF0909FDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF464646FF464646FFFFFFFFFF09689DFF0061
      99FF69A7C3FF2980AAFF006199FF006199FFBED8E3FF79B1CAFF006199FF1972
      A3FF006199FF006199FFBED8E3FF464646FF006000FFFFFFFFFF398A39FF0061
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF006100FF298029FFBED8
      BEFF006100FF499349FFFFFFFFFF006000FF8D8D8DFFBDBDBDFFD78A39FFCC61
      00FFCC6100FFCC6100FFCC6100FFCD6809FFF7EBDEFFE3B179FFCC6100FFCC61
      00FFCC6100FFCC6100FFBFA78DFF8D8D8DFF8D8D8DFFBDBDBDFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFF9EC3D7FF0061
      99FF006199FF006199FF006199FF599DBDFFFFFFFFFF79B1CAFF006199FF0061
      99FF006199FF09689DFFB1B7BAFF8D8D8DFF006000FFFFFFFFFF79B179FF0061
      00FFFFFFFFFF9EC39EFF79B179FFFFFFFFFFFFFFFFFF006100FF398A39FFFFFF
      FFFF398A39FF006100FFFFFFFFFF006000FFB9B9B9FF9C9C9CFFD78A39FFCC61
      00FFCC6100FFCD6809FFDA9349FFF3E0CEFFFFFFFFFFFFFFFFFFE3B179FFCD68
      09FFD07219FFEAC39EFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFFFFF
      FFFF3939FDFF3939FDFFFFFFFFFF3939FDFF3939FDFF3939FDFF3939FDFF8E8E
      FDFFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFCEE0
      EAFF398AB0FF4993B7FF9EC3D7FFFFFFFFFFFFFFFFFF9EC3D7FF398AB0FF398A
      B0FF599DBDFFCEE0EAFF9C9C9CFFB9B9B9FF006000FFFFFFFFFFCEE0CEFF0061
      00FFCEE0CEFF006100FF499349FFFFFFFFFFFFFFFFFF006100FF298029FFBED8
      BEFF006100FF398A39FFFFFFFFFF006000FFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFBED8BEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF066606FF006000FF006000FF0060
      00FF006000FF006000FF006000FF006000FF006000FF006000FF006000FF0060
      00FF006000FF006000FF006000FF066606FF0000000000000000000000000202
      02030000000000000000131313152526252D2525252D13131315000000000000
      0000030303040000000000000000000000000000000000000000000000000000
      000100000000000000000B0B0B0C1C1C1C1D2222222318181819070707080000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000909090A222222234242424442424244222222230909090A0000
      0000000000000000000000000000000000000000000000000000000000000101
      0102000000000000000108080809131313141313131408080809000000010000
      0000020202030000000000000000000000000000000000000000000000010000
      000031343140475F489D3C6B3FD23C713FE9477A4AE9527A53D25065509D3034
      3040000000000000000100000000000000000000000000000000000000000000
      00001717171858585F6863638AAB52529CD05050A2DB6464A0CD6F6F879F4C4C
      4F54070707080000000000000000000000000000000000000000000000000606
      0607535252568C7C77A9915B4DDD924D3CED9A594AED9F7468DD90827FA95352
      5256060606070000000000000000000000000000000000000000000000000000
      0000323232337777747BA4A487B4B2B27BCCB3B380CCA6A68CB47878747B3232
      323300000000000000000000000000000000000000000000000000000000495A
      4A81226825FF226925FF307232FF468248FF5B915DFF6F9F71FF6E9F70FF4985
      4CFF495A4A810000000000000000000000000000000000000000000000002727
      2728606094B903039BFF02029FFF1A1AA8FF3737B3FF5050BDFF5555BFFF3636
      B0FF6868889E11111112000000000000000000000000000000000D0D0D0E887A
      779B771400FF791400FF85240CFF933C28FFA15440FFAD6A5AFFAE6756FF943F
      2BFF887B789B0D0D0D0E00000000000000000000000000000000000000006565
      6366BABA2FF1BCBC00FFC0C00AFFC7C723FFCECE3DFFD4D452FFD2D24BFFC2C2
      4AF165656366000000000000000000000000000000000000000049604B912268
      25FF226825FF216724FF2D7030FF407D42FF538C55FF609563FF629665FF5C92
      5EFF3D7B3FFF49604B91000000000000000000000000000000001E1E1E1F4747
      9DD6000099FF000098FF05059DFF1B1BA6FF2F2FAEFF3F3FB4FF4848B6FF4040
      B5FF1F1FA8FF616194B70A0A0A0B0000000000000000060606078F7C77A97816
      00FF781600FF771400FF811F08FF8D331EFF984631FF9D523EFFA25746FFA155
      43FF8D3319FF8F7C78A90606060700000000000000000000000080807A84BABA
      00FFBBBB00FFBABA00FFC0C009FFC7C720FFCCCC33FFD2D244FFD5D54DFFD3D3
      40FFCACA16FF81817A84000000000000000000000000363B3648226724FF2268
      25FF226825FF216724FF276B29FF387639FF458247FF4D874EFF4E874FFF4984
      4AFF3E7A3FFF286B2AFF363B364800000000000000000404040565658DA80000
      98FF000098FF000099FF00009AFF0B0B9FFF1F1FA6FF2727A9FF2929A9FF2929
      AAFF1A1AA5FF06069DFF5E5E6A7300000000000000005D5B5A60781500FF7714
      00FF771500FF771300FF791600FF83260FFF8D3420FF903A27FF8F3A26FF9039
      26FF8A2F1AFF7A1801FF5D5B5A6000000000000000004C4C4C4DBFBF00FFC2C2
      00FFC3C300FFC5C500FFC8C800FFCECE12FFD3D323FFD5D52BFFD7D72AFFD8D8
      29FFD7D71CFFD2D201FF4C4C4C4D0000000000000000416A43C3276C2AFF266B
      29FF216925FF226926FF206925FF256D2BFF327637FF377A3DFF377B3DFF367A
      3DFF2A7432FF216F2BFF406F46C300000000000000003C3C3E4009099EFD0000
      99FF00009AFF00009AFF00009AFF00009AFF07079FFF0D0DA2FF0F0FA3FF0E0E
      A4FF0505A1FF00009CFF3434A2E41E1E1E1F1010101194695ECF801D04FF7A1B
      02FF771400FF791800FF781600FF7A1800FF832207FF87280CFF872B10FF8729
      0DFF831F02FF801C00FF986D5ECF1010101108080809B8B879CACCCC00FFCFCF
      00FFCFCF00FFD1D100FFD2D200FFD5D500FFD9D90DFFDBDB13FFDCDC12FFDEDE
      11FFDDDD05FFDDDD00FFBEBE79CA080808092F34303C267334F3348342FF2E81
      3EFF1D752EFF1E762FFF1D7731FF227C36FF25803AFF26823CFF207D37FF1E80
      36FF1C7D35FF1C8036FF25813EF32F34303C080808096767899D0909A6FF2424
      B0FF0707A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF66667A8556555559852603FE943B18FF8F34
      10FF852200FF882700FF882600FF8B2700FF8A2900FF8B2C00FF8C2B00FF8C2D
      00FF8E2D00FF8F3000FF8F3400FE5755555958585759D4D402FEDCDC17FFDCDC
      0BFFDADA00FFDCDC00FFDDDD00FFDFDF00FFE0E000FFE1E100FFE3E300FFE5E5
      00FFE6E600FFE8E800FFE8E800FE58585759445A4B751E853DFE439B5DFF3A98
      56FF158537FF1B893DFF359854FF47A264FF47A365FF46A364FF349A55FF1A8E
      41FF188E40FF198F42FF1A8F44FE445D4D75181818194545A9DB2222B8FF5959
      CBFF1212B4FF0000A9FF0808B2FF1D1DBAFF2020BBFF2020BBFF1111B8FF0000
      B1FF0000B2FF0000B4FF0000B3FF5555ACD1887E7797973B05FFA75928FFA14E
      17FF933300FF953600FF9F480DFFA7571EFFA75920FFA8591EFFA14C0DFF993F
      00FF9C4100FF9D4400FF9D4500FF8A8077979F9F87A4E2E204FFE8E832FFE8E8
      1DFFE4E400FFE7E700FFE9E906FFECEC16FFEEEE15FFEFEF14FFEFEF04FFEFEF
      00FFF1F100FFF4F400FFF4F400FFA2A287A44463507D1B9648FF279D53FF1194
      43FF219C50FF2FA35BFF50B377FF6DC08FFF70C393FF6CC190FF53B77AFF2FA8
      60FF129C4BFF149E4DFF159F4EFF4466537D1C1C1C1D2F2FB5EC1C1CC0FF1F1F
      C1FF0202B7FF0E0EBCFF2323C4FF4646CFFF5151D1FF5151D2FF3C3CCDFF1111
      C3FF0000BBFF0000BDFF0000BEFF3D3DB9E6928478A2A34E03FFA6520AFFA348
      00FFA75106FFAA590EFFB7702DFFC28A4BFFC48E51FFC58C4DFFBC7835FFAF5E
      0CFFA85100FFAB5600FFAC5700FF948678A2B3B384B9ECEC05FFEFEF15FFEFEF
      00FFF0F003FFF4F406FFF7F728FFF9F945FFFAFA48FFFBFB45FFFBFB2EFFFBFB
      08FFFBFB00FFFEFE00FFFEFE00FFB8B886B9394840521AA252F90AA14BFF34B2
      6AFF86D2A8FF7DCFA2FF68C894FF89D5ABFF9DDCB9FF8DD7AFFF63C993FF3ABC
      75FF1AB15FFF15B15DFF16AF5DF9394A4153131313145858AFCB0000BDFF0404
      BDFF6262DCFF9494E7FF5A5ADBFF6666DEFF8383E3FF7A7AE3FF5454DCFF2525
      D0FF0202C7FF0000C7FF0000C9FF6565A9BD6C696670AE5A00FFAC5700FFBC74
      23FFD3A667FFD2A262FFCE9C55FFD7AE72FFDDB886FFD9B177FFCF9A50FFC181
      22FFB96B03FFB96B03FFBA6B00FF6C6A66708C8C808EF7F700FFF8F800FFFAFA
      23FFFEFE70FFFEFE5CFFFFFF4DFFFFFF6FFFFFFF82FFFFFF74FFFFFF54FFFFFF
      2DFFFFFF13FFFFFF15FFFFFF19FF8E8E818E0808080927A262D932C177FF91DF
      B7FFA5E6C5FFBFEED6FFC3EFD9FFBEEDD5FFC3F0DAFFA4E7C6FF79DCACFF54D4
      96FF2ECB7DFF14C56DFF28AD6DD908080809020203036060757B0303CCFF7878
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7575E7FF4D4D
      E0FF2424D9FF0000D2FF0000D4FF51515A5C22222223B8843CE6C88B26FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB46AFFD49F
      40FFCD8D1DFFC78304FFBF913CE62222222335353435F6F621F6FFFF31FFFFFF
      9DFFFFFFB4FFFFFFC4FFFFFFBAFFFFFFB6FFFFFFC2FFFFFFABFFFFFF84FFFFFF
      60FFFFFF46FFFFFF37FFF6F64EF635353435000000003F6653721CCE78FF9BE9
      C4FFC3F2DCFFD5F6E7FFDDF9ECFFDAF8EBFFCAF5E1FFB3F1D4FF88E8BBFF58E0
      A2FF26D786FF09D375FF416856720000000000000000242424252626CDED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7878
      EEFF3838E4FF0000DEFF5454B6C50808090900000000827C7287D3971DFFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C678FFE0B3
      51FFD89C1CFFD49200FF837E72870000000000000000A1A189A1FFFF4EFFFFFF
      C9FFFFFFD7FFFFFFE0FFFFFFEBFFFFFFE6FFFFFFDEFFFFFFCAFFFFFFA8FFFFFF
      8AFFFFFF62FFFFFF50FFA1A18FA100000000000000000405040529AF71CA31E1
      93FFC8F7E2FFFDFEFEFFEDFCF5FFD0F9E6FFB7F5D9FF9CF2CBFF73EDB8FF40E7
      9FFF0BE285FF2CB77BCA040504050000000000000000000000005B5B70741010
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7272
      F1FF1616E9FF0000E8FF4141454600000000000000001919191AC29D52D9E3B0
      35FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC76BFFE6B5
      38FFE1A602FFC8A852D91919191A000000000000000025252425E8E86AE8FFFF
      84FFFFFFF4FFFFFFFFFFFFFFEEFFFFFFDDFFFFFFD0FFFFFFC3FFFFFFACFFFFFF
      8EFFFFFF6CFFE7E78CE725252425000000000000000000000000111212132DB4
      77C41FED96FF8FF8CBFFC9FBE5FFBFFAE1FF9DF8D1FF73F6C0FF35F3A4FF05F0
      8FFF2DBA7FC41112121300000000000000000000000000000000070708086161
      93991515EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7676F6FF2020
      F4FF0000F2FF5D5D7072000000000000000000000000000000002D2D2D2EC6A5
      56D6EDBD31FFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE5EFFF0C12FFFEDB7
      05FFCBAF56D62D2D2D2E000000000000000000000000000000003F3F3E3FE6E6
      7FE6FFFF90FFFFFFD3FFFFFFE8FFFFFFDEFFFFFFCFFFFFFFBDFFFFFFA4FFFFFF
      8BFFE6E69EE63E3E3D3E00000000000000000000000000000000000000000001
      01013E68566B28C882CD16EE97F31DFCA3FF17FCA0FF11F096F328C988CD3E69
      586B000101010000000000000000000000000000000000000000000000000606
      0707525260614646CCD32D2DF9FF4949FCFF4949FCFF2E2EFCFF0E0EFAFF5454
      BDC145454A4B0000000000000000000000000000000000000000000000001C1C
      1C1D7C776D7DD2B555DAF8C820FFFACE28FFF9CB1CFFF9C80BFFD4B850DA7C79
      6D7D1C1C1C1D0000000000000000000000000000000000000000000000002424
      232491918791E8E89EE8FFFFA1FFFFFFADFFFFFFA9FFFFFFA1FFE8E8A7E89191
      8A91242423240000000000000000000000000000000000000000000000000000
      0000000000000001010132463D463F765E763F765E7632463E46000101010000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001A1A1A1B5D5D74755656C7C73838E3E36161BBBB53535F5F0D0D
      0E0E000000000000000000000000000000000000000000000000000000000000
      0000020101021E1E1E1F64635E659892779A9993779B66645F66201F1F200202
      0102000000000000000000000000000000000000000000000000000000000000
      000004040304262625267B7B777BB0B09EB0B0B09EB07B7B777B262625260404
      030400000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000400000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF000000E817000000000000F00F00000000
      0000E007000000000000C0030000000000008001000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000080010000000000008001000000000000C00300000000
      0000E007000000000000F00F0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
end
