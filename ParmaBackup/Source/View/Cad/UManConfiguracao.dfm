inherited frmManConfiguracao: TfrmManConfiguracao
  Caption = ''
  ClientHeight = 356
  ClientWidth = 689
  ExplicitWidth = 705
  ExplicitHeight = 395
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 310
    Width = 689
    ExplicitTop = 310
    ExplicitWidth = 689
    object lblMensagem: TLabel [0]
      Left = 2
      Top = 2
      Width = 317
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
    end
    inherited btnFechar: TBitBtn
      Left = 280
      ExplicitLeft = 276
    end
    inherited btnCancelar: TBitBtn
      Left = 554
      Caption = 'Fechar [ESC]'
      ExplicitLeft = 550
    end
    inherited btnConfirmar: TBitBtn
      Left = 417
      Caption = 'Gravar [F12]'
      ExplicitLeft = 413
    end
  end
  inherited pnlDados: TPanel
    Top = 48
    Width = 689
    Height = 262
    ExplicitTop = 48
    ExplicitWidth = 689
    ExplicitHeight = 262
    inherited pgcManutencao: TPageControl
      Width = 689
      Height = 259
      OnChange = pgcManutencaoChange
      ExplicitWidth = 685
      ExplicitHeight = 258
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 681
        ExplicitHeight = 231
        inherited pnlDadosPrincipais: TPanel
          Width = 681
          Height = 231
          ExplicitWidth = 677
          ExplicitHeight = 230
          object grpDados: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 671
            Height = 221
            Align = alClient
            Caption = '| Informa'#231#245'es Backup |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 667
            ExplicitHeight = 220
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
              Left = 10
              Top = 176
              Width = 90
              Height = 13
              Caption = 'Dll banco de dados'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl8: TLabel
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
            object lbl9: TLabel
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
              TabOrder = 0
              Height = 21
              Width = 214
            end
            object dbedtCON_SERVER: TcxDBTextEdit
              Left = 86
              Top = 63
              DataBinding.DataField = 'CON_SERVER'
              DataBinding.DataSource = DMBackup.dsTB_CONFIGURA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 2
              OnEnter = dbedtCON_SERVEREnter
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
              TabOrder = 3
              OnEnter = dbedtCON_USER_NAMEEnter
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
              TabOrder = 4
              OnEnter = dbedtCON_PASSWORDEnter
              Width = 135
            end
            object dbedtCON_PORTA: TJvDBCalcEdit
              Left = 578
              Top = 63
              Width = 37
              Height = 21
              Color = clWhite
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 5
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = False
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
              Increment = 5.000000000000000000
              MaxValue = 1000.000000000000000000
              MinValue = 5.000000000000000000
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 6
              OnEnter = edtCON_DIAS_ARMAZENAREnter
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
              TabOrder = 7
              OnButtonClick = dbedtCON_DATABASEButtonClick
              OnEnter = dbedtCON_DATABASEEnter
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
              TabOrder = 8
              OnButtonClick = dbedtCON_BACKUPButtonClick
              OnEnter = dbedtCON_BACKUPEnter
            end
            object dbcbbCON_PROTOCOLO: TDBComboBox
              Left = 10
              Top = 63
              Width = 70
              Height = 21
              DataField = 'CON_PROTOCOLO'
              DataSource = DMBackup.dsTB_CONFIGURA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'LOCAL'
                'REMOTO')
              ParentFont = False
              TabOrder = 1
            end
            object dbedtCON_DLL: TJvDBComboEdit
              Left = 10
              Top = 192
              Width = 651
              Height = 21
              CharCase = ecUpperCase
              DataField = 'CON_DLL'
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
              TabOrder = 9
              OnButtonClick = dbedtCON_DLLButtonClick
            end
          end
        end
      end
      object tsCloud: TTabSheet
        Caption = 'Armazenamento Cloud'
        ImageIndex = 1
        object pnlCloud: TPanel
          Left = 0
          Top = 0
          Width = 681
          Height = 231
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          object grpCloud: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 673
            Height = 223
            Align = alClient
            Caption = '| Dados Cloud |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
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
            object chckCON_CLOUD: TcxDBCheckBox
              Left = 10
              Top = 20
              AutoSize = False
              Caption = 'Usar Cloud'
              DataBinding.DataField = 'CON_CLOUD'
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
              TabOrder = 0
              Height = 21
              Width = 214
            end
            object dbedtCON_BUCKET: TcxDBTextEdit
              Left = 10
              Top = 63
              DataBinding.DataField = 'CON_BUCKET'
              DataBinding.DataSource = DMBackup.dsTB_CONFIGURA
              ParentFont = False
              Properties.CharCase = ecLowerCase
              Properties.ReadOnly = False
              TabOrder = 1
              OnEnter = dbedtCON_SERVEREnter
              Width = 500
            end
            object dbedtCON_BUCKET_PASTA: TcxDBTextEdit
              Left = 10
              Top = 106
              DataBinding.DataField = 'CON_BUCKET_PASTA'
              DataBinding.DataSource = DMBackup.dsTB_CONFIGURA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 2
              OnEnter = dbedtCON_SERVEREnter
              Width = 500
            end
          end
        end
      end
      object tsEMail: TTabSheet
        Caption = 'E-Mail'
        ImageIndex = 2
        object pnl1: TPanel
          Left = 0
          Top = 0
          Width = 681
          Height = 231
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          object grpEmail: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 673
            Height = 53
            Align = alTop
            Caption = '| E-Mail |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object btnIncluirRegistro: TBitBtn
              Left = 612
              Top = 25
              Width = 25
              Height = 21
              Hint = 'Incluir registro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              OnClick = btnIncluirRegistroClick
            end
            object btnExcluirRegistro: TBitBtn
              Left = 638
              Top = 25
              Width = 25
              Height = 21
              Hint = 'Deletar registro selecionado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000C40E0000C40E00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF00009A00009AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00009A0000
                9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                00009A174AFD103BF400009AFF00FFFF00FFFF00FFFF00FF00009A002CF80031
                FE00009AFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A2A2A26B6B6BFF00FFFF
                00FFFF00FFFF00FF6B6B6B9999999999996B6B6BFF00FFFF00FFFF00FFFF00FF
                00009A1A47F81A4CFF103BF400009AFF00FFFF00FF00009A002CF60031FE002C
                F600009AFF00FFFF00FFFF00FFFF00FF6B6B6BA2A2A2A9A9A9A2A2A26B6B6BFF
                00FFFF00FF6B6B6B9999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FF
                FF00FF00009A1C47F61A4CFF103BF400009A00009A002CF80031FE002CF60000
                9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9A9A9A2A2A26B
                6B6B6B6B6B9999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF00009A1D48F61D50FF103DFB0031FE0031FE002CF600009AFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA2A2A2A9A9A9A2
                A2A2A2A2A29999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF00009A1A4CFF1342FF103DFB0733F600009AFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9
                A9A9A2A2A29999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF00009A214CF81A4CFF1A47F81342FF00009AFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9
                A9A9A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF00009A2E5BF92E5BF9214CF8214CF81D50FF1D48F600009AFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1
                B1B1A9A9A9B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF00009A3664FA386BFF2E5BF900009A00009A2550F41D50FF2550F40000
                9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1BEBEBEA9A9A96B
                6B6B6B6B6BA9A9A9B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                00009A4071FA4071FA325DF100009AFF00FFFF00FF00009A2550F42659FF214C
                F800009AFF00FFFF00FFFF00FFFF00FF6B6B6BBEBEBEBEBEBEA9A9A96B6B6BFF
                00FFFF00FF6B6B6BA2A2A2B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FF
                00009A497AFC3B66F300009AFF00FFFF00FFFF00FFFF00FF00009A2550F41D50
                FF00009AFF00FFFF00FFFF00FFFF00FF6B6B6BBEBEBEB1B1B16B6B6BFF00FFFF
                00FFFF00FFFF00FF6B6B6BA9A9A9B1B1B16B6B6BFF00FFFF00FFFF00FFFF00FF
                FF00FF00009A00009AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00009A0000
                9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 2
              OnClick = btnExcluirRegistroClick
            end
            object edtDestinatario: TcxTextEdit
              Left = 10
              Top = 25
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
              Width = 601
            end
          end
          object cxgrdListaEMail: TcxGrid
            AlignWithMargins = True
            Left = 4
            Top = 63
            Width = 673
            Height = 164
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdbtblvw4: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMBackup.dsLISTA_EMAIL
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PRDG_GRADE'
                end>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.HideSelection = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmncxgrdbtblvw4EMA_EMAIL: TcxGridDBColumn
                Caption = 'E-Mail'
                DataBinding.FieldName = 'EMA_EMAIL'
                Width = 639
              end
            end
            object cxgrdlvl5: TcxGridLevel
              GridView = cxgrdbtblvw4
            end
          end
        end
      end
    end
  end
  object pnlTopo: TPanel [2]
    Left = 0
    Top = 0
    Width = 689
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
    TabOrder = 2
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 171
    Top = 355
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 66
    Top = 354
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 124
    Top = 361
    PixelsPerInch = 96
  end
  object dlgOpen: TOpenDialog
    Left = 571
    Top = 12
  end
end
