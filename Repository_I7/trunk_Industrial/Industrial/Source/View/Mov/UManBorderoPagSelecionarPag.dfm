inherited FrmManBorderoPagSelecionarPag: TFrmManBorderoPagSelecionarPag
  Caption = 'Manuten'#231#227'o Border'#244' de Pagamentos - Selecionar Pagamentos'
  ClientHeight = 491
  ClientWidth = 1241
  OnClose = FormClose
  ExplicitWidth = 1247
  ExplicitHeight = 520
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 445
    Width = 1241
    ExplicitTop = 445
    ExplicitWidth = 1241
    inherited btnFechar: TBitBtn
      Left = 1109
      ExplicitLeft = 1109
    end
    inherited btnCancelar: TBitBtn
      Left = 980
      ExplicitLeft = 980
    end
    inherited btnConfirmar: TBitBtn
      Left = 1108
      ExplicitLeft = 1108
    end
  end
  inherited pnlDados: TPanel
    Width = 1241
    Height = 445
    ExplicitWidth = 1241
    ExplicitHeight = 445
    inherited pgcManutencao: TPageControl
      Width = 1237
      Height = 441
      ExplicitWidth = 1237
      ExplicitHeight = 441
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1229
        ExplicitHeight = 413
        inherited pnlDadosPrincipais: TPanel
          Width = 1229
          Height = 413
          ExplicitWidth = 1229
          ExplicitHeight = 413
          object cxgrdPagamentos: TcxGrid
            Left = 2
            Top = 48
            Width = 1225
            Height = 298
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdPagamentosDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMBorderoPagamento.dsSEL_PAGAMENTOS
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Filter.OnChanged = cxgrdPagamentosDBTableView1DataControllerFilterChanged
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
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              Styles.Selection = cxstylCorSel
              object cxgrdPagamentosDBTableView1PAG_SELECIONADO: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_SELECIONADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taLeftJustify
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnChange = cxgrdPagamentosDBTableView1PAG_SELECIONADOPropertiesChange
                Width = 46
              end
              object cxgrdPagamentosDBTableView1PAG_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = ilPagamento
                Properties.Items = <
                  item
                    Description = 'ABERTO'
                    ImageIndex = 0
                    Value = 'AB'
                  end
                  item
                    Description = 'BAIXADO'
                    ImageIndex = 2
                    Value = 'BX'
                  end
                  item
                    Description = 'CANCELADO'
                    ImageIndex = 1
                    Value = 'CN'
                  end
                  item
                    Description = 'PARCIALMENTE BAIXADO'
                    ImageIndex = 3
                    Value = 'PB'
                  end>
                Properties.PopupAlignment = taCenter
                Properties.ShowDescriptions = False
                Options.Editing = False
                Width = 56
              end
              object cxgrdPagamentosDBTableView1PAG_TIPO: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_TIPO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = ilPagamento
                Properties.Items = <
                  item
                    Description = 'DUPLICATA'
                    ImageIndex = 4
                    Value = 'DP'
                  end
                  item
                    Description = 'JUROS'
                    ImageIndex = 5
                    Value = 'JR'
                  end
                  item
                    Description = 'CR'#201'DITO'
                    ImageIndex = 6
                    Value = 'CR'
                  end>
                Properties.PopupAlignment = taCenter
                Properties.ShowDescriptions = False
                Options.Editing = False
                Width = 50
              end
              object cxgrdPagamentosDBTableView1PAG_ID: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_ID'
                Options.Editing = False
                Width = 74
              end
              object cxgrdPagamentosDBTableView1PAG_DOCUMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_DOCUMENTO'
                Options.Editing = False
                Width = 106
              end
              object cxgrdPagamentosDBTableView1PAG_PARCELA: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_PARCELA'
                Width = 54
              end
              object cxgrdPagamentosDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_DT_EMISSAO'
                Options.Editing = False
                Width = 85
              end
              object cxgrdPagamentosDBTableView1PAG_DT_VENCIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_DT_VENCIMENTO'
                Options.Editing = False
                Width = 80
              end
              object cxgrdPagamentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'VALOR_DOCUMENTO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 114
              end
              object cxgrdPagamentosDBTableView1VALOR_ABERTO: TcxGridDBColumn
                DataBinding.FieldName = 'VALOR_ABERTO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 107
              end
              object cxgrdPagamentosDBTableView1PAG_FORNECEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_FORNECEDOR'
              end
              object cxgrdPagamentosDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'FOR_RSOCIAL_NOME'
                Width = 166
              end
              object cxgrdPagamentosDBTableView1PAG_CONTA_CREDITO: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_CONTA_CREDITO'
                Width = 77
              end
              object cxgrdPagamentosDBTableView1PLC_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PLC_DESCRICAO'
                Width = 204
              end
            end
            object cxgrdPagamentosLevel1: TcxGridLevel
              GridView = cxgrdPagamentosDBTableView1
            end
          end
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1225
            Height = 46
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 0
            DesignSize = (
              1225
              46)
            object Label6: TLabel
              Left = 867
              Top = 3
              Width = 63
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Vencto Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 993
              Top = 3
              Width = 58
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Vencto Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl1: TLabel
              Left = 91
              Top = 3
              Width = 55
              Height = 13
              Caption = 'Fornecedor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 195
              Top = 3
              Width = 97
              Height = 13
              Caption = 'Nome / Raz'#227'o Social'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label93: TLabel
              Left = 476
              Top = 3
              Width = 63
              Height = 13
              Caption = 'Plano Contas'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label94: TLabel
              Left = 660
              Top = 3
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtVenctoInicial: TJvDateEdit
              Left = 866
              Top = 18
              Width = 121
              Height = 21
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Anchors = [akTop, akRight]
              ParentFont = False
              ShowNullDate = False
              TabOrder = 6
              OnExit = edtVenctoInicialExit
            end
            object edtVenctoFinal: TJvDateEdit
              Left = 993
              Top = 18
              Width = 121
              Height = 21
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Anchors = [akTop, akRight]
              ParentFont = False
              ShowNullDate = False
              TabOrder = 7
            end
            object btnFiltrar: TBitBtn
              AlignWithMargins = True
              Left = 1121
              Top = 5
              Width = 99
              Height = 36
              Align = alRight
              Caption = 'Filtrar [F1]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                B60D0000424DB60D000000000000360000002800000030000000180000000100
                180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFABA7A68C8888C09596FF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBC9E9E9EBEBE
                BEFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFACA8A7
                86868A2A669A4B7BA0C09494FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBDBDBD9C9C9C767676898989BEBEBEFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF9B9D9D5492C22E99FF1B7CCB557A97C19595FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB0B0B09F9F9FAAAAAA8787
                878A8A8ABFBFBFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF3DADFF
                57C1FF4DB1FF3196FA197CC9537997C19495FF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFB2B2B2BFBFBFBABABAA9A9A9858585898989BEBEBEFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF41ABFF5DBFFE4DAFFF3196FA197BC85A
                7A97C29594FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB4B4B4C1C1C1BABA
                BAA9A9A98484848C8C8CBFBFBFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF42ABFE5CC0FE4DAFFF3096FA197AC8587A96C19494FF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFB4B4B4C1C1C1BABABAA9A9A98484848B8B8BBEBEBE
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF42ACFE5CC0FE4DAFFF2E
                94FA187AC75F7C97BB9396FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB4B4
                B4C1C1C1BABABAA8A8A88383838F8F8FBBBBBBFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF44ADFE5CBFFE4DB0FF2D94F81979C6437397FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5B5C1C1C1BABABAA6A6A6838383
                818181FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF46AEFE5C
                BFFE4CB0FF3F97ED577B94FF00FFFF00FFFF00FFAE837EAE837EAE837EAE837E
                AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFB6B6B6C1C1C1B9B9B9AAAAAA898989FF00FFFF00FFFF00FFA1A1A1A1
                A1A1A1A1A1A1A1A1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF46AFFE66C5FFA3CCF1BEB3AB867170A980
                7AAE837EE5D8BDFFFFE2FFFFE2FFFFE0EEDFC6AE837EAE837EFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB6B6B6C6C6C6CACACA
                B4B4B47B7B7B979797A1A1A1D1D1D1F0F0F0F0F0F0EFEFEFDADADAA1A1A1A1A1
                A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFDCBFB8C69E8ED8BDA3FFFFDDFFFFDDFFFFDBFFFFDAFFFFDB
                FFFFDDFFFFE9DEC9B7AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFCACACAAAAAAABDBDBDEEEEEEEEEEEEED
                EDEDECECECEDEDEDEEEEEEF4F4F4CACACAA1A1A1FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE857FDEC0A5FFF3
                C1FCF1C8FFFFDAFFFFD9FFFFDAFFFFE0FFFFE4FFFFEFFFFFFFDDCAC8AE837EFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                A2A2A2C1C1C1E0E0E0E2E2E2ECECECECECECECECECEFEFEFF1F1F1F7F7F7FFFF
                FFD2D2D2A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFAE837EFFEFB9F5D4A5FBF0C6FFFFDBFFFFDAFFFFDDFFFFEB
                FFFFF5FFFFFBFFFFFDFFFFFEAE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1DCDCDCCDCDCDE0E0E0EDEDEDEC
                ECECEEEEEEF5F5F5FAFAFAFDFDFDFEFEFEFEFEFEA1A1A1FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EECD5B4F8D6A2F2C9
                97FCEDC4FFFFDBFFFFDAFFFFE0FFFFF0FFFFFEFFFFFDFFFFF5FFFFEBE1D3B8AE
                837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                D0D0D0CDCDCDC4C4C4E0E0E0EDEDEDECECECEFEFEFF7F7F7FEFEFEFEFEFEFAFA
                FAF5F5F5CCCCCCA1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFAE837EFFF3BFF4CB95F0C18EF9E5BAFEFDD7FFFFDCFFFFDFFFFFEC
                FFFFF8FFFFF8FFFFECFFFFE0FFFFE3AE837EFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFA1A1A1DFDFDFC4C4C4BFBFBFD9D9D9EAEAEAED
                EDEDEFEFEFF5F5F5FBFBFBFBFBFBF5F5F5EFEFEFF1F1F1A1A1A1FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EFFF4C0F3C994EEB8
                84F5D5A5FDF3CBFFFFDCFFFFDDFFFFE2FFFFE8FFFFE9FFFFE2FFFFDDFFFFE3AE
                837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                DFDFDFC3C3C3B9B9B9CDCDCDE4E4E4EDEDEDEEEEEEF0F0F0F3F3F3F4F4F4F0F0
                F0EEEEEEF1F1F1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFAE837EFFF5C3F6D19CEEB27DF1C593F7E0B3FDF7D0FFFFDCFFFFDD
                FFFFDDFFFFDDFFFFDBFFFFDAFFFFE1AE837EFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFA1A1A1E1E1E1C9C9C9B5B5B5C2C2C2D5D5D5E6
                E6E6EDEDEDEEEEEEEEEEEEEEEEEEEDEDEDECECECF0F0F0A1A1A1FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EECD5B4FDE6B2F3C9
                96F2C792F3D09CF8E3B5FCF5CDFFFFDAFFFFDCFFFFDBFFFFDBFFFFDCE2D3B8AE
                837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                D0D0D0D7D7D7C4C4C4C2C2C2C7C7C7D6D6D6E4E4E4ECECECEDEDEDEDEDEDEDED
                EDEDEDEDCDCDCDA1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFAE837EFFFED0FCF0D6F8E0BEF4CF9DF3CD9AF6D8AAFBEABF
                FDF4CBFCF7CFFEF8D1FFFFDEAE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1E7E7E7E9E9E9DBDBDBC8C8C8C6
                C6C6D0D0D0DDDDDDE4E4E4E5E5E5E7E7E7EEEEEEA1A1A1FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EE0CAB2FFFF
                FFFEF9F2F8E1BEF1C48DEEBA85F1C491F4D1A1F8DEB0FFF7C6DDC7AEAE837EFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                A1A1A1C9C9C9FFFFFFF8F8F8DBDBDBBFBFBFB9B9B9C1C1C1CACACAD4D4D4E2E2
                E2C5C5C5A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFAE837ED9C6C0FFFFFFFFF7D7F8DAA6F4CB95F5CD99
                F9D9A6FFF1BBDEC2A9AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1CCCCCCFFFFFFEBEBEBCF
                CFCFC4C4C4C7C7C7CFCFCFDDDDDDC3C3C3A1A1A1FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE83
                7EAE837EE8D5B4FFF9C5FFF5C0FFF5C2EED8B7AE837EAE837EFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFA1A1A1A1A1A1CECECEE2E2E2DFDFDFE0E0E0D2D2D2A1A1A1A1A1
                A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EAE837EAE837EAE837E
                AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1A1
                A1A1A1A1A1A1A1A1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 8
              OnClick = btnFiltrarClick
            end
            object edtRazaoSocial: TcxTextEdit
              Left = 195
              Top = 18
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 275
            end
            object edtCodFornecedor: TJvComboEdit
              Left = 89
              Top = 18
              Width = 100
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 1
              Text = ''
              OnButtonClick = edtCodFornecedorButtonClick
              OnExit = edtCodFornecedorExit
            end
            object grpMarcar: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 2
              Width = 78
              Height = 39
              Margins.Top = 0
              Align = alLeft
              Caption = ' Selecionar '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object btnDesmarcar: TBitBtn
                Left = 39
                Top = 16
                Width = 25
                Height = 21
                Hint = 'Desmarcar Todos'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  DE010000424DDE01000000000000760000002800000024000000120000000100
                  0400000000006801000000000000000000001000000000000000000000000000
                  80000080000000808000800000008000800080800000C0C0C000808080000000
                  FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                  333333333333333333333333000033338833333333333333333F333333333333
                  0000333911833333983333333388F333333F3333000033391118333911833333
                  38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
                  911118111118333338F3338F833338F3000033333911111111833333338F3338
                  3333F8330000333333911111183333333338F333333F83330000333333311111
                  8333333333338F3333383333000033333339111183333333333338F333833333
                  00003333339111118333333333333833338F3333000033333911181118333333
                  33338333338F333300003333911183911183333333383338F338F33300003333
                  9118333911183333338F33838F338F33000033333913333391113333338FF833
                  38F338F300003333333333333919333333388333338FFF830000333333333333
                  3333333333333333333888330000333333333333333333333333333333333333
                  0000}
                NumGlyphs = 2
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                TabOrder = 1
                OnClick = btnDesmarcarClick
              end
              object btnMarcar: TBitBtn
                Left = 12
                Top = 16
                Width = 25
                Height = 21
                Hint = 'Marcar Todos'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  DE010000424DDE01000000000000760000002800000024000000120000000100
                  0400000000006801000000000000000000001000000000000000000000000000
                  80000080000000808000800000008000800080800000C0C0C000808080000000
                  FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                  3333333333333333333333330000333333333333333333333333F33333333333
                  00003333344333333333333333388F3333333333000033334224333333333333
                  338338F3333333330000333422224333333333333833338F3333333300003342
                  222224333333333383333338F3333333000034222A22224333333338F338F333
                  8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
                  33333338F83338F338F33333000033A33333A222433333338333338F338F3333
                  0000333333333A222433333333333338F338F33300003333333333A222433333
                  333333338F338F33000033333333333A222433333333333338F338F300003333
                  33333333A222433333333333338F338F00003333333333333A22433333333333
                  3338F38F000033333333333333A223333333333333338F830000333333333333
                  333A333333333333333338330000333333333333333333333333333333333333
                  0000}
                NumGlyphs = 2
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                TabOrder = 0
                OnClick = btnMarcarClick
              end
            end
            object edtDescPlanoContas: TcxTextEdit
              Left = 660
              Top = 18
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 5
              Width = 200
            end
            object edtCodPlanoContas: TcxTextEdit
              Left = 565
              Top = 18
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 4
              Width = 92
            end
            object edtPlanoContas: TJvComboEdit
              Left = 476
              Top = 18
              Width = 86
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 3
              Text = ''
              OnButtonClick = edtPlanoContasButtonClick
              OnExit = edtPlanoContasExit
            end
          end
          object pnlRodape: TPanel
            Left = 2
            Top = 346
            Width = 1225
            Height = 65
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 2
            object grpSelecionados: TGroupBox
              Left = 2
              Top = 2
              Width = 1221
              Height = 61
              Align = alClient
              Caption = 'TOTAL SELECIONADOS - Qtd: 0 Vlr: 0,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clGreen
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object Label9: TLabel
                Left = 78
                Top = 17
                Width = 71
                Height = 13
                Caption = 'Qtde Cr'#233'dito'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clOlive
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblQtCred_Selecionado: TLabel
                Left = 78
                Top = 36
                Width = 107
                Height = 16
                Alignment = taRightJustify
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clOlive
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
              object Label11: TLabel
                Left = 205
                Top = 17
                Width = 73
                Height = 13
                Caption = 'Total Cr'#233'dito'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clOlive
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblTotalCred_Selecionado: TLabel
                Left = 205
                Top = 36
                Width = 107
                Height = 16
                Alignment = taRightJustify
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clOlive
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
              object Label13: TLabel
                Left = 585
                Top = 17
                Width = 101
                Height = 13
                Caption = 'Qtde Pagamentos'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clGreen
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label15: TLabel
                Left = 712
                Top = 17
                Width = 103
                Height = 13
                Caption = 'Total Pagamentos'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clGreen
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblQtRecebimento_Selecionado: TLabel
                Left = 585
                Top = 36
                Width = 107
                Height = 16
                Alignment = taRightJustify
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clGreen
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
              object lblTotalRecebimento_Selecionado: TLabel
                Left = 712
                Top = 36
                Width = 107
                Height = 16
                Alignment = taRightJustify
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clGreen
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
              object Label1: TLabel
                Left = 332
                Top = 17
                Width = 61
                Height = 13
                Caption = 'Qtde Juros'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clMaroon
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label2: TLabel
                Left = 458
                Top = 17
                Width = 63
                Height = 13
                Caption = 'Total Juros'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clMaroon
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblQtdeJuros_Selecionado: TLabel
                Left = 332
                Top = 36
                Width = 107
                Height = 16
                Alignment = taRightJustify
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clMaroon
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
              object lblTotalJuros_Selecionado: TLabel
                Left = 458
                Top = 36
                Width = 107
                Height = 16
                Alignment = taRightJustify
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clMaroon
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 264
    Top = 448
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 448
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 160
    Top = 448
    PixelsPerInch = 96
  end
  object ilPagamento: TImageList
    ColorDepth = cd32Bit
    Left = 392
    Top = 288
    Bitmap = {
      494C010107001800600010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000002000000001002000000000000020
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF424242FF424242FF424242FF434343FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF424242FF424242FF424242FF434343FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF424242FF424242FF424242FF434343FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFEFEFEFFFFFFFFFFEBEB
      EBFF9D9D9DFFB8B8B8FFFEFEFEFFFEFEFEFFFFFFFFFFFFFFFFFFB8B8B8FF9D9D
      9DFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFEBEB
      EBFF9D9D9DFFB8B8B8FFFEFEFEFFFEFEFEFFFFFFFFFFFFFFFFFFB8B8B8FF9D9D
      9DFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFEBEB
      EBFF9D9D9DFFB8B8B8FFFEFEFEFFFEFEFEFFFFFFFFFFFFFFFFFFB8B8B8FF9D9D
      9DFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFE2E2E2FF8383
      83FFFFFFFEFFFFFFFFFFFFFFFFFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF828484FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFE2E2E2FF8183
      83FFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFF
      FFFF838383FFE2E2E2FFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8383
      83FFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF848484FFE2E2E2FFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFE2E2E2FF818082FFFFFF
      FFFFFFFFFFFFFFFEFFFFFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE
      FFFFFEFEFEFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFE1E1E1FF818181FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF818181FFE2E2E2FFFEFEFEFFFFFFFFFFE2E2E2FF818082FFFFFF
      FFFFFFFFFEFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF818181FFE1E1E1FFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B9B9B9FF9D9D9DFFE1A969FFD88D
      3AFFD88C3BFFD78C3BFFE9BC90FFFDF5EEFFFFFFFFFFE1A969FFD88D3AFFD88C
      3BFFFFFFFFFFFFFEFFFF9D9D9DFFB9B9B9FFB9B9B9FF9D9D9DFFFFFFFFFFFFFF
      FFFF5A5AFFFFEDF0FFFFFFFFFFFF3A39FFFF3C39FFFFCFCFFFFF797AFFFF3B3A
      FFFFFDFFFFFFFEFEFEFF9D9D9DFFB9B9B9FFB9B9B9FF9D9D9DFFFFFFFFFFBFD9
      E5FF3C8CB2FF4C95BAFFA0C5D9FFFFFFFFFFFFFFFFFFA0C5D9FF3A8DB2FF6CAA
      C4FF3D8EB2FF3C8CB2FF6A8C9BFFB9B9B9FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008F8F8FFFBEBEBEFFD88D3AFFCB61
      00FFCC6100FFCB6100FFCC6100FFD7822DFFFDF5EEFFD88C3BFFCB6100FFCB61
      00FFFFFFFFFFFFFFFFFFBEBFBDFF8F8F8FFF8F8F8FFFBEBEBEFFFFFFFFFFFFFF
      FFFF0000FEFF3D3BFEFFFFFFFFFF0000FEFF0000FFFFAFAEFEFF0D0AFFFF0000
      FEFFFFFFFFFFFFFFFFFFBEBEBEFF8F8F8FFF8F8F8FFFBEBEBEFFA0C5D9FF0062
      9BFF006298FF00619AFF00619AFF5A9FBEFFFFFEFFFF7AB3CAFF00629BFF3A8D
      B2FF00619AFF00619AFFA7B3B9FF8F8F8FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000484947FFFEFEFEFFD88D3AFFCB60
      00FFD78D3AFFCA6000FFCB6100FFCC6200FFE9BC90FFD88D3AFFCB6100FFCB60
      00FFF2D9BFFFFFFFFFFFFFFFFFFF494747FF474747FFFEFEFEFFFFFFFFFFFFFF
      FFFF0000FEFF0000FEFFFDFFFFFF0000FEFF0000FEFF4B4BFFFF0000FEFF0000
      FEFFFFFFFFFFFFFFFFFFFFFFFFFF484848FF484848FFEFF6F9FF0C6A9DFF0061
      9AFF6AA9C6FF2B82ACFF00619AFF00619AFFD0E2EDFF80B3CDFF00619AFF3A8D
      B2FF00619AFF4A95BAFFFEFEFEFF474747FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424242FFFFFFFFFFD88C3BFFCB61
      00FFFFFFFFFFF2D9BFFFCC6200FFCB6100FFD88D3AFFD88D3AFFCB6000FFCB61
      00FFCB6100FFD6822BFFFEF5ECFF424242FF424242FFFFFFFFFFFFFFFFFFFEFE
      FEFF0000FEFF0000FDFFFFFFFFFF0000FEFF0000FEFF3B3AFFFF0000FEFF0000
      FEFFFFFFFFFFFFFFFFFFFFFFFFFF434343FF424242FFBFD9E5FF00619AFF0061
      9AFFFFFFFFFFEFF6F9FF006298FF00619AFF7AB2CCFF7AB1CDFF00629BFF3A8D
      B2FF00629BFF5A9FBEFFFFFFFEFF424242FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424242FFFFFFFFFFD88D3AFFCB61
      00FFFFFFFFFFFFFFFFFFCB6000FFCB6100FFD98E3BFFD88C3BFFCB6100FFCB62
      00FFCB6100FFCB6100FFE7BC91FF444242FF424143FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FEFF0000FEFFFFFEFFFF0000FEFF0000FEFF5A5AFFFF0000FDFF0000
      FEFFFFFFFFFFFFFFFFFFFFFFFFFF424242FF424242FFBFD9E5FF00629BFF0061
      9AFFFFFFFFFFEFF6F9FF3A8DB2FF7AB2CCFFBED8E4FF79B2C9FF00619AFF3A8D
      B2FF00619AFF00619AFFD0E2EDFF424242FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000474846FFFEFEFEFFD98D3CFFCB61
      00FFF2DABEFFDB954AFFCB6000FFCC6200FFDF9F5AFFD88D3AFFCA6100FFCA61
      00FFCA6100FFCB6100FFE3B280FF494747FF474747FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FEFF0000FEFFFFFEFFFF0000FEFF0000FEFF5A5AFFFF0B0AFFFF0000
      FFFFFFFEFFFFFFFFFFFFFFFFFFFF484848FF484848FFFFFFFFFF0D6B9EFF0061
      9AFF6AA9C6FF2982ACFF006298FF00619AFFBED8E6FF7AB2CCFF00629BFF1B74
      A5FF006298FF00629BFFC1DBE2FF484848FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008F8F8FFFC0BEBEFFD88D3AFFCB60
      00FFCB6000FFCB6100FFCC6200FFCE6A09FFFAEDDDFFE5B37AFFCA6000FFCB61
      00FFCC6100FFCB6000FFBEA68EFF8F8F8FFF8F8F8FFFBEBEBEFFFDFFFFFFFFFF
      FFFF0000FDFF0000FEFFFFFFFFFF0000FEFF0000FEFF0000FEFF0000FEFF0000
      FDFFFFFFFFFFFFFEFFFFBEBEBEFF8F8F8FFF8F8F8FFFBCBEBEFFA0C5D9FF0062
      9BFF00619AFF00619AFF00619AFF5A9FBEFFFDFFFFFF7AB2CCFF00629BFF0062
      98FF00619BFF0C699FFFB1B8BBFF8F8F8FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B9B9B9FF9D9D9DFFD88D3AFFCA60
      00FFCB6000FFCE690BFFDB954AFFF5E1CFFFFFFFFFFFFFFFFFFFE3B37AFFCF6B
      0AFFD1731BFFECC59FFF9F9D9CFFB9B9B9FFB9B9B9FF9D9E9CFFFFFFFFFFFFFF
      FFFF3C3AFDFF3D3AFFFFFFFFFFFF3B3AFFFF3C39FFFF3B3AFFFF3C39FFFF8E8F
      FFFFFEFEFEFFFFFFFEFF9C9C9CFFBABABAFFB9B8BAFF9D9D9DFFFFFFFFFFCEE2
      EDFF3A8DB2FF4A95BAFFA2C5D9FFFFFFFFFFFFFFFFFFA0C5D9FF3A8DB2FF3A8D
      B1FF5A9FBEFFD0E1EEFF9D9D9DFFB9B9B9FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFE2E2E2FF818181FFFFFF
      FFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF818181FFE4E2E2FFFFFFFFFFFFFFFFFFE1E1E1FF818181FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFEFEFEFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFE0E2E2FF818181FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFEFE
      FEFFFFFFFFFF818181FFE2E2E2FFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFEFFFFE2E2E2FF8383
      83FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF848385FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1FF8383
      83FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFEFE
      FEFF838383FFE1E1E1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8383
      83FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFEFE
      FEFF838383FFE2E2E2FFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9D9D9DFFB9B9B9FFFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB9B9B9FF9F9D
      9DFFEBEBEBFFFFFFFFFFFDFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFEBEB
      EBFF9D9D9DFFB9B9B9FFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFB8B7B9FF9D9D
      9DFFEBEBEBFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9D9D9DFFBABABAFFFFFFFFFFFFFFFFFFFEFFFDFFFFFFFFFFB9B9B9FF9D9D
      9DFFEDEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFEFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF424242FF424242FF424341FF424242FF90918FFFB5B5
      B5FFFFFEFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF424242FF424242FF424242FF424242FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF929090FF434343FF424242FF424242FF424242FF909090FFB5B4
      B6FFFFFFFFFFFFFFFFFFFFFEFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000060606071718171A2526252D2526252D1718171A060606070000
      0000000000000000000000000000000000000000000000000000000000000000
      000100000000000000000B0B0B0C1C1C1C1D2222222318181819070707080000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000909090A222222234242424442424244222222230909090A0000
      0000000000000000000000000000000000000000000000000000000000000101
      0102000000000000000108080809131313141313131408080809000000010000
      0000020202030000000000000000000000000000000000000000000000000000
      000134393546485E48963E6B41CE3F7341E44B7A4CE4557B56CE516452963438
      3445000000010000000000000000000000000000000000000000000000000000
      00001717171858585F6863638AAB52529CD05050A2DB6464A0CD6F6F879F4C4C
      4F54070707080000000000000000000000000000000000000000000000000606
      0607535252568C7C77A9915B4DDD924D3CED9A594AED9F7468DD90827FA95352
      5256060606070000000000000000000000000000000000000000000000000000
      0000323232337777747BA4A487B4B2B27BCCB3B380CCA6A68CB47878747B3232
      323300000000000000000000000000000000000000000000000005050506495A
      4A81246727FC216924FF307232FF468449FF5E935FFF72A374FF6EA070FF4883
      4BFD485A49820505050600000000000000000000000000000000000000002727
      2728606094B903039BFF02029FFF1A1AA8FF3737B3FF5050BDFF5555BFFF3636
      B0FF6868889E11111112000000000000000000000000000000000D0D0D0E887A
      779B771400FF791400FF85240CFF933C28FFA15440FFAD6A5AFFAE6756FF943F
      2BFF887B789B0D0D0D0E00000000000000000000000000000000000000006565
      6366BABA2FF1BCBC00FFC0C00AFFC7C723FFCECE3DFFD4D452FFD2D24BFFC2C2
      4AF16565636600000000000000000000000000000000010101024A614A922268
      25FF216824FF206624FF2F7030FF428043FF538C56FF629764FF6B9D6DFF6397
      64FF3B7A3EFF48604A92010101020000000000000000000000001E1E1E1F4747
      9DD6000099FF000098FF05059DFF1B1BA6FF2F2FAEFF3F3FB4FF4848B6FF4040
      B5FF1F1FA8FF616194B70A0A0A0B0000000000000000060606078F7C77A97816
      00FF781600FF771400FF811F08FF8D331EFF984631FF9D523EFFA25746FFA155
      43FF8D3319FF8F7C78A90606060700000000000000000000000080807A84BABA
      00FFBBBB00FFBABA00FFC0C009FFC7C720FFCCCC33FFD2D244FFD5D54DFFD3D3
      40FFCACA16FF81817A84000000000000000000000000373D374B226623FF2166
      23FF236725FF206522FF266927FF3A7439FF478248FF4F864EFF4D854DFF4D85
      4DFF427B42FF296B2AFF373C374B00000000000000000404040565658DA80000
      98FF000098FF000099FF00009AFF0B0B9FFF1F1FA6FF2727A9FF2929A9FF2929
      AAFF1A1AA5FF06069DFF5E5E6A7300000000000000005D5B5A60781500FF7714
      00FF771500FF771300FF791600FF83260FFF8D3420FF903A27FF8F3A26FF9039
      26FF8A2F1AFF7A1801FF5D5B5A6000000000000000004C4C4C4DBFBF00FFC2C2
      00FFC3C300FFC5C500FFC8C800FFCECE12FFD3D323FFD5D52BFFD7D72AFFD8D8
      29FFD7D71CFFD2D201FF4C4C4C4D0000000005050506456845B8266A28FF256A
      28FF216723FF236826FF1F6723FF236B28FF2F7333FF34773AFF397A3DFF377A
      3CFF2B7332FF216D2AFF456B48B805050506000000003C3C3E4009099EFD0000
      99FF00009AFF00009AFF00009AFF00009AFF07079FFF0D0DA2FF0F0FA3FF0E0E
      A4FF0505A1FF00009CFF3434A2E41E1E1E1F1010101194695ECF801D04FF7A1B
      02FF771400FF791800FF781600FF7A1800FF832207FF87280CFF872B10FF8729
      0DFF831F02FF801C00FF986D5ECF1010101108080809B8B879CACCCC00FFCFCF
      00FFCFCF00FFD1D100FFD2D200FFD5D500FFD9D90DFFDBDB13FFDCDC12FFDEDE
      11FFDDDD05FFDDDD00FFBEBE79CA080808092F34303D287335F3338242FF3181
      3FFF1B732BFF1D752DFF1C7730FF217B34FF257D39FF25803BFF207C35FF1E7C
      35FF1C7C35FF1B7C35FF267E3CF32F35313D080808096767899D0909A6FF2424
      B0FF0707A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF66667A8556555559852603FE943B18FF8F34
      10FF852200FF882700FF882600FF8B2700FF8A2900FF8B2C00FF8C2B00FF8C2D
      00FF8E2D00FF8F3000FF8F3400FE5755555958585759D4D402FEDCDC17FFDCDC
      0BFFDADA00FFDCDC00FFDDDD00FFDFDF00FFE0E000FFE1E100FFE3E300FFE5E5
      00FFE6E600FFE8E800FFE8E800FE585857594359497320883EFF459D5FFF3A98
      56FF118333FF16883AFF349854FF46A263FF46A265FF45A364FF339954FF198D
      40FF148D3FFF188F41FF189042FF445C4C73181818194545A9DB2222B8FF5959
      CBFF1212B4FF0000A9FF0808B2FF1D1DBAFF2020BBFF2020BBFF1111B8FF0000
      B1FF0000B2FF0000B4FF0000B3FF5555ACD1887E7797973B05FFA75928FFA14E
      17FF933300FF953600FF9F480DFFA7571EFFA75920FFA8591EFFA14C0DFF993F
      00FF9C4100FF9D4400FF9D4500FF8A8077979F9F87A4E2E204FFE8E832FFE8E8
      1DFFE4E400FFE7E700FFE9E906FFECEC16FFEEEE15FFEFEF14FFEFEF04FFEFEF
      00FFF1F100FFF4F400FFF4F400FFA2A287A444614F7A1D9649FF229B50FF1195
      44FF219B50FF31A45DFF4CB173FF6BBF8DFF71C293FF6CC190FF53B67AFF2BA7
      5BFF119B49FF139E4BFF15A04FFF4464527A1C1C1C1D2F2FB5EC1C1CC0FF1F1F
      C1FF0202B7FF0E0EBCFF2323C4FF4646CFFF5151D1FF5151D2FF3C3CCDFF1111
      C3FF0000BBFF0000BDFF0000BEFF3D3DB9E6928478A2A34E03FFA6520AFFA348
      00FFA75106FFAA590EFFB7702DFFC28A4BFFC48E51FFC58C4DFFBC7835FFAF5E
      0CFFA85100FFAB5600FFAC5700FF948678A2B3B384B9ECEC05FFEFEF15FFEFEF
      00FFF0F003FFF4F406FFF7F728FFF9F945FFFAFA48FFFBFB45FFFBFB2EFFFBFB
      08FFFBFB00FFFEFE00FFFEFE00FFB8B886B938463E4F15A153FA09A04AFF37B4
      6DFF8DD4AEFF86D2A8FF6CCA97FF8AD5ACFF9EDCBBFF8ED7B0FF64CA93FF38BB
      73FF1AB05FFF13B05CFF15B05DFA38473F4F131313145858AFCB0000BDFF0404
      BDFF6262DCFF9494E7FF5A5ADBFF6666DEFF8383E3FF7A7AE3FF5454DCFF2525
      D0FF0202C7FF0000C7FF0000C9FF6565A9BD6C696670AE5A00FFAC5700FFBC74
      23FFD3A667FFD2A262FFCE9C55FFD7AE72FFDDB886FFD9B177FFCF9A50FFC181
      22FFB96B03FFB96B03FFBA6B00FF6C6A66708C8C808EF7F700FFF8F800FFFAFA
      23FFFEFE70FFFEFE5CFFFFFF4DFFFFFF6FFFFFFF82FFFFFF74FFFFFF54FFFFFF
      2DFFFFFF13FFFFFF15FFFFFF19FF8E8E818E12131214289F62D138C37BFFA3E4
      C2FFAEE9CCFFC2F0D9FFC6F1DBFFC1EED9FFC6F2DBFFA9E9C9FF7ADCADFF54D4
      96FF30CC80FF13C46DFF2CAA6ED112131314020203036060757B0303CCFF7878
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7575E7FF4D4D
      E0FF2424D9FF0000D2FF0000D4FF51515A5C22222223B8843CE6C88B26FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB46AFFD49F
      40FFCD8D1DFFC78304FFBF913CE62222222335353435F6F621F6FFFF31FFFFFF
      9DFFFFFFB4FFFFFFC4FFFFFFBAFFFFFFB6FFFFFFC2FFFFFFABFFFFFF84FFFFFF
      60FFFFFF46FFFFFF37FFF6F64EF635353435000000003E63506E20D180FFAAED
      CFFFDFF6EBFFDAF8EAFFE4FCF1FFE0FAEFFFCDF5E3FFB5F3D5FF8EEBBFFF61E1
      A7FF28D788FF06D476FF3F65546E0000000000000000242424252626CDED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7878
      EEFF3838E4FF0000DEFF5454B6C50808090900000000827C7287D3971DFFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C678FFE0B3
      51FFD89C1CFFD49200FF837E72870000000000000000A1A189A1FFFF4EFFFFFF
      C9FFFFFFD7FFFFFFE0FFFFFFEBFFFFFFE6FFFFFFDEFFFFFFCAFFFFFFA8FFFFFF
      8AFFFFFF62FFFFFF50FFA1A18FA100000000000000000D0D0D0E2BAB6CC72CE0
      90FFD7F9EAFFFFFFFFFFFEFCFDFFDBF8EBFFBFF5DDFFAAF3D1FF80EDBDFF3DE5
      9DFF06E284FF2BB578C70D0D0D0E0000000000000000000000005B5B70741010
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7272
      F1FF1616E9FF0000E8FF4141454600000000000000001919191AC29D52D9E3B0
      35FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC76BFFE6B5
      38FFE1A602FFC8A852D91919191A000000000000000025252425E8E86AE8FFFF
      84FFFFFFF4FFFFFFFFFFFFFFEEFFFFFFDDFFFFFFD0FFFFFFC3FFFFFFACFFFFFF
      8EFFFFFF6CFFE7E78CE7252524250000000000000000000000001A1D1C1E30AD
      6FBD25EE97FF8BF9CBFFCBFBE8FFC5FAE3FFA0F7D3FF71F6BFFF31F3A2FF05F1
      8DFF30B47CBD1A1D1C1E00000000000000000000000000000000070708086161
      93991515EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7676F6FF2020
      F4FF0000F2FF5D5D7072000000000000000000000000000000002D2D2D2EC6A5
      56D6EDBD31FFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE5EFFF0C12FFFEDB7
      05FFCBAF56D62D2D2D2E000000000000000000000000000000003F3F3E3FE6E6
      7FE6FFFF90FFFFFFD3FFFFFFE8FFFFFFDEFFFFFFCFFFFFFFBDFFFFFFA4FFFFFF
      8BFFE6E69EE63E3E3D3E00000000000000000000000000000000000000001011
      11123D6551682DC482C826F19BF527FDA7FF1FFCA4FF18F399F52AC585C83D66
      5568101211120000000000000000000000000000000000000000000000000606
      0707525260614646CCD32D2DF9FF4949FCFF4949FCFF2E2EFCFF0E0EFAFF5454
      BDC145454A4B0000000000000000000000000000000000000000000000001C1C
      1C1D7C776D7DD2B555DAF8C820FFFACE28FFF9CB1CFFF9C80BFFD4B850DA7C79
      6D7D1C1C1C1D0000000000000000000000000000000000000000000000002424
      232491918791E8E89EE8FFFFA1FFFFFFADFFFFFFA9FFFFFFA1FFE8E8A7E89191
      8A91242423240000000000000000000000000000000000000000000000000000
      0000000000000E0F0E0F31433B443F745D743F745D7431443C440E0F0E0F0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001A1A1A1B5D5D74755656C7C73838E3E36161BBBB53535F5F0D0D
      0E0E000000000000000000000000000000000000000000000000000000000000
      0000020101021E1E1E1F64635E659892779A9993779B66645F66201F1F200202
      0102000000000000000000000000000000000000000000000000000000000000
      000004040304262625267B7B777BB0B09EB0B0B09EB07B7B777B262625260404
      030400000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000200000000100010000000000000100000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000F81FEC1FF81FE817E007F007E007F00F
      C003E003C003E0078001C0018001C00380018001800180010000800000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000080018000800180018001C00180018001C003C003C003C003
      E007E007E007E007F81FF80FF00FF00F00000000000000000000000000000000
      000000000000}
  end
end
