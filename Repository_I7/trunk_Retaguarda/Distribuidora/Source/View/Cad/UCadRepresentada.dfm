inherited FrmCadRepresentada: TFrmCadRepresentada
  Caption = 'Representada'
  ClientWidth = 1909
  OnClose = FormClose
  ExplicitWidth = 1921
  ExplicitHeight = 636
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1909
    ExplicitWidth = 1905
    ExplicitHeight = 556
    inherited pnlControles: TPanel
      Width = 1899
      ExplicitTop = 491
      ExplicitWidth = 1895
      object bvl1: TBevel [0]
        Left = 101
        Top = 1
        Width = 2
        Height = 56
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
      end
      inherited btnImprimir: TcxButton
        Left = 409
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 812
        LookAndFeel.SkinName = ''
        TabOrder = 8
      end
      inherited btn1: TBitBtn
        TabOrder = 7
      end
      object btnReceber: TcxButton
        Left = 711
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
        TabOrder = 9
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnReceberClick
        ExplicitLeft = 611
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1899
      ExplicitWidth = 1895
      inherited lb1: TLabel
        Left = 84
        ExplicitLeft = 87
      end
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'RAZ'#195'O SOCIAL / NOME'
          'NOME FANTASIA / APELIDO'
          'C'#211'DIGO'
          'CNPJ / CPF')
        Text = 'RAZ'#195'O SOCIAL / NOME'
        ExplicitWidth = 1242
        Width = 1246
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 718
        Width = 718
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1811
        Properties.OnChange = chkTodaPartePropertiesChange
        ExplicitLeft = 1807
        ExplicitWidth = 75
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 1453
        Width = 1457
      end
      inherited btnConfigura: TcxButton
        Left = 1856
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1852
      end
      inherited btnFiltrar: TcxButton
        Left = 1816
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1812
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1899
      ExplicitWidth = 1895
      ExplicitHeight = 413
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMRepresentada.dsLISTA_REPRESENTADA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'VDR_ID'
          end
          item
            Kind = skCount
            Column = cxgrdbclmnCadastroDBTableView1REP_STATUS
          end>
        object cxgrdbclmnCadastroDBTableView1REP_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'REP_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilImagens
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 30
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 31
              Value = 'I'
            end>
          Properties.ShowDescriptions = False
          Width = 49
        end
        object cxgrdbclmnCadastroDBTableView1REP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'REP_ID'
        end
        object cxgrdbclmnCadastroDBTableView1REP_TIPO_PESSOA: TcxGridDBColumn
          DataBinding.FieldName = 'REP_TIPO_PESSOA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'FISICA'
              ImageIndex = 0
              Value = 'F'
            end
            item
              Description = 'JURIDICA'
              Value = 'J'
            end>
          Width = 87
        end
        object cxgrdbclmnCadastroDBTableView1REP_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'REP_RSOCIAL_NOME'
          Width = 432
        end
        object cxgrdbclmnCadastroDBTableView1REP_FANTASIA_APELIDO: TcxGridDBColumn
          DataBinding.FieldName = 'REP_FANTASIA_APELIDO'
          Visible = False
        end
        object cxgrdbclmnCadastroDBTableView1REP_CNPJ_CPF: TcxGridDBColumn
          DataBinding.FieldName = 'REP_CNPJ_CPF'
          Width = 143
        end
        object cxgrdbclmnCadastroDBTableView1REP_IE_RG: TcxGridDBColumn
          DataBinding.FieldName = 'REP_IE_RG'
        end
        object cxgrdbclmnCadastroDBTableView1REP_ENDERECO: TcxGridDBColumn
          DataBinding.FieldName = 'REP_ENDERECO'
          Width = 412
        end
        object cxgrdbclmnCadastroDBTableView1REP_COMPLEMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'REP_COMPLEMENTO'
        end
        object cxgrdbclmnCadastroDBTableView1REP_NUMERO: TcxGridDBColumn
          DataBinding.FieldName = 'REP_NUMERO'
        end
        object cxgrdbclmnCadastroDBTableView1REP_BAIRRO: TcxGridDBColumn
          Caption = 'Bairro'
          DataBinding.FieldName = 'REP_BAIRRO'
        end
        object cxgrdbclmnCadastroDBTableView1REP_CIDADE: TcxGridDBColumn
          DataBinding.FieldName = 'REP_CIDADE'
          Visible = False
        end
        object cxgrdbclmnCadastroDBTableView1REP_CEP: TcxGridDBColumn
          DataBinding.FieldName = 'REP_CEP'
        end
        object cxgrdbclmnCadastroDBTableView1REP_TELEFONE: TcxGridDBColumn
          DataBinding.FieldName = 'REP_TELEFONE'
        end
        object cxgrdbclmnCadastroDBTableView1REP_FAX: TcxGridDBColumn
          DataBinding.FieldName = 'REP_FAX'
        end
        object cxgrdbclmnCadastroDBTableView1REP_CELULAR: TcxGridDBColumn
          DataBinding.FieldName = 'REP_CELULAR'
        end
        object cxgrdbclmnCadastroDBTableView1REP_EMAIL: TcxGridDBColumn
          DataBinding.FieldName = 'REP_EMAIL'
        end
        object cxgrdbclmnCadastroDBTableView1REP_CONTATO: TcxGridDBColumn
          DataBinding.FieldName = 'REP_CONTATO'
        end
        object cxgrdbclmnCadastroDBTableView1REP_DT_CADASTRO: TcxGridDBColumn
          DataBinding.FieldName = 'REP_DT_CADASTRO'
          Width = 81
        end
        object cxgrdbclmnCadastroDBTableView1REP_DT_INSTITUICAO: TcxGridDBColumn
          DataBinding.FieldName = 'REP_DT_INSTITUICAO'
          Width = 85
        end
        object cxgrdbclmnCadastroDBTableView1CID_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'CID_NOME'
          Width = 225
        end
        object cxgrdbclmnCadastroDBTableView1EST_SIGLA: TcxGridDBColumn
          DataBinding.FieldName = 'EST_SIGLA'
          Width = 51
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 1899
      ExplicitTop = 464
      ExplicitWidth = 1895
      inherited acttb1: TActionToolBar
        Width = 1897
        ActionManager = actmgrLegenda
        ExplicitWidth = 1893
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1909
    Caption = 'Cadastro de Vendedores'
    ExplicitWidth = 1905
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419392361110000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  object ilVendedor: TImageList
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
      000000000000000000000000FFFFFF000000EC1F000000000000F00700000000
      0000E003000000000000C0010000000000008001000000000000800000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000008000000000000000C001000000000000C00300000000
      0000E007000000000000F80F0000000000000000000000000000000000000000
      000000000000}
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
