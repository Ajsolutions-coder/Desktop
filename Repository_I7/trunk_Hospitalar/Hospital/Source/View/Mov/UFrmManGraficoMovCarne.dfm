inherited frmManGraficoMovCarne: TfrmManGraficoMovCarne
  Caption = 'Movimenta'#231#227'o de Carn'#234's'
  ClientHeight = 543
  ClientWidth = 1006
  OnClose = FormClose
  ExplicitWidth = 1018
  ExplicitHeight = 581
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 483
    Width = 1006
    ExplicitTop = 482
    ExplicitWidth = 1002
    inherited btnCancelar: TcxButton
      Left = 802
      LookAndFeel.SkinName = ''
      ExplicitLeft = 798
    end
    inherited btnConfirmar: TcxButton
      Left = 701
      LookAndFeel.SkinName = ''
      ExplicitLeft = 697
    end
    inherited btnFechar: TcxButton
      Left = 903
      LookAndFeel.SkinName = ''
      ExplicitLeft = 899
    end
  end
  inherited pnlDados: TPanel
    Width = 1006
    Height = 483
    ExplicitWidth = 1002
    ExplicitHeight = 482
    inherited pgcManutencao: TPageControl
      Width = 1002
      Height = 479
      ExplicitWidth = 998
      ExplicitHeight = 478
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 994
        ExplicitHeight = 451
        inherited pnlDadosPrincipais: TPanel
          Width = 994
          Height = 451
          ExplicitWidth = 990
          ExplicitHeight = 450
          object pnl2: TPanel
            Left = 2
            Top = 2
            Width = 990
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitTop = -4
            object lblStatus: TLabel
              Left = 568
              Top = 4
              Width = 418
              Height = 75
              Align = alRight
              Alignment = taCenter
              AutoSize = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              WordWrap = True
            end
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 231
              Height = 69
              Align = alLeft
              Caption = '| Informe o per'#237'odo da consulta |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              object lbl3: TLabel
                Left = 10
                Top = 22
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
              object lbl4: TLabel
                Left = 118
                Top = 22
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
                Top = 37
                Width = 102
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
                Left = 118
                Top = 37
                Width = 102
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
            object btnFiltrar: TcxButton
              Left = 244
              Top = 13
              Width = 101
              Height = 63
              Caption = 'Filtrar [F2]'
              LookAndFeel.NativeStyle = True
              LookAndFeel.SkinName = ''
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
                F400000020744558745469746C650046696C7465723B417267756D656E743B50
                69653B536572696573F0DE722B000008BF49444154785E9D560B7054D519FEEE
                BD1BB29BEC66215912843C804820204421D140502AA065A6958EA374D47190A9
                A2F531E3AB0EB576ECF8E8D8EA401D1D062A2A28B540C517581D548AB4A3BC7C
                110A844443C89BDDCDBEF73ECE39F79C9EBD73D39D0E4E12FBCF7C73CE99BBBB
                DFF77FFF7FFEBB0A2E0C25BF3A509DF5C267C2DD0B173CBF07F22B2084B3FD5E
                78FE87380FEDB74FAEBFA8B2B266B9E6F1B4A88A324F086842512A2110E29C47
                6DDBEE13023663A4D5308D43E73A3B3ED9F4C23303009804777101F348D9AA12
                DA8B9B77FCACA8C8BF2E102C5E50169A808AF252F8FDC54E4281801F1E8F06C6
                1852A90C8400D2E92CFAFBC3181888201E4F7C954C269E7BF2B1FBF600A012B6
                041FC981617B9587D73D55FED2B67777CDACBFF86FD7AE6859B0F8CA46945784
                D03318C5C7078FE1937F7E810D9B76E28597DEC4B61D1FE2D8D71DE8EE8BC016
                0AE6CCA9C3CA954B71C30D2BE65F7AE9DC1D4F3FFBF2CE9B57DF3D0580E62637
                6A09B48BEB66FF795EC3CCEB0A8BBCD8B27D2F92C9343C9A0AC61928E34EE6FE
                A26214C8D5A369486632E082239335609A16CA4325282929C6554B9A307E7CC9
                7584510DC08DAE0B6224018EFD428865B5B555B8E7C1A750E0F5CA1F0B800BCD
                21175C40136E5F09014551A0497854B94281D7EB81A270989601CBB2317B762D
                DE7F7FFF356E82642C0EA894313591CCE2817B6FC5E697DFC0D9CEF328F21642
                5243F314A050EE736E40503046C16D0B94495013BE62C0A41EF9791F4A2794E1
                F8BF3B219B34DFD863100046D9C0E933E7A63535D661E39F9E406FDF003ABBBA
                D176E63BB91F04A336DABE3D8DA2229F4334756A156A2A27CB73102581002686
                CA90E3FC68FF973874B8153ECD4EE4C94717202C42060CDD98964E6565ADC7A1
                BAAA02559593B0786113982D400983CF57E8D82F8440381207211491681C274F
                7523AD77203C18472A9305140E4248577E2E8C41809ECD1E88C7928B12495D66
                13404141AEAE028412E9401CB1A12C5259037A564746D79D6BD7DDDB0FDBE608
                85C623542A1D10028CD90063B04CF328001BA384EA2AE4F158F460341A452C9E
                41364B9C2CB99DCB84219D3161520A2AC16CDB290765DCB9059A4795F0383527
                8C817006C12C29F8FC87A3DD005780137CE3F34F1CCAA4D35F87CFC7A4AD2964
                7502C362D07522618258C421A01239EB89CD20A040553D18279B94711B943250
                4307B7D9F1BD6F6FFD7CAC02840B3A148DAC3F7DBA0D5DDD11A4D2064C83201E
                D76118164C8B3867CB64302903B12838675280E2082194C1B24C58E914E2B1F0
                F3002C093EE62694B0B76C7CFABD7B1FFAFD3B275A4F5FAF2A40500E164A6DE8
                5280613A8069527936604840A852800A422C108B251291F06146F4B7DEDBBDE5
                4D00743849D9B862ED1F3EE21079324571367901AE5A72F4F3FD0F36355F3D87
                43D4D5CF9A014D5390C96491352CC77A831064333A8861393DC22865D96C762F
                89868F5CE3352E99EEC72DF73FFCC0EFF6CDB9B9B2BB6FA89773BB4DD8EC83AE
                9387B77DBCFDF1E4DF4F46391702BD7113C70E9ECCDF539939366E784C0530AE
                B1796965C3FC456F797D8179F573EA410873AE9749A853674988742A099BF28C
                A6894D0B44B2B4D1AFDC585A393918983219BEB252B4D7B6E0BBBE0462B10C06
                0792E81F8C85899EB97FD7B337EF0660BF78B05B1C3BD00A353F88EC6127E817
                87FFD1FBE19E37AE1D0A0F6CF8E2C851ABE3CC19582601B7194CDD7054176860
                8A30372D436C564BE9B8DBA72F5914AC6E694649791934A2C31680BFA4085535
                E568BCE2623436CD28F7F9833B56FD6AE7E300349A738FD97907D6DCF91B0877
                DEBFB6E519D5ED0FDFDC4B5BA6375EF1A377A6D5D5D734355D828B268EC7A9F6
                1E1CFBECC09EDAD8F981CB27FAEFAA5DB1142AA320F12884692117279A562192
                71AEB3041C1826C1BFF61F47321A59BD67E3ED7F5DB5EE6D7BA451392C2270CB
                9A87374F9F39FBC62B1737A2221444EBA9AEC4379FEEFBE34F68FC91FA155797
                167A54D07804827108B7D3BEBEFC1644D22638009E637745F4F444D17AA46DB0
                F39B7DF35A0F6C8D7A461020DC7B4C8969F6493863381794D1CF6699890513AA
                2B4A3DCC0089A7C11973BF24728CA09CC37286957BCF059CA9392EE84770E284
                49936A9B574B01CFAB183DB869590396690D0B00B1ACF6526A368C97F5A6B138
                AC68184CD7C18905611108429C4969485839501B598B21AE53102610AC9800C0
                B31280368203F9EB69E8E93ED3D0A1A8FF153054C8D8A4426F01582C01C11838
                CD80CBE78A56E008B56C0E2289E502C2B8F34273C63B040AFDC5E050EA471320
                86FFFD66D2C97ED3C897803166A8CC2E5205CFA983B06DB7D184840592486070
                C8444F549767EE10BB657021503D457633A08CC981F3833D7D95357570F973F6
                FA4CCA0C92CDFA39A10038047734C34A2451D65885FBAA0F01D5DF3F8C99A5E3
                C4D0B6E4AB4E978F1EA2ABF364AC61C19264229E0C068B7DA096599E226C2013
                4FCDF0720E6EDB0EB921C927CE9F8CE0BC696091B3AE7E5CF0BF24958820ABD3
                0E00622C026C09331E8B3CFACAE6AD8FAA9A5645092D5BA6EB7BA37DE187AA2A
                8210C48229C9439755A0A4A10634FA1D468A68EF598463E65E00B682D143719D
                F2E6E0EEEDE555D5DE3BE6CCFD72EEFCBA108B0C20D410C2F805B5B063BD1050
                0045E473CFBF81101F8AA0EDD489E8AB9FF635EC3A747E708C029C505D28AEB7
                EAFA858BD74C0F8536CF5F7E11CA2E9399C7BA1D42F7232E699E9F11826FBE3A
                8E6FFB93F7DCFD7AFB2B00A882B187F23DE7C29D775DF744A0A8F791BA193528
                0B953A890B252FC25915201A89A1A3AD13FD7163FDDAEDED8F0330DEBD7BB680
                103F1C7FB96A19065FDF34EC4AD186EBA7DEB973CD8CD8C175CDA2FD859F8AC1
                AD3789D81BB78AC1576F72CE077FDD2C76DE56177B6E65CD2F01144BA8F23976
                FFA20E4A8EE087C6F62B9762C51D4D50957308DDB6CB7939FE7866B07CC5CCE0
                DA40A1E71AAF863A4D53CA982D86882DDA53A6FDC90767925B3E6E4F860190A1
                D77EEE90EEDBF7E5FF27E0B5854B807116D4400AF01958BDBB4B713D2F70A139
                67E4DF272EC4EBABA68AE132E5D6FF009DD9433DFB3AC8B00000000049454E44
                AE426082}
              OptionsImage.ImageIndex = 90
              OptionsImage.Images = DMBase.ilControles
              OptionsImage.Layout = blGlyphTop
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnFiltrarClick
            end
          end
          object dbchrt1: TDBChart
            Left = 2
            Top = 85
            Width = 990
            Height = 364
            Title.Text.Strings = (
              'Movimenta'#231#227'o de Carn'#234's')
            Legend.LegendStyle = lsSeriesGroups
            Legend.TextStyle = ltsPlain
            Zoom.Allow = False
            Zoom.MouseButton = mbMiddle
            Align = alClient
            TabOrder = 1
            ExplicitWidth = 986
            ExplicitHeight = 363
            DefaultCanvas = 'TGDIPlusCanvas'
            PrintMargins = (
              15
              32
              15
              32)
            ColorPaletteIndex = -2
            ColorPalette = (
              10708548
              3513587
              1330417
              11048782
              7028779
              6519581
              919731
              6144242
              10401629
              7368816
              9300723
              11842740)
            object brsrsSeries1: TBarSeries
              HoverElement = []
              ColorEachPoint = True
              Marks.Style = smsValue
              DataSource = DMRecebimento.fdqryGRAFICO_CARNE
              XLabelsSource = 'MES_EXTENSO'
              BarStyle = bsCilinder
              XValues.Name = 'X'
              XValues.Order = loAscending
              XValues.ValueSource = 'MES'
              YValues.Name = 'Bar'
              YValues.Order = loNone
              YValues.ValueSource = 'CLIENTES_PAGARAM'
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 120
    Top = 504
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 120
    Top = 552
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 120
    Top = 608
    PixelsPerInch = 96
  end
end
