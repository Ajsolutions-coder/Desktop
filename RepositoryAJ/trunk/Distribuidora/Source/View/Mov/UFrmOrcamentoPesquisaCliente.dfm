object FrmOrcamentoPesquisaCliente: TFrmOrcamentoPesquisaCliente
  Left = 0
  Top = 0
  BorderIcons = [biMaximize]
  BorderStyle = bsSingle
  Caption = 'Pesquisa de Clientes'
  ClientHeight = 771
  ClientWidth = 1093
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  TextHeight = 13
  object pnlPesquisa: TPanel
    Left = 0
    Top = 0
    Width = 1093
    Height = 771
    Align = alClient
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Caption = 'pnlPesquisa'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ShowCaption = False
    TabOrder = 0
    object pnlControles: TPanel
      Left = 2
      Top = 709
      Width = 1089
      Height = 60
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
      TabOrder = 0
      object btnSair: TBitBtn
        Left = 974
        Top = 2
        Width = 113
        Height = 56
        Align = alRight
        Caption = 'Sair [ESC]'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ImageIndex = 4
        Images = DMBase.ilControles
        Layout = blGlyphTop
        NumGlyphs = 2
        ParentFont = False
        Spacing = 2
        TabOrder = 0
        OnClick = btnSairClick
      end
      object btnIncluirCliente: TBitBtn
        Left = 861
        Top = 2
        Width = 113
        Height = 56
        Align = alRight
        Caption = 'Incluir Cliente [F2]'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ImageIndex = 55
        Images = DMBase.ilControles
        Layout = blGlyphTop
        ParentFont = False
        Spacing = 2
        TabOrder = 1
        OnClick = btnIncluirClienteClick
      end
    end
    object pnlPesquisaCliente: TPanel
      Left = 2
      Top = 2
      Width = 1089
      Height = 347
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object cxgrdClientes: TcxGrid
        AlignWithMargins = True
        Left = 4
        Top = 69
        Width = 1081
        Height = 274
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnEnter = cxgrdClientesEnter
        object cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView
          OnKeyDown = cxgrdbtblvwGrid1DBTableView1KeyDown
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCustomDrawCell = cxgrdbtblvwGrid1DBTableView1CustomDrawCell
          OnFocusedRecordChanged = cxgrdbtblvwGrid1DBTableView1FocusedRecordChanged
          DataController.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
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
          Styles.Content = cxStyle3
          Styles.ContentEven = cxStyle4
          Styles.Inactive = cxStyle1
          Styles.Preview = cxStyle2
          Styles.Selection = cxStyle2
          object cxgrdbclmnGrid1DBTableView1CLI_ID: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_ID'
            Width = 70
          end
          object cxgrdbclmnGrid1DBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
            Width = 372
          end
          object cxgrdbclmnGrid1DBTableView1CLI_CNPJ_CPF: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_CNPJ_CPF'
            Width = 174
          end
          object cxgrdbclmnGrid1DBTableView1CLI_IE_RG: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_IE_RG'
            Width = 166
          end
          object cxgrdbclmnGrid1DBTableView1CLI_CIDADE: TcxGridDBColumn
            Caption = 'Cidade'
            DataBinding.FieldName = 'CID_NOME'
            Width = 150
          end
          object cxgrdbtblvwGrid1DBTableView1EST_SIGLA: TcxGridDBColumn
            DataBinding.FieldName = 'EST_SIGLA'
            Width = 36
          end
          object gridItensDBTableViewGrid1DBTableView1CLI_LIMITE_CREDITO: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_LIMITE_CREDITO'
            Visible = False
          end
          object gridItensDBTableViewGrid1DBTableView1VALOR_VENCIDO: TcxGridDBColumn
            DataBinding.FieldName = 'VALOR_VENCIDO'
            Visible = False
          end
          object gridItensDBTableViewGrid1DBTableView1DEBITO_CLIENTE: TcxGridDBColumn
            DataBinding.FieldName = 'DEBITO_CLIENTE'
            Visible = False
          end
          object cxgrdbclmnGrid1DBTableView1VEI_PLACA: TcxGridDBColumn
            DataBinding.FieldName = 'VEI_PLACA'
            Width = 95
          end
        end
        object cxgrdlvlGrid1Level1: TcxGridLevel
          GridView = cxgrdbtblvwGrid1DBTableView1
        end
      end
      object pnl1: TPanel
        Left = 1
        Top = 1
        Width = 1087
        Height = 65
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object edtFiltro: TEdit
          AlignWithMargins = True
          Left = 151
          Top = 3
          Width = 933
          Height = 59
          Align = alClient
          Alignment = taCenter
          CharCase = ecUpperCase
          DoubleBuffered = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -37
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentDoubleBuffered = False
          ParentFont = False
          TabOrder = 0
          OnChange = edtFiltroChange
          OnKeyDown = edtFiltroKeyDown
          ExplicitHeight = 53
        end
        object cxrdgrpTipo: TcxRadioGroup
          AlignWithMargins = True
          Left = 3
          Top = 3
          Align = alLeft
          Caption = '| Tipo Consulta - [F8] |'
          ParentFont = False
          Properties.Items = <
            item
              Caption = 'Toda Parte'
            end
            item
              Caption = 'Come'#231'a'
            end>
          ItemIndex = 0
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 1
          Transparent = True
          Height = 59
          Width = 142
        end
      end
    end
    object pnlDadosCliente: TPanel
      Left = 2
      Top = 349
      Width = 1089
      Height = 360
      Align = alBottom
      TabOrder = 2
      object grpDadosCliente: TGroupBox
        Left = 1
        Top = 1
        Width = 1087
        Height = 358
        Align = alClient
        Caption = '| Dados do Cliente |'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object lbl25: TLabel
          Left = 10
          Top = 14
          Width = 159
          Height = 18
          Caption = 'Nome Fantasia / Apelido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl23: TLabel
          Left = 615
          Top = 14
          Width = 74
          Height = 18
          Caption = 'CNPJ / CPF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl24: TLabel
          Left = 816
          Top = 14
          Width = 152
          Height = 18
          Caption = 'Inscri'#231#227'o Estadual / RG'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl26: TLabel
          Left = 10
          Top = 68
          Width = 60
          Height = 18
          Caption = 'Endere'#231'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl2: TLabel
          Left = 10
          Top = 233
          Width = 78
          Height = 18
          Caption = 'Observa'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl27: TLabel
          Left = 615
          Top = 68
          Width = 52
          Height = 18
          Caption = 'N'#250'mero'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl28: TLabel
          Left = 695
          Top = 68
          Width = 37
          Height = 18
          Caption = 'Bairro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl29: TLabel
          Left = 10
          Top = 123
          Width = 43
          Height = 18
          Caption = 'Cidade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl30: TLabel
          Left = 327
          Top = 123
          Width = 18
          Height = 18
          Caption = 'UF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl31: TLabel
          Left = 383
          Top = 123
          Width = 25
          Height = 18
          Caption = 'CEP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label1: TLabel
          Left = 535
          Top = 123
          Width = 57
          Height = 18
          Caption = 'Telefone'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label3: TLabel
          Left = 742
          Top = 123
          Width = 42
          Height = 18
          Caption = 'Celular'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 10
          Top = 178
          Width = 132
          Height = 18
          Caption = 'Pessoa Autorizada 1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 513
          Top = 178
          Width = 132
          Height = 18
          Caption = 'Pessoa Autorizada 2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label2: TLabel
          Left = 513
          Top = 233
          Width = 69
          Height = 18
          Caption = 'Msg Alerta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl311: TLabel
          Left = 951
          Top = 120
          Width = 33
          Height = 18
          Caption = 'Placa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 951
          Top = 68
          Width = 62
          Height = 18
          Caption = 'Vendedor'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object cxdbmCLI_OBSERVACAO: TcxDBMemo
          Left = 10
          Top = 253
          DataBinding.DataField = 'CLI_OBSERVACAO'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 0
          Height = 99
          Width = 497
        end
        object dbedtCLI_FANTASIA_APELIDO: TcxDBTextEdit
          Left = 10
          Top = 35
          DataBinding.DataField = 'CLI_FANTASIA_APELIDO'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 1
          Width = 599
        end
        object dbedtCLI_CNPJ_CPF: TcxDBTextEdit
          Left = 615
          Top = 35
          DataBinding.DataField = 'CLI_CNPJ_CPF'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 2
          Width = 195
        end
        object dbedtCLI_IE_RG: TcxDBTextEdit
          Left = 816
          Top = 35
          DataBinding.DataField = 'CLI_IE_RG'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 3
          Width = 262
        end
        object dbedtCLI_ENDERECO: TcxDBTextEdit
          Left = 10
          Top = 89
          DataBinding.DataField = 'CLI_ENDERECO'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 4
          Width = 599
        end
        object dbedtCLI_NUMERO: TcxDBTextEdit
          Left = 615
          Top = 89
          DataBinding.DataField = 'CLI_NUMERO'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 5
          Width = 74
        end
        object dbedtCLI_BAIRRO: TcxDBTextEdit
          Left = 695
          Top = 89
          DataBinding.DataField = 'CLI_BAIRRO'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 6
          Width = 250
        end
        object dbedtCID_NOME: TcxDBTextEdit
          Left = 10
          Top = 144
          DataBinding.DataField = 'CID_NOME'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 7
          Width = 311
        end
        object dbedtEST_SIGLA: TcxDBTextEdit
          Left = 327
          Top = 144
          DataBinding.DataField = 'EST_SIGLA'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 8
          Width = 50
        end
        object dbedtCLI_CEP: TcxDBTextEdit
          Left = 383
          Top = 144
          DataBinding.DataField = 'CLI_CEP'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 9
          Width = 146
        end
        object dbedtCLI_TELEFONE: TcxDBTextEdit
          Left = 535
          Top = 144
          DataBinding.DataField = 'CLI_TELEFONE'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 10
          Width = 202
        end
        object dbedtCLI_CELULAR: TcxDBTextEdit
          Left = 743
          Top = 144
          DataBinding.DataField = 'CLI_CELULAR'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 11
          Width = 202
        end
        object dbedtCLI_COMPRADOR_AUTORIZADO_1: TcxDBTextEdit
          Left = 10
          Top = 199
          DataBinding.DataField = 'CLI_COMPRADOR_AUTORIZADO_1'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 12
          Width = 497
        end
        object dbedtCLI_COMPRADOR_AUTORIZADO_2: TcxDBTextEdit
          Left = 513
          Top = 199
          DataBinding.DataField = 'CLI_COMPRADOR_AUTORIZADO_2'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 13
          Width = 565
        end
        object mmoAlerta: TcxMemo
          Left = 513
          Top = 253
          Lines.Strings = (
            'MMOALERTA')
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.TextColor = clRed
          Style.IsFontAssigned = True
          TabOrder = 14
          Height = 99
          Width = 565
        end
        object dbedtCLI_CEP1: TcxDBTextEdit
          Left = 951
          Top = 144
          DataBinding.DataField = 'VEI_PLACA'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 15
          Width = 127
        end
        object dbedtVDR_FANTASIA_APELIDO: TcxDBTextEdit
          Left = 951
          Top = 89
          DataBinding.DataField = 'VDR_FANTASIA_APELIDO'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 16
          Width = 127
        end
      end
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 696
    Top = 600
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 15395562
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8404992
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clGray
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = clYellow
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clGradientInactiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle5: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clCream
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object tmrPesquisa: TTimer
    Interval = 3000
    OnTimer = tmrPesquisaTimer
    Left = 728
    Top = 128
  end
end
