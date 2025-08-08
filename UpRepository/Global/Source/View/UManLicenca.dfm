inherited FrmManLicenca: TFrmManLicenca
  Caption = 'Manuten'#231#227'o de Licen'#231'a de Softwares'
  ClientHeight = 544
  ClientWidth = 730
  ExplicitTop = -9
  ExplicitWidth = 736
  ExplicitHeight = 573
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 498
    Width = 730
    ExplicitTop = 498
    ExplicitWidth = 730
    inherited btnFechar: TBitBtn
      Left = 598
      ExplicitLeft = 598
    end
    inherited btnConfirmar: TBitBtn
      Left = 597
      ExplicitLeft = 597
    end
    inherited btnCancelar: TBitBtn
      Left = 469
      ExplicitLeft = 469
    end
  end
  inherited pnlDados: TPanel
    Width = 730
    Height = 498
    ExplicitWidth = 730
    ExplicitHeight = 498
    inherited pgcManutencao: TPageControl
      Width = 726
      Height = 494
      ExplicitWidth = 726
      ExplicitHeight = 494
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 718
        ExplicitHeight = 466
        inherited pnlDadosPrincipais: TPanel
          Width = 718
          Height = 466
          ExplicitWidth = 718
          ExplicitHeight = 466
          object grpEmpresa: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 71
            Width = 708
            Height = 153
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Empresa |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 1
            object Label2: TLabel
              Left = 10
              Top = 62
              Width = 71
              Height = 13
              Caption = 'Nome Fantasia'
              FocusControl = dbedtCLI_FANTASIA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 10
              Top = 20
              Width = 60
              Height = 13
              Caption = 'Raz'#227'o Social'
              FocusControl = dbedtCLI_NOME
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 10
              Top = 104
              Width = 25
              Height = 13
              Caption = 'CNPJ'
              FocusControl = dbedtCLI_CNPJ_CPF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 206
              Top = 104
              Width = 87
              Height = 13
              Caption = 'Inscri'#231#227'o Estadual'
              FocusControl = dbedtCLI_IE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label32: TLabel
              Left = 402
              Top = 104
              Width = 150
              Height = 13
              Caption = 'CRT - C'#243'digo Regime Tribut'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label65: TLabel
              Left = 535
              Top = 62
              Width = 79
              Height = 13
              Caption = 'Tipo da Empresa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCLI_FANTASIA: TcxDBTextEdit
              Left = 10
              Top = 77
              DataBinding.DataField = 'CLI_FANTASIA'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 1
              Width = 519
            end
            object dbedtCLI_NOME: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'CLI_NOME'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 0
              Width = 684
            end
            object dbedtCLI_CNPJ_CPF: TcxDBTextEdit
              Left = 10
              Top = 120
              DataBinding.DataField = 'CLI_CNPJ_CPF'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 3
              Width = 190
            end
            object dbedtCLI_IE: TcxDBTextEdit
              Left = 206
              Top = 120
              DataBinding.DataField = 'CLI_IE'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 4
              Width = 190
            end
            object dbcbbCLI_CRT: TJvDBComboBox
              Left = 402
              Top = 120
              Width = 292
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'CLI_CRT'
              DataSource = DMLicencas.dsLISTA_CLIENTES
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                '1 - SIMPLES NACIONAL'
                '2 - SIMPLES NACIONAL - EXCESSO DE SUBLIMITE DA RECEITA BRUTA'
                '3 - TRIBUTA'#199#195'O NORMAL')
              ParentFont = False
              ReadOnly = True
              TabOrder = 5
              Values.Strings = (
                '1'
                '2'
                '3')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbCLI_TIPO: TJvDBComboBox
              Left = 535
              Top = 77
              Width = 159
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'CLI_TIPO'
              DataSource = DMLicencas.dsLISTA_CLIENTES
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'COM'#201'RCIO'
                'IND'#218'STRIA')
              ParentFont = False
              ReadOnly = True
              TabOrder = 2
              Values.Strings = (
                'C'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object grpEndereco: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 224
            Width = 708
            Height = 112
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Endere'#231'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            ExplicitTop = 232
            object Label6: TLabel
              Left = 10
              Top = 20
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              FocusControl = dbedtCLI_ENDERECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 245
              Top = 62
              Width = 33
              Height = 13
              Caption = 'Cidade'
              FocusControl = dbedtCLI_CIDADE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 566
              Top = 20
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              FocusControl = dbedtCLI_NUMERO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 10
              Top = 62
              Width = 28
              Height = 13
              Caption = 'Bairro'
              FocusControl = dbedtCLI_BAIRRO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 565
              Top = 62
              Width = 19
              Height = 13
              Caption = 'CEP'
              FocusControl = dbedtCLI_CEP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label18: TLabel
              Left = 533
              Top = 62
              Width = 13
              Height = 13
              Caption = 'UF'
              FocusControl = dbedtCLI_CEP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCLI_ENDERECO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'CLI_ENDERECO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 550
            end
            object dbedtCLI_CIDADE: TcxDBTextEdit
              Left = 245
              Top = 78
              DataBinding.DataField = 'CLI_CIDADE'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 2
              Width = 283
            end
            object dbedtCLI_NUMERO: TcxDBTextEdit
              Left = 566
              Top = 36
              DataBinding.DataField = 'CLI_NUMERO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 1
              Width = 128
            end
            object dbedtCLI_BAIRRO: TcxDBTextEdit
              Left = 10
              Top = 78
              DataBinding.DataField = 'CLI_BAIRRO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 3
              Width = 229
            end
            object dbedtCLI_CEP: TcxDBTextEdit
              Left = 566
              Top = 78
              DataBinding.DataField = 'CLI_CEP'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 4
              Width = 128
            end
            object dbedtCLI_UF: TcxDBTextEdit
              Left = 534
              Top = 78
              DataBinding.DataField = 'CLI_UF'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 5
              Width = 26
            end
          end
          object grpContato: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 336
            Width = 708
            Height = 120
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Contato |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            ExplicitTop = 344
            object Label12: TLabel
              Left = 350
              Top = 62
              Width = 42
              Height = 13
              Caption = 'Telefone'
              FocusControl = dbedtCLI_TELEFONE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 525
              Top = 62
              Width = 33
              Height = 13
              Caption = 'Celular'
              FocusControl = dbedtCLI_CELULAR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 10
              Top = 62
              Width = 24
              Height = 13
              Caption = 'Email'
              FocusControl = dbedtCLI_EMAIL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 10
              Top = 20
              Width = 39
              Height = 13
              Caption = 'Contato'
              FocusControl = dbedtCLI_CONTATO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCLI_TELEFONE: TcxDBTextEdit
              Left = 350
              Top = 78
              DataBinding.DataField = 'CLI_TELEFONE'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 2
              Width = 169
            end
            object dbedtCLI_CELULAR: TcxDBTextEdit
              Left = 525
              Top = 78
              DataBinding.DataField = 'CLI_CELULAR'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 3
              Width = 169
            end
            object dbedtCLI_EMAIL: TcxDBTextEdit
              Left = 10
              Top = 78
              DataBinding.DataField = 'CLI_EMAIL'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 1
              Width = 334
            end
            object dbedtCLI_CONTATO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'CLI_CONTATO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 684
            end
          end
          object grpLicenca: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 708
            Height = 69
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Licen'#231'a |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label1: TLabel
              Left = 436
              Top = 20
              Width = 97
              Height = 13
              Caption = 'Data e hora registro'
              FocusControl = dbedtCLI_DT_LANCAMENTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 568
              Top = 20
              Width = 124
              Height = 13
              Caption = 'Data e hora '#250'ltimo acesso'
              FocusControl = dbedtCLI_ULTIMO_ACESSO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label13: TLabel
              Left = 222
              Top = 20
              Width = 37
              Height = 13
              Caption = 'Sistema'
              FocusControl = dbedtCLI_SISTEMA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label19: TLabel
              Left = 349
              Top = 20
              Width = 33
              Height = 13
              Caption = 'Vers'#227'o'
              FocusControl = dbedtCLI_VERSAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label33: TLabel
              Left = 10
              Top = 20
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
            object Label20: TLabel
              Left = 118
              Top = 20
              Width = 40
              Height = 13
              Caption = 'Validade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCLI_DT_LANCAMENTO: TcxDBTextEdit
              Left = 436
              Top = 36
              DataBinding.DataField = 'CLI_DT_LANCAMENTO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 1
              Width = 126
            end
            object dbedtCLI_ULTIMO_ACESSO: TcxDBTextEdit
              Left = 568
              Top = 36
              DataBinding.DataField = 'CLI_ULTIMO_ACESSO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              TabOrder = 2
              Width = 126
            end
            object dbedtCLI_SISTEMA: TcxDBTextEdit
              Left = 222
              Top = 36
              DataBinding.DataField = 'CLI_SISTEMA'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 0
              Width = 121
            end
            object dbedtCLI_VERSAO: TcxDBTextEdit
              Left = 349
              Top = 36
              DataBinding.DataField = 'CLI_VERSAO'
              DataBinding.DataSource = DMLicencas.dsLISTA_CLIENTES
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 3
              Width = 81
            end
            object dbcbbCLI_STATUS: TJvDBComboBox
              Left = 10
              Top = 36
              Width = 101
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'CLI_STATUS'
              DataSource = DMLicencas.dsLISTA_CLIENTES
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ItemHeight = 15
              Items.Strings = (
                'VALIDADE'
                'ATIVO'
                'INATIVO'
                'BLOQUEADO')
              ParentFont = False
              TabOrder = 4
              Values.Strings = (
                'V'
                'A'
                'I'
                'B')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtCLI_VALIDADE: TJvDBDateEdit
              Left = 117
              Top = 36
              Width = 99
              Height = 21
              DataField = 'CLI_VALIDADE'
              DataSource = DMLicencas.dsLISTA_CLIENTES
              ReadOnly = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ShowNullDate = False
              TabOrder = 5
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 784
    Top = 544
  end
  inherited ApplicationEvents: TApplicationEvents
    OnException = ApplicationEventsException
    Left = 128
    Top = 544
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 200
    Top = 552
    PixelsPerInch = 96
  end
end
