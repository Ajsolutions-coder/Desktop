inherited FrmManUsuario: TFrmManUsuario
  Caption = 'Manuten'#231#227'o de Usu'#225'rio'
  ClientHeight = 497
  ClientWidth = 884
  ExplicitWidth = 900
  ExplicitHeight = 536
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 437
    Width = 884
    ExplicitTop = 437
    ExplicitWidth = 884
    inherited btnCancelar: TcxButton
      Left = 680
      LookAndFeel.SkinName = ''
      ExplicitLeft = 680
    end
    inherited btnConfirmar: TcxButton
      Left = 781
      LookAndFeel.SkinName = ''
      ExplicitLeft = 781
    end
    inherited btnFechar: TcxButton
      Left = 579
      LookAndFeel.SkinName = ''
      ExplicitLeft = 579
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 884
    Height = 437
    ExplicitWidth = 884
    ExplicitHeight = 437
    inherited pgcManutencao: TcxPageControl
      Width = 880
      Height = 433
      ParentFont = False
      Properties.ActivePage = tsAcessos
      ExplicitTop = 2
      ExplicitWidth = 880
      ExplicitHeight = 433
      ClientRectBottom = 433
      ClientRectRight = 880
      inherited tsDadosPrincipais: TcxTabSheet
        ExplicitTop = 24
        ExplicitWidth = 880
        ExplicitHeight = 409
        inherited pnlDadosPrincipais: TPanel
          Width = 880
          Height = 409
          ExplicitTop = 0
          ExplicitWidth = 880
          ExplicitHeight = 409
          object Label1: TLabel
            Left = 17
            Top = 18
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
          object Label2: TLabel
            Left = 17
            Top = 60
            Width = 27
            Height = 13
            Caption = 'Nome'
            FocusControl = dbedtUSU_NOME
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 17
            Top = 103
            Width = 25
            Height = 13
            Caption = 'Login'
            FocusControl = dbedtUSU_LOGIN
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label4: TLabel
            Left = 212
            Top = 102
            Width = 30
            Height = 13
            Caption = 'Senha'
            FocusControl = dbedtUSU_SENHA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label5: TLabel
            Left = 17
            Top = 145
            Width = 24
            Height = 13
            Caption = 'Perfil'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lblAssociar: TLabel
            Left = 403
            Top = 533
            Width = 89
            Height = 13
            Caption = 'Associar Vendedor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Visible = False
          end
          object lbl21: TLabel
            Left = 422
            Top = 60
            Width = 3
            Height = 13
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label6: TLabel
            Left = 403
            Top = 491
            Width = 98
            Height = 13
            Caption = 'Setor Movimenta'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label137: TLabel
            Left = 87
            Top = 19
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
          object dbedtUSU_NOME: TcxDBTextEdit
            Left = 17
            Top = 76
            DataBinding.DataField = 'USU_NOME'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 4
            Width = 383
          end
          object dbedtUSU_LOGIN: TcxDBTextEdit
            Left = 17
            Top = 119
            DataBinding.DataField = 'USU_LOGIN'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 7
            Width = 189
          end
          object dbedtUSU_SENHA: TcxDBTextEdit
            Left = 212
            Top = 119
            DataBinding.DataField = 'USU_SENHA'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.EchoMode = eemPassword
            Properties.OEMConvert = True
            Properties.PasswordChar = '*'
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 10
            Width = 188
          end
          object cxDBTextEdit4: TcxDBTextEdit
            Left = 17
            Top = 35
            DataBinding.DataField = 'USU_ID'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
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
            Width = 64
          end
          object dbcbbUSU_PERFIL: TcxDBLookupComboBox
            Left = 17
            Top = 161
            DataBinding.DataField = 'USU_PERFIL'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'UPL_ID'
            Properties.ListColumns = <
              item
                FieldName = 'UPL_DESCRICAO'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = DMUsuarioPerfil.dsTB_USU_PERFIL_PESQUISA
            TabOrder = 11
            Width = 383
          end
          object chckUSU_PRIVILEGIO_ADMINISTRADOR: TcxDBCheckBox
            Left = 246
            Top = 35
            Caption = 'Privil'#233'gios de administrador'
            DataBinding.DataField = 'USU_PRIVILEGIO_ADMINISTRADOR'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            ParentFont = False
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
            TabOrder = 2
          end
          object chckUSU_SIMULAR_TABLET: TcxDBCheckBox
            Left = 244
            Top = 507
            Caption = 'Trabalhar simulando Tablet'
            DataBinding.DataField = 'USU_SIMULAR_TABLET'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            Enabled = False
            ParentFont = False
            Properties.ValueChecked = 'S'
            Properties.ValueUnchecked = 'N'
            Properties.OnChange = chckUSU_SIMULAR_TABLETPropertiesChange
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clNavy
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.BorderColor = clWindowText
            StyleDisabled.TextColor = clBtnText
            TabOrder = 3
            Visible = False
          end
          object dbedtUSU_VENDEDOR: TJvDBComboEdit
            Left = 403
            Top = 549
            Width = 61
            Height = 21
            DataField = 'USU_VENDEDOR'
            DataSource = DMUsuario.dsTB_USUARIO
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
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
            TabOrder = 8
            Visible = False
            OnButtonClick = dbedtUSU_VENDEDORButtonClick
            OnExit = dbedtUSU_VENDEDORExit
            OnKeyDown = dbedtUSU_VENDEDORKeyDown
          end
          object edtVendedor: TcxTextEdit
            Left = 466
            Top = 549
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 9
            Visible = False
            Width = 108
          end
          object dbedtUSU_SETOR_MOV: TJvDBComboEdit
            Left = 403
            Top = 507
            Width = 61
            Height = 21
            DataField = 'USU_SETOR_MOV'
            DataSource = DMUsuario.dsTB_USUARIO
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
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
            TabOrder = 5
            Visible = False
            OnButtonClick = dbedtUSU_SETOR_MOVButtonClick
            OnExit = dbedtUSU_SETOR_MOVExit
          end
          object edtNomeSetor: TcxTextEdit
            Left = 466
            Top = 507
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 6
            Visible = False
            Width = 108
          end
          object dbcbbUSU_STATUS: TJvDBComboBox
            Left = 87
            Top = 35
            Width = 153
            Height = 22
            Style = csOwnerDrawVariable
            DataField = 'USU_STATUS'
            DataSource = DMUsuario.dsTB_USUARIO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'ATIVO'
              'INATIVO')
            ParentFont = False
            TabOrder = 1
            Values.Strings = (
              'A'
              'I')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object grpConfEmail: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 191
            Width = 395
            Height = 210
            Caption = '| Configura'#231#227'o de email |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 12
            object Label56: TLabel
              Left = 10
              Top = 15
              Width = 22
              Height = 13
              Caption = 'Host'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label57: TLabel
              Left = 143
              Top = 15
              Width = 26
              Height = 13
              Caption = 'Porta'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label58: TLabel
              Left = 10
              Top = 56
              Width = 28
              Height = 13
              Caption = 'E-mail'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label59: TLabel
              Left = 199
              Top = 56
              Width = 30
              Height = 13
              Caption = 'Senha'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label60: TLabel
              Left = 199
              Top = 99
              Width = 76
              Height = 13
              Caption = 'E-mail Resposta'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 199
              Top = 15
              Width = 58
              Height = 13
              Caption = 'Nome e-mail'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 10
              Top = 99
              Width = 103
              Height = 13
              Caption = 'Nome e-mail resposta'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtUSU_EMAIL_HOST: TcxDBTextEdit
              Left = 10
              Top = 31
              DataBinding.DataField = 'USU_EMAIL_HOST'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentFont = False
              TabOrder = 0
              Width = 127
            end
            object dbedtUSU_EMAIL_PORTA: TcxDBTextEdit
              Left = 143
              Top = 31
              DataBinding.DataField = 'USU_EMAIL_PORTA'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              Width = 50
            end
            object dbedtUSU_EMAIL_LOGIN: TcxDBTextEdit
              Left = 10
              Top = 72
              DataBinding.DataField = 'USU_EMAIL_LOGIN'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentFont = False
              TabOrder = 3
              Width = 183
            end
            object dbedtUSU_EMAIL_SENHA: TcxDBTextEdit
              Left = 199
              Top = 72
              DataBinding.DataField = 'USU_EMAIL_SENHA'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentFont = False
              Properties.EchoMode = eemPassword
              TabOrder = 4
              Width = 183
            end
            object dbedtUSU_EMAIL_REPLAY: TcxDBTextEdit
              Left = 199
              Top = 115
              DataBinding.DataField = 'USU_EMAIL_REPLAY'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentFont = False
              TabOrder = 6
              Width = 183
            end
            object grpOpcoesEnvio: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 141
              Width = 385
              Height = 64
              Align = alBottom
              Caption = '| Op'#231#245'es de Envio |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 7
              object pnlTopoEmail: TPanel
                Left = 2
                Top = 15
                Width = 181
                Height = 47
                Align = alLeft
                BevelOuter = bvNone
                Caption = 'pnlTopoEmail'
                ShowCaption = False
                TabOrder = 0
                object dbchkUSU_EMAIL_SSL: TcxDBCheckBox
                  AlignWithMargins = True
                  Left = 3
                  Top = 0
                  Margins.Top = 0
                  Margins.Bottom = 0
                  Align = alTop
                  Caption = 'SSL - Conex'#227'o Segura'
                  DataBinding.DataField = 'USU_EMAIL_SSL'
                  DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                  ParentFont = False
                  Properties.ImmediatePost = True
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.TransparentBorder = False
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clBtnText
                  TabOrder = 0
                end
                object dbchkUSU_EMAIL_TSL: TcxDBCheckBox
                  AlignWithMargins = True
                  Left = 3
                  Top = 17
                  Margins.Top = 0
                  Margins.Bottom = 0
                  Align = alTop
                  Caption = 'TLS - Transporte Seguro'
                  DataBinding.DataField = 'USU_EMAIL_TSL'
                  DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                  ParentFont = False
                  Properties.ImmediatePost = True
                  Properties.NullStyle = nssUnchecked
                  Properties.ReadOnly = False
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.TransparentBorder = False
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clNavy
                  TabOrder = 1
                end
              end
              object Panel3: TPanel
                Left = 183
                Top = 15
                Width = 200
                Height = 47
                Align = alClient
                BevelOuter = bvNone
                Caption = 'pnlTopoEmail'
                ShowCaption = False
                TabOrder = 1
                object dbchkUSU_EMAIL_THREAD: TcxDBCheckBox
                  AlignWithMargins = True
                  Left = 3
                  Top = 0
                  Margins.Top = 0
                  Margins.Bottom = 0
                  Align = alTop
                  Caption = 'Usar Thread'
                  DataBinding.DataField = 'USU_EMAIL_THREAD'
                  DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                  ParentFont = False
                  Properties.ImmediatePost = True
                  Properties.NullStyle = nssUnchecked
                  Properties.ReadOnly = False
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.TransparentBorder = False
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clBtnText
                  TabOrder = 0
                end
                object dbchkUSU_EMAIL_CONFIRMA: TcxDBCheckBox
                  AlignWithMargins = True
                  Left = 3
                  Top = 17
                  Margins.Top = 0
                  Margins.Bottom = 0
                  Align = alTop
                  Caption = 'Confirmacao Leitura'
                  DataBinding.DataField = 'USU_EMAIL_CONFIRMA'
                  DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                  ParentFont = False
                  Properties.ImmediatePost = True
                  Properties.NullStyle = nssUnchecked
                  Properties.ReadOnly = False
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.TransparentBorder = False
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clNavy
                  TabOrder = 1
                end
              end
            end
            object dbedtUSU_EMAIL_NOME: TcxDBTextEdit
              Left = 199
              Top = 31
              DataBinding.DataField = 'USU_EMAIL_NOME'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentFont = False
              TabOrder = 2
              Width = 183
            end
            object dbedtUSU_EMAIL_REPLAY_NOME: TcxDBTextEdit
              Left = 10
              Top = 115
              DataBinding.DataField = 'USU_EMAIL_REPLAY_NOME'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentFont = False
              TabOrder = 5
              Width = 183
            end
          end
          object pnl1: TPanel
            AlignWithMargins = True
            Left = 413
            Top = 5
            Width = 228
            Height = 399
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 13
            object grpCensuraPedidoVenda: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 174
              Width = 222
              Height = 142
              Align = alTop
              Caption = '| Pedido de Venda |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              StyleElements = [seFont, seBorder]
              object chckUSU_PEDIDO_FORMA_PGTO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 110
                Align = alTop
                Caption = 'Alterar Forma de Pagamento'
                DataBinding.DataField = 'USU_PEDIDO_FORMA_PGTO'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 0
                Transparent = True
              end
              object chckUSU_PEDIDO_ALTERAR_VEND: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 64
                Align = alTop
                Caption = 'Alterar Vendedor '
                DataBinding.DataField = 'USU_PEDIDO_ALTERAR_VEND'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 2
                Transparent = True
              end
              object chckUSU_PEDIDO_VALOR_UNITARIO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 41
                Align = alTop
                Caption = 'Alterar Valor Unit'#225'rio do Item'
                DataBinding.DataField = 'USU_PEDIDO_VALOR_UNITARIO'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 3
                Transparent = True
              end
              object chckUSU_PEDIDO_QUANTIDADE: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Align = alTop
                Caption = 'Alterar Quantidade do Item'
                DataBinding.DataField = 'USU_PEDIDO_QUANTIDADE'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 4
                Transparent = True
              end
              object chckUSU_PEDIDO_COMISSAO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 87
                Align = alTop
                Caption = 'Alterar Comiss'#227'o Vendedor'
                DataBinding.DataField = 'USU_PEDIDO_COMISSAO'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 1
                Transparent = True
              end
            end
            object grpOpcoes: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 222
              Height = 165
              Align = alTop
              Caption = '| Op'#231#245'es |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              StyleElements = [seFont, seBorder]
              object chckUSU_FINALIZAR_ORCAMENTO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Align = alTop
                Caption = 'Finalizar Pr'#233'-Venda'
                DataBinding.DataField = 'USU_FINALIZAR_ORCAMENTO'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 0
                Transparent = True
              end
              object chckUSU_VER_CUSTO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 64
                Align = alTop
                Caption = 'Visualizar Custo Produto'
                DataBinding.DataField = 'USU_VER_CUSTO'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 2
                Transparent = True
              end
              object chckUSU_FILTRAR_FINANCEIRO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 87
                Align = alTop
                Caption = 'Filtrar Financeiro'
                DataBinding.DataField = 'USU_FILTRAR_FINANCEIRO'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 3
                Transparent = True
              end
              object chckUSU_FILTRAR_ORCAMENTO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 110
                Align = alTop
                Caption = 'Filtrar Venda'
                DataBinding.DataField = 'USU_FILTRAR_ORCAMENTO'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 4
                Transparent = True
              end
              object chckUSU_FILTRAR_ORCAMENTO1: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 133
                Align = alTop
                Caption = 'Alterar Data Border'#244' de Pagamento'
                DataBinding.DataField = 'USU_FILTRAR_ORCAMENTO'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 5
                Transparent = True
                Visible = False
              end
              object chckUSU_VER_CUSTO_PRE_VENDA: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 41
                Align = alTop
                Caption = 'Visualizar Custo (CTRL+P) Pr'#233'-Venda'
                DataBinding.DataField = 'USU_VER_CUSTO_PRE_VENDA'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 1
                Transparent = True
              end
            end
            object grpCensuraCliente: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 322
              Width = 222
              Height = 74
              Align = alTop
              Caption = '| Cadastro Clientes |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              StyleElements = [seFont, seBorder]
              object chckUSU_CLIENTE_STATUS: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 41
                Align = alTop
                Caption = 'Alterar Status'
                DataBinding.DataField = 'USU_CLIENTE_STATUS'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 0
                Transparent = True
              end
              object chckUSU_CLIENTE_F6: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Align = alTop
                Caption = 'Visualizar [Op'#231#245'es - F6]'
                DataBinding.DataField = 'USU_CLIENTE_F6'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 1
                Transparent = True
              end
            end
          end
          object pnl2: TPanel
            AlignWithMargins = True
            Left = 647
            Top = 5
            Width = 228
            Height = 399
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 14
            object grp2: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 222
              Height = 160
              Align = alTop
              Caption = '| Visualizar Produtos |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              StyleElements = [seFont, seBorder]
              object chckUSU_PROD_ACABADO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Align = alTop
                Caption = 'Produtos Acabados'
                DataBinding.DataField = 'USU_PROD_ACABADO'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 0
                Transparent = True
              end
              object chckUSU_MAT_PRIMA: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 41
                Align = alTop
                Caption = 'Mat'#233'ria Prima'
                DataBinding.DataField = 'USU_MAT_PRIMA'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 1
                Transparent = True
              end
              object chckUSU_EMBALAGEM: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 64
                Align = alTop
                Caption = 'Embalagem'
                DataBinding.DataField = 'USU_EMBALAGEM'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 2
                Transparent = True
              end
              object chckUSU_USO_CONSUMO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 87
                Align = alTop
                Caption = 'Uso Consumo'
                DataBinding.DataField = 'USU_USO_CONSUMO'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 3
                Transparent = True
              end
              object chckUSU_BALANCA: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 110
                Align = alTop
                Caption = 'Balan'#231'a'
                DataBinding.DataField = 'USU_BALANCA'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 4
                Transparent = True
              end
              object chckUSU_SERVICO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 5
                Top = 133
                Align = alTop
                Caption = 'Servi'#231'o'
                DataBinding.DataField = 'USU_SERVICO'
                DataBinding.DataSource = DMUsuario.dsTB_USUARIO
                ParentFont = False
                Properties.ReadOnly = False
                Properties.ValueChecked = 'S'
                Properties.ValueGrayed = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 5
                Transparent = True
              end
            end
          end
        end
      end
      object tsPermissoes: TcxTabSheet
        Caption = 'Permiss'#245'es'
        ImageIndex = 1
        object pnlControlePermissoes: TPanel
          Left = 0
          Top = 372
          Width = 880
          Height = 37
          Align = alBottom
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlControlePermissoes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 1
          object btnIncluir: TBitBtn
            Left = 15
            Top = 3
            Width = 105
            Height = 30
            Caption = 'Incluir [F2]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Glyph.Data = {
              36040000424D3604000000000000360000002800000010000000100000000100
              2000000000000004000000000000000000000000000000000000000000000000
              0000000000020000000A170D0738542D1894814626D193502AEA924F2AE87F45
              25D0522C17931209053000000009000000010000000000000000000000000000
              00030201011159311B97A96239FAC58957FFD6A36DFFDDAF75FFDDAF74FFD6A4
              6BFFC58956FFA46137F53C2112730000000F0000000300000000000000020201
              0110744226B9BC7C4DFFDDAE77FFDEB076FFE2B782FFE3BB87FFE3BC86FFE1B7
              82FFDEAF74FFDBAB72FFBD7E4EFF6F3E24B50000001000000002000000085C36
              2095BE8053FFE0B37CFFDFB076FFDEB177FFB78254FFAA7144FFAB7245FFBC88
              59FFDFB279FFDFB277FFDEB077FFC08253FF55321D920000000A190F0932B070
              47FADFB27DFFDFB27AFFE0B37BFFE0B57DFFA56B3FFFF5EFEAFFF8F3EEFFAB72
              45FFE2B67EFFE0B47CFFE0B47BFFDEB079FFB3734AFB130B072F613C2795CD9B
              6FFFE2B780FFE5BD89FFE7C291FFE8C393FFA56B3FFFF1E6DEFFF9F5F1FFAA71
              44FFE8C494FFE8C393FFE5BF8CFFE1B77FFFD09C6EFF5434218B935E3DD2DCB3
              83FFE3B781FFBA8659FFA97043FFAB7245FFAC7346FFF5EDE6FFFAF6F3FFAD75
              47FFB0784AFFB17A4BFFC29162FFE4B983FFDEB17EFF8E5B3BD0B0744CF2E3BF
              8FFFE4BB84FFA56B3FFFF3EBE6FFFAF6F3FFF6EFE8FFF7F0EAFFFBF7F5FFFAF7
              F4FFFAF7F3FFFAF6F2FFAB7245FFE5BD87FFE5BE8BFFAB714CEEAE764FECE9C9
              A0FFE5BE89FFA56B3FFFE0D2CAFFE1D3CCFFE3D5CFFFF2EAE4FFF8F3EFFFEADF
              D9FFE6DAD4FFE9DED9FFAA7144FFE7C08CFFEACA9DFFAE764FEE9A6A49D0E9CD
              ACFFEAC796FFB78456FFA56B3FFFA56B3FFFA56B3FFFF1EAE5FFFAF6F3FFA56B
              3FFFA56B3FFFA56B3FFFB78457FFEACA99FFEBD1ADFF996A49D46E4E3697DDBB
              9DFFEED3A9FFEECFA2FFEED2A5FFF0D6A9FFA56B3FFFF0EAE7FFFDFCFBFFA56B
              3FFFF1D6AAFFF0D5A8FFEED2A5FFEFD4A7FFE0C2A2FF6246318F1C140E2BC794
              6CFCF5E8CCFFEFD6ABFFF1D8AEFFF2DAB0FFA56B3FFFDECFC9FFDFD1CBFFA56B
              3FFFF3DCB2FFF1DBB0FFF1D8ADFFF7EACDFFC69470FA1A120D2E000000036F52
              3C92D7B08CFFF8EFD3FFF3E0B9FFF3DFB7FFB98A5FFFA56B3FFFA56B3FFFBA8A
              5FFFF4E1B9FFF4E2BDFFFAF1D5FFD9B390FF664B368C00000006000000010202
              0107906C4EB8D9B38FFFF7EDD3FFF8EED0FFF7EBC9FFF6E8C4FFF6E8C5FFF7EC
              CAFFF8EED0FFF4E8CDFFD7AF8BFF88664AB30202010B00000001000000000000
              00010202010770543F8FCFA078FCE2C4A2FFEBD7B8FFF4E9CDFFF4EACEFFECD8
              B9FFE3C5A3FFC59973F24C392A67000000060000000100000000000000000000
              000000000001000000022019122C6C543E89A47E5FCCC59770F1C19570EEA47E
              60CD6C543F8B16110D2200000003000000010000000000000000}
            ParentFont = False
            TabOrder = 0
            OnClick = btnIncluirClick
          end
          object btnAlterar: TBitBtn
            Left = 126
            Top = 3
            Width = 105
            Height = 30
            Caption = 'Alterar [F3]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Glyph.Data = {
              36040000424D3604000000000000360000002800000010000000100000000100
              2000000000000004000000000000000000000000000000000000000000000000
              00000000000000000000000000000000001F421C11FF30140DEC190A06B30304
              075F0000001B0000000500000000000000000000000000000000000000000000
              00000000000000000000000000000000001E663C2BE7B9C7D2FF7889A2FF2441
              82FF051033AF0000002100000005000000000000000000000000000000000000
              0002000000090000000E0000000F0000002041261BAE879AB2FFC8E3F5FF1F66
              B6FF2B6BA8FF051236AD0000001F000000040000000000000000000000000000
              00088C6657C0C38C7AFFC38C79FFCBA395FFA89894FF488BC3FFDEFEFDFF51B4
              E3FF1F68B7FF3173AEFF061538AA0000001C0000000400000000000000000000
              000CC5917EFFFDFBFAFFFCF8F6FFFAF7F5FFECEAE9FF7CA3BFFF479FD2FFDEFE
              FDFF59BFE9FF216BB9FF367BB3FF07173AA70000001A00000004000000000000
              000CC79481FFFEFBFAFFF9F0EAFFF8F0EAFFF7F0EBFFE8E4E1FF7EA4BFFF4BA5
              D5FFDEFEFDFF61CAEFFF246FBCFF3B83B9FF081A3DA300000018000000000000
              000BC99786FFFEFCFBFFF9F2EDFFF9F2EDFFF9F0EBFFF8F2EDFFEBE7E5FF82A7
              C2FF4EAAD7FFDEFEFDFF68D4F4FF2875BEFF3F8BBEFF091B3F9E000000000000
              000ACB9C8BFFFEFDFCFFFAF3EFFFFAF4EEFFFAF3EEFFFAF1ECFFF8F2EEFFEDE9
              E7FF85ABC7FF51AEDAFFDEFEFDFF6EDDF8FF2C7BC2FF18448BFF000000000000
              0009CFA08DFFFEFEFDFFFBF5F1FFFBF5F0FFFBF4F0FFFAF3EFFFFAF3EFFFF8F4
              EFFFEFECE9FF89AECAFF54B1DCFFDEFEFDFF4FA6D4FF102C4E93000000000000
              0009D0A393FFFEFEFDFFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
              EFFFFAF6F1FFF3EFEDFF83A0B8FF357FBCFF173A598F0000000C000000000000
              0008D3A897FFFEFEFEFFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
              F1FFFBF5F0FFFAF6F3FFE2CCC4FF000000160000000600000001000000000000
              0007D3AB9AFFFFFEFEFFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
              F3FFFCF6F2FFFBF6F1FFD1A494FF0000000C0000000000000000000000000000
              0006D8AE9DFFFFFFFEFFFDF9F7FFFDF9F7FFFCF8F7FFFCF8F6FFFCF7F5FFFBF7
              F5FFFBF7F4FFFCF7F3FFD3A897FF0000000B0000000000000000000000000000
              0006D8B0A0FFFFFFFFFFFDFAF9FFFDFAF8FFFDFAF8FFFDF9F7FFFCF8F7FFFBF8
              F6FFFBF7F6FFFCF7F5FFD4AC9BFF0000000A0000000000000000000000000000
              0005D9B3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFEFEFFFEFEFEFFFFFE
              FEFFFEFEFEFFFEFEFEFFD7AE9EFF000000090000000000000000000000000000
              0003A3867AC0DBB5A5FFDAB5A4FFDAB5A4FFDAB4A4FFD9B3A3FFD9B3A3FFD9B3
              A2FFD9B2A2FFD8B2A2FFA08377C2000000060000000000000000}
            ParentFont = False
            TabOrder = 1
            OnClick = btnAlterarClick
          end
          object btnExcluir: TBitBtn
            Left = 237
            Top = 4
            Width = 105
            Height = 29
            Caption = 'Excluir [F10]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Glyph.Data = {
              36040000424D3604000000000000360000002800000010000000100000000100
              2000000000000004000000000000000000000000000000000000000000000000
              0000000000000000000200000007000000070000000400000007000000070000
              0004000000070000000700000002000000000000000000000000000000000000
              000000000000352A288A614D4AFF6B5955FF7A6865FF786865FF756460FF705D
              5AFF604D49FF5B4743FF33272687000000000000000000000000000000000000
              0000000000005C4843EAAE9E95FFB5A69EFF9C887DFFBEB1AAFFBAACA5FF957F
              74FFB2A39AFFA99990FF574540E3000000000000000000000000000000000000
              00000000000068524CFFD9CBC3FFD1C6BFFF9E8B81FFDFD3CDFFD5CAC3FF9682
              77FFD9CBC3FFCCC0B8FF67514BFF000000000000000000000000000000000000
              0000000000006A5550FFD9CBC3FFD1C6BFFFA18E83FFDFD3CDFFD4CAC3FF9A86
              7BFFD9CBC3FFCCC0B8FF69544FFF000000000000000000000000000000000000
              0000000000006E5953FFD9CBC3FFD1C6BEFFA49188FFDED3CCFFD4C9C3FF9D89
              7FFFD9CBC3FFCCC0B8FF6D5852FF000000000000000000000000000000000000
              000000000000725C56FFD8CBC3FFD1C5BEFFA6958BFFDED3CCFFD4C9C2FFA08D
              83FFD8CBC3FFCCC0B8FF715B55FF000000000000000000000000000000010000
              000100000003755F58FFD5C7BFFFCDC1BBFFA6968DFFDACFC8FFD0C5BFFFA190
              86FFD5C7BFFFC8BCB5FF745E57FF000000030000000100000001000000010000
              00030101010874605AFFCDC0B9FFC5BAB3FFA6958DFFD3C8C1FFC8BEB8FFA08F
              85FFCCBFB7FFC0B5AEFF735F59FF010101090101010400000001000000010101
              01060202020E76625BFFC1B6AFFFBAAFA9FFA3948DFFC6BBB5FFBDB3ADFF9E8F
              87FFC0B4ADFFB6ABA4FF76625BFF0202020F0101010600000002000000010101
              010669514BFF6A524CFF6B534DFF6E5751FF725B56FF735D57FF725B56FF6E57
              51FF6B534DFF6A524CFF69514BFF69514BFF0101010600000002000000010000
              00036B544DFFAB9588FFB29D91FFBFAEA4FFCEC0B9FFD3C8C1FFCEC0B9FFBFAE
              A4FFB29D91FFAB9588FFAA9386FF6B544DFF0000000300000001000000000000
              000141332E97907E78FFB0A39FFFC5BBB8FFD2CAC8FFD6D0CDFFD2CAC8FFC7BE
              BBFFBAAFABFFAA9D98FF8D7A73FF40322E950000000100000000000000000000
              00000000000055433EC46F5852FF8D7971FF8E7A72FF715B55FF715A54FF8D79
              71FF8C7870FF6E5751FF55433EC4000000000000000000000000000000000000
              0000000000000000000001010101725B55FF453836900C0C0C0C0B0B0B0B4236
              348C725B55FF0000000000000000000000000000000000000000000000000000
              00000000000000000000010101015A4844C4887570FF8F7D78FF8E7D78FF8976
              71FF594743C40000000000000000000000000000000000000000}
            ParentFont = False
            TabOrder = 2
            OnClick = btnExcluirClick
          end
        end
        object pnlPermissoes: TPanel
          Left = 0
          Top = 0
          Width = 880
          Height = 372
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlPermissoes'
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object cxgrdPermissoes: TcxGrid
            Left = 2
            Top = 2
            Width = 876
            Height = 368
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object GridAcessoDBTableView: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMUsuario.dsLISTA_USU_PERMISSOES
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Digite aqui para pesquisar'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracDelayed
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
              Styles.Selection = cxstylCorSel
              object GridAcessoDBTableViewEMP_FANTASIA: TcxGridDBColumn
                DataBinding.FieldName = 'EMP_FANTASIA'
                Visible = False
                GroupIndex = 0
              end
              object GridAcessoDBTableViewUPER_FORMULARIO: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_FORMULARIO'
                Width = 63
              end
              object GridAcessoDBTableViewFORM_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'FORM_DESCRICAO'
                Width = 623
              end
              object GridAcessoDBTableViewUPER_INCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_INCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 44
              end
              object GridAcessoDBTableViewUPER_ALTERAR: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_ALTERAR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 43
              end
              object GridAcessoDBTableViewUPER_EXCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_EXCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 40
              end
              object GridAcessoDBTableViewUPER_CANCELAR: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_CANCELAR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 48
              end
            end
            object cxgrdbtblvwAcessoDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DetailKeyFieldNames = 'ACESSO_USU'
              DataController.MasterKeyFieldNames = 'USU_ID'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsView.NoDataToDisplayInfoText = 'N'#225'o h'#225' registros a serem mostrados'
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object cxgrdbclmnAcessoDBTableView1FLkpEmpresa: TcxGridDBColumn
                DataBinding.FieldName = 'FLkpEmpresa'
                DataBinding.IsNullValueType = True
                Visible = False
                GroupIndex = 0
              end
              object cxgrdbclmnAcessoDBTableView1ACESSO_FORM: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_FORM'
                DataBinding.IsNullValueType = True
              end
              object cxgrdbclmnAcessoDBTableView1FLkpForm: TcxGridDBColumn
                DataBinding.FieldName = 'FLkpForm'
                DataBinding.IsNullValueType = True
              end
              object cxgrdbclmnAcessoDBTableView1ACESSO_INCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_INCLUIR'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
              object cxgrdbclmnAcessoDBTableView1ACESSO_EXCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_EXCLUIR'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCheckBoxProperties'
              end
              object cxgrdbclmnAcessoDBTableView1ACESSO_ALTERAR: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_ALTERAR'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCheckBoxProperties'
              end
            end
            object cxgrdbtblvwAcessoDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DetailKeyFieldNames = 'ACE_USU'
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.KeyFieldNames = 'ACE_EMPRESA'
              DataController.MasterKeyFieldNames = 'USU_ID'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              FilterRow.ApplyChanges = fracDelayed
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object cxgrdbclmnAcessoDBTableView2FLkpEmpresa: TcxGridDBColumn
                DataBinding.FieldName = 'FLkpEmpresa'
                DataBinding.IsNullValueType = True
                Visible = False
                GroupIndex = 0
              end
              object cxgrdbclmnAcessoDBTableView2ACESSO_FORM: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_FORM'
                DataBinding.IsNullValueType = True
              end
              object cxgrdbclmnAcessoDBTableView2FLkpForm: TcxGridDBColumn
                DataBinding.FieldName = 'FLkpForm'
                DataBinding.IsNullValueType = True
              end
              object cxgrdbclmnAcessoDBTableView2ACESSO_INCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_INCLUIR'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
              object cxgrdbclmnAcessoDBTableView2ACESSO_EXCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_EXCLUIR'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
              object cxgrdbclmnAcessoDBTableView2ACESSO_ALTERAR: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_ALTERAR'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
            end
            object GridAcessoLevel: TcxGridLevel
              GridView = GridAcessoDBTableView
            end
          end
        end
      end
      object tsAcessos: TcxTabSheet
        Caption = 'Logins no Sistema'
        ImageIndex = 2
        object pnlLogins: TPanel
          Left = 0
          Top = 0
          Width = 880
          Height = 409
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlLogins'
          ShowCaption = False
          TabOrder = 0
          object cxgrdLogins: TcxGrid
            Left = 2
            Top = 2
            Width = 876
            Height = 375
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxGridDBTableView1: TcxGridDBTableView
              PopupMenu = pmCancelar
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMUsuario.dsLISTA_USU_LOGIN
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Digite aqui para pesquisar'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracDelayed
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
              Styles.Selection = cxstylCorSel
              object cxGridDBTableView1EMP_RAZAO_SOCIAL: TcxGridDBColumn
                DataBinding.FieldName = 'EMP_RAZAO_SOCIAL'
                Visible = False
                GroupIndex = 0
                Width = 249
              end
              object cxGridDBTableView1USUL_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'USUL_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'ATIVO'
                    ImageIndex = 0
                    Value = 'A'
                  end
                  item
                    Description = 'FINALIZADO'
                    ImageIndex = 1
                    Value = 'F'
                  end
                  item
                    Description = 'CANCELADO'
                    ImageIndex = 2
                    Value = 'C'
                  end>
                Properties.ShowDescriptions = False
                Width = 36
              end
              object cxGridDBTableView1USUL_ID: TcxGridDBColumn
                DataBinding.FieldName = 'USUL_ID'
                Width = 84
              end
              object cxGridDBTableView1USUL_DT_LOGIN: TcxGridDBColumn
                DataBinding.FieldName = 'USUL_DT_LOGIN'
                Width = 120
              end
              object cxGridDBTableView1USUL_DT_SAIDA: TcxGridDBColumn
                DataBinding.FieldName = 'USUL_DT_SAIDA'
                Width = 120
              end
              object cxGridDBTableView1USUL_NOME_PC: TcxGridDBColumn
                DataBinding.FieldName = 'USUL_NOME_PC'
                Width = 180
              end
              object cxGridDBTableView1USUL_SERIE_HD: TcxGridDBColumn
                DataBinding.FieldName = 'USUL_SERIE_HD'
                Width = 97
              end
              object cxGridDBTableView1USUL_IP: TcxGridDBColumn
                DataBinding.FieldName = 'USUL_IP'
                Width = 104
              end
            end
            object cxGridDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DetailKeyFieldNames = 'ACESSO_USU'
              DataController.MasterKeyFieldNames = 'USU_ID'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsView.NoDataToDisplayInfoText = 'N'#225'o h'#225' registros a serem mostrados'
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object cxGridDBColumn8: TcxGridDBColumn
                DataBinding.FieldName = 'FLkpEmpresa'
                DataBinding.IsNullValueType = True
                Visible = False
                GroupIndex = 0
              end
              object cxGridDBColumn9: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_FORM'
                DataBinding.IsNullValueType = True
              end
              object cxGridDBColumn10: TcxGridDBColumn
                DataBinding.FieldName = 'FLkpForm'
                DataBinding.IsNullValueType = True
              end
              object cxGridDBColumn11: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_INCLUIR'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
              object cxGridDBColumn12: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_EXCLUIR'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCheckBoxProperties'
              end
              object cxGridDBColumn13: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_ALTERAR'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCheckBoxProperties'
              end
            end
            object cxGridDBTableView3: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DetailKeyFieldNames = 'ACE_USU'
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.KeyFieldNames = 'ACE_EMPRESA'
              DataController.MasterKeyFieldNames = 'USU_ID'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              FilterRow.ApplyChanges = fracDelayed
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object cxGridDBColumn14: TcxGridDBColumn
                DataBinding.FieldName = 'FLkpEmpresa'
                DataBinding.IsNullValueType = True
                Visible = False
                GroupIndex = 0
              end
              object cxGridDBColumn15: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_FORM'
                DataBinding.IsNullValueType = True
              end
              object cxGridDBColumn16: TcxGridDBColumn
                DataBinding.FieldName = 'FLkpForm'
                DataBinding.IsNullValueType = True
              end
              object cxGridDBColumn17: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_INCLUIR'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
              object cxGridDBColumn18: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_EXCLUIR'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
              object cxGridDBColumn19: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_ALTERAR'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
          object pnlLegenda: TPanel
            Left = 2
            Top = 377
            Width = 876
            Height = 30
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object actntlbracttb1: TActionToolBar
              Left = 2
              Top = 2
              Width = 872
              Height = 26
              ActionManager = actnmngrLegenda
              Align = alClient
              Caption = 'actntlbracttb1'
              Color = clMenuBar
              ColorMap.DisabledFontColor = 10461087
              ColorMap.HighlightColor = clWhite
              ColorMap.BtnSelectedFont = clBlack
              ColorMap.UnusedColor = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              Spacing = 0
              ExplicitLeft = 5
              ExplicitWidth = 866
              ExplicitHeight = 23
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 696
    Top = 376
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 680
    Top = 448
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 712
    Top = 400
    PixelsPerInch = 96
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 704
    Top = 312
  end
  object pmCancelar: TPopupMenu
    Left = 696
    Top = 552
    object Cancelar1: TMenuItem
      Caption = 'Cancelar'
      OnClick = Cancelar1Click
    end
    object Sair1: TMenuItem
      Caption = 'Sair'
    end
  end
  object actnmngrLegenda: TActionManager
    ActionBars = <
      item
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = actAtivo
                Caption = '&Ativo'
                ImageIndex = 1
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = actAtivo
                Caption = '&Ativo'
                ImageIndex = 1
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Cancelado'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Cancelado'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Cancelado'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Cancelado'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Cancelado'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Cancelado'
            ImageIndex = 31
          end
          item
            Action = actFinalizado
            Caption = '&Finalizado'
            ImageIndex = 45
          end>
        ActionBar = actntlbracttb1
      end>
    Images = DMBase.ilImagens
    Left = 696
    Top = 552
    StyleName = 'Platform Default'
    object actAtivo: TAction
      Category = 'Legenda'
      Caption = 'Ativo'
      ImageIndex = 30
      OnExecute = actAtivoExecute
    end
    object actInativo: TAction
      Category = 'Legenda'
      Caption = 'Cancelado'
      ImageIndex = 31
      OnExecute = actInativoExecute
    end
    object actFinalizado: TAction
      Category = 'Legenda'
      Caption = 'Finalizado'
      ImageIndex = 45
      OnExecute = actFinalizadoExecute
    end
  end
end
