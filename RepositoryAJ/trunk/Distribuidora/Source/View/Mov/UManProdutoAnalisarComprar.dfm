inherited FrmManProdutoAnalisarComprar: TFrmManProdutoAnalisarComprar
  Caption = 'An'#225'lise compra produtos'
  ClientHeight = 726
  ClientWidth = 1568
  ExplicitWidth = 1580
  ExplicitHeight = 764
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 666
    Width = 1568
    ExplicitTop = 665
    ExplicitWidth = 1564
    inherited btnCancelar: TcxButton
      Left = 1263
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1259
    end
    inherited btnConfirmar: TcxButton
      Left = 1364
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1360
    end
    inherited btnFechar: TcxButton
      Left = 1465
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1461
    end
  end
  inherited pnlDados: TPanel
    Width = 1568
    Height = 666
    ExplicitWidth = 1564
    ExplicitHeight = 665
    inherited pgcManutencao: TPageControl
      Width = 1564
      Height = 662
      ExplicitWidth = 1560
      ExplicitHeight = 661
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1556
        ExplicitHeight = 634
        inherited pnlDadosPrincipais: TPanel
          Width = 1556
          Height = 634
          ExplicitWidth = 1552
          ExplicitHeight = 633
          object cxgrdProdutos: TcxGrid
            Left = 2
            Top = 62
            Width = 1552
            Height = 570
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 1548
            ExplicitHeight = 569
            object cxgrdProdutosDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMProduto.dsLISTA_PRODUTO_ANALISE
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'REC_ID'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'VALOR_ABERTO'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'VALOR_DOCUMENTO'
                end
                item
                  Kind = skCount
                  Column = cxgrdProdutosDBTableView1PRD_STATUS
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdProdutosDBTableView1PRD_SELECIONADO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_SELECIONADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Options.Filtering = False
                Options.FilteringAddValueItems = False
                Options.FilteringFilteredItemsList = False
                Options.FilteringMRUItemsList = False
                Styles.Content = cxstylCor1
                Width = 29
              end
              object cxgrdProdutosDBTableView1PRD_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'ATIVO'
                    ImageIndex = 1
                    Value = 'A'
                  end
                  item
                    Description = 'PROMOCAO'
                    ImageIndex = 4
                    Value = 'P'
                  end
                  item
                    Description = 'INATIVO'
                    ImageIndex = 2
                    Value = 'I'
                  end>
                Properties.ShowDescriptions = False
                FooterAlignmentHorz = taCenter
                Options.Editing = False
                Width = 45
              end
              object cxgrdProdutosDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_TIPO_PRODUTO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'NORMAL'
                    ImageIndex = 0
                    Value = 'N'
                  end
                  item
                    Description = 'VE'#205'CULOS'
                    Value = 'V'
                  end
                  item
                    Description = 'SERVI'#199'OS'
                    Value = 'S'
                  end
                  item
                    Description = 'GRADE'
                    Value = 'G'
                  end
                  item
                    Description = 'MAT'#201'RIA PRIMA'
                    Value = 'M'
                  end
                  item
                    Description = 'USO E CONSUMO'
                    Value = 'U'
                  end
                  item
                    Description = 'BALAN'#199'A'
                    Value = 'B'
                  end
                  item
                    Description = 'PRODUTO ACABADO'
                    Value = 'P'
                  end
                  item
                    Description = 'EMBALAGEM'
                    Value = 'E'
                  end>
                Options.Editing = False
                Width = 159
              end
              object cxgrdProdutosDBTableView1PRD_ID: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_ID'
                Visible = False
                Options.Editing = False
                Width = 71
              end
              object cxgrdProdutosDBTableView1PRD_CODIGO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_CODIGO'
                Options.Editing = False
                Width = 103
              end
              object cxgrdProdutosDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_DESCRICAO'
                Options.Editing = False
                Width = 259
              end
              object cxgrdProdutosDBTableView1PRD_UN_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_UN_VENDA'
                Options.Editing = False
                Width = 61
              end
              object cxgrdProdutosDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_PRECO_CUSTO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 72
              end
              object cxgrdProdutosDBTableView1PRD_PRECO_CUSTO_LIQ: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_PRECO_CUSTO_LIQ'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 97
              end
              object cxgrdProdutosDBTableView1QTDE_VENDIDA: TcxGridDBColumn
                DataBinding.FieldName = 'QTDE_VENDIDA'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 69
              end
              object cxgrdProdutosDBTableView1PRD_ESTOQUE: TcxGridDBColumn
                Caption = 'Estoque Atual'
                DataBinding.FieldName = 'PRD_ESTOQUE'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 84
              end
              object cxgrdProdutosDBTableView1DIAS_DIFERENCA: TcxGridDBColumn
                DataBinding.FieldName = 'DIAS_DIFERENCA'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 87
              end
              object cxgrdProdutosDBTableView1FC_MEDIA_DIARIA: TcxGridDBColumn
                DataBinding.FieldName = 'FC_MEDIA_DIARIA'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 81
              end
              object cxgrdProdutosDBTableView1FC_QTDE_DIAS: TcxGridDBColumn
                DataBinding.FieldName = 'FC_QTDE_DIAS'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 85
              end
              object cxgrdProdutosDBTableView1FC_QTDE_COMPRAR: TcxGridDBColumn
                Caption = 'Qtde Sugerida'
                DataBinding.FieldName = 'FC_QTDE_COMPRAR'
                PropertiesClassName = 'TcxCalcEditProperties'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 80
              end
              object cxgrdProdutosDBTableView1QTDE_DIGITADA: TcxGridDBColumn
                Caption = 'Qtde a Comprar'
                DataBinding.FieldName = 'FC_QTDE_DIGITADA'
                PropertiesClassName = 'TcxCalcEditProperties'
                Styles.Content = cxstylCor3
                VisibleForEditForm = bTrue
                Width = 100
              end
            end
            object cxgrdlvlProdutos: TcxGridLevel
              GridView = cxgrdProdutosDBTableView1
            end
          end
          object pnlPesquisa: TPanel
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 1546
            Height = 57
            Margins.Bottom = 0
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlPesquisa'
            ShowCaption = False
            TabOrder = 1
            ExplicitWidth = 1542
            object lbl1: TLabel
              Left = 46
              Top = 7
              Width = 78
              Height = 13
              Caption = 'Pesquisa R'#225'pida'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 273
              Top = 7
              Width = 61
              Height = 13
              Caption = 'Tipo Produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 423
              Top = 7
              Width = 29
              Height = 13
              Caption = 'Grupo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtPesquisa: TcxTextEdit
              Left = 46
              Top = 23
              Properties.CharCase = ecUpperCase
              Properties.LookupItemsSorted = True
              TabOrder = 1
              TextHint = 'Digite valor para pesquisar (Ctrl + P)'
              Width = 224
            end
            object btnFiltrar: TcxButton
              AlignWithMargins = True
              Left = 1501
              Top = 5
              Width = 40
              Height = 47
              Hint = 'F1 - Para Filtrar'
              Margins.Left = 0
              Align = alRight
              Caption = 'Filtrar [F1]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D361000000000000036000000280000002000000020000000010020000000
                000000000000C40E0000C40E0000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000001000000040000000B0000
                0011000000160000001A0000001B0000001C0000001C00000018000000150000
                000E000000050000000100000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000504091032122749931A38
                6AC61C417DE2214B95FF1F4893FF1E4692FF1C4491FF17397AE6122D63CA0D20
                479E03070F390000000700000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000100000001000000010000000F2A558EE8619CC8FFA6C6
                E0FFD2E0EFFFA7E7FAFF6CD1F1FF44BDE6FF3F98D9FF2565B8FF2966B7FF3174
                BBFF1E427DE20000001500000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000100000001000000030000000500000006000000153365A6FF9FE2F7FFDBF6
                FDFFF3FCFFFFABE9FAFF71D4F2FF49C0E8FF449DDAFF296DC1FF2E74C6FF419D
                E1FF275298FF0000001B00000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0001000000050000000D00000015000000190000001A396CAAFFADE7F9FFE3F8
                FDFFF7FCFFFFC1EFFBFF8FDFF6FF67CEEDFF5EAFE2FF3B7ECAFF3A80CCFF49A3
                E4FF29579BFF0000001B00000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000010000
                00030000000D231C1A695A4742E268534DFF241D1B6D4277B1FF91CBE7FFAECD
                E3FFB8C9E0FF6FADD6FF469BCEFF2E8BC5FF2B6FB9FF2155ABFF2662B4FF3B8A
                D2FF2D5B9DFF0000001A00000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000010000
                00060000001564504AF0C6B8AEFFDED4CDFF463E3976345B8EE289C6E4FFCAE4
                F2FFE8F2F9FFB6EDFCFF80DAF4FF59C9ECFF54A9E0FF3374C4FF3274C3FF3C8B
                D2FF21467CCE0000001100000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000010000
                0007070505276E5953FFD5C9BEFFE0D7D0FF4A413D78437CB6FFB3E9F9FFE3F8
                FDFFF7FCFFFFBAEDFCFF86DCF5FF5FCCECFF59ADE2FF3C82CDFF4288D1FF56AD
                E7FF3366A6FF0000001700000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000020000
                0009130F0E427C655FFFD5C8BDFFE0D7D0FF4C443F774984BCFFC0EDFAFFEAFA
                FDFFF9FCFFFFCDF3FDFFA1E5F7FF7DD8F1FF73BDE8FF4F92D5FF4E95D7FF5FB3
                EAFF386BAAFF0000001600000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000001000000020000
                000A1F1A185C846E67FFD4C7BCFFE0D7D0FF4D454077528EC2FFA1D0E9FFB5CE
                E3FFBAC9E0FF7BB2D7FF54A2D1FF3B95CAFF387CC0FF2C65B5FF3470BEFF4C99
                D8FF3A70AEFF0000001400000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000001000000030000
                000C2F2623778E776FFFD3C5BBFFE0D7D0FF4F47427640709EE498CBE7FFD0E6
                F3FFEBF3F9FFC4F0FCFF94E1F6FF6FD4EFFF69B8E7FF4587CEFF4486CCFF4C99
                D8FF2C5689CE0000000E00000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000001000000030000
                000E3C322F90957F76FFD2C4BAFFE0D7D0FF504943755394C8FFC2EEFAFFE8F9
                FEFFF8FDFFFFC6F1FCFF97E3F7FF73D5F0FF6EBBE8FF4F94D6FF559BDAFF6BBB
                ECFF437DB7FF0000001100000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000002000000060000
                00134D403CAB9D877CFFD1C3B9FFE0D7D0FF514A4574569ACBFFC6EFFBFFE9FA
                FEFFF8FDFFFFC9F2FCFF9CE4F7FF78D7F1FF73BEE9FF5498D8FF5A9FDCFF70BE
                EDFF4883BBFF0000001000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000002000000060000000F0B09
                09316C5A55E0A48D82FFD0C2B7FFE0D7D0FF544C47745A9FD0FFE3F8FCFFF3FC
                FEFFF3FDFEFFEFFBFEFFE8F9FEFFE1F7FDFFDAF4FDFFC5E9FAFFB2DFF7FFA4DD
                F6FF4B89BFFF0000000E00000000000000000000000000000000000000000000
                00000000000000000000000000010000000300000008030302173E33318D7964
                5DF8877169FF9D8479FF9A8376FF91776BFF4437327C5896BEEFA4CDE7FFC3DF
                EFFFCFE9F5FFE2F8FDFFD8F5FDFFCEF1FDFFC2EDFBFFA5D8F2FF97CEECFF81BB
                E1FF4277A4DB0000000A00000000000000000000000000000000000000000000
                00000000000000000000000000020000000809080724665751D189736BFFB29E
                94FFAE988EFFA38C80FF9E8678FF9A8173FF725F54CD3F3C3B89496478B7517E
                9DD4548BB0E55BA1D0FD5AA1D1FF5A9FD0FF579BCCFC467CA4D23C6A8DBA2A4B
                648A091015270000000300000000000000000000000000000000000000000000
                00000000000000000002000000060807061F6F5F5AD99F8B80FFC4B3A9FFC5B6
                ACFFB6A398FFAF9A8DFFAA9487FFA48E7EFF987F71FF83685CF8695448CD5B4A
                41A84F423A8D41342F842B242260030302100000000500000001000000010000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000001000000040000000C5B4E49AEA08B82FFC9BAB1FFD4C8C0FFD1C3
                BBFFC1AFA4FFBAA79BFFB39F92FFAE978AFFA28B7CFF8E7465FF856B5CFF8F76
                67FF998274FF957B6EFF7D655BFF4F423EB10000001100000005000000010000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000002000000072C26245B958279FFC9B9AFFFE6E3DAFFEAE8E1FFDCD1
                C9FFC8B8AEFFC3B1A6FFBCA79BFFB69F94FFAB9486FF977D6EFF836C5CFF8D74
                65FFA0887AFF9F8879FF937A6BFF7A635CFF26201E600000000A000000030000
                0001000000000000000000000000000000000000000000000000000000000000
                0001000000030000000C756761CEBDABA2FFDED7CFFFEFF0E8FFF0F1E9FFE6E2
                DAFFCFC1B7FFC9B8AEFFC2B0A3FFBAA79BFFAF998EFF9C8474FF876E5EFF8C72
                63FF9F887BFFA38D7FFF9B8172FF887063FF64534ED000000011000000050000
                0001000000000000000000000000000000000000000000000000000000000000
                000100000005221E1D459E8C84FFCFC2B8FFECEBE4FFF5FAF3FFF4F8F2FFECEC
                E4FFD7CBC1FFCFBFB4FFC6B4A9FFBEABA0FFB49F94FFA0877AFF866E5FFF8870
                61FF9A8475FFA68F83FF9F8677FF927968FF7F6962FF1D18174B000000080000
                0002000000000000000000000000000000000000000000000000000000000000
                0002000000074C434084B2A098FFDBD3CAFFF2F6EFFFF6FBF4FFF6FBF4FFF0F2
                EAFFDFD7CEFFD4C4BCFFCBB9AEFFC1AEA4FFB7A498FFA28B7FFF886F61FF866C
                5EFF968072FFA99286FFA38A7DFF967B6EFF866D63FF463B37940000000B0000
                0003000000000000000000000000000000000000000000000000000000000000
                0002000000087A6D68C5C1B2A9FFE5E2DAFFF6FAF3FFF7FBF4FFF8FAF3FFF7F7
                F0FFF6F4ECFFF2EEE7FFF9F7F0FFFAF8F1FFF9F7F0FFE8E2DAFFE3DCD4FFD2C8
                BFFFBCADA3FFB5A396FFA48B80FF997F72FF8A7163FF655651CA0000000E0000
                0003000000000000000000000000000000000000000000000000000000000000
                0002000000098F807BDECABCB2FFF0F0E7FFF9F9F2FFE0DED6FFC2BEB4FF9F97
                8CFF877C70FF84776CFF635444FF6C5E4EFF756658FF928678FFACA297FFC2BB
                B1FFDAD7CEFFEDEBE3FFEDE8E0FFBAA89CFF8C7063FF7B6A63EA0000000F0000
                0004000000000000000000000000000000000000000000000000000000000000
                000200000009A3938CF7E9E3DBFFD3CEC5FF786A5DFF685747FF6F5F51FF725F
                50FF776353FF7E6B5AFF8C7869FF98887AFFA29184FFAA9C90FFB3A699FFBCB1
                A7FFCDCAC0FFD1D2C6FFDADAD0FFEDEBE2FFD0C3B9FF86746DFA0000000E0000
                0004000000000000000000000000000000000000000000000000000000000000
                000200000007A59690F5F4F2EBFF776355FF7F6B5AFF8C7968FF8F7D6DFF8D79
                68FF8C7767FF907A6DFF9D897AFFA79588FFB19F92FFBAAA9EFFC4B6ACFFCDBF
                B7FFDDD7CEFFE5E4DDFFE9EAE2FFE6E3DBFFF2EFE8FF897770FA0000000D0000
                0003000000000000000000000000000000000000000000000000000000000000
                000100000005796E69B2D7CFC8FFDFD9CFFFA18D7EFF947E6FFF968173FF927F
                6FFF907B6AFF937F6EFF9E897AFFA89688FFB09E91FFB9A99BFFC3B4A8FFCCBF
                B4FFD9CFC6FFE7E3DCFFF2F1EAFFF6F4ECFFCFC5BEFF6B5F59B5000000090000
                0002000000000000000000000000000000000000000000000000000000000000
                0001000000020D0C0B19796E6AAFCBC1BAFFEEEAE3FFF2EEE6FFE3DCD3FFCDC3
                B7FFB7A89BFFB7A99CFF9F8B7BFFA59283FFAD9B8DFFC5B5AAFFD5CAC0FFE0D7
                CEFFEFE9E2FFF6F3ECFFECE7E0FFC1B5AEFF6D605CB20D0C0B20000000050000
                0001000000000000000000000000000000000000000000000000000000000000
                0000000000010000000300000006383331558F827ECCBEB1AAFFCFC5BDFFE1DB
                D4FFECE7E0FFEBE7E0FFF7F4EDFFFAF8F1FFF6F4EDFFEAE6DFFFEAE5DEFFDFD8
                D1FFC9BEB7FFB4A59EFF847771CD332E2B580000000A00000005000000020000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000100000002000000030000000611100F1F433D3B636D64
                609E8E827ECC90847FCFA4968FEBB2A29BFFA2938DEB8D807AD08B7D78CD685F
                5A9F3F3A3666100F0E2200000009000000050000000300000001000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000010000000100000002000000030000
                0005000000060000000600000007000000070000000800000007000000070000
                0006000000050000000300000002000000010000000100000000000000000000
                00000000000000000000000000000000000000000000}
              PaintStyle = bpsGlyph
              ParentShowHint = False
              ShowHint = True
              TabOrder = 9
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnFiltrarClick
              ExplicitLeft = 1497
            end
            object grpSelecionar: TGroupBox
              AlignWithMargins = True
              Left = 8
              Top = 5
              Width = 33
              Height = 47
              Margins.Left = 6
              Align = alLeft
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object chkSelecionar: TcxCheckBox
                Left = 6
                Top = 13
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkSelecionarPropertiesEditValueChanged
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 0
              end
            end
            object cbbTipo: TJvComboBox
              Left = 273
              Top = 23
              Width = 147
              Height = 21
              Style = csOwnerDrawFixed
              ItemHeight = 15
              TabOrder = 2
              Text = ''
              Items.Strings = (
                'TODOS'
                'REVENDA'
                'BALAN'#199'A'
                'SERVI'#199'O'
                'MAT'#201'RIA PRIMA'
                'EMBALAGEM'
                'USO E CONSUMO'
                'PRODUTO EM PROCESSO'
                'PRODUTO ACABADO'
                'G'#193'S / COMBUST'#205'VEL')
            end
            object edtDescGrupo: TcxTextEdit
              Left = 481
              Top = 23
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 4
              Width = 211
            end
            object edtGrupo: TJvComboEdit
              Left = 423
              Top = 23
              Width = 55
              Height = 21
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000120B0000120B00000000000000000000FF00FF314B62
                AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
                325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
                106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
                379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
                00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
                9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
                A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
                FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
                DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
                FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
                D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
                F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
                C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
                FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
                DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
                B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
                FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
                D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
                C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
                BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
                F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
                A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
                E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
                6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
                9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              TabOrder = 3
              Text = ''
              OnButtonClick = edtGrupoButtonClick
              OnExit = edtGrupoExit
            end
            object GroupBox1: TGroupBox
              AlignWithMargins = True
              Left = 1248
              Top = 2
              Width = 190
              Height = 50
              Margins.Left = 0
              Margins.Top = 0
              Align = alRight
              Caption = '| Per'#237'odo An'#225'lise de Vendas |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 7
              ExplicitLeft = 1244
              object edtDtInicial: TJvDateEdit
                Left = 10
                Top = 21
                Width = 83
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
              end
              object edtDtFinal: TJvDateEdit
                Left = 99
                Top = 21
                Width = 83
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
              end
            end
            object GroupBox2: TGroupBox
              AlignWithMargins = True
              Left = 1441
              Top = 2
              Width = 57
              Height = 50
              Margins.Left = 0
              Margins.Top = 0
              Align = alRight
              Caption = '| Dias |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 8
              ExplicitLeft = 1437
              object edtDias: TJvCalcEdit
                Left = 9
                Top = 21
                Width = 42
                Height = 21
                Hint = 'Informar para quantos dias comprar o produto.'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowButton = False
                ShowHint = True
                TabOrder = 0
                DecimalPlacesAlwaysShown = False
              end
            end
            object grpQualEstoque: TGroupBox
              AlignWithMargins = True
              Left = 1151
              Top = 2
              Width = 94
              Height = 50
              Margins.Left = 0
              Margins.Top = 0
              Align = alRight
              Caption = '|Estoque |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 6
              ExplicitLeft = 1147
              object cxrdgrpTipoEstoque: TcxRadioGroup
                Left = 2
                Top = 15
                Align = alClient
                Alignment = alCenterCenter
                ParentFont = False
                Properties.Items = <
                  item
                    Caption = 'Dep'#243'sito'
                    Value = 'I'
                  end
                  item
                    Caption = 'Loja'
                    Value = 'C'
                  end>
                ItemIndex = 0
                Style.BorderStyle = ebsNone
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TextColor = clNavy
                Style.TextStyle = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Height = 33
                Width = 90
              end
            end
            object grpOpcoes: TGroupBox
              AlignWithMargins = True
              Left = 1024
              Top = 2
              Width = 124
              Height = 50
              Margins.Left = 0
              Margins.Top = 0
              Align = alRight
              Caption = '|Op'#231#245'es |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 5
              ExplicitLeft = 1020
              object cxrdgrpOpcoes: TcxRadioGroup
                Left = 2
                Top = 15
                Align = alClient
                Alignment = alCenterCenter
                ParentFont = False
                Properties.Items = <
                  item
                    Caption = 'Todos Produtos'
                  end
                  item
                    Caption = 'Compra necess'#225'ria'
                  end>
                ItemIndex = 0
                Style.BorderStyle = ebsNone
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TextColor = clNavy
                Style.TextStyle = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Height = 33
                Width = 120
              end
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
