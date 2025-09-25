inherited FrmCadCliente: TFrmCadCliente
  Caption = 'Clientes'
  ClientHeight = 599
  ClientWidth = 1144
  OnDestroy = FormDestroy
  ExplicitWidth = 1156
  ExplicitHeight = 637
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1144
    Height = 558
    ExplicitWidth = 1140
    ExplicitHeight = 557
    inherited pnlControles: TPanel
      Top = 493
      Width = 1134
      ExplicitTop = 492
      ExplicitWidth = 1130
      object btnReceber: TcxButton [0]
        Left = 611
        Top = 2
        Width = 101
        Height = 53
        Align = alLeft
        Caption = 'Receber [F9]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 59
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnReceberClick
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 1
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 2
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 3
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 4
      end
      inherited btnCancelar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 5
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 6
      end
      inherited btnOpcoes: TcxButton
        Left = 712
        TabOrder = 7
        ExplicitLeft = 712
      end
      inherited btnSair: TcxButton
        Left = 812
        LookAndFeel.SkinName = ''
        TabOrder = 8
        ExplicitLeft = 812
      end
      inherited btn1: TBitBtn
        TabOrder = 9
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1134
      ExplicitWidth = 1130
      DesignSize = (
        1134
        46)
      inherited lb1: TLabel
        Left = 12
        ExplicitLeft = 12
      end
      inherited cbbFiltro: TcxComboBox
        Left = 12
        Properties.Items.Strings = (
          'RAZ'#195'O SOCIAL / NOME'
          'NOME FANTASIA / APELIDO'
          'C'#211'DIGO'
          'CNPJ / CPF')
        Text = 'RAZ'#195'O SOCIAL / NOME'
        ExplicitLeft = 12
        ExplicitWidth = 154
        Width = 158
      end
      inherited edtFiltro: TcxTextEdit
        Anchors = [akLeft, akTop, akRight]
        ExplicitWidth = 537
        Width = 541
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1038
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 155
        Width = 159
      end
      inherited btnConfigura: TcxButton
        Left = 1091
        LookAndFeel.SkinName = ''
        OnClick = btnConfiguraClick
        ExplicitLeft = 1087
      end
      inherited btnFiltrar: TcxButton
        Left = 1051
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 1047
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1134
      Height = 415
      ExplicitWidth = 1130
      ExplicitHeight = 414
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        FilterBox.Visible = fvNever
        FindPanel.InfoText = ''
        FindPanel.Position = fppBottom
        DataController.DataSource = DMCliente.dsLISTA_CLIENTE
        DataController.Filter.Active = True
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'CLI_STATUS'
          end>
        object cxgrdbclmnCadastroDBTableView1CLI_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Images = DMBase.ilImagens
          Properties.Items = <
            item
              ImageIndex = 30
              Value = 'A'
            end
            item
              ImageIndex = 31
              Value = 'I'
            end>
          Width = 39
        end
        object cxgrdCadastroDBTableView1CLI_ID: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_ID'
          Width = 65
        end
        object cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
          Width = 307
        end
        object cxgrdCadastroDBTableView1CLI_FANTASIA_APELIDO: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_FANTASIA_APELIDO'
          Width = 268
        end
        object cxgrdCadastroDBTableView1CLI_CNPJ_CPF: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_CNPJ_CPF'
          Width = 108
        end
        object cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'CID_NOME'
          Width = 153
        end
        object cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn
          DataBinding.FieldName = 'VDR_FANTASIA_APELIDO'
          Width = 148
        end
        object cxgrdCadastroDBTableView1CLI_IE_RG: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_IE_RG'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_ENDERECO: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_ENDERECO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_COMPLEMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_COMPLEMENTO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_NUMERO: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_NUMERO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_BAIRRO: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_BAIRRO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_CEP: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_CEP'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_TELEFONE: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_TELEFONE'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_FAX: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_FAX'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_CELULAR: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_CELULAR'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_EMAIL: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_EMAIL'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_CONTATO: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_CONTATO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_DT_CADASTRO: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_DT_CADASTRO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_DT_NASCIMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_DT_NASCIMENTO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_LIMITE_CREDITO: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_LIMITE_CREDITO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_VENDEDOR: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_VENDEDOR'
          Visible = False
        end
        object cxgrdCadastroDBTableView1EST_SIGLA: TcxGridDBColumn
          DataBinding.FieldName = 'EST_SIGLA'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_REGIAO: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_REGIAO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'REG_DESCRICAO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CLI_TIPO_PESSOA: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_TIPO_PESSOA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'F'#205'SICA'
              ImageIndex = 0
              Value = 'F'
            end
            item
              Description = 'JUR'#205'DICA'
              Value = 'J'
            end
            item
              Description = 'CONS.FINAL'
              Value = 'C'
            end>
          Width = 71
        end
        object cxgrdCadastroDBTableView1CLI_DT_INICIO: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_DT_INICIO'
          Width = 77
        end
        object cxgrdCadastroDBTableView1CLI_GRUPO: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_GRUPO'
        end
        object cxgrdCadastroDBTableView1CLIG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CLIG_DESCRICAO'
          Width = 179
        end
        object cxgrdbclmnCadastroDBTableView1CLI_REDE: TcxGridDBColumn
          Caption = 'Rede'
          DataBinding.FieldName = 'CLI_REDE'
        end
        object cxgrdbclmnCLI_GERAR_BOLETOS: TcxGridDBColumn
          Caption = 'Boletos'
          DataBinding.FieldName = 'CLI_GERAR_BOLETOS'
          Width = 43
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 466
      Width = 1134
      ExplicitTop = 465
      ExplicitWidth = 1130
      inherited acttb1: TActionToolBar
        Width = 1132
        ActionManager = actmgrLegenda
        ExplicitWidth = 1128
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1144
    Caption = 'Cadastro de Clientes'
    ExplicitWidth = 1140
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 416
    PixelsPerInch = 96
    inherited cxstylCor1: TcxStyle
      AssignedValues = [svColor, svFont]
    end
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 232
    Top = 416
  end
  inherited pmOpcoes: TPopupMenu
    object AlterarVrios1: TMenuItem [0]
      Caption = 'Alterar V'#225'rios'
      ImageIndex = 8
      OnClick = AlterarVrios1Click
    end
    object Exportarcadastrocompleto: TMenuItem
      Caption = 'Exportar cadastro completo'
      OnClick = ExportarcadastrocompletoClick
    end
    object ExportarDadosSite1: TMenuItem
      Caption = 'Exportar Dados Site'
      OnClick = ExportarDadosSite1Click
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42327.392007291670000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  object ilCliente: TImageList [8]
    ColorDepth = cd32Bit
    Left = 392
    Top = 288
    Bitmap = {
      494C010102000800040010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000100070207021A020A042D040A042D0207021A000000070000
      0000000000000000000000000000000000000000000000000000000000000000
      000100000000000000000202060C06060C1D03030F2303030B19000003080000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000107170946123713961D5320CE2C662FE43A6E3BE439673BCE214123960716
      0845000000010000000000000000000000000000000000000000000000000000
      000006060C180D0D36680C0C63AB151582D020208EDB2E2E88CD2424639F0C0C
      2D54010105080000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000010101061234
      1481226625FC226A25FF317333FF47844AFF5F9360FF73A375FF6FA071FF4782
      4AFD103412820001000600000000000000000000000000000000000000000808
      1C28101074B905059BFF04049FFF1C1CA8FF3939B3FF5252BDFF5757BFFF3838
      B0FF1313669E03030C1200000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000010002153D15922369
      26FF226925FF216725FF307131FF438044FF548C57FF639765FF6C9D6EFF6497
      65FF3C7B3FFF123B1592000000020000000000000000000000000707161F0E0E
      87D6000099FF000098FF07079DFF1D1DA6FF3131AEFF4141B4FF4A4AB6FF4242
      B5FF2121A8FF111175B70303070B000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000A1E0A4B236724FF2267
      24FF246826FF216623FF276A28FF3B753AFF488249FF50864FFF4E854EFF4E85
      4EFF437C43FF2A6C2BFF091B074B0000000000000000000003050F0F6AA80000
      98FF000098FF000099FF00009AFF0D0D9FFF2121A6FF2929A9FF2B2BA9FF2B2B
      AAFF1C1CA5FF08089DFF0D0D4973000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000001010006194A1AB8276B29FF266B
      29FF226824FF246927FF206824FF246C29FF307434FF35783BFF3A7B3EFF387B
      3DFF2C7433FF226E2BFF194E1EB801010106000000000909294007079CFD0000
      99FF01019AFF00009AFF00009AFF00009AFF09099FFF0F0FA2FF1111A3FF1010
      A4FF0707A1FF00009CFF0A0A91E40707161F0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000061A0A3D1F6E2CF3348243FF3281
      40FF1C742CFF1E762EFF1D7831FF227C35FF267E3AFF26803CFF217D36FF1F7D
      36FF1D7D36FF1C7D36FF1D7834F3061F0C3D020206090F0F699D0B0BA6FF2626
      B0FF0909A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0101AAFF151560850000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000A3A177321883FFF469D60FF3B98
      57FF128334FF17883BFF359855FF47A264FF47A266FF46A365FF349955FF1A8D
      41FF158D40FF198F42FF199043FF0C411E7304041219111198DB2424B8FF5B5B
      CBFF1414B4FF0000A9FF0A0AB2FF1F1FBAFF2222BBFF2222BBFF1313B8FF0000
      B1FF0000B2FF0000B4FF0000B3FF1B1B9BD10000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000A46207A1E964AFF239B51FF1295
      45FF229B51FF32A45EFF4DB174FF6CBF8DFF72C293FF6DC190FF54B67BFF2CA7
      5CFF129B4AFF149E4CFF16A050FF0A4D277A0202151D1111ADEC1E1EC0FF2121
      C1FF0404B7FF1010BCFF2525C4FF4848CFFF5353D1FF5353D2FF3E3ECDFF1313
      C3FF0000BBFF0000BDFF0000BEFF1818B0E60000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000733194F119F50FA0AA04BFF38B4
      6EFF8DD4AEFF86D2A8FF6DCA97FF8AD5ACFF9EDCBBFF8ED7B0FF65CA93FF39BB
      74FF1BB060FF14B05DFF11AF5BFA05371D4F060611141818A0CB0000BDFF0606
      BDFF6464DCFF9494E7FF5C5CDBFF6868DEFF8383E3FF7C7CE3FF5656DCFF2727
      D0FF0404C7FF0000C7FF0000C9FF1D1D9BBD0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000010F061404944BD139C37CFFA3E4
      C2FFAEE9CCFFC2F0D9FFC6F1DBFFC1EED9FFC6F2DBFFA9E9C9FF7BDCADFF55D4
      96FF31CC80FF14C46EFF09A258D101100814020203030909637B0505CCFF7A7A
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7777E7FF4F4F
      E0FF2626D9FF0202D2FF0101D4FF1010505C0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000552A6E21D180FFAAED
      CFFFDFF6EBFFDAF8EAFFE4FCF1FFE0FAEFFFCDF5E3FFB5F3D5FF8EEBBFFF62E1
      A7FF29D788FF07D477FF025B336E000000000000000000001F250808C9ED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7A7A
      EEFF3A3AE4FF0101DEFF0A0AADC5050509090000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000C050E00A453C72DE0
      90FFD7F9EAFFFFFFFFFFFEFCFDFFDBF8EBFFBFF5DDFFAAF3D1FF80EDBDFF3EE5
      9DFF07E284FF00B062C7000D080E000000000000000000000000000065741212
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7474
      F1FF1818E9FF0000E8FF0A0A4146000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000001A0D1E00A8
      54BD26EE97FF8BF9CBFFCBFBE8FFC5FAE3FFA0F7D3FF72F6BFFF32F3A2FF06F1
      8DFF00B165BD001D111E00000000000000000000000000000000010108080000
      8B991717EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7878F6FF2222
      F4FF0202F2FF09096C7200000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000011
      07120061316803C36FC81EF198F528FDA7FF20FCA4FF10F395F500C573C80065
      3A6800120A120000000000000000000000000000000000000000000000000000
      070700005C610606CAD32F2FF9FF4B4BFCFF4B4BFCFF3030FCFF1010FAFF0505
      BDC10707484B0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000F060F00422544007442740074437400442744000F090F0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000004041A1B070774751010C7C70D0DE3E31515BBBB0C0C5F5F0303
      0E0E000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 136
    Top = 416
  end
  object actmgrLegenda: TActionManager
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
              end
              item
                Action = actTodos
                Caption = '&Todos'
                ImageIndex = 2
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
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 2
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
              end
              item
                Action = actTodos
                Caption = '&Todos'
                ImageIndex = 2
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
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 2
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
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 32
          end
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 32
          end
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 32
          end
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 32
          end
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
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
            Caption = '&Inativo'
            ImageIndex = 31
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 32
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilImagens
    Left = 752
    Top = 352
    StyleName = 'Platform Default'
    object actTodos: TAction
      Category = 'Legenda'
      Caption = 'Todos'
      ImageIndex = 32
      OnExecute = actTodosExecute
    end
    object actAtivo: TAction
      Category = 'Legenda'
      Caption = 'Ativo'
      ImageIndex = 30
      OnExecute = actAtivoExecute
    end
    object actInativo: TAction
      Category = 'Legenda'
      Caption = 'Inativo'
      ImageIndex = 31
      OnExecute = actInativoExecute
    end
  end
end
