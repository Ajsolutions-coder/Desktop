inherited FrmMovMovimentoCaixa: TFrmMovMovimentoCaixa
  Caption = 'Movimento de Caixa'
  ClientWidth = 1084
  StyleElements = [seFont, seClient, seBorder]
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnResize = FormResize
  ExplicitWidth = 1100
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1084
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1084
    inherited pnlControles: TPanel
      Width = 1074
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 1074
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
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnCancelar: TcxButton
        Left = 308
        LookAndFeel.SkinName = ''
        ExplicitLeft = 308
      end
      inherited btnImprimir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
        OnClick = btnImprimirClick
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1074
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 1074
      inherited lb1: TLabel
        Left = 11
        StyleElements = [seFont, seClient, seBorder]
        ExplicitLeft = 11
      end
      inherited lb2: TLabel
        StyleElements = [seFont, seClient, seBorder]
      end
      inherited Label3: TLabel
        StyleElements = [seFont, seClient, seBorder]
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 151
        Width = 151
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 973
        ExplicitLeft = 973
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 300
        Width = 300
      end
      inherited btnFiltrar: TcxButton
        Left = 910
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 910
      end
      inherited btnConfigura: TcxButton
        Left = 992
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 992
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1074
      Height = 385
      ExplicitWidth = 1074
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        OnFocusedRecordChanged = cxgrdCadastroDBTableView1FocusedRecordChanged
        DataController.DataSource = DMMovimentoCaixa.dsLISTA_MOVIMENTO_CAIXA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'MOV_ID'
            Column = cxgrdbclmnCadastroDBTableView1MOV_STATUS
          end
          item
            Format = ',0.00'
            Kind = skSum
            Column = cxgrdbclmnCadastroDBTableView1MOV_VALOR
          end>
        object cxgrdbclmnCadastroDBTableView1MOV_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilImagens
          Properties.Items = <
            item
              Description = 'COMPENSADO'
              ImageIndex = 33
              Value = 'P'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 7
              Value = 'C'
            end
            item
              Description = 'AGENDADO'
              ImageIndex = 39
              Value = 'A'
            end>
          Properties.ShowDescriptions = False
          Width = 47
        end
        object cxgrdbclmnCadastroDBTableView1MOV_ID: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_ID'
          Width = 77
        end
        object cxgrdbclmnCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_DT_EMISSAO'
          Width = 88
        end
        object cxgrdbclmnCadastroDBTableView1MOV_DEBITO_CREDITO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_DEBITO_CREDITO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'D'#201'BITO'
              ImageIndex = 0
              Value = 'D'
            end
            item
              Description = 'CR'#201'DITO'
              Value = 'C'
            end>
          Width = 95
        end
        object cxgrdbclmnCadastroDBTableView1MOV_ESPECIE_MOEDA: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_ESPECIE_MOEDA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'DINHEIRO'
              ImageIndex = 0
              Value = 'DN'
            end
            item
              Description = 'CART'#195'O CRED'
              Value = 'CC'
            end
            item
              Description = 'CHEQUE'
              Value = 'CH'
            end
            item
              Description = 'TRANS.BANC.'
              Value = 'TB'
            end
            item
              Description = 'BOLETO'
              Value = 'BL'
            end
            item
              Description = 'CR'#201'DITO'
              Value = 'CR'
            end
            item
              Description = 'CART'#195'O DEB'
              Value = 'CD'
            end
            item
              Description = 'PRAZO'
              Value = 'PZ'
            end
            item
              Description = 'PIX'
              Value = 'PX'
            end
            item
              Description = 'FATURA'
              Value = 'FT'
            end>
          Width = 101
        end
        object cxgrdbclmnCadastroDBTableView1MOV_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_VALOR'
          Styles.Content = cxstylCor3
          Width = 90
        end
        object cxgrdbclmnCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_DT_AGENDADO'
          Width = 90
        end
        object cxgrdbclmnCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_DT_COMPENSADO'
          Width = 92
        end
        object cxgrdbclmnCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_HISTORICO'
          Width = 238
        end
        object cxgrdbclmnCadastroDBTableView1MOV_CAIXA: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_CAIXA'
          Width = 47
        end
        object cxgrdbclmnCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CAX_DESCRICAO'
          Width = 174
        end
        object cxgrdbclmnCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_CODIGO'
          Width = 90
        end
        object cxgrdbclmnCadastroDBTableView1PLC_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_DESCRICAO'
          Width = 169
        end
        object cxgrdbclmnCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_USUARIO'
        end
        object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 158
        end
        object cxgrdbclmnCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_ORIGEM'
          Width = 95
        end
        object cxgrdbclmnCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_ID_ORIGEM'
          Width = 78
        end
        object cxgrdbclmnCadastroDBTableView1MOV_FECHAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_FECHAMENTO'
        end
        object cxgrdbclmnCadastroDBTableView1MOV_PACIENTE: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_PACIENTE'
          Width = 328
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 1074
      StyleElements = [seFont, seClient, seBorder]
      ExplicitTop = 466
      ExplicitWidth = 1074
      inherited acttb1: TActionToolBar
        Width = 1072
        ActionManager = actmgrLegenda
        ExplicitWidth = 1072
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 442
      ExplicitWidth = 1074
      ExplicitHeight = 24
      Width = 1074
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1084
    Caption = 'Movimento de Caixa'
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1084
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited pmOpcoes: TPopupMenu
    Left = 192
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.439926527780000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  object ilMovimentoCaixa: TImageList
    ColorDepth = cd32Bit
    Left = 48
    Top = 128
    Bitmap = {
      494C010103000800040010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000909090A1E1E1E2336363644363636441E1E1E230909090A0000
      0000000000000000000000000000000000000000000000000000000000000000
      000100000000000000000B0B0B0C1C1C1C1D2222222318181819070707080000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000060606071919191A2C2C2C2D2C2C2C2D1919191A060606070000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000606
      0607424242567E7C7CA99D837BDD9D6B60EDA37369EDA4908ADD7F7E7DA94242
      4256060606070000000000000000000000000000000000000000000000000000
      000017171718636363688A8A92AB8282A4D07A7AA7DB8C8CA4CD88888C9F5151
      5154070707080000000000000000000000000000000000000000000000000000
      000145454546888A88968A9A8CCE749374E47A977AE4929F92CE898A89964444
      4445000000010000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000D0D0D0E7473
      739B720F00FF740F00FF851F07FF933723FFA14F3BFFAD6555FFAE6251FF943A
      26FF7473739B0D0D0D0E00000000000000000000000000000000000000002727
      27288C8C9AB900009BFF00009FFF1616A8FF3333B3FF4C4CBDFF5151BFFF3232
      B0FF87878C9E1111111200000000000000000000000000000000050505067A7A
      7A812B692EFC1C641FFF2B6D2DFF418444FF59935AFF6DA36FFF69A06BFF4B86
      4EFD7B7B7B820505050600000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000060606077F7C7CA97311
      00FF731100FF720F00FF811A03FF8D2E19FF98412CFF9D4D39FFA25241FFA150
      3EFF8D2E14FF7F7C7CA9060606070000000000000000000000001E1E1E1F7979
      A5D6000099FF000098FF01019DFF1717A6FF2B2BAEFF3B3BB4FF4444B6FF3C3C
      B5FF1B1BA8FF8C8C99B70A0A0A0B000000000000000001010102868786921D63
      20FF1C631FFF1B611FFF2A6B2BFF3D803EFF4E8C51FF5D975FFF669D68FF5E97
      5FFF367539FF8687869201010102000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000049494960731000FF720F
      00FF721000FF720E00FF741100FF83210AFF8D2F1BFF903522FF8F3521FF9034
      21FF8A2A15FF751300FF494949600000000000000000040404058B8B92A80000
      98FF000098FF000099FF00009AFF07079FFF1B1BA6FF2323A9FF2525A9FF2525
      AAFF1616A5FF02029DFF6C6C6C7300000000000000004A4A4A4B1D611EFF1C61
      1EFF1E6220FF1B601DFF216422FF356F34FF428243FF4A8649FF488548FF4885
      48FF3D763DFF246625FF4A4A4A4B000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000F0F0F119A8B87CF801800FF7516
      00FF720F00FF741300FF731100FF751300FF831D02FF872307FF87260BFF8724
      08FF831A00FF801700FF9B8C87CF0F0F0F11000000003F3F3F400B0BA0FD0000
      99FF00009AFF00009AFF00009AFF00009AFF03039FFF0909A2FF0B0BA3FF0A0A
      A4FF0101A1FF00009CFF6060A9E41E1E1E1F05050506929992B8216523FF2065
      23FF1C621EFF1E6321FF1A621EFF1E6623FF2A6E2EFF2F7235FF347538FF3275
      37FF266E2DFF1C6825FF929A93B8050505060000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000044444459842502FE943613FF8F2F
      0BFF851D00FF882200FF882100FF8B2200FF8A2400FF8B2700FF8C2600FF8C28
      00FF8E2800FF8F2B00FF8E3300FE444444590808080986868B9D0505A6FF2020
      B0FF0303A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF79797A853C3C3C3D478251F32E823DFF2C81
      3AFF166E26FF187028FF17722BFF1C762FFF207834FF208036FF1B7730FF1977
      30FF177730FF167730FF468C56F33C3C3C3D0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000071706F97973600FFA75423FFA149
      12FF932E00FF953100FF9F4308FFA75219FFA7541BFFA85419FFA14708FF993A
      00FF9C3C00FF9D3F00FF9D4000FF71706F97181818197575ABDB1E1EB8FF5555
      CBFF0E0EB4FF0000A9FF0404B2FF1919BAFF1C1CBBFF1C1CBBFF0D0DB8FF0000
      B1FF0000B2FF0000B4FF0000B3FF8383ABD16E6F6E731B8839FF409D5AFF3598
      51FF0C832EFF118835FF2F984FFF41A25EFF41A260FF40A35FFF2E994FFF148D
      3BFF0F8D3AFF138F3CFF13903DFF6E6F6F730000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007A7877A2A34900FFA64D05FFA343
      00FFA74C01FFAA5409FFB76B28FFC28A46FFC48E4CFFC58C48FFBC7330FFAF59
      07FFA84C00FFAB5100FFAC5200FF7A7977A21C1C1C1D5252B5EC1818C0FF1B1B
      C1FF0000B7FF0A0ABCFF1F1FC4FF4242CFFF4D4DD1FF4D4DD2FF3838CDFF0D0D
      C3FF0000BBFF0000BDFF0000BEFF6262B7E67475757A189644FF1D9B4BFF0C95
      3FFF1C9B4BFF2CA458FF47B16EFF66BF8DFF6CC293FF67C190FF4EB675FF26A7
      56FF0C9B44FF0E9E46FF10A04AFF7475757A0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545470AE5500FFAC5200FFBC6F
      1EFFD3A662FFD2A25DFFCE9C50FFD7AE6DFFDDB886FFD9B172FFCF9A4BFFC181
      1DFFB96600FFB96600FFBA6600FF54545470131313148686AACB0000BDFF0000
      BDFF5E5EDCFF9494E7FF5656DBFF6262DEFF8383E3FF7676E3FF5050DCFF2121
      D0FF0000C7FF0000C7FF0000C9FF8E8EA2BD4E4E4E4F24A659FA04A045FF32B4
      68FF8DD4AEFF86D2A8FF67CA97FF8AD5ACFF9EDCBBFF8ED7B0FF5FCA93FF33BB
      6EFF15B05AFF0EB057FF24B062FA4E4E4E4F0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001E1E1E23B59669E6C88B21FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB465FFD49F
      3BFFCD8D18FFC78300FFB99E69E61E1E1E23020202037272737B0000CCFF7474
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7171E7FF4949
      E0FF2020D9FF0000D2FF0000D4FF5858595C1313131480AC96D133C376FFA3E4
      C2FFAEE9CCFFC2F0D9FFC6F1DBFFC1EED9FFC6F2DBFFA9E9C9FF75DCADFF4FD4
      96FF2BCC80FF0EC468FF81B09AD1131313140000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000064646487D39718FFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C673FFE0B3
      4CFFD89C17FFD49200FF646464870000000000000000242424254A4AC7ED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7474
      EEFF3434E4FF0000DEFF8686AAC508080809000000006A6B6A6E1BD180FFAAED
      CFFFDFF6EBFFDAF8EAFFE4FCF1FFE0FAEFFFCDF5E3FFB5F3D5FF8EEBBFFF5CE1
      A7FF23D788FF01D471FF6A6B6A6E000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001717171AB2A180D9E3B0
      30FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC766FFE6B5
      33FFE1A600FFB4A680D91717171A0000000000000000000000006C6C6D740C0C
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF6E6E
      F1FF1212E9FF0000E8FF4444444600000000000000000D0D0D0E88AE9BC727E0
      90FFD7F9EAFFFFFFFFFFFEFCFDFFDBF8EBFFBFF5DDFFAAF3D1FF80EDBDFF38E5
      9DFF01E284FF88B19FC70D0D0D0E000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000002727272EB1A3
      83D6EDBD2CFFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE59FFF0C12AFFEDB7
      00FFB3A883D62727272E00000000000000000000000000000000070707088484
      8A991111EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7272F6FF1C1C
      F4FF0000F2FF6B6B6C72000000000000000000000000000000001D1D1D1E8EA9
      9BBD20EE97FF8BF9CBFFCBFBE8FFC5FAE3FFA0F7D3FF6CF6BFFF2CF3A2FF00F1
      8DFF8EAB9FBD1D1D1D1E00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000001A1A
      1A1D5D5D5D7DBAAD81DAF8C81BFFFACE23FFF9CB17FFF9C806FFBAAE7FDA5D5D
      5D7D1A1A1A1D0000000000000000000000000000000000000000000000000606
      06075D5D5D617A7ABAD32929F9FF4545FCFF4545FCFF2A2AFCFF0A0AFAFF8888
      ABC14949494B0000000000000000000000000000000000000000000000001111
      11126565656888B6A2C841E7A2F522FDA7FF1AFCA4FF34E9A1F587B6A3C86565
      6568111111120000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000010101021B1B1B1F4C4C4C657474719A7574739B4D4D4D661C1C1C200101
      0102000000000000000000000000000000000000000000000000000000000000
      0000000000001A1A1A1B6D6D6E758787B1C76464D0E38C8CA6BB5B5B5B5F0D0D
      0D0E000000000000000000000000000000000000000000000000000000000000
      0000000000000E0E0E0F434343446F7070746F707074434343440E0E0E0F0000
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
                Action = act
                Caption = '&Agendado'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Compensado'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Agendado'
            ImageIndex = 1
          end
          item
            Action = act3
            Caption = '&Compensado'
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
                Action = act
                Caption = '&Agendado'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Compensado'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Agendado'
            ImageIndex = 39
          end
          item
            Action = act3
            Caption = '&Compensado'
            ImageIndex = 33
          end
          item
            Action = actBloqueado
            Caption = 'Ca&ncelado'
            ImageIndex = 7
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilImagens
    Left = 752
    Top = 352
    StyleName = 'Platform Default'
    object act: TAction
      Category = 'Legenda'
      Caption = 'Agendado'
      ImageIndex = 39
      OnExecute = actExecute
    end
    object act3: TAction
      Category = 'Legenda'
      Caption = 'Compensado'
      ImageIndex = 33
      OnExecute = act3Execute
    end
    object actBloqueado: TAction
      Category = 'Legenda'
      Caption = 'Cancelado'
      ImageIndex = 7
      OnExecute = actBloqueadoExecute
    end
  end
end
