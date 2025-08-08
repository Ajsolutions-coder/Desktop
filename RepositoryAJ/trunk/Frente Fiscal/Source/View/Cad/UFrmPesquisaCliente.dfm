object frmPesquisaCliente: TfrmPesquisaCliente
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Tela de Pesquisa de Produto'
  ClientHeight = 691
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
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlPesquisa: TPanel
    Left = 0
    Top = 0
    Width = 1194
    Height = 691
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
      OnKeyPress = edtFiltroKeyPress
    end
    object pnlControles: TPanel
      Left = 2
      Top = 634
      Width = 1190
      Height = 55
      Align = alBottom
      Anchors = [akTop, akRight]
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
      DesignSize = (
        1190
        55)
      object Label2: TLabel
        Left = 11
        Top = 19
        Width = 144
        Height = 16
        Caption = '[Ctrl+F12]: Menu Fiscal'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = True
      end
      object Label6: TLabel
        Left = 81
        Top = 22
        Width = 4
        Height = 16
        Anchors = [akTop, akRight]
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = True
      end
      object btnSair: TBitBtn
        Left = 1066
        Top = 2
        Width = 122
        Height = 51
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
      Height = 349
      Align = alClient
      Padding.Left = 3
      Padding.Top = 3
      Padding.Right = 3
      Padding.Bottom = 3
      TabOrder = 2
      object cxgrdClientes: TcxGrid
        AlignWithMargins = True
        Left = 7
        Top = 7
        Width = 1176
        Height = 335
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView
          OnKeyDown = cxgrdbtblvwGrid1DBTableView1KeyDown
          Navigator.Buttons.CustomButtons = <>
          OnCustomDrawCell = cxgrdbtblvwGrid1DBTableView1CustomDrawCell
          DataController.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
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
            Width = 72
          end
          object cxgrdbclmnGrid1DBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
            Width = 488
          end
          object cxgrdbclmnGrid1DBTableView1CLI_CNPJ_CPF: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_CNPJ_CPF'
            Width = 170
          end
          object cxgrdbclmnGrid1DBTableView1CLI_IE_RG: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_IE_RG'
            Width = 170
          end
          object cxgrdbclmnGrid1DBTableView1CLI_CIDADE: TcxGridDBColumn
            Caption = 'Cidade'
            DataBinding.FieldName = 'CID_NOME'
            Width = 212
          end
          object cxgrdbtblvwGrid1DBTableView1VALOR_VENCIDO: TcxGridDBColumn
            DataBinding.FieldName = 'VALOR_VENCIDO'
            Visible = False
          end
          object cxgrdbtblvwGrid1DBTableView1CLI_LIMITE_CREDITO: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_LIMITE_CREDITO'
            Visible = False
          end
          object cxgrdbtblvwGrid1DBTableView1DEBITO_CLIENTE: TcxGridDBColumn
            DataBinding.FieldName = 'DEBITO_CLIENTE'
            Visible = False
          end
          object cxgrdbtblvwGrid1DBTableView1EST_SIGLA: TcxGridDBColumn
            DataBinding.FieldName = 'EST_SIGLA'
            Width = 40
          end
        end
        object cxgrdlvlGrid1Level1: TcxGridLevel
          GridView = cxgrdbtblvwGrid1DBTableView1
        end
      end
    end
    object pnlDadosCliente: TPanel
      Left = 2
      Top = 404
      Width = 1190
      Height = 230
      Align = alBottom
      Padding.Left = 3
      Padding.Top = 3
      Padding.Right = 3
      Padding.Bottom = 3
      TabOrder = 3
      object grpDadosCliente: TGroupBox
        AlignWithMargins = True
        Left = 7
        Top = 7
        Width = 1176
        Height = 216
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
          Width = 132
          Height = 14
          Caption = 'Nome Fantasia / Apelido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl23: TLabel
          Left = 582
          Top = 20
          Width = 60
          Height = 14
          Caption = 'CNPJ / CPF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl24: TLabel
          Left = 737
          Top = 20
          Width = 124
          Height = 14
          Caption = 'Inscri'#231#227'o Estadual / RG'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl26: TLabel
          Left = 10
          Top = 69
          Width = 52
          Height = 14
          Caption = 'Endere'#231'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl2: TLabel
          Left = 892
          Top = 20
          Width = 63
          Height = 14
          Caption = 'Observa'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl27: TLabel
          Left = 582
          Top = 69
          Width = 43
          Height = 14
          Caption = 'N'#250'mero'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl28: TLabel
          Left = 662
          Top = 69
          Width = 30
          Height = 14
          Caption = 'Bairro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl29: TLabel
          Left = 10
          Top = 118
          Width = 36
          Height = 14
          Caption = 'Cidade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl30: TLabel
          Left = 363
          Top = 118
          Width = 14
          Height = 14
          Caption = 'UF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl31: TLabel
          Left = 435
          Top = 118
          Width = 21
          Height = 14
          Caption = 'CEP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label1: TLabel
          Left = 582
          Top = 118
          Width = 49
          Height = 14
          Caption = 'Telefone'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label3: TLabel
          Left = 736
          Top = 118
          Width = 35
          Height = 14
          Caption = 'Celular'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 10
          Top = 167
          Width = 109
          Height = 14
          Caption = 'Pessoa Autorizada 1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 415
          Top = 167
          Width = 109
          Height = 14
          Caption = 'Pessoa Autorizada 2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl1: TLabel
          Left = 820
          Top = 167
          Width = 52
          Height = 14
          Caption = 'Desconto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object cxdbmCLI_OBSERVACAO: TcxDBMemo
          Left = 892
          Top = 37
          DataBinding.DataField = 'CLI_OBSERVACAO'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -13
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 0
          Height = 173
          Width = 274
        end
        object dbedtCLI_FANTASIA_APELIDO: TcxDBTextEdit
          Left = 10
          Top = 37
          DataBinding.DataField = 'CLI_FANTASIA_APELIDO'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 1
          Width = 566
        end
        object dbedtCLI_CNPJ_CPF: TcxDBTextEdit
          Left = 582
          Top = 37
          DataBinding.DataField = 'CLI_CNPJ_CPF'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 2
          Width = 149
        end
        object dbedtCLI_IE_RG: TcxDBTextEdit
          Left = 737
          Top = 37
          DataBinding.DataField = 'CLI_IE_RG'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 3
          Width = 149
        end
        object dbedtCLI_ENDERECO: TcxDBTextEdit
          Left = 10
          Top = 86
          DataBinding.DataField = 'CLI_ENDERECO'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Color = clWindow
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 4
          Width = 566
        end
        object dbedtCLI_NUMERO: TcxDBTextEdit
          Left = 582
          Top = 86
          DataBinding.DataField = 'CLI_NUMERO'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 5
          Width = 74
        end
        object dbedtCLI_BAIRRO: TcxDBTextEdit
          Left = 662
          Top = 86
          DataBinding.DataField = 'CLI_BAIRRO'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 6
          Width = 224
        end
        object dbedtCID_NOME: TcxDBTextEdit
          Left = 10
          Top = 135
          DataBinding.DataField = 'CID_NOME'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 7
          Width = 347
        end
        object dbedtEST_SIGLA: TcxDBTextEdit
          Left = 363
          Top = 135
          DataBinding.DataField = 'EST_SIGLA'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 8
          Width = 66
        end
        object dbedtCLI_CEP: TcxDBTextEdit
          Left = 435
          Top = 135
          DataBinding.DataField = 'CLI_CEP'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 9
          Width = 141
        end
        object dbedtCLI_TELEFONE: TcxDBTextEdit
          Left = 582
          Top = 135
          DataBinding.DataField = 'CLI_TELEFONE'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 10
          Width = 149
        end
        object dbedtCLI_CELULAR: TcxDBTextEdit
          Left = 737
          Top = 135
          DataBinding.DataField = 'CLI_CELULAR'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 11
          Width = 149
        end
        object dbedtCLI_COMPRADOR_AUTORIZADO_1: TcxDBTextEdit
          Left = 10
          Top = 184
          DataBinding.DataField = 'CLI_COMPRADOR_AUTORIZADO_1'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 12
          Width = 399
        end
        object dbedtCLI_COMPRADOR_AUTORIZADO_2: TcxDBTextEdit
          Left = 415
          Top = 184
          DataBinding.DataField = 'CLI_COMPRADOR_AUTORIZADO_2'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 13
          Width = 399
        end
        object dbedtCLI_ESP_PERCENTUAL_DESCONTO: TcxDBTextEdit
          Left = 820
          Top = 184
          DataBinding.DataField = 'CLI_ESP_PERCENTUAL_DESCONTO'
          DataBinding.DataSource = DMCupomFiscal.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 14
          Width = 66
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
    SkinName = 'UserSkin'
    UseSkins = False
    Left = 64
    Top = 181
  end
  object tmrPesquisa: TTimer
    Enabled = False
    OnTimer = tmrPesquisaTimer
    Left = 464
    Top = 184
  end
end
