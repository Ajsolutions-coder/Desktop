inherited FrmOrcamentoSuprimentoSangria: TFrmOrcamentoSuprimentoSangria
  Caption = 'Manuten'#231#227'o de Valores'
  ClientHeight = 385
  ClientWidth = 726
  ExplicitWidth = 732
  ExplicitHeight = 414
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 339
    Width = 726
    ExplicitTop = 339
    ExplicitWidth = 726
    object lblCaixaDestino: TLabel [0]
      AlignWithMargins = True
      Left = 5
      Top = 5
      Width = 391
      Height = 36
      Align = alLeft
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      ExplicitLeft = 2
      ExplicitTop = 2
      ExplicitHeight = 42
    end
    inherited btnFechar: TBitBtn
      Left = 594
      ExplicitLeft = 594
    end
    inherited btnCancelar: TBitBtn
      Left = 467
      ExplicitLeft = 467
    end
    inherited btnConfirmar: TBitBtn
      Left = 593
      ExplicitLeft = 593
    end
  end
  inherited pnlDados: TPanel
    Width = 726
    Height = 339
    ExplicitWidth = 726
    ExplicitHeight = 339
    inherited pgcManutencao: TPageControl
      Width = 722
      Height = 335
      ExplicitWidth = 722
      ExplicitHeight = 335
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 714
        ExplicitHeight = 325
        inherited pnlDadosPrincipais: TPanel
          Width = 714
          Height = 325
          ExplicitWidth = 714
          ExplicitHeight = 325
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 710
            Height = 62
            Align = alTop
            TabOrder = 0
            object lblDescricao: TLabel
              Left = 1
              Top = 1
              Width = 708
              Height = 60
              Align = alClient
              Alignment = taCenter
              Caption = 'Tipo Totalizador N'#227'o Fiscal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -37
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
              WordWrap = True
              ExplicitWidth = 435
              ExplicitHeight = 45
            end
          end
          object pnl2: TPanel
            Left = 2
            Top = 64
            Width = 710
            Height = 113
            Align = alTop
            TabOrder = 1
            object lbl1: TLabel
              Left = 10
              Top = 3
              Width = 149
              Height = 35
              Caption = 'Tipo Moeda'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -29
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 418
              Top = 3
              Width = 108
              Height = 35
              Caption = 'Valor R$'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -29
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtValor: TcxCalcEdit
              Left = 418
              Top = 41
              EditValue = '0'
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.ButtonGlyph.Data = {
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
              Properties.DisplayFormat = ',0.00;(-,0.00)'
              Properties.Precision = 15
              Properties.UseLeftAlignmentOnEditing = False
              Properties.UseThousandSeparator = True
              Style.BorderColor = clYellow
              Style.Color = clWhite
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWhite
              Style.Font.Height = -48
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlack
              Style.ButtonTransparency = ebtNone
              Style.IsFontAssigned = True
              TabOrder = 1
              OnExit = edtValorExit
              Width = 279
            end
            object cbbEspecieMoeda: TcxComboBox
              Left = 10
              Top = 41
              ParentFont = False
              Properties.Items.Strings = (
                'DINHEIRO'
                'C CR'#201'DITO'
                'C D'#201'BITO'
                'CHEQUE'
                'PIX'
                'PIX SAQUE')
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -48
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Text = 'DINHEIRO'
              Width = 399
            end
          end
          object grpDescricao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 180
            Width = 704
            Height = 66
            Align = alClient
            Caption = '| Descri'#231#227'o da Opera'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object edtDescricao: TEdit
              Left = 10
              Top = 25
              Width = 684
              Height = 32
              CharCase = ecUpperCase
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -20
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
            end
          end
          object grpCaixaDestino: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 252
            Width = 704
            Height = 68
            Align = alBottom
            Caption = '| Caixa de Destino |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            DesignSize = (
              704
              68)
            object edtNomeCaixaDestino: TcxTextEdit
              Left = 117
              Top = 25
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -20
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 1
              Width = 577
            end
            object edtFHC_CAIXA: TJvComboEdit
              Left = 10
              Top = 25
              Width = 101
              Height = 32
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -20
              Font.Name = 'Tahoma'
              Font.Style = []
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
              TabOrder = 0
              Text = ''
              OnButtonClick = edtFHC_CAIXAButtonClick
              OnExit = edtFHC_CAIXAExit
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 392
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 648
    Top = 259
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 600
    Top = 259
    PixelsPerInch = 96
  end
end
