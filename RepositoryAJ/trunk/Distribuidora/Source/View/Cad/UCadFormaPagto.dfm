inherited FrmCadFormaPagto: TFrmCadFormaPagto
  Caption = 'Sistema de Gest'#227'o - Financeiro'
  ClientWidth = 1010
  OnClose = FormClose
  ExplicitWidth = 1022
  ExplicitHeight = 636
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1010
    ExplicitWidth = 1006
    ExplicitHeight = 556
    inherited pnlControles: TPanel
      Width = 1000
      ExplicitTop = 491
      ExplicitWidth = 996
      object bvl1: TBevel [0]
        Left = 150
        Top = 1
        Width = 2
        Height = 56
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 245
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 346
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 144
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 447
      end
      inherited btnCancelar: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 850
      end
      inherited btnImprimir: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 749
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        ExplicitLeft = 548
      end
      inherited btnSair: TcxButton
        Left = 509
        LookAndFeel.SkinName = ''
        TabOrder = 8
        ExplicitLeft = 648
      end
      inherited btn1: TBitBtn
        TabOrder = 7
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1000
      ExplicitWidth = 996
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'Descri'#231#227'o'
          'C'#243'digo')
        Text = 'Descri'#231#227'o'
        ExplicitWidth = 216
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 756
        Width = 756
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 365
      end
      inherited btnFiltrar: TcxButton
        Left = 836
        LookAndFeel.SkinName = ''
        ExplicitLeft = 832
      end
      inherited btnConfigura: TcxButton
        Left = 918
        LookAndFeel.SkinName = ''
        ExplicitLeft = 914
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1000
      Height = 384
      ExplicitTop = 52
      ExplicitWidth = 1000
      ExplicitHeight = 384
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMFormaPagto.dsLISTA_FORMA_PAGTO
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0.00'
            Kind = skCount
            FieldName = 'FPG_ID'
            Column = cxgrdCadastroDBTableView1FPG_STATUS
          end>
        OptionsData.Editing = True
        object cxgrdCadastroDBTableView1FPG_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'FPG_STATUS'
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
          Options.Editing = False
          Width = 48
        end
        object cxgrdCadastroDBTableView1FPG_ID: TcxGridDBColumn
          DataBinding.FieldName = 'FPG_ID'
          Options.Editing = False
          Width = 49
        end
        object cxgrdCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'FPG_DESCRICAO'
          Options.Editing = False
          Width = 275
        end
        object cxgrdCadastroDBTableView1FPG_DESCRICAO_RESUMIDA: TcxGridDBColumn
          DataBinding.FieldName = 'FPG_DESCRICAO_RESUMIDA'
          Options.Editing = False
          Width = 181
        end
        object gridItensDBTableView1FPG_ORDEM: TcxGridDBColumn
          DataBinding.FieldName = 'FPG_ORDEM'
          Width = 44
        end
        object gridItensDBTableView1FPG_USAR_NFCE: TcxGridDBColumn
          DataBinding.FieldName = 'FPG_USAR_NFCE'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              Value = 'N'
            end>
          Options.Editing = False
          Width = 44
        end
        object cxgrdCadastroDBTableView1FPG_NR_PARCELAS: TcxGridDBColumn
          DataBinding.FieldName = 'FPG_NR_PARCELAS'
          Options.Editing = False
          Width = 88
        end
        object cxgrdCadastroDBTableView1FPG_ENTRADA: TcxGridDBColumn
          DataBinding.FieldName = 'FPG_ENTRADA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'N'#195'O'
              Value = 'N'
            end>
          Properties.PopupAlignment = taCenter
          Options.Editing = False
          Width = 53
        end
        object cxgrdCadastroDBTableView1FPG_VALOR_MINIMO: TcxGridDBColumn
          DataBinding.FieldName = 'FPG_VALOR_MINIMO'
          Options.Editing = False
          Width = 78
        end
        object cxgrdbclmnCadastroDBTableView1FPG_EXPORTAR: TcxGridDBColumn
          DataBinding.FieldName = 'FPG_EXPORTAR'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'N'#195'O'
              Value = 'N'
            end>
          Options.Editing = False
          Width = 55
        end
        object cxgrdCadastroDBTableView1FPG_FORMA_PAGTO_NFE: TcxGridDBColumn
          DataBinding.FieldName = 'FPG_FORMA_PAGTO_NFE'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = '01=DINHEIRO'
              ImageIndex = 0
              Value = '01'
            end
            item
              Description = '02=CHEQUE'
              Value = '02'
            end
            item
              Description = '03=CART'#195'O DE CR'#201'DITO'
              Value = '03'
            end
            item
              Description = '04=CART'#195'O DE D'#201'BITO'
              Value = '04'
            end
            item
              Description = '05=CR'#201'DITO LOJA'
              Value = '05'
            end
            item
              Description = '10=VALE ALIMENTA'#199#195'O'
              Value = '10'
            end
            item
              Description = '11=VALE REFEI'#199#195'O'
              Value = '11'
            end
            item
              Description = '12=VALE PRESENTE'
              Value = '12'
            end
            item
              Description = '13=VALE COMBUST'#205'VEL'
              Value = '13'
            end
            item
              Description = '14=DUPLICATA MERCANTIL'
              Value = '14'
            end
            item
              Description = '15=BOLETO BANC'#193'RIO'
              Value = '15'
            end
            item
              Description = '90=SEM PAGAMENTO'
              Value = '90'
            end
            item
              Description = '99=OUTROS'
              Value = '99'
            end
            item
              Description = '16=DEPOSITO BANC'#193'RIO'
              Value = '16'
            end
            item
              Description = '17=PAGAMENTO INSTANT'#194'NEO (PIX)'
              Value = '17'
            end
            item
              Description = '18=TRANSFER'#202'NCIA BANC'#193'RIA'
              Value = '18'
            end
            item
              Description = '19=PROGRAMA FIDELIDADE'
              Value = '19'
            end>
          Options.Editing = False
          Width = 149
        end
        object cxgrdCadastroDBTableView1FPG_NOTA_FISCAL: TcxGridDBColumn
          DataBinding.FieldName = 'FPG_NOTA_FISCAL'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = #192' VISTA'
              ImageIndex = 0
              Value = 'V'
            end
            item
              Description = #192' PRAZO'
              Value = 'P'
            end
            item
              Description = 'OUTROS'
              Value = 'O'
            end>
          Options.Editing = False
          Width = 95
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 1000
      ExplicitTop = 464
      ExplicitWidth = 996
      inherited acttb1: TActionToolBar
        Width = 998
        ActionManager = actmgrLegenda
        ExplicitWidth = 994
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 441
      ExplicitTop = 443
      ExplicitWidth = 996
      ExplicitHeight = 24
      Width = 1000
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1010
    Caption = 'Cadastro de Formas de Pagamento'
    ExplicitWidth = 1006
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42339.669730787030000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object ilFormaPagto: TImageList [8]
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
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited tmrPesquisa: TTimer
    OnTimer = nil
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
    end
    object actAtivo: TAction
      Category = 'Legenda'
      Caption = 'Ativo'
      ImageIndex = 30
    end
    object actInativo: TAction
      Category = 'Legenda'
      Caption = 'Inativo'
      ImageIndex = 31
    end
  end
end
