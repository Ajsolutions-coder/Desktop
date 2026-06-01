inherited FrmManPedidoVendaImportarCompra: TFrmManPedidoVendaImportarCompra
  Caption = 'Manuten'#231#227'o de Pedido de Venda - Importar Compra outra Empresa'
  ClientHeight = 537
  ClientWidth = 1111
  OnClose = FormClose
  ExplicitWidth = 1127
  ExplicitHeight = 576
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 477
    Width = 1111
    ExplicitTop = 491
    ExplicitWidth = 1111
    inherited btnCancelar: TcxButton
      Left = 850
      LookAndFeel.SkinName = ''
      ExplicitLeft = 850
    end
    inherited btnConfirmar: TcxButton
      Left = 978
      LookAndFeel.SkinName = ''
      ExplicitLeft = 978
    end
    inherited btnFechar: TcxButton
      Left = 979
      LookAndFeel.SkinName = ''
      ExplicitLeft = 979
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
      TabOrder = 4
    end
    object btnAbrirProdutos: TBitBtn
      Left = 722
      Top = 8
      Width = 122
      Height = 30
      Anchors = [akLeft, akBottom]
      Caption = 'Produtos [F2]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        F6060000424DF606000000000000360000002800000018000000180000000100
        180000000000C0060000F30E0000F30E00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FF0094C300669000669000669000669000669000
        6690006690006690006690006690006690006690006690006690006690FF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0094C31FA2DC6DC6EF67C4
        ED61C1EC5BBEEC55BCEB4EB9E947B6E840B3E639B0E533AEE433AEE433AEE400
        8DBB00628B00658FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0094C3
        7ACCF174C9F06DC6EF67C4ED61C1EC5BBEEC55BCEB4EB9E947B6E840B3E63DB2
        E636AFE433AEE430A9DE005C84006993006690FF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FF0094C381CFF37ACCF174C9F06DC6EF67C4ED61C1EC5BBEEC58BDEB
        51BAEA4AB7E844B5E73DB2E636AFE433AEE400618900608900739F006690FF00
        FFFF00FFFF00FFFF00FFFF00FF0094C387D1F481CFF37ACCF174C9F071C8EF6A
        C5EE64C2ED5EC0EC58BDEB51BAEA4AB7E844B5E73DB2E636AFE400658E005E87
        00709B007CA8006690FF00FFFF00FFFF00FFFF00FF0094C38AD2F48AD2F484D0
        F37DCDF277CAF171C8EF6AC5EE64C2ED5EC0EC58BDEB51BAEA4AB7E844B5E73D
        B2E60066900067900068910080AD0084B1006690FF00FFFF00FFFF00FF0094C3
        8AD2F48AD2F48AD2F484D0F37DCDF277CAF171C8EF6AC5EE64C2ED5EC0EC58BD
        EB51BAEA4AB7E844B5E70066900076A1006089007EAA0086B5006690006690FF
        00FFFF00FF0094C38AD2F48AD2F48AD2F48AD2F484D0F37DCDF277CAF171C8EF
        6AC5EE64C2ED5EC0EC58BDEB51BAEA4AB7E8006690007FAC00689100729D0066
        90008FBF006690FF00FFFF00FF0094C38AD2F48AD2F48AD2F48AD2F48AD2F484
        D0F37DCDF277CAF171C8EF6AC5EE64C2ED5EC0EC58BDEB51BAEA0066900084B1
        007BA8005F87008DBD0093C3006690FF00FFFF00FF0094C38AD2F48AD2F48AD2
        F48AD2F48AD2F48AD2F484D0F37DCDF277CAF171C8EF6AC5EE64C2ED5EC0EC58
        BDEB0066900086B5008AB90066900093C30096C7006690FF00FFFF00FF0094C3
        8AD2F48AD2F48AD2F48AD2F48AD2F48AD2F48AD2F484D0F37DCDF277CAF171C8
        EF6AC5EE64C2ED5EC0EC006690008AB9008FBF0066900096C70098C8006690FF
        00FFFF00FF0094C38AD2F48AD2F48AD2F48AD2F48AD2F48AD2F48AD2F48AD2F4
        84D0F37DCDF277CAF174C9F06DC6EF67C4ED006690008FBF0093C30066900098
        C80098C8006690FF00FFFF00FF0094C31FA2DC8AD2F48AD2F48AD2F48AD2F48A
        D2F48AD2F48AD2F48AD2F487D1F481CFF37ACCF174C9F01FA2DC0066900093C3
        0096C70066900098C80098C8006690FF00FFFF00FF0094C30094C30094C30094
        C30094C30094C30094C30094C30094C30094C30094C30094C30094C30094C300
        94C30066900096C70098C80066900098C80098C8006690FF00FFFF00FF0094C3
        8AD2F433AEE433AEE433AEE433AEE433AEE433AEE433AEE433AEE433AEE433AE
        E458BDEB51BAEA4AB7E844B5E70066900098C80066900098C80098C8006690FF
        00FFFF00FFFF00FF0094C38AD2F4FFFFFFFFFFFFE4AE88E4AE88E4AE88E4AE88
        E4AE88FFFFFFFFFFFF0080AE58BDEB51BAEA4AB7E844B5E70066900066900098
        C80098C8006690FF00FFFF00FFFF00FFFF00FF0094C38AD2F4FFFFFFFFFFFFE4
        AE88E4AE88E4AE88E4AE88E4AE88FFFFFFFFFFFF0080AE58BDEB51BAEA4AB7E8
        44B5E70066900098C80098C8006690FF00FFFF00FFFF00FFFF00FFFF00FF0094
        C38AD2F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF33
        AEE430C86000900000900044B5E70066900098C8006690FF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FF0094C38AD2F433AEE433AEE433AEE433AEE433AEE433AE
        E433AEE433AEE433AEE45EC0EC60F89030C86000900044B5E7006690006690FF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0094C333AEE48AD2F48AD2F4
        8AD2F484D0F37DCDF277CAF171C8EF6AC5EE64C2ED5EC0EC58BDEB51BAEA4AB7
        E833AEE4006690FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00
        94C3006690006690006690006690006690006690006690006690006690006690
        006690006690006690006690006690FF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      ParentFont = False
      TabOrder = 3
      OnClick = btnAbrirProdutosClick
    end
  end
  inherited pnlDados: TPanel
    Width = 1111
    Height = 477
    ExplicitWidth = 1111
    ExplicitHeight = 491
    inherited pgcManutencao: TPageControl
      Width = 1107
      Height = 473
      ExplicitWidth = 1107
      ExplicitHeight = 487
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1099
        ExplicitHeight = 445
        inherited pnlDadosPrincipais: TPanel
          Width = 1099
          Height = 459
          ExplicitWidth = 1099
          ExplicitHeight = 459
          object grpProdutos: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 76
            Width = 1089
            Height = 378
            Align = alClient
            BiDiMode = bdLeftToRight
            Caption = '| Itens Pedido Compra  |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBiDiMode = False
            ParentFont = False
            TabOrder = 1
            object pnlTituloItens: TPanel
              Tag = 50
              Left = 5
              Top = 15
              Width = 1079
              Height = 33
              Align = alTop
              Alignment = taLeftJustify
              BevelInner = bvLowered
              Caption = '  Visualizando:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object dbedtITEM_PROD_ID: TcxDBTextEdit
                Left = 129
                Top = 7
                DataBinding.DataField = 'ITEM_PROD_ID'
                DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_COMPRA_ITENS
                Enabled = False
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 111
              end
              object dbedtITEM_PROD_DESCRICAO: TcxDBTextEdit
                Left = 246
                Top = 7
                DataBinding.DataField = 'ITEM_PROD_DESCRICAO'
                DataBinding.DataSource = DMPedidoVenda.dsPEDIDO_COMPRA_ITENS
                Enabled = False
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 819
              end
            end
            object cxgrdItensPedido: TcxGrid
              Left = 5
              Top = 48
              Width = 1079
              Height = 325
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              object cxgrdbtblvw1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnEditKeyDown = cxgrdbtblvw1EditKeyDown
                DataController.DataSource = DMPedidoVenda.dsPEDIDO_COMPRA_ITENS
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'ITEM_SEQ'
                    Column = cxgrdbclmncxgrdbtblvw1ITEM_SEQ
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'ITEM_VALOR_TOTAL'
                    Column = cxgrdbclmncxgrdbtblvw1ITEM_VALOR_TOTAL
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Inserting = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdbclmncxgrdbtblvw1ITEM_SEQ: TcxGridDBColumn
                  DataBinding.FieldName = 'ITEM_SEQ'
                  Options.Editing = False
                  Width = 39
                end
                object cxgrdbclmncxgrdbtblvw1ITEM_COD_PROD: TcxGridDBColumn
                  Caption = 'Produto outra Emp.'
                  DataBinding.FieldName = 'ITEM_COD_PROD'
                  Options.Editing = False
                  Width = 101
                end
                object cxgrdbclmncxgrdbtblvw1ITEM_DESCRICAO: TcxGridDBColumn
                  Caption = 'Descri'#231#227'o Produto outra Empresa'
                  DataBinding.FieldName = 'ITEM_DESCRICAO'
                  Options.Editing = False
                  Width = 289
                end
                object cxgrdbclmncxgrdbtblvw1ITEM_PROD_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'ITEM_PROD_ID'
                  PropertiesClassName = 'TcxButtonEditProperties'
                  Properties.Buttons = <
                    item
                      Default = True
                      Kind = bkEllipsis
                    end>
                  Properties.CharCase = ecUpperCase
                  Properties.OnButtonClick = cxgrdbclmncxgrdbtblvw1ITEM_PROD_IDPropertiesButtonClick
                  Styles.Content = cxstylCor4
                  Width = 77
                end
                object cxgrdbclmncxgrdbtblvw1ITEM_PROD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'ITEM_PROD_DESCRICAO'
                  Options.Editing = False
                  Width = 308
                end
                object cxgrdbclmncxgrdbtblvw1ITEM_QTDE: TcxGridDBColumn
                  DataBinding.FieldName = 'ITEM_QTDE'
                  Options.Editing = False
                  Width = 73
                end
                object cxgrdbclmncxgrdbtblvw1ITEM_VALOR_UNITARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'ITEM_VALOR_UNITARIO'
                  Styles.Content = cxstylCor4
                  Width = 77
                end
                object cxgrdbclmncxgrdbtblvw1ITEM_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'ITEM_VALOR_TOTAL'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                  Width = 76
                end
              end
              object cxgrdlvl1: TcxGridLevel
                GridView = cxgrdbtblvw1
              end
            end
          end
          object grpCabecalho: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 1089
            Height = 65
            Align = alTop
            Caption = '| Pedido Compra |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 11
              Top = 18
              Width = 194
              Height = 13
              Caption = 'Empresa que possui o Pedido de Compra'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 338
              Top = 18
              Width = 87
              Height = 13
              Caption = 'Pedido de Compra'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 547
              Top = 18
              Width = 55
              Height = 13
              Caption = 'Fornecedor'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 953
              Top = 18
              Width = 99
              Height = 13
              Caption = 'Valor Pedido Compra'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 436
              Top = 18
              Width = 64
              Height = 13
              Caption = 'Data Emiss'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 627
              Top = 18
              Width = 169
              Height = 13
              Caption = 'Raz'#227'o social / Nome do Fornecedor'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object cbbEmpresa: TcxLookupComboBox
              Left = 11
              Top = 34
              ParentFont = False
              Properties.ImmediatePost = True
              Properties.KeyFieldNames = 'EMP_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'EMP_FANTASIA'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListOptions.SyncMode = True
              Properties.ListSource = DMEmpresa.dsPESQUISA_EMPRESA
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 321
            end
            object edtPedidoCompra: TJvComboEdit
              Left = 338
              Top = 34
              Width = 92
              Height = 21
              Alignment = taRightJustify
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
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
              OnExit = edtPedidoCompraExit
            end
            object dbedtPDC_DT_EMISSAO: TJvDBDateEdit
              Left = 436
              Top = 34
              Width = 105
              Height = 21
              DataField = 'PDC_DT_EMISSAO'
              DataSource = DMPedidoVenda.dsIMPORTAR_PEDIDO_COMPRA
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 2
              DisabledTextColor = clWindowText
            end
            object dbedtFOR_RSOCIAL_NOME: TcxDBTextEdit
              Left = 627
              Top = 34
              DataBinding.DataField = 'FOR_RSOCIAL_NOME'
              DataBinding.DataSource = DMPedidoVenda.dsIMPORTAR_PEDIDO_COMPRA
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 320
            end
            object dbedtPDC_VALOR_TOTAL: TcxDBCurrencyEdit
              Left = 953
              Top = 34
              DataBinding.DataField = 'PDC_VALOR_TOTAL'
              DataBinding.DataSource = DMPedidoVenda.dsIMPORTAR_PEDIDO_COMPRA
              Enabled = False
              StyleDisabled.TextColor = clBlack
              TabOrder = 4
              Width = 120
            end
            object dbedtPDC_ID: TcxDBTextEdit
              Left = 547
              Top = 34
              DataBinding.DataField = 'PDC_ID'
              DataBinding.DataSource = DMPedidoVenda.dsIMPORTAR_PEDIDO_COMPRA
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 74
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 424
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 416
    PixelsPerInch = 96
    inherited cxstylCor1: TcxStyle
      AssignedValues = [svColor, svFont]
    end
    object cxstylCor4: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
end
