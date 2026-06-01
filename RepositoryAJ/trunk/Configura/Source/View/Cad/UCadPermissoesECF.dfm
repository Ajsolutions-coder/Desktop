inherited frmCadPermissoesECF: TfrmCadPermissoesECF
  Caption = 'Permiss'#245'es Pr'#233'-Venda'
  ClientWidth = 1356
  OnClose = FormClose
  ExplicitWidth = 1372
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1356
    ExplicitWidth = 1356
    inherited pnlControles: TPanel
      Width = 1346
      ExplicitTop = 483
      ExplicitWidth = 1342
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
        Left = 409
        LookAndFeel.SkinName = ''
        ExplicitLeft = 409
      end
      inherited btnCancelar: TcxButton
        Left = 308
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 308
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
        OnClick = btnImprimirClick
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1346
      ExplicitWidth = 1346
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'NOME')
        Text = ''
        ExplicitWidth = 337
        Width = 337
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 840
        Width = 840
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1251
        Properties.OnChange = chkTodaPartePropertiesChange
        ExplicitLeft = 1247
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 623
        Width = 623
      end
      inherited btnConfigura: TcxButton
        Left = 1303
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1299
      end
      inherited btnFiltrar: TcxButton
        Left = 1263
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 1259
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1346
      ExplicitWidth = 1342
      ExplicitHeight = 405
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMPermissoesECF.dsLISTA__PERMISSOES_ECF
        object cxgrdbclmnCadastroDBTableView1PER_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'PER_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 1
              Value = 'I'
            end>
          Properties.ShowDescriptions = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 48
        end
        object cxgrdbclmnCadastroDBTableView1PER_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PER_ID'
          Width = 50
        end
        object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 147
        end
        object cxgrdbclmnCadastroDBTableView1PER_ABRIR_GAVETA: TcxGridDBColumn
          Caption = 'Gaveta'
          DataBinding.FieldName = 'PER_ABRIR_GAVETA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object cxgrdbclmnCadastroDBTableView1PER_CANCELAR_CUPOM: TcxGridDBColumn
          Caption = 'Can. Cupom'
          DataBinding.FieldName = 'PER_CANCELAR_CUPOM'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object cxgrdbclmnCadastroDBTableView1PER_CANCELAR_ITEM: TcxGridDBColumn
          Caption = 'Can. Item'
          DataBinding.FieldName = 'PER_CANCELAR_ITEM'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object cxgrdbclmnCadastroDBTableView1PER_DESCONTO_CUPOM: TcxGridDBColumn
          Caption = 'Desc. Cupom'
          DataBinding.FieldName = 'PER_DESCONTO_CUPOM'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object cxgrdbclmnCadastroDBTableView1PER_DESCONTO_ITEM: TcxGridDBColumn
          Caption = 'Desc. Item'
          DataBinding.FieldName = 'PER_DESCONTO_ITEM'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object cxgrdbclmnCadastroDBTableView1PER_FECHAMENTO_CAIXA: TcxGridDBColumn
          Caption = 'Fechar Cx'
          DataBinding.FieldName = 'PER_FECHAMENTO_CAIXA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderAlignmentHorz = taCenter
          Width = 66
        end
        object cxgrdbclmnCadastroDBTableView1PER_LEITURA_X: TcxGridDBColumn
          DataBinding.FieldName = 'PER_LEITURA_X'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderAlignmentHorz = taCenter
          Width = 59
        end
        object cxgrdbclmnPER_LIBERACAOVENDA: TcxGridDBColumn
          Caption = 'Lib. Venda'
          DataBinding.FieldName = 'PER_LIBERAR_VENDA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object gridItensDBTableView1PER_LIBERAR_LIMITE: TcxGridDBColumn
          DataBinding.FieldName = 'PER_LIBERAR_LIMITE'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          Width = 50
        end
        object cxgrdbclmnCadastroDBTableView1PER_REDUCAO_Z: TcxGridDBColumn
          DataBinding.FieldName = 'PER_REDUCAO_Z'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object cxgrdbclmnCadastroDBTableView1PER_SANGRIA: TcxGridDBColumn
          DataBinding.FieldName = 'PER_SANGRIA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object cxgrdbclmnCadastroDBTableView1PER_SUPRIMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'PER_SUPRIMENTO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderAlignmentHorz = taCenter
          Width = 71
        end
        object cxgrdbclmnCadastroDBTableView1PER_SAIR_SISTEMA: TcxGridDBColumn
          Caption = 'Sair Sistema'
          DataBinding.FieldName = 'PER_SAIR_SISTEMA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxgrdbclmnCadastroDBTableView1PER_FILTRAR_VENDA: TcxGridDBColumn
          DataBinding.FieldName = 'PER_FILTRAR_VENDA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          Width = 75
        end
        object cxgrdbclmnCadastroDBTableView1PER_ALTERAR_PRECO: TcxGridDBColumn
          DataBinding.FieldName = 'PER_ALTERAR_PRECO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ilPermissoes
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              ImageIndex = 1
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          Width = 75
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 1346
      ExplicitTop = 456
      ExplicitWidth = 1342
      inherited acttb1: TActionToolBar
        Width = 1344
        ExplicitWidth = 1340
      end
    end
    inherited pgbStatus: TcxProgressBar
      Width = 1346
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1356
    Caption = 'Cadastro de Permiss'#245'es'
    ExplicitWidth = 1352
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42832.667217268520000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  object ilPermissoes: TImageList
    ColorDepth = cd32Bit
    Left = 344
    Top = 312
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
end
