inherited FrmManChequeRecebidoSelecionar: TFrmManChequeRecebidoSelecionar
  Caption = 'Selecionar Cheques Recebidos'
  ClientHeight = 520
  ClientWidth = 995
  OnClose = FormClose
  ExplicitWidth = 1001
  ExplicitHeight = 549
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 474
    Width = 995
    ExplicitTop = 474
    ExplicitWidth = 995
    inherited btnFechar: TBitBtn
      Left = 863
      ExplicitLeft = 863
    end
    inherited btnCancelar: TBitBtn
      Left = 734
      ExplicitLeft = 734
    end
    inherited btnConfirmar: TBitBtn
      Left = 862
      ExplicitLeft = 862
    end
  end
  inherited pnlDados: TPanel
    Width = 995
    Height = 474
    ExplicitWidth = 995
    ExplicitHeight = 474
    inherited pgcManutencao: TPageControl
      Width = 991
      Height = 470
      ExplicitWidth = 991
      ExplicitHeight = 470
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Selecionar Cheques Recebidos'
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 983
        ExplicitHeight = 442
        inherited pnlDadosPrincipais: TPanel
          Width = 983
          Height = 442
          ExplicitWidth = 983
          ExplicitHeight = 442
          object cxgrdChequeRecebido: TcxGrid
            Left = 2
            Top = 48
            Width = 979
            Height = 336
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdChequeRecebidoDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              OnCustomDrawCell = cxgrdChequeRecebidoDBTableView1CustomDrawCell
              DataController.DataSource = DMChequeRecebido.dsSEL_CHEQUE_RECEBIDO
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Filter.OnChanged = cxgrdChequeRecebidoDBTableView1DataControllerFilterChanged
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'CHR_ID'
                  Column = cxgrdChequeRecebidoDBTableView1CHR_ID
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'CHR_VALOR_CHEQUE'
                  Column = cxgrdChequeRecebidoDBTableView1CHR_VALOR_CHEQUE
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracDelayed
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              Styles.Selection = cxstylCorSel
              object cxgrdChequeRecebidoDBTableView1CHR_SELECIONADO: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_SELECIONADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taCenter
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnChange = cxgrdChequeRecebidoDBTableView1CHR_SELECIONADOPropertiesChange
                Width = 39
              end
              object cxgrdChequeRecebidoDBTableView1CHR_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = ilCheque
                Properties.Items = <
                  item
                    Description = 'ABERTO'
                    ImageIndex = 0
                    Value = 'AB'
                  end
                  item
                    Description = 'CANCELADO'
                    ImageIndex = 1
                    Value = 'CN'
                  end
                  item
                    Description = 'BAIXADO'
                    ImageIndex = 2
                    Value = 'BX'
                  end>
                Properties.PopupAlignment = taCenter
                Properties.ShowDescriptions = False
                Options.Editing = False
                Width = 50
              end
              object cxgrdChequeRecebidoDBTableView1CHR_SITUACAO: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_SITUACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = ilCheque
                Properties.Items = <
                  item
                    Description = 'RECEBIDO'
                    ImageIndex = 7
                    Value = 'CR'
                  end
                  item
                    Description = 'DEPOSITADO'
                    ImageIndex = 8
                    Value = 'CD'
                  end
                  item
                    Description = 'PASSADO'
                    ImageIndex = 13
                    Value = 'CP'
                  end
                  item
                    Description = 'DEVOLVIDO'
                    ImageIndex = 9
                    Value = 'C1'
                  end
                  item
                    Description = '2'#186' DEVOLU'#199#195'O'
                    ImageIndex = 10
                    Value = 'C2'
                  end
                  item
                    Description = 'INADIPLENTE'
                    ImageIndex = 11
                    Value = 'CI'
                  end
                  item
                    Description = 'CANCELADO'
                    ImageIndex = 12
                    Value = 'CC'
                  end>
                Properties.PopupAlignment = taCenter
                Properties.ShowDescriptions = False
                Options.Editing = False
                Width = 50
              end
              object cxgrdChequeRecebidoDBTableView1CHR_ID: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_ID'
                Options.Editing = False
                Width = 75
              end
              object cxgrdChequeRecebidoDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_NUMERO_CHEQUE'
                Options.Editing = False
                Width = 92
              end
              object cxgrdChequeRecebidoDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_NUMERO_CONTA'
                Options.Editing = False
                Width = 76
              end
              object cxgrdChequeRecebidoDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_NUMERO_AGENCIA'
                Options.Editing = False
                Width = 72
              end
              object cxgrdChequeRecebidoDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_DT_EMISSAO'
                Options.Editing = False
              end
              object cxgrdChequeRecebidoDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_DT_VENCIMENTO'
                Options.Editing = False
                Width = 72
              end
              object cxgrdChequeRecebidoDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_VALOR_CHEQUE'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 105
              end
              object cxgrdChequeRecebidoDBTableView1CHR_BANCO: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_BANCO'
                Options.Editing = False
                Width = 49
              end
              object cxgrdChequeRecebidoDBTableView1BCO_NOME_BANCO: TcxGridDBColumn
                DataBinding.FieldName = 'BCO_NOME_BANCO'
                Options.Editing = False
                Width = 219
              end
              object cxgrdChequeRecebidoDBTableView1CHR_CLIENTE: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_CLIENTE'
                Options.Editing = False
                Width = 66
              end
              object cxgrdChequeRecebidoDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                Options.Editing = False
                Width = 250
              end
            end
            object cxgrdChequeRecebidoLevel1: TcxGridLevel
              GridView = cxgrdChequeRecebidoDBTableView1
            end
          end
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 979
            Height = 46
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 0
            object Label6: TLabel
              Left = 602
              Top = 3
              Width = 89
              Height = 13
              Caption = 'Data Vencto Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 729
              Top = 3
              Width = 84
              Height = 13
              Caption = 'Data Vencto Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 92
              Top = 3
              Width = 33
              Height = 13
              Caption = 'Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label18: TLabel
              Left = 198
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
            object lbl1: TLabel
              Left = 485
              Top = 3
              Width = 77
              Height = 13
              Caption = 'N'#250'mero Cheque'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnFiltrar: TBitBtn
              AlignWithMargins = True
              Left = 857
              Top = 5
              Width = 117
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
              TabOrder = 6
              OnClick = btnFiltrarClick
            end
            object edtVenctoInicial: TJvDateEdit
              Left = 602
              Top = 18
              Width = 121
              Height = 21
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 4
              OnExit = edtVenctoInicialExit
            end
            object edtVenctoFinal: TJvDateEdit
              Left = 729
              Top = 18
              Width = 121
              Height = 21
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
            object edtRazaoSocial: TcxTextEdit
              Left = 199
              Top = 18
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 279
            end
            object edtCodigoCliente: TJvComboEdit
              Left = 92
              Top = 18
              Width = 101
              Height = 21
              Alignment = taCenter
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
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
              ParentFont = False
              TabOrder = 1
              Text = ''
              OnButtonClick = edtCodigoClienteButtonClick
              OnExit = edtCodigoClienteExit
              OnKeyDown = edtCodigoClienteKeyDown
            end
            object edtNumeroCheque: TcxTextEdit
              Left = 485
              Top = 18
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 111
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
          end
          object pnlRodape: TPanel
            Left = 2
            Top = 384
            Width = 979
            Height = 56
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 2
            object grpSelecionados: TGroupBox
              Left = 2
              Top = 2
              Width = 975
              Height = 52
              Align = alClient
              Caption = 'TOTAL SELECIONADOS - Qtd: 0 Vlr: 0,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clGreen
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object Label13: TLabel
                Left = 739
                Top = 10
                Width = 72
                Height = 13
                Caption = 'Qtde Cheque'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label15: TLabel
                Left = 852
                Top = 10
                Width = 80
                Height = 13
                Caption = 'Total Cheques'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblQtCheque: TLabel
                Left = 739
                Top = 29
                Width = 107
                Height = 16
                Alignment = taRightJustify
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
              object lblTotalCheques: TLabel
                Left = 852
                Top = 29
                Width = 107
                Height = 16
                Alignment = taRightJustify
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
              object lblTotalPagar: TLabel
                Left = 513
                Top = 29
                Width = 107
                Height = 16
                Alignment = taRightJustify
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
              object lblPagar: TLabel
                Left = 513
                Top = 11
                Width = 75
                Height = 13
                Caption = 'Total '#224' Pagar'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblValorFaltante: TLabel
                Left = 626
                Top = 29
                Width = 107
                Height = 16
                Alignment = taRightJustify
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
              object lblFaltante: TLabel
                Left = 626
                Top = 12
                Width = 79
                Height = 13
                Caption = 'Valor Faltante'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 360
    Top = 296
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 168
    Top = 296
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 264
    Top = 296
    PixelsPerInch = 96
  end
  object ilCheque: TImageList
    ColorDepth = cd32Bit
    Left = 464
    Top = 288
    Bitmap = {
      494C01010E001800780010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000004000000001002000000000000040
      000000000000000000000000000000000000383838FF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF383838FF9E0707FF990000FF990000FF9900
      00FF990000FF990000FF990000FF990000FF990000FF990000FF990000FF9900
      00FF990000FF990000FF990000FF9E0707FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFDFD
      FEFF9B9CF1FFFFFFFFFFFFFFFEFFFEFEFEFFFEFEFEFFFFFFFEFFFFFFFFFF9B9C
      F2FFFDFDFEFFFFFFFEFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFAFAFEFFC0C0
      F9FF2E2FEDFFD8D9F8FFFFFFFFFFFEFEFEFFFEFEFEFFFFFFFFFFD8D9F9FF2E2F
      EEFFC0C0F8FFFAFAFEFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFF9D9EF1FF2829
      ECFF0000EEFF0000ECFF2728ECFFDFE0F9FFDFE0F9FF2728ECFF0000ECFF0000
      EEFF2828EDFF9D9EF2FFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFBF5A
      5AFF990000FF990000FF990000FFCC7A7AFFFFFFFFFFCC7A7AFF990000FFE5BF
      BFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFDCDC
      F8FF0000ECFF0000EFFF0000ECFF3030ECFF3030ECFF0000ECFF0000EFFF0000
      ECFFDCDCF9FFFFFFFFFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFDFAFAFFF9900
      00FFF9EFEFFFE5BFBFFFAC2A2AFF990000FFE5BFBFFFCC7A7AFF990000FFE5BF
      BFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFF2C2CECFF0000EDFF0000EFFF0000ECFF0000ECFF0000EFFF0000EDFF2C2C
      ECFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFCC7A7AFF9900
      00FFFFFFFFFFFFFFFFFFF9EFEFFFE5BFBFFFFFFFFFFFCC7A7AFF990000FFE5BF
      BFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFEFEFEFFFFFF
      FFFFDDDDF8FF3333EAFF0000EDFF0000EEFF0000EEFF0000EDFF3333EBFFDDDD
      F8FFFFFFFEFFFEFEFEFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFCC7A7AFF9900
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCC7A7AFF990000FFAC2A
      2AFFD28F8FFFF9EFEFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFEFEFEFFFFFF
      FFFFDDDDF8FF3333EBFF0000ECFF0000EEFF0000EEFF0000EDFF3333EBFFDDDD
      F8FFFFFFFEFFFEFEFEFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFE5BFBFFF9900
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCC7A7AFF990000FFAC2A
      2AFF990000FFAC2A2AFFF9EFEFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFF2C2CECFF0000EDFF0000EEFF0000ECFF0000ECFF0000EEFF0000EDFF2C2C
      ECFFFFFFFFFFFFFFFEFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFA51A
      1AFFECCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCC7A7AFF990000FFDFAF
      AFFFBF5A5AFF990000FFD28F8FFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFDDDD
      F9FF0000EBFF0000EFFF0000ECFF3030ECFF3030ECFF0000EDFF0000EFFF0000
      EBFFDCDCF9FFFFFFFFFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFDFAF
      AFFFAC2A2AFFF9EFEFFFF9EFEFFFCC7A7AFFECCFCFFFCC7A7AFF990000FFCC7A
      7AFFDFAFAFFF990000FFCC7A7AFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFF9D9EF1FF2A29
      EDFF0000EEFF0000ECFF2827ECFFDFDFF8FFDFDFF8FF2827ECFF0000ECFF0000
      EEFF2828EDFF9D9EF2FFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFF990000FFA51A1AFFB94A4AFF990000FFCC7A7AFFCC7A7AFF990000FFB23A
      3AFF990000FF990000FFECCFCFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFAFAFEFFC0C0
      F8FF2E2EEEFFD8D8F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD8D8F9FF2E2E
      EEFFC0C0F8FFFAFAFEFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFE5BFBFFFF9EFEFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFEFFFDFD
      FEFF9A9BF0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9A9B
      F1FFFDFDFEFFFFFFFFFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000383838FF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF383838FF9E0707FF990000FF990000FF9900
      00FF990000FF990000FF990000FF990000FF990000FF990000FF990000FF9900
      00FF990000FF990000FF990000FF9E0707FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FD0606FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0606FF0606FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0606FDFF3606CCFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF3606CCFF060606FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF060606FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFDCE
      CEFFFD3939FFFD7979FFFFFFFFFFFFFFFFFFFDDEDEFFFD7979FFFD7979FFFD79
      79FFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFF3939FDFF4949FDFFCECEFDFFFFFFFFFFFFFFFFFF7979FDFF7979FDFF7979
      FDFF7979FDFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFF5E39FDFF6C49FDFFD7CEFDFFFFFFFFFFE4DEFDFF9879FDFF9879FDFF9879
      FDFF9879FDFFCBBEFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF8E8E8EFF393939FF494949FFCECECEFFFFFFFFFFFFFFFFFF9E9E9EFF7979
      79FFBEBEBEFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFD09
      09FFFD4949FFFF0000FFFD7979FFFFFFFFFFFDBEBEFFFF0000FFFD1919FFFD29
      29FFFD2929FFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF7979
      FDFF4949FDFF0909FDFF0909FDFFFFFFFFFFFFFFFFFF7979FDFF5959FDFF0000
      FFFF7979FDFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF9879
      FDFF6C49FDFF3809FDFF3809FDFFFFFFFFFFE4DEFDFF2E00FFFF4519FDFF5E39
      FDFF5E39FDFFB09EFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF000000FF494949FF090909FF090909FFFFFFFFFFFFFFFFFF9E9E9EFF0000
      00FFBEBEBEFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD8E8EFFFF00
      00FFFFFFFFFFFD1919FFFD1919FFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFF0000FFFD5959FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF0909
      FDFFFFFFFFFF9E9EFDFF0000FFFF9E9EFDFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF3809
      FDFFFFFFFFFFB09EFDFF2E00FFFFB09EFDFFFFFFFFFF4519FDFF4519FDFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF191919FFFFFFFFFF9E9E9EFF000000FF9E9E9EFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD4949FFFF00
      00FFFFFFFFFFFDCECEFFFDCECEFFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFD1919FFFD1919FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFCECEFDFF0000
      FFFFFFFFFFFFFFFFFFFFBEBEFDFFFFFFFFFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFD7CEFDFF2E00
      FFFFFFFFFFFFFFFFFFFFCBBEFDFFFFFFFFFFFFFFFFFFD7CEFDFF2E00FFFF4519
      FDFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFCECE
      CEFF696969FFFFFFFFFFFFFFFFFFBEBEBEFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD3939FFFF00
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFD3939FFFF0000FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFCBBEFDFF2E00
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD7CEFDFF3809
      FDFFB09EFDFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFBEBE
      BEFF797979FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD3939FFFF00
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFD3939FFFF0000FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFCBBEFDFF2E00
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4DE
      FDFF2E00FFFFE4DEFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFBEBE
      BEFF797979FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD7979FFFF00
      00FFFFFFFFFFFD9E9EFFFD7979FFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFF0000FFFD3939FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF0000
      FFFFFFFFFFFFDEDEFDFF7979FDFFBEBEFDFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF2E00
      FFFFFFFFFFFFE4DEFDFF9879FDFFCBBEFDFFFFFFFFFFB09EFDFFE4DEFDFFFFFF
      FFFF2E00FFFF9879FDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF494949FFFFFFFFFFDEDEDEFF797979FFBEBEBEFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFDCECEFFFF00
      00FFFDCECEFFFF0000FFFD4949FFFFFFFFFFFDBEBEFFFF0000FFFD5959FFFD9E
      9EFFFF0000FFFDAEAEFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF4949
      FDFFCECEFDFF4949FDFF0000FFFFCECEFDFFFFFFFFFFBEBEFDFF8E8EFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF6C49
      FDFFD7CEFDFF6C49FDFF2E00FFFFD7CEFDFFD7CEFDFF2E00FFFF7859FDFFFFFF
      FFFF2E00FFFFB09EFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF000000FFCECECEFF494949FF000000FFCECECEFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFDBEBEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFBEBEFDFFDEDEFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFCBBEFDFFE4DEFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCBBE
      FDFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFBEBEBEFFDEDEDEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0606FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0606FF0606FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0606FDFF3606CCFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF3606CCFF060606FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF060606FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF066606FF006000FF006000FF0060
      00FF006000FF006000FF006000FF006000FF006000FF006000FF006000FF0060
      00FF006000FF006000FF006000FF066606FFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFB9B9B9FF9C9C9CFFE0A769FFD78A
      39FFD78A39FFD78A39FFE7BA8EFFFFFFFFFFFFFFFFFFE0A769FFD78A39FFD78A
      39FFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFFFFF
      FFFF5959FDFFFFFFFFFFFFFFFFFF3939FDFF3939FDFFCECEFDFF7979FDFF3939
      FDFFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFBED8
      E3FF398AB0FF4993B7FF9EC3D7FFFFFFFFFFFFFFFFFF9EC3D7FF398AB0FF69A7
      C3FF398AB0FF398AB0FF658A9AFFB9B9B9FF006000FFFFFFFFFFFFFFFFFFCEE0
      CEFF398A39FF79B179FFFFFFFFFFFFFFFFFFFFFFFFFF79B179FF9EC39EFFFFFF
      FFFFAECDAEFF79B179FFDEEBDEFF006000FF8D8D8DFFBDBDBDFFD78A39FFCC61
      00FFCC6100FFCC6100FFCC6100FFD38029FFFFFFFFFFD78A39FFCC6100FFCC61
      00FFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFFFFFFFFFFFFFF
      FFFF0000FFFF3939FDFFFFFFFFFF0000FFFF0000FFFFAEAEFDFF0909FDFF0000
      FFFFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFF9EC3D7FF0061
      99FF006199FF006199FF006199FF599DBDFFFFFFFFFF79B1CAFF006199FF398A
      B0FF006199FF006199FFA5B1B7FF8D8D8DFF006000FFFFFFFFFFFFFFFFFF0968
      09FF499349FF006100FF79B179FFFFFFFFFFFFFFFFFF006100FF398A39FFFFFF
      FFFF096809FF197219FFFFFFFFFF006000FF464646FFFFFFFFFFD78A39FFCC61
      00FFD78A39FFCC6100FFCC6100FFCC6100FFE7BA8EFFD78A39FFCC6100FFCC61
      00FFF0D8BEFFFFFFFFFFFFFFFFFF464646FF464646FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF4949FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF464646FF464646FFFFFFFFFF09689DFF0061
      99FF69A7C3FF2980AAFF006199FF006199FFCEE0EAFF79B1CAFF006199FF398A
      B0FF006199FF4993B7FFFFFFFFFF464646FF006000FFFFFFFFFF8EBA8EFF0061
      00FFFFFFFFFF197219FF197219FFFFFFFFFFFFFFFFFF006100FF398A39FFFFFF
      FFFF006100FF9EC39EFFFFFFFFFF006000FF414141FFFFFFFFFFD78A39FFCC61
      00FFFFFFFFFFF0D8BEFFCC6100FFCC6100FFD78A39FFD78A39FFCC6100FFCC61
      00FFCC6100FFD38029FFFFFFFFFF414141FF414141FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF3939FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF414141FF414141FFBED8E3FF006199FF0061
      99FFFFFFFFFFFFFFFFFF006199FF006199FF79B1CAFF79B1CAFF006199FF398A
      B0FF006199FF599DBDFFFFFFFFFF414141FF006000FFFFFFFFFF499349FF0061
      00FFFFFFFFFFCEE0CEFFCEE0CEFFFFFFFFFFFFFFFFFF006100FF398A39FFDEEB
      DEFF298029FFFFFFFFFFFFFFFFFF006000FF414141FFFFFFFFFFD78A39FFCC61
      00FFFFFFFFFFFFFFFFFFCC6100FFCC6100FFD78A39FFD78A39FFCC6100FFCC61
      00FFCC6100FFCC6100FFE7BA8EFF414141FF414141FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF5959FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF414141FF414141FFBED8E3FF006199FF0061
      99FFFFFFFFFFFFFFFFFF398AB0FF79B1CAFFBED8E3FF79B1CAFF006199FF398A
      B0FF006199FF006199FFCEE0EAFF414141FF006000FFFFFFFFFF398A39FF0061
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF006100FF096809FF1972
      19FF599D59FFFFFFFFFFFFFFFFFF006000FF464646FFFFFFFFFFD78A39FFCC61
      00FFF0D8BEFFDA9349FFCC6100FFCC6100FFDD9D59FFD78A39FFCC6100FFCC61
      00FFCC6100FFCC6100FFE3B179FF464646FF464646FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF5959FDFF0909FDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF464646FF464646FFFFFFFFFF09689DFF0061
      99FF69A7C3FF2980AAFF006199FF006199FFBED8E3FF79B1CAFF006199FF1972
      A3FF006199FF006199FFBED8E3FF464646FF006000FFFFFFFFFF398A39FF0061
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF006100FF298029FFBED8
      BEFF006100FF499349FFFFFFFFFF006000FF8D8D8DFFBDBDBDFFD78A39FFCC61
      00FFCC6100FFCC6100FFCC6100FFCD6809FFF7EBDEFFE3B179FFCC6100FFCC61
      00FFCC6100FFCC6100FFBFA78DFF8D8D8DFF8D8D8DFFBDBDBDFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFF9EC3D7FF0061
      99FF006199FF006199FF006199FF599DBDFFFFFFFFFF79B1CAFF006199FF0061
      99FF006199FF09689DFFB1B7BAFF8D8D8DFF006000FFFFFFFFFF79B179FF0061
      00FFFFFFFFFF9EC39EFF79B179FFFFFFFFFFFFFFFFFF006100FF398A39FFFFFF
      FFFF398A39FF006100FFFFFFFFFF006000FFB9B9B9FF9C9C9CFFD78A39FFCC61
      00FFCC6100FFCD6809FFDA9349FFF3E0CEFFFFFFFFFFFFFFFFFFE3B179FFCD68
      09FFD07219FFEAC39EFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFFFFF
      FFFF3939FDFF3939FDFFFFFFFFFF3939FDFF3939FDFF3939FDFF3939FDFF8E8E
      FDFFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFCEE0
      EAFF398AB0FF4993B7FF9EC3D7FFFFFFFFFFFFFFFFFF9EC3D7FF398AB0FF398A
      B0FF599DBDFFCEE0EAFF9C9C9CFFB9B9B9FF006000FFFFFFFFFFCEE0CEFF0061
      00FFCEE0CEFF006100FF499349FFFFFFFFFFFFFFFFFF006100FF298029FFBED8
      BEFF006100FF398A39FFFFFFFFFF006000FFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFBED8BEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF066606FF006000FF006000FF0060
      00FF006000FF006000FF006000FF006000FF006000FF006000FF006000FF0060
      00FF006000FF006000FF006000FF066606FF0000000000000000000000000000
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
      000017171718616164687A7A94AB6969A5D06363AADB7878A8CD8181909F5151
      5254070707080000000000000000000000000000000000000000000000000606
      0607535252568C7C77A9915B4DDD924D3CED9A594AED9F7468DD90827FA95352
      5256060606070000000000000000000000000000000000000000000000000000
      0000323232337777747BA4A487B4B2B27BCCB3B380CCA6A68CB47878747B3232
      323300000000000000000000000000000000000000000000000005050506495A
      4A81246727FC216924FF307232FF468449FF5E935FFF72A374FF6EA070FF4883
      4BFD485A49820505050600000000000000000000000000000000000000002727
      272878789EB902029BFF01019FFF1919A8FF3636B3FF4F4FBDFF5454BFFF3535
      B0FF7C7C909E11111112000000000000000000000000000000000D0D0D0E887A
      779B771400FF791400FF85240CFF933C28FFA15440FFAD6A5AFFAE6756FF943F
      2BFF887B789B0D0D0D0E00000000000000000000000000000000000000006565
      6366BABA2FF1BCBC00FFC0C00AFFC7C723FFCECE3DFFD4D452FFD2D24BFFC2C2
      4AF16565636600000000000000000000000000000000010101024A614A922268
      25FF216824FF206624FF2F7030FF428043FF538C56FF629764FF6B9D6DFF6397
      64FF3B7A3EFF48604A92010101020000000000000000000000001E1E1E1F5D5D
      A6D6000099FF000098FF04049DFF1A1AA6FF2E2EAEFF3E3EB4FF4747B6FF3F3F
      B5FF1E1EA8FF79799DB70A0A0A0B0000000000000000060606078F7C77A97816
      00FF781600FF771400FF811F08FF8D331EFF984631FF9D523EFFA25746FFA155
      43FF8D3319FF8F7C78A90606060700000000000000000000000080807A84BABA
      00FFBBBB00FFBABA00FFC0C009FFC7C720FFCCCC33FFD2D244FFD5D54DFFD3D3
      40FFCACA16FF81817A84000000000000000000000000373D374B226623FF2166
      23FF236725FF206522FF266927FF3A7439FF478248FF4F864EFF4D854DFF4D85
      4DFF427B42FF296B2AFF373C374B0000000000000000040404057C7C96A80000
      98FF000098FF000099FF00009AFF0A0A9FFF1E1EA6FF2626A9FF2828A9FF2828
      AAFF1919A5FF05059DFF69696E7300000000000000005D5B5A60781500FF7714
      00FF771500FF771300FF791600FF83260FFF8D3420FF903A27FF8F3A26FF9039
      26FF8A2F1AFF7A1801FF5D5B5A6000000000000000004C4C4C4DBFBF00FFC2C2
      00FFC3C300FFC5C500FFC8C800FFCECE12FFD3D323FFD5D52BFFD7D72AFFD8D8
      29FFD7D71CFFD2D201FF4C4C4C4D0000000005050506456845B8266A28FF256A
      28FF216723FF236826FF1F6723FF236B28FF2F7333FF34773AFF397A3DFF377A
      3CFF2B7332FF216D2AFF456B48B805050506000000003F3F3F400A0A9FFD0000
      99FF00009AFF00009AFF00009AFF00009AFF06069FFF0C0CA2FF0E0EA3FF0D0D
      A4FF0404A1FF00009CFF4646A9E41E1E1E1F1010101194695ECF801D04FF7A1B
      02FF771400FF791800FF781600FF7A1800FF832207FF87280CFF872B10FF8729
      0DFF831F02FF801C00FF986D5ECF1010101108080809B8B879CACCCC00FFCFCF
      00FFCFCF00FFD1D100FFD2D200FFD5D500FFD9D90DFFDBDB13FFDCDC12FFDEDE
      11FFDDDD05FFDDDD00FFBEBE79CA080808092F34303D287335F3338242FF3181
      3FFF1B732BFF1D752DFF1C7730FF217B34FF257D39FF25803BFF207C35FF1E7C
      35FF1C7C35FF1B7C35FF267E3CF32F35313D080808097B7B909D0808A6FF2323
      B0FF0606A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF74747F8556555559852603FE943B18FF8F34
      10FF852200FF882700FF882600FF8B2700FF8A2900FF8B2C00FF8C2B00FF8C2D
      00FF8E2D00FF8F3000FF8F3400FE5755555958585759D4D402FEDCDC17FFDCDC
      0BFFDADA00FFDCDC00FFDDDD00FFDFDF00FFE0E000FFE1E100FFE3E300FFE5E5
      00FFE6E600FFE8E800FFE8E800FE585857594359497320883EFF459D5FFF3A98
      56FF118333FF16883AFF349854FF46A263FF46A265FF45A364FF339954FF198D
      40FF148D3FFF188F41FF189042FF445C4C73181818195959B0DB2121B8FF5858
      CBFF1111B4FF0000A9FF0707B2FF1C1CBAFF1F1FBBFF1F1FBBFF1010B8FF0000
      B1FF0000B2FF0000B4FF0000B3FF6B6BB2D1887E7797973B05FFA75928FFA14E
      17FF933300FF953600FF9F480DFFA7571EFFA75920FFA8591EFFA14C0DFF993F
      00FF9C4100FF9D4400FF9D4500FF8A8077979F9F87A4E2E204FFE8E832FFE8E8
      1DFFE4E400FFE7E700FFE9E906FFECEC16FFEEEE15FFEFEF14FFEFEF04FFEFEF
      00FFF1F100FFF4F400FFF4F400FFA2A287A444614F7A1D9649FF229B50FF1195
      44FF219B50FF31A45DFF4CB173FF6BBF8DFF71C293FF6CC190FF53B67AFF2BA7
      5BFF119B49FF139E4BFF15A04FFF4464527A1C1C1C1D3C3CB9EC1B1BC0FF1E1E
      C1FF0101B7FF0D0DBCFF2222C4FF4545CFFF5050D1FF5050D2FF3B3BCDFF1010
      C3FF0000BBFF0000BDFF0000BEFF4D4DBDE6928478A2A34E03FFA6520AFFA348
      00FFA75106FFAA590EFFB7702DFFC28A4BFFC48E51FFC58C4DFFBC7835FFAF5E
      0CFFA85100FFAB5600FFAC5700FF948678A2B3B384B9ECEC05FFEFEF15FFEFEF
      00FFF0F003FFF4F406FFF7F728FFF9F945FFFAFA48FFFBFB45FFFBFB2EFFFBFB
      08FFFBFB00FFFEFE00FFFEFE00FFB8B886B938463E4F15A153FA09A04AFF37B4
      6DFF8DD4AEFF86D2A8FF6CCA97FF8AD5ACFF9EDCBBFF8ED7B0FF64CA93FF38BB
      73FF1AB05FFF13B05CFF15B05DFA38473F4F131313146F6FB4CB0000BDFF0303
      BDFF6161DCFF9494E7FF5959DBFF6565DEFF8383E3FF7979E3FF5353DCFF2424
      D0FF0101C7FF0000C7FF0000C9FF7C7CAEBD6C696670AE5A00FFAC5700FFBC74
      23FFD3A667FFD2A262FFCE9C55FFD7AE72FFDDB886FFD9B177FFCF9A50FFC181
      22FFB96B03FFB96B03FFBA6B00FF6C6A66708C8C808EF7F700FFF8F800FFFAFA
      23FFFEFE70FFFEFE5CFFFFFF4DFFFFFF6FFFFFFF82FFFFFF74FFFFFF54FFFFFF
      2DFFFFFF13FFFFFF15FFFFFF19FF8E8E818E12131214289F62D138C37BFFA3E4
      C2FFAEE9CCFFC2F0D9FFC6F1DBFFC1EED9FFC6F2DBFFA9E9C9FF7ADCADFF54D4
      96FF30CC80FF13C46DFF2CAA6ED112131314020203036E6E787B0202CCFF7777
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7474E7FF4C4C
      E0FF2323D9FF0000D2FF0000D4FF58585B5C22222223B8843CE6C88B26FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB46AFFD49F
      40FFCD8D1DFFC78304FFBF913CE62222222335353435F6F621F6FFFF31FFFFFF
      9DFFFFFFB4FFFFFFC4FFFFFFBAFFFFFFB6FFFFFFC2FFFFFFABFFFFFF84FFFFFF
      60FFFFFF46FFFFFF37FFF6F64EF635353435000000003E63506E20D180FFAAED
      CFFFDFF6EBFFDAF8EAFFE4FCF1FFE0FAEFFFCDF5E3FFB5F3D5FF8EEBBFFF61E1
      A7FF28D788FF06D476FF3F65546E0000000000000000242424253333CFED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7777
      EEFF3737E4FF0000DEFF6E6EB9C50808090900000000827C7287D3971DFFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C678FFE0B3
      51FFD89C1CFFD49200FF837E72870000000000000000A1A189A1FFFF4EFFFFFF
      C9FFFFFFD7FFFFFFE0FFFFFFEBFFFFFFE6FFFFFFDEFFFFFFCAFFFFFFA8FFFFFF
      8AFFFFFF62FFFFFF50FFA1A18FA100000000000000000D0D0D0E2BAB6CC72CE0
      90FFD7F9EAFFFFFFFFFFFEFCFDFFDBF8EBFFBFF5DDFFAAF3D1FF80EDBDFF3DE5
      9DFF06E284FF2BB578C70D0D0D0E000000000000000000000000686872740F0F
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7171
      F1FF1515E9FF0000E8FF4444454600000000000000001919191AC29D52D9E3B0
      35FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC76BFFE6B5
      38FFE1A602FFC8A852D91919191A000000000000000025252425E8E86AE8FFFF
      84FFFFFFF4FFFFFFFFFFFFFFEEFFFFFFDDFFFFFFD0FFFFFFC3FFFFFFACFFFFFF
      8EFFFFFF6CFFE7E78CE7252524250000000000000000000000001A1D1C1E30AD
      6FBD25EE97FF8BF9CBFFCBFBE8FFC5FAE3FFA0F7D3FF71F6BFFF31F3A2FF05F1
      8DFF30B47CBD1A1D1C1E00000000000000000000000000000000070708087777
      95991414EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7575F6FF1F1F
      F4FF0000F2FF68687172000000000000000000000000000000002D2D2D2EC6A5
      56D6EDBD31FFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE5EFFF0C12FFFEDB7
      05FFCBAF56D62D2D2D2E000000000000000000000000000000003F3F3E3FE6E6
      7FE6FFFF90FFFFFFD3FFFFFFE8FFFFFFDEFFFFFFCFFFFFFFBDFFFFFFA4FFFFFF
      8BFFE6E69EE63E3E3D3E00000000000000000000000000000000000000001011
      11123D6551682DC482C826F19BF527FDA7FF1FFCA4FF18F399F52AC585C83D66
      5568101211120000000000000000000000000000000000000000000000000606
      07075B5B60615D5DCDD32C2CF9FF4848FCFF4848FCFF2D2DFCFF0D0DFAFF6E6E
      BDC149494A4B0000000000000000000000000000000000000000000000001C1C
      1C1D7C776D7DD2B555DAF8C820FFFACE28FFF9CB1CFFF9C80BFFD4B850DA7C79
      6D7D1C1C1C1D0000000000000000000000000000000000000000000000002424
      232491918791E8E89EE8FFFFA1FFFFFFADFFFFFFA9FFFFFFA1FFE8E8A7E89191
      8A91242423240000000000000000000000000000000000000000000000000000
      0000000000000E0F0E0F31433B443F745D743F745D7431443C440E0F0E0F0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001A1A1A1B6A6A74756F6FC7C74A4AE3E37979BBBB5A5A5F5F0D0D
      0E0E000000000000000000000000000000000000000000000000000000000000
      0000020101021E1E1E1F64635E659892779A9993779B66645F66201F1F200202
      0102000000000000000000000000000000000000000000000000000000000000
      000004040304262625267B7B777BB0B09EB0B0B09EB07B7B777B262625260404
      030400000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000400000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
end
