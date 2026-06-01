inherited FrmMovHospedagem: TFrmMovHospedagem
  HelpType = htKeyword
  BorderStyle = bsSingle
  Caption = 'Hospedagem'
  ClientHeight = 620
  ClientWidth = 1425
  StyleName = 'Silver'
  OnClose = FormClose
  ExplicitWidth = 1441
  ExplicitHeight = 659
  TextHeight = 13
  inherited pnlDados: TPanel
    Left = 22
    Top = 37
    Width = 1403
    Height = 562
    ExplicitLeft = 22
    ExplicitTop = 37
    ExplicitWidth = 1403
    ExplicitHeight = 562
    inherited pnlControles: TPanel
      Top = 497
      Width = 1393
      ExplicitTop = 497
      ExplicitWidth = 1393
      inherited btnIncluir: TcxButton
        Left = 105
        Width = 100
        Caption = 'Reservar [F2]'
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 115
        TabOrder = 1
        ExplicitLeft = 105
        ExplicitWidth = 100
      end
      inherited btnAlterar: TcxButton
        Left = 205
        Width = 100
        LookAndFeel.SkinName = ''
        TabOrder = 2
        ExplicitLeft = 205
        ExplicitWidth = 100
      end
      inherited btnVisualizar: TcxButton
        Width = 100
        LookAndFeel.SkinName = ''
        TabOrder = 0
        ExplicitWidth = 100
      end
      inherited btnExcluir: TcxButton
        Left = 605
        Width = 100
        LookAndFeel.SkinName = ''
        ExplicitLeft = 605
        ExplicitWidth = 100
      end
      inherited btnCancelar: TcxButton
        Left = 1005
        Width = 100
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 1005
        ExplicitWidth = 100
      end
      inherited btnImprimir: TcxButton
        Left = 705
        Width = 100
        LookAndFeel.SkinName = ''
        TabOrder = 8
        OnClick = btnImprimirClick
        ExplicitLeft = 705
        ExplicitWidth = 100
      end
      inherited btnOpcoes: TcxButton
        Left = 805
        ExplicitLeft = 805
      end
      inherited btnSair: TcxButton
        Left = 905
        Width = 100
        LookAndFeel.SkinName = ''
        ExplicitLeft = 905
        ExplicitWidth = 100
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
        TabOrder = 5
      end
      object btnTrocarQuarto: TcxButton
        Left = 305
        Top = 2
        Width = 100
        Height = 53
        Align = alLeft
        Caption = 'Trocar Apto [F5]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 116
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 9
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnTrocarQuartoClick
      end
      object btnChegada: TcxButton
        Left = 405
        Top = 2
        Width = 100
        Height = 53
        Align = alLeft
        Caption = 'Chegada [F7]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 117
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 10
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnChegadaClick
      end
      object btnSaida: TcxButton
        Left = 505
        Top = 2
        Width = 100
        Height = 53
        Align = alLeft
        Caption = 'Sa'#237'da [F9]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 118
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 11
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnSaidaClick
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1393
      ExplicitWidth = 1393
      inherited lb2: TLabel
        Top = 44
        Visible = False
        ExplicitTop = 44
      end
      object lbl1: TLabel [1]
        Left = 10
        Top = 5
        Width = 88
        Height = 13
        Caption = 'Data Hospedagem'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel [2]
        Left = 127
        Top = 5
        Width = 63
        Height = 13
        Caption = 'Apartamento'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 331
        Width = 331
      end
      inherited edtFiltro: TcxTextEdit
        Top = 60
        Visible = False
        ExplicitTop = 60
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1290
        ExplicitLeft = 1290
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 617
        Width = 617
      end
      inherited btnConfigura: TcxButton
        Left = 1350
        LookAndFeel.SkinName = ''
        OnClick = btnConfiguraClick
        ExplicitLeft = 1350
      end
      inherited btnFiltrar: TcxButton
        Left = 1310
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 1310
      end
      object edtData: TJvDateEdit
        Left = 10
        Top = 21
        Width = 111
        Height = 21
        CheckOnExit = True
        DefaultToday = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ShowNullDate = False
        TabOrder = 6
        OnEnter = edtDataEnter
        OnExit = edtDataExit
      end
      object edtApto: TcxTextEdit
        Left = 127
        Top = 21
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.CharCase = ecUpperCase
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 7
        OnEnter = edtAptoEnter
        OnExit = edtAptoExit
        Width = 86
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1034
      Height = 158
      ExplicitWidth = 1034
      ExplicitHeight = 158
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        OnFocusedRecordChanged = cxgrdCadastroDBTableView1FocusedRecordChanged
        DataController.DataSource = DMHospedagem.dsLISTA_HOSPEDAGEM
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = cxgrdCadastroDBTableView1STATUS
          end>
        object cxgrdCadastroDBTableView1STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'LIVRE'
              ImageIndex = 0
              Value = 'L'
            end
            item
              Description = 'RESERVADO'
              ImageIndex = 6
              Value = 'R'
            end
            item
              Description = 'OCUPADO'
              ImageIndex = 1
              Value = 'O'
            end
            item
              Description = 'MANUTEN'#199#195'O'
              ImageIndex = 2
              Value = 'M'
            end
            item
              Description = 'FINALIZADO'
              ImageIndex = 4
              Value = 'F'
            end
            item
              Description = 'CANCELADA'
              ImageIndex = 8
              Value = 'C'
            end>
          Properties.ShowDescriptions = False
          Width = 46
        end
        object gridItensDBTableViewCadastroDBTableView1AP_SITUACAO: TcxGridDBColumn
          Caption = 'Situa'#231#227'o'
          DataBinding.FieldName = 'AP_SITUACAO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'LIVRE'
              ImageIndex = 0
              Value = 'L'
            end
            item
              Description = 'OCUPADO'
              ImageIndex = 1
              Value = 'O'
            end
            item
              Description = 'MANUTEN'#199#195'O'
              ImageIndex = 2
              Value = 'M'
            end>
          Properties.ShowDescriptions = False
          Width = 49
        end
        object cxgrdCadastroDBTableView1AP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'AP_ID'
          HeaderGlyphAlignmentHorz = taCenter
        end
        object cxgrdCadastroDBTableView1AP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'AP_DESCRICAO'
          Visible = False
          Width = 100
        end
        object cxgrdCadastroDBTableView1TAP_ABREV: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_ABREV'
          Width = 65
        end
        object cxgrdCadastroDBTableView1TAP_DESCRICAO: TcxGridDBColumn
          Caption = 'Descri'#231#227'o Tipo'
          DataBinding.FieldName = 'TAP_DESCRICAO'
          Visible = False
          Width = 93
        end
        object cxgrdCadastroDBTableView1HOS_ID: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_ID'
          HeaderGlyphAlignmentHorz = taCenter
          Width = 89
        end
        object cxgrdCadastroDBTableView1HOS_CLIENTE: TcxGridDBColumn
          Caption = 'Conv'#234'nio'
          DataBinding.FieldName = 'HOS_CLIENTE'
        end
        object cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
          Caption = 'Nome Conv'#234'nio'
          DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
          Width = 232
        end
        object gridItensDBTableView1CadastroDBTableView1HOS_PLACA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_PLACA'
        end
        object cxgrdCadastroDBTableView1HOS_DT_CHEGADA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_CHEGADA'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 102
        end
        object cxgrdCadastroDBTableView1HOS_DT_SAIDA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_SAIDA'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 100
        end
        object cxgrdCadastroDBTableView1HOS_DT_INICIO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_INICIO'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 95
        end
        object cxgrdCadastroDBTableView1HOS_DT_TERMINO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_TERMINO'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 94
        end
        object cxgrdCadastroDBTableView1HOS_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_LANCAMENTO'
          Width = 148
        end
        object cxgrdCadastroDBTableView1HOS_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_USUARIO'
          Visible = False
          Width = 91
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 178
        end
        object cxgrdCadastroDBTableView1HOS_PESSOA_RESERVOU: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_PESSOA_RESERVOU'
          Visible = False
          Width = 234
        end
        object cxgrdCadastroDBTableView1HOS_TELEFONE_RESERVOU: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_TELEFONE_RESERVOU'
          Visible = False
          Width = 112
        end
        object cxgrdCadastroDBTableView1HOS_QTDE_HOSPEDE: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_QTDE_HOSPEDE'
          Visible = False
          Width = 82
        end
        object cxgrdCadastroDBTableView1HOS_HR_INICIO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_HR_INICIO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1HOS_HR_TERMINO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_HR_TERMINO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1HOS_HR_CHEGADA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_HR_CHEGADA'
          Visible = False
        end
        object cxgrdCadastroDBTableView1HOS_HR_SAIDA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_HR_SAIDA'
          Visible = False
        end
        object cxgrdCadastroDBTableView1HOS_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_STATUS'
          Visible = False
        end
        object cxgrdCadastroDBTableView1HOS_TOTAL_DIARIA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_TOTAL_DIARIA'
        end
        object cxgrdCadastroDBTableView1HOS_TOTAL_PRODUTOS: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_TOTAL_PRODUTOS'
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_TOTAL'
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_RECEBIDO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_RECEBIDO'
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_ACRESCIMO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_ACRESCIMO'
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_DESCONTO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_DESCONTO'
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_DIFERENCA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_DIFERENCA'
        end
        object cxgrdCadastroDBTableView1HOS_DIAS: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DIAS'
        end
        object cxgrdCadastroDBTableView1HOS_CAIXA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_CAIXA'
        end
        object cxgrdCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CAX_DESCRICAO'
          Width = 160
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 470
      Width = 1393
      TabOrder = 5
      ExplicitTop = 470
      ExplicitWidth = 1393
      inherited acttb1: TActionToolBar
        Width = 1391
        ExplicitWidth = 1391
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 446
      TabOrder = 6
      ExplicitTop = 446
      ExplicitWidth = 1393
      ExplicitHeight = 24
      Width = 1393
    end
    object GroupBox1: TGroupBox
      Left = 1240
      Top = 51
      Width = 158
      Height = 158
      Align = alRight
      Caption = '| Apto atualmente |'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      Visible = False
      object cxGrid2: TcxGrid
        Left = 2
        Top = 15
        Width = 154
        Height = 141
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object cxGridDBTableView2: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          FilterBox.Visible = fvNever
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCellDblClick = cxgrdCadastroDBTableView1CellDblClick
          DataController.DataSource = DMHospedagem.dsLISTA_APTO
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          FilterRow.InfoText = 'Clique aqui para definir filtro'
          FilterRow.Visible = True
          FilterRow.ApplyChanges = fracImmediately
          OptionsCustomize.ColumnsQuickCustomization = True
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
          object gridItensDBTableViewCadastroDBTableView1AP_STATUS: TcxGridDBColumn
            Caption = 'Status'
            DataBinding.FieldName = 'AP_STATUS'
            PropertiesClassName = 'TcxImageComboBoxProperties'
            Properties.Images = DMBase.ilCirculosStatus
            Properties.Items = <
              item
                Description = 'LIVRE'
                ImageIndex = 0
                Value = 'L'
              end
              item
                Description = 'OCUPADO'
                ImageIndex = 1
                Value = 'O'
              end
              item
                Description = 'MANUTEN'#199#195'O'
                ImageIndex = 2
                Value = 'M'
              end>
            Properties.ShowDescriptions = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 56
          end
          object gridItensDBTableViewCadastroDBTableView1AP_ID: TcxGridDBColumn
            Caption = 'N'#186' Apto'
            DataBinding.FieldName = 'AP_ID'
          end
          object gridItensDBTableViewCadastroDBTableView1AP_DESCRICAO: TcxGridDBColumn
            DataBinding.FieldName = 'AP_DESCRICAO'
            Visible = False
            Width = 233
          end
        end
        object cxGridLevel3: TcxGridLevel
          GridView = cxGridDBTableView2
        end
      end
    end
    object cxgrdValoresCapa: TcxGrid
      Left = 1039
      Top = 51
      Width = 201
      Height = 158
      Align = alRight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = '3'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      object cxgrdbtblvwValoresCapa: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = DMHospedagem.dsLISTA_HOSP_VALORES
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'HPRD_SEQUENCIA'
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'HPRD_QUANTIDADE'
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'HPRD_VALOR_TOTAL'
          end>
        DataController.Summary.SummaryGroups = <>
        FilterRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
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
        object gridItensDBTableViewValoresHOSV_DATA_VALOR: TcxGridDBColumn
          Caption = 'A partir dia'
          DataBinding.FieldName = 'HOSV_DATA_VALOR'
          Width = 66
        end
        object gridItensDBTableViewValoresHOSV_QTDE_HOSPEDE: TcxGridDBColumn
          Caption = 'Qtde'
          DataBinding.FieldName = 'HOSV_QTDE_HOSPEDE'
          Width = 37
        end
        object gridItensDBTableViewValoresHOSV_NOVO_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'HOSV_NOVO_VALOR'
          Width = 65
        end
      end
      object cxGridBandedTableView2: TcxGridBandedTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Bands = <
          item
          end>
      end
      object cxgrdlvlValoresCapa: TcxGridLevel
        GridView = cxgrdbtblvwValoresCapa
      end
    end
    object pnlLegenda: TPanel
      Left = 5
      Top = 209
      Width = 1393
      Height = 237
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
      TabOrder = 7
      object grpLegenda: TGroupBox
        AlignWithMargins = True
        Left = 1
        Top = 0
        Width = 122
        Height = 224
        Caption = '| Situa'#231#227'o |'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object lbl7: TLabel
          Left = 26
          Top = 25
          Width = 28
          Height = 13
          Caption = 'LIVRE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
      end
      object pnl1: TPanel
        Left = 5
        Top = 2
        Width = 185
        Height = 230
        Align = alLeft
        TabOrder = 1
        object GroupBox2: TGroupBox
          AlignWithMargins = True
          Left = 4
          Top = 4
          Width = 177
          Height = 222
          Align = alClient
          Caption = '| Status |'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object Label3: TLabel
            Left = 30
            Top = 111
            Width = 50
            Height = 13
            Caption = 'OCUPADO'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Image1: TImage
            Left = 6
            Top = 27
            Width = 18
            Height = 18
            Center = True
            Picture.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
              0000003008060000005702F9870000000467414D410000B18F0BFC610500000F
              45494441546843CDD909588DF91E07F0B7738A16DBDCB1656D39E328934114D9
              85612CB71933964C981954479614492AC92D8352880E2334435433592A3744A2
              48289D68534AA555FBA94E757DEFF3FF9FA5D3AB5C3373E73EF7F73C9F47E73D
              EFFB7FBFBFFFFB3BD51386F90B4B08864BB08FFFDF95108C9A10CC6C21185F21
              980821982421984221985619F2353946DE23E79073D5D8EBFC4F2BF02DC3097C
              CB2C097CCB8404BE656A8460F03B916B4284609608C170D8EBFFA575B49933EF
              A884937254C2815C408B4ABB56151C53D6A682E31483E3FF6A1748BCA55202DF
              32F3D8F7F9AFD7A17AEEE843F5DC58BF7A2EFC1A3AF2177370A4510DC14D06F8
              4D321B57240B102DF90657258B102A99845F240638D5AC8DA3122E8E3473A8A3
              44C74D880D685119CDBEEF7FA50EBC515D7AA04A557CA04A1507896A29DF1A75
              8436CC45B2E420F25B63F0AAED365EB64523BB351CCF5ACE20A5E508F550E28D
              44892B6E4936E0B7A67938291E06FF06D57736C15FCC11FB8B394BD9F7FFC3E5
              5DAAA6E25DAAE6E15DAAF6D6BB4C0DFB64F6576820B2EE3B14B4C4A1B4F53155
              D6968AC2D6BB286EBD8FFCD61BC869B982E792F348959CC0A3E64378D0E485F8
              C69D886DDC84C8064B84D7CFC3B1DA41F0A951A39BE153C3957BEB53C3F5F0AD
              E5AAB0F3FCAEF22CECCEF12CEC7E6E6F6177EC2DEC86BD4552A7CA4D91DD7C15
              95AD190A6FDAB250D5F602E5AD22BC6E4DA68DBD905C4366F3AF486B3A8BC78D
              C791243E847B624FDC6E704674DD3A5CAEB5C485DA7938553516BE157DF06385
              6A07FB2B55CFEDAF54FDE31F70F73C754FF73C75EC967BA98EB0F295C86BBA85
              D79227A868C9445D5B11EADA5EA3FE5F25A86ECB4345EB7394B4A4E095240179
              CDB1C86ABA8AF4C68B48159FC6A386E3B85F7F10F1759E88A9B14754F57A8455
              7D8D5F2AE7E064B9310E95F687D76BB5762594273BD707954BA6C632972C8DB7
              2E591AD895A501D76C4D44953B20AFF10E8A9BA5E16BDB8AA05C0D6D65A8692D
              40654B364A252214353F447E533C721A639021BE84B48610A4D49F4142AD2FE2
              6AF6E2DA1B7B5C79638D8BE54B71B6742E8425E3E15B341C7B0ABA539EAFA8B7
              9EAFBA2F63E77B6F398934C73889341B9DD23541EC48D7C485A23548AD0DC5F3
              FA48E48AEFA0B8E9092A24D9A86B2B457D5B1955DD5A80372DB928918850DC9C
              82574D0F902B8E4396F81AD2EB23F0B4EE021ED59EC1DD6A5FDC7EE385A80A07
              84977D87D0D25538FB7A314E144D865FC12878BF1C08B717EA70CF556874CF53
              1FC3CED965393CD18A777CA205C714A9809CD97850198494EA503CAB8DC28BFA
              3B286A4CA10D544A72F146F212D52D05A86929A2AFCB9A3350D22C4261D363BC
              142722A7E11632EAA3915E7719A9B51771BF2A10B115DE882977C3A5928DB850
              BC1AA75F2DC6B1FC29F0C91D85FD2FF870CFFA082E991AEDB234E2D9393BADCD
              493D176F49EA09EA614FB8A6E8E1E66B1F249607E1C99B50A4D74421A7EE0E72
              EB1350D2988ED2A60C9437675395CDB9F47545730ECA9A33F1BA310DAFC48F90
              D79080ECFA5BC8AC8B417AED1524579DC59D0A7F5C2B71C76F459B105EB401C1
              F92B71E2E57CF8E54C8477261F9E19BA704EEF012791A694741216B3F376A80D
              777B7137DCEBF5CCEE5E2F5009BD70FE851D628BFDA984B2D378541906515514
              5ED425E0657D120A1A1EA3509C8A6279334D39286DCA4471A308C5E234143424
              53B9F589B4F1B4EA2B78521586C48A9F70A3643FAE143A2334DF0E6773BFC5F1
              EC2FE09B31097B4523E191A60F97A703E14026A17D1A9E39A66875FDCBA1F5AD
              DE96D6B77BC346C6E581117ECDDD85ABF95EB8517818774B4E53C9E561785675
              1D19D5B7905D73172F6AEF23BF3E19AF1A52512C4E4791588422711A4A1A33E9
              BFA449D26C4EDD3D88AAA3F1B8321CF7CA4E21A6E8002E15B82024CF0E41D956
              08C85880FDE993E1916208D7273CB83CD1C1D6877D14D3604FF5B064E756D40F
              317D227EB8DE076B65F6257F8EB06C575CCEF5A2620A0E23BEF80CF5B8FC3252
              2BA2217A731D1955B7915D7D0FB9B549C8AF7B8297758F51589F86BCDA87C8A9
              494066F51D3CABBA81A4B20B882B3E8198425F5CC9F7C4AFB93B11FAC211C1D9
              B6087CB602FEA285D8973205AEC9A3E09CF4099C9274E1705F5B310D1BA522D8
              B9697D1BF1B186D5A58FC556973F06B1EACADFB03AF26378252EC085E76EF82D
              CB1B11D9DEB896770437F28578F03A0CC9A59791521E0D51C54D64BCB9839CEA
              FBC8ACBA8BE4B20824BE0E41524918D22AAE23ADF23A4495D7E9EBB8A253B896
              7F08BFBDD88D73995BF1D3B3B50814ADC2B1344B1C79BA043F3E9E03B707C670
              B8AB0BFBBB43B1297E206CE3FAC026AE376CA5C4B671BD35D8F999E5A17D172F
              0FED8BE5617DB1422E5CCA25D61CE7D2DC11FE7C1F15957D1431B92710FBF22C
              E20B429058F82B128BC2119EE185334F1D71F1F91E5CCDF1436C7E103D7EBF58
              8ABC8ECCF54358A60782D31D204C5D07BF47CBE09D341F6E0993B13DDE088E77
              0CB1356E0436DFD6C3C65BC32088D5C6BA1B1F61ED8D3E58D7EEDD0FF3D7E7FA
              09BF3ED70F5F9FEF876FE442A49686F4837D94198253DDF173AA3B42453F22E2
              F92144661D434CCE297ACC2761158E3CB0C6A9C7DB1022F2C4E54C3FDCC80D7A
              C7952C3F5C48F74450CA36043CB4C681C415D873670176C44EC5E698D15817A9
              8B5597FB617D942ED647EB626DD410ACB9DA17ABAF9289905A13F937213B3F63
              71A6FF4D8B33FD6171B63FBE940B96FA4AC626C21801F737E3ECE3DD0879EA8D
              30D141FCE3B6255CAE2F82579C25FC12AC71F2E1369C4BF5A4229EF94B3DF7C7
              2599F34F3DA99F1E6DC3E1FBD6D877D712EEB10BB1ED9FD36017F919BE8FD005
              9D84D0BE58193E002BC3FB5364122CDBDD64E767169D1CF06CD1C90158F493D4
              62E2144BD000589D37847FFC46043E7082E3D5CFB1E9D20CEC885E04E76B8BE0
              79D312BEF136087CB01D3F3FD9DBC12F72297B214CDA8E43F76CE0754BDA3C61
              1F391D3697C66055A81EE8249C934EC1D290FE8A69209320F39C9D9F997F4CBB
              7AFE316DCC3FAE8D45C2A158241C822F02B5A905D4402C104A2D3DCDC38A6003
              2C3DF309BE3B6F0CBBF09970BABA081E312BA983B76D712C613B759C48ECC827
              CE169E375652A479B2096B43C7C1F2BC3EE814C8282641360DF249F82AB87F75
              87F073FC0769CEF11F04EAF02058048EC0FA73336179DA18F30386E2F32383A4
              8E4ACD23020661C9493EAC8227C0E6C22CD85E9C09C788BFC33DCA0AEED156D8
              7F53D02E568003942DB5FBDAB7D4F6CB8B69F304D988656779A05320F7FE69D0
              543430F3E0E01E330F0E06E53318F30FF3B02E780ED6FD3C07D6BF7C8EE52727
              60AEDF70981F1A4CCD26FCA4FE7E7C242C4F9960FDB959947D9805ECC32DB0EB
              8A55BBAB5670958BB4C2D65F2D289B9059B479B2096433E80428F9E2B812E549
              904E438F0E4F61AAF790BAA9DE433075DF10CC3AA00BAB933360F5D30C7C777A
              2EAC831760DDD9F9F8EA9831A6EF1F8219C481760B0E1B60D909137C7FC69CDA
              74C1A2A38B16D82C172AB5F66773ACFBD99C364F36816C86620A64E61E56229F
              02A9BA0EE14999ED199A69B66728CC3C8762F2DE6158163015968133A9D527E7
              520BFDC662CA3F864A797534CFD7005F079850AB4FCDC61A6541B3F19DDC69A9
              6F024DB034D084362FDF08C514C8CCF251E23B18E6ED32D9F91913D7E1B74C5C
              87C3C46D384CDD8663E141132CF19F462D3F6A8EA547666092C7704CDC3D0C93
              088F8E48F3737E34A4BE3C6CAAF01571A4A325474CF1F941434A7913E8042899
              B64FC98F4330BDDD2D767E66DC0E9DA0713B7430CE5907C6CE3A98EE618485FB
              2753163ED331D76B3CC6BBE85013885D1DD1E66566797D0A7365DE72A360BE4F
              AAB38DA013A0CC533611742A3A0862E767463BE87E33DA4117A31D75F199A32E
              4C9C47C2DCD3849AEF3505A63B4762CC765D6A2CE1D4116D5E4EB6097213DD46
              60929C7B3B336277BBC91E9F74D80832090AEEC331911A467CC3CECF186ED2EB
              69B849AFD970B31E46C998ED1C8B196EA698E16A0A237B7D7C6AAF4719115B3B
              A2CDCBC9368118BF838FF1CE7C4C763592726B3785C574D7084ABE11CA9B60BC
              5307E3A59AC7EFD4E9C9CE4F8B2FD08FE60BF4C1DFA08F911BF4317AB3012639
              8D87C9F6B11869A74F19101BDF65B849AFDD663D8C75184999388D86C98ED198
              B66B82946BBBE9845BBB492E4694B1139F926F02B54D1763A4A2D9B915C517F0
              BEE70B78901BB9E113186F1D83CFB67CAA38D6357D05A34D0630DA6C006387CF
              60B6C3849AE13A4561A69C5B4753764EA0266C1F8D315BA51B209F86515BF4F0
              A9D40FECDC8AE20B78DDF8025EAE7230433B3E3EDD68D049E0CE196D32A448E3
              939C4C31DD652A35C7DDFC3F9AEE32859AE46402E3AD9FD14D20C8345076FAB9
              23EDF4BBB1737728BE80B7821D8A3C09F6B1AEBC2FFCC2BD5F74A9BD09E935E4
              7AB20E6BF356B0F3BE537C014F852FE03D6207FB105D859787FC6A9F4597941B
              516E42A90192E9C3FE56CA17F0CCF8025E0B3BE0FB74363AECF02B7C9675A9B3
              264CB78D97AF4FB298B173BEB7F8029E0D3BE4FB74165EDE803CFC6A7FAB2E29
              3741AE9BED360B469B47C9D7B761E7FBA0E20B7801ECA05DE9AC81CEC2AF0BF8
              E11D9D3531DE61AC7CED0076AE0F2EBE80A7C617F062D8613BF3210D90B07642
              DB77C89B903730D5D94CBE2EB9F79FFBCF40591381ECC06CBFA701FBA02D0ACA
              0D2C3FB81493774C94AF49EEF9E7C22B175FC01374F5C1FEBDE177046F579037
              B1E6F02A4CDC3E81AC47EE2160DFFF4F55DFBE7D391A1A1ADDF457EBCC1E61AB
              9FC66E8020DFEE7E4F1372B681D698E73187FEC0246BEBAFD299ADAEAEDE4D53
              53B3EBBF817E68E9E8E870545555D5198621BF3C7DC4304C3FAE3A475B67C5B0
              2D236CF48B3B6B6282E3384CDB39E5BD0D6C10DAC2EAD04A1A9C7CA7216B9135
              C9DAE41EB27BF5E47038EAFDFBF7FFE38D686A6A921FDB5A0CC3F4210F826198
              810CC30C21BD75FFB8DB289D6543F7F0D6EA25F305BC36E5460CEC4660CC1623
              98381AD30F24F99638DB6D266DCCCCC9948E1CB9865C4BD6206B9135656B937B
              907B917B6AA9A8A87467E7FAE0E2F1782ADDBA75230B289E8072130CC3E8938F
              470F5DAD4943BF1CECACBF46E7DA276BF54423ACF54B47D8EA2B9A225F9363E4
              3D720E39975C43AE95ADA11C5EF104B85CAEBAB6B6F61F7F02F21A387020474B
              4B4B4D55555543454545DE0CD9A5010CC390C73E98619861B2207A2414474D85
              D77B542F13827C2D0B4ADE23E79073C935E45AB206598BACD98BCBE56A92CF40
              9F3E7DFEF8FF4EFEA7EAD7AF9F8A868606574D4D8D34D59DCBE56A70381C2D0E
              87D383C3E1F4545151E9DD05F21E39879CABC1E572BB9335B4B4B454B5B4B4FE
              BAC0FFCFF56F46367911644345C80000000049454E44AE426082}
            Proportional = True
            Stretch = True
          end
          object Image2: TImage
            Left = 6
            Top = 109
            Width = 18
            Height = 18
            Picture.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
              0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
              FC494441546843D5DA095494F5DE07F0DF0C20B831DED2A8C126330DDF704CCB
              B62B5656968AD7BC794CC5F4DED20AEAD5EA964636B90B099A1B226EB8800808
              2E886C2A32D8B023283B82EC8BEC33300C8BF9BDE7FF3C33CCF008A576DFF73D
              EFEF9CCF11E179FECFF7F79BDF20E720D17FBAD26041691849697899D230578F
              7DCC3E6721BCFCFFBE52EF5A52EADD1994867D9486524AC31D4A03FAC1BEC6AE
              61D7B27B2C85C7FDEFD5AF9D7252750690AA534DAA4E5042975162B751127307
              946CF01B28A5879A52EF0650EA5DB9F0F8FFB98A6D93516CDB118AD5DEA12B5A
              F4886B3752323A5EBCDED50EA35F0D3AC135AFEABC43AACE2394D025133EEE3F
              5791CD6614D9BC81A29A7514D5024EB491E5250DEC13DA30E39A16CB723BB022
              9FB7344707C74C1DA6A4B7E3B9A4768C54B54312AF05C5B6F17A0F414771ED1B
              28AEDD4CF8F83F57E7EA2574AEFE029DAB0785310DBCF30D782EAE05DFE46811
              52D385A8FA2E9CAAE9C2B1CA4EEC2DEB804771073C6E75604D810E2BF3DAB12C
              BB1DF332B49899DE86F1BF6AF0C4154DAF21508CDAE0025D544B84311EAE82AB
              C7D0A9EA5C3A550D3A55030AE18D8D6AC0AEA27628EBBB38AAC66E5CAAEBE244
              D476E26465070E95EAB0BB58874D055AB8E66AB122AB0D4BAFB562617A2B6625
              6BF06E9206F6CA16585E68E48641E18D46171A73E942D318619C072BFFB2B1E4
              5F564F27CA61601E588195E92DB8DEDC851B2DDD9C1C7537F235DD486BEA82B2
              AE13176B3B115AA9835FA90EFB8BDBB1ADA00D1B735BE19AA5C117D734589EAE
              C687C92D9897D48277AE36E3C5D8260C0FAF039DBE6D7486A9ABA733756385B1
              EEAF7C8B25E45B9C4BBEC5A023B7388F0494615BB61ACADA0EDC68EE4269DB1D
              946BEFA0527B0785AC81C64EA85803353A8457EA105CD68E63B7B4F02A688567
              5E2B36666BB02AA305CB939BF0497213E65D6DC4DCAB0D98165B8F4951B7F1F8
              D91A8883AA408195A020A68AC9A5E0AA075CA77DF966E4931F413E05E0EC2FC0
              23478B70285F0D654D3B6E3475A2B4B51BA655DD7E07C59A6E64377521A5BE03
              09B73B1053D58EB0722D824ADA70F8662BF6E669B03D5B8D55694DF83AA5119F
              A81A302FAE0E73AFD4615A742D26855763644825CCFCCA407EA520EECF32907F
              5904F9973DC01B7B57F666DA9D0D83213E7958975C87804235CE97B44259A5C5
              8DC60E94B776A3B2AD1BD5DA6E14ABBB90DDD88994DB3A24D4EA1057DD8EE80A
              2DCE95B622A0488323056AECCB6DC1B6EBCD50A4356065423DBE54D56149DC6D
              CC89A9C1EBE1559870BA02B2C0528CF02F8188BDF287F5D8C7BEC59B8531FB2E
              CF8C51E499D141DB3240DB3239CBA22BE095D18080FC669CBFA581B2B20D398D
              1DC86FEA446173278A5B982E643774E05A9D0EA9B77548AC69475CA516D1E56D
              38734B83C09B6A1CCB6F814F76337E4E6FC09AA43A7C195F8B2597AAE174B10A
              B3C22B30E57419EC034B203D7613C37C0B41FBF2793E4C4107ED2F18258C7B6F
              6D49F1A72DA92037DE6BC7F2E09E5803AFF43A04E434E17C510BCE17A9A1AA6C
              4372B51669B55A64D6B523BB5E876BB7DB9155AF43669D0E89D55A8EB2A20D51
              251A8415AB1172B3053ED71BE195D900B7943AB85EAD854B6C359CA22A30EB6C
              29A604DF82BDDF4D480FE6C3E6601E06EECD05ED326E02EDC9F117C6ED5D6B13
              26D1BA84DF685D22687D2206BBA560F5C532AC89AD80FBAFD5F04AA945407603
              CE173623AAA805974AD4509669A0AA68454A551BAED56A91CA8257B57192ABB4
              1C65792B2E956A1051AC865F4E23370CB7C41AB8C655C125A61C4EE74B302BA4
              08534E14C2DE370F52EF2CD87867E1913D5910715BA0DF86ED99BFD1F6CC49C2
              D8C6725586D00FF1E0AC89C7CBDE99703E5B843531A5705756C05D5909AFA41A
              04DCA8C7A9EC469CCB6B424461332E16B720AE548D84F256C495681057A24662
              452B922BF9C65883ACD133F9CDF0BBD100AFD45AB8A9AAE17AB9022E91A5703A
              538C59818598722C0FF6FBB320DD95099B9D1918BE230303B7A6F76C03B9A731
              21C2D87C7D7B79207D7B594BDF5D067D17CB79E740269C430B386B226FC1FD4A
              19E740720D8EA5D7E264661D42B3EB119ED788989BCD88BBD5C2492CD720A95C
              83B85BAC290D94256A5C2A6E4150563D0EA4D662BBAA1AEBAF9463757429565C
              28C1F2B34558105C88197EB978F56016EC7667C2C63315C3B7A641E29E0AD186
              246E2388FDB921494B1B92060AE313AD889E432BA2412B9918D05731107F7D11
              AFEF4E8573701E67CD85228EFBA552FC12578EBDAA4A1C4AAE865F5A0D82AFD7
              212CA70147536BB04755014F6539BC13AA70E25A2D4E6430B7B9BFB301B84616
              C3E54C219C4EE6C1F14816DED89F89D7BCAF61B25706ECB6A7C2667322866F4E
              C0B00D3C8B9FAE82D65C05FDD8638E303ED1E7E187E9F37090F3059E0B13C179
              D92301CE27B3E17C32076BC20A391B238BE071B104BBE3CAB05F55813DCA727C
              159A0F97A05CB88615C2FD6209BC7FADB887FBA512B886DF844B481E9CFCB2E1
              7828130E7BD220F74C826C930A23D65DC5F0B5F19C613FC563E88FF1B0748D03
              AD8A05ADBA627058189FE8E3B3D5F4F159D027CC39D03213CBC3205F1787C507
              AFC1D9FF06E79BA01CAC39938F756105F8F8682666EF4D85D3E10CB80464C1F5
              4C3EC73DAA18EED1BDB99E2D80EBB902B804E6C0E9C87538EE4B87C38E64C8DD
              5490AD5542B2FA32442B6330F8BB4B90AC8EC5D055B118C8D6FAAB18D0D7170D
              AA7B875F1C3290168780F311130A5A6262E969CE53FF8AC2A27DA958EC93864F
              7D33E07C2C130E5BE2796E57E1B833094EFBD3E0E2771DAE21B9BC5083BC1E2E
              276EC0E9603A1C77A7C0C143C5916F5042F6C36548BE8E06BF09E130FB220243
              BE8AC6A0AFA220FA2212F44584894893F7C1FC93A369FE49703E0CE42D608278
              0B0D8261E31C06478FAB98EE160FE997E190ADB800F9F73170D81807474F15C7
              C93B052E473278470D327B38F9A4C2F1970438FE92C8352F575C86ECDB6848BE
              B8006E0B4C3641BC2C0C169F9D87687918B70926461B1B78DFCF81DEF70367AE
              1F2CE79F84E88313A0BFFBF3D8C706F34E60E847A760B9300892A5A720733E07
              F9BF2220FF36120E3F5D82A3BB128E3FC7C36977A2892438ED316203601CD6C7
              72CD336C10924FCFF15B60BA091F8542B4F434C7B0097A0EC60666FACEA799BE
              E0CC3A82C7169D84DD67A731C22910A2D9C740B38FEA1D03FDCDE03868CE7148
              160642B62C14F295E7390EAED170F8211A8E9BAEF036EB6D89EBE1F0630C47FE
              4D04D73C1B021B46CF16709BD0C736F46C02B70DF38D0DBC7D6001BD7D009C77
              0EE0D10FFC30EE9353B05F1E02BB8F833162BE3F44EF1D06BD7B08F41E739837
              832799E707D9D260C85DCE701C56450844C261B589EF2321FFEF300E6B9E0D81
              0DA3670BF49B4073FD797D6DC2072716181B98EA3D95A67A83F3BA37AC671CC6
              18A7008C5B7212F6FF0882FD3F8361B72410C3661F014DF3014DDBCF7BCB4832
              E728648B0238F24F4320FF3494F799DEE7A77B912D09846C4910D7BC61103D5B
              C06D02BF0D1C47C6B0053DDB30D5D8C02BBB9EA1577681F3EA6E0C7AD31B63E6
              1FE78C5BE88F718B78D6D30F80A678E9ED05399898EA0DC98C431CD9FCE390CD
              F7EBED437FA305FE90CCF685840DC464083D5BA0DF047AE7206FBA1EDB00A367
              8C0D4CDA3E88266D07E785ED307F69279EFEDB61CE98B9BE1833F70864B30F81
              26EF00BDC4ECE4BD6CC23080577641F2F67EA377F4A61B1C80E45D9341088660
              BA09F4FA3EDE1B7A6FFA981A646C8095FDD63AB2DF0A1ACF7840FA963764D37D
              F0F48CFD787AE601FCC5610F688227E879661B6FA209C300F443A0177EE1BDA8
              C79A37E086A01F443F43A057F96DE0BCC6EC01FDB5475DEFF0ACC66E3E4E6337
              839EDDC291BCB80DD2A9BB217BD30BB2695EB018FF33689C3BE8BF0C7E063D67
              82356FA01F0247AEC79A37E086A01FC4C30DE1B8303ED153EBE7D153EB41A398
              0DB018BB09D2577EE1D8BCBC1D347A23EF1966136F8C09D6BC817E081CBB2DB0
              946F85E504030F583E6F62A2A7D1A46DF73B8479C2F84452C510922A7464AB00
              D9FEC47964BC1B6C266EC5B0E7DC4023D7829E3458079209B0E60DF443602CED
              3673AC276C357ADEC003D6138D2CEDDD39FC104C0661C7B881C6717434CE6D88
              303E5F52451849153018F0D43A0C1FEF8641CF6CE8F9DC7DB155C0F2E90D1C6B
              167EDC663CF6FC56DE44531E786C9291B5BD3BC772EC6658B206F443A0A7F5F8
              2D0813C6369654F11A4915774DC30C1EB311966CA2C290BF835DCF583FBB098F
              C9DD394F4EF6FC43866BD97DDC192CB47E1B6824B3F62E8D5CFB9A3076EF922A
              424DC3886C7F82055B913E82F64518DE106ECC5F77FC21D3467A9AE83DBC5061
              DC7B4BAAB023A9A25B18EC7EFD5EF8F1D3F6F4ABBF264C86C732D909E3F65D52
              C50E61B0FBD15F7843C8176778F7CBB411C3BD23E4EE10B3F5E1CFDF218CD97F
              49150348AA500A03FE9EBE5647187ECAFB07FAD5571343C66C349CCFB20C10C6
              FCFD922A869354714B18B43F7D8537346008FFD67CDF7E9936C1EEB37DC1C370
              36CB305C18EFFE4AAA909354A11686ED4B5F0DF4157EE6E2E3F71036F1ACC34E
              C3EAB067FFC9DF9F49151348AA28110616BA9F0658D8BF2F0BB887A109769DDD
              D49D3067FF58F2CF9C208CF37025558C20A9225E18FA611B58E812D4C3B481B1
              537670DFB6F5CF1A218CF150656B6B2B1E3468908578C8646B7AE2FB7D2455DC
              118667DFEA1E24FC3FBF0EEDC1FECEBECEBEE370673FF1FD3EF62C2B2BAB01D6
              D6D662619E072A0B0B0B2B22623F770C2322F646B2A16173DFA0C757470B9B60
              3BCB7EE46041EEA78905CE7C70762D77063B939DCD9EC13F8B3D7388582CB6B2
              B1B11109B3FD610D1E3C98FD46643011B15FEF3CAA3FD896FDDC4A44A3E92F1F
              2CA2C7BF8BA7277EECF58F1E5B014323B2973C31EEF55D5C139367ECC30BEF79
              63E2F4BDDCE7D9CF59DCBDEC0C76163B933F9B3D833D8B3D933D7BB048243217
              E6BBAFB2B2B262FF15A0F72BC03F80FD429A3D702C593E33991E5DB28A6CBE89
              A4277E6C15BE32F760D7B06BD93DEC5E76067F163BD310BEE715303333B3B2B5
              B57DF057C050A3468D12B1F7005B27B1586C68864D87BDC91E676F71227A523F
              BD5134503E89248E33E9D1C5FFA0119FAEE6B08FD9E7D8D7D835FCB5EC1E762F
              3B839DC5CE1C261289869A9B9B0FB4B2B2B2B0B1B1F973EF81BE6AF4E8D1A2A1
              43879A595959999B9B9B0F6013128BC503C562317BA9878844226B914824E987
              B5582C1ECAAE158BC583D8BD666666032C2D2DCDD9990FB5EBFFDFEBDF64058D
              11E7AE1B4C0000000049454E44AE426082}
            Proportional = True
          end
          object Label4: TLabel
            Left = 30
            Top = 152
            Width = 70
            Height = 13
            Caption = 'MANUTEN'#199#195'O'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Image3: TImage
            Left = 6
            Top = 150
            Width = 18
            Height = 18
            Picture.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
              00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
              097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
              72650041646F62652046697265776F726B732043533571B5E336000003A14944
              4154384F75945B68936718C79F2F87E6CB174B8CC664353D24561B4893C65422
              0A6E18B008F50016A1DE0881217A235E2882F58068195E4FBCA84DD34893D46C
              25ABCE6E95A8ADB45912375C530AC5DA9266D8ADD6AEB6A4696D13F71FDFB71A
              12EA5EF85DBCCFE1F73E170F2F01A0CFE2769741AFBF86D2D201281449E8F503
              A8AABA068FA76C5D2D40EB020024CB3A5DD332516255A542A6BA1AD9DA5A64F5
              7A64390E99A2A244A6B2B289AFFB5F51F6FC79F5DF7279745EA5C2CAAD5BF838
              3A8A8F6363C80E0C603510C0CAD5AB58B2DB919248B0B869531467CFAA3F2792
              4E715C74BAB41499A121F0E79F741AD9F171646231ACF4F460D9EDC6E2952B78
              BF6F1FDE894498DDBC398A745A5A204A54545C9C90CBB1D8D585ECCC0CB26FDF
              223B3D8DCCE424564746F02112C152308885E666BC6B68C01B9D0E7F10E1AF1D
              3B2EE644EF5B5AB4C30C934C1E3D8AA56814E970181FE27141924924B03A3686
              E548040B3E1F666FDCC09F8D8D983018F04A24C26B8E4BA65A5BB58268D86ABD
              1425C26F5BB660EAE64D2CF4F622F5FC39E60201CCDCBE8D39AF17B32E17DE5C
              B880892347306AB16058A5C2EF0C83219108AFACD64B82E885D93CD84784A744
              E8178B3171EE1C5E9F3E8D618703E367CE60B2A909C9CB97317EEA1446F6EFC7
              AF1A0DC244F885081122C4CDE641411452ABA7421B3722B27B371ECBE5F88908
              21B91C119B0D2FEBEB3174EC18E20D0D7859578788C9846732199EAC3DFC8C08
              E192922941F4F3B66DF16E8E43F4F8710CD6D521C8300812E1915289D0F6ED78
              6A340A3C3118F08865F190083FF2F935FA8DC6B8207A6832DDF1320C7A2C163C
              D0EBE125827F8D4E86414024FA0F2281EFD6F89E085D0C83C7D5D5770451BFD3
              59E396C9E63D0A05DA6532B888D09687472C468742012FCF860DF0B22CEEF171
              22F858763EEC74D6E4F6C8ABD3B95A8870370FFEDE2693A143AB45A75E8F4E83
              41C0A7D3C1535C8CBB0C03DFD6ADAE8285EC3B7952D75E5C3C972F734924E8D0
              6810A8AA42B0B6163FD8ED025D6633BC2525F0289573A113277405229E077BF7
              7ED9AE50A43EC9DC1C077F450582361B7A0E1C40EFA143E83D7C18DD763B3F49
              2AB873E7579F7A0B443C818307AD6E8D26D62A91C0CDB2F09795A19B5F8BFA7A
              F43536A2C7E180DF688CDDB7D92CF97D0512866158229217391C5F34D7D47CFD
              AD567BBFADBCFCC5BDF2F251FFAE5DB1368BC5FF8DC9E4A4CA4A351149C56271
              EE2B5937119F24A2A25CC1F5EB4A96E334B4678F3217239248A552517EDFBF9B
              66DA4F703AE9230000000049454E44AE426082}
            Proportional = True
          end
          object Label5: TLabel
            Left = 30
            Top = 29
            Width = 28
            Height = 13
            Caption = 'LIVRE'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Image4: TImage
            Left = 6
            Top = 68
            Width = 18
            Height = 18
            AutoSize = True
            Center = True
            Picture.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
              00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
              097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
              72650041646F62652046697265776F726B732043533571B5E336000003874944
              4154384F75D47F4CD4751CC7F1F7F7407E1C0A7F8830E8243245032404996025
              B9613B7EE4084E5408A97F6251E26A39517E456ECEB67E922EDBF88316CAA65B
              ABE522277F542013CAB03509F971777871071C700477273FEEEED9389222ECB3
              BDF6D93E9FF7FBB1CF1FEF7D0490D5F9361277742D1E4D3B040E41743B6CAD85
              96C8D5B54BF9EF810F564D0563A2C7160AF61DE04801C7E3600F82E9003D5331
              15DEBAFF85ECB91BE85377A00F85990F61C1000B0370BF1DEC57E0CF77C09A0A
              665FB08475309BBDE121508F1F9DEA9B7447C36C3FDEE576C05C3F383B61A605
              6C8D305A078667A0470577433BE1A6DF4AE8FBA813B404C1F835989F80B95198
              1F85590338EFC074274C7C05A633D093075D117043A07BCB897FA0DECA709A14
              3D6D0760EA16587F84A95FC139044E23D8FB60B2134C17A1F734DC3A0CAD1BE1
              1B155C53EB3154872F41CD09A738272E3E5D0FBF9C05732B8CB6C36033FCF601
              0C34415F0374BD09D7B3E1EB38680E81CF1568F2717175FBA925E8B3F8364E2B
              1EAA046A14F8A106BE2B852F76416B19B455427B155C7F052EEF850BA1F09EC0
              47021F8B9B4BF16D4B50E57A1395A12ECE3D0DC7D5502E703200EA93A1311B9A
              F2E0621E34EE83FA58A8F1836A81B7BD71F37E84C90BB98E6FBAED2A0D727B2E
              1CC253BF1F7789E07E59F09487E0A98E81DAAD50B70D6A3641B93F94091CFD3B
              C7C4CD996DB7BDD04CF913E7A7F3148FF3AD441CAF6F612657B01F141C0582E3
              900A67A18AFB453ECC160AB38785B91785B96261EE8830FF92E259A88C3BEF85
              26EA7409235AFFF1B1DC60C67202197B4E18D30AD64CC1AA15C6737C98C85733
              A9533359B0165B7E20B6FDE2CD5441E0B8FD6C7EC2F21CDDCB8A6CD0A7088654
              C1982618D296F67BCFFA339C1386F940349682C53CC6884E83256B1DC3E9C2A8
              2EB261C5400E9F2CD1E89F0AB6F53F29F4270BFD49C2C04E1FF419E10CBD1083
              A92809D391144CC529980EC663D44660480FB6592A8A342B277BF155BAB83DFA
              DDEB6606128581246170B71A63F6A3980A77607E350373791696379EE78F925D
              1832C2A78DDA47F63CE85D012DC6FC5A66EC6086E6C6E04E3F0CA9010C654779
              1B478E6561AD2AC452B60F7D6E4C8751171BF7EFBE15904AA5521051E4E8BB6B
              AFE6A516FF9C1E79E98E36BAAB3733EAF7BB85C93F75EB129BBFCCDA5E229BD3
              4244C4575194350F851E608B45CB97A59F046F0CF40D93CD7B4396CF44D6A854
              AA55FFD15F83F157EA22B7D49A0000000049454E44AE426082}
            Proportional = True
          end
          object Label6: TLabel
            Left = 30
            Top = 70
            Width = 60
            Height = 13
            Caption = 'RESERVADO'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Image5: TImage
            Left = 6
            Top = 191
            Width = 18
            Height = 18
            Picture.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
              00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
              097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
              72650041646F62652046697265776F726B732043533571B5E336000003544944
              4154384F6D9349489B5D14864F0632D5689C923AE2F0890AA25108E25004938A
              4A453182607108283825822885E00F2E1A41218BF825124C411087E2C28D29BA
              306876A69BFC8AEE0407820B5D489792C5FB73EF6FA4D62E5ECE77EFF79EE79E
              730702407F93DFEFFF288AA25714C5B0D7EB0DAFACAC780381C0C73F7D09BD99
              585A5AFAE472B9426EB7FB572010C0FAFA3AD6D6D6B0BABA8AE5E5E55F1E8F27
              248AE2A73FF35E0D9C4EA76F6E6E0EDBDBDB383F3FC7EDED2D2E2F2F118D4671
              7C7C8C9D9D1D783C1E2C2C2C30F9FE0AB2DBEDDFA6A7A7110A85F0F4F484783C
              8E8787075C5F5F73682412C1C1C101363737B1B8B808A7D3C9F4ED15C866B359
              878686B0B5B5C5ABB8BFBFC7E3E3238FB1588C5775767686C3C3436C6C6CC0ED
              766376761676BB1D0E87C3CA412323238ACECECEE8D4D414C2E1304E4E4E7071
              7181ABAB2BDCDDDD71F0CDCD0D4E4F4FB1BFBFCFF78BB5E6703860B3D9303838
              189D9C9C5490C562F96C369BE36D6D6D70B95C0806837C3F98767777B1B7B787
              A3A3231EFD7E3FE6E7E7313E3E8EFEFE7EF4F6F6A2BBBB3B6EB55A3F93C964FA
              6E329960341A515959898989090E1C1E1EC6CCCC0CDF5C9FCF07AFD7CB21A3A3
              A3686F6F47535313CC66339A9B9B59FC4E8220FCACA8A880C562E1B092921294
              9595A1B1B1117D7D7D181B1BE315B005060606D0D2D282EAEA6AEE65B1A6A686
              E927E9F5FA1F3939391CC4DA2B2C2C44565616F2F2F2C016A8ABABE36A6868E0
              89454545DC535C5C0C4110F8C28220FC208D46F345AD56F389F2F27224252521
              3939F945292929D0E974484B4B436A6A2AD2D3D3919191C1A5D7EB61301858FC
              42446420A29846A38156AB0511412A95BE482E977360223933339383552A1594
              4A258B31A55269F8FF3211FDC3001289848312622056457E7E3EAF3821D63683
              3DFBE75E2E24112989E8F4770833B10A0B0A0AF869D6D7D7F37D62B1AAAA0AD9
              D9D9CCC37294AF9E0811BD27A27F7F07B1564A4B4B39A0A3A3033D3D3DE8EAEA
              E227A6D16818E4FD9BB7F60C4B22A255228A33102B9F9D4C6D6D2D5A5B5B39CC
              6834C6D56A35F3685FE5263EE472B98C88DE11918A883E10D157220A2A148A88
              56AB8DE874BAA05C2E6773EC1FF3BC93C964B2372026954A259548248ADCDCDC
              448552224A799634E1631E8542F13266FA0F42A17D4A575DB354000000004945
              4E44AE426082}
            Proportional = True
          end
          object Label7: TLabel
            Left = 30
            Top = 193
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
        end
        object GroupBox3: TGroupBox
          AlignWithMargins = True
          Left = 186
          Top = 160
          Width = 45
          Height = 66
          Caption = '| Situa'#231#227'o |'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          Visible = False
          object Label1: TLabel
            Left = 27
            Top = 45
            Width = 50
            Height = 13
            Caption = 'OCUPADO'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Image6: TImage
            Left = 6
            Top = 23
            Width = 18
            Height = 18
            Center = True
            Picture.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
              0000003008060000005702F9870000000467414D410000B18F0BFC610500000F
              45494441546843CDD909588DF91E07F0B7738A16DBDCB1656D39E328934114D9
              85612CB71933964C981954479614492AC92D8352880E2334435433592A3744A2
              48289D68534AA555FBA94E757DEFF3FF9FA5D3AB5C3373E73EF7F73C9F47E73D
              EFFB7FBFBFFFFB3BD51386F90B4B08864BB08FFFDF95108C9A10CC6C21185F21
              980821982421984221985619F2353946DE23E79073D5D8EBFC4F2BF02DC3097C
              CB2C097CCB8404BE656A8460F03B916B4284609608C170D8EBFFA575B49933EF
              A884937254C2815C408B4ABB56151C53D6A682E31483E3FF6A1748BCA55202DF
              32F3D8F7F9AFD7A17AEEE843F5DC58BF7A2EFC1A3AF2177370A4510DC14D06F8
              4D321B57240B102DF90657258B102A99845F240638D5AC8DA3122E8E3473A8A3
              44C74D880D685119CDBEEF7FA50EBC515D7AA04A557CA04A1507896A29DF1A75
              8436CC45B2E420F25B63F0AAED365EB64523BB351CCF5ACE20A5E508F550E28D
              44892B6E4936E0B7A67938291E06FF06D57736C15FCC11FB8B394BD9F7FFC3E5
              5DAAA6E25DAAE6E15DAAF6D6BB4C0DFB64F6576820B2EE3B14B4C4A1B4F53155
              D6968AC2D6BB286EBD8FFCD61BC869B982E792F348959CC0A3E64378D0E485F8
              C69D886DDC84C8064B84D7CFC3B1DA41F0A951A39BE153C3957BEB53C3F5F0AD
              E5AAB0F3FCAEF22CECCEF12CEC7E6E6F6177EC2DEC86BD4552A7CA4D91DD7C15
              95AD190A6FDAB250D5F602E5AD22BC6E4DA68DBD905C4366F3AF486B3A8BC78D
              C791243E847B624FDC6E704674DD3A5CAEB5C485DA7938553516BE157DF06385
              6A07FB2B55CFEDAF54FDE31F70F73C754FF73C75EC967BA98EB0F295C86BBA85
              D79227A868C9445D5B11EADA5EA3FE5F25A86ECB4345EB7394B4A4E095240179
              CDB1C86ABA8AF4C68B48159FC6A386E3B85F7F10F1759E88A9B14754F57A8455
              7D8D5F2AE7E064B9310E95F687D76BB5762594273BD707954BA6C632972C8DB7
              2E591AD895A501D76C4D44953B20AFF10E8A9BA5E16BDB8AA05C0D6D65A8692D
              40654B364A252214353F447E533C721A639021BE84B48610A4D49F4142AD2FE2
              6AF6E2DA1B7B5C79638D8BE54B71B6742E8425E3E15B341C7B0ABA539EAFA8B7
              9EAFBA2F63E77B6F398934C73889341B9DD23541EC48D7C485A23548AD0DC5F3
              FA48E48AEFA0B8E9092A24D9A86B2B457D5B1955DD5A80372DB928918850DC9C
              82574D0F902B8E4396F81AD2EB23F0B4EE021ED59EC1DD6A5FDC7EE385A80A07
              84977D87D0D25538FB7A314E144D865FC12878BF1C08B717EA70CF556874CF53
              1FC3CED965393CD18A777CA205C714A9809CD97850198494EA503CAB8DC28BFA
              3B286A4CA10D544A72F146F212D52D05A86929A2AFCB9A3350D22C4261D363BC
              142722A7E11632EAA3915E7719A9B51771BF2A10B115DE882977C3A5928DB850
              BC1AA75F2DC6B1FC29F0C91D85FD2FF870CFFA082E991AEDB234E2D9393BADCD
              493D176F49EA09EA614FB8A6E8E1E66B1F249607E1C99B50A4D74421A7EE0E72
              EB1350D2988ED2A60C9437675395CDB9F47545730ECA9A33F1BA310DAFC48F90
              D79080ECFA5BC8AC8B417AED1524579DC59D0A7F5C2B71C76F459B105EB401C1
              F92B71E2E57CF8E54C8477261F9E19BA704EEF012791A694741216B3F376A80D
              777B7137DCEBF5CCEE5E2F5009BD70FE851D628BFDA984B2D378541906515514
              5ED425E0657D120A1A1EA3509C8A6279334D39286DCA4471A308C5E234143424
              53B9F589B4F1B4EA2B78521586C48A9F70A3643FAE143A2334DF0E6773BFC5F1
              EC2FE09B31097B4523E191A60F97A703E14026A17D1A9E39A66875FDCBA1F5AD
              DE96D6B77BC346C6E581117ECDDD85ABF95EB8517818774B4E53C9E561785675
              1D19D5B7905D73172F6AEF23BF3E19AF1A52512C4E4791588422711A4A1A33E9
              BFA449D26C4EDD3D88AAA3F1B8321CF7CA4E21A6E8002E15B82024CF0E41D956
              08C85880FDE993E1916208D7273CB83CD1C1D6877D14D3604FF5B064E756D40F
              317D227EB8DE076B65F6257F8EB06C575CCEF5A2620A0E23BEF80CF5B8FC3252
              2BA2217A731D1955B7915D7D0FB9B549C8AF7B8297758F51589F86BCDA87C8A9
              494066F51D3CABBA81A4B20B882B3E8198425F5CC9F7C4AFB93B11FAC211C1D9
              B6087CB602FEA285D8973205AEC9A3E09CF4099C9274E1705F5B310D1BA522D8
              B9697D1BF1B186D5A58FC556973F06B1EACADFB03AF26378252EC085E76EF82D
              CB1B11D9DEB896770437F28578F03A0CC9A59791521E0D51C54D64BCB9839CEA
              FBC8ACBA8BE4B20824BE0E41524918D22AAE23ADF23A4495D7E9EBB8A253B896
              7F08BFBDD88D73995BF1D3B3B50814ADC2B1344B1C79BA043F3E9E03B707C670
              B8AB0BFBBB43B1297E206CE3FAC026AE376CA5C4B671BD35D8F999E5A17D172F
              0FED8BE5617DB1422E5CCA25D61CE7D2DC11FE7C1F15957D1431B92710FBF22C
              E20B429058F82B128BC2119EE185334F1D71F1F91E5CCDF1436C7E103D7EBF58
              8ABC8ECCF54358A60782D31D204C5D07BF47CBE09D341F6E0993B13DDE088E77
              0CB1356E0436DFD6C3C65BC32088D5C6BA1B1F61ED8D3E58D7EEDD0FF3D7E7FA
              09BF3ED70F5F9FEF876FE442A49686F4837D94198253DDF173AA3B42453F22E2
              F92144661D434CCE297ACC2761158E3CB0C6A9C7DB1022F2C4E54C3FDCC80D7A
              C7952C3F5C48F74450CA36043CB4C681C415D873670176C44EC5E698D15817A9
              8B5597FB617D942ED647EB626DD410ACB9DA17ABAF9289905A13F937213B3F63
              71A6FF4D8B33FD6171B63FBE940B96FA4AC626C21801F737E3ECE3DD0879EA8D
              30D141FCE3B6255CAE2F82579C25FC12AC71F2E1369C4BF5A4229EF94B3DF7C7
              2599F34F3DA99F1E6DC3E1FBD6D877D712EEB10BB1ED9FD36017F919BE8FD005
              9D84D0BE58193E002BC3FB5364122CDBDD64E767169D1CF06CD1C90158F493D4
              62E2144BD000589D37847FFC46043E7082E3D5CFB1E9D20CEC885E04E76B8BE0
              79D312BEF136087CB01D3F3FD9DBC12F72297B214CDA8E43F76CE0754BDA3C61
              1F391D3697C66055A81EE8249C934EC1D290FE8A69209320F39C9D9F997F4CBB
              7AFE316DCC3FAE8D45C2A158241C822F02B5A905D4402C104A2D3DCDC38A6003
              2C3DF309BE3B6F0CBBF09970BABA081E312BA983B76D712C613B759C48ECC827
              CE169E375652A479B2096B43C7C1F2BC3EE814C8282641360DF249F82AB87F75
              87F073FC0769CEF11F04EAF02058048EC0FA73336179DA18F30386E2F32383A4
              8E4ACD23020661C9493EAC8227C0E6C22CD85E9C09C788BFC33DCA0AEED156D8
              7F53D02E568003942DB5FBDAB7D4F6CB8B69F304D988656779A05320F7FE69D0
              543430F3E0E01E330F0E06E53318F30FF3B02E780ED6FD3C07D6BF7C8EE52727
              60AEDF70981F1A4CCD26FCA4FE7E7C242C4F9960FDB959947D9805ECC32DB0EB
              8A55BBAB5670958BB4C2D65F2D289B9059B479B2096433E80428F9E2B812E549
              904E438F0E4F61AAF790BAA9DE433075DF10CC3AA00BAB933360F5D30C7C777A
              2EAC831760DDD9F9F8EA9831A6EF1F8219C481760B0E1B60D909137C7FC69CDA
              74C1A2A38B16D82C172AB5F66773ACFBD99C364F36816C86620A64E61E56229F
              02A9BA0EE14999ED199A69B66728CC3C8762F2DE6158163015968133A9D527E7
              520BFDC662CA3F864A797534CFD7005F079850AB4FCDC61A6541B3F19DDC69A9
              6F024DB034D084362FDF08C514C8CCF251E23B18E6ED32D9F91913D7E1B74C5C
              87C3C46D384CDD8663E141132CF19F462D3F6A8EA547666092C7704CDC3D0C93
              088F8E48F3737E34A4BE3C6CAAF01571A4A325474CF1F941434A7913E8042899
              B64FC98F4330BDDD2D767E66DC0E9DA0713B7430CE5907C6CE3A98EE618485FB
              2753163ED331D76B3CC6BBE85013885D1DD1E66566797D0A7365DE72A360BE4F
              AAB38DA013A0CC533611742A3A0862E767463BE87E33DA4117A31D75F199A32E
              4C9C47C2DCD3849AEF3505A63B4762CC765D6A2CE1D4116D5E4EB6097213DD46
              60929C7B3B336277BBC91E9F74D80832090AEEC331911A467CC3CECF186ED2EB
              69B849AFD970B31E46C998ED1C8B196EA698E16A0A237B7D7C6AAF4719115B3B
              A2CDCBC9368118BF838FF1CE7C4C763592726B3785C574D7084ABE11CA9B60BC
              5307E3A59AC7EFD4E9C9CE4F8B2FD08FE60BF4C1DFA08F911BF4317AB3012639
              8D87C9F6B11869A74F19101BDF65B849AFDD663D8C75184999388D86C98ED198
              B66B82946BBBE9845BBB492E4694B1139F926F02B54D1763A4A2D9B915C517F0
              BEE70B78901BB9E113186F1D83CFB67CAA38D6357D05A34D0630DA6C006387CF
              60B6C3849AE13A4561A69C5B4753764EA0266C1F8D315BA51B209F86515BF4F0
              A9D40FECDC8AE20B78DDF8025EAE7230433B3E3EDD68D049E0CE196D32A448E3
              939C4C31DD652A35C7DDFC3F9AEE32859AE46402E3AD9FD14D20C8345076FAB9
              23EDF4BBB1737728BE80B7821D8A3C09F6B1AEBC2FFCC2BD5F74A9BD09E935E4
              7AB20E6BF356B0F3BE537C014F852FE03D6207FB105D859787FC6A9F4597941B
              516E42A90192E9C3FE56CA17F0CCF8025E0B3BE0FB74363AECF02B7C9675A9B3
              264CB78D97AF4FB298B173BEB7F8029E0D3BE4FB74165EDE803CFC6A7FAB2E29
              3741AE9BED360B469B47C9D7B761E7FBA0E20B7801ECA05DE9AC81CEC2AF0BF8
              E11D9D3531DE61AC7CED0076AE0F2EBE80A7C617F062D8613BF3210D90B07642
              DB77C89B903730D5D94CBE2EB9F79FFBCF40591381ECC06CBFA701FBA02D0ACA
              0D2C3FB81493774C94AF49EEF9E7C22B175FC01374F5C1FEBDE177046F579037
              B1E6F02A4CDC3E81AC47EE2160DFFF4F55DFBE7D391A1A1ADDF457EBCC1E61AB
              9FC66E8020DFEE7E4F1372B681D698E73187FEC0246BEBAFD299ADAEAEDE4D53
              53B3EBBF817E68E9E8E870545555D5198621BF3C7DC4304C3FAE3A475B67C5B0
              2D236CF48B3B6B6282E3384CDB39E5BD0D6C10DAC2EAD04A1A9C7CA7216B9135
              C9DAE41EB27BF5E47038EAFDFBF7FFE38D686A6A921FDB5A0CC3F4210F826198
              810CC30C21BD75FFB8DB289D6543F7F0D6EA25F305BC36E5460CEC4660CC1623
              98381AD30F24F99638DB6D266DCCCCC9948E1CB9865C4BD6206B9135656B937B
              907B917B6AA9A8A87467E7FAE0E2F1782ADDBA75230B289E8072130CC3E8938F
              470F5DAD4943BF1CECACBF46E7DA276BF54423ACF54B47D8EA2B9A225F9363E4
              3D720E39975C43AE95ADA11C5EF104B85CAEBAB6B6F61F7F02F21A387020474B
              4B4B4D55555543454545DE0CD9A5010CC390C73E98619861B2207A2414474D85
              D77B542F13827C2D0B4ADE23E79073C935E45AB206598BACD98BCBE56A92CF40
              9F3E7DFEF8FF4EFEA7EAD7AF9F8A868606574D4D8D34D59DCBE56A70381C2D0E
              87D383C3E1F4545151E9DD05F21E39879CABC1E572BB9335B4B4B454B5B4B4FE
              BAC0FFCFF56F46367911644345C80000000049454E44AE426082}
            Proportional = True
            Stretch = True
          end
          object Image7: TImage
            Left = 6
            Top = 43
            Width = 18
            Height = 18
            Picture.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
              0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
              FC494441546843D5DA095494F5DE07F0DF0C20B831DED2A8C126330DDF704CCB
              B62B5656968AD7BC794CC5F4DED20AEAD5EA964636B90B099A1B226EB8800808
              2E886C2A32D8B023283B82EC8BEC33300C8BF9BDE7FF3C33CCF008A576DFF73D
              EFEF9CCF11E179FECFF7F79BDF20E720D17FBAD26041691849697899D230578F
              7DCC3E6721BCFCFFBE52EF5A52EADD1994867D9486524AC31D4A03FAC1BEC6AE
              61D7B27B2C85C7FDEFD5AF9D7252750690AA534DAA4E5042975162B751127307
              946CF01B28A5879A52EF0650EA5DB9F0F8FFB98A6D93516CDB118AD5DEA12B5A
              F4886B3752323A5EBCDED50EA35F0D3AC135AFEABC43AACE2394D025133EEE3F
              5791CD6614D9BC81A29A7514D5024EB491E5250DEC13DA30E39A16CB723BB022
              9FB7344707C74C1DA6A4B7E3B9A4768C54B54312AF05C5B6F17A0F414771ED1B
              28AEDD4CF8F83F57E7EA2574AEFE029DAB0785310DBCF30D782EAE05DFE46811
              52D385A8FA2E9CAAE9C2B1CA4EEC2DEB804771073C6E75604D810E2BF3DAB12C
              BB1DF332B49899DE86F1BF6AF0C4154DAF21508CDAE0025D544B84311EAE82AB
              C7D0A9EA5C3A550D3A55030AE18D8D6AC0AEA27628EBBB38AAC66E5CAAEBE244
              D476E26465070E95EAB0BB58874D055AB8E66AB122AB0D4BAFB562617A2B6625
              6BF06E9206F6CA16585E68E48641E18D46171A73E942D318619C072BFFB2B1E4
              5F564F27CA61601E588195E92DB8DEDC851B2DDD9C1C7537F235DD486BEA82B2
              AE13176B3B115AA9835FA90EFB8BDBB1ADA00D1B735BE19AA5C117D734589EAE
              C687C92D9897D48277AE36E3C5D8260C0FAF039DBE6D7486A9ABA733756385B1
              EEAF7C8B25E45B9C4BBEC5A023B7388F0494615BB61ACADA0EDC68EE4269DB1D
              946BEFA0527B0785AC81C64EA85803353A8457EA105CD68E63B7B4F02A688567
              5E2B36666BB02AA305CB939BF0497213E65D6DC4DCAB0D98165B8F4951B7F1F8
              D91A8883AA408195A020A68AC9A5E0AA075CA77DF966E4931F413E05E0EC2FC0
              23478B70285F0D654D3B6E3475A2B4B51BA655DD7E07C59A6E64377521A5BE03
              09B73B1053D58EB0722D824ADA70F8662BF6E669B03D5B8D55694DF83AA5119F
              A81A302FAE0E73AFD4615A742D26855763644825CCFCCA407EA520EECF32907F
              5904F9973DC01B7B57F666DA9D0D83213E7958975C87804235CE97B44259A5C5
              8DC60E94B776A3B2AD1BD5DA6E14ABBB90DDD88994DB3A24D4EA1057DD8EE80A
              2DCE95B622A0488323056AECCB6DC1B6EBCD50A4356065423DBE54D56149DC6D
              CC89A9C1EBE1559870BA02B2C0528CF02F8188BDF287F5D8C7BEC59B8531FB2E
              CF8C51E499D141DB3240DB3239CBA22BE095D18080FC669CBFA581B2B20D398D
              1DC86FEA446173278A5B982E643774E05A9D0EA9B77548AC69475CA516D1E56D
              38734B83C09B6A1CCB6F814F76337E4E6FC09AA43A7C195F8B2597AAE174B10A
              B3C22B30E57419EC034B203D7613C37C0B41FBF2793E4C4107ED2F18258C7B6F
              6D49F1A72DA92037DE6BC7F2E09E5803AFF43A04E434E17C510BCE17A9A1AA6C
              4372B51669B55A64D6B523BB5E876BB7DB9155AF43669D0E89D55A8EB2A20D51
              251A8415AB1172B3053ED71BE195D900B7943AB85EAD854B6C359CA22A30EB6C
              29A604DF82BDDF4D480FE6C3E6601E06EECD05ED326E02EDC9F117C6ED5D6B13
              26D1BA84DF685D22687D2206BBA560F5C532AC89AD80FBAFD5F04AA945407603
              CE173623AAA805974AD4509669A0AA68454A551BAED56A91CA8257B57192ABB4
              1C65792B2E956A1051AC865F4E23370CB7C41AB8C655C125A61C4EE74B302BA4
              08534E14C2DE370F52EF2CD87867E1913D5910715BA0DF86ED99BFD1F6CC49C2
              D8C6725586D00FF1E0AC89C7CBDE99703E5B843531A5705756C05D5909AFA41A
              04DCA8C7A9EC469CCB6B424461332E16B720AE548D84F256C495681057A24662
              452B922BF9C65883ACD133F9CDF0BBD100AFD45AB8A9AAE17AB9022E91A5703A
              538C59818598722C0FF6FBB320DD95099B9D1918BE230303B7A6F76C03B9A731
              21C2D87C7D7B79207D7B594BDF5D067D17CB79E740269C430B386B226FC1FD4A
              19E740720D8EA5D7E264661D42B3EB119ED788989BCD88BBD5C2492CD720A95C
              83B85BAC290D94256A5C2A6E4150563D0EA4D662BBAA1AEBAF9463757429565C
              28C1F2B34558105C88197EB978F56016EC7667C2C63315C3B7A641E29E0AD186
              246E2388FDB921494B1B92060AE313AD889E432BA2412B9918D05731107F7D11
              AFEF4E8573701E67CD85228EFBA552FC12578EBDAA4A1C4AAE865F5A0D82AFD7
              212CA70147536BB04755014F6539BC13AA70E25A2D4E6430B7B9BFB301B84616
              C3E54C219C4EE6C1F14816DED89F89D7BCAF61B25706ECB6A7C2667322866F4E
              C0B00D3C8B9FAE82D65C05FDD8638E303ED1E7E187E9F37090F3059E0B13C179
              D92301CE27B3E17C32076BC20A391B238BE071B104BBE3CAB05F55813DCA727C
              159A0F97A05CB88615C2FD6209BC7FADB887FBA512B886DF844B481E9CFCB2E1
              7828130E7BD220F74C826C930A23D65DC5F0B5F19C613FC563E88FF1B0748D03
              AD8A05ADBA627058189FE8E3B3D5F4F159D027CC39D03213CBC3205F1787C507
              AFC1D9FF06E79BA01CAC39938F756105F8F8682666EF4D85D3E10CB80464C1F5
              4C3EC73DAA18EED1BDB99E2D80EBB902B804E6C0E9C87538EE4B87C38E64C8DD
              5490AD5542B2FA32442B6330F8BB4B90AC8EC5D055B118C8D6FAAB18D0D7170D
              AA7B875F1C3290168780F311130A5A6262E969CE53FF8AC2A27DA958EC93864F
              7D33E07C2C130E5BE2796E57E1B833094EFBD3E0E2771DAE21B9BC5083BC1E2E
              276EC0E9603A1C77A7C0C143C5916F5042F6C36548BE8E06BF09E130FB220243
              BE8AC6A0AFA220FA2212F44584894893F7C1FC93A369FE49703E0CE42D608278
              0B0D8261E31C06478FAB98EE160FE997E190ADB800F9F73170D81807474F15C7
              C93B052E473278470D327B38F9A4C2F1970438FE92C8352F575C86ECDB6848BE
              B8006E0B4C3641BC2C0C169F9D87687918B70926461B1B78DFCF81DEF70367AE
              1F2CE79F84E88313A0BFFBF3D8C706F34E60E847A760B9300892A5A720733E07
              F9BF2220FF36120E3F5D82A3BB128E3FC7C36977A2892438ED316203601CD6C7
              72CD336C10924FCFF15B60BA091F8542B4F434C7B0097A0EC60666FACEA799BE
              E0CC3A82C7169D84DD67A731C22910A2D9C740B38FEA1D03FDCDE03868CE7148
              160642B62C14F295E7390EAED170F8211A8E9BAEF036EB6D89EBE1F0630C47FE
              4D04D73C1B021B46CF16709BD0C736F46C02B70DF38D0DBC7D6001BD7D009C77
              0EE0D10FFC30EE9353B05F1E02BB8F833162BE3F44EF1D06BD7B08F41E739837
              832799E707D9D260C85DCE701C56450844C261B589EF2321FFEF300E6B9E0D81
              0DA3670BF49B4073FD797D6DC2072716181B98EA3D95A67A83F3BA37AC671CC6
              18A7008C5B7212F6FF0882FD3F8361B72410C3661F014DF3014DDBCF7BCB4832
              E728648B0238F24F4320FF3494F799DEE7A77B912D09846C4910D7BC61103D5B
              C06D02BF0D1C47C6B0053DDB30D5D8C02BBB9EA1577681F3EA6E0C7AD31B63E6
              1FE78C5BE88F718B78D6D30F80A678E9ED05399898EA0DC98C431CD9FCE390CD
              F7EBED437FA305FE90CCF685840DC464083D5BA0DF047AE7206FBA1EDB00A367
              8C0D4CDA3E88266D07E785ED307F69279EFEDB61CE98B9BE1833F70864B30F81
              26EF00BDC4ECE4BD6CC23080577641F2F67EA377F4A61B1C80E45D9341088660
              BA09F4FA3EDE1B7A6FFA981A646C8095FDD63AB2DF0A1ACF7840FA963764D37D
              F0F48CFD787AE601FCC5610F688227E879661B6FA209C300F443A0177EE1BDA8
              C79A37E086A01F443F43A057F96DE0BCC6EC01FDB5475DEFF0ACC66E3E4E6337
              839EDDC291BCB80DD2A9BB217BD30BB2695EB018FF33689C3BE8BF0C7E063D67
              82356FA01F0247AEC79A37E086A01FC4C30DE1B8303ED153EBE7D153EB41A398
              0DB018BB09D2577EE1D8BCBC1D347A23EF1966136F8C09D6BC817E081CBB2DB0
              946F85E504030F583E6F62A2A7D1A46DF73B8479C2F84452C510922A7464AB00
              D9FEC47964BC1B6C266EC5B0E7DC4023D7829E3458079209B0E60DF443602CED
              3673AC276C357ADEC003D6138D2CEDDD39FC104C0661C7B881C6717434CE6D88
              303E5F52451849153018F0D43A0C1FEF8641CF6CE8F9DC7DB155C0F2E90D1C6B
              167EDC663CF6FC56DE44531E786C9291B5BD3BC772EC6658B206F443A0A7F5F8
              2D0813C6369654F11A4915774DC30C1EB311966CA2C290BF835DCF583FBB098F
              C9DD394F4EF6FC43866BD97DDC192CB47E1B6824B3F62E8D5CFB9A3076EF922A
              424DC3886C7F82055B913E82F64518DE106ECC5F77FC21D3467A9AE83DBC5061
              DC7B4BAAB023A9A25B18EC7EFD5EF8F1D3F6F4ABBF264C86C732D909E3F65D52
              C50E61B0FBD15F7843C8176778F7CBB411C3BD23E4EE10B3F5E1CFDF218CD97F
              49150348AA500A03FE9EBE5647187ECAFB07FAD5571343C66C349CCFB20C10C6
              FCFD922A869354714B18B43F7D8537346008FFD67CDF7E9936C1EEB37DC1C370
              36CB305C18EFFE4AAA909354A11686ED4B5F0DF4157EE6E2E3F71036F1ACC34E
              C3EAB067FFC9DF9F49151348AA28110616BA9F0658D8BF2F0BB887A109769DDD
              D49D3067FF58F2CF9C208CF37025558C20A9225E18FA611B58E812D4C3B481B1
              537670DFB6F5CF1A218CF150656B6B2B1E3468908578C8646B7AE2FB7D2455DC
              118667DFEA1E24FC3FBF0EEDC1FECEBECEBEE370673FF1FD3EF62C2B2BAB01D6
              D6D662619E072A0B0B0B2B22623F770C2322F646B2A16173DFA0C757470B9B60
              3BCB7EE46041EEA78905CE7C70762D77063B939DCD9EC13F8B3D7388582CB6B2
              B1B11109B3FD610D1E3C98FD46643011B15FEF3CAA3FD896FDDC4A44A3E92F1F
              2CA2C7BF8BA7277EECF58F1E5B014323B2973C31EEF55D5C139367ECC30BEF79
              63E2F4BDDCE7D9CF59DCBDEC0C76163B933F9B3D833D8B3D933D7BB048243217
              E6BBAFB2B2B262FF15A0F72BC03F80FD429A3D702C593E33991E5DB28A6CBE89
              A4277E6C15BE32F760D7B06BD93DEC5E76067F163BD310BEE715303333B3B2B5
              B57DF057C050A3468D12B1F7005B27B1586C68864D87BDC91E676F71227A523F
              BD5134503E89248E33E9D1C5FFA0119FAEE6B08FD9E7D8D7D835FCB5EC1E762F
              3B839DC5CE1C261289869A9B9B0FB4B2B2B2B0B1B1F973EF81BE6AF4E8D1A2A1
              43879A595959999B9B9B0F6013128BC503C562317BA9878844226B914824E987
              B5582C1ECAAE158BC583D8BD666666032C2D2DCDD9990FB5EBFFDFEBDF64058D
              11E7AE1B4C0000000049454E44AE426082}
            Proportional = True
          end
          object Label8: TLabel
            Left = 27
            Top = 64
            Width = 70
            Height = 13
            Caption = 'MANUTEN'#199#195'O'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Image8: TImage
            Left = 6
            Top = 62
            Width = 18
            Height = 18
            Picture.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
              00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
              097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
              72650041646F62652046697265776F726B732043533571B5E336000003A14944
              4154384F75945B68936718C79F2F87E6CB174B8CC664353D24561B4893C65422
              0A6E18B008F50016A1DE0881217A235E2882F58068195E4FBCA84DD34893D46C
              25ABCE6E95A8ADB45912375C530AC5DA9266D8ADD6AEB6A4696D13F71FDFB71A
              12EA5EF85DBCCFE1F73E170F2F01A0CFE2769741AFBF86D2D201281449E8F503
              A8AABA068FA76C5D2D40EB020024CB3A5DD332516255A542A6BA1AD9DA5A64F5
              7A64390E99A2A244A6B2B289AFFB5F51F6FC79F5DF7279745EA5C2CAAD5BF838
              3A8A8F6363C80E0C603510C0CAD5AB58B2DB919248B0B869531467CFAA3F2792
              4E715C74BAB41499A121F0E79F741AD9F171646231ACF4F460D9EDC6E2952B78
              BF6F1FDE894498DDBC398A745A5A204A54545C9C90CBB1D8D585ECCC0CB26FDF
              223B3D8DCCE424564746F02112C152308885E666BC6B68C01B9D0E7F10E1AF1D
              3B2EE644EF5B5AB4C30C934C1E3D8AA56814E970181FE27141924924B03A3686
              E548040B3E1F666FDCC09F8D8D983018F04A24C26B8E4BA65A5BB58268D86ABD
              1425C26F5BB660EAE64D2CF4F622F5FC39E60201CCDCBE8D39AF17B32E17DE5C
              B880892347306AB16058A5C2EF0C83219108AFACD64B82E885D93CD84784A744
              E8178B3171EE1C5E9F3E8D618703E367CE60B2A909C9CB97317EEA1446F6EFC7
              AF1A0DC244F885081122C4CDE641411452ABA7421B3722B27B371ECBE5F88908
              21B91C119B0D2FEBEB3174EC18E20D0D7859578788C9846732199EAC3DFC8C08
              E192922941F4F3B66DF16E8E43F4F8710CD6D521C8300812E1915289D0F6ED78
              6A340A3C3118F08865F190083FF2F935FA8DC6B8207A6832DDF1320C7A2C163C
              D0EBE125827F8D4E86414024FA0F2281EFD6F89E085D0C83C7D5D5770451BFD3
              59E396C9E63D0A05DA6532B888D09687472C468742012FCF860DF0B22CEEF171
              22F858763EEC74D6E4F6C8ABD3B95A8870370FFEDE2693A143AB45A75E8F4E83
              41C0A7D3C1535C8CBB0C03DFD6ADAE8285EC3B7952D75E5C3C972F734924E8D0
              6810A8AA42B0B6163FD8ED025D6633BC2525F0289573A113277405229E077BF7
              7ED9AE50A43EC9DC1C077F450582361B7A0E1C40EFA143E83D7C18DD763B3F49
              2AB873E7579F7A0B443C818307AD6E8D26D62A91C0CDB2F09795A19B5F8BFA7A
              F43536A2C7E180DF688CDDB7D92CF97D0512866158229217391C5F34D7D47CFD
              AD567BBFADBCFCC5BDF2F251FFAE5DB1368BC5FF8DC9E4A4CA4A351149C56271
              EE2B5937119F24A2A25CC1F5EB4A96E334B4678F3217239248A552517EDFBF9B
              66DA4F703AE9230000000049454E44AE426082}
            Proportional = True
          end
          object Label9: TLabel
            Left = 27
            Top = 25
            Width = 28
            Height = 13
            Caption = 'LIVRE'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
        end
      end
      object pgcDetalhe: TPageControl
        Left = 190
        Top = 2
        Width = 1198
        Height = 230
        ActivePage = tsReservas
        Align = alClient
        MultiLine = True
        TabOrder = 2
        TabPosition = tpBottom
        object tsReservas: TTabSheet
          Caption = 'Reservas'
          ImageIndex = 3
          object Panel1: TPanel
            Left = 0
            Top = 0
            Width = 1190
            Height = 204
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlHospedes'
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            object cxGrid1: TcxGrid
              Left = 2
              Top = 2
              Width = 1186
              Height = 200
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxGridDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMHospedagem.dsLISTA_RESERVADO
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'HHOS_SEQUENCIA'
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                OptionsCustomize.ColumnsQuickCustomization = True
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
                object gridItensDBTableView1GridDBTableView1HOS_DT_CHEGADA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_DT_CHEGADA'
                  Width = 71
                end
                object gridItensDBTableView1GridDBTableView1HOS_HR_CHEGADA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_HR_CHEGADA'
                  Width = 70
                end
                object gridItensDBTableView1GridDBTableView1HOS_DT_SAIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_DT_SAIDA'
                  Width = 71
                end
                object gridItensDBTableView1GridDBTableView1HOS_HR_SAIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_HR_SAIDA'
                  Width = 70
                end
                object gridItensDBTableView1GridDBTableView1HOS_CLIENTE: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_CLIENTE'
                  Visible = False
                end
                object gridItensDBTableView1GridDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                  Width = 505
                end
                object gridItensDBTableView1GridDBTableView1HOS_PESSOA_RESERVOU: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_PESSOA_RESERVOU'
                  Width = 172
                end
                object gridItensDBTableView1GridDBTableView1HOS_TELEFONE_RESERVOU: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_TELEFONE_RESERVOU'
                end
                object gridItensDBTableView1GridDBTableView1HOS_QTDE_HOSPEDE: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_QTDE_HOSPEDE'
                  Width = 66
                end
              end
              object cxGridBandedTableView3: TcxGridBandedTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                Bands = <
                  item
                  end>
              end
              object cxGridLevel1: TcxGridLevel
                GridView = cxGridDBTableView1
              end
            end
          end
        end
        object tsHospedes: TTabSheet
          Caption = 'H'#243'spedes'
          object pnlHospedes: TPanel
            Left = 0
            Top = 0
            Width = 1190
            Height = 204
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlHospedes'
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            object cxgrdHospedes: TcxGrid
              Left = 2
              Top = 2
              Width = 1186
              Height = 200
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwHospedes: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMHospedagem.dsLISTA_HOSP_HOSPEDE
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'HHOS_SEQUENCIA'
                    Column = cxgrdbtblvwHospedesHHOS_CLIENTE
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                OptionsCustomize.ColumnsQuickCustomization = True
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
                object cxgrdbtblvwHospedesHHOS_CLIENTE: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_CLIENTE'
                end
                object cxgrdbtblvwHospedesCLI_RSOCIAL_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                  Width = 301
                end
                object gridItensDBTableViewHospedesHHOS_PLACA: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_PLACA'
                  Width = 73
                end
                object cxgrdbtblvwHospedesHHOS_DATA_CHEGADA: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_DATA_CHEGADA'
                  Width = 80
                end
                object cxgrdbtblvwHospedesHHOS_HORA_CHEGADA: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_HORA_CHEGADA'
                  Width = 77
                end
                object cxgrdbtblvwHospedesHHOS_DATA_SAIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_DATA_SAIDA'
                  Width = 74
                end
                object cxgrdbtblvwHospedesHHOS_HORA_SAIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_HORA_SAIDA'
                  Width = 72
                end
                object cxgrdbtblvwHospedesHHOS_USUARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_USUARIO'
                  Width = 46
                end
                object cxgrdbtblvwHospedesUSU_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'USU_NOME'
                  Width = 97
                end
                object cxgrdbtblvwHospedesHHOS_DT_LANCAMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_DT_LANCAMENTO'
                  Width = 120
                end
              end
              object cxgrdbndtblvwItensPedidoBandedTableView1: TcxGridBandedTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                Bands = <
                  item
                  end>
              end
              object cxgrdlvl1: TcxGridLevel
                GridView = cxgrdbtblvwHospedes
              end
            end
          end
        end
        object tsProdutosConsumidos: TTabSheet
          Caption = 'Produtos Consumidos'
          ImageIndex = 2
          object Panel2: TPanel
            Left = 0
            Top = 0
            Width = 1190
            Height = 204
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            object cxgrdProdutos: TcxGrid
              Left = 2
              Top = 2
              Width = 1186
              Height = 200
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwProdutos: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMHospedagem.dsLISTA_HOSP_PRODUTO
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'HPRD_SEQUENCIA'
                    Column = cxgrdbtblvwProdutosHPRD_DATA
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'HPRD_QUANTIDADE'
                    Column = cxgrdbtblvwProdutosHPRD_QUANTIDADE
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'HPRD_VALOR_TOTAL'
                    Column = cxgrdbtblvwProdutosHPRD_VALOR_TOTAL
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                OptionsCustomize.ColumnsQuickCustomization = True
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
                object cxgrdbtblvwProdutosHPRD_SEQUENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_SEQUENCIA'
                  Width = 28
                end
                object cxgrdbtblvwProdutosHPRD_DATA: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_DATA'
                  Width = 76
                end
                object cxgrdbtblvwProdutosHPRD_HORA: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_HORA'
                end
                object cxgrdbtblvwProdutosHPRD_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_PRODUTO'
                  Width = 72
                end
                object cxgrdbtblvwProdutosPRD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Width = 311
                end
                object cxgrdbtblvwProdutosHPRD_UNIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_UNIDADE'
                  Width = 53
                end
                object cxgrdbtblvwProdutosHPRD_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_QUANTIDADE'
                  Width = 73
                end
                object cxgrdbtblvwProdutosHPRD_VALOR_UNITARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_VALOR_UNITARIO'
                  Width = 70
                end
                object cxgrdbtblvwProdutosHPRD_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_VALOR_TOTAL'
                  Width = 70
                end
                object cxgrdbtblvwProdutosHPRD_USUARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_USUARIO'
                  Visible = False
                  Width = 56
                end
                object cxgrdbtblvwProdutosUSU_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'USU_NOME'
                  Visible = False
                  Width = 146
                end
                object cxgrdbtblvwProdutosHPRD_DT_LANCAMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_DT_LANCAMENTO'
                  Visible = False
                  Width = 131
                end
              end
              object cxGridBandedTableView1: TcxGridBandedTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                Bands = <
                  item
                  end>
              end
              object cxGridLevel2: TcxGridLevel
                GridView = cxgrdbtblvwProdutos
              end
            end
          end
        end
        object tsHistorico: TTabSheet
          Caption = 'Hist'#243'rico'
          ImageIndex = 3
          object pnl2: TPanel
            Left = 0
            Top = 0
            Width = 1190
            Height = 204
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            object cxgrdHistorico: TcxGrid
              Left = 2
              Top = 2
              Width = 1186
              Height = 200
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwHistorico: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMHospedagem.dsLISTA_HISTORICO
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'HHOS_SEQUENCIA'
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                OptionsCustomize.ColumnsQuickCustomization = True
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
                object cxgrdbclmnItensDBTableViewHistoricoHOS_APARTAMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_APARTAMENTO'
                end
                object cxgrdbclmnItensDBTableViewHistoricoHOS_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_ID'
                end
                object cxgrdbclmnItensDBTableViewHistoricoHOS_DT_CHEGADA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_DT_CHEGADA'
                  Width = 77
                end
                object cxgrdbclmnItensDBTableViewHistoricoHOS_HR_CHEGADA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_HR_CHEGADA'
                  Width = 77
                end
                object cxgrdbclmnItensDBTableViewHistoricoHOS_DT_SAIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_DT_SAIDA'
                  Width = 77
                end
                object cxgrdbclmnItensDBTableViewHistoricoHOS_HR_SAIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_HR_SAIDA'
                  Width = 77
                end
                object cxgrdbclmnHOS_VALOR_DIARIA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_VALOR_DIARIA'
                  Width = 83
                end
                object cxgrdbclmnItensDBTableViewHistoricoHOS_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_VALOR_TOTAL'
                  Width = 83
                end
              end
              object cxgrdbndtblvw1: TcxGridBandedTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                Bands = <
                  item
                  end>
              end
              object cxgrdlvlHistorico: TcxGridLevel
                GridView = cxgrdbtblvwHistorico
              end
            end
          end
        end
      end
    end
  end
  object rolCalendario: TJvRollOut [1]
    Left = 0
    Top = 37
    Width = 22
    Height = 562
    Align = alLeft
    ButtonFont.Charset = DEFAULT_CHARSET
    ButtonFont.Color = clWindowText
    ButtonFont.Height = -13
    ButtonFont.Name = 'Tahoma'
    ButtonFont.Style = []
    Caption = 'Calend'#225'rio'
    Placement = plLeft
    Collapsed = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ImageOptions.IndexCollapsed = 12
    ImageOptions.IndexExpanded = 12
    ImageOptions.Images = ilOpcoes
    ParentFont = False
    TabOrder = 2
    ToggleAnywhere = False
    FAWidth = 209
    FAHeight = 606
    FCWidth = 22
    FCHeight = 606
    object cxdtnvgtrCalendario: TcxDateNavigator
      Left = 21
      Top = 1
      Width = 0
      Height = 560
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      Styles.Background = cxstyltitulo
      Styles.Content = cxstylcalendar
      TabOrder = 0
      OnClick = cxdtnvgtrCalendarioClick
    end
  end
  object statPrincipal: TStatusBar [2]
    Left = 0
    Top = 599
    Width = 1425
    Height = 21
    Panels = <
      item
        Width = 450
      end>
    Visible = False
  end
  inherited pnlTitulo: TPanel
    Width = 1425
    Height = 37
    Caption = ''
    ExplicitWidth = 1425
    ExplicitHeight = 37
    object btnConfiguracao: TBitBtn
      AlignWithMargins = True
      Left = 1387
      Top = 5
      Width = 33
      Height = 27
      Hint = 'Configura'#231#245'es Pedido de Compra'
      Align = alRight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        B6080000424DB608000000000000360400002800000030000000180000000100
        08000000000080040000120B0000120B000000010000A7000000004E0000FF00
        FF00A883740068774E0017B32D00EAD0D300005D8C0016C3F000ABC7A600699E
        5D0099999900008D000047DF7600BAEBF40067CCE1002ED86C0018843000A4A4
        A400CCCCCC0066FF990022AADA00F6F6F6003AB6E1003A612300038123008484
        840031C0550080C1C9004FED85004BC4F80058844900C6A4A1000FAE1F001FA5
        7D0012640A0037B5970018C7FA008B8566005ADEA9005FCFAE00D3CEB700D5D5
        D5001582510003A20A0035CE7A0007712A00C7F4FC00EEE4DE0022BB440076DD
        F90049EA7A001E7A2000AAE6F5003ECA860099999900FFFFFF0004821B0056C7
        EA0050C98D00BDBDBD001BA735007C7C7C008C8C8C0018AB4900ADADAD005CF7
        8E0031CA5C0028B5E7001A8D2400AAA1910000660000C4C4C400DAF4FF0050BC
        DC007FE0F90064D5F50017B53C00B5B5B5001FD9FF00DDDDDD000099000007A1
        23002AB18B0031B265006FD8C500EEEEEE0047E0FF00168D30000AA914002DC2
        E3002CB74B000B964F0000669900D6F8FF0043E07D00155B07006CFFA9003BD5
        70004BD68E0054EF89007ED9F00031B2DD00086F0B00ABF1FE001EB5EE005CF7
        9200005A0000086E3A0036B7EE008AE9FF0024C148002360130049C1EC0038BC
        890026C3610049E58300E6E6E60039DC760018AA220069E6FF0013861B002A85
        28001EBB3B001ACEFC00127F36000AA6150052F78C003DBBE9002AC454000066
        99008C796700049B0B0033CC6600CEF4FE006AA2640027ADE30045612900058E
        25001F875E0042D788001685260021943100B7F1FE00006600005CFC960019B4
        300021DBFF00D6FCFF0021C246002CB4EC004DD8960043DA84004ADE7B0050E0
        FD001EBEEE0036D46D001EC4F70021C2440051E47F001BA53900E1FCFF0021B5
        3A006BFFAD0032B5E300075E020042DE73001CAC2B0000000000000000000000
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
        0000000000000000000000000000000000000000000000000000010101010101
        4646010101010101010101010101010101010101010101011919010101010101
        0101010101010101010101010101464646464646010101010101010101010101
        0101010101011919191919190101010101010101010101010101010146460B50
        5046830B4646460101010101010101010101010119193E3E3E190A3E19191901
        01010101010101010101010146832B2B2B462B50500B38465C01010101010101
        01010101190A0A0A0A190A0A3E3E3E190A010101010101010101010146585858
        5846515B2D46895C1D5C00010101010101010101190A0A0A0A190A0A19193E3E
        123E3D010101010101010101462020202046525C066B6B5C6C5C18465C5C0101
        01010101191111111119403E3E19193E473E3E3D0A0A01010101010146910404
        0446235C995C5C9A43655C5C4A5C010101010101191111111119400A293E3E3B
        3B3B0A0A4F0A010101010101467A7A7A7A464C5C4B564E2468957F39495C0101
        01010101191111111119113E2912473B3B3B4712470A010101010101466E3030
        30463F8A5C77595C5C5C877F5C01010101010101194040404019110A3E4F3B3E
        3E3E3B470A010101010101014680809D531B5C5C67315C78769F5C95165C5C01
        010101011940404040123E3E554F3E3E11110A3B3B0A0A010101010146844294
        3A5CA05D2E64068C3CA65C68A3704B5C01010101194D4D403B0A3737374F3E3E
        11113E3B3B12290A01010101469B848484465C5C2E8E5C7C102A5C9C145C5C01
        01010101193B4D4D4D190A0A15153E3E3E3E3E3B4D0A0A010101010146756161
        61460F715C93345C5C5C4E7B5C01010101010101193B3B3B3B194D4D0A37553E
        3E3E473B0A01010101010101465E5E5E7546965C85855D8E6D77564E075C0101
        0101010119473B473B19470A37373715744F12474D0A01010101010146735E73
        7346545C855C5C0D670E5C5C925C010101010101194747474719120A370A0A15
        15120A0A470A010101010101461C1C1C7346265C5C2C355C5D5C72215C5C0101
        01010101191212124719120A0A4D4D0A370A40110A0A010101010101467E1C7E
        7E46908B9732625C485C75460101010101010101191212121219293B3B12470A
        370A3B1901010101010101014690691313466013416373275C961C4601010101
        010101011929292929194F4F291247470A471219010101010101010146907342
        8D461A0C41139063731C414601010101010101011929124D0A19404729292912
        4712291901010101010101014690331E08088679575A0C411390904601010101
        0101010119293E114F4F4D0A0A1147292929291901010101010101015F6A8282
        1F05372F280979445A9E134601010101010101013D3D40404F153737744D0A0A
        40124F19010101010101010101015F5F5F170345052F28028866464601010101
        0101010101013D3D3D3E11121537743B3E191919010101010101010101010101
        01016A5F6F03255F0101010101010101010101010101010101013D3D1911403D
        0101010101010101010101010101010101010101015FA4220101010101010101
        010101010101010101010101013D3D1901010101010101010101}
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 640
    Top = 176
    PixelsPerInch = 96
    object cxstylcalendar: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clInactiveBorder
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxstyltitulo: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnFace
    end
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 752
    Top = 160
  end
  inherited cxGridPopupMenu1: TcxGridPopupMenu
    Left = 120
    Top = 584
  end
  inherited pmOpcoes: TPopupMenu
    Left = 600
    Top = 104
    object AlterarStatusApartamento1: TMenuItem [0]
      Caption = 'Alterar Apartamento'
      ImageIndex = 8
      OnClick = AlterarStatusApartamento1Click
    end
    object AbriroCaixa1: TMenuItem [1]
      Caption = 'Fechamento de Caixa'
      ImageIndex = 13
      Visible = False
      OnClick = AbriroCaixa1Click
    end
    object ImprimirFichaHspede1: TMenuItem [2]
      Caption = 'Ficha de Entrada do H'#243'spede'
      ImageIndex = 3
      OnClick = ImprimirFichaHspede1Click
    end
    object mniAlterarApartamentoManuteno1: TMenuItem [3]
      Caption = 'Liberar Apartamento Travado'
      ImageIndex = 14
      OnClick = mniAlterarApartamentoManuteno1Click
    end
    object ListagemManuteno1: TMenuItem [4]
      Caption = 'Listagem Manuten'#231#227'o'
      ImageIndex = 3
      OnClick = ListagemManuteno1Click
    end
    object ListagemdeReserva1: TMenuItem [5]
      Caption = 'Listagem Status Apartamento'
      ImageIndex = 3
      OnClick = ListagemdeReserva1Click
    end
    object mniN2: TMenuItem [6]
      Caption = '-'
    end
    object mniAlterarRecebimento1: TMenuItem [7]
      Caption = 'Alterar Recebimento'
      ImageIndex = 6
      OnClick = mniAlterarRecebimento1Click
    end
    object N1: TMenuItem [8]
      Caption = '-'
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 464
    Top = 144
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43375.547463171300000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
    DesignInfo = 8913576
    ImageInfo = <
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0002000000090000000E0000000F000000100000001000000011000000110000
          00110000001200000012000000110000000C0000000300000000000000000000
          00085C3C32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C
          58FFAA6B58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000
          000CAD725EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1
          EDFFF8F1ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000293B02AD5C81
          04FF5B8003FF5A7E03FF597D02FF597C02FF577B01FF567A01FF557801FF5578
          00FF547700FF527600FF537600FF527500FF527500FF253600AD5D8305FFFAF6
          F6FF5C8104FFF9F5F3FF5B7E03FFF8F2F1FFF7F2EFFFA7B677FFF7EFEDFFF6EE
          EBFFA6B475FF547700FFF4ECE7FF537600FFF3EAE5FF527500FF5E8405FFFBF7
          F6FF5C8204FFF9F5F4FF5B8003FFF8F4F2FF597D02FF587C02FF577B01FFA8B6
          77FFF6EEEBFF557800FFF5EDE8FF527600FFF4EBE6FF527500FF608506FFADBE
          7EFFFBF7F6FFACBD7CFF5A8103FFF9F5F2FF5A7E03FF597D02FFA9B878FFF6F1
          EEFF587A02FF547900FFA6B375FFF5EDE8FFA4B273FF537600FF5F8605FFFCF8
          F8FF5E8405FFFBF7F6FF5E8205FFFAF5F3FF5B8003FF5A7E03FFF8F3F0FF597C
          02FF577B01FF567901FFF6EEEAFF537700FFF4ECE8FF527600FF608606FFFBFA
          F9FF608506FFFAF8F7FF5C8305FFFAF7F5FF5C8104FF5C8004FFAAB97AFFF8F2
          F0FFF7F2EFFF587B01FFF6EFECFF547900FFF5EDE9FF547700FF2C3D03AD6086
          06FF5F8506FF5E8505FF5E8405FF5D8305FF5D8304FF5C8104FF5C8004FF5A7E
          03FF597D02FF567B02FF557A01FF567A01FF557900FF273700AD000000000000
          0006C18F7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5
          F0FFFAF4EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B00000000000000000000
          0006C49382FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4
          F2FFFBF5F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B00000000000000000000
          0005C79985FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6
          F4FFFCF6F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A00000000000000000000
          0004C99A89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFE
          FDFFFEFEFDFFFEFDFDFFFEFDFDFFC49382FF0000000800000000000000000000
          000272574DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A
          88FFC99987FFC79887FFC89886FF6F554BC20000000500000000000000000000
          0001000000020000000300000004000000040000000500000005000000050000
          0006000000060000000600000006000000050000000100000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          00090000000E0000000F00000010000000100000001100000011000000110000
          001200000012000000110000000C000000030000000000000000000000085C3C
          32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C58FFAA6B
          58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000000CAD72
          5EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1EDFFF8F1
          ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000000000000000000CB076
          61FFFDFBFAFFD0A27CFFBD7C48FFBB7A46FFB87842FFB67640FFB4743EFFB273
          3CFFAF7138FFAE6F36FFAD6E34FFAB6D32FFA96B31FF4C3115AD0000000BB078
          65FFFDFBFBFFC07E4BFFFAF6F6FFBC7B46FFF9F5F3FFB77841FFB57640FFF7F2
          EFFFB1733BFFAF7138FFF6EEEBFFAC6E34FFF4EDE9FFA86B2FFF0000000AB37B
          68FFFEFCFBFFC0804CFFFBF7F6FFBE7C48FFF9F5F4FFB97A43FFB77841FFF8F2
          F0FFB2733CFFB0723BFFF6F0ECFFAD6F35FFF5EEEAFFA96C31FF00000009B67E
          6BFFFEFDFCFFC1814DFFFBF8F7FFFBF7F6FFFAF6F5FFBA7A46FFB87942FFF9F4
          F1FFB4743EFFB2723BFFF6F1EEFFAD6F36FFF6EEEAFFAB6D32FF00000009B983
          70FFFEFDFCFFC2814FFFFCF8F8FFC0804AFFFBF7F6FFBC7B47FFBA7A45FFF9F4
          F3FFB5753FFFB3743EFFF7F1EFFFF7F0EDFFF6F0ECFFAB6E34FF00000008BC88
          76FFFEFEFDFFC38250FFFBFAF9FFC1804BFFFAF8F7FFBD7D48FFFAF7F5FFFAF5
          F4FFF9F4F2FFB5753EFFF8F2F0FFC79C73FFF6F0EDFFAD6E34FF00000007BF8C
          79FFFEFEFDFFD5A885FFC2824FFFC1814DFFC0804BFFBF7D49FFBC7C48FFBA7A
          45FFB87942FFB67640FFB3743EFFB1733BFFAF7139FF4F3419AD00000006C18F
          7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B000000000000000000000006C493
          82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B000000000000000000000005C799
          85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A000000000000000000000004C99A
          89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
          FDFFFEFDFDFFFEFDFDFFC49382FF000000080000000000000000000000027257
          4DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
          87FFC79887FFC89886FF6F554BC2000000050000000000000000000000010000
          0002000000030000000400000004000000050000000500000005000000060000
          0006000000060000000600000005000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          00090000000E0000000F00000010000000100000001100000011000000110000
          001200000012000000110000000C000000030000000000000000000000085C3C
          32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C58FFAA6B
          58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000000CAD72
          5EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1EDFFF8F1
          ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000000000000000000CB076
          61FFFDFBFAFF726861FF655B54FF635850FF5F564EFF5D534BFF5B5048FF584D
          46FF554B43FF544A41FF52463EFF4F453CFF4E433AFF4C4139FF0000000BB078
          65FFFDFBFBFF746A63FF665C55FFFAF7F6FF625750FF5E544DFFF9F4F2FF5A4F
          47FFF7F1EFFF554B43FF534740FFF7EEECFF4F443CFF4E433AFF0000000AB37B
          68FFFEFCFBFF756D65FF685E56FFFAF7F6FF635850FF60564EFFF8F5F3FF5C50
          4AFFF7F3F0FF564C44FF544A41FFF6EFEDFF50453EFF4E443AFF00000009B67E
          6BFFFEFDFCFF787068FF695F57FFFAF8F7FF645B53FF62584FFF928984FFF8F4
          F2FF8E857EFF584E46FF554B43FFF7EFEEFF52463EFF4F443CFF00000009B983
          70FFFEFDFCFF7A726BFF6B605AFFFBF9F7FF655C54FF645A52FFF9F6F5FF5E54
          4CFFF9F3F2FF5A4F47FF574D45FFF7F0EEFF53473FFF50463EFF00000008BC88
          76FFFEFEFDFF7D736CFFFBF9F8FFFBF9F8FFFAF8F7FF655B54FFF9F7F5FF6055
          4EFFF9F5F3FF5B5048FFF8F2EFFFF7F1EFFFF7F0EDFF52473FFF00000007BF8C
          79FFFEFEFDFF7E746FFF7C736BFF796F69FF756D65FF736962FF6F665FFF6D62
          5AFF695F57FF655B53FF62574FFF5F544DFF5B514AFF594E46FF00000006C18F
          7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B000000000000000000000006C493
          82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B000000000000000000000005C799
          85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A000000000000000000000004C99A
          89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
          FDFFFEFDFDFFFEFDFDFFC49382FF000000080000000000000000000000027257
          4DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
          87FFC79887FFC89886FF6F554BC2000000050000000000000000000000010000
          0002000000030000000400000004000000050000000500000005000000060000
          0006000000060000000600000005000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          000000000000000000030000000C000000120000001400000014000000150000
          0015000000140000000D00000003000000000000000000000000000000000000
          00000000000000000009684A41C2BD8A77FFBE8A77FFBD8A77FFBD8977FFBD89
          77FFBE8977FF674B41C30000000B000000000000000000000000000000030000
          000E0000001500000021C08D7BFFF6EEE9FFF5EDE9FFF5EDE9FFF5ECE8FFF4EC
          E8FFF5ECE7FFBF8D7AFF00000026000000180000000F000000040000000C5E3D
          32C5A76D5AFF9F6654FFC2917EFFF7F0ECFFE2B47CFFE2B379FFE1B076FFE0AE
          71FFF6EEEAFFC2907EFF845444FF895746FF4B3026C70000000E00000011BB7D
          6AFFECD9CCFFE3CEBEFFC59483FFF9F2F0FFE4B984FFE3B781FFE3B47BFFE0B1
          75FFF7F0EDFFC59483FFE0CBBCFFEBD8CBFFB67662FF0000001400000010BE85
          70FFF1E5DAFFECDBD0FF794734FF794734FF794734FF794734FF794734FF7947
          34FF794734FF794734FFEBDBCFFFF1E2D8FFB97B68FF000000130000000EC28B
          77FFF5EEE7FFF2E7DDFFF2E7DEFFF3E7DEFFF2E5DEFFF3E5DEFFF2E7DDFFF2E7
          DDFFF2E7DEFFF2E7DDFFF2E5DEFFF5EDE6FFBC826DFF000000120000000CC793
          7EFFFAF4F1FFCDBEB8FF6E5347FF604236FF603F34FF5E3E33FF5D3E32FF5C3C
          31FF5C3C33FF694B43FFCABCB6FFF9F5F1FFC18874FF000000100000000ACC99
          86FFFDFAFAFF7C5F53FF734F42FF734E42FF734D42FF724D42FF724D41FF714C
          41FF714B40FF714B3FFF72574CFFFDFAFAFFC58F7BFF0000000E00000008CF9F
          8DFFFFFFFFFF79594BFF8E6859FFF9F4F1FFF0E6E0FFF0E5DFFFEFE5DEFFEFE5
          DEFFF6EFEBFF866152FF6F4E42FFFFFFFFFFCA9683FF0000000B00000005AD88
          79E9F5ECE8FF866555FF977161FFFAF6F4FFF2E8E3FFF1E8E1FFF1E7E2FFF1E7
          E1FFF8F2EEFF8E695AFF795A4BFFF5EAE6FFAA8272EA00000008000000020E0B
          094585695DCC947161FFA07A69FFFCF9F8FFF3EBE6FFF4EAE5FFF2EAE5FFF3EA
          E3FFF9F5F3FF977162FF876557FF86675BCE0E0B094800000003000000000000
          0001000000030000000AC89B89FFFDFBFAFFF5EDE8FFF4EDE8FFF5EDE7FFF5EC
          E7FFFBF7F6FFC59685FF00000011000000040000000200000000000000000000
          00000000000000000005CA9E8DFFFEFCFCFFF7F0ECFFF6EFEBFFF7EFEBFFF5EF
          EAFFFCFAF8FFC89A89FF00000009000000000000000000000000000000000000
          00000000000000000003CDA291FFFEFEFDFFFEFDFDFFFEFDFCFFFEFCFCFFFEFC
          FBFFFDFBFAFFCB9F8DFF00000007000000000000000000000000000000000000
          00000000000000000001735A51BFCFA493FFCEA493FFCEA493FFCEA492FFCDA3
          91FFCDA391FF735A50C100000004000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          000A0000000F0000001000000010000000100000001100000011000000110000
          001100000011000000100000000B000000030000000000000000000000093426
          21C15F443AFF634940FFB87C4DFFB97949FFB47343FFB06B3CFFA76335FFA763
          35FF573C35FF5A3D36FF2C1E19C20000000A00000000000000000000000D6E52
          46FF947768FF694E45FFD8B07AFFD7AE76FFD7AB73FFD6A96FFFD5A66CFFD4A5
          69FF5C4039FF674A40FF533830FF0000000E00000000000000000000000C7256
          49FF987C6DFF6F554AFFFFFFFFFFF6EFEAFFF6EFE9FFF6EEE9FFF5EEE9FFF6EE
          E8FF61463EFF705247FF563A32FF0000000F00000000000000000000000B775B
          4DFF9D8272FF755B4FFFFFFFFFFFF7F0EBFFF7F0EBFFF7EFEBFFF6EFEAFFF6EF
          EAFF674D43FF71544AFF583D34FF0000000E00000000000000000000000A7B5F
          4FFFA28776FF7A6053FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBFFF1F1
          F1FF89746DFF8A7168FF5E433AFF0000000C0000000000000000000000097E62
          53FFA78E7CFF977969FF967868FF957866FF84685BFF6F5447FF8F7A72FF0A66
          36FF285C3BFF81736AFF806B62FF0000000C0000000000000000000000088366
          56FFAB9382FF624940FF60463FFF5D453CFF5B433BFF5A423AFF766660FF0966
          36FF29AF7EFF0F6036FF5A6251FF000000160000000300000000000000078669
          58FFAF9788FF664D43FFF3EAE4FFE8D9CEFFE9DFD7FFE5DBD5FFD8CFC9FF0A69
          3AFF4DDCB2FF26C48DFF0B7645FF011C0E9C000000190000000500000006886C
          5BFFB39C8CFF6A5147FFF4ECE6FFEBE3DCFF46916AFF036A37FF036A37FF046A
          37FF39D7A5FF36D6A2FF31D3A0FF189965FF033D1FD50002013A000000058B6F
          5DFFB7A091FF6F554CFFF6EFEAFFEBE4DFFF157D4DFF84EDD1FF51E1B6FF4CDF
          B3FF47DDAFFF43DBACFF3ED9A9FF39D7A6FF31BE8EFF0E653CF6000000048E71
          5FFFBBA595FF74594FFFF7F1ECFFF1EEEBFF178251FFB8F7E7FFB4F5E6FFAFF4
          E4FF85EDD2FF51E1B7FF4CDFB3FF5CE2BBFF65D0AEFF157449F6000000024F40
          36BF8F7260FF785D53FF755C51FFAFA19CFF3A8962FF0C814CFF0C804CFF0C80
          4BFF95F1DAFF64E7C2FF83ECCFFF56B28FFF044929D200020132000000010000
          000200000003000000030000000300000005000000090000000C000000140C74
          46F2AEF6E5FF94E5CEFF329065FD012011910000000F00000003000000000000
          0000000000000000000000000000000000000000000000000000000000070E78
          49F287CBB3FF0E613BE60008044C000000060000000100000000000000000000
          0000000000000000000000000000000000000000000000000000000000050F7A
          4DF102321CAE0000001700000003000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000C24F000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000BD4C000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000BD4C000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000018640C001C620C000000000000000000842405008424
          0500842405008424050084240500000000000000000000000000000000000000
          000000000000000000001C650D001C660E00000000000000000084240500FFC1
          7900E58E4000D36E1A0084240500000000000000000000000000000000000000
          00001B670F001874160018781800187617001A6D12001C650D00832304008424
          0500842305008323040084240500000000000000000000000000000000000000
          00001B670F0019731600187E1C00187B1B001A6C11001C650D00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000018791900187919000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000001B6910001B6910000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00DC1F0000C01F0000DC1F0000DFFF0000DC1F0000C01F0000DC1F0000DFFF
          0000DC1F0000C01F0000DC13000007F3000007C0000007C00000FFF30000FFF3
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100D06A00009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100CC6701009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100CC6701009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D0000000000000000000000000000000000000000009C3B0D009C3B
          0D009C3B0D009C3B0D009C3B0D00000000000000000000000000000000000000
          0000000000000017DD000017DD00000000000017DD000017DD009C3B0D00FFCF
          9200EBA45A00DD882E009C3B0D00000000000000000000000000000000000000
          0000000000000017DD000017DD000017DD000017DD000017DD009B390B009C3B
          0D009C3A0D009B3A0C009C3B0D00000000000000000000000000000000000000
          000000000000000000000017DD000017DD000017DD0000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000017DD000017DD000017DD000017DD000017DD00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000017DD000017DD00000000000017DD000017DD00}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00DC1F0000C01F0000DC1F0000DFFF0000DC1F0000C01F0000DC1F0000DFFF
          0000DC1F0000C01F0000DC1F000007E4000007E0000007F10000FFE00000FFE4
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF848484FF848484FF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF8484
          84FF848484FF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFFFFF
          FFFF9D9D9DFFE6E6E6FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF9D9D
          9DFFE6E6E6FFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FFE6E6
          E6FFFFFFFFFF848484FF848484FF848484FF848484FF00000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFF5F5F5FA6A6A6ADD0505053300000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF6A6A6ADD050505330000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF848484FF848484FF8484
          84FF828282FE848484FF05050533000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000B7818300B781
          8300B7818300B7818300B7818300B7818300B7818300B7818300B7818300B781
          8300B7818300B7818300B7818300000000000000000000000000B7818300FDEF
          D900F4E1C900E4CFB400D1BCA000CDB79800DAC09A00E4C59900E9C89600EDCB
          9600EECC9700F3D19900B7818300000000000000000000000000B4817600FEF3
          E300F8E7D30049464500373C3E0051606100AE9C8200BFA88900D0B48D00E4C3
          9300EDCB9600F3D19900B7818300000000000000000000000000B4817600FFF7
          EB00F9EBDA00B0A598001B617D00097CA80018556F0066625B00A7947900C5AC
          8600DCBD8D00EECD9500B7818300000000000000000000000000BA8E8500FFFC
          F400FAEFE400F2E5D6003872860029799A008D787F00956D6F00795953009D8B
          7300BAA38000D9BC8C00B47F8100000000000000000000000000BA8E8500FFFF
          FD00FBF4EC00FAEFE300A5B3B1007C707800E5A6A300C8929200A47272007657
          510095856C00AF997800A8777900000000000000000000000000CB9A8200FFFF
          FF00FEF9F500FBF3EC00F4EBDF0085787C00EEB7B500DAA6A600C38E8E009E6E
          6E0073564F0093836B00996E6F00000000000000000000000000CB9A8200FFFF
          FF00FFFEFD00FDF8F400FBF3EC00F0E4D900A3797800E9B5B500D9A5A500C48F
          8F009D6D6D00775952008F676900000000000000000000000000DCA88700FFFF
          FF00FFFFFF00FFFEFD00FEF9F400FBF3EB00E8D9CE009E747300E8B5B500D8A4
          A400C18D8D009D6C6C007D555600000000000000000000000000DCA88700FFFF
          FF00FFFFFF00FFFFFF00FFFEFD00FDF9F400FBF3EB00E0CFC500A1767600ECB9
          B900D6A2A200C68E8E00965F5D00585C60000000000000000000E3B18E00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFEFD00FDF8F300FDF6EC00DAC5BC00AC80
          8000F3BCBB00A3878C003392B30019ADCC0019ADCC0000000000E3B18E00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFEFC00FFFEF900E3CFC900AA7A
          7100B2787300469CBA000FCAF40000A4E600021EAA0000009900EDBD9200FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E4D4D200B885
          7A00DCA76A0010A5CF0004A8E6000936C900092CC3000318AE00EDBD9200FCF7
          F400FCF7F300FBF6F300FBF6F300FAF5F300F9F5F300F9F5F300E1D0CE00B885
          7A00CF9B860000000000077DCD004860F100204ADD000416AA00EDBD9200DCA8
          8700DCA88700DCA88700DCA88700DCA88700DCA88700DCA88700DCA88700B885
          7A000000000000000000000000003E4BDB00192DC40000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00FFFF00000007000000070000000700000007000000070000000700000007
          0000000700000007000000030000000100000000000000000000001000000039
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          200000000000000400000000000000000000000000000000000000000000C058
          5900A5787800CBBEBC00F1EDEB00E5E6E500A3575600A53F3F00000000000000
          0000000000000000000000000000000000000000000000000000C4716D00CD64
          6400A46868009D454400E5D9D800FEFEFE00A9585700A53F3F00B55C5D000000
          0000000000000000000000000000000000000000000000000000C4716D00CD64
          6400B57A7A009F555400B1A1A000F1EDEB0005720A0005720A00087F0F000572
          0A00000000000000000000000000000000000000000000000000C16F6B00C058
          5900C8717100CB807F00C3727200CA787800C16F6B00CD64640005720A000C99
          18000A91140005720A0000000000000000000000000000000000B7645E00D09C
          9A00EEDCDC00EEDCDC00EEDCDC00EED8D700EFE3E100D28E8D00AD4C4D000572
          0A000FA31B000A91140005720A00000000000000000000000000B7645E00E6CC
          CA00F3F8F700EAE9E900EAE9E900EAE9E900F2F6F500D28E8D00AD4C4D00B781
          830005720A0011A9200005720A00B7818300B7818300B7818300B7645E00E5C6
          C500E5E6E500DBD7D700DDD9D900DDD9D900EAE9E900D28E8D00AD4C4D00FAE7
          C60005720A001FB6350005720A00F3D29800F9DB9B00B7818300B7645E00E5C6
          C500EAE9E900E5E6E500E5E6E500E5E6E500EFE3E100D5918F0005720A000572
          0A0005720A0033C5520005720A0005720A0005720A00B781830000000000D2B6
          B500EAE9E900E5D9D800E5D9D800E5D9D800EAE9E900C285840005720A0034B3
          510053DB800046D16C002BBB45001EA5300005720A00B7818300000000000000
          00000000000000000000000000000000000000000000CAA39800FDF9F5000572
          0A0048CB700060ED940030B34B0005720A00F6DBAC00B7818300000000000000
          00000000000000000000000000000000000000000000D1A69300FEFEFE00FDF9
          F50005720A003CBB5D0005720A00F5DDC100FBE2BA00B7818300000000000000
          00000000000000000000000000000000000000000000E2B89800FEFEFE00FEFE
          FE00FDF9F50005720A00F9EAD900FDEDD500F4E6C700B7818300000000000000
          00000000000000000000000000000000000000000000E2B89800FEFEFE00FEFE
          FE00FEFEFE00FDF9F500FCF3E800B5837800B5837800B7818300000000000000
          00000000000000000000000000000000000000000000EBC39F00FEFEFE00FEFE
          FE00FEFEFE00FEFEFE00FAF7F400B5837800E8AA6100CD8C6200000000000000
          00000000000000000000000000000000000000000000F0C8A100FAF7F400FAF7
          F400FAF7F400FDF9F500F6F0EF00B5837800D59E7D0000000000000000000000
          00000000000000000000000000000000000000000000EBC39F00DDAE9400E0B3
          9600DCA88700DCA88700DCA88700B58378000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF0080FF0000007F0000003F0000000F00000007000000000000000000000000
          000080000000FE000000FE000000FE000000FE000000FE000000FE010000FE03
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000669A0000669A0000669A0000669A0000669A000066
          9A0000669A0000669A0000669A0000669A0000669A0000000000000000000000
          00000000000000669A002497BF0049E4FF0000BFFF0000BFFF0000BFFF0000BF
          FF0000BFFF0000BFFF0000BFFF0000BFFF00048CBF0000669A00A0502700954B
          2500B17C60001679A5006CDEEC002493BA00206D9500387B9D00387B9D00387B
          9D0000669A00166B9700206D95000388BB0008BCED000173A600AB4E2100FEF4
          E900FEF6EC001177A50094FBFC001E7BA600FEEBD600FEE9D200EEE1CD000066
          9A000BA3D3002679A200FEEBD4001378A60007CCFD000172A500AB4E2100FEF8
          F200FEF8F3001B7FAB0099FFFE002B91B6002F7DA3003E86A70000669A0045DD
          F80027BFE6001D749D002F7EA4000183B60005CEFF000175A900AB4E2100D682
          0000E6B36400477E8A003DA3C20099FFFE0081FFFE0081FFFE0085F8FE006CF0
          FE004FE0F8002EC2E6001BBCE60009CFFF00018FC20000669A00AB4E2100FEFE
          FE00FEFDFB00E6EEF0003F7B8C0000669A0000669A0000669A0098FFFE008DFB
          FE0066E1F20000669A0000669A0000669A00306B8A0000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFD00E6B46600FEFAF600FEF8F100CEDBDD0000669A008FF5
          F80070D8E500267AA300FEEBD600FEE7CD00934F2C0000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFE00D6820000FEFCF900FEF9F300FEF9F300EEEEE9000066
          9A0056BCD2002679A100FEE2C200FEDFBD008F48230000000000AB4E2100D682
          0000D6820000D6820000D6820000D6820000D6820000D7850600E6B46600E6B4
          660000669A00206A8300D6820000D68200008F48230000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFE00D6820000FEFEFE00FEFEFE00FEFDFB00FEFAF500E6B4
          6600FEF7EF00FEEFDE00FEEBD600FEE7CD008E47220000000000AB4E2100E4E4
          E400E4E4E400E4E4E400D6820000E4E4E400E4E4E400E4E4E400E4E4E400D682
          0000E4E2E100E4E0DC00E4DED600E4DACF00944D290000000000AE5C2700AE61
          2200AD5F2000AD5F2000AD5F2000AD5F2000AD5F2000AD5F2000AD5F2100AF62
          2500AE612200AF622500AC602400AA6128008F48230000000000AE5C2700EE97
          3300EE973300EE973300EE973300EE973300EE973300EE973300EE973300EE97
          3300EE973300EE973300EE973300EE973300B95D19000000000000000000CB73
          1A00CC731A00CC731A00CC731A00CC731A00CC731A00CC731A00CC741A00CD75
          1B00CC731800CD751B00CA721A00C8721E000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00F0010000E000000000000000000000000000000000000000000100000001
          000000010000000100000001000000010000000100000001000080030000FFFF
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000070000
          000B0000000C0000000C0000000C0000000C0000000C0000000C0000000C0000
          000C0000000C0000000D0000000D0000000C0000000800000002614339BEB57D
          6BFFB47C6AFFB47B69FFB47B69FFB37A69FFB37A68FFB37A68FFB27967FFB279
          66FFB27866FFB17866FFB27765FFB17765FF5E3F36BF00000007B8816FFFFCF8
          F6FFFCF7F5FFFBF7F4FFFBF7F4FFFBF7F4FFFBF7F3FFFBF6F3FFFAF5F3FFFBF5
          F2FFFBF5F2FFFAF5F1FFFAF5F1FFFAF4F1FFB27867FF0000000BBA8572FFFCF9
          F7FFF8EFEAFFF8EFEAFFF8EFE9FFF8EFE9FFF7EFE9FFF8EFE9FFF7EEE8FFF7EE
          E7FFF7EEE7FFF7EDE7FFF7EDE6FFFBF6F2FFB47B69FF0000000BBC8876FFFDFB
          F9FFF9F1EDFF4E3C35FFF9F1EBFFF8F0EBFFF8F0EBFFF9F0EAFFF8F0EAFFF8EF
          EAFFF8EFEAFF4D3A33FFF7EFE9FFFBF7F5FFB67E6CFF0000000ABF8B79FFFDFB
          FAFFF9F3EFFF58453CFFC3B8B3FF503D36FFD9D0CBFF4F3D36FFC2B7B1FF4E3C
          35FFD9CEC9FF56433AFFF8F0EBFFFCF9F7FFB98270FF00000009C18F7DFFFEFC
          FCFFFAF4F1FF5A473DFFC7BCB6FF5A463DFFDCD3CDFF58453CFFC6BBB6FF5845
          3CFFDBD2CCFF58453BFFF9F1EDFFFDFAF8FFBB8674FF00000008C49482FFFEFD
          FDFFFBF6F3FF5C483EFFC8BEB9FF5B473DFFDDD4D0FF5B463DFFC8BCB7FF5A46
          3CFFDCD3CEFF59453CFFF9F3F0FFFDFBFAFFBD8A77FF00000008C69786FFFEFE
          FDFFFCF7F5FF5D493FFFC9BFBBFF5C493EFFDDD5D2FF5C483EFFC8BEB9FF5B48
          3EFFDDD5D0FF5B483DFFFAF4F1FFFEFCFBFFBF8D7BFF00000007C89B8AFFFFFE
          FEFFFCF8F7FF5E4B40FFCAC0BCFF5E4A40FFDED7D4FF5D4A3FFFCAC0BBFF5D49
          3FFFDDD6D2FF5D493FFFFBF7F4FFFEFDFCFFC39180FF00000006CB9E8DFFFFFF
          FEFFFCFAF9FFFDFAF9FFFCF9F8FFFDF9F7FFFCF9F8FFFCF9F7FFFCF9F7FFFDF8
          F7FFFCF8F6FFFCF8F6FFFCF8F6FFFEFEFDFFC59484FF00000006CDA191FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFFFE
          FEFFFFFEFEFFFFFEFEFFFFFEFEFFFFFEFEFFC89987FF00000005735A51BFCFA3
          93FFCEA393FFCEA292FFCDA292FFCDA191FFCDA090FFCDA08FFFCC9F8FFFCB9F
          8EFFCC9E8EFFCB9D8DFFCB9D8CFFCA9D8CFF71574DC000000003000000020000
          0003000000030000000300000003000000030000000300000003000000030000
          0003000000040000000400000004000000030000000200000001000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          000A000000100000001100000011000000110000001200000012000000120000
          0012000000120000001300000013000000120000000C000000030000000A8159
          4CC2B47C69FFB37B69FFB37B68FFB37A68FFB37A68FFB27A68FFB37968FFB279
          68FFB27967FFB27867FFB17867FFB17866FF7F5649C30000000B0000000EB77F
          6EFFFBF7F4FFF9F0EBFFFBF5F1FFFBF7F4FFFBF7F4FFF9F3EEFFF7EDE7FFFAF4
          EFFFFBF6F3FFFBF6F3FFF9F3EFFFF6ECE5FFB47B69FF000000110000000EB984
          72FFFBF8F5FFDAD0C9FF776258FF563D32FF553D32FFA3948DFFF8F1ECFF806B
          62FF543B31FF543B30FF7E6961FFF7EDE7FFB77F6EFF000000110000000EBC89
          78FFFCF9F7FFAF9F97FF8F7B71FFF8F0EBFFD9CDC7FF573F33FFC3B5AFFFF8EF
          EAFF97867EFF816E64FFF7EEE8FFF8EEE9FFB98472FF000000100000000DC08E
          7DFFFCFAF8FFFAF3EFFFF9F2EEFFFCF9F7FFE7E0DBFF5A4034FFCEC3BBFFF9F1
          ECFF99887FFF837066FFF8EFEAFFF8F1EBFFBC8977FF000000100000000CC394
          82FFFCFBF9FFFBF5F2FFFBF4F1FF5D4336FF725A4FFFB2A39CFFFAF3EFFFFAF2
          EEFF9B8980FF847268FFF9F2EDFFF9F2EEFFC08E7CFF0000000F0000000BC798
          87FFFDFCFAFFFCF8F5FFFDFAF9FFFBF6F2FFBDB0A9FF7F685EFFFAF4F1FFFCF9
          F6FF9D8C84FF877268FFFAF3F0FFFAF4F0FFC49381FF0000000E0000000BC99D
          8CFFFDFCFBFFD3C9C4FF6D5346FFFEFBFAFFBFB3ADFF614639FFF1EAE7FF8974
          6AFF5F4538FF88746AFFFAF5F2FFFAF6F2FFC69886FF0000000D0000000ACDA1
          90FFFEFDFCFFFCF9F8FF8C786DFF65493AFF63483BFFA18E85FFFCF7F6FFFCF7
          F6FFBEB1AAFF8B756AFFFBF6F5FFFBF7F5FFC99D8BFF0000000D00000009CFA5
          94FFFEFDFDFFFDFAF9FFFDF9F9FFFDFAF8FFFDF9F8FFFDFAF8FFFCF9F7FFFCF9
          F7FFFCF9F7FFFDF8F7FFFCF9F7FFFCF9F7FFCCA290FF0000000C000000084B53
          C3FF8D9EECFF687CE3FF6678E2FF6476E1FF6172E0FF5F70DFFF5D6CDEFF5B69
          DCFF5966DBFF5664DAFF5462D9FF616DDCFF3337AAFF0000000B000000084C55
          C4FF93A4EEFF6C80E6FF6A7EE4FF687BE4FF6678E2FF6375E1FF6172E0FF5E6F
          DEFF5C6CDDFF5A69DCFF5766DAFF6472DDFF3538ABFF0000000A000000074D56
          C6FF96A7EFFF95A6EFFF93A4EDFF90A2EDFF8F9FEDFF8B9BEBFF8898EAFF8595
          EAFF8291E7FF7F8DE7FF7D89E5FF7987E5FF3539ACFF00000009000000043A40
          93C14D55C5FF4B53C3FF4A51C1FF484FBFFF464DBEFF444BBBFF4249B9FF4046
          B7FF3E44B4FF3C41B3FF3A3EB0FF393CAEFF282B80C200000006000000010000
          0004000000060000000600000006000000070000000700000007000000070000
          0007000000070000000800000008000000070000000500000001}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000020302043E4531697986
          5FCD92A272F78E9D6FEF6A7553B325291D3E0000000000000000000000000000
          0000000000000000000000000000000000000607050A707C57BD97A776FF97A7
          76FF78855ECB525A408A97A776FF96A676FE444B357200000000000000000000
          000000000000000000000000000000000000535C418D97A776FF92A172F61E21
          18330505040805060409434A347197A776FF96A676FE24271C3C000000000000
          00000000000000000000000000000809060D92A272F797A776FF92A272F76B77
          54B56C7855B7373D2B5D00000000839167DE97A776FF6A7553B3000000000000
          0000000000000000000000000000262B1E4197A776FF97A776FF97A776FF92A1
          72F64D553C820708060C1C1F163094A474FA97A776FF8D9C6EEE000000000000
          000000000000060A0C0D1D313C4030392E5597A776FF97A776FF91A071F51719
          12260C0D09142F34254F909F70F397A776FF97A776FF92A272F7000000000305
          07073F6C838C6FBFE7F872C4EEFF3550576C97A776FF97A776FF818F65DA0000
          000056604492454D36757D8A62D397A776FF97A776FF78855ECB01020303538E
          ADB972C4EEFF68B2D9E83154666D111D23266E7A56BA97A776FF97A776FF444B
          3572090A071001010102343A295897A776FF97A776FF3E4531692F51626972C4
          EEFF72C4EEFF182A323616262E314678929C2E42445B8B996CEA97A776FF97A7
          76FF7B8860CF5760449397A776FF97A776FF6E7956B9020201035B9DBECC72C4
          EEFF42718993000000002B4A5A603D697F8862A9CDDC30474A616F7A57BB97A7
          76FF97A776FF97A776FF93A273F8525B408B04050307000000006EBEE7F772C4
          EEFF375F737B0000000043738C9644768F996AB6DDED72C3EDFE5089A6B2344E
          556A323A2E57262A1E400809060D0000000000000000000000006AB7DEEE72C4
          EEFF1E333F4300000000070C0F10080D10115FA4C7D572C4EEFF72C4EEFF72C4
          EEFF1D323D410000000000000000000000000000000000000000508AA7B372C4
          EEFF6DBCE4F4060B0D0E3B657A8372C4EEFF6EBDE6F672C4EEFF72C4EEFF6EBE
          E7F7060A0C0D00000000000000000000000000000000000000001A2D373B72C3
          EDFE72C4EEFF497D98A303050707111C2325192B343872C4EEFF72C4EEFF3F6C
          848D000000000000000000000000000000000000000000000000000000003256
          697071C2ECFD72C4EEFF69B5DBEB5694B3C065AED3E272C4EEFF518CAAB60305
          0606000000000000000000000000000000000000000000000000000000000000
          00001B2F393D5089A6B26AB7DEEE6EBDE6F65B9CBDCB2F516269020304040000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000101030300000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000344BA4C24463D6FE2A1F173F000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000004463D6FE45322063B8824DFFB8824DFFB882
          4DFF2A1F163E0000000000000000000000000000000000000000848484FF8484
          84FF848484FF848484FF000000002A1F173EB8824DFFB8824DFFB8824DFF4633
          20644463D8FF1119364000000000000000000000000000000000848484FFFFFF
          FFFFFFFFFFFFFFFFFFFFBFBFBFBF00000000B8824DFFB8824DFF463320644463
          D8FF4463D8FF4463D8FF11193640000000000000000000000000848484FFFFFF
          FFFFCECECEFF848484FF848484FF00000000B8824DFF463320644463D8FF4463
          D8FF4463D8FF4463D8FF4463D8FF111936400000000000000000848484FFFFFF
          FFFF848484FFFFFFFFFF848484FF000000002A1F163E4463D8FF4463D8FF4463
          D8FF4463D8FF4463D8FF4463D8FF4463D8FF1119364000000000848484FFFFFF
          FFFFCECECEFF848484FF848484FFBFBFBFBF00000000111936404463D8FF4463
          D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF11193640848484FFFFFF
          FFFFFFFFFFFFFFFFFFFF848484FFFFFFFFFF636363BF00000000111936404463
          D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF848484FFFFFF
          FFFFCECECEFF848484FFCECECEFFFFFFFFFF848484FFBFBFBFBF000000001119
          36404463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF848484FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBFBF0000
          0000111936404463D8FF4463D8FF4463D8FF4463D8FF11193640848484FF8484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF6363
          63BF00000000111936404463D8FF4463D8FF1119364000000000}
      end>
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 376
    Top = 208
  end
  object tmrAtualizar: TTimer
    OnTimer = tmrAtualizarTimer
    Left = 704
    Top = 312
  end
end
