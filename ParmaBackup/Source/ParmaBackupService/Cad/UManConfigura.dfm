object frmManConfigura: TfrmManConfigura
  Left = 0
  Top = 0
  ClientHeight = 304
  ClientWidth = 689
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
  object pnlTopo: TPanel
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
    TabOrder = 0
  end
  object pnlDados: TPanel
    Left = 0
    Top = 48
    Width = 689
    Height = 215
    Align = alClient
    TabOrder = 1
    object pgcManutencao: TPageControl
      Left = 1
      Top = 1
      Width = 687
      Height = 213
      ActivePage = tsPrincipal
      Align = alClient
      TabOrder = 0
      OnChange = pgcManutencaoChange
      object tsPrincipal: TTabSheet
        Caption = 'Banco de Dados'
        object pnlBancoDados: TPanel
          Left = 0
          Top = 0
          Width = 679
          Height = 185
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          object grpDados: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 671
            Height = 177
            Align = alClient
            Caption = '| Informa'#231#245'es Backup |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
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
              Left = 10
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
            object edtUsarName: TcxTextEdit
              Left = 296
              Top = 63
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
              Text = 'SYSDBA'
              OnEnter = edtUsarNameEnter
              Width = 135
            end
            object edtPassword: TEdit
              Left = 437
              Top = 63
              Width = 135
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              PasswordChar = '*'
              TabOrder = 3
              Text = 'masterkey'
              OnEnter = edtPasswordEnter
            end
            object chkWindows: TCheckBox
              Left = 10
              Top = 24
              Width = 195
              Height = 17
              Caption = 'Iniciar Backup junto com o windows '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              OnClick = chkWindowsClick
            end
            object edtValidade: TcxCalcEdit
              Left = 621
              Top = 63
              EditValue = 0.000000000000000000
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              OnEnter = edtValidadeEnter
              Width = 40
            end
            object edtDatabase: TJvComboEdit
              Left = 10
              Top = 106
              Width = 651
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36050000424D3605000000000000360400002800000010000000100000000100
                0800000000000001000000000000000000000001000000000000FF00FF008C6B
                6C0087707000AE877C000D7FA9006F7C88006D7C94001F7ECE000E80AA001180
                A7001081AB00048CB900078DBC000B8DBA000C8DBA00088EBC001285B0007882
                95006092BD005EA8BE000A91C1000F9DCE002087DE0011A7D10030BCDC001F89
                E00059A9DC0044BADD004ABFE00057AEF4004DB1F90049B2FF004EB7FF0057B1
                F60050B6FE0022D7FC0024D7FF0024D8FD0039D7FB0035D8FD004BC6DC0046C6
                E40048D5EE0075D3E90058E9FD006FE6FF0070E6FF0071F9FE007BFFFF008683
                88008B8697008F989B00969594009C919000AD858000AD868500AB939500A49E
                9900B1979400B5A09F008AA5AD00CAA08C00CDAC9300C2A69A00F3BE8000C6AE
                A000CFB7A100D3BBA200F4C88E00F5CB9A00F5D09C00F8D09800DAC5B700E4CC
                A900EFD2A900ECD1AC00F6DAAB00F5DEB500F5E1B600F9E1B100FEEAB900FFF2
                BA00A1C6C8008DE6FA0081F8FE008CFAFD008DFCFE0097FCFD009BFBFD00B8ED
                F600A7FFFF00AAFFFE00ADFFFE00B6F6FF00B1FCFD00B4FFFF00ECDDCC00E8DD
                D600FFF7C600FCF5CD00FCF7D100FAF6D600FFFBD500FEFED600F7F2D900FEFF
                D900FFFEDD00C6F5FF00C6FEFF00D2FFFF00FEF7E000FBFCE100FDFFE100FFFF
                E400E3FEFF00F9F6F200FFFFF400F1FBFC00F5FFFE00FBFFFF00000000000000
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
                00000000000000000605000004080408080A000000000011191A000B2A23272D
                531B080000001116201D0B552C23272E531C1509003207201D000F552C23272B
                3A3F41030112202000000F552C252938606771684236200000000B5F5D6B3B61
                74676A67513D000000000B59181735716A676A63474B360000000F282C23396A
                6A6A6A4C404D360000000B552C2534656A654F455049360000000B552C251343
                6247446E7336000000000B552C25263C3E4B4E483636000000000F55542F3057
                523331020000000000000B77766D5F5C5C5C2F08000000000000001476726C5C
                5A58100000000000000000000F0F0B0F0F0F0000000000000000}
              ParentFont = False
              TabOrder = 6
              Text = ''
              OnButtonClick = edtDatabaseButtonClick
              OnEnter = edtDatabaseEnter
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
              TabOrder = 7
              Text = ''
              Visible = False
              OnButtonClick = edtDllButtonClick
              OnEnter = edtDllEnter
            end
            object edtBackup: TJvComboEdit
              Left = 10
              Top = 149
              Width = 651
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36050000424D3605000000000000360400002800000010000000100000000100
                0800000000000001000000000000000000000001000000000000FF00FF007916
                17007F1919007F2B2800831A1B00AD3A3A00B73D3D0080504B00865854008D5C
                5800935E5400B7404100BD4B4C009F665A00B56D4D00A0675B00BF7A5C00A467
                6900BF6C6D00A7756B00BF6F7000C0414100C0626200C2777800E68F3100BC82
                6800BC9F7500BDA17E00E19E5500F8B55C00C1836C00CF8E6800D1926D00DA9D
                7500E7AB7900056695001184B4002D96BD001B97C2001893C4001FA5D50062BD
                D7003BC2DA001ACAF30012CEFE0016CEFE001CD9FF0036C4EF0021CFFF0027CE
                FF002DD5FE002EDAFF0046D3E9006ADCF30052FAFF0069E1FB006EE0FB007AED
                FF0064F5FE0067FFFF00A1828300B6AA9300BDBABD00BFBFBF00D18E8C00C6AC
                8A00C1AD9300D0B8B100CFC1AA00D4C4AB00E0C5A400E6CBA700EBCFA400EAD5
                BD00F0D8BA00C0BCC0009EEAFB0081FCFF0088F8FB0095FCFF00BFEFFC00A3F7
                FC00BDFFFF00C9C2C500CCC6C900D8C2C000DCC7C500D7CFD000DCD3D400E6DC
                DC00FCEACE00FEEFDA00C2EBF400C9F2FB00CEFFFF00FFF4E500F7F2EF00F9F2
                EF00FBF4EF00F7F7F700FBF4F000FFFBF000F6FBFB00F6FCFC00FEFFFE000000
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
                0000033C3C3C3C3C0300110909090808080315590157533E0403115A4A46411B
                1A0306590158544B02030F5B4923232323030B164017141205030F5F23342E33
                39030C0C0C0C0C0C0C031365233A2C3037030C63666666630C03136823514C50
                5D030C633E3E3F630C0319682329262425030C63686863630C031968232A2B32
                352603636363636303002068233A2C30382823424748070000002068234D363B
                4F2F2344453D070000002168235C685E524E230A0D0F0F000000216868232323
                2323430D1C180E0000002268686868686868560F1D1000000000226462626262
                6060560D1E0000000000221F1F1F1F1F1F1F1F0F000000000000}
              ParentFont = False
              TabOrder = 8
              Text = ''
              OnButtonClick = edtBackupButtonClick
              OnEnter = edtBackupEnter
            end
            object edtPorta: TcxTextEdit
              Left = 578
              Top = 63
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
              TabOrder = 4
              Text = '3050'
              OnEnter = edtUsarNameEnter
              Width = 37
            end
            object edtServer: TcxTextEdit
              Left = 10
              Top = 63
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
              TabOrder = 1
              Text = 'LOCALHOST'
              OnEnter = edtServerEnter
              Width = 280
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
          Width = 679
          Height = 185
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          object grpCloud: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 671
            Height = 177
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
              OnClick = chkAmazonClick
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
              OnEnter = edtBucketEnter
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
              OnEnter = edtBucketPastaEnter
              Width = 300
            end
          end
        end
      end
      object tsEMail: TTabSheet
        Caption = 'E-Mail'
        ImageIndex = 2
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 679
          Height = 185
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 671
            Height = 177
            Align = alClient
            Caption = '| Informe os destinat'#225'rios |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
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
              OnEnter = edtRemetenteEnter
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
              OnEnter = edtDestinatario1Enter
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
              OnEnter = edtDestinatario2Enter
              Width = 651
            end
          end
        end
      end
    end
  end
  object pnlRodape: TPanel
    Left = 0
    Top = 263
    Width = 689
    Height = 41
    Align = alBottom
    TabOrder = 2
    object lblMensagem: TLabel
      Left = 1
      Top = 1
      Width = 414
      Height = 39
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
    object btnConfirmar: TcxButton
      AlignWithMargins = True
      Left = 419
      Top = 4
      Width = 130
      Height = 33
      Align = alRight
      Caption = 'Confirmar [F12]'
      LookAndFeel.NativeStyle = True
      OptionsImage.Glyph.Data = {
        B60D0000424DB60D000000000000360000002800000030000000180000000100
        180000000000800D000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF05793AEDF8F2FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        8F8F8FF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFF0E824563CE9D108447EFF9F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFF919191A6A6A6929292F8F8F8FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0D844472D1A76DD0A466CE9F0F87
        47E8F4ECFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF919191A8A8A8
        A8A8A8A6A6A6929292F5F5F5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0D
        864480D7B07ED5AE76D2A96DD0A465CD9F108947EBF6EEFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFF919191ABABABAAAAAAA9A9A9A8A8A8A6A6A6929292F6F6F6FF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF04823D8FDAB98FDAB986D8B37DD5AE74D2A86ACF
        A261CC9D0F8B48EEF7F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF909090ADADADADADADACACAC
        AAAAAAA9A9A9A7A7A7A6A6A6929292F7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0C88469CDFC19F
        E0C398DDBF8EDBB885D7B27AD4AB6FD1A665CE9F5CCB9A0F8D4AEEF7F1FFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FF929292AFAFAFB0B0B0AFAFAFADADADABABABAAAAAAA8A8A8A6A6A6A5A5A593
        9393F7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF098C47A5E1C6ADE4CCA7E2C89FDFC395DCBC8AD9B67ED6AE72D1
        A868CEA05ECB9A57C9970E904CCBE3CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF929292B1B1B1B2B2B2B1B1B1B0B0B0AEAEAE
        ACACACAAAAAAA8A8A8A7A7A7A5A5A5A4A4A4939393E6E6E6FFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF099048A7E2C8B8E7D2B5E6D0AE
        E4CCA4E1C699DDBF26B46688D9B475D2A96ACFA260CC9B57C99651C794048C41
        D5E9D6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF929292B1B1
        B1B4B4B4B3B3B3B2B2B2B0B0B0AFAFAF9A9A9AACACACA9A9A9A7A7A7A5A5A5A4
        A4A4A3A3A3919191EBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        079347A1E1C4B8E7D2BEE9D6B7E7D3AFE5CDA3E0C60D964AFFFFFF1FAD5F83D7
        B26BD0A260CC9C58C99651C89351C7930E974DDAECDBFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF929292B0B0B0B4B4B4B5B5B5B4B4B4B2B2B2B0B0B0949494
        FFFFFF989898ABABABA7A7A7A6A6A6A4A4A4A3A3A3A3A3A3949494EEEEEEFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFF0291438FDBB9AEE4CCB4E6D0B8E7D2B5E6D0A7
        E2C80B974BFFFFFFFFFFFFFFFFFF1FAD5F7CD5AD60CC9C57CA9651C89350C792
        51C7920E984EDDEEDEFFFFFFFFFFFFFFFFFFFFFFFF919191ADADADB2B2B2B3B3
        B3B4B4B4B3B3B3B1B1B1939393FFFFFFFFFFFFFFFFFF989898AAAAAAA6A6A6A4
        A4A4A3A3A3A3A3A3A3A3A3949494EFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        19A359A0E0C3AEE4CCB0E4CDA4E1C51DA35BFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FF23B16373D1A856C99650C7924FC7914FC79251C791119C51DEEFDFFFFFFFFF
        FFFFFFFFFFFFFFFF979797B0B0B0B2B2B2B2B2B2B0B0B0979797FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF999999A9A9A9A4A4A4A3A3A3A3A3A3A3A3A3A3A3A39595
        95F0F0F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1CA75C9DDFC2A6E2C7109F51FF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF23B1636BD0A24FC7924FC792
        50C79250C79250C791139E53E3F2E5FFFFFFFFFFFFFFFFFFFFFFFF979797AFAF
        AFB1B1B1959595FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF999999A7
        A7A7A3A3A3A3A3A3A3A3A3A3A3A3A3A3A3959595F2F2F2FFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF1AA85A16A557FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFF24B36563CD9E50C7924FC79250C79250C79251C7920C9B4DFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF979797969696FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9A9A9AA6A6A6A3A3A3A3A3A3A3A3A3A3A3
        A3A3A3A3949494FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF20AF615FCC9A
        4FC79250C79251C893088D46FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFF999999A5A5A5A3A3A3A3A3A3A3A3A3929292FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFF1BAA5C5ACA9853C8940A964BFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF989898A5A5A5A3A3A39393
        93FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        11A052139F53FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF959595959595FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      OptionsImage.NumGlyphs = 2
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnConfirmarClick
    end
    object btnFechar: TcxButton
      AlignWithMargins = True
      Left = 555
      Top = 4
      Width = 130
      Height = 33
      Align = alRight
      Caption = 'Fechar [ESC]'
      LookAndFeel.NativeStyle = True
      OptionsImage.Glyph.Data = {
        B60D0000424DB60D000000000000360000002800000030000000180000000100
        180000000000800D000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFF0004450004450004450004450004450004450004450004450004450004
        45000445000445000445000445000445000445000445000445FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF868686868686868686868686868686868686868686
        8686868686868686868686868686868686868686868686868686868686868686
        86FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000A4D3461A53F70B44B7DC157
        89CE5F91D66396DB6396DB6396DB6598DD6295DA6295DA5D90D55688CD4C7EC2
        4374B83765A9000A4DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8787879A9A
        9A9D9D9DA0A0A0A3A3A3A5A5A5A7A7A7A7A7A7A7A7A7A7A7A7A6A6A6A6A6A6A5
        A5A5A3A3A3A1A1A19E9E9E9B9B9B878787FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF0011563B6DB14174B84B7EC25689CE5E91D66396DB6396DB6396DB6598
        DD6295DA6295DA5D90D55689CE4D80C44477BB3E70B4001156FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF8888889C9C9C9E9E9EA0A0A0A3A3A3A5A5A5A7A7A7
        A7A7A7A7A7A7A7A7A7A6A6A6A6A6A6A5A5A5A3A3A3A1A1A19F9F9F9D9D9D8888
        88FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0018613869AE3366A72B5EA22B
        5EA22B5EA22B5EA22B5EA2497CCE6396DB3164A52B5EA22B5EA22B5EA22B5EA2
        2D60A43869AE001861FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8A8A8A9B9B
        9B9A9A9A989898989898989898989898989898A1A1A1A7A7A79A9A9A98989898
        98989898989898989999999B9B9B8A8A8AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF001F6A3A6CB02C5FA32B5EA22B5EA22B5EA22B5EA22B5EA24779CA6093
        D8295CA02B5EA22B5EA22B5EA22B5EA22E61A53A6CB0001F6AFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF8B8B8B9C9C9C999999989898989898989898989898
        989898A0A0A0A6A6A69898989898989898989898989898989999999C9C9C8B8B
        8BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00226D3B6DB128579B2B5EA22B
        5EA22B5EA22B5EA22B5EA24274C45B8ED42554982B5EA22B5EA22B5EA22B5EA2
        2E61A53B6DB100226DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8B8B8B9C9C
        9C9797979898989898989898989898989898989F9F9FA5A5A596969698989898
        98989898989898989999999C9C9C8B8B8BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF0024703D6FB42451952B5EA22B5EA22B5EA22B5EA22B5EA23F70BE578A
        CF214E922B5EA22B5EA22B5EA22B5EA22E61A53D6FB4002470FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF8C8C8C9D9D9D969696989898989898989898989898
        9898989E9E9EA4A4A49595959898989898989898989898989999999D9D9D8C8C
        8CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0026723E70B51E498E2A5CA02B
        5EA22B5EA22B5EA22B5EA23B6BB95285CB1D478C2A5CA02B5EA22B5EA22B5EA2
        2D60A43E70B5002672FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8C8C8C9D9D
        9D9494949898989898989898989898989898989D9D9DA2A2A294949498989898
        98989898989898989999999D9D9D8C8C8CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF0028754072B7183F842451962B5EA22B5EA22B5EA22B5EA23766B44E81
        C7173D812451962B5EA22B5EA22B5EA22D60A44072B7002875FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF8D8D8D9E9E9E929292969696989898989898989898
        9898989C9C9CA1A1A19191919696969898989898989898989999999E9E9E8D8D
        8DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF002A784274B9133479193F8422
        4F9328599D2B5EA22B5EA23463AF4A7DC2113176193F84224F9328599D2B5EA2
        2E61A54274B9002A78FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8D8D8D9E9E
        9E9090909292929595959797979898989898989B9B9BA0A0A08F8F8F92929295
        95959797979898989999999E9E9E8D8D8DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF002C7A4376BB0C296F0F3074153A7E1A43871D488C214F933261AD487B
        C00B276B0F3074153A7E1A43871D488C2451964376BB002C7AFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF8D8D8D9F9F9F8D8D8D8E8E8E919191939393949494
        9595959A9A9AA0A0A08D8D8D8E8E8E9191919393939494949696969F9F9F8D8D
        8DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF002E7D4578BD477ABF477ABF47
        7ABF477ABF477ABF477ABF477ABF477ABF477ABF477ABF477ABF477ABF477ABF
        142669142669002E7DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8E8E8E9F9F
        9FA0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0
        A0A0A0A0A0A0A0A08D8D8D8D8D8D8E8E8EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF002F7F477ABF3260AC3260AC3160AC325FAB325FAC3160AB3463AE477A
        BF3260AC3260AC3160AB325FAC3160AB3166B45287D1002F7FFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF8E8E8EA0A0A09A9A9A9A9A9A9A9A9A9A9A9A9A9A9A
        9A9A9A9B9B9BA0A0A09A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9B9B9BA3A3A38E8E
        8EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF003182497CC13265A6285B9F28
        5B9F285B9F285B9F285B9F3462AF4A7DC22E61A2285B9F285B9F285B9F285B9F
        70A3EB84B7FC003182FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8E8E8EA0A0
        A09A9A9A9898989898989898989898989898989B9B9BA0A0A099999998989898
        9898989898989898AAAAAAAFAFAF8E8E8EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF0033844B7EC3295CA0275A9E275A9E275A9E275A9E275A9E3A6AB85184
        CA26589C275A9E275A9E275A9E275A9E2B5EA24B7EC3003384FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF8F8F8FA1A1A1989898979797979797979797979797
        9797979D9D9DA2A2A2979797979797979797979797979797989898A1A1A18F8F
        8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0035864D80C525549826599D26
        599D26599D26599D26599D4172C2598CD2214F9326599D26599D26599D26599D
        2B5EA24D80C5003586FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F8F8FA1A1
        A19696969797979797979797979797979797979F9F9FA4A4A495959597979797
        9797979797979797989898A1A1A18F8F8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF0036894E81C7204D9125589C25589C25589C25589C25589C497BCE6295
        DB1D488C25589C25589C25589C25589C2A5DA14E81C7003689FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF8F8F8FA1A1A1959595979797979797979797979797
        979797A1A1A1A6A6A6949494979797979797979797979797989898A1A1A18F8F
        8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00388B5083C91C458A23559924
        579B24579B24579B24579B5286DC6C9FE518418423559924579B24579B24579B
        295CA05083C900388BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF909090A2A2
        A2939393969696979797979797979797979797A4A4A4A9A9A992929296969697
        9797979797979797989898A2A2A2909090FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF00398C5084CA163C7F1D4A8D23569A23569A23569A23569A5B90E675A8
        ED1337791D4A8D23569A23569A23569A295CA05084CA00398CFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF909090A2A2A2919191949494969696969696969696
        969696A6A6A6ABABAB909090949494969696969696969696989898A2A2A29090
        90FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF003B8E5286CC0F2F7213397A1A
        478A1F5094225599225599629AF17DB0F50C2A6B13397A1A478A1F5094225599
        285B9F5286CC003B8EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF909090A3A3
        A38E8E8E909090939393959595969696969696A9A9A9ADADAD8D8D8D90909093
        9393959595969696989898A3A3A3909090FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF003C905387CD0A266A0C2869123576153D7F1942851C488B67A0F882B5
        FA0722620C2A6B123576153D7F174083214E925387CD003C90FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF919191A3A3A38C8C8C8D8D8D8F8F8F919191929292
        939393AAAAAAAEAEAE8B8B8B8D8D8D8F8F8F919191929292959595A3A3A39191
        91FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF003D91598DD25F92D7699CE174
        A7EC7DB0F584B7FC84B7FC84B7FC82B5FA82B5FA82B5FA7CAFF473A6EB6A9DE2
        6194D95B8FD4003D91FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF919191A4A4
        A4A6A6A6A8A8A8ABABABADADADAFAFAFAFAFAFAFAFAFAEAEAEAEAEAEAEAEAEAD
        ADADABABABA8A8A8A6A6A6A5A5A5919191FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF003E935085CC5D91D7689CE173A6EC7EB1F684B7FC84B7FC84B7FC82B5
        FA82B5FA82B5FA7BAEF373A6EC699DE26093D95388CF003E93FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF919191A2A2A2A5A5A5A8A8A8ABABABADADADAFAFAF
        AFAFAFAFAFAFAEAEAEAEAEAEAEAEAEADADADABABABA8A8A8A6A6A6A3A3A39191
        91FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF003F94003F94003F94003F9400
        3F94003F94003F94003F94003F94003F94003F94003F94003F94003F94003F94
        003F94003F94003F94FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9191919191
        9191919191919191919191919191919191919191919191919191919191919191
        9191919191919191919191919191919191FFFFFFFFFFFFFFFFFF}
      OptionsImage.NumGlyphs = 2
      TabOrder = 1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnFecharClick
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
