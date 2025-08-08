inherited FrmManUsuario: TFrmManUsuario
  Caption = 'Manuten'#231#227'o de Usu'#225'rio'
  ClientHeight = 607
  ClientWidth = 806
  ExplicitWidth = 818
  ExplicitHeight = 645
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 547
    Width = 806
    ExplicitTop = 503
    ExplicitWidth = 802
    inherited btnCancelar: TcxButton
      Left = 501
      LookAndFeel.SkinName = ''
      ExplicitLeft = 497
    end
    inherited btnConfirmar: TcxButton
      Left = 602
      LookAndFeel.SkinName = ''
      ExplicitLeft = 598
      ExplicitTop = 2
    end
    inherited btnFechar: TcxButton
      Left = 703
      LookAndFeel.SkinName = ''
      ExplicitLeft = 699
    end
  end
  inherited pnlDados: TPanel
    Width = 806
    Height = 547
    ExplicitWidth = 802
    ExplicitHeight = 503
    inherited pgcManutencao: TPageControl
      Width = 802
      Height = 543
      ActivePage = tsEmail
      ParentFont = False
      ExplicitWidth = 802
      ExplicitHeight = 543
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 794
        ExplicitHeight = 515
        inherited pnlDadosPrincipais: TPanel
          Width = 794
          Height = 515
          ExplicitWidth = 794
          ExplicitHeight = 472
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
            Top = 102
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
            Left = 17
            Top = 144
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
            Top = 186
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
            Left = 536
            Top = 60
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
          object lbl3: TLabel
            Left = 20
            Top = 464
            Width = 510
            Height = 56
            Alignment = taCenter
            AutoSize = False
            Caption = 
              'Para as altera'#231#245'es surtirem efeito sem fazer LOGOFF, basta ir no' +
              ' cadastro de empresar, apertar [F3] e logo em seguida [F12].'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            WordWrap = True
          end
          object Label6: TLabel
            Left = 359
            Top = 60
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
          object Label9: TLabel
            Left = 17
            Top = 229
            Width = 54
            Height = 13
            Caption = 'Impressora'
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
            Width = 336
          end
          object dbedtUSU_LOGIN: TcxDBTextEdit
            Left = 17
            Top = 118
            DataBinding.DataField = 'USU_LOGIN'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 9
            Width = 192
          end
          object dbedtUSU_SENHA: TcxDBTextEdit
            Left = 17
            Top = 160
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
            Width = 192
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
            Top = 202
            DataBinding.DataField = 'USU_PERFIL'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'UPL_ID'
            Properties.ListColumns = <
              item
                FieldName = 'UPL_DESCRICAO'
              end>
            Properties.ListOptions.ShowHeader = False
            TabOrder = 11
            Width = 513
          end
          object grpOpcoes: TGroupBox
            AlignWithMargins = True
            Left = 17
            Top = 288
            Width = 254
            Height = 170
            Caption = '| Op'#231#245'es |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 14
            object chckUSU_FINALIZAR_ORCAMENTO: TcxDBCheckBox
              Left = 3
              Top = 25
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
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 0
            end
            object chckUSU_VER_CUSTO: TcxDBCheckBox
              Left = 3
              Top = 71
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
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 2
            end
            object chckUSU_FILTRAR_FINANCEIRO: TcxDBCheckBox
              Left = 3
              Top = 94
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
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 3
            end
            object chckUSU_FILTRAR_ORCAMENTO: TcxDBCheckBox
              Left = 3
              Top = 117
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
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 4
            end
            object cxDBCheckBox7: TcxDBCheckBox
              Left = 3
              Top = 140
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
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 5
              Visible = False
            end
            object chckUSU_VER_CUSTO_PRE_VENDA: TcxDBCheckBox
              Left = 3
              Top = 48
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
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 1
            end
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 277
            Top = 288
            Width = 253
            Height = 170
            Caption = '| Visualizar Produtos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 15
            object dbchkUSU_PROD_ACABADO: TcxDBCheckBox
              Left = 2
              Top = 25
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
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 0
            end
            object dbchkUSU_MAT_PRIMA: TcxDBCheckBox
              Left = 2
              Top = 48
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
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 1
            end
            object cxDBCheckBox3: TcxDBCheckBox
              Left = 2
              Top = 71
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
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 2
            end
            object dbchkUSU_USO_CONSUMO: TcxDBCheckBox
              Left = 2
              Top = 94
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
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 3
            end
            object cxDBCheckBox1: TcxDBCheckBox
              Left = 2
              Top = 117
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
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 4
            end
            object cxDBCheckBox2: TcxDBCheckBox
              Left = 2
              Top = 140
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
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 5
            end
          end
          object chckUSU_PRIVILEGIO_ADMINISTRADOR: TcxDBCheckBox
            Left = 215
            Top = 35
            Caption = 'Conceder privil'#233'gios de Administrador'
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
            Left = 429
            Top = 35
            Caption = 'Trabalhar simulando Tablet'
            DataBinding.DataField = 'USU_SIMULAR_TABLET'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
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
            Left = 536
            Top = 76
            Width = 61
            Height = 21
            DataField = 'USU_VENDEDOR'
            DataSource = DMUsuario.dsTB_USUARIO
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
            TabOrder = 7
            Visible = False
            OnButtonClick = dbedtUSU_VENDEDORButtonClick
            OnExit = dbedtUSU_VENDEDORExit
            OnKeyDown = dbedtUSU_VENDEDORKeyDown
          end
          object edtVendedor: TcxTextEdit
            Left = 599
            Top = 76
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 8
            Visible = False
            Width = 108
          end
          object dbedtUSU_SETOR_MOV: TJvDBComboEdit
            Left = 359
            Top = 76
            Width = 61
            Height = 21
            DataField = 'USU_SETOR_MOV'
            DataSource = DMUsuario.dsTB_USUARIO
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
            OnButtonClick = dbedtUSU_SETOR_MOVButtonClick
            OnExit = dbedtUSU_SETOR_MOVExit
          end
          object edtNomeSetor: TcxTextEdit
            Left = 422
            Top = 76
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 6
            Width = 108
          end
          object dbcbbUSU_STATUS: TJvDBComboBox
            Left = 87
            Top = 35
            Width = 122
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
          object dbedtUSU_IMPRESSORA: TJvDBComboEdit
            Left = 17
            Top = 245
            Width = 82
            Height = 21
            DataField = 'USU_IMPRESSORA'
            DataSource = DMUsuario.dsTB_USUARIO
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
            TabOrder = 12
          end
          object dbcbbUSU_IMPRESSORA: TcxDBLookupComboBox
            Left = 105
            Top = 244
            DataBinding.DataField = 'USU_IMPRESSORA'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.DropDownSizeable = True
            Properties.GridMode = True
            Properties.ImmediatePost = True
            Properties.KeyFieldNames = 'IMP_ID'
            Properties.ListColumns = <
              item
                FieldName = 'IMP_DESCRICAO'
              end>
            TabOrder = 13
            Width = 425
          end
        end
      end
      object tsPermissoes: TTabSheet
        Caption = 'Permiss'#245'es'
        ImageIndex = 1
        object pnlControlePermissoes: TPanel
          Left = 0
          Top = 478
          Width = 794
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
          ExplicitTop = 435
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
            TabOrder = 2
            OnClick = btnExcluirClick
          end
        end
        object pnlPermissoes: TPanel
          Left = 0
          Top = 0
          Width = 794
          Height = 478
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlPermissoes'
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          ExplicitHeight = 435
          object cxgrdPermissoes: TcxGrid
            Left = 2
            Top = 2
            Width = 790
            Height = 474
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            ExplicitHeight = 431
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
                Width = 386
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
                Visible = False
                GroupIndex = 0
              end
              object cxgrdbclmnAcessoDBTableView1ACESSO_FORM: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_FORM'
              end
              object cxgrdbclmnAcessoDBTableView1FLkpForm: TcxGridDBColumn
                DataBinding.FieldName = 'FLkpForm'
              end
              object cxgrdbclmnAcessoDBTableView1ACESSO_INCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_INCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
              object cxgrdbclmnAcessoDBTableView1ACESSO_EXCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_EXCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
              end
              object cxgrdbclmnAcessoDBTableView1ACESSO_ALTERAR: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_ALTERAR'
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
                Visible = False
                GroupIndex = 0
              end
              object cxgrdbclmnAcessoDBTableView2ACESSO_FORM: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_FORM'
              end
              object cxgrdbclmnAcessoDBTableView2FLkpForm: TcxGridDBColumn
                DataBinding.FieldName = 'FLkpForm'
              end
              object cxgrdbclmnAcessoDBTableView2ACESSO_INCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_INCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
              object cxgrdbclmnAcessoDBTableView2ACESSO_EXCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_EXCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
              object cxgrdbclmnAcessoDBTableView2ACESSO_ALTERAR: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_ALTERAR'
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
      object tsAcessos: TTabSheet
        Caption = 'Logins no Sistema'
        ImageIndex = 2
        object pnlLogins: TPanel
          Left = 0
          Top = 0
          Width = 794
          Height = 515
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlLogins'
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          ExplicitHeight = 472
          object cxgrdLogins: TcxGrid
            Left = 2
            Top = 2
            Width = 790
            Height = 455
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            ExplicitHeight = 412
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
                Visible = False
                GroupIndex = 0
              end
              object cxGridDBColumn9: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_FORM'
              end
              object cxGridDBColumn10: TcxGridDBColumn
                DataBinding.FieldName = 'FLkpForm'
              end
              object cxGridDBColumn11: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_INCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
              object cxGridDBColumn12: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_EXCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
              end
              object cxGridDBColumn13: TcxGridDBColumn
                DataBinding.FieldName = 'ACESSO_ALTERAR'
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
                Visible = False
                GroupIndex = 0
              end
              object cxGridDBColumn15: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_FORM'
              end
              object cxGridDBColumn16: TcxGridDBColumn
                DataBinding.FieldName = 'FLkpForm'
              end
              object cxGridDBColumn17: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_INCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
              object cxGridDBColumn18: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_EXCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 'V'
                Properties.ValueUnchecked = 'F'
              end
              object cxGridDBColumn19: TcxGridDBColumn
                DataBinding.FieldName = 'ACE_ALTERAR'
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
            Top = 457
            Width = 790
            Height = 56
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 1
            ExplicitTop = 414
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 780
              Height = 49
              Align = alClient
              Caption = '| Legenda |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl1: TLabel
                Left = 362
                Top = 32
                Width = 61
                Height = 13
                Caption = 'FINALIZADO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lblAberto: TLabel
                Left = 305
                Top = 32
                Width = 31
                Height = 13
                Caption = 'ATIVO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object img4: TImage
                Left = 312
                Top = 12
                Width = 18
                Height = 18
                Center = True
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
                  0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
                  91494441546843CDDA09588FE9FA077095286B732C236B0989C9321185B1946D
                  2CA71963CB6499610A59B294A4929CB2A610598A9A21AA115AFC434914095151
                  4A44A5B4EFFBF13DF7F3FCDEDF12329899F33FF7757DAEDFF63ECF7BDFF77BBF
                  BFBAA4D9DF1947D04C81115EFEEF0625A9480C890B0924B12493D40BD873F61E
                  FB8C1DC38E551496FFFF84C79B66F26416F1252594103E115BE34B66117961DB
                  FF4E1CAC919F72B0563E9E40CCBD4E4EAA5E0E876435C8E130D70C87FF2DE5C1
                  BCE1E2C91461FBBF2FF6952B0C22E1AEE50A70AD68CCAD521E07AA14E153AD85
                  73B586B8583B0DA1B5B311543B037EB57AF8AD560B9E35AA54AC020ED4D0B184
                  1A216980D08470324838DD5F1BBB0B9BCFD95DD4BC92600F532CE252A204BF8A
                  4988ABDD838CFA30BC6CB886E70DA148AD0FC0A3BA9388AF3BC0DDA975464CAD
                  2D226A57E25CF5141CABEC09B78AE6EF3481549239C269FF7C38E72ACA1107F2
                  C6F9B522760876E52B23B86C095ED44522B7FE1EF7BAE10132EB6F20BBFE1615
                  7305697517F1B8F6341ED41EC5DD9A7DB85DED84A8AACD08AF5A8DE00A630494
                  4FC1A1D2AED85BA2C89BB1B74441EC0D717029559013D2F8BC70CC6C294F4E6D
                  CF6C89ED992DB03D4BC4336F04526B8250509F2C51D8F004450D4F91579F8857
                  F571BCB0A7B5979052F33B12AABD71AFEA30622BF7E166A523AE555823B46C19
                  2E941AE34CE91478160D854BBE0A76E6376F645741F353E4F36F70FB674A8E04
                  5BC59E2BC13F6F019E5547E055ED7DE4D7A5A0AC218BBC42F9BF7350DCF00CF9
                  F58F9153178F97B5D17856138E27D54148AA3A8B07952770B7E2306E95EF4154
                  9923C24A2C1052FC0BFC8B7EC06F0513712C4F07FB723BC3E995A2540EE728A4
                  F3696193A23CD7E689F21B822DC436B51542F2D6E359D57564D788922FA5E465
                  A3A2E1354AEA5FA0A02E15B9B589C8AAB9838CEA28A4558521B9F23C122A7C11
                  5F7E12D1A52E882CD98E4B8516B858688AB37973E09D3B09477286C125AB17B6
                  BD68C939BEE4DE90B9425A1F175689AD86902AABA45660369133598BF1A0D40F
                  8FCB83915E4945545311B5A9D4FD5C9453E24C31255F58978E1C4A3EBB86AE42
                  F56D3A36124F2A2F21A93C100FCBCEE06EE949DC2876C1B5422784E4AF47C0EB
                  25F0CB5D08EF573371346B145C5F0C84F3F32EB07BAA04FB74892A9A8421427A
                  7F1CEBEFB78EDA70BF3536C48BB8A719E2768117E28BFDF0A834044FCBAF23AB
                  2A9E1750509B8EC2DAE728AE7B8192BA2CFEFA754D32726A1291597D0FCF2B63
                  90561181E4F25024955DA0269CC5AD220F84E73B232CCF0EE77356E14CF6229C
                  783913873246636FFA40EC7AAA09FB275F80A640EA89729490DE87634D6CDB99
                  6B63DB82BBD316B6F1BD71F5D55EC4E479E17EA11F924A429056761DE9E5D1C8
                  A94A426E7532F26A52B9829A74FE3ABF268D8A48C1ABAA04BCACBC8B6715D148
                  2D8F404A5918924A2F22AEC81BD7F3DD7029C71EE7B25623206B257C3216E0E8
                  F3A9704D1B09E7144D3826ABC33AA90D6812444493305348F3FDB1F2463B8595
                  37DB3D32BFD90E5C743B9C7E6A8EF06C372EFA35DD8805FE482CA2AB50168DE7
                  E5B17851710F99950F902D2EA63A8D1E53E8358D5165027D4EDF4824BD9CAE04
                  159E507C11F78BFC11937F1C577276E162A635FC32CCE19DFE230EA77E0B9764
                  3D6C4FEC0F87040DD83CEC029A06C84CC323D2F42F87A611ED8D4DAFB58799C0
                  E6B6367E4FDF82A00C275CC9DC8F1B3927B8B83C7F3C2ABA8CE4E208A496DCC0
                  D352FADE2F8FC3CB0A2AA432095995740353F2395529FC9115C98A4D2BBB89C4
                  E250DC2B08C0CDD79E08CBDA8DF32F6CE0FBCC1C5EA926704F9E865D49A3E010
                  3F00B6F7FBC0E6BE1AD6DD51914C8305D7C65848F7DDF8394C25F0E7CB2A582A
                  D8113719FEA9B6B890EEC485BDD88FA8EC93DCBD3C9AE7FC502416522145D790
                  5A7C13E9A5B1C828BB8FE7657455CA13F0ACF40ED24AA291527C9D0ABE82D8D7
                  6710997D1461992EB898E148CDD90CBFA71BE093BA1C1E8FE6C32D713A76C48F
                  866DDC4058C7F68555AC3AD6DF52954CC32A914021DDC6F16360076593F31D2A
                  4D2E7400B3F0E23FB028B8039C62A6E1CC633B9C7BE28CC054675C7A76005732
                  8EE0F62B7FC4E55E407C1E15917F15C985D791567C0B29453710F73A1031AF7C
                  119BE38F84FCCB4828B88C44C25E476679E252C63E9C7BBA15A752D6E1F8A3A5
                  F0485C884309C638F0701676DE9B08BBDB3A587F431D16377A607554172C8F54
                  8159647B7AE42A89B290B634E6F9759C4930CFBF23E68B0588D8841BE054823D
                  021EEFE042520F222CFD28C29F7B23EA852F62327F474C560002929D70F2E106
                  9C7DBC0D4169AE08CFF0E2EFDFCA1661AF83D35DE19FE2009FA4F538F260195C
                  EFCE8573EC54D8458F82659436365C1F807591FDB0E65A6FAC8AE88915E1AA58
                  76E50B2CBDA2428F12EFDECC3F9CEA7484E087D39D305BCC57640EB108D187CF
                  037BFC4AFC127722F0F13E043F3984B0344FFEDEDEE8853870DB149EF736C237
                  D11117525C7125DDEB1D179FB8E24C9223BCE237C2FD8E2976C7CCC7B6EBD3B0
                  297C0CD6840DC2B260752CBCD009BF84A8E39750752C0DE98EC5411DB128884D
                  84C8E2E07F1C11D29686D1C9CE57098CBC3BE33B311F91EF0566813A70BFB506
                  DEF7B6C2F7A133FC13F7E05FD78C617379069C228DE11A6D8A637736E2D40347
                  2EF0919BC863379C179C7EE8C81DBFBB11FB6F9962C70D63D8874FC7C6FFFB06
                  E6C183F153A03AF8249005015F92CE1C9B0463A9AB42DAD29871ECCB4704338E
                  8BCC643CDFE2F5254C4E0F805BD42A78DCB6C286A0C9587D7E1C3685CE80F5A5
                  1970BC6A0C972833FACC12BFDEDFDEC86F62F1DB7124D612FB6E9AC12942543C
                  63113C1666E78760A15F6FF049206C0AE6F876964C039B04C163216D694C3DA4
                  5A4C30F5B02A661CE941BAE35B0F556E1AD705D38E88CC39D107F37DB430E764
                  5F2C39AD03F380F1B00A9A0187B005DC9E6BCB7128DA923BCCC434B63772391C
                  AF2CE058F1AC094BFDBE86F1690DF029104826419806F1249062216D514C74EB
                  DA8A80DBDF15461EFDF0CBA9F1303EA183A9EE3D30F940579183225318F7AE98
                  754C13263EC361766602969F1D8F0D81FF847D8809EC434DB0EBEA0AA9F015D8
                  CD2DE7B65EFA91B3BC309317CFB046CCF5EE033E05621F9E865642FACD9A8DDF
                  D3AD0D01B7B71BA6EEEF83653E13B1ECD78930FD6D32E61D1B8E49AEBD60B0AF
                  1B67C8B88AFCF3707F187BEA52C113380B7F2358041861CB4513A92013D88A05
                  9B60DDEF469C99EF045E3C6B026B069F0019DFD23448C84E82681ADA08E98B62
                  8C73F73282313BBA63C26E75981C1B0793E3E3B0E4C42498FA4CC332EFA9F8FE
                  900EC6EEEA8E71CC6EA969FBB530F7A82E7E3A69C0AD3E63D4D85923AC11F313
                  59FAAB0135C88017CF9AC09A219902C1249A0609F114889409694B437F5B8F14
                  027DC71E18B5BD27E6BA8F81B1078D1159746C1237DD752846FFAB8788536353
                  5CB4F083BB2EB7C8D3108B6579196289D80991D91EBA984358F1E24648A64030
                  81A641C285AEBE548A90B634746D7B4510E8DAF5C208327D8F2E66B97DC3CD3B
                  68803907C641CFA117466EED093DC6A13156FCC49D03B8EFF68F90F89E39D0D8
                  2C3279CF004EB6097C02647C43D320B1B33BC64A4508694BE3EB4D6A5E045F5B
                  AB41878C75D0C6F45DA338A3BD6331C9691886D9A871C3992D8DF1E205139CBE
                  82812C67B18130D821F2BE46F0099045D3C027824F45235E42DAD218B45E7D36
                  C1A00DEA184C74ADFBC3C051979BEA341A2336F7C7104B756E2863D5182F5E4C
                  6882D848BB7ED013B397D267B64A8D72E8DBA8116C1224ECE9EA733D99D942DA
                  D218B0BA775B5233604D6F0C14E86F1E8A71762330CE7604B42D34F095456F4E
                  9B59D7182F5E4C6802336C932686596B6294ADB6889DD4E8B78CD8D28F133742
                  B6093A9BE9EA8BD490B642DA8D437385462881E64A0DF42783D66841CF6A1874
                  2D87A2BF39BD47B49855EFA2E2A5A8F8A1EBFB73BA5683A0BB6910BED9325CC4
                  566A2C6327A567A3CDE9586972E226701BE9EA8B840AE9BE1B9A2BFAFC4420D6
                  7F655FE8AC1B82C16BBF92BCD7342A5CA0BD5A0BDA54BCCEFAC1D0DFA4CB8DB3
                  1D2D315ECCAEB1D19B8773C32D0761C83A5103C4D330702D5D7D919F8574DF0D
                  4AA40549974D6C80B926BE5AA52579FD47B4570FE058E17A562330D6660C37D1
                  DEE00F8DB519CDE959E9D2FAC1BC090C9B06CE5C239DB410D27D7F5012F3DF4E
                  8A5D89B7DF6BCA87929FBEFDDB26498B10AD61EBD93E6F356FBE9066D34107C9
                  91BB328B3E5A53C98B93FC7E875193640B912D42A60096D3C7FD5B291DA84FEA
                  84851FE57DA3F376F2F3F7CE6DD2FB8A18B17198787F968BBE90DEC7052D3013
                  167F94F7252F2E409CFC22379326C916C1D619DA4DA0F91F28DEDF4C48EBD382
                  16BA8B13FC234D75FFEDE497B9FFFC8EF715316CFD50F1DEEE423A9F1EB45891
                  84091B7DD0C714C092353FB2FC1DE222C4058CB1D617EFCBCEFDE7FE18C83620
                  1EC2864DFA94022CBCD64AC816306FCF1C8CDA3452BC273BE75FF7974CDA6C05
                  79EF8DFDA9C96FF2B1941017B178FF428CB41CCEF663E758219CF6AF898E1D3B
                  CA2B2B2BB7D058A466D86FB946826CF262ECEBEE73AEC0720F534C7198C87F60
                  B2BD3516AA192A2929B568D5AAD59FFF03B99A9A9A7CF3E6CD95E829FBE5E90B
                  D24941495E556D7ECFB5FDCC34B2DF57C4F00D5FE39BCDA33F58C04A62B26F01
                  4F9C7DD3B0BDD89E6C6F760EE15C6DE5E5E5953A77EEFCF9855017D88FEDD644
                  8574245D4877A2D6B2438B816A737B6CEBB3B4771C25DF205B8896793F0C59AB
                  0DDD0D3AFC86645F898676E37961FA7485D8C8B1356C2DDB83EDC5F614F666E7
                  60E762E76C2D2727D7921E3F2FFAF4E923D7A2450BB681E40A104911448368B6
                  516FADD7E3BB6ED61A8BD52EF55DDA3BB19FA9462E8D83A428F69CBDC73E63C7
                  B063D91AB656D8433679C91550505050525555FDF3A3D4A54B17F9D6AD5B2BD2
                  38295347C4C5B02E7D49D865EF467A1296486FA221AF28D7A7FDC076BA0C7BCE
                  DE133E63C7B063D91AB696EDC1F6627BB6A3A45BB17B404545E5EFFBEF079D3A
                  7592A39B5A4191828A6A492755A6796D4DDA90B65464FB26B0CFD831EC58655A
                  D792ED41CD694EFEBBFF5FE27F239A35FB0F46367911F3CB50AC000000004945
                  4E44AE426082}
                Proportional = True
                Stretch = True
              end
              object img5: TImage
                Left = 384
                Top = 12
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
                  0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
                  69494441546843D5DA09589565DA07F007148F2BC7298D3ADAC95CC22F3CA665
                  4E8E68595A2A8EE3E4652A8ECE94D6407D5A4D6964A4B9418AA622E22E2A8880
                  E08228A08880B2AFCA8E22FB228BAC0750ACFFDCCFBB1C5E495472E6FB66EEEB
                  FA5DE770CEFB3ECF7DDFCF7D8E5C17B27F7924C0840C2463C92C097FCE5F3391
                  AEFA0F8AF85F54642A25B78BE4937B041DE0EFF16BF8B5FC1E95B4CAFF435CB9
                  A36391773C491D018BBADB26BAB54D0C770F2C56F633589C411D15EF4974D2AA
                  FF0711DAA8256E2C547F8F5DD2C320ACA94D38D72C8A905C6E6973454685F3E2
                  23EFDC236E54BC56DAE5DF1081355DC81A1654D3CC826A21086EA30AA9874554
                  23A626E9B138A3054BB3448BD29B6195D28CF1894D7839A60903239BA08EA082
                  431B45F737A199AC215DA45DFF4571BA524DCE12307FAE4A74A60A2F87D5E2CB
                  743D7CCBEE22A8F22E8ED3E3E1E23BD859D0824DB9E4660B5666376359661316
                  A7356176B21ED3121B31E24A3D9EBB547F5F13D8F93AD95976A14E2DEDFE84E1
                  533A941D2FCD2060C7CBC07C45C382AAB0FD4613C229692EB2BA1521157705E7
                  CAEFE058710BF6E737C339B719EBB2F5B0CBD063696A23162535605E6203A6C7
                  D6E3DD183AB5703ABDB3D5423358003DCACE5667B0B3B7874A59FCC6F0281846
                  2AD9D142C8BA7A156159622DAED6DCC5B5DA56417A5D2BB2EA5B91709B8AA9B8
                  830B54805F7133DCA9803DB94DD89CDD88B5190DB04BADC7A749F5589258870F
                  626B313BA616932FD7E0B5D0DBE817500176E2569B935C4525192665D3C93898
                  AB261904CCEDA6E029CF026C4EAB4378790BAE5101F98DF750A8BF876292C30B
                  A8BE83485E40593302A8009F82261CBEA9874B76039C321BB036AD1ECB936BB1
                  24F6363E22B32F5763D6E52A4C0AADC4E8A05B78F654198CBD4BC0BC8AC1BC39
                  7AEE5D92C17C4A3A394EBBB2BAB0DD59E7D8EE6C08F664E3A94337B03F8B922F
                  6BC2B5DB7790DFD00A659436DD432E159146A71057D982A85B2D385FD204FF42
                  3DBCF31A71E07A037666D6630B356079C26D7C11578D8F22AB303BAC02B32E55
                  6052703946079462A06F31BAB81780B9E713FE483C0ACE914E7CB0B7A7AD67CE
                  6990F5DE9D89D5B115F0CCA9C399BC068497E871ADBA0585544471632B4AF5AD
                  C8ADBB8B343A81B85BCD882A6F46586913828BF4389DDF00CF1BF570CBAEC3AE
                  8C5A6CBE5A03FB842A2C8BAAC46791155818760B33CF9761624009469E2882D6
                  2B1FFD3DF260C44FFE80843F3F98BB5ECAEE11E1943C88B4B0CDC9609B53048B
                  838BE0925C05CFAC1A9CB9598FF0E246A45301597412393577905BCB5101552D
                  48AA68463C15114D271556AC477061234ED23D5ED7EB7038AB16BBD36AF06362
                  1556C654E0B388722C0C2985F585124C0F28C2F81305B0F0CA83E6F075F43D98
                  039A04D16E2EBB8526619094E54362439C07DB100FE6201A7738138ED1657049
                  A41348BF8D33376A491D22A988D8523D12CAF548A968425A6533926E3521951E
                  53A888687A8F0B2F6A44505E3DFC73EBE07B9D0AB85A0D97942A38C455C0EE72
                  396C43A980A0224C3F958FF13E3761E17E1D9A7D5930DB97891E3B3340D36098
                  04B623DD43CAB2835815359AAD8EFA99AD8E06FB211ABD1CE2B0E24201568616
                  C1F14A295CE2CAE199568533393508A24242F2E83351508FC8A206C495342289
                  8A89E789D3732E96468D0B2F6C40487E3DCE5111EEE9540035C3819A62175602
                  DBF385B03E9387E9BE3730FE680E2C0E6642E39A0A33F2D48E54180953204DC3
                  96949FC96829DB07845DB82FFB360282951118EB9A029B5337B0F27C3E1CC3A9
                  88F062B8C494C1F35A258EA755E374E66D9CA3622EE4D6222CBF0E5194681875
                  3B8C0A8BA6A2628BC5C27881BCD0933482EED7AAE0125F0E87C852D85D2C826D
                  603EAC4FE662BA570EC6D3695BEC4985667B0ACCB625A3DFD664F4D898689806
                  E698C0F94AD9B68BAF2EF6207AF6F545B0AF430593F752017ED982958137E178
                  A940B037B60C8713CB712CA5027E699508C8ACC6F9EB3508BB498590E8C27AC4
                  90B09BBC28FACC50412154A4776A25F652F25B28F91F2E156245703E969ECDC3
                  126AD25C9F1C4C75CFC01BFB5261EE4C0538C5A3DFC604A81DE361B426469808
                  C61FD7C4E8490F296B452C0D9E49C09671E7C13E3F0FE32F2E60A2733C6C7C32
                  052BCFD26910C7907CFC1456889D91C5D81F5B0AF78432F85CAD807F7A150EC5
                  97614764119CC20BE11A5582A349E5389ACCDD127EE60DB00BCC85EDC91C581F
                  CB84955B2ADEDC938271AE4918E3920CF32DF1305B1F8D7EEBA3D0778DC8E4FB
                  CB3411E43B839952D68AF87BC0010266735664CB9D138CDD14059B6369241D2B
                  FD73046B036F60D3853C388715600F25BC8312FEDC2F0BB6DE19B0A3F71DE93D
                  D72B45BFE2189207BB80EBB0F5CD84B57B1AACF6A7C0724702744E31D0AE8B44
                  FFD597D16F5584A0EFF711E8F35D0454766160CB692A965F921D90B256C487A7
                  4A09D847DC69B0C50A4BFCA15B1D8605FB9260E3714DF0A5371573320BABFDB3
                  F1E1A114CCD8190FEB03C9B0F54C851DBDCE3906E5C231F87E76A7B261773A1B
                  B65EE9B076BB0AAB5D89B0DC1A0B9D4324B4ABC2A15E7111463401BDBE0EA1E7
                  A1E84389F7E0634D13C1682224A552D6522CF0ED4120F80BE707B65061D109C1
                  0BFF08C2FC5DF158B03B011F1F4C86CD61EADE860891C365586D8B81F59E04D8
                  BA5F859D2F9D04E727CB34B03D7A0DD6FB1261E51C07CB4D9102DD9A7068BFBD
                  08F51734C2C22404A0CBA7E7D0FBF360F4FC3C08469F0682D1CF6D02159F8339
                  C70613083EF012CDE5BC45F3643E30B3F187D5A6CB98E21001CD6701D02E3D0B
                  DD37E761B9360C564E91026BD738D8BAD1697087642906D6BBE361F553148916
                  8AD7D95F84F6AB60A83FA5B1E553A09804E3C5FE30F9E40C8C680AF824280C96
                  B2A7F893BB258160963B545488D1FB47C1FEEC21E2CF65B38FA2CF5F8E434505
                  A9171D87D6E63474FF3807DD5781B0FC3E04568EE1B0FA3102D6CED10A74323B
                  DAF00670963F840AC573BC11EA8F695CDB4F0231A2D3E7E44990584AD9534C3B
                  38874030DD0DCFCC3F06F34F4EA0BFB5178C661C069B714842CFFF283B0236F3
                  08D4F3BCA05DEC07DDB233024BBB60587E1B0CAB759744EB251BE8842496DFD1
                  8911DD97543815CF9BC09B61980261121E300D864910A6618E943DC53B7BE712
                  0826EFC5D3EFBB63F847C761B1C417E61FFAA0FF1C0F18BD7700ECDDFD60EF71
                  F49C9B2A52CF768776910F74B6270596CBCFB543A7B342E19B40E8FE97BE1808
                  2F9E378137C33005D224B05974FADC8326E1FDA373A5EC2926B84E20104C7485
                  292535D4DA13C3171E83C55FBD61F1371F982FF442DF196E609376933DA2B7DB
                  A8671E8276BEA740F7B12FA153E13E91FCFDC47DB4B49E76218D21152F37C230
                  05C22488D320B0E2E429304CC304297B8ADF6F1F422078C3193DDF72C5D03947
                  04C3E77960F87C91E9143AA1F12E929D60960A54BC7AEA7E8196EED3CEA15351
                  FAC0A3CD5C0FA8671C249498A20986299026814DDE279A22E113D06688943DC5
                  E82D3D0904AF6E41D7D7B7E1C53F1E100C9D7590B8413B836E1AB315EC756E9B
                  68AC82DC00A27E874E4436593245B617EA77158D68D704E524B089BB446F4ADE
                  A2D36FD353CA5E0A8B8D15046C04B7099AB75DA19DB21B2F4EDD8317A7EDC5EF
                  2C77808D74027B85DB2C1AA52037406A027BF527D16B125EBC4C6882D4880E9A
                  C0DEE09C45E338DAFF0F061552D68A18B6FE08017B698340FDDA6668263843FB
                  960BB4935C6032E247B0E18E60FF23A39F5F56E0C5CBA4260874125EBC4C6882
                  D488DFD6842352D68A78E187D9046C10B70626C3D641F3FB9F04666369B1C16B
                  4543B875A2A10ABC7899D40481F906A8741BA11A29DB04D52B0AA39CDA8CA622
                  1EAF09B3A5AC15A1B1EF4D9AD9007BB001DF0B9E1AE100B3511BD1F76507B081
                  ABC09E97AD06D3B6C38B97494DE054E6EB05A694BCC12BB24D301DD54665E128
                  109BA06804358199530EC305CDA4B79475BBD0D8FB13C8BABDB01AFDA8889E43
                  2819C5EB8F444D50BD48C913539EFCF0F5788612165043DA6CC233A3DB9852F2
                  9C8A0A50F102A426305A47204E81BF94ED0342633F8EFCA24CA6D7D0B550F18E
                  2A5E7B147E3D67FAD23A3CA373143C3FC6E991E46BF97DC21A3C69691AD8406E
                  D52F649C946D07A1B1F753266344379BF01151BCF630ED9397931BFA87AD8FA4
                  2CC4500451ACEF2765F990D0D89B9356C54D9DF2B0E4474CDAD1A18E8A50348F
                  E7642E65F988D0D86F956EEA948E9297937C6DAA6B879485C8F7F6A7758CF9F8
                  88EB6F95B27B8CD0D87723E1D28D8F453E6E6501ED931FFFA7BD1D7A5011BDE9
                  F327ADCF73E92665F798A1B1EF476E4A0B3CD28392970B90937F7BCEC10E298B
                  E0F70D7895BEF7C5B5790EFDA4AC3A191A7B1DA993167AA88EBADF3EF9690B8E
                  FC4AFB225EB2DC268F0EDFFB09FF7EA6B11F49F278920FF33805F064FFBCD8F3
                  57E422F875E613B6A12BFFC752DC73A494C51386C6BE3F89E08976A43305CCB3
                  F5365016306CFC56E16B9BD6E37BF597767FB21830608071CF9E3D4D8C7B8F31
                  65CF7DB38B16BE27272DE35F759D49FE6F5FF819F09FF9FBFC1B47589BF6E07B
                  75EFDEBD9BA9A9A9B194C66F0B131393EEF4C07FEFE84BF807C98CF59DF5267B
                  764570FB22F8CCF25F3978228F53C45C1B31717EADB0065F93AFCDF710F7E27B
                  F6363636EE6E66666644CF3B17BD7AF5E27F11E945F89F779E267CE101E40532
                  98FDEEFDF9ECD9AF23D873DFDDF78F1E1F01B910EDEB4E183E71BB50C498A9BB
                  F0EA7BAE183565A7F03AFF3D4BB897AFC1D7E26B8A6BF33DF85E7C4FBE772F23
                  23A3AEF4D8F9A063E4FF15E0FE131037E07F90E61B0E63AA2163D8D30B9733B3
                  2F0329A10665310FC4AFE1D7F27BF8BD7C0D712DBEA69CBCE104BA74E9D29DC6
                  B8F32720C7A041838CF867808F131DA75C0CEF0EFF903D4B34E479C2BB3788F5
                  D08D666AAB69ECE9057F65FD3F5E21E0CFF96BFC3D7E8D782DBF87DFCBD7E06B
                  F135FB52B7FB74EDDAB50735CF8446E7C93E030F8AC183071BF5E9D3A70B6D40
                  FB74EDC63B4485F520FCA87B1353A2EE80295DD7875F4B7AF27B4937954AD595
                  AFF99B66FDBF3B18FB2764058D11FDD060610000000049454E44AE426082}
                Proportional = True
              end
              object lbl2: TLabel
                Left = 437
                Top = 32
                Width = 61
                Height = 13
                Caption = 'CANCELADO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object img7: TImage
                Left = 458
                Top = 12
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                  00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000003984944
                  4154384F6D945B4C535914864F29855E24F5525BB1DC14A549A1201A8D26CE44
                  128D89B74463A22F2624C6E88BF14163225E62944C7C1EE303524A0D6DB133A4
                  838E9DC15405839DB68E514A48880A2935A288889072117A9C7FFE73024D893C
                  FC3967EDB5D677D65E7BED2300585C0E473E8A8AAE202FAF133A5D9CEF9D2829
                  B902A7337FB1F81F16A8CC69B3B9665A1062B3CB9621595A0A71E34688454510
                  B55A24B3B262C9E2E21A292E3D2F1D208867CF1ABE6834E13102666EDCC0F7DE
                  5E7C7FF30662672766BD5ECC5CBE8CA9CD9B91C8CCC4C4F2E5619C3E6D580CA4
                  1AD46AC3437979487675D104FE9B9C84D8D78764248219BF1FD30E07262E5DC2
                  D7EDDBF1392303232B56843139A992F253A05861E1F97E8D06132D2D10878721
                  7EFA04716808C98101CCF6F4E05B2884299F0FE3B5B5F87CE810DE9BCD78C7F4
                  8FEBD79F4F81BED6D599BA158A78FCC0014C85F9916010DFA25119928CC530CB
                  ED4D1334EE7663E4DA357C387204FD6BD6E035AB7AABD5C613F5F52619D45D51
                  71214CE68B952B3178FD3AC6DBDA9078FA14A3ECCBF0CD9B1875B93062B7E3FD
                  B973E8DFBF1FBD361BBAD9C7570A05BA087BCD7C19F4BCACEC593B418FA90EA5
                  12FD67CEE0EDC993E8AEAA42DFA95318A8A941FCE245F49D38819E1D3BF0AFD1
                  882063FFA1425494F9322860300C06962E4568CB163C649FFEA233C067A8B212
                  2FF7EC41D7C18388B22F2F77ED42C86AC593EC6C3C628CF4E127543037775006
                  FDBD766DB49533123E7C18CF18EC63C93E063CD0EB1158B70E8F2D16598FD897
                  076A35EED3F7A7E49F5387C5129541F7ADD65B2E26FBB9F77B1C3C179D9E3935
                  73DDCB3EC8A22DE9B739FD4EB5D0FFB0B4F4960CEAA8AE2E7764678F39753A34
                  B26C3B031AD2E464DF9AE873495AB2042E5675475AA7DC6AF55890F9324892CB
                  6CB6D7D1713B4D92DD407093C9846656DACCAD497273869C3939B8CD6ADCAB57
                  DBA5FC14A8FDD83173634ECE683ACCCEABD0C413F29694C0C7FBF607AF87A496
                  B232B87273E1D4EB4703478F9A178024DDDBB6EDA7469D2E310F73F0003C8585
                  F0F1F4FC3B77A26DEF5EB4EDDB8756C25849C2B761C3CFF3B90B4092BCBB7757
                  388CC6483DAB71B0179EFC7CB44A63C13168E744FB395B1E8B2572B7B2D2969E
                  B700A25028D4822068B2AAAA56D596971FFFD564BADB5050F0FC4E4141AF67D3
                  A64883CDE6F9C56AAD168A8B0D8C532995CAD4AF64014892E46450D6BC2D5CBD
                  AA576BB54661EB567D6A4D1032552A55C6BC0D40F81F9B66DA4F7A12A4D50000
                  000049454E44AE426082}
                Proportional = True
              end
            end
          end
        end
      end
      object tsPedidoVenda: TTabSheet
        Caption = 'Censuras do Usu'#225'rio'
        ImageIndex = 3
        object Panel1: TPanel
          Left = 0
          Top = 3
          Width = 788
          Height = 483
          BevelInner = bvRaised
          BevelOuter = bvLowered
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object grp1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 778
            Height = 473
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object grpCensuraPedidoVenda: TGroupBox
              Left = 12
              Top = 8
              Width = 184
              Height = 144
              Caption = '| Pedido de Venda |'
              TabOrder = 0
              object chckUSU_PEDIDO_FORMA_PGTO: TcxDBCheckBox
                Left = 10
                Top = 112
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
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 0
              end
              object chckUSU_PEDIDO_ALTERAR_VEND: TcxDBCheckBox
                Left = 10
                Top = 68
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
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 2
              end
              object cxDBCheckBox5: TcxDBCheckBox
                Left = 10
                Top = 46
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
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 3
              end
              object cxDBCheckBox4: TcxDBCheckBox
                Left = 10
                Top = 24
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
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 4
              end
              object chckUSU_PEDIDO_COMISSAO: TcxDBCheckBox
                Left = 10
                Top = 90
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
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 1
              end
            end
            object grpCensuraCliente: TGroupBox
              Left = 202
              Top = 8
              Width = 184
              Height = 144
              Caption = '| Cadastro Clientes |'
              TabOrder = 1
              object chckUSU_CLIENTE_STATUS: TcxDBCheckBox
                Left = 10
                Top = 24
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
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 0
              end
              object chckUSU_CLIENTE_F6: TcxDBCheckBox
                Left = 10
                Top = 46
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
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 1
              end
            end
            object GroupBox2: TGroupBox
              Left = 392
              Top = 8
              Width = 184
              Height = 144
              Caption = '| Pr'#233'-Venda |'
              TabOrder = 2
              object cxDBCheckBox6: TcxDBCheckBox
                Left = 18
                Top = 24
                Caption = 'Cancelar Item'
                DataBinding.DataField = 'USU_PRE_VENDA_CAN_ITEM'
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
                TabOrder = 0
              end
              object cxDBCheckBox8: TcxDBCheckBox
                Left = 18
                Top = 46
                Caption = 'Visualizar [Op'#231#245'es - F6]'
                DataBinding.DataField = 'USU_PRE_VENDA_F6'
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
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 1
              end
              object cxDBCheckBox9: TcxDBCheckBox
                Left = 18
                Top = 68
                Caption = 'Sel. v'#225'rias p/Transmitir'
                DataBinding.DataField = 'USU_PRE_VENDA_SEL_VARIAS'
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
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clNavy
                TabOrder = 2
              end
            end
          end
        end
      end
      object tsEmail: TTabSheet
        Caption = 'E-Mail'
        ImageIndex = 4
        object pnlEMail: TPanel
          Left = 0
          Top = 0
          Width = 794
          Height = 515
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          ExplicitLeft = 304
          ExplicitTop = 240
          ExplicitWidth = 185
          ExplicitHeight = 41
          object grpConfEmail: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 786
            Height = 269
            Align = alTop
            Caption = '| Configura'#231#227'o de email |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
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
              Left = 490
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
              Left = 10
              Top = 144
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
              Width = 474
            end
            object dbedtUSU_EMAIL_SENHA: TcxDBTextEdit
              Left = 490
              Top = 72
              DataBinding.DataField = 'USU_EMAIL_SENHA'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentFont = False
              Properties.EchoMode = eemPassword
              TabOrder = 4
              Width = 183
            end
            object dbedtUSU_EMAIL_REPLAY: TcxDBTextEdit
              Left = 10
              Top = 160
              DataBinding.DataField = 'USU_EMAIL_REPLAY'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentFont = False
              TabOrder = 6
              Width = 663
            end
            object grpOpcoesEnvio: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 200
              Width = 776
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
              ExplicitTop = 141
              ExplicitWidth = 385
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
                Width = 591
                Height = 47
                Align = alClient
                BevelOuter = bvNone
                Caption = 'pnlTopoEmail'
                ShowCaption = False
                TabOrder = 1
                ExplicitWidth = 200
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
                  ExplicitWidth = 194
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
                  ExplicitWidth = 194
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
              Width = 474
            end
            object dbedtUSU_EMAIL_REPLAY_NOME: TcxDBTextEdit
              Left = 10
              Top = 115
              DataBinding.DataField = 'USU_EMAIL_REPLAY_NOME'
              DataBinding.DataSource = DMUsuario.dsTB_USUARIO
              ParentFont = False
              TabOrder = 5
              Width = 663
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
    Left = 536
    Top = 440
    object Cancelar1: TMenuItem
      Caption = 'Cancelar'
      OnClick = Cancelar1Click
    end
    object Sair1: TMenuItem
      Caption = 'Sair'
    end
  end
end
