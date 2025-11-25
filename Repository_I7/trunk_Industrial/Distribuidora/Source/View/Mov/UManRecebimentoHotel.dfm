inherited frmManRecebimentoHotel: TfrmManRecebimentoHotel
  Caption = 'Manuten'#231#227'o Recebimento Hotel'
  ClientHeight = 547
  ClientWidth = 886
  ExplicitWidth = 892
  ExplicitHeight = 576
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 501
    Width = 886
    inherited btnFechar: TBitBtn
      Left = 753
    end
    inherited btnCancelar: TBitBtn
      Left = 628
    end
    inherited btnConfirmar: TBitBtn
      Left = 753
    end
  end
  inherited pnlDados: TPanel
    Width = 886
    Height = 501
    inherited pgcManutencao: TPageControl
      Width = 882
      Height = 497
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 874
          Height = 469
          object pnlFinalizarCupom: TPanel
            Left = 2
            Top = 2
            Width = 870
            Height = 465
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlFinalizarCupom'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            ExplicitLeft = 4
            ExplicitTop = 4
            ExplicitWidth = 927
            ExplicitHeight = 520
            object pnlPgtoDigitacao: TPanel
              Left = 2
              Top = 2
              Width = 866
              Height = 139
              Align = alTop
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentBackground = False
              TabOrder = 0
              object pnlPagamento: TPanel
                Left = 4
                Top = 4
                Width = 410
                Height = 131
                Align = alLeft
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlPagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                ExplicitTop = 99
                ExplicitHeight = 139
                object lbl3: TLabel
                  Left = 298
                  Top = 10
                  Width = 84
                  Height = 14
                  Caption = 'Total '#224' Receber'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                  Transparent = True
                end
                object lbl4: TLabel
                  Left = 268
                  Top = 60
                  Width = 110
                  Height = 14
                  Caption = 'Valor de Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                  Transparent = True
                end
                object lbl8: TLabel
                  Left = 106
                  Top = 10
                  Width = 54
                  Height = 14
                  Caption = 'Consumo'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                  Transparent = True
                end
                object Label19: TLabel
                  Left = 10
                  Top = 10
                  Width = 73
                  Height = 14
                  Caption = 'Hospedagem'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                  Transparent = True
                end
                object Label21: TLabel
                  Left = 10
                  Top = 60
                  Width = 52
                  Height = 14
                  Caption = 'Desconto'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                  Transparent = True
                end
                object Label35: TLabel
                  Left = 139
                  Top = 60
                  Width = 60
                  Height = 14
                  Caption = 'Acr'#233'scimo'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                  Transparent = True
                end
                object Label34: TLabel
                  Left = 202
                  Top = 10
                  Width = 50
                  Height = 14
                  Caption = 'Liga'#231#245'es'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                  Transparent = True
                end
                object edtValorFPG: TJvCalcEdit
                  Left = 268
                  Top = 77
                  Width = 127
                  Height = 27
                  Flat = False
                  ParentFlat = False
                  ImeMode = imDisable
                  CheckOnExit = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -16
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Glyph.Data = {
                    F6060000424DF606000000000000360000002800000018000000180000000100
                    180000000000C0060000EF0A0000EF0A00000000000000000000FFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFDA8542BC3E04C24105C34F0ECB5F1DD17332DA894C
                    E1A06BE9BA90F3D5BAFCF2E8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC33F04D9853BFF822AFF7F26F7
                    711BEF6413E25B0EDA5009CF4906C73F03BE3801CF3F03CF4A08D35913D86C25
                    E0803CE2975AEDB88BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC94205DC8E
                    43FF8229FB791DE28F41EB8F3EE98838FF7920FF7113FF7315FF7318FF7118FF
                    6D16FF6410F5590BE85108DC4B06AC3000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFCA4405E0944DFF862CEB6713EDFFFFE8F1FFA2ADBCFF7C1CD1AD82DCE0
                    E0B2AFA5E9802FE07C29C18C59C5864DE67C2DFF6C13B13200FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFCE4405E49B57FF8930E4671ADCBAA2EBD7BEAAAAA5
                    FF7716DEBA9EFFFFFFB9C8E0E47B2AE29244BAC1D1A2AAB7C38C54FF6B13B133
                    00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD04605E8A563FF8C33FF862BF1
                    7E21F5771BFF7E1AFF8026E45E10ED6C17ED791DFD7318F19E51F1F9FFCED1D9
                    D99454FF6C15B23400FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD34606EBB0
                    70FF8F38EF7018E2F1FFDAE6F39AA6B4FF8826D7A064DED1B9B7A895E98531E9
                    9752FFFFFFEFF5FFE69B52FF6F17B93601FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFD54806EFBA7FFF923BDE661AF3FFFFF3FFFFA5B0BEFF7F1DE0BA9DFFFF
                    FFB9C8DEE4832FDE9157FFFFFFF9FFFFEB9B4FFF731AB93700FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFD54806F5C78FFF953CFF943AE45D0DF36F12FD7F1D
                    FF882EDC6921EB7E2AE6802AFB7E21DC6B26E48C4BE99851ED7B23FF771FBE39
                    01FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB4B06F9D3A2FF9841F37B1FD3
                    DAE0D5CFCAA2A09AFF8F32D9974EDEC095BCA282ED8B3AE87F29E4A666D59B5F
                    E0883DFF7C20BE3B01FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB4A07FFE2
                    B7FF9B44E06F20FDFFFFF9FFFFA6B0C0FF8926E2BC9BFFFFFFB7C5DAE48838DE
                    9558FFFFFFCCDAEFC58F57FF7E23C53C02FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFDF4D07FFE9C5FFA047F7913FE48237F38E36EF8C32FF9135D77534ED91
                    44E08E3CF9852AD76F2CE89754DE9246E47F2BFF8228C73D03FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFDF5007FFEBC8FFA24CFF9D3D855440915D4C8E5D51
                    FFA241DA7924D57E31D18038FB8F38F17B21E27B25E47E2DF38330FF862BC93E
                    04FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE45008FFF1CFFFA652FF882704
                    19EB071ADA0005A0FFAB3A88684C7B83914D5763D18039A86B377B869758636F
                    91693DFF892FCC4104FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE65308FFF1
                    D9FFAA55EF822E0D189B131F97090B6BFFA5368C593B9A836D6F5F47DE7E2CA6
                    5D2F9D8977796951A8692BFF8E32CE4304FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFE95309FFF7DEFFAB58FFB25DFFAA4AFFAB45FFAB44FFA24CFF9741FF94
                    38FF9438FF953CFF8F37FF882FFF892CFF892FFF8C35D14304FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFEB550AFFF7E6FFB25FC59E3571B95178BC587EC05C
                    80C06186C5648CC86994CF6F9BD177A3D97CADDE85B7E68FC5EB98FF9E49D345
                    05FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEF590AFFFBEFFFB5677179120C
                    B03417B43A20BA4328C04C33C7543DCE5D4BD76759DE7167E67B78ED8886F392
                    9AFB9EFFA04AD54505FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1590BFFFB
                    F3FFBA6C646B140FB73819B73D21BE4529C54D33CE573CD16247D96B54E27461
                    E67E6DEF8978F18F83F597FFA34FDB4706FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFF55C0BFFFFFDFFC17356460C18771928731835711846741A597B1C6B82
                    20808923958E24AA9426BC9826CAA234D5B44EFFA650DB4B06FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFF75D0CFFFFFFFFCA80F5AA67FFA662FFAA62FFAB5D
                    FFA858FFA04DFF9742FF8C38FF8332FB7C2AF77522F16D1CED6817EB6314DE4C
                    07FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB9648F76312F76411F66513F3
                    6817F56E1BF57524F27B2CF38335F38B3FF3924CF39C57F5A566F5AF73F5B783
                    F7C295F7CDA6F9E0C7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
                  ImageKind = ikCustom
                  ButtonWidth = 30
                  ParentFont = False
                  TabOrder = 7
                  ZeroEmpty = False
                  DisabledTextColor = clBlack
                  DecimalPlacesAlwaysShown = True
                end
                object dbedtHOS_VALOR_RECEBER: TcxDBCurrencyEdit
                  Left = 298
                  Top = 27
                  DataBinding.DataField = 'HOS_VALOR_RECEBER'
                  DataBinding.DataSource = DMHospedagem.dsTB_HOSPEDAGEM
                  Enabled = False
                  ParentFont = False
                  Properties.Alignment.Horz = taRightJustify
                  Properties.DisplayFormat = ',0.00'
                  Properties.EditFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.BorderColor = clBackground
                  Style.BorderStyle = ebsUltraFlat
                  Style.Color = 15329769
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -16
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.TextColor = clBlack
                  Style.TextStyle = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clBackground
                  StyleDisabled.Color = 15329769
                  StyleDisabled.TextColor = clBlack
                  TabOrder = 0
                  Width = 97
                end
                object dbchkHOS_TIPO_DESCONTO: TcxDBCheckBox
                  Left = 10
                  Top = 108
                  Caption = 'Desconto em (%)'
                  DataBinding.DataField = 'HOS_TIPO_DESCONTO'
                  DataBinding.DataSource = DMHospedagem.dsTB_HOSPEDAGEM
                  ParentFont = False
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clBtnText
                  TabOrder = 4
                  Width = 123
                end
                object dbchkHOS_TIPO_ACRESCIMO: TcxDBCheckBox
                  Left = 139
                  Top = 108
                  Caption = 'Acr'#233'scimo em (%)'
                  DataBinding.DataField = 'HOS_TIPO_ACRESCIMO'
                  DataBinding.DataSource = DMHospedagem.dsTB_HOSPEDAGEM
                  ParentFont = False
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clBtnText
                  TabOrder = 6
                  Width = 119
                end
                object dbedtHOS_TOTAL_PRODUTOS: TcxDBCurrencyEdit
                  Left = 106
                  Top = 27
                  DataBinding.DataField = 'HOS_TOTAL_PRODUTOS'
                  DataBinding.DataSource = DMHospedagem.dsTB_HOSPEDAGEM
                  Enabled = False
                  ParentFont = False
                  Properties.Alignment.Horz = taRightJustify
                  Properties.DisplayFormat = ',0.00'
                  Properties.EditFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.BorderColor = clBackground
                  Style.BorderStyle = ebsUltraFlat
                  Style.Color = 15329769
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -16
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.TextColor = clBlack
                  Style.TextStyle = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clBackground
                  StyleDisabled.Color = 15329769
                  StyleDisabled.TextColor = clBlack
                  TabOrder = 1
                  Width = 90
                end
                object dbedtHOS_TOTAL_DIARIA: TcxDBCurrencyEdit
                  Left = 10
                  Top = 27
                  DataBinding.DataField = 'HOS_TOTAL_DIARIA'
                  DataBinding.DataSource = DMHospedagem.dsTB_HOSPEDAGEM
                  Enabled = False
                  ParentFont = False
                  Properties.Alignment.Horz = taRightJustify
                  Properties.DisplayFormat = ',0.00'
                  Properties.EditFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.BorderColor = clBackground
                  Style.BorderStyle = ebsUltraFlat
                  Style.Color = 15329769
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -16
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.TextColor = clBlack
                  Style.TextStyle = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clBackground
                  StyleDisabled.Color = 15329769
                  StyleDisabled.TextColor = clBlack
                  TabOrder = 2
                  Width = 90
                end
                object dbedtHOS_ACRESCIMO: TJvDBCalcEdit
                  Left = 139
                  Top = 77
                  Width = 123
                  Height = 27
                  CheckOnExit = True
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -16
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Glyph.Data = {
                    F6060000424DF606000000000000360000002800000018000000180000000100
                    180000000000C0060000EF0A0000EF0A00000000000000000000FFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFDA8542BC3E04C24105C34F0ECB5F1DD17332DA894C
                    E1A06BE9BA90F3D5BAFCF2E8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC33F04D9853BFF822AFF7F26F7
                    711BEF6413E25B0EDA5009CF4906C73F03BE3801CF3F03CF4A08D35913D86C25
                    E0803CE2975AEDB88BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC94205DC8E
                    43FF8229FB791DE28F41EB8F3EE98838FF7920FF7113FF7315FF7318FF7118FF
                    6D16FF6410F5590BE85108DC4B06AC3000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFCA4405E0944DFF862CEB6713EDFFFFE8F1FFA2ADBCFF7C1CD1AD82DCE0
                    E0B2AFA5E9802FE07C29C18C59C5864DE67C2DFF6C13B13200FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFCE4405E49B57FF8930E4671ADCBAA2EBD7BEAAAAA5
                    FF7716DEBA9EFFFFFFB9C8E0E47B2AE29244BAC1D1A2AAB7C38C54FF6B13B133
                    00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD04605E8A563FF8C33FF862BF1
                    7E21F5771BFF7E1AFF8026E45E10ED6C17ED791DFD7318F19E51F1F9FFCED1D9
                    D99454FF6C15B23400FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD34606EBB0
                    70FF8F38EF7018E2F1FFDAE6F39AA6B4FF8826D7A064DED1B9B7A895E98531E9
                    9752FFFFFFEFF5FFE69B52FF6F17B93601FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFD54806EFBA7FFF923BDE661AF3FFFFF3FFFFA5B0BEFF7F1DE0BA9DFFFF
                    FFB9C8DEE4832FDE9157FFFFFFF9FFFFEB9B4FFF731AB93700FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFD54806F5C78FFF953CFF943AE45D0DF36F12FD7F1D
                    FF882EDC6921EB7E2AE6802AFB7E21DC6B26E48C4BE99851ED7B23FF771FBE39
                    01FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB4B06F9D3A2FF9841F37B1FD3
                    DAE0D5CFCAA2A09AFF8F32D9974EDEC095BCA282ED8B3AE87F29E4A666D59B5F
                    E0883DFF7C20BE3B01FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB4A07FFE2
                    B7FF9B44E06F20FDFFFFF9FFFFA6B0C0FF8926E2BC9BFFFFFFB7C5DAE48838DE
                    9558FFFFFFCCDAEFC58F57FF7E23C53C02FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFDF4D07FFE9C5FFA047F7913FE48237F38E36EF8C32FF9135D77534ED91
                    44E08E3CF9852AD76F2CE89754DE9246E47F2BFF8228C73D03FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFDF5007FFEBC8FFA24CFF9D3D855440915D4C8E5D51
                    FFA241DA7924D57E31D18038FB8F38F17B21E27B25E47E2DF38330FF862BC93E
                    04FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE45008FFF1CFFFA652FF882704
                    19EB071ADA0005A0FFAB3A88684C7B83914D5763D18039A86B377B869758636F
                    91693DFF892FCC4104FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE65308FFF1
                    D9FFAA55EF822E0D189B131F97090B6BFFA5368C593B9A836D6F5F47DE7E2CA6
                    5D2F9D8977796951A8692BFF8E32CE4304FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFE95309FFF7DEFFAB58FFB25DFFAA4AFFAB45FFAB44FFA24CFF9741FF94
                    38FF9438FF953CFF8F37FF882FFF892CFF892FFF8C35D14304FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFEB550AFFF7E6FFB25FC59E3571B95178BC587EC05C
                    80C06186C5648CC86994CF6F9BD177A3D97CADDE85B7E68FC5EB98FF9E49D345
                    05FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEF590AFFFBEFFFB5677179120C
                    B03417B43A20BA4328C04C33C7543DCE5D4BD76759DE7167E67B78ED8886F392
                    9AFB9EFFA04AD54505FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1590BFFFB
                    F3FFBA6C646B140FB73819B73D21BE4529C54D33CE573CD16247D96B54E27461
                    E67E6DEF8978F18F83F597FFA34FDB4706FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFF55C0BFFFFFDFFC17356460C18771928731835711846741A597B1C6B82
                    20808923958E24AA9426BC9826CAA234D5B44EFFA650DB4B06FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFF75D0CFFFFFFFFCA80F5AA67FFA662FFAA62FFAB5D
                    FFA858FFA04DFF9742FF8C38FF8332FB7C2AF77522F16D1CED6817EB6314DE4C
                    07FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB9648F76312F76411F66513F3
                    6817F56E1BF57524F27B2CF38335F38B3FF3924CF39C57F5A566F5AF73F5B783
                    F7C295F7CDA6F9E0C7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
                  ImageKind = ikCustom
                  ParentFont = False
                  TabOrder = 5
                  DecimalPlacesAlwaysShown = True
                  DataField = 'HOS_ACRESCIMO'
                  DataSource = DMHospedagem.dsTB_HOSPEDAGEM
                end
                object dbedtHOS_DESCONTO: TJvDBCalcEdit
                  Left = 10
                  Top = 77
                  Width = 123
                  Height = 27
                  CheckOnExit = True
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -16
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Glyph.Data = {
                    F6060000424DF606000000000000360000002800000018000000180000000100
                    180000000000C0060000EF0A0000EF0A00000000000000000000FFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFDA8542BC3E04C24105C34F0ECB5F1DD17332DA894C
                    E1A06BE9BA90F3D5BAFCF2E8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC33F04D9853BFF822AFF7F26F7
                    711BEF6413E25B0EDA5009CF4906C73F03BE3801CF3F03CF4A08D35913D86C25
                    E0803CE2975AEDB88BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC94205DC8E
                    43FF8229FB791DE28F41EB8F3EE98838FF7920FF7113FF7315FF7318FF7118FF
                    6D16FF6410F5590BE85108DC4B06AC3000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFCA4405E0944DFF862CEB6713EDFFFFE8F1FFA2ADBCFF7C1CD1AD82DCE0
                    E0B2AFA5E9802FE07C29C18C59C5864DE67C2DFF6C13B13200FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFCE4405E49B57FF8930E4671ADCBAA2EBD7BEAAAAA5
                    FF7716DEBA9EFFFFFFB9C8E0E47B2AE29244BAC1D1A2AAB7C38C54FF6B13B133
                    00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD04605E8A563FF8C33FF862BF1
                    7E21F5771BFF7E1AFF8026E45E10ED6C17ED791DFD7318F19E51F1F9FFCED1D9
                    D99454FF6C15B23400FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD34606EBB0
                    70FF8F38EF7018E2F1FFDAE6F39AA6B4FF8826D7A064DED1B9B7A895E98531E9
                    9752FFFFFFEFF5FFE69B52FF6F17B93601FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFD54806EFBA7FFF923BDE661AF3FFFFF3FFFFA5B0BEFF7F1DE0BA9DFFFF
                    FFB9C8DEE4832FDE9157FFFFFFF9FFFFEB9B4FFF731AB93700FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFD54806F5C78FFF953CFF943AE45D0DF36F12FD7F1D
                    FF882EDC6921EB7E2AE6802AFB7E21DC6B26E48C4BE99851ED7B23FF771FBE39
                    01FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB4B06F9D3A2FF9841F37B1FD3
                    DAE0D5CFCAA2A09AFF8F32D9974EDEC095BCA282ED8B3AE87F29E4A666D59B5F
                    E0883DFF7C20BE3B01FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB4A07FFE2
                    B7FF9B44E06F20FDFFFFF9FFFFA6B0C0FF8926E2BC9BFFFFFFB7C5DAE48838DE
                    9558FFFFFFCCDAEFC58F57FF7E23C53C02FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFDF4D07FFE9C5FFA047F7913FE48237F38E36EF8C32FF9135D77534ED91
                    44E08E3CF9852AD76F2CE89754DE9246E47F2BFF8228C73D03FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFDF5007FFEBC8FFA24CFF9D3D855440915D4C8E5D51
                    FFA241DA7924D57E31D18038FB8F38F17B21E27B25E47E2DF38330FF862BC93E
                    04FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE45008FFF1CFFFA652FF882704
                    19EB071ADA0005A0FFAB3A88684C7B83914D5763D18039A86B377B869758636F
                    91693DFF892FCC4104FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE65308FFF1
                    D9FFAA55EF822E0D189B131F97090B6BFFA5368C593B9A836D6F5F47DE7E2CA6
                    5D2F9D8977796951A8692BFF8E32CE4304FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFE95309FFF7DEFFAB58FFB25DFFAA4AFFAB45FFAB44FFA24CFF9741FF94
                    38FF9438FF953CFF8F37FF882FFF892CFF892FFF8C35D14304FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFEB550AFFF7E6FFB25FC59E3571B95178BC587EC05C
                    80C06186C5648CC86994CF6F9BD177A3D97CADDE85B7E68FC5EB98FF9E49D345
                    05FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEF590AFFFBEFFFB5677179120C
                    B03417B43A20BA4328C04C33C7543DCE5D4BD76759DE7167E67B78ED8886F392
                    9AFB9EFFA04AD54505FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1590BFFFB
                    F3FFBA6C646B140FB73819B73D21BE4529C54D33CE573CD16247D96B54E27461
                    E67E6DEF8978F18F83F597FFA34FDB4706FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFF55C0BFFFFFDFFC17356460C18771928731835711846741A597B1C6B82
                    20808923958E24AA9426BC9826CAA234D5B44EFFA650DB4B06FFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFF75D0CFFFFFFFFCA80F5AA67FFA662FFAA62FFAB5D
                    FFA858FFA04DFF9742FF8C38FF8332FB7C2AF77522F16D1CED6817EB6314DE4C
                    07FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB9648F76312F76411F66513F3
                    6817F56E1BF57524F27B2CF38335F38B3FF3924CF39C57F5A566F5AF73F5B783
                    F7C295F7CDA6F9E0C7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
                  ImageKind = ikCustom
                  ParentFont = False
                  TabOrder = 3
                  DecimalPlacesAlwaysShown = True
                  DataField = 'HOS_DESCONTO'
                  DataSource = DMHospedagem.dsTB_HOSPEDAGEM
                end
                object dbedtHOS_VALOR_LIGACAO: TcxDBCurrencyEdit
                  Left = 202
                  Top = 27
                  DataBinding.DataField = 'HOS_VALOR_LIGACAO'
                  DataBinding.DataSource = DMHospedagem.dsTB_HOSPEDAGEM
                  Enabled = False
                  ParentFont = False
                  Properties.Alignment.Horz = taRightJustify
                  Properties.DisplayFormat = ',0.00'
                  Properties.EditFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.BorderColor = clBackground
                  Style.BorderStyle = ebsUltraFlat
                  Style.Color = 15329769
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -16
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.TextColor = clBlack
                  Style.TextStyle = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clBackground
                  StyleDisabled.Color = 15329769
                  StyleDisabled.TextColor = clBlack
                  TabOrder = 8
                  Width = 90
                end
              end
              object pnlFormaPagto: TPanel
                Left = 414
                Top = 4
                Width = 448
                Height = 131
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlFormaPagto'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                ExplicitTop = 99
                ExplicitWidth = 505
                ExplicitHeight = 139
                object cxgrdFormasPagamento: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 444
                  Height = 127
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -16
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  ExplicitWidth = 501
                  ExplicitHeight = 135
                  object cxgrdbtblvwFormasPagamentoDBTableView1: TcxGridDBTableView
                    OnKeyDown = cxgrdbtblvwFormasPagamentoDBTableView1KeyDown
                    Navigator.Buttons.CustomButtons = <>
                    DataController.DataModeController.DetailInSQLMode = True
                    DataController.DataModeController.GridMode = True
                    DataController.DataModeController.SmartRefresh = True
                    DataController.DataSource = DMHospedagem.dsLISTA_FORMA_PGTO
                    DataController.KeyFieldNames = 'FPG_ID'
                    DataController.Options = [dcoAnsiSort, dcoSaveExpanding, dcoSortByDisplayText]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <>
                    DataController.Summary.SummaryGroups = <>
                    DataController.Summary.Options = [soSelectedRecords]
                    OptionsBehavior.FocusCellOnTab = True
                    OptionsBehavior.IncSearch = True
                    OptionsBehavior.FocusCellOnCycle = True
                    OptionsCustomize.ColumnFiltering = False
                    OptionsCustomize.ColumnGrouping = False
                    OptionsCustomize.ColumnHidingOnGrouping = False
                    OptionsCustomize.ColumnHorzSizing = False
                    OptionsCustomize.ColumnMoving = False
                    OptionsCustomize.ColumnSorting = False
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Editing = False
                    OptionsData.Inserting = False
                    OptionsSelection.CellSelect = False
                    OptionsSelection.HideFocusRectOnExit = False
                    OptionsSelection.InvertSelect = False
                    OptionsView.NoDataToDisplayInfoText = 'Usu'#225'rio n'#227'o possui permiss'#227'o para Finalizar Or'#231'amento'
                    OptionsView.CellAutoHeight = True
                    OptionsView.ColumnAutoWidth = True
                    OptionsView.GroupByBox = False
                    OptionsView.Header = False
                    OptionsView.Indicator = True
                    object gridItensDBTableView1FPG_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'FPG_DESCRICAO'
                      FooterAlignmentHorz = taCenter
                      GroupSummaryAlignment = taCenter
                      HeaderAlignmentHorz = taCenter
                      HeaderGlyphAlignmentHorz = taCenter
                    end
                  end
                  object cxgrdlvlFormasPagamentoLevel1: TcxGridLevel
                    GridView = cxgrdbtblvwFormasPagamentoDBTableView1
                  end
                end
              end
            end
            object pnlPgtoMostra: TPanel
              Left = 2
              Top = 141
              Width = 866
              Height = 251
              Align = alClient
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 1
              ExplicitTop = 244
              ExplicitWidth = 870
              ExplicitHeight = 224
              object pgcFinanceiro: TPageControl
                Left = 4
                Top = 4
                Width = 858
                Height = 243
                ActivePage = tsRecebimentos
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                ExplicitWidth = 862
                ExplicitHeight = 216
                object tsRecebimentos: TTabSheet
                  Caption = 'Recebimentos'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ExplicitWidth = 907
                  ExplicitHeight = 167
                  object pnlRecebimento: TPanel
                    Left = 0
                    Top = 0
                    Width = 850
                    Height = 215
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
                    ExplicitWidth = 907
                    ExplicitHeight = 167
                    object cxgrdRecebimentos: TcxGrid
                      Left = 2
                      Top = 2
                      Width = 846
                      Height = 211
                      Align = alClient
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      ExplicitWidth = 903
                      ExplicitHeight = 163
                      object cxgrdRecebimentosDBTableView1: TcxGridDBTableView
                        Navigator.Buttons.CustomButtons = <>
                        DataController.DataSource = DMHospedagem.dsLISTA_RECEBIMENTO
                        DataController.Summary.DefaultGroupSummaryItems = <>
                        DataController.Summary.FooterSummaryItems = <
                          item
                            Format = ',0'
                            Kind = skCount
                            FieldName = 'REC_STATUS'
                            Column = cxgrdRecebimentosDBTableView1REC_STATUS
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
                        object cxgrdRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn
                          DataBinding.FieldName = 'REC_STATUS'
                          PropertiesClassName = 'TcxImageComboBoxProperties'
                          Properties.Images = DMBase.ilCirculosStatus
                          Properties.Items = <
                            item
                              Description = 'ABERTO'
                              ImageIndex = 0
                              Value = 'AB'
                            end
                            item
                              Description = 'BAIXADO'
                              ImageIndex = 1
                              Value = 'BX'
                            end
                            item
                              Description = 'CANCELADO'
                              ImageIndex = 2
                              Value = 'CN'
                            end
                            item
                              Description = 'PARC. BAIXADO'
                              ImageIndex = 5
                              Value = 'PB'
                            end
                            item
                              Description = 'PG. CART'#195'O'
                              ImageIndex = 6
                              Value = 'PC'
                            end>
                          Properties.ShowDescriptions = False
                          Width = 48
                        end
                        object cxgrdRecebimentosDBTableView1REC_ID: TcxGridDBColumn
                          DataBinding.FieldName = 'REC_ID'
                          Width = 56
                        end
                        object cxgrdRecebimentosDBTableView1REC_ESPECIE_MOEDA: TcxGridDBColumn
                          DataBinding.FieldName = 'REC_ESPECIE_MOEDA'
                          PropertiesClassName = 'TcxImageComboBoxProperties'
                          Properties.Items = <
                            item
                              Description = 'DINHEIRO'
                              ImageIndex = 0
                              Value = 'DN'
                            end
                            item
                              Description = 'CHEQUE'
                              Value = 'CH'
                            end
                            item
                              Description = 'CART'#195'O D'#201'BITO'
                              Value = 'CD'
                            end
                            item
                              Description = 'CART'#195'O CR'#201'DITO'
                              Value = 'CC'
                            end
                            item
                              Description = 'PRAZO'
                              Value = 'PZ'
                            end
                            item
                              Description = 'BOLETO'
                              Value = 'BL'
                            end
                            item
                              Description = 'PIX'
                              Value = 'PX'
                            end
                            item
                              Description = 'FATURA'
                              Value = 'FT'
                            end>
                          Width = 130
                        end
                        object cxgrdRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn
                          DataBinding.FieldName = 'REC_DT_EMISSAO'
                          Width = 94
                        end
                        object cxgrdRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn
                          DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                          Width = 76
                        end
                        object cxgrdRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn
                          DataBinding.FieldName = 'REC_DOCUMENTO'
                          Width = 101
                        end
                        object cxgrdRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn
                          DataBinding.FieldName = 'VALOR_DOCUMENTO'
                          Width = 108
                        end
                        object cxgrdRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn
                          DataBinding.FieldName = 'REC_VALOR'
                          Width = 104
                        end
                        object cxgrdRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn
                          DataBinding.FieldName = 'VALOR_ABERTO'
                          Width = 100
                        end
                        object cxgrdRecebimentosDBTableView1REC_BOLETO: TcxGridDBColumn
                          DataBinding.FieldName = 'REC_BOLETO'
                          Width = 69
                        end
                      end
                      object cxgrdRecebimentosLevel1: TcxGridLevel
                        GridView = cxgrdRecebimentosDBTableView1
                      end
                    end
                  end
                end
                object tsChequeRecebido: TTabSheet
                  Caption = 'Cheques Recebidos'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ImageIndex = 1
                  ParentFont = False
                  ExplicitHeight = 167
                  object pnlChequeRecebidos: TPanel
                    Left = 0
                    Top = 0
                    Width = 850
                    Height = 215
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
                    ExplicitHeight = 167
                    object cxgrdCheques: TcxGrid
                      Left = 2
                      Top = 2
                      Width = 846
                      Height = 211
                      Align = alClient
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      ExplicitHeight = 163
                      object cxGridDBTableView1: TcxGridDBTableView
                        Navigator.Buttons.CustomButtons = <>
                        DataController.DataSource = DMHospedagem.dsLISTA_CHEQUE_RECEBIDO
                        DataController.Summary.DefaultGroupSummaryItems = <>
                        DataController.Summary.FooterSummaryItems = <
                          item
                            Format = ',0'
                            Kind = skCount
                            FieldName = 'CHR_ID'
                            Column = cxGridDBTableView1CHR_STATUS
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
                        object cxGridDBTableView1CHR_STATUS: TcxGridDBColumn
                          DataBinding.FieldName = 'CHR_STATUS'
                          PropertiesClassName = 'TcxImageComboBoxProperties'
                          Properties.Images = DMBase.ilCirculosStatus
                          Properties.Items = <
                            item
                              Description = 'ABERTO'
                              ImageIndex = 0
                              Value = 'AB'
                            end
                            item
                              Description = 'BAIXADO'
                              ImageIndex = 1
                              Value = 'BX'
                            end
                            item
                              Description = 'CANCELADO'
                              ImageIndex = 2
                              Value = 'CN'
                            end>
                          Properties.PopupAlignment = taCenter
                          Properties.ShowDescriptions = False
                          Width = 47
                        end
                        object cxGridDBTableView1CHR_SITUACAO: TcxGridDBColumn
                          DataBinding.FieldName = 'CHR_SITUACAO'
                          PropertiesClassName = 'TcxImageComboBoxProperties'
                          Properties.Images = DMBase.ilCirculosStatus
                          Properties.Items = <
                            item
                              Description = 'RECEBIDO'
                              ImageIndex = 11
                              Value = 'CR'
                            end
                            item
                              Description = 'DEPOSITADO'
                              ImageIndex = 9
                              Value = 'CD'
                            end
                            item
                              Description = 'DEVOLVIDO'
                              ImageIndex = 12
                              Value = 'C1'
                            end
                            item
                              Description = '2 DEVOLU'#199#195'O'
                              ImageIndex = 13
                              Value = 'C2'
                            end
                            item
                              Description = 'INADIPLENCIA'
                              ImageIndex = 14
                              Value = 'CI'
                            end
                            item
                              Description = 'CANCELADO'
                              ImageIndex = 8
                              Value = 'CC'
                            end>
                          Properties.PopupAlignment = taCenter
                          Properties.ShowDescriptions = False
                          Width = 58
                        end
                        object cxGridDBTableView1CHR_ID: TcxGridDBColumn
                          DataBinding.FieldName = 'CHR_ID'
                          Width = 62
                        end
                        object cxGridDBTableView1CHR_BANCO: TcxGridDBColumn
                          DataBinding.FieldName = 'CHR_BANCO'
                          Width = 49
                        end
                        object cxGridDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn
                          DataBinding.FieldName = 'CHR_NUMERO_AGENCIA'
                          Width = 68
                        end
                        object cxGridDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn
                          DataBinding.FieldName = 'CHR_NUMERO_CONTA'
                          Width = 84
                        end
                        object cxGridDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn
                          DataBinding.FieldName = 'CHR_NUMERO_CHEQUE'
                        end
                        object cxGridDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn
                          DataBinding.FieldName = 'CHR_DT_EMISSAO'
                        end
                        object cxGridDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn
                          DataBinding.FieldName = 'CHR_DT_VENCIMENTO'
                        end
                        object cxGridDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn
                          DataBinding.FieldName = 'CHR_VALOR_CHEQUE'
                          Styles.Content = cxstylCor3
                          Width = 100
                        end
                        object cxGridDBTableView1EMT_RSOCIAL_NOME: TcxGridDBColumn
                          DataBinding.FieldName = 'EMT_RSOCIAL_NOME'
                          Width = 333
                        end
                      end
                      object cxGridLevel2: TcxGridLevel
                        GridView = cxGridDBTableView1
                      end
                    end
                  end
                end
                object tsMovCaixa: TTabSheet
                  Caption = 'Movimentos Caixa'
                  ImageIndex = 2
                  ExplicitHeight = 167
                  object pnl1: TPanel
                    Left = 0
                    Top = 0
                    Width = 850
                    Height = 215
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
                    ExplicitHeight = 167
                    object cxgrdMovCaixa: TcxGrid
                      Left = 2
                      Top = 2
                      Width = 846
                      Height = 211
                      Align = alClient
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      ExplicitHeight = 163
                      object cxgrdbtblvwMovCaixa: TcxGridDBTableView
                        Navigator.Buttons.CustomButtons = <>
                        FilterBox.Visible = fvNever
                        DataController.DataModeController.SmartRefresh = True
                        DataController.DataSource = DMHospedagem.dsLISTA_MOVIMENTO_CAIXA
                        DataController.Filter.Options = [fcoCaseInsensitive]
                        DataController.Summary.DefaultGroupSummaryItems = <>
                        DataController.Summary.FooterSummaryItems = <
                          item
                            Format = ',0'
                            Kind = skCount
                            FieldName = 'MOV_ID'
                            Column = cxgrdbclmnMovCaixaMOV_STATUS
                          end
                          item
                            Format = ',0.00'
                            Kind = skSum
                            FieldName = 'MOV_VALOR'
                            Column = cxgrdbclmnMovCaixaMOV_VALOR
                          end>
                        DataController.Summary.SummaryGroups = <>
                        FilterRow.Visible = True
                        FilterRow.ApplyChanges = fracImmediately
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
                        object cxgrdbclmnMovCaixaMOV_STATUS: TcxGridDBColumn
                          DataBinding.FieldName = 'MOV_STATUS'
                          PropertiesClassName = 'TcxImageComboBoxProperties'
                          Properties.Images = DMBase.ilCirculosStatus
                          Properties.Items = <
                            item
                              Description = 'COMPENSADO'
                              ImageIndex = 1
                              Value = 'P'
                            end
                            item
                              Description = 'CANCELADO'
                              ImageIndex = 2
                              Value = 'C'
                            end
                            item
                              Description = 'AGENDADO'
                              ImageIndex = 0
                              Value = 'A'
                            end>
                          Properties.ShowDescriptions = False
                          Width = 62
                        end
                        object cxgrdbclmnMovCaixaMOV_ID: TcxGridDBColumn
                          DataBinding.FieldName = 'MOV_ID'
                        end
                        object cxgrdbclmnMovCaixaMOV_DT_EMISSAO: TcxGridDBColumn
                          DataBinding.FieldName = 'MOV_DT_EMISSAO'
                          Width = 76
                        end
                        object cxgrdbclmnMovCaixaMOV_DEBITO_CREDITO: TcxGridDBColumn
                          DataBinding.FieldName = 'MOV_DEBITO_CREDITO'
                          PropertiesClassName = 'TcxImageComboBoxProperties'
                          Properties.Alignment.Horz = taCenter
                          Properties.Items = <
                            item
                              Description = 'D'#201'BITO'
                              ImageIndex = 0
                              Value = 'D'
                            end
                            item
                              Description = 'CR'#201'DITO'
                              Value = 'C'
                            end>
                          Width = 87
                        end
                        object cxgrdbclmnMovCaixaMOV_ESPECIE_MOEDA: TcxGridDBColumn
                          DataBinding.FieldName = 'MOV_ESPECIE_MOEDA'
                          PropertiesClassName = 'TcxImageComboBoxProperties'
                          Properties.Items = <
                            item
                              Description = 'DINHEIRO'
                              ImageIndex = 0
                              Value = 'DN'
                            end
                            item
                              Description = 'CHEQUE'
                              Value = 'CH'
                            end
                            item
                              Description = 'TRANS.BANC.'
                              Value = 'TB'
                            end
                            item
                              Description = 'CART'#195'O CR'#201'DITO'
                              Value = 'CC'
                            end
                            item
                              Description = 'CREDITO'
                              Value = 'CR'
                            end
                            item
                              Description = 'CART'#195'O D'#201'BITO'
                              Value = 'CD'
                            end
                            item
                              Description = 'PRAZO'
                              Value = 'PZ'
                            end>
                          Width = 103
                        end
                        object cxgrdbclmnMovCaixaMOV_VALOR: TcxGridDBColumn
                          DataBinding.FieldName = 'MOV_VALOR'
                          Styles.Content = cxstylCor3
                          Width = 87
                        end
                        object cxgrdbclmnMovCaixaMOV_HISTORICO: TcxGridDBColumn
                          DataBinding.FieldName = 'MOV_HISTORICO'
                          Width = 255
                        end
                        object cxgrdbclmnMovCaixaMOV_DT_COMPENSADO: TcxGridDBColumn
                          DataBinding.FieldName = 'MOV_DT_COMPENSADO'
                          Width = 99
                        end
                        object cxgrdbclmnMovCaixaMOV_DT_AGENDADO: TcxGridDBColumn
                          DataBinding.FieldName = 'MOV_DT_AGENDADO'
                          Width = 94
                        end
                        object cxgrdbclmnMovCaixaPLC_CODIGO: TcxGridDBColumn
                          DataBinding.FieldName = 'PLC_CODIGO'
                          Width = 99
                        end
                        object cxgrdbclmnMovCaixaPLC_DESCRICAO: TcxGridDBColumn
                          DataBinding.FieldName = 'PLC_DESCRICAO'
                          Width = 190
                        end
                        object cxgrdbclmnMovCaixaMOV_USUARIO: TcxGridDBColumn
                          DataBinding.FieldName = 'MOV_USUARIO'
                        end
                        object cxgrdbclmnMovCaixaUSU_NOME: TcxGridDBColumn
                          DataBinding.FieldName = 'USU_NOME'
                          Width = 144
                        end
                        object cxgrdbclmnMovCaixaMOV_ORIGEM: TcxGridDBColumn
                          DataBinding.FieldName = 'MOV_ORIGEM'
                          Width = 86
                        end
                        object cxgrdbclmnMovCaixaMOV_ID_ORIGEM: TcxGridDBColumn
                          DataBinding.FieldName = 'MOV_ID_ORIGEM'
                        end
                      end
                      object cxGridLevel3: TcxGridLevel
                        GridView = cxgrdbtblvwMovCaixa
                      end
                    end
                  end
                end
                object tsValores: TTabSheet
                  Caption = 'Valores Di'#225'ria'
                  ImageIndex = 3
                  ExplicitHeight = 167
                  object Panel6: TPanel
                    Left = 0
                    Top = 0
                    Width = 850
                    Height = 215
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
                    ExplicitHeight = 167
                    object cxGrid1: TcxGrid
                      Left = 2
                      Top = 2
                      Width = 846
                      Height = 211
                      Align = alClient
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = '3'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      ExplicitHeight = 163
                      object cxGridDBTableView2: TcxGridDBTableView
                        Navigator.Buttons.CustomButtons = <>
                        DataController.DataSource = DMHospedagem.dsLISTA_HOSP_VALORES
                        DataController.Summary.DefaultGroupSummaryItems = <>
                        DataController.Summary.FooterSummaryItems = <
                          item
                            Format = ',0'
                            Kind = skCount
                            FieldName = 'HPRD_SEQUENCIA'
                          end
                          item
                            Format = ',0.00'
                            Kind = skSum
                            FieldName = 'HPRD_QUANTIDADE'
                          end
                          item
                            Format = ',0.00'
                            Kind = skSum
                            FieldName = 'HPRD_VALOR_TOTAL'
                          end>
                        DataController.Summary.SummaryGroups = <>
                        FilterRow.Visible = True
                        OptionsCustomize.ColumnsQuickCustomization = True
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
                        object cxGridDBColumn1: TcxGridDBColumn
                          DataBinding.FieldName = 'HOSV_DATA_VALOR'
                          Width = 87
                        end
                        object cxGridDBColumn2: TcxGridDBColumn
                          DataBinding.FieldName = 'HOSV_QTDE_HOSPEDE'
                        end
                        object cxGridDBColumn3: TcxGridDBColumn
                          DataBinding.FieldName = 'HOSV_NOVO_VALOR'
                          Width = 107
                        end
                      end
                      object cxGridBandedTableView3: TcxGridBandedTableView
                        Navigator.Buttons.CustomButtons = <>
                        DataController.Summary.DefaultGroupSummaryItems = <>
                        DataController.Summary.FooterSummaryItems = <>
                        DataController.Summary.SummaryGroups = <>
                        Bands = <
                          item
                          end>
                      end
                      object cxGridLevel4: TcxGridLevel
                        GridView = cxGridDBTableView2
                      end
                    end
                  end
                end
                object tsLigacoes: TTabSheet
                  Caption = 'Liga'#231#245'es'
                  ImageIndex = 4
                  ExplicitHeight = 167
                  object cxgrdLigacoes: TcxGrid
                    Left = 0
                    Top = 0
                    Width = 850
                    Height = 215
                    Align = alClient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = '3'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    ExplicitHeight = 167
                    object cxgrdbtblvwLigacoes: TcxGridDBTableView
                      Navigator.Buttons.CustomButtons = <>
                      DataController.DataSource = DMHospedagem.dsLISTA_HOSP_LIGACAO
                      DataController.Summary.DefaultGroupSummaryItems = <>
                      DataController.Summary.FooterSummaryItems = <
                        item
                          Format = ',0'
                          Kind = skCount
                          FieldName = 'HPRD_SEQUENCIA'
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'HPRD_QUANTIDADE'
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'HPRD_VALOR_TOTAL'
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          Column = gridItensDBTableView1LigacoesHLIG_VALOR
                        end
                        item
                          Kind = skCount
                          Column = gridItensDBTableView1LigacoesHLIG_DATA
                        end>
                      DataController.Summary.SummaryGroups = <>
                      FilterRow.Visible = True
                      OptionsCustomize.ColumnsQuickCustomization = True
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
                      object gridItensDBTableView1LigacoesHLIG_DATA: TcxGridDBColumn
                        DataBinding.FieldName = 'HLIG_DATA'
                        Width = 71
                      end
                      object gridItensDBTableView1LigacoesHLIG_HORA: TcxGridDBColumn
                        DataBinding.FieldName = 'HLIG_HORA'
                      end
                      object gridItensDBTableView1LigacoesHLIG_DURACAO: TcxGridDBColumn
                        DataBinding.FieldName = 'HLIG_DURACAO'
                      end
                      object gridItensDBTableView1LigacoesHLIG_TELEFONE: TcxGridDBColumn
                        DataBinding.FieldName = 'HLIG_TELEFONE'
                      end
                      object gridItensDBTableView1LigacoesHLIG_VALOR: TcxGridDBColumn
                        DataBinding.FieldName = 'HLIG_VALOR'
                        Width = 97
                      end
                    end
                    object cxgrdbndtblvw2: TcxGridBandedTableView
                      Navigator.Buttons.CustomButtons = <>
                      DataController.Summary.DefaultGroupSummaryItems = <>
                      DataController.Summary.FooterSummaryItems = <>
                      DataController.Summary.SummaryGroups = <>
                      Bands = <
                        item
                        end>
                    end
                    object cxgrdlvl2: TcxGridLevel
                      GridView = cxgrdbtblvwLigacoes
                    end
                  end
                end
              end
            end
            object grpTotalizadores: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 395
              Width = 860
              Height = 65
              Align = alBottom
              Caption = '| Totalizadores |'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              ExplicitTop = 450
              ExplicitWidth = 917
              object Label30: TLabel
                Left = 152
                Top = 15
                Width = 91
                Height = 13
                Caption = 'Valor Acr'#233'scimo'
                FocusControl = dbedtHOS_VALOR_ACRESCIMO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label31: TLabel
                Left = 11
                Top = 15
                Width = 53
                Height = 13
                Caption = 'Sub Total'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label32: TLabel
                Left = 434
                Top = 15
                Width = 61
                Height = 13
                Caption = 'Valor Total'
                FocusControl = dbedtHOS_VALOR_TOTAL
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label33: TLabel
                Left = 575
                Top = 15
                Width = 84
                Height = 13
                Caption = 'Total Recebido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblDiferenca: TLabel
                Left = 716
                Top = 15
                Width = 54
                Height = 13
                Caption = 'Diferen'#231'a'
                FocusControl = dbedtHOS_VALOR_RECEBIDO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label36: TLabel
                Left = 293
                Top = 15
                Width = 85
                Height = 13
                Caption = 'Valor Desconto'
                FocusControl = dbedtHOS_VALOR_DESCONTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object dbedtHOS_VALOR_ACRESCIMO: TcxDBCurrencyEdit
                Left = 152
                Top = 31
                DataBinding.DataField = 'HOS_VALOR_ACRESCIMO'
                DataBinding.DataSource = DMHospedagem.dsTB_HOSPEDAGEM
                ParentFont = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clMaroon
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 1
                Width = 135
              end
              object dbedtHOS_SUB_TOTAL: TcxDBCurrencyEdit
                Left = 11
                Top = 31
                DataBinding.DataField = 'HOS_SUB_TOTAL'
                DataBinding.DataSource = DMHospedagem.dsTB_HOSPEDAGEM
                ParentFont = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 135
              end
              object dbedtHOS_VALOR_TOTAL: TcxDBCurrencyEdit
                Left = 434
                Top = 31
                DataBinding.DataField = 'HOS_VALOR_TOTAL'
                DataBinding.DataSource = DMHospedagem.dsTB_HOSPEDAGEM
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
                Width = 135
              end
              object dbedtHOS_VALOR_RECEBIDO: TcxDBCurrencyEdit
                Left = 575
                Top = 31
                DataBinding.DataField = 'HOS_VALOR_RECEBIDO'
                DataBinding.DataSource = DMHospedagem.dsTB_HOSPEDAGEM
                ParentFont = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clBlue
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 3
                Width = 135
              end
              object dbedtHOS_VALOR_DESCONTO: TcxDBCurrencyEdit
                Left = 293
                Top = 31
                DataBinding.DataField = 'HOS_VALOR_DESCONTO'
                DataBinding.DataSource = DMHospedagem.dsTB_HOSPEDAGEM
                ParentFont = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clRed
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 4
                Width = 135
              end
              object edtDiferenca: TJvCalcEdit
                Left = 716
                Top = 31
                Width = 137
                Height = 27
                DisplayFormat = ',0.00'
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ShowButton = False
                TabOrder = 5
                DecimalPlacesAlwaysShown = True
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
