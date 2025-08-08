inherited FrmManProdLigacao: TFrmManProdLigacao
  Caption = 'Manuten'#231#227'o de Liga'#231#227'o entre Produtos'
  ClientHeight = 476
  ClientWidth = 1077
  OnClose = FormClose
  ExplicitWidth = 1083
  ExplicitHeight = 505
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 430
    Width = 1077
    ExplicitTop = 430
    ExplicitWidth = 1077
    inherited btnFechar: TBitBtn
      Left = 945
      ExplicitLeft = 945
    end
    inherited btnCancelar: TBitBtn
      Left = 816
      ExplicitLeft = 816
    end
    inherited btnConfirmar: TBitBtn
      Left = 944
      ExplicitLeft = 944
    end
  end
  inherited pnlDados: TPanel
    Width = 1077
    Height = 430
    ExplicitWidth = 1077
    ExplicitHeight = 430
    inherited pgcManutencao: TPageControl
      Width = 1073
      Height = 426
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitWidth = 1073
      ExplicitHeight = 426
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1065
        ExplicitHeight = 398
        inherited pnlDadosPrincipais: TPanel
          Width = 1065
          Height = 398
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentFont = False
          ExplicitWidth = 1065
          ExplicitHeight = 398
          object pnlCabecalho: TPanel
            Left = 5
            Top = 5
            Width = 1055
            Height = 54
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 9
              Top = 6
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 110
              Top = 6
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedtPLIG_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 468
              Top = 6
              Width = 66
              Height = 13
              Caption = 'Pre'#231'o Liga'#231#227'o'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label4: TLabel
              Left = 573
              Top = 6
              Width = 75
              Height = 13
              Caption = 'Inicio Promo'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 686
              Top = 6
              Width = 72
              Height = 13
              Caption = 'Final Promo'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 799
              Top = 6
              Width = 77
              Height = 13
              Caption = 'Pre'#231'o Promo'#231#227'o'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtPLIG_DESCRICAO: TcxDBTextEdit
              Left = 110
              Top = 22
              DataBinding.DataField = 'PLIG_DESCRICAO'
              DataBinding.DataSource = DMProdLigacao.dsTB_LIGACAO
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 2
              Width = 352
            end
            object dbedtPLIG_ID: TcxDBTextEdit
              Left = 9
              Top = 22
              DataBinding.DataField = 'PLIG_ID'
              DataBinding.DataSource = DMProdLigacao.dsTB_LIGACAO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 95
            end
            object dbedtPLIG_PRECO_VENDA: TJvDBCalcEdit
              Left = 468
              Top = 22
              Width = 99
              Height = 21
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              DecimalPlacesAlwaysShown = True
              DataField = 'PLIG_PRECO_VENDA'
              DataSource = DMProdLigacao.dsTB_LIGACAO
            end
            object btnAlterarItem: TBitBtn
              Left = 903
              Top = 13
              Width = 140
              Height = 30
              Caption = 'Aplicar Pre'#231'o [F3]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                F6060000424DF606000000000000360000002800000018000000180000000100
                180000000000C0060000120B0000120B00000000000000000000FFFFFFFFFFFF
                FFFFFFFFFFFFC2C2C29F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F
                9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9B9B9BBABABAFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFE0E0E0A3A3A3A9A9A9A3A3A3A1A1A1A8A8A8A5A5A5
                9F9F9FA5A5A5A8A8A8A2A2A2A2A2A2A8A8A8A4A4A4A0A0A0A8A8A8959595C7C7
                C7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2BFBFBFC1C1C19F9F9FA0
                A0A0B4B4B4ABABABA0A0A0A9A9A9B5B5B59F9F9FA0A0A0B9B9B9A5A5A5999999
                B2B2B2A2A2A2A1A1A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD4D4D4BFBF
                BFB9B9B9B7B7B7C1C1C1A7A7A7AEAEAECCCCCCB0B0B0A6A6A6BFBFBFBCBCBC9C
                9C9CBABABAF3F3F39E9E9E9B9B9BA5A5A5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFD3D3D3BCBCBCDFDFDF9D9D9D909090DADADABEBEBE858585B8B8B8DDDD
                DD9494949B9B9BC8C8C8B1B1B1D3D3D39C9C9C9E9E9EA5A5A5FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD3D3D3C6C6C6BCBCBCA7A7A7B3B3B3A2A2A2A5A5A5
                C1C1C1A5A5A5A2A2A2B1B1B1ADADADA2A2A2B3B3B3CFCFCFA2A2A2A2A2A2A5A5
                A5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD3D3D3C1C1C1E8E8E8B1B1B1A8
                A8A8E0E0E0CACACAA0A0A0C6C6C6E2E2E2ABABABAEAEAEE6E6E6BFBFBF9C9C9C
                D8D8D8ACACACA4A4A4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2C6C6
                C6D7D7D7A5A5A5A7A7A7C2C2C2B5B5B5AAAAAAB3B3B3C4C4C4A7A7A7A7A7A7C5
                C5C5AFAFAFAAAAAABCBCBCABABABA3A3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFD2D2D2C9C9C9D7D7D7B8B8B8C0C0C0BFBFBFBCBCBCC8C8C8BCBCBCC0C0
                C0BEBEBEBDBDBDC1C1C1BBBBBBC7C7C7C2C2C2ABABABA3A3A3FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD2D2D2C5C5C5FAFAFAABABAB9D9D9DF1F1F1D0D0D0
                919191CACACAF5F5F5A1A1A1A6A6A6F9F9F9C3C3C3929292DFDFDFB2B2B2A2A2
                A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2CFCFCFCFCFCFA5A5A5B2
                B2B2AEAEAEAAAAAABEBEBEA9A9A9AEAEAEAFAFAFACACACAFAFAFA9A9A9BDBDBD
                AEAEAEACACACA2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2C7C7
                C7FFFFFFB7B7B7AAAAAAF9F9F9DBDBDB9E9E9ED4D4D4FDFDFDADADADB3B3B3FF
                FFFFCDCDCD9F9F9FE8E8E8B4B4B4A2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFD2D2D2CFCFCFDFDFDFA6A6A6ACACACC0C0C0B5B5B5B3B3B3B2B2B2C1C1
                C1ABABABAAAAAAC4C4C4AFAFAFB2B2B2BBBBBBB0B0B0A2A2A2FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD2D2D2CECECEE8E8E8BCBCBCBFBFBFD4D4D4CACACA
                C3C3C3C7C7C7D5D5D5BDBDBDBCBCBCD4D4D4C5C5C5C3C3C3D1D1D1B1B1B1A1A1
                A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2CBCBCBFBFBFBAEAEAEA4
                A4A4EFEFEFD1D1D19B9B9BC9C9C9FCFCFCB8B8B8BDBDBDFBFBFBC2C2C29C9C9C
                DBDBDBB6B6B6A1A1A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2D3D3
                D3D6D6D6A0A0A0ACACACB1B1B1AAAAAAB8B8B8A9A9A9B0B0B0A6A6A6A3A3A3B2
                B2B2A7A7A7B7B7B7B0B0B0B0B0B0A1A1A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFD2D2D2CACACAFFFFFFDFDEDFD6D5D6FFFFFFF7F5F6D0CED0F4F3F4FFFF
                FFCBC9CBCECDCEFFFFFFF1EFF0D3D1D3FFFEFFB4B4B4A1A1A1FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD2D2D2CBCBCBADAEADA6AAA6A9ADA99EA39FA0A5A0
                A5A9A59DA29E989D98A1A6A1A2A9A3969D97989F9997A0989EA09EB2B1B2A2A2
                A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2C6C4C6939E94BFDFC3B9
                D7BDB6D6BAB3D4B7B0D3B4ADD1B1A8CFADAAD3AF87AA8B78997C7FA384749B78
                758677AEABADA2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2C6C4
                C6A0A9A1CEECD2C8E5CBC5E3C9C2E2C6C0E1C3BDDFC1BADEBEBEE5C387A58B73
                8D767F9B82729076839385AEABADA2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFD2D2D2C5C4C59EA89FD1F0D6CBE9CEC8E7CCC5E6CAC2E4C7BFE3C4BCE2
                C1BFE7C492B4967F9F838CAD907FA283829384AEAAADA2A2A2FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD9D9D9D0D0D0A3A6A39CA59E9DA59E9CA49C9AA29B
                98A199969F97939D95919B92909B928E9A908C988E869387919591B3B2B3A0A0
                A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE3E3E3D4D4D4F5F5F5F2F0F2F2
                F1F2F2F1F2F3F1F2F3F1F2F3F1F3F3F1F3F3F1F3F3F1F3F4F1F3F4F1F3F4F1F3
                F8F7F8AFAFAFADADADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F8F8E0E0
                E0D3D3D3D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2
                D2D2D2D2D2D2D2D2D5D5D5CACACAE9E9E9FFFFFFFFFFFFFFFFFF}
              ParentFont = False
              Spacing = 2
              TabOrder = 0
              OnClick = btnAlterarItemClick
            end
            object dbedtPLIG_DT_INI_PROM: TJvDBDateEdit
              Left = 573
              Top = 22
              Width = 107
              Height = 21
              DataField = 'PLIG_DT_INI_PROM'
              DataSource = DMProdLigacao.dsTB_LIGACAO
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 4
            end
            object dbedtPLIG_DT_FIM_PROM: TJvDBDateEdit
              Left = 686
              Top = 22
              Width = 107
              Height = 21
              DataField = 'PLIG_DT_FIM_PROM'
              DataSource = DMProdLigacao.dsTB_LIGACAO
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 5
            end
            object dbedtPLIG_VALOR_PROM: TJvDBCalcEdit
              Left = 799
              Top = 22
              Width = 99
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 6
              DecimalPlacesAlwaysShown = True
              DataField = 'PLIG_VALOR_PROM'
              DataSource = DMProdLigacao.dsTB_LIGACAO
            end
          end
          object grp1: TGroupBox
            Left = 5
            Top = 59
            Width = 1055
            Height = 334
            Align = alClient
            Caption = 'Produtos da Liga'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object cxgrdCadastro: TcxGrid
              Left = 2
              Top = 15
              Width = 1051
              Height = 317
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdCadastroDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                DataController.DataSource = DMProdLigacao.dsLISTA_PRODUTOS
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'PRD_ID'
                    Column = cxgrdbclmnCadastroDBTableView1PRD_STATUS
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracImmediately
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
                object cxgrdbclmnCadastroDBTableView1PRD_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_STATUS'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = DMBase.ilCirculosStatus
                  Properties.Items = <
                    item
                      Description = 'ATIVO'
                      ImageIndex = 0
                      Value = 'A'
                    end
                    item
                      Description = 'INATIVO'
                      ImageIndex = 2
                      Value = 'I'
                    end
                    item
                      Description = 'LIGA'#199#195'O'
                      ImageIndex = 3
                      Value = 'L'
                    end
                    item
                      Description = 'PROMO'#199#195'O'
                      ImageIndex = 1
                      Value = 'P'
                    end>
                  Properties.PopupAlignment = taCenter
                  Properties.ShowDescriptions = False
                  Width = 49
                end
                object cxgrdbclmnCadastroDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_TIPO_PRODUTO'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.Items = <
                    item
                      Description = 'NORMAL'
                      ImageIndex = 0
                      Value = 'N'
                    end
                    item
                      Description = 'VE'#205'CULO'
                      Value = 'V'
                    end
                    item
                      Description = 'SERVI'#199'O'
                      Value = 'S'
                    end>
                  Properties.PopupAlignment = taCenter
                  Width = 84
                end
                object cxgrdbclmnCadastroDBTableView1PRD_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_ID'
                  Width = 112
                end
                object cxgrdbclmnCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Width = 262
                end
                object cxgrdbclmnCadastroDBTableView1PRD_UN_VENDA: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_UN_VENDA'
                  Width = 29
                end
                object cxgrdbclmnCadastroDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_PRECO_CUSTO'
                  Width = 78
                end
                object cxgrdbclmnCadastroDBTableView1PRD_LUCRO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_LUCRO'
                  Width = 62
                end
                object cxgrdbclmnCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_PRECO_VENDA'
                  Styles.Content = cxstylCor3
                  Width = 82
                end
                object cxgrdCadastroDBTableView1PRD_DT_INI_PROM: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DT_INI_PROM'
                  Width = 86
                end
                object cxgrdCadastroDBTableView1PRD_DT_FIM_PROM: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DT_FIM_PROM'
                  Width = 86
                end
                object cxgrdCadastroDBTableView1PRD_VALOR_PROM: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_VALOR_PROM'
                  Styles.Content = cxstylCor3
                  Width = 88
                end
              end
              object cxgrdCadastroLevel1: TcxGridLevel
                GridView = cxgrdCadastroDBTableView1
              end
            end
          end
        end
      end
      object tsAuditoria: TTabSheet
        Caption = 'Auditoria'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 1
        ParentFont = False
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 1065
          Height = 398
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object pnlLegenda: TPanel
            Left = 5
            Top = 337
            Width = 1055
            Height = 56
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
            ParentBackground = False
            ParentFont = False
            TabOrder = 1
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 1045
              Height = 49
              Align = alClient
              Caption = '| Legenda |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBackground = False
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              object img7: TImage
                Left = 475
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000005
                  5E49444154484B8D54694C545714BE4D7F1A6BEB124559ECC832304001710690
                  1191196618A12A830255441150700B5111A996C6D8A676494CEC8F26FEE80F6C
                  D3D6A54D63A2696A6D1B695D4AED0FD3466B9B26CACC9B61DE1B76B79E777ACE
                  9B79F8404CFAE3DC7BEE79E77EDF59EE3BE29010BAE47708E123B94B7A8E6E7F
                  E3C9F70967A39D7592E99D427C47F7FF215B79D42644574459B14F88919ECD5E
                  BC5CB70AF70AF190EC39FC8D0178D7453F1BEDA4CFA0FBF7BECC32616F850DF7
                  0BF12FD9EA75021B835F69A8C2B193EFE1E8C747B0E7350FB6093146DFF2FE07
                  C1EC76216E9FCE588823FBAA70A4DD0BBF555899E411F97805A5F467CFFA0A1C
                  EB7E47558E7742F858073C3A7148BD546E47FA769F9C34125D382AC33E877C7E
                  3F9918838F0E5683BC6325845A5CEAE06E0FF4BA33F97E401C10E2FA371E3B8E
                  9EE882C163ED38F4411B0E1DDD058F3FDC8B174B6D1A0981E54D91C1EC08F87C
                  7CD0E105B9D58DC1162706B63A406971E02FA5E97CD7C7CEB15473E582C386F0
                  5127816FC781B75B413EDC8C63EFEFC48B4E2BEE8994CB6620984165B9757251
                  0CDE6FAFC450AB0B02CD4E941A8B516929811B2E0B9748255F979E6E0C8104CF
                  2E49C587C7DA20F466A32A773540FFC18D30F2D616F5A78A7C6EFC63F25D42BE
                  D3B8A1A7D3E2F041FB6A086C2D05A9A95895B61441B8A518AE14A7704040BE4E
                  2EA3966E343213A5143C936BC6D1A39441E7060C1DA8C5E0FE1A18EEACC5CBA5
                  394C3248E07F9DB1C4E3C02E0F04B73A506A5A8E01066F2EC29E6549484F1509
                  B84CCFD648C0FB2226399B9D8463471AB07FDF3A94F75482D2B69A5E48255EB2
                  A7E1A7D4D0819D6518685A01810602DF6447B9A910AE16256BE00785F01831B5
                  8585D389EA268A32783E2F1587F75781B27B952AEF2C87D0F6325076B821BCA3
                  540D342E077FC33255DA940FA18602E8758C97A5CC80A3614ECE40D713B81CE7
                  ADC938DC56C14F0F03CD25D4C44839A4CD85E8ABCF83D0A63CEC2D4E420A0808
                  CC39054E646199CC4C7B1C91F8BECA8C47A5D50191A8ED206D2C507D755608D4
                  59D5AB852695C0C7C8D735E9EEB83E816D923E8D9EE29D4F4C7350D9568C52FD
                  52F46DB4A16F432E48358BB1BF361BBECD8AE1C60F91FFE267E14C3818747EE7
                  F74E99635069A292D4E7A3AF6E094AB5B928556781B42E13A5AA7450AA33F087
                  6C8DE401DD7B6A763D8B409B2DA752E6A2D268477F9D0D7CEB197C3106ABB351
                  AE790524AF05A5351690569931B4260DBFCF98A7FF8C13669746C00B4BB476DA
                  6CE98E9F8943AD45E0DF60055F4D8E2AADCB06B9360BAE15C4AB671367A242D1
                  4BAFA6A87D1E33F8CA9221546E512F24CD796A764DEE81365BBA1366E140D352
                  F051C452750E523980A2C65F0BE39132BB4FE5089C4B9E8DFD1569D0E736639F
                  C38C771D44E2B1E0F9C40809016BB38B4974026DB674C7BF84038D055C0E90D6
                  66A17F6D3A2AD5997063690283AB74B18C2ECDA797237FFD3265B2D2827D4E22
                  284906DE998433E1974598368D8096E9DCD0CF897D784B3E35301BA4AA0CD55F
                  6981704D065CB3C58ECF16BEC06993C45026C1CF16BC80F2CA34B85792A23209
                  0B91A83F5AE6E9B32B57D0EF7DF534B12AFCFCE875F8BDE92C105E9B813FE72E
                  98305BF4B4A3BB89467DF08BD8173512CE40CF26E84EC54BA973B95C7D82C6EA
                  E84D473286A889814A0BB284A98957A2E0C6D9328980776D769D229270F99372
                  49AE54BCB36C91D60F76DCF63A01DD7226AAB2D7023295A6372F6ECAD9C2A29F
                  0D766D76714F026E33F85D66F5EFE589EAE1E79FE3E00E6BD190D2C1247F142D
                  C4EBD6586EE894B3C57836DA494F2092C173A65978DB6ED2C009EF5D0EC2E8B4
                  9B521AA6BAF693EE36D8C77D8C67A33DAAC7D1DD9B54F23005DC15B10BF11F91
                  934C77AC70338C0000000049454E44AE426082}
                Proportional = True
              end
              object img1: TImage
                Left = 382
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004724944
                  4154484BAD956D489B5714C763DDC6DAAD1FC6BE6DB0D22FDB3E6CEBCAC65E60
                  305A288C313618135A56C6B06CA55B5BC13A371553ADE25BCABA56C42AD619E2
                  2ACE051BC90B9884C4A091BCE02C51AC62A54B89254A62481E929084E7BF73EE
                  D3A8A969BB412FFCD0E7E6DEF3BFF73CE7FC1F158027429B3383EDE4E7772CFC
                  BFD49AA582C079DA09FEBDE8A6FF42992E82F2A128CEDD88A1C99616013970AB
                  43A1C59EA665DB04CE8FC7D03D9344974FC225B7840E57024DF638AAC636F0DD
                  7014C70723383A1041993682AFEE738C444EFD19458D29210236DB32B8389945
                  8B23552870C52B219095B1480FB788791998CB81E68099940CEB7A16DAC534D4
                  CE048ED3A93FBFB6BEC931ED3A2A4637D03691C6D0620E9E3804973D892D01FB
                  5A5604E780DB61118605F977C61DCFA1672E85C64949D0359B8479350B7F72EB
                  704C0B1D8686226008668A0A3CC876B165222FCAF3B39491BF5374FA842CA8B5
                  D035F202BD748A62023769136FCC6FE653F2DC12E18FC5E08EAE618E0E3A4BB1
                  98E9480ED65585337F45B7049A1D0911201FC47B3F8FD3316283D2426B272332
                  BC11C0150EE313FD977841F3229E6DD98DF7063F8661C58BD30E35C683518C2C
                  405020C095E2B827638A82B8D66438C3B278B68714AC7765D882802F9CC5C181
                  0FA13AA782AA9AA853D8DDBA07FBBB5F85ED761ABD9E9CA04080D1DDCC882096
                  1519E6DB324CCB328C4B32C616658C2E90F00A50E9D04055A3C2BBDA0FF08DA5
                  1CAF74ED4389BA4488BCD67300C6F91C3AA83C991D021AA784B15B32F4F4C646
                  02390CCF6E717D06189B4FE1A52BFB7162FC7BDE2886DADDB4798B37FADEC7A0
                  5F46BD4912D0107137057E198B43EBA37A27FA3D59F47932E8716770752A8DAB
                  6E4033E9C3D7E672DE2846FFBC0ECFB7ED456943A91078FBDA6174B964D1D90C
                  8D4201BED2456712BF4DA4F0AB33058D2389767B12AD3609CDD6143ADD414492
                  C25FC4084B514CAD7A29AD4EE8970DD005A6516F4EE0F44874333DCCA600536B
                  8AA3C19280DA1C471DFDCFB7AA36C450A99748E82E0E0D1DC1E1E123F86CF40B
                  7C6B398960E21E6D534697DF802A43083F92753C54A0421F4525B53DFFE585A7
                  C883D806D8573AFD019436EEA25C52CEE945FF603F838C4CCD42A366AA1E077A
                  3F85DA9479B4005F8F179CBC1E41B57103FD8124B8CB6F50055D9EF1E0E9A667
                  94B26CD983912503C2C975118C85AB267AD06891C5F32305F8D46C7EEE3895E6
                  0655D0520ADD3EA0CE398E5D0D4A49969C2FA1A04FE1B9F6BDA21FDE1A780777
                  72590CCC650A823305024CDE36D845CDA10C061752E8A332ADB00EE2F59E8378
                  B3EF23A534294D9CAE973BF7C1180AE00EED19260F79AC00BB25BB221B962994
                  856E214DDF08F27AD72C3A2682B844FD52A657E3D01F4771C27201C67FC2C262
                  BC6431176CF1C70B70CED91D951B2802ECEDFC11F9C920E1AC3E46250CFCEE07
                  F4745523753FAF6B9D48EC08CE143CE4E12F1B0B312CC0EFA4D1C60D44154655
                  C556CC7EAF99A21E71C445E5150BCEEC98C8C3D5F4B33106FE94D65962A82643
                  E4D37320167958C007293AF9E480EA5F0FFE04BC0B9E32850000000049454E44
                  AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img2: TImage
                Left = 199
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000001874944
                  4154484B63F8FFFF3F4D3156416A62AC82D8307B0CF37F648C2E8F0B631544C7
                  50035100B196601544C7300B0A6E39FC2FBEEBF8BFFCA1336D2CC8BF69FF3FFB
                  862DED2C48BF6CF53FE1821918D3C482983326FFC34E1A80314D2C083EA6FBDF
                  F7901618936501481336CC1A0BB1C063AFC67FC75D2A600C12C3A616844166C1
                  308AE18480DD56A5FFE61BE4FE1BAE91828A6007C8966058907DDDE67FD279F3
                  FF51A78CFF071DD5FDEF7D40EBBFF32ED5FF365B15FF9BAE97F9AFBF4AE2BFC6
                  12D1FF4A0B04FFCBCEE1FF2F319DE7BFD0248EFF7C7D6CFF797B58FFF3F6B1E2
                  B720E5B2C5FFA83340C38F030D3FA8F9DF65AFEA7FEB6D0AFF8DD7C8FCD7592E
                  F15F6DB1C87F857902FFA5E7F0FE179BCEF55F7012FB7FDE7EA0C148982C0BB4
                  978BFD575928FC5F6E2EC4D5245B00C220096C1816C9B273F9FE8BCFE0066392
                  23191F865920360DE2621046370817C62A888E6116F04F0046249660C087B10A
                  A263D6182620F51F9C42686201CBA805C4609081C8185D1E17C62A484D8C5590
                  7AF83F030027A00FF2BDC595610000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img3: TImage
                Left = 290
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004614944
                  4154484BAD926B4C93571CC65F371797CD99ED83CBE2967D58B20FCB966D9971
                  B86C9F5C9625CB800D95A1388DE0C6B88E4BC18ECAB55C5AB90E689902AE500C
                  43E4520908589C290A58B002A21605A6146A814AB9B4B4E5B267E7BC2F360255
                  59C2499E2F27E7FC7EFFF3BC2F03605DD3B9F35D34BCB9C5B1C32496DEC1FF4D
                  54422D92131B086139FCDAE7EF61F17830C676BF8FB35B5F607799CCCA41FC4B
                  8FAE71F5DD1D65056957A69649AE176EC035976DB0057C05EDD76F43B5FD459C
                  DEF21C27B0CD2DD2836B5A5DBD23AC20BDC584A0A619FC742417FDE50C2C2A06
                  4D5F6EC4F017AFA1FDD3CD507DB209675F7F7EED820572C44E9EDAD1CD09322E
                  9B7058D2061FDF74E86BC9233A19F4CB19283EDE00C55B1B59F8498601935171
                  0736FBC212C6F99A2770B37D1133F340AB46C70AC27E57422028834CD685E6BC
                  ADAC80C6D8C849289C2C86492FBB0DEB53040B646A0A375916304ED23D3001BF
                  5F0B59B852694255D510C2FD43D05DBC09262527E83EC5C16998E3F29E270A68
                  2D16529F697601A3D3F3D099E65051A75E824FB2F0E2E25EE4E6B6C1DFFF0F84
                  FA1E40988F3BBDCAC26918B14CE3544027B790D2E9E42C7C9283D3CEEBEA1EA0
                  BA5AE7802727372234B4186E6E51F4AA034EC3880AD5B0DA48B98F2D077CC5E4
                  1CDCE01CEE1E49AF2E83D33029275A9709D85A087C92C0C7A6E7304C26576B0D
                  2CBCBE7E143535C32829B90589E42A52532F202CAC04DF79F0E1EE1942AFAF16
                  244B550E81B3C9293C2030EF89705ACBBEE0787CBF2F8222560B843917590161
                  63768EEB9C4E4E3BBF3B6675C0158A11C8E5B71DF0F070395CDD22F143800007
                  7829F03C748C109C0812339B609E9D838D8CFF782D03463BB252FC2114D6AC82
                  F378651C3CF018BC2392E01B9F87C381E984E744109F568F89691BA66C8BDCE4
                  263B0BBF396206CFFB0D4445C9515AAA8554AA8648A4C4D1A315D8B337165E41
                  B138C817E3E7949308955623885F44784E04B1A2733098AC30926A8649E7147E
                  EBC12C8A8A3250C07B197181DF90FFFE0C0BE7F339F8FEE038F8C4642128A314
                  7CD905086B34881456109E13418CB0123AA3057AF251071F12B8C18ACEFB93F8
                  C5EB4328925E4265C22B10057E84FDAEBBE0E1E68D1F4393E027942242528998
                  B216881AB5C856E9109DAA203C270241FC190C8C5A70CF348FBE713BBA746614
                  2B2EC27FEF3BA84EDC8CCC805711ECB90DBE47F6C02F361B21693244179D87B0
                  AA03E9CDFDC869334072750C02712DE1391144C79543AB37B3F01EBD15AD8326
                  B87B78C265C70E7CBBEB031C3AE88A30710178D9A5882E3887C4BF5A20AEEF45
                  966A88054B3B1EB279AAA04737831B061B3A86CCB8D467C4672E3BE1B6DB0B82
                  1C39124E29907C5A0971753B32CEF722934E7D450F897A9C05E7774E3C5BA0B9
                  370D0D99BEEDBE19CDDA0954750E41F6F74DE4375C87B4F106F22FF523FFB20E
                  92A53A1E811FE59982F6C169A87556A8FEB1A0A96F0A8A5E23CA3506C8D57AFC
                  A936A0B0631C27086425784D82DF884098403EDA3A64259C66D5C6FA06CC7F95
                  B7F1D04CBC4B7A0000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object lbl5: TLabel
                Left = 183
                Top = 33
                Width = 51
                Height = 13
                Caption = 'INCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl6: TLabel
                Left = 269
                Top = 33
                Width = 60
                Height = 13
                Caption = 'ALTERA'#199#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl7: TLabel
                Left = 365
                Top = 33
                Width = 52
                Height = 13
                Caption = 'EXCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 444
                Top = 33
                Width = 81
                Height = 13
                Caption = 'CANCELAMENTO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
            end
          end
          object cxGrid1: TcxGrid
            Left = 5
            Top = 5
            Width = 1055
            Height = 332
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvw1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'AUD_SEQUENCIA'
                  Column = cxgrdbclmnCadastroDBTableView1AUD_ACAO
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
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
              object cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_ACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMAuditoria.ilAuditoria
                Properties.Items = <
                  item
                    Description = 'INCLUS'#195'O'
                    ImageIndex = 0
                    Value = 'I'
                  end
                  item
                    Description = 'ALTERA'#199#195'O'
                    ImageIndex = 1
                    Value = 'A'
                  end
                  item
                    Description = 'EXCLUS'#195'O'
                    ImageIndex = 2
                    Value = 'E'
                  end
                  item
                    Description = 'CANCELAMENTO'
                    ImageIndex = 3
                    Value = 'C'
                  end>
                Properties.ShowDescriptions = False
                Width = 45
              end
              object cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_DT_LANCAMENTO'
                Width = 149
              end
              object cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_USUARIO'
                Width = 82
              end
              object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 320
              end
            end
            object cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO_ITEM
              DataController.DetailKeyFieldNames = 'AUDI_AUDITORIA'
              DataController.KeyFieldNames = 'AUDI_AUDITORIA'
              DataController.MasterKeyFieldNames = 'AUD_SEQUENCIA'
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
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_CAMPO_DESC'
                Width = 200
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_ANTIGO'
                Width = 250
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_NOVO'
                Width = 250
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxgrdbtblvw1
              object cxgrdlvlCadastroLevel2: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView2
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 272
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 152
    Top = 400
    PixelsPerInch = 96
  end
end
