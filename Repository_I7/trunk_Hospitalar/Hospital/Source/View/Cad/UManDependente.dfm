inherited frmManDependente: TfrmManDependente
  Caption = 'Manuten'#231#227'o de Dependentes'
  ClientHeight = 666
  ClientWidth = 749
  StyleElements = [seFont, seClient, seBorder]
  OnClose = FormClose
  ExplicitWidth = 765
  ExplicitHeight = 705
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 606
    Width = 749
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 606
    ExplicitWidth = 749
    inherited btnCancelar: TcxButton
      Left = 444
      LookAndFeel.SkinName = ''
      ExplicitLeft = 444
    end
    inherited btnConfirmar: TcxButton
      Left = 545
      LookAndFeel.SkinName = ''
      ExplicitLeft = 545
    end
    inherited btnFechar: TcxButton
      Left = 646
      LookAndFeel.SkinName = ''
      ExplicitLeft = 646
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 749
    Height = 606
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 749
    ExplicitHeight = 606
    inherited pgcManutencao: TPageControl
      Width = 745
      Height = 602
      ExplicitWidth = 745
      ExplicitHeight = 602
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 737
        ExplicitHeight = 574
        inherited pnlDadosPrincipais: TPanel
          Width = 737
          Height = 574
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 737
          ExplicitHeight = 574
          object grpEndereco: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 265
            Width = 721
            Height = 149
            Align = alTop
            Caption = '| Endere'#231'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object lbl17: TLabel
              Left = 127
              Top = 19
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              FocusControl = dbedtDEP_ENDERECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl18: TLabel
              Left = 10
              Top = 62
              Width = 65
              Height = 13
              Caption = 'Complemento'
              FocusControl = dbedtDEP_COMPLEMENTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl19: TLabel
              Left = 620
              Top = 20
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              FocusControl = dbedtDEP_NUMERO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl20: TLabel
              Left = 366
              Top = 62
              Width = 28
              Height = 13
              Caption = 'Bairro'
              FocusControl = dbedtDEP_BAIRRO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl21: TLabel
              Left = 10
              Top = 104
              Width = 33
              Height = 13
              Caption = 'Cidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl23: TLabel
              Left = 562
              Top = 102
              Width = 13
              Height = 13
              Caption = 'UF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblUF: TLabel
              Left = 562
              Top = 118
              Width = 34
              Height = 21
              Alignment = taCenter
              AutoSize = False
              Color = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = True
              Layout = tlCenter
            end
            object lbl22: TLabel
              Left = 10
              Top = 19
              Width = 19
              Height = 13
              Caption = 'CEP'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl11: TLabel
              Left = 602
              Top = 102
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
            object dbedtDEP_ENDERECO: TcxDBTextEdit
              Left = 127
              Top = 35
              DataBinding.DataField = 'DEP_ENDERECO'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              Width = 487
            end
            object dbedtDEP_COMPLEMENTO: TcxDBTextEdit
              Left = 10
              Top = 78
              DataBinding.DataField = 'DEP_COMPLEMENTO'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 3
              Width = 350
            end
            object dbedtDEP_NUMERO: TcxDBTextEdit
              Left = 620
              Top = 35
              DataBinding.DataField = 'DEP_NUMERO'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              Width = 93
            end
            object dbedtDEP_BAIRRO: TcxDBTextEdit
              Left = 366
              Top = 78
              DataBinding.DataField = 'DEP_BAIRRO'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 4
              Width = 347
            end
            object dbcbbDEP_CIDADE: TcxDBLookupComboBox
              Left = 10
              Top = 120
              DataBinding.DataField = 'DEP_CIDADE'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'CID_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'CID_NOME'
                end
                item
                  FieldName = 'est_sigla'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMCidade.dsLISTA_CIDADE
              TabOrder = 5
              OnExit = dbcbbDEP_CIDADEExit
              Width = 546
            end
            object dbedtDEP_CEP: TcxDBMaskEdit
              Left = 10
              Top = 35
              DataBinding.DataField = 'DEP_CEP'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.IncrementalSearch = False
              Properties.EditMask = '00000\-999;0;_'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              OnExit = dbedtDEP_CEPExit
              Width = 111
            end
            object dbedtCLI_CELULAR: TcxDBTextEdit
              Left = 602
              Top = 118
              DataBinding.DataField = 'DEP_CELULAR'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 6
              Width = 111
            end
          end
          object grpPessoais: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 62
            Width = 721
            Height = 197
            Align = alTop
            Caption = '| Dados Pessoais |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 1
            object lbl1: TLabel
              Left = 10
              Top = 18
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 10
              Top = 61
              Width = 27
              Height = 13
              Caption = 'Nome'
              Color = clBtnFace
              FocusControl = dbedtDEP_NOME
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 10
              Top = 103
              Width = 19
              Height = 13
              Caption = 'CPF'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 178
              Top = 104
              Width = 14
              Height = 13
              Caption = 'RG'
              Color = clBtnFace
              FocusControl = dbedtDEP_RG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 388
              Top = 18
              Width = 81
              Height = 13
              Caption = 'Data Nascimento'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 136
              Top = 18
              Width = 62
              Height = 13
              Caption = 'Data Ades'#227'o'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl8: TLabel
              Left = 262
              Top = 18
              Width = 31
              Height = 13
              Caption = 'Status'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl10: TLabel
              Left = 340
              Top = 104
              Width = 55
              Height = 13
              Caption = 'Estado Civil'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label1: TLabel
              Left = 504
              Top = 103
              Width = 54
              Height = 13
              Caption = 'Parentesco'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl81: TLabel
              Left = 10
              Top = 152
              Width = 24
              Height = 13
              Caption = 'Sexo'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label2: TLabel
              Left = 514
              Top = 17
              Width = 39
              Height = 13
              Caption = 'Carteira'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label3: TLabel
              Left = 178
              Top = 151
              Width = 65
              Height = 13
              Caption = 'Nome da M'#227'e'
              FocusControl = dbedtDEP_NOME_MAE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 647
              Top = 17
              Width = 67
              Height = 13
              Caption = 'Cart. Emitida?'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtDEP_NOME: TcxDBTextEdit
              Left = 10
              Top = 76
              DataBinding.DataField = 'DEP_NOME'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 6
              Width = 703
            end
            object dbedtDEP_RG: TcxDBTextEdit
              Left = 178
              Top = 119
              DataBinding.DataField = 'DEP_RG'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 8
              Width = 156
            end
            object dbedtDEP_ID: TcxDBTextEdit
              Left = 10
              Top = 34
              DataBinding.DataField = 'DEP_ID'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              Width = 120
            end
            object dbedtDEP_DT_CADASTRO: TJvDBDateEdit
              Left = 136
              Top = 33
              Width = 120
              Height = 21
              DataField = 'DEP_DT_CADASTRO'
              DataSource = DMDependente.dsTB_DEPENDENTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 1
            end
            object dbcbbDEP_STATUS: TJvDBComboBox
              Left = 262
              Top = 33
              Width = 120
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'DEP_STATUS'
              DataSource = DMDependente.dsTB_DEPENDENTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'ATIVO'
                'INATIVO')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtDEP_DT_NASCIMENTO: TJvDBDateEdit
              Left = 388
              Top = 34
              Width = 120
              Height = 21
              DataField = 'DEP_DT_NASCIMENTO'
              DataSource = DMDependente.dsTB_DEPENDENTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 3
            end
            object dbedtDEP_CPF: TcxDBMaskEdit
              Left = 10
              Top = 119
              DataBinding.DataField = 'DEP_CPF'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.EditMask = '000\.000\.000\-00;0;_'
              Style.TextStyle = []
              TabOrder = 7
              OnExit = dbedtDEP_CPFExit
              Width = 162
            end
            object dbcbbDEP_PARENTESCO: TcxDBLookupComboBox
              Left = 504
              Top = 119
              DataBinding.DataField = 'DEP_PARENTESCO'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'PAR_DESCRICAO'
              Properties.ListColumns = <
                item
                  FieldName = 'PAR_DESCRICAO'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMDiversos.dsPESQUISA_PARENTESCO
              TabOrder = 10
              Width = 167
            end
            object dbcbbDEP_SEXO: TJvDBComboBox
              Left = 10
              Top = 167
              Width = 162
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'DEP_SEXO'
              DataSource = DMDependente.dsTB_DEPENDENTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'MASCULINO'
                'FEMININO')
              ParentFont = False
              TabOrder = 11
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'M'
                'F')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtDEP_CARTEIRA: TcxDBMaskEdit
              Left = 514
              Top = 33
              DataBinding.DataField = 'DEP_CARTEIRA'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Style.TextStyle = []
              TabOrder = 4
              OnExit = dbedtDEP_CARTEIRAExit
              Width = 127
            end
            object dbedtDEP_NOME_MAE: TcxDBTextEdit
              Left = 178
              Top = 167
              DataBinding.DataField = 'DEP_NOME_MAE'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 12
              Width = 535
            end
            object dbcbbDEP_EST_CIVIL: TcxDBLookupComboBox
              Left = 340
              Top = 119
              DataBinding.DataField = 'DEP_EST_CIVIL'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'ESC_DESCRICAO'
              Properties.ListColumns = <
                item
                  FieldName = 'ESC_DESCRICAO'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMDiversos.dsPESQUISA_EST_CIVIL
              TabOrder = 9
              Width = 115
            end
            object dbcbbDEP_EMITIDA: TJvDBComboBox
              Left = 647
              Top = 33
              Width = 66
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'DEP_EMITIDA'
              DataSource = DMDependente.dsTB_DEPENDENTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'SIM'
                'NAO')
              ParentFont = False
              TabOrder = 5
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object btnParentesco: TcxButton
              Left = 672
              Top = 117
              Width = 41
              Height = 25
              DropDownMenu = pmParentesco
              Kind = cxbkOfficeDropDown
              OptionsImage.ImageIndex = 38
              OptionsImage.Images = DMBase.ilImagens
              PopupMenu = pmParentesco
              TabOrder = 13
              TabStop = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object btnCivil: TcxButton
              Left = 456
              Top = 117
              Width = 41
              Height = 25
              DropDownMenu = pmEstCivil
              Kind = cxbkOfficeDropDown
              OptionsImage.ImageIndex = 38
              OptionsImage.Images = DMBase.ilImagens
              PopupMenu = pmEstCivil
              TabOrder = 14
              TabStop = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object grpComplementares: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 420
            Width = 721
            Height = 63
            Align = alTop
            Caption = '| Dados Complementares |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object lbl2: TLabel
              Left = 10
              Top = 19
              Width = 84
              Height = 13
              Caption = 'Carteira Trabalho'
              Color = clBtnFace
              FocusControl = dbedtDEP_CARTEIRA_TRABALHO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl9: TLabel
              Left = 111
              Top = 19
              Width = 24
              Height = 13
              Caption = 'S'#233'rie'
              Color = clBtnFace
              FocusControl = dbedtDEP_SERIE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label23: TLabel
              Left = 171
              Top = 19
              Width = 44
              Height = 13
              Caption = 'Profiss'#227'o'
              Color = clBtnFace
              FocusControl = dbedtDEP_PROFISSAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 397
              Top = 19
              Width = 28
              Height = 13
              Caption = 'E-Mail'
              FocusControl = dbedtDEP_EMAIL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtDEP_CARTEIRA_TRABALHO: TcxDBTextEdit
              Left = 10
              Top = 35
              DataBinding.DataField = 'DEP_CARTEIRA_TRABALHO'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              Width = 95
            end
            object dbedtDEP_SERIE: TcxDBTextEdit
              Left = 111
              Top = 35
              DataBinding.DataField = 'DEP_SERIE'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              Width = 54
            end
            object dbedtDEP_PROFISSAO: TcxDBTextEdit
              Left = 171
              Top = 35
              DataBinding.DataField = 'DEP_PROFISSAO'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              Width = 178
            end
            object dbedtDEP_EMAIL: TcxDBTextEdit
              Left = 397
              Top = 35
              DataBinding.DataField = 'DEP_EMAIL'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              TabOrder = 3
              Width = 316
            end
            object btnCivil1: TcxButton
              Left = 350
              Top = 33
              Width = 41
              Height = 25
              DropDownMenu = pmProfissao
              Kind = cxbkOfficeDropDown
              OptionsImage.ImageIndex = 38
              OptionsImage.Images = DMBase.ilImagens
              PopupMenu = pmEstCivil
              TabOrder = 4
              TabStop = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object grpObservacao: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 489
            Width = 721
            Height = 80
            Align = alTop
            Caption = '| Observa'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 4
            object dbedtDEP_OBSERVACAO: TcxDBMemo
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'DEP_OBSERVACAO'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 57
              Width = 711
            end
          end
          object grpCliente: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 8
            Width = 721
            Height = 48
            Align = alTop
            Caption = '| Dados Cliente |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object btnPesquisarFornecedor: TSpeedButton
              Left = 689
              Top = 20
              Width = 25
              Height = 21
              Hint = 'Pesquisar Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000120B0000120B00000000000000000000FF00FF314B62
                AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
                325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
                106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
                379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
                00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
                9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
                A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
                FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
                DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
                FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
                D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
                F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
                C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
                FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
                DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
                B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
                FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
                D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
                C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
                BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
                F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
                A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
                E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
                6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
                9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              OnClick = btnPesquisarFornecedorClick
            end
            object dbcbbDEP_CLIENTE: TcxDBLookupComboBox
              Left = 10
              Top = 20
              DataBinding.DataField = 'DEP_CLIENTE'
              DataBinding.DataSource = DMDependente.dsTB_DEPENDENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ImmediatePost = True
              Properties.KeyFieldNames = 'CLI_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'CLI_RSOCIAL_NOME'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListOptions.SyncMode = True
              Properties.ListSource = DMCliente.dsPESQUISA_CLIENTE
              TabOrder = 0
              Width = 678
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 136
    Top = 640
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 88
    Top = 632
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 224
    Top = 640
    PixelsPerInch = 96
  end
  object pmEstCivil: TPopupMenu
    Images = DMBase.ilImagens
    MenuAnimation = [maBottomToTop]
    Left = 392
    Top = 616
    object mniNovoEstCivil: TMenuItem
      Caption = 'Novo'
      ImageIndex = 38
      OnClick = mniNovoEstCivilClick
    end
    object mniEditarEstCivil: TMenuItem
      Caption = 'Editar'
      ImageIndex = 23
      OnClick = mniEditarEstCivilClick
    end
  end
  object pmParentesco: TPopupMenu
    Images = DMBase.ilImagens
    MenuAnimation = [maBottomToTop]
    Left = 312
    Top = 608
    object mniNovoParentesco: TMenuItem
      Caption = 'Novo'
      ImageIndex = 38
      OnClick = mniNovoParentescoClick
    end
    object mniEditarParentesco: TMenuItem
      Caption = 'Editar'
      ImageIndex = 23
      OnClick = mniEditarParentescoClick
    end
  end
  object pmProfissao: TPopupMenu
    Images = DMBase.ilImagens
    MenuAnimation = [maBottomToTop]
    Left = 200
    Top = 608
    object mniNovoProfissao: TMenuItem
      Caption = 'Novo'
      ImageIndex = 38
      OnClick = mniNovoProfissaoClick
    end
    object mniEditarProfissao: TMenuItem
      Caption = 'Editar'
      ImageIndex = 23
      OnClick = mniEditarProfissaoClick
    end
  end
end
