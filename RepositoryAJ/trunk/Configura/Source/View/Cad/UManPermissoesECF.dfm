inherited frmManPermissoesECF: TfrmManPermissoesECF
  Caption = 'Manunte'#231#227'o de Permiss'#245'es Pr'#233'-Venda'
  ClientHeight = 299
  ClientWidth = 569
  OnClose = FormClose
  ExplicitWidth = 585
  ExplicitHeight = 338
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 239
    Width = 569
    ExplicitTop = 239
    ExplicitWidth = 569
    inherited btnCancelar: TcxButton
      Left = 264
      LookAndFeel.SkinName = ''
      ExplicitLeft = 264
    end
    inherited btnConfirmar: TcxButton
      Left = 365
      LookAndFeel.SkinName = ''
      ExplicitLeft = 365
    end
    inherited btnFechar: TcxButton
      Left = 466
      LookAndFeel.SkinName = ''
      ExplicitLeft = 466
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 569
    Height = 239
    ExplicitWidth = 569
    ExplicitHeight = 239
    inherited pgcManutencao: TPageControl
      Width = 565
      Height = 235
      ExplicitWidth = 565
      ExplicitHeight = 235
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 557
        ExplicitHeight = 207
        inherited pnlDadosPrincipais: TPanel
          Width = 557
          Height = 207
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 557
          ExplicitHeight = 207
          object grpCliente: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 8
            Width = 541
            Height = 191
            Align = alClient
            Caption = '| Dados |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 0
            object Label3: TLabel
              Left = 199
              Top = 20
              Width = 100
              Height = 13
              Caption = 'Usu'#225'rio Respons'#225'vel'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label6: TLabel
              Left = 10
              Top = 20
              Width = 70
              Height = 13
              Caption = 'Data Cadastro'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label21: TLabel
              Left = 110
              Top = 20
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
            object Label1: TLabel
              Left = 426
              Top = 20
              Width = 30
              Height = 13
              Caption = 'Senha'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtPER_DATA_CADASTRO: TJvDBDateEdit
              Left = 10
              Top = 36
              Width = 94
              Height = 21
              DataField = 'PER_DATA_CADASTRO'
              DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
              ReadOnly = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 0
            end
            object dbcbbPER_STATUS: TJvDBComboBox
              Left = 110
              Top = 36
              Width = 83
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'PER_STATUS'
              DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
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
            object cbbPER_ID: TcxDBLookupComboBox
              Left = 199
              Top = 36
              DataBinding.DataField = 'PER_ID'
              DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ImmediatePost = True
              Properties.KeyFieldNames = 'USU_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'USU_NOME'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMUsuario.dsLISTA_USUARIO
              TabOrder = 2
              Width = 221
            end
            object grpPermissoes: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 61
              Width = 531
              Height = 125
              Align = alBottom
              Caption = '| Permiss'#245'es |'
              TabOrder = 4
              object cxdbchckbxPER_ABRIR_GAVETA: TcxDBCheckBox
                Left = 12
                Top = 24
                Caption = 'Abrir Gaveta'
                DataBinding.DataField = 'PER_ABRIR_GAVETA'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                Transparent = True
              end
              object cxdbchckbxPER_CANCELAR_CUPOM: TcxDBCheckBox
                Left = 12
                Top = 72
                Caption = 'Cancelar Cupom'
                DataBinding.DataField = 'PER_CANCELAR_CUPOM'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                Transparent = True
              end
              object cxdbchckbxPER_CANCELAR_ITEM: TcxDBCheckBox
                Left = 12
                Top = 96
                Caption = 'Cancelar Item'
                DataBinding.DataField = 'PER_CANCELAR_ITEM'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                TabOrder = 3
                Transparent = True
              end
              object cxdbchckbxPER_DESCONTO_CUPOM: TcxDBCheckBox
                Left = 141
                Top = 24
                Caption = 'Desconto Cupom'
                DataBinding.DataField = 'PER_DESCONTO_CUPOM'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                Transparent = True
              end
              object cxdbchckbxPER_DESCONTO_ITEM: TcxDBCheckBox
                Left = 141
                Top = 48
                Caption = 'Desconto Item'
                DataBinding.DataField = 'PER_DESCONTO_ITEM'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                TabOrder = 5
                Transparent = True
              end
              object cxdbchckbxPER_FECHAMENTO_CAIXA: TcxDBCheckBox
                Left = 141
                Top = 72
                Caption = 'Fechamento Caixa'
                DataBinding.DataField = 'PER_FECHAMENTO_CAIXA'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                TabOrder = 6
                Transparent = True
              end
              object cxdbchckbxPER_LEITURA_X: TcxDBCheckBox
                Left = 278
                Top = 21
                Caption = 'Leitura X'
                DataBinding.DataField = 'PER_LEITURA_X'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                TabOrder = 8
                Transparent = True
              end
              object cxdbchckbxPER_LIBERAR_VENDA: TcxDBCheckBox
                Left = 278
                Top = 48
                Caption = 'Liberar Venda'
                DataBinding.DataField = 'PER_LIBERAR_VENDA'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                TabOrder = 9
                Transparent = True
              end
              object cxdbchckbxPER_SAIR_SISTEMA: TcxDBCheckBox
                Left = 278
                Top = 96
                Caption = 'Sair Sistema'
                DataBinding.DataField = 'PER_SAIR_SISTEMA'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                TabOrder = 11
                Transparent = True
              end
              object cxdbchckbxPER_SANGRIA: TcxDBCheckBox
                Left = 407
                Top = 21
                Caption = 'Sangria'
                DataBinding.DataField = 'PER_SANGRIA'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                TabOrder = 12
                Transparent = True
              end
              object cxdbchckbxPER_SUPRIMENTO: TcxDBCheckBox
                Left = 407
                Top = 48
                Caption = 'Suprimento'
                DataBinding.DataField = 'PER_SUPRIMENTO'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                TabOrder = 13
                Transparent = True
              end
              object cxdbchckbxPER_REDUCAO_Z: TcxDBCheckBox
                Left = 407
                Top = 72
                Caption = 'Redu'#231#227'o Z'
                DataBinding.DataField = 'PER_REDUCAO_Z'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                TabOrder = 14
                Transparent = True
              end
              object chckPER_LIBERAR_LIMITE: TcxDBCheckBox
                Left = 278
                Top = 72
                Caption = 'Limite de Cr'#233'dito'
                DataBinding.DataField = 'PER_LIBERAR_LIMITE'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                TabOrder = 10
                Transparent = True
              end
              object chckPER_FILTRAR_VENDA: TcxDBCheckBox
                Left = 141
                Top = 96
                Caption = 'Filtrar Venda'
                DataBinding.DataField = 'PER_FILTRAR_VENDA'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                TabOrder = 7
                Transparent = True
              end
              object chckPER_ALTERAR_PRECO: TcxDBCheckBox
                Left = 12
                Top = 48
                Caption = 'Alterar Pre'#231'o Venda'
                DataBinding.DataField = 'PER_ALTERAR_PRECO'
                DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
                ParentFont = False
                Properties.NullStyle = nssUnchecked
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
                Transparent = True
              end
            end
            object dbedtPER_SENHA: TcxDBTextEdit
              Left = 426
              Top = 36
              DataBinding.DataField = 'PER_SENHA'
              DataBinding.DataSource = DMPermissoesECF.dsTB_PERMISSOES_ECF
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Properties.EchoMode = eemPassword
              Properties.PasswordChar = '*'
              TabOrder = 3
              Width = 105
            end
          end
        end
      end
      object tsAuditoria: TTabSheet
        Caption = 'Auditoria'
        ImageIndex = 1
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 557
          Height = 212
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          ExplicitWidth = 547
          object cxgrdCadastro: TcxGrid
            Left = 5
            Top = 5
            Width = 636
            Height = 202
            Align = alLeft
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'AUD_SEQUENCIA'
                  Column = cxgrdbclmnCadastroDBTableView1AUD_ACAO
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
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
              object cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_ACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMAuditoria.ilAuditoria
                Properties.Items = <
                  item
                    Description = 'INCLUS'#195'O'
                    ImageIndex = 0
                    Value = 'I'
                  end
                  item
                    Description = 'ALTERA'#199#195'O'
                    ImageIndex = 1
                    Value = 'A'
                  end
                  item
                    Description = 'EXCLUS'#195'O'
                    ImageIndex = 2
                    Value = 'E'
                  end
                  item
                    Description = 'CANCELAMENTO'
                    ImageIndex = 3
                    Value = 'C'
                  end>
                Properties.ShowDescriptions = False
                Width = 45
              end
              object cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_DT_LANCAMENTO'
                Width = 149
              end
              object cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_USUARIO'
                Width = 82
              end
              object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 320
              end
            end
            object cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO_ITEM
              DataController.DetailKeyFieldNames = 'AUDI_AUDITORIA'
              DataController.KeyFieldNames = 'AUDI_AUDITORIA'
              DataController.MasterKeyFieldNames = 'AUD_SEQUENCIA'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              Styles.Content = cxstylCor2
              Styles.ContentEven = cxstylCor1
              object cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_CAMPO_DESC'
                Width = 200
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_ANTIGO'
                Width = 235
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_NOVO'
                Width = 235
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdCadastroDBTableView1
              object cxgrdlvlCadastroLevel2: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView2
              end
            end
          end
          object pnlLegenda: TPanel
            Left = 446
            Top = 5
            Width = 106
            Height = 202
            Align = alRight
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
            ParentBackground = False
            ParentFont = False
            TabOrder = 1
            ExplicitLeft = 436
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 96
              Height = 195
              Align = alClient
              Caption = '| Legenda |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBackground = False
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              object img2: TImage
                Left = 37
                Top = 42
                Width = 20
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000001874944
                  4154484B63F8FFFF3F4D3156416A62AC82D8307B0CF37F648C2E8F0B631544C7
                  50035100B196601544C7300B0A6E39FC2FBEEBF8BFFCA1336D2CC8BF69FF3FFB
                  862DED2C48BF6CF53FE1821918D3C482983326FFC34E1A80314D2C083EA6FBDF
                  F7901618936501481336CC1A0BB1C063AFC67FC75D2A600C12C3A616844166C1
                  308AE18480DD56A5FFE61BE4FE1BAE91828A6007C8966058907DDDE67FD279F3
                  FF51A78CFF071DD5FDEF7D40EBBFF32ED5FF365B15FF9BAE97F9AFBF4AE2BFC6
                  12D1FF4A0B04FFCBCEE1FF2F319DE7BFD0248EFF7C7D6CFF797B58FFF3F6B1E2
                  B720E5B2C5FFA83340C38F030D3FA8F9DF65AFEA7FEB6D0AFF8DD7C8FCD7592E
                  F15F6DB1C87F857902FFA5E7F0FE179BCEF55F7012FB7FDE7EA0C148982C0BB4
                  978BFD575928FC5F6E2EC4D5245B00C220096C1816C9B273F9FE8BCFE0066392
                  23191F865920360DE2621046370817C62A888E6116F04F0046249660C087B10A
                  A263D6182620F51F9C42686201CBA805C4609081C8185D1E17C62A484D8C5590
                  7AF83F030027A00FF2BDC595610000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img3: TImage
                Left = 37
                Top = 94
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004614944
                  4154484BAD926B4C93571CC65F371797CD99ED83CBE2967D58B20FCB966D9971
                  B86C9F5C9625CB800D95A1388DE0C6B88E4BC18ECAB55C5AB90E689902AE500C
                  43E4520908589C290A58B002A21605A6146A814AB9B4B4E5B267E7BC2F360255
                  59C2499E2F27E7FC7EFFF3BC2F03605DD3B9F35D34BCB9C5B1C32496DEC1FF4D
                  54422D92131B086139FCDAE7EF61F17830C676BF8FB35B5F607799CCCA41FC4B
                  8FAE71F5DD1D65056957A69649AE176EC035976DB0057C05EDD76F43B5FD459C
                  DEF21C27B0CD2DD2836B5A5DBD23AC20BDC584A0A619FC742417FDE50C2C2A06
                  4D5F6EC4F017AFA1FDD3CD507DB209675F7F7EED820572C44E9EDAD1CD09322E
                  9B7058D2061FDF74E86BC9233A19F4CB19283EDE00C55B1B59F8498601935171
                  0736FBC212C6F99A2770B37D1133F340AB46C70AC27E57422028834CD685E6BC
                  ADAC80C6D8C849289C2C86492FBB0DEB53040B646A0A375916304ED23D3001BF
                  5F0B59B852694255D510C2FD43D05DBC09262527E83EC5C16998E3F29E270A68
                  2D16529F697601A3D3F3D099E65051A75E824FB2F0E2E25EE4E6B6C1DFFF0F84
                  FA1E40988F3BBDCAC26918B14CE3544027B790D2E9E42C7C9283D3CEEBEA1EA0
                  BA5AE7802727372234B4186E6E51F4AA034EC3880AD5B0DA48B98F2D077CC5E4
                  1CDCE01CEE1E49AF2E83D33029275A9709D85A087C92C0C7A6E7304C26576B0D
                  2CBCBE7E143535C32829B90589E42A52532F202CAC04DF79F0E1EE1942AFAF16
                  244B550E81B3C9293C2030EF89705ACBBEE0787CBF2F8222560B843917590161
                  63768EEB9C4E4E3BBF3B6675C0158A11C8E5B71DF0F070395CDD22F143800007
                  7829F03C748C109C0812339B609E9D838D8CFF782D03463BB252FC2114D6AC82
                  F378651C3CF018BC2392E01B9F87C381E984E744109F568F89691BA66C8BDCE4
                  263B0BBF396206CFFB0D4445C9515AAA8554AA8648A4C4D1A315D8B337165E41
                  B138C817E3E7949308955623885F44784E04B1A2733098AC30926A8649E7147E
                  EBC12C8A8A3250C07B197181DF90FFFE0C0BE7F339F8FEE038F8C4642128A314
                  7CD905086B34881456109E13418CB0123AA3057AF251071F12B8C18ACEFB93F8
                  C5EB4328925E4265C22B10057E84FDAEBBE0E1E68D1F4393E027942242528998
                  B216881AB5C856E9109DAA203C270241FC190C8C5A70CF348FBE713BBA746614
                  2B2EC27FEF3BA84EDC8CCC805711ECB90DBE47F6C02F361B21693244179D87B0
                  AA03E9CDFDC869334072750C02712DE1391144C79543AB37B3F01EBD15AD8326
                  B87B78C265C70E7CBBEB031C3AE88A30710178D9A5882E3887C4BF5A20AEEF45
                  966A88054B3B1EB279AAA04737831B061B3A86CCB8D467C4672E3BE1B6DB0B82
                  1C39124E29907C5A0971753B32CEF722934E7D450F897A9C05E7774E3C5BA0B9
                  370D0D99BEEDBE19CDDA0954750E41F6F74DE4375C87B4F106F22FF523FFB20E
                  92A53A1E811FE59982F6C169A87556A8FEB1A0A96F0A8A5E23CA3506C8D57AFC
                  A936A0B0631C27086425784D82DF884098403EDA3A64259C66D5C6FA06CC7F95
                  B7F1D04CBC4B7A0000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object lbl1: TLabel
                Left = 20
                Top = 62
                Width = 51
                Height = 13
                Caption = 'INCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 16
                Top = 114
                Width = 60
                Height = 13
                Caption = 'ALTERA'#199#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 264
    Top = 320
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 152
    Top = 296
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
