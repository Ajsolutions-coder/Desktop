inherited FrmManAcertarEstoque: TFrmManAcertarEstoque
  Caption = 'Acerto Estoque'
  ClientHeight = 325
  ClientWidth = 896
  ExplicitWidth = 908
  ExplicitHeight = 363
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 265
    Width = 896
    ExplicitTop = 264
    ExplicitWidth = 892
    inherited btnCancelar: TcxButton
      Left = 591
      LookAndFeel.SkinName = ''
      ExplicitLeft = 587
    end
    inherited btnConfirmar: TcxButton
      Left = 692
      LookAndFeel.SkinName = ''
      ExplicitLeft = 686
      ExplicitTop = 0
    end
    inherited btnFechar: TcxButton
      Left = 793
      LookAndFeel.SkinName = ''
      ExplicitLeft = 789
    end
  end
  inherited pnlDados: TPanel
    Width = 896
    Height = 265
    ExplicitWidth = 892
    ExplicitHeight = 264
    inherited pgcManutencao: TPageControl
      Width = 892
      Height = 261
      ExplicitWidth = 888
      ExplicitHeight = 260
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 884
        ExplicitHeight = 233
        inherited pnlDadosPrincipais: TPanel
          Width = 884
          Height = 233
          ExplicitWidth = 880
          ExplicitHeight = 232
          object Label7: TLabel
            Left = 14
            Top = 8
            Width = 190
            Height = 18
            Caption = 'Insira o c'#243'digo para a busca:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object gpbInformacoesProduto: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 83
            Width = 874
            Height = 145
            Align = alBottom
            Caption = '| Dados do Produto |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitTop = 82
            ExplicitWidth = 870
            object Label4: TLabel
              Left = 119
              Top = 16
              Width = 43
              Height = 18
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label19: TLabel
              Left = 264
              Top = 16
              Width = 138
              Height = 18
              Caption = 'Descri'#231#227'o do Produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 11
              Top = 79
              Width = 111
              Height = 18
              Caption = 'C'#243'digo de Barras'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 11
              Top = 16
              Width = 41
              Height = 18
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 547
              Top = 79
              Width = 121
              Height = 18
              Caption = 'Estoque Loja Atual'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 221
              Top = 79
              Width = 150
              Height = 18
              Caption = 'Estoque Dep'#243'sito Atual'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 384
              Top = 79
              Width = 152
              Height = 18
              Caption = 'Novo Estoque Dep'#243'sito'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 710
              Top = 79
              Width = 123
              Height = 18
              Caption = 'Novo Estoque Loja'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtCodProduto: TcxTextEdit
              Left = 119
              Top = 40
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -17
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 139
            end
            object edtNomeProduto: TcxTextEdit
              Left = 264
              Top = 40
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -17
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 1
              Width = 603
            end
            object edtCodBarras: TcxTextEdit
              Left = 11
              Top = 103
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -17
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 204
            end
            object edtStatus: TcxTextEdit
              Left = 11
              Top = 40
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -17
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 3
              Width = 102
            end
            object edtEstoqueDepositoNovo: TcxCalcEdit
              Left = 384
              Top = 103
              AutoSize = False
              EditValue = 0.000000000000000000
              ParentFont = False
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
              Properties.DisplayFormat = ',0.0000'
              Properties.UseNullString = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -17
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 5
              Height = 29
              Width = 157
            end
            object edtEstoqueLojaNovo: TcxCalcEdit
              Left = 710
              Top = 103
              AutoSize = False
              EditValue = 0.000000000000000000
              ParentFont = False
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
              Properties.DisplayFormat = ',0.0000'
              Properties.UseNullString = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -17
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 7
              Height = 29
              Width = 157
            end
            object edtEstoqueDepositoAtual: TcxCalcEdit
              Left = 221
              Top = 103
              AutoSize = False
              EditValue = 0.000000000000000000
              Enabled = False
              ParentFont = False
              Properties.DisplayFormat = ',0.0000'
              Properties.UseNullString = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -17
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Height = 29
              Width = 157
            end
            object edtEstoqueLojaAtual: TcxCalcEdit
              Left = 547
              Top = 103
              AutoSize = False
              EditValue = 0.000000000000000000
              Enabled = False
              ParentFont = False
              Properties.DisplayFormat = ',0.0000'
              Properties.UseNullString = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -17
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Height = 29
              Width = 157
            end
          end
          object edtPesquisa: TEdit
            Left = 14
            Top = 32
            Width = 858
            Height = 53
            Alignment = taCenter
            CharCase = ecUpperCase
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -37
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            OnKeyDown = edtPesquisaKeyDown
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 24
    Top = 392
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 40
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 400
    PixelsPerInch = 96
  end
end
