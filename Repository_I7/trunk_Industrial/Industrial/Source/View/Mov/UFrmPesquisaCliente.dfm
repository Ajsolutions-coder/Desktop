object frmPesquisaCliente: TfrmPesquisaCliente
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Tela de Pesquisa de Produto'
  ClientHeight = 771
  ClientWidth = 1194
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlPesquisa: TPanel
    Left = 0
    Top = 0
    Width = 1194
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
    object edtFiltro: TEdit
      Left = 2
      Top = 2
      Width = 1190
      Height = 53
      Align = alTop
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
    end
    object pnlControles: TPanel
      Left = 2
      Top = 709
      Width = 1190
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
      TabOrder = 1
      object btnSair: TBitBtn
        Left = 1088
        Top = 2
        Width = 100
        Height = 56
        Align = alRight
        Caption = 'Sair [ESC]'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        Glyph.Data = {
          B60D0000424DB60D000000000000360000002800000030000000180000000100
          180000000000800D0000C40E0000C40E00000000000000000000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FF057109FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FF6D6D6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FF057109057109FF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6D6D6D6D6D6DFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          057109057109FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FF6D6D6D6D6D6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FF0571090E8418057109FF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6D6D6D7B7B7B6D6D
          6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          0571091F9630057109FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FF6D6D6D8A8A8A6D6D6DFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FF05710930AE4B097D11FF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FF006A03006A03FF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171A1A1A17171
          71FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF676767676767FF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          05710940C1621C912C057109FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FF057109097D11006A03FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FF6D6D6DB5B5B58A8A8A6D6D6DFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FF6D6D6D7171716D6D6DFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FF05710946D16D37B555057109FF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FF0571090A9215097D11006A03FF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6D6D6DBBBBBBA1A1
          A1717171FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6D6D6D81818171
          71716D6D6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          05710940C1624FD67A1B8F2C046E09FF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FF006A0338B4560A9215097D11006A03FF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FF6D6D6DB5B5B5C5C5C58181816D6D6DFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FF6D6D6DA1A1A18181817171716D6D6DFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FF046E0929A03E5DE98F3EC060097D1105
          7109FF00FFFF00FFFF00FFFF00FFFF00FF006A0337B55510A51E0A9215097D11
          006A03FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6D6D6D959595D5D5
          D5B5B5B57171716D6D6DFF00FFFF00FFFF00FFFF00FFFF00FF676767A1A1A195
          95957B7B7B7171716D6D6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FF16882455DC8256E0843EC060168824097D11057109006A03046E09006A
          03006A0330AE4B13AB2310A51E0A8B1312841E006A03FF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FF818181C9C9C9C9C9C9B5B5B57B7B7B7171716D6D6D
          6D6D6D6D6D6D6767676D6D6DA1A1A19595958A8A8A7B7B7B7B7B7B6D6D6DFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF046E0930AE4B5BE48B52DD7E44
          CE6929A9401688241694251694251D9C2F29A94011921D13AB2310A51E0EA31B
          0A92151B8F2C006A03FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6D6D6DA1A1
          A1D5D5D5C9C9C9BBBBBB9D9D9D81818181818181818195959595959581818195
          95958A8A8A8A8A8A8181818181816D6D6DFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FF0571093FBE6156E08452DD7E46D16D3ECB6338C65831C04F2CBB
          4625B63D1FB13419AC2A12A6200EA31B0EA31B0A92152AA342057109FF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FF6D6D6DADADADC9C9C9C9C9C9BBBBBBBBBBBB
          B5B5B5ADADADA1A1A1A1A1A19D9D9D9595958A8A8A8A8A8A8A8A8A8181819D9D
          9D6D6D6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF046E0937B5554F
          D67A52DD7E46D16D38C65838C65830BF4C2CBB461FB1341DAF3013AB2310A51E
          0EA31B0EA31B0A9215057109FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FF6D6D6DADADADC5C5C5C5C5C5BBBBBBB5B5B5ADADADADADADA1A1A19D9D9D95
          95959595958A8A8A8A8A8A8A8A8A7B7B7B6D6D6DFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FF046E092199363ABC5A46D16D46D16D38C65838C6
          582CBB4627BA401FB13419AC2A12A6200EA31B259B39006A03FF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6D6D6D8A8A8AB5B5B5BBBBBB
          BBBBBBB5B5B5ADADADA1A1A1A1A1A19D9D9D9595958A8A8A8A8A8A9595956D6D
          6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF05
          7109046E091C912C29A9402FB84A2FB84A2FB84A2CBB461FB1341FB13413AB23
          1C912C006A03FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FF6D6D6D6D6D6D8A8A8A9D9D9DA1A1A1A1A1A1ADADADA1A1A19D
          9D9D9595959595958A8A8A6D6D6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF057109057109046E090571
          09097D1124AD3A2CBB461FB13412841E006A03FF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6D6D6D
          6D6D6D6D6D6D6D6D6D7171719D9D9DA1A1A19D9D9D7B7B7B676767FF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FF05710920A2322CBB46097D11006A03
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6D6D6D959595A1
          A1A17171716D6D6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FF0571091D9C2F057109057109FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FF6D6D6D8A8A8A7171716D6D6DFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FF057109057109057109FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6D6D6D6D6D6D6D
          6D6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FF057109057109FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FF6D6D6D6D6D6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
        Layout = blGlyphTop
        NumGlyphs = 2
        ParentFont = False
        Spacing = 2
        TabOrder = 0
        OnClick = btnSairClick
      end
    end
    object pnlPesquisaCliente: TPanel
      Left = 2
      Top = 55
      Width = 1190
      Height = 322
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      object cxgrdClientes: TcxGrid
        Left = 1
        Top = 1
        Width = 1188
        Height = 320
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView
          OnKeyDown = cxgrdbtblvwGrid1DBTableView1KeyDown
          Navigator.Buttons.CustomButtons = <>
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
          Styles.Selection = cxStyle2
          Styles.Preview = cxStyle2
          object cxgrdbclmnGrid1DBTableView1CLI_ID: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_ID'
            Width = 88
          end
          object cxgrdbclmnGrid1DBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
            Width = 482
          end
          object cxgrdbclmnGrid1DBTableView1CLI_CNPJ_CPF: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_CNPJ_CPF'
            Width = 208
          end
          object cxgrdbclmnGrid1DBTableView1CLI_IE_RG: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_IE_RG'
            Width = 178
          end
          object cxgrdbclmnGrid1DBTableView1CLI_CIDADE: TcxGridDBColumn
            Caption = 'Cidade'
            DataBinding.FieldName = 'CID_NOME'
            Width = 212
          end
        end
        object cxgrdlvlGrid1Level1: TcxGridLevel
          GridView = cxgrdbtblvwGrid1DBTableView1
        end
      end
    end
    object pnlDadosCliente: TPanel
      Left = 2
      Top = 377
      Width = 1190
      Height = 332
      TabOrder = 3
      object grpDadosCliente: TGroupBox
        Left = 1
        Top = 1
        Width = 1188
        Height = 330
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
          Top = 20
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
          Left = 782
          Top = 20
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
          Left = 983
          Top = 20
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
          Top = 74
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
          Top = 239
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
          Left = 702
          Top = 74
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
          Left = 782
          Top = 74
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
          Top = 129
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
          Left = 478
          Top = 129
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
          Left = 550
          Top = 129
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
          Left = 702
          Top = 129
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
          Left = 942
          Top = 129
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
          Top = 184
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
          Left = 597
          Top = 184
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
        object cxdbmCLI_OBSERVACAO: TcxDBMemo
          Left = 10
          Top = 260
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
          Height = 62
          Width = 1168
        end
        object dbedtCLI_FANTASIA_APELIDO: TcxDBTextEdit
          Left = 10
          Top = 41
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
          Width = 766
        end
        object dbedtCLI_CNPJ_CPF: TcxDBTextEdit
          Left = 782
          Top = 41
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
          Left = 983
          Top = 41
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
          Width = 195
        end
        object dbedtCLI_ENDERECO: TcxDBTextEdit
          Left = 10
          Top = 95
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
          Width = 686
        end
        object dbedtCLI_NUMERO: TcxDBTextEdit
          Left = 702
          Top = 95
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
          Left = 782
          Top = 95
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
          Width = 396
        end
        object dbedtCID_NOME: TcxDBTextEdit
          Left = 10
          Top = 150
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
          Width = 462
        end
        object dbedtEST_SIGLA: TcxDBTextEdit
          Left = 478
          Top = 150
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
          Width = 66
        end
        object dbedtCLI_CEP: TcxDBTextEdit
          Left = 550
          Top = 150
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
          Left = 702
          Top = 150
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
          Width = 235
        end
        object dbedtCLI_CELULAR: TcxDBTextEdit
          Left = 943
          Top = 150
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
          Width = 235
        end
        object dbedtCLI_COMPRADOR_AUTORIZADO_1: TcxDBTextEdit
          Left = 10
          Top = 205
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
          Width = 581
        end
        object dbedtCLI_COMPRADOR_AUTORIZADO_2: TcxDBTextEdit
          Left = 597
          Top = 205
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
          Width = 581
        end
      end
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 648
    Top = 744
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 15395562
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8404992
      Font.Height = -20
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clGray
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = clYellow
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clGradientInactiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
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
  object dxskncntrlr1: TdxSkinController
    NativeStyle = True
    SkinName = 'UserSkin'
    Left = 64
    Top = 181
  end
end
