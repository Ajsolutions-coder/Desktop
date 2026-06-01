inherited FrmOrcamentoSuprimentoSangria: TFrmOrcamentoSuprimentoSangria
  Caption = 'Manuten'#231#227'o de Valores'
  ClientHeight = 409
  ClientWidth = 726
  ExplicitWidth = 742
  ExplicitHeight = 448
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 349
    Width = 726
    ExplicitTop = 573
    ExplicitWidth = 726
    object lblCaixaDestino: TLabel [0]
      AlignWithMargins = True
      Left = 5
      Top = 5
      Width = 391
      Height = 50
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
    inherited btnCancelar: TcxButton
      Left = 421
      LookAndFeel.SkinName = ''
    end
    inherited btnConfirmar: TcxButton
      Left = 522
      LookAndFeel.SkinName = ''
      ExplicitLeft = 522
    end
    inherited btnFechar: TcxButton
      Left = 623
      LookAndFeel.SkinName = ''
      ExplicitLeft = 623
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 726
    Height = 349
    ExplicitWidth = 726
    ExplicitHeight = 573
    inherited pgcManutencao: TPageControl
      Width = 722
      Height = 345
      ExplicitWidth = 722
      ExplicitHeight = 569
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitTop = 6
        ExplicitWidth = 714
        ExplicitHeight = 335
        inherited pnlDadosPrincipais: TPanel
          Width = 714
          Height = 335
          ExplicitWidth = 714
          ExplicitHeight = 559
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
            Height = 121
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
              Properties.ButtonGlyph.SourceDPI = 96
              Properties.ButtonGlyph.Data = {
                424D360900000000000036000000280000001800000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00DA8542FFBC3E04FFC24105FFC34F0EFFCB5F1DFFD17332FFDA894CFFE1A0
                6BFFE9BA90FFF3D5BAFFFCF2E8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00C33F04FFD9853BFFFF822AFFFF7F26FFF7711BFFEF6413FFE25B0EFFDA50
                09FFCF4906FFC73F03FFBE3801FFCF3F03FFCF4A08FFD35913FFD86C25FFE080
                3CFFE2975AFFEDB88BFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00C94205FFDC8E43FFFF8229FFFB791DFFE28F41FFEB8F3EFFE98838FFFF79
                20FFFF7113FFFF7315FFFF7318FFFF7118FFFF6D16FFFF6410FFF5590BFFE851
                08FFDC4B06FFAC3000FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00CA4405FFE0944DFFFF862CFFEB6713FFEDFFFFFFE8F1FFFFA2ADBCFFFF7C
                1CFFD1AD82FFDCE0E0FFB2AFA5FFE9802FFFE07C29FFC18C59FFC5864DFFE67C
                2DFFFF6C13FFB13200FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00CE4405FFE49B57FFFF8930FFE4671AFFDCBAA2FFEBD7BEFFAAAAA5FFFF77
                16FFDEBA9EFFFFFFFF00B9C8E0FFE47B2AFFE29244FFBAC1D1FFA2AAB7FFC38C
                54FFFF6B13FFB13300FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00D04605FFE8A563FFFF8C33FFFF862BFFF17E21FFF5771BFFFF7E1AFFFF80
                26FFE45E10FFED6C17FFED791DFFFD7318FFF19E51FFF1F9FFFFCED1D9FFD994
                54FFFF6C15FFB23400FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00D34606FFEBB070FFFF8F38FFEF7018FFE2F1FFFFDAE6F3FF9AA6B4FFFF88
                26FFD7A064FFDED1B9FFB7A895FFE98531FFE99752FFFFFFFF00EFF5FFFFE69B
                52FFFF6F17FFB93601FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00D54806FFEFBA7FFFFF923BFFDE661AFFF3FFFFFFF3FFFFFFA5B0BEFFFF7F
                1DFFE0BA9DFFFFFFFF00B9C8DEFFE4832FFFDE9157FFFFFFFF00F9FFFFFFEB9B
                4FFFFF731AFFB93700FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00D54806FFF5C78FFFFF953CFFFF943AFFE45D0DFFF36F12FFFD7F1DFFFF88
                2EFFDC6921FFEB7E2AFFE6802AFFFB7E21FFDC6B26FFE48C4BFFE99851FFED7B
                23FFFF771FFFBE3901FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00DB4B06FFF9D3A2FFFF9841FFF37B1FFFD3DAE0FFD5CFCAFFA2A09AFFFF8F
                32FFD9974EFFDEC095FFBCA282FFED8B3AFFE87F29FFE4A666FFD59B5FFFE088
                3DFFFF7C20FFBE3B01FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00DB4A07FFFFE2B7FFFF9B44FFE06F20FFFDFFFFFFF9FFFFFFA6B0C0FFFF89
                26FFE2BC9BFFFFFFFF00B7C5DAFFE48838FFDE9558FFFFFFFF00CCDAEFFFC58F
                57FFFF7E23FFC53C02FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00DF4D07FFFFE9C5FFFFA047FFF7913FFFE48237FFF38E36FFEF8C32FFFF91
                35FFD77534FFED9144FFE08E3CFFF9852AFFD76F2CFFE89754FFDE9246FFE47F
                2BFFFF8228FFC73D03FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00DF5007FFFFEBC8FFFFA24CFFFF9D3DFF855440FF915D4CFF8E5D51FFFFA2
                41FFDA7924FFD57E31FFD18038FFFB8F38FFF17B21FFE27B25FFE47E2DFFF383
                30FFFF862BFFC93E04FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00E45008FFFFF1CFFFFFA652FFFF8827FF0419EBFF071ADAFF0005A0FFFFAB
                3AFF88684CFF7B8391FF4D5763FFD18039FFA86B37FF7B8697FF58636FFF9169
                3DFFFF892FFFCC4104FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00E65308FFFFF1D9FFFFAA55FFEF822EFF0D189BFF131F97FF090B6BFFFFA5
                36FF8C593BFF9A836DFF6F5F47FFDE7E2CFFA65D2FFF9D8977FF796951FFA869
                2BFFFF8E32FFCE4304FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00E95309FFFFF7DEFFFFAB58FFFFB25DFFFFAA4AFFFFAB45FFFFAB44FFFFA2
                4CFFFF9741FFFF9438FFFF9438FFFF953CFFFF8F37FFFF882FFFFF892CFFFF89
                2FFFFF8C35FFD14304FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00EB550AFFFFF7E6FFFFB25FFFC59E35FF71B951FF78BC58FF7EC05CFF80C0
                61FF86C564FF8CC869FF94CF6FFF9BD177FFA3D97CFFADDE85FFB7E68FFFC5EB
                98FFFF9E49FFD34505FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00EF590AFFFFFBEFFFFFB567FF717912FF0CB034FF17B43AFF20BA43FF28C0
                4CFF33C754FF3DCE5DFF4BD767FF59DE71FF67E67BFF78ED88FF86F392FF9AFB
                9EFFFFA04AFFD54505FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00F1590BFFFFFBF3FFFFBA6CFF646B14FF0FB738FF19B73DFF21BE45FF29C5
                4DFF33CE57FF3CD162FF47D96BFF54E274FF61E67EFF6DEF89FF78F18FFF83F5
                97FFFFA34FFFDB4706FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00F55C0BFFFFFFFDFFFFC173FF56460CFF187719FF287318FF357118FF4674
                1AFF597B1CFF6B8220FF808923FF958E24FFAA9426FFBC9826FFCAA234FFD5B4
                4EFFFFA650FFDB4B06FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00F75D0CFFFFFFFF00FFCA80FFF5AA67FFFFA662FFFFAA62FFFFAB5DFFFFA8
                58FFFFA04DFFFF9742FFFF8C38FFFF8332FFFB7C2AFFF77522FFF16D1CFFED68
                17FFEB6314FFDE4C07FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FB9648FFF76312FFF76411FFF66513FFF36817FFF56E1BFFF57524FFF27B
                2CFFF38335FFF38B3FFFF3924CFFF39C57FFF5A566FFF5AF73FFF5B783FFF7C2
                95FFF7CDA6FFF9E0C7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
              Properties.DisplayFormat = ',0.00;(-,0.00)'
              Properties.Precision = 15
              Properties.UseLeftAlignmentOnEditing = False
              Properties.UseThousandSeparator = True
              Style.BorderColor = clYellow
              Style.Color = clYellow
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
            Top = 188
            Width = 704
            Height = 69
            Align = alTop
            Caption = '| Descri'#231#227'o da Opera'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            ExplicitTop = 308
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
            Top = 263
            Width = 704
            Height = 68
            Align = alTop
            Caption = '| Caixa de Destino |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            ExplicitTop = 486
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
