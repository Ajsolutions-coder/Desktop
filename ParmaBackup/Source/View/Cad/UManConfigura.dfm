object frmManConfigura: TfrmManConfigura
  Left = 0
  Top = 0
  ClientHeight = 316
  ClientWidth = 695
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlDados: TPanel
    Left = 0
    Top = 0
    Width = 695
    Height = 270
    Align = alClient
    BevelInner = bvRaised
    BevelOuter = bvLowered
    ShowCaption = False
    TabOrder = 0
    ExplicitTop = -90
    ExplicitWidth = 633
    ExplicitHeight = 394
    object pgcManutencao: TPageControl
      Left = 2
      Top = 50
      Width = 691
      Height = 218
      ActivePage = tsDadosPrincipais
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 839
      ExplicitHeight = 403
      object tsDadosPrincipais: TTabSheet
        Caption = 'Dados Principais'
        ExplicitLeft = 38
        ExplicitWidth = 831
        ExplicitHeight = 375
        object pnlDadosPrincipais: TPanel
          Left = 0
          Top = 0
          Width = 683
          Height = 190
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          ExplicitLeft = 394
          ExplicitTop = 17
          ExplicitWidth = 721
          ExplicitHeight = 333
          object grpDados: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 673
            Height = 180
            Align = alClient
            Caption = '| Informa'#231#245'es Backup |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitLeft = -135
            ExplicitTop = -41
            ExplicitWidth = 711
            ExplicitHeight = 323
            object lblUserName: TLabel
              Left = 296
              Top = 47
              Width = 52
              Height = 13
              Caption = 'User Name'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl1: TLabel
              Left = 437
              Top = 47
              Width = 46
              Height = 13
              Caption = 'Password'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 10
              Top = 90
              Width = 121
              Height = 13
              Caption = 'Caminho Banco de Dados'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 10
              Top = 133
              Width = 93
              Height = 13
              Caption = 'Caminho do Backup'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 621
              Top = 47
              Width = 40
              Height = 13
              Caption = 'Validade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl41: TLabel
              Left = 0
              Top = 232
              Width = 90
              Height = 13
              Caption = 'Dll banco de dados'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              Visible = False
            end
            object Label1: TLabel
              Left = 578
              Top = 47
              Width = 26
              Height = 13
              Caption = 'Porta'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 86
              Top = 47
              Width = 113
              Height = 13
              Caption = 'Server name (IP/Nome)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl37: TLabel
              Left = 10
              Top = 47
              Width = 45
              Height = 13
              Caption = 'Protocolo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDll: TJvComboEdit
              Left = 0
              Top = 248
              Width = 651
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36050000424D3605000000000000360400002800000010000000100000000100
                0800000000000001000000000000000000000001000000000000FF00FF007D4D
                2B006E4C3500993300009D3700009F3900009F451000A6400000AD480200A946
                0800AC4A0A00AE4C0B00B34D0000B04D0800B2510B00B2590D00BA580B00A052
                1F009D4E220083573400835B3F00B55D22009E623000BD662100DF7E0D00CC72
                1E00C56C220092684400A2794E00FF9F0E00FFA11300FFA51D00EC932000EC9E
                3C00FFAC3000D2884400F9AE4400FFB34000FFB54400F2B05900F9B75A00FFC1
                6300FFC26500FFC66F00FFCC7E00357C8E000E80AA001385AF00078DBB000C92
                C000089DCF00129FCB000DA2D40011A7D20020A2CB0030BCDD0023D7FE0036D9
                FE004AC5DD0049C1E30049D5EE0072DBEF0063DAF50059EAFE006FE6FF006FF8
                FF0072F9FE007AFEFF00E6B48300ECC08F00FFCF8500ECC19300FFDCA700F9D7
                AA00FFDFAD00FFE2B5008DE7FA0082F8FF008CFBFE0091FCFE0097FEFF009BFB
                FC00BAEEF600A0FCFE00A8FFFF00ADFFFF00B6F6FF00B3FCFE00B4FFFF00C6F5
                FF00C7FFFF00D3FFFF00E6EEEF00E3FAFF00E4FFFF00F1FBFD00F4FFFF00FCFF
                FF00000000000000000000000000000000000000000000000000000000000000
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
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000303030000000000002E2E2E2E0201080A28230303000000303C3839
                40060D1E1F252946030000304E3F38393D110925180E1A29030000304E3F3839
                160A442C13030521270300304E3F3839160E474A14030720240300305756595D
                5C17104B4515191D0300003052373533360F1A4B4B482B22030000303A3F3839
                401C1B1217490303030000304E3F3839404C3B2D0C030000000000304E3F3839
                404C3B322E000000000000304E3F3839404C3B322E000000000000304F4D4143
                4F533E342E0000000000003061605B57575555412E0000000000000031605D5A
                5553512F00000000000000000030303030303000000000000000}
              ParentFont = False
              TabOrder = 0
              Text = ''
              Visible = False
            end
            object chckCON_INICIAR_WINDOWS: TcxDBCheckBox
              Left = 10
              Top = 20
              AutoSize = False
              Caption = 'Iniciar Backup junto com o windows '
              DataBinding.DataField = 'CON_INICIAR_WINDOWS'
              DataBinding.DataSource = DMBackup.dsTB_CONFIGURA
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 1
              Height = 21
              Width = 214
            end
            object dbcbbCON_PROTOCOLO: TJvDBComboBox
              Left = 10
              Top = 63
              Width = 70
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CON_PROTOCOLO'
              DataSource = DMBackup.dsTB_CONFIGURA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'LOCAL'
                'REMOTE')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              ListSettings.DisplayField = 'CON_PROTOCOLO'
              ListSettings.DataSource = DMBackup.dsTB_CONFIGURA
            end
            object dbedtCON_SERVER: TcxDBTextEdit
              Left = 86
              Top = 63
              DataBinding.DataField = 'CON_SERVER'
              DataBinding.DataSource = DMBackup.dsTB_CONFIGURA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 3
              Width = 204
            end
            object dbedtCON_USER_NAME: TcxDBTextEdit
              Left = 296
              Top = 63
              DataBinding.DataField = 'CON_USER_NAME'
              DataBinding.DataSource = DMBackup.dsTB_CONFIGURA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 4
              Width = 135
            end
            object dbedtCON_PASSWORD: TcxDBTextEdit
              Left = 437
              Top = 63
              HelpType = htKeyword
              DataBinding.DataField = 'CON_PASSWORD'
              DataBinding.DataSource = DMBackup.dsTB_CONFIGURA
              ParentFont = False
              Properties.EchoMode = eemPassword
              Style.Color = clWindow
              TabOrder = 5
              Width = 135
            end
            object dbedtCON_PORTA: TJvDBCalcEdit
              Left = 578
              Top = 63
              Width = 37
              Height = 21
              Color = clWhite
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 6
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = True
              DataField = 'CON_PORTA'
              DataSource = DMBackup.dsTB_CONFIGURA
            end
            object edtCON_DIAS_ARMAZENAR: TJvDBSpinEdit
              Left = 621
              Top = 63
              Width = 40
              Height = 21
              DisplayFormat = '#0'
              Decimal = 0
              EditorEnabled = False
              Increment = 15.000000000000000000
              MaxValue = 1000.000000000000000000
              MinValue = 15.000000000000000000
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 7
              DataField = 'CON_DIAS_ARMAZENAR'
              DataSource = DMBackup.dsTB_CONFIGURA
            end
            object dbedtCON_DATABASE: TJvDBComboEdit
              Left = 10
              Top = 106
              Width = 651
              Height = 21
              CharCase = ecUpperCase
              DataField = 'CON_DATABASE'
              DataSource = DMBackup.dsTB_CONFIGURA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36050000424D3605000000000000360400002800000010000000100000000100
                0800000000000001000000000000000000000001000000000000FF00FF006E55
                55007350500053626D0051627E005B667E005F697E006C6A6E00706C7D007F7B
                7A00986D63009A6C6700986C6B00847876009E7F7A00987D7D00BB8A7200BD96
                7D00EFAD6A00F0B875000766920005669500086B9A000274A9000479AF00767F
                83004579AB001165C1000F6FD700106CD3000484BF00708E98004392AB000791
                C5001CAAD3002CA7D30032AFD8002DB6DD0031B5D3003C9AF0003C9CF300359D
                F800309FFF0035A3FF004093D30012CBFE0030C9E90022CBFA0020CEFE003FE3
                FE005BC7E10054DEFF0074DEF70055F6FE005FFEFF0074E0F80068F6FF0073FA
                FE007FFAFB0078FBFE008F878200A3898700B08F8100B6998A0088B5B600C4A5
                8A00C6A98C00DCBD9600EEBB8100CCB4A100F6C28300F4C48300E7C49700E9C5
                9600F3CF9600F6D89E00F2D6A000FEE3A600FFEEAB00FFF6B500FBF0BF0083FA
                FB0092FFFF009FFBFE0098FFFF00A7E9F300A3F3FF00A0FFFF00B6F2FF00B7FF
                FF00E5D4C000E1D3CA00F4EECB00FBF4C500FFFAC700F7F3CA00FFFFC900FEFB
                CF00FFFFCD00FFF4D700FFFFD200FCFBD700FFFFD400FFFFDA00FFFFDC00C6FF
                FF00DCFFFF00F7F3EE00FFFFEE00EDFAFC00F0FFFF00FBFFFF00000000000000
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
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000040300001515151515150000000000051C2C00172E2D3033
                372315000000061D2B271739312D303334241E1500081B2A27001739312D3032
                0E3E3F0A021A2B2A00001739312D250E5A61685C410A2A000000175356583D5B
                6C61615E4E1000000000175522210D656161655046490C0000001726312D3C68
                6161654A124C0C0000001739312D095F615E4B444D430C0000001739312D2042
                4F4613636B0C000000001739312D301F11494C450C0C00000000173B3835363B
                40190701000000000000176F6E6957535352351500000000000000186D6A5953
                523B160000000000000000001717171717170000000000000000}
              ParentFont = False
              TabOrder = 8
            end
            object dbedtCON_BACKUP: TJvDBComboEdit
              Left = 10
              Top = 149
              Width = 651
              Height = 21
              CharCase = ecUpperCase
              DataField = 'CON_BACKUP'
              DataSource = DMBackup.dsTB_CONFIGURA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36050000424D3605000000000000360400002800000010000000100000000100
                0800000000000001000000000000000000000001000000000000FF00FF009229
                2A00972D2D009B2E2F0097433F00BF545400986B66009D736F009E747000A979
                6F00A3777300A4787400C7575700C75A5B00CE5C5C00CC666700CE7C7C00B380
                7500B4817600ECA54A00C5876800CD937700E8B27000FAC577000E80AA00219C
                C4002CA9D1002FACD00035B8DF0046ABCC002ED6F60023D9FE0028D9FE0037DA
                FF003ED9FF0031E2FF0055D0E30045DFFE0050D1F3007CCCE00061DDEE0047E3
                FF006DFBFF007EF7FE007EF9FF00B7818300BA8E8500B59A9B00CD868700CD89
                8A00CB9A8200CF9B8600D0909100DAA48200DCA88700CBB38E00CCB59600E3B1
                8E00EDBD9200DCA4A300C6BCA900CFBFA900D3BEA100DACFBC00DED1BD00E7D2
                B700ECD7BA00F0DAB70084E4F60088E7FC0083E8FC0081FFFF0093F1FF009FFA
                FC0099FDFF00B2EFFC00AAFDFF00B6F9FD00CDCACD00CDCDCD00DBC8C200D5D0
                D200D8D3D500E1D0CE00EFDFCC00E4D4D200E0DADB00E4DDDE00F4E1C900FDEF
                D900CDF3FD00CCFFFF00D0F0F700D5F5FC00D9FFFF00ECE4E400FEF3E300FFF7
                EB00FAF5F300FCF7F300FCF7F400FFFCF400F9F9F900F8FCFC00FEFFFE000000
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
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000042F2F2F2F2F04002D0B0B0A080707040E5F0156514E03042D5958413E38
                37040C5F0156524E030412605418181818040D103B3431300504126118282329
                48040F0F0F0F0F0F0F042E65182C1F2146040F66666666660F042E66184D4B5A
                5D040F664E4E4E660F04326618271B191D040F66666666660F04326618241E25
                441B04666666666604003666182C2022451C183D4243060000003666184A2A2C
                4C26183F403C060000003966185D665E5B4A1809121212000000396666181818
                181850121613140000003A6666666666666655121715000000003A6565656465
                646553123200000000003A353535353535353512000000000000}
              ParentFont = False
              TabOrder = 9
            end
          end
        end
      end
      object tsCloud: TTabSheet
        Caption = 'Armazenamento Cloud'
        ImageIndex = 1
        ExplicitWidth = 621
        ExplicitHeight = 362
        object pnlCloud: TPanel
          Left = 0
          Top = 0
          Width = 683
          Height = 190
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          ExplicitWidth = 609
          ExplicitHeight = 282
          object grpCloud: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 675
            Height = 182
            Align = alClient
            Caption = '| Dados Cloud |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 823
            ExplicitHeight = 367
            object lbl2: TLabel
              Left = 10
              Top = 47
              Width = 99
              Height = 13
              Caption = 'Enviar para o Bucket'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 10
              Top = 90
              Width = 94
              Height = 13
              Caption = 'Enviar para a pasta'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object chkAmazon: TCheckBox
              Left = 10
              Top = 24
              Width = 90
              Height = 17
              Caption = 'Cloud Backup'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
            end
            object edtBucket: TcxTextEdit
              Left = 10
              Top = 63
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 1
              Width = 300
            end
            object edtBucketPasta: TcxTextEdit
              Left = 10
              Top = 106
              ParentFont = False
              Properties.AutoSelect = False
              Properties.CharCase = ecUpperCase
              Properties.HideSelection = False
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 300
            end
          end
        end
      end
      object tsEmail: TTabSheet
        Caption = 'E-Mail'
        ImageIndex = 2
        ExplicitWidth = 621
        ExplicitHeight = 362
        object Panel2: TPanel
          Left = 0
          Top = 0
          Width = 683
          Height = 190
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          ExplicitWidth = 609
          ExplicitHeight = 282
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 675
            Height = 182
            Align = alClient
            Caption = '| Informe os destinat'#225'rios |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 823
            ExplicitHeight = 367
            object lbl21: TLabel
              Left = 10
              Top = 24
              Width = 98
              Height = 13
              Caption = 'Nome do Remetente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 10
              Top = 67
              Width = 28
              Height = 13
              Caption = 'E-Mail'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 10
              Top = 110
              Width = 28
              Height = 13
              Caption = 'E-Mail'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtRemetente: TcxTextEdit
              Left = 10
              Top = 40
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 651
            end
            object edtDestinatario1: TcxTextEdit
              Left = 10
              Top = 83
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 1
              Width = 651
            end
            object edtDestinatario2: TcxTextEdit
              Left = 10
              Top = 126
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 651
            end
          end
        end
      end
    end
    object pnlTopo: TPanel
      Left = 2
      Top = 2
      Width = 691
      Height = 48
      Align = alTop
      Caption = 'Configura'#231#227'o'
      Color = clCream
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -24
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      ExplicitLeft = 4
      ExplicitTop = 10
      ExplicitWidth = 679
    end
  end
  object pnlControles: TPanel
    Left = 0
    Top = 270
    Width = 695
    Height = 46
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ShowCaption = False
    TabOrder = 1
    ExplicitTop = 394
    ExplicitWidth = 633
    DesignSize = (
      695
      46)
    object lblMensagem: TLabel
      Left = 2
      Top = 2
      Width = 414
      Height = 42
      Align = alLeft
      Alignment = taCenter
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
      WordWrap = True
      ExplicitLeft = 10
      ExplicitTop = 4
    end
    object btnFechar: TBitBtn
      Left = 562
      Top = 8
      Width = 122
      Height = 30
      Anchors = [akRight, akBottom]
      Caption = 'Fechar [ESC]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        B60D0000424DB60D000000000000360000002800000030000000180000000100
        180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF824B4B4E1E
        1FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FF808080767676FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FF824B4B824B4B8C4B4B914B4B4E1E1FFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FF949494949494848484868686767676FF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FF824B4B824B4B894B4B9C4B4CB64B4CBD4B4C9F4B4C4E1E
        1FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FF9494949494949797978B8B8B969696
        9999998C8C8C767676FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF824B4B824B4B9A4D4EAF4E4FC1
        4E4FC04D4EBF4C4DBF4C4D9F4B4C4E1E1F994B4B824B4B824B4B824B4B824B4B
        824B4B824B4B824B4B824B4BFF00FFFF00FFFF00FFFF00FFFF00FF9494949494
        948B8B8B9494949C9C9C9B9B9B9A9A9A9A9A9A8C8C8C7676769D9D9D94949494
        9494949494949494949494949494949494949494FF00FFFF00FFFF00FFFF00FF
        FF00FF824B4BC55455C95455C75354C65253C55152C45051C24F50A04C4D4E1E
        1FFE8B8CFC9293FB9A9CFAA3A4F8AAABF7B1B1F7B5B6F7B5B6824B4BFF00FFFF
        00FFFF00FFFF00FFFF00FF949494A0A0A0A2A2A2A1A1A1A0A0A09F9F9F9E9E9E
        9D9D9D8D8D8D767676D0D0D0D2D2D2D5D5D5D8D8D8DBDBDBDDDDDDDFDFDFDFDF
        DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BCE5859CC5758CB5657CA
        5556C95455C75354C65253A34E4F4E1E1F3F9E4C1EBC4C1EBC4C1EBC4C1EBC4C
        1EBC4C1EBC4CF7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494A6A6
        A6A5A5A5A4A4A4A3A3A3A2A2A2A1A1A1A0A0A08F8F8F76767699999993939393
        9393939393939393939393939393DFDFDF949494FF00FFFF00FFFF00FFFF00FF
        FF00FF824B4BD15B5CD05A5BCF595ACE5859CC5758CB5657CA5556A550504E1E
        1F3F9E4C1EBC4C1EBC4C1EBC4C1EBC4C1EBC4C1EBC4CF7B5B6824B4BFF00FFFF
        00FFFF00FFFF00FFFF00FF949494A9A9A9A8A8A8A7A7A7A6A6A6A5A5A5A4A4A4
        A3A3A3919191767676999999939393939393939393939393939393939393DFDF
        DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BD55E5FD55E5FD45D5ED3
        5C5DD15B5CD05A5BCF595AA651524E1E1F3F9E4C1EBC4C1EBC4C1EBC4C1EBC4C
        1EBC4C1EBC4CF7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494ACAC
        ACACACACABABABAAAAAAA9A9A9A8A8A8A7A7A792929276767698989893939393
        9393939393939393939393939393DFDFDF949494FF00FFFF00FFFF00FFFF00FF
        FF00FF824B4BDA6364D96263D86062D75F60D55E5FD45D5ED35C5DA953544E1E
        1F3F9E4C1EBC4C1EBC4C1EBC4C1EBC4C1EBC4C1EBC4CF7B5B6824B4BFF00FFFF
        00FFFF00FFFF00FFFF00FF949494B0B0B0AFAFAFAEAEAEADADADACACACABABAB
        AAAAAA949494767676989898939393939393939393939393939393939393DFDF
        DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BDE6667DD6566DC6465DA
        6364D96263D86062D75F60AB55554E1E1F3F9E4C1EBC4C1EBC4C1EBC4C1EBC4C
        1EBC4C1EBC4CF7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494B3B3
        B3B2B2B2B1B1B1B0B0B0AFAFAFAEAEAEADADAD96969676767698989893939393
        9393939393939393939393939393DFDFDF949494FF00FFFF00FFFF00FFFF00FF
        FF00FF824B4BE2696AE16869E06768DE6667E06D6EE69091DC6465AC56574E1E
        1F58A55B1EBC4C1EBC4C1EBC4C1EBC4C1EBC4C1EBC4CF7B5B6824B4BFF00FFFF
        00FFFF00FFFF00FFFF00FF949494B6B6B6B5B5B5B4B4B4B3B3B3B7B7B7C9C9C9
        B1B1B1979797767676A6A6A6939393939393939393939393939393939393DFDF
        DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BE76D6EE66C6DE56B6CE3
        6A6BEEA6A7FFFFFFEB9C9CAF58594E1E1FEECEAFB7EBAA5ED3775ED37745CA67
        45CA6745CA67F7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494BABA
        BAB9B9B9B8B8B8B7B7B7D5D5D5FFFFFFD0D0D0999999767676DFDFDFDDDDDDB8
        B8B8B8B8B8ABABABABABABABABABDFDFDF949494FF00FFFF00FFFF00FFFF00FF
        FF00FF824B4BEB7072EA6F70E96E6FE76D6EF2A9AAFFFFFFEB9596B15A5A4E1E
        1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3D9F6BDD9F6BDF7B5B6824B4BFF00FFFF
        00FFFF00FFFF00FFFF00FF949494BDBDBDBCBCBCBBBBBBBABABAD8D8D8FFFFFF
        CDCDCD9B9B9B767676D9D9D9EEEEEEEEEEEEEEEEEEEEEEEEE2E2E2E2E2E2DFDF
        DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BEF7475EE7374ED7273EB
        7072EA6F70EF9091E76D6EB25B5C4E1E1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3
        FFFFD3FFFFD3F7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494C0C0
        C0BFBFBFBEBEBEBDBDBDBCBCBCCCCCCCBABABA9C9C9C767676D9D9D9EEEEEEEE
        EEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDFDF949494FF00FFFF00FFFF00FFFF00FF
        FF00FF824B4BF37778F37778F27677F07576EF7475EE7374ED7273B55D5D4E1E
        1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3FFFFD3FFFFD3F7B5B6824B4BFF00FFFF
        00FFFF00FFFF00FFFF00FF949494C3C3C3C3C3C3C2C2C2C1C1C1C0C0C0BFBFBF
        BEBEBE9E9E9E767676D9D9D9EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDF
        DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BF87B7DF77A7BF6797AF4
        7879F37778F27677F07576B75F5F4E1E1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3
        FFFFD3FFFFD3F7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494C7C7
        C7C6C6C6C5C5C5C4C4C4C3C3C3C2C2C2C1C1C1A0A0A0767676D9D9D9EEEEEEEE
        EEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDFDF949494FF00FFFF00FFFF00FFFF00FF
        FF00FF824B4BFC7F80FB7E7FFA7D7EF87B7DF77A7BF6797AF47879B860624E1E
        1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3FFFFD3FFFFD3F7B5B6824B4BFF00FFFF
        00FFFF00FFFF00FFFF00FF949494CACACAC9C9C9C8C8C8C7C7C7C6C6C6C5C5C5
        C4C4C4A1A1A1767676D9D9D9EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDF
        DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BFF8182FF8182FE8081FC
        7F80FC7F80FB7E7FFA7D7EBB63634E1E1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3
        FFFFD3FFFFD3F7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494CCCC
        CCCCCCCCCBCBCBCACACACACACAC9C9C9C8C8C8A3A3A3767676D9D9D9EEEEEEEE
        EEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDFDF949494FF00FFFF00FFFF00FFFF00FF
        FF00FF824B4BFF8182FF8182FF8182FF8182FF8182FE8081FE8081BD65654E1E
        1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3FFFFD3FFFFD3F7B5B6824B4BFF00FFFF
        00FFFF00FFFF00FFFF00FF949494CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCBCBCB
        CBCBCBA5A5A5767676D9D9D9EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDF
        DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BF77E7FFF8182FF8182FF
        8182FF8182FF8182FF8182BF66664E1E1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3
        FFFFD3FFFFD3F7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494C7C7
        C7CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCA6A6A6767676D9D9D9EEEEEEEE
        EEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDFDF949494FF00FFFF00FFFF00FFFF00FF
        FF00FF824B4B824B4BAF5E5FD56F70FF8182FF8182FF8182FF8182BF66664E1E
        1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3FFFFD3FFFFD3F7B5B6824B4BFF00FFFF
        00FFFF00FFFF00FFFF00FF9494949494949C9C9CB4B4B4CCCCCCCCCCCCCCCCCC
        CCCCCCA6A6A6767676D9D9D9EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDF
        DF949494FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF824B4B824B4B91
        5152B66263EE7A7BFF8182BF66664E1E1F914B4B824B4B824B4B824B4B824B4B
        824B4B824B4B824B4B824B4BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FF9494949494949D9D9DA1A1A1C2C2C2CCCCCCA6A6A67676769A9A9A94949494
        9494949494949494949494949494949494949494FF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF824B4B824B4B9855559F58584E1E
        1FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF949494949494
        8E8E8E939393767676FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FF824B4B4E1E1FFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF949494767676FF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 0
      ExplicitLeft = 500
    end
    object btnCancelar: TBitBtn
      Left = 437
      Top = 9
      Width = 122
      Height = 30
      Anchors = [akRight, akBottom]
      Caption = 'Cancelar [ESC]'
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
      TabOrder = 2
      OnClick = btnCancelarClick
      ExplicitLeft = 375
    end
    object btnConfirmar: TBitBtn
      Left = 562
      Top = 9
      Width = 122
      Height = 30
      Anchors = [akRight, akBottom]
      Caption = 'Confirmar [F12]'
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
      TabOrder = 1
      OnClick = btnConfirmarClick
      ExplicitLeft = 500
    end
  end
  object dlgOpen: TOpenDialog
    Left = 571
    Top = 12
  end
  object ACBrEnterTab: TACBrEnterTab
    EnterAsTab = True
    Left = 627
    Top = 16
  end
end
