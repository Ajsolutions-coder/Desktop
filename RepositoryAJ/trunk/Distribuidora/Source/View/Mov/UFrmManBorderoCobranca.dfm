inherited frmManBorderoCobranca: TfrmManBorderoCobranca
  Caption = 'Manuten'#231#227'o - Border'#244' de Cobran'#231'a'
  ClientHeight = 598
  ClientWidth = 1202
  OnClose = FormClose
  ExplicitWidth = 1208
  ExplicitHeight = 627
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 538
    Width = 1202
    ExplicitTop = 552
    ExplicitWidth = 1202
    inherited btnFechar: TBitBtn
      Left = 1070
      ExplicitLeft = 1070
    end
    inherited btnCancelar: TBitBtn
      Left = 941
      ExplicitLeft = 941
    end
    inherited btnConfirmar: TBitBtn
      Left = 1069
      ExplicitLeft = 1069
    end
  end
  inherited pnlDados: TPanel
    Width = 1202
    Height = 538
    ExplicitWidth = 1202
    ExplicitHeight = 552
    inherited pgcManutencao: TPageControl
      Width = 1198
      Height = 534
      ExplicitWidth = 1198
      ExplicitHeight = 548
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1190
        ExplicitHeight = 520
        inherited pnlDadosPrincipais: TPanel
          Width = 1190
          Height = 506
          ExplicitWidth = 1190
          ExplicitHeight = 520
          object grpCabecalho: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 1180
            Height = 68
            Align = alTop
            Caption = '| Cabe'#231'alho |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            DesignSize = (
              1180
              68)
            object lbl1: TLabel
              Left = 87
              Top = 21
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
            object lbl2: TLabel
              Left = 198
              Top = 21
              Width = 31
              Height = 13
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl10: TLabel
              Left = 9
              Top = 21
              Width = 38
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 1510
              Top = 21
              Width = 52
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Data Envio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 820
            end
            object lbl6: TLabel
              Left = 1621
              Top = 21
              Width = 88
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Data Recebimento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 931
            end
            object lbl3: TLabel
              Left = 327
              Top = 21
              Width = 19
              Height = 13
              Caption = 'M'#234's'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 456
              Top = 21
              Width = 19
              Height = 13
              Caption = 'Ano'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl48: TLabel
              Left = 746
              Top = 21
              Width = 36
              Height = 13
              Caption = 'Usu'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl11: TLabel
              Left = 524
              Top = 21
              Width = 49
              Height = 13
              Caption = '1'#170' Parcela'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 635
              Top = 21
              Width = 49
              Height = 13
              Caption = '2'#170' Parcela'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtBDC_DT_EMISSAO: TJvDBDateEdit
              Left = 87
              Top = 37
              Width = 105
              Height = 21
              DataField = 'BDC_DT_EMISSAO'
              DataSource = DMBorderoCobranca.dsTB_BORDERO_COB
              CheckOnExit = True
              DefaultToday = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 1
              DisabledTextColor = clWindowText
            end
            object dbcbbBDC_STATUS: TJvDBComboBox
              Left = 198
              Top = 37
              Width = 123
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'BDC_STATUS'
              DataSource = DMBorderoCobranca.dsTB_BORDERO_COB
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'DIGITADO'
                'FATURADO'
                'CANCELADO'
                'BOLETO'
                'ENVIADO')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'D'
                'F'
                'C'
                'B'
                'E')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtBDC_ID: TcxDBTextEdit
              Left = 9
              Top = 37
              DataBinding.DataField = 'BDC_ID'
              DataBinding.DataSource = DMBorderoCobranca.dsTB_BORDERO_COB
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
              TabOrder = 0
              Width = 72
            end
            object dbedtPDC_DT_ENVIO: TJvDBDateEdit
              Left = 1510
              Top = 37
              Width = 105
              Height = 21
              DataField = 'PDC_DT_ENVIO'
              DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
              CheckOnExit = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Anchors = [akTop, akRight]
              ParentFont = False
              ShowNullDate = False
              TabOrder = 3
              DisabledTextColor = clWindowText
            end
            object dbedtPDC_DT_RECEBIMENTO: TJvDBDateEdit
              Left = 1621
              Top = 37
              Width = 105
              Height = 21
              DataField = 'PDC_DT_RECEBIMENTO'
              DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Anchors = [akTop, akRight]
              ParentFont = False
              ShowNullDate = False
              TabOrder = 4
              DisabledTextColor = clWindowText
            end
            object dbcbbBDC_MES: TJvDBComboBox
              Left = 327
              Top = 37
              Width = 123
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'BDC_MES'
              DataSource = DMBorderoCobranca.dsTB_BORDERO_COB
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'JANEIRO'
                'FEVEREIRO'
                'MAR'#199'O'
                'ABRIL'
                'MAIO'
                'JUNHO'
                'JULHO'
                'AGOSTO'
                'SETEMBRO'
                'OUTUBRO'
                'NOVEMBRO'
                'DEZEMBRO'
                '13'#186' TERCEIRO')
              ParentFont = False
              TabOrder = 5
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '1'
                '2'
                '3'
                '4'
                '5'
                '6'
                '7'
                '8'
                '9'
                '10'
                '11'
                '12'
                '13')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtBDC_ANO: TJvDBCalcEdit
              Left = 456
              Top = 37
              Width = 62
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 6
              DecimalPlacesAlwaysShown = False
              DataField = 'BDC_ANO'
              DataSource = DMBorderoCobranca.dsTB_BORDERO_COB
            end
            object edtNomeUsuario: TcxTextEdit
              Left = 746
              Top = 37
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 9
              Width = 424
            end
            object dbedtBDC_VCTO_PRI_PARCELA: TJvDBDateEdit
              Left = 524
              Top = 37
              Width = 105
              Height = 21
              DataField = 'BDC_VCTO_PRI_PARCELA'
              DataSource = DMBorderoCobranca.dsTB_BORDERO_COB
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 7
              DisabledTextColor = clWindowText
            end
            object dbedtBDC_VCTO_SEG_PARCELA: TJvDBDateEdit
              Left = 635
              Top = 37
              Width = 105
              Height = 21
              DataField = 'BDC_VCTO_SEG_PARCELA'
              DataSource = DMBorderoCobranca.dsTB_BORDERO_COB
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 8
              DisabledTextColor = clWindowText
            end
          end
          object cxgrdItens: TcxGrid
            Left = 2
            Top = 109
            Width = 1186
            Height = 343
            Align = alClient
            BevelOuter = bvNone
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            ExplicitHeight = 357
            object cxgrdbtblvwItens: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMBorderoCobranca.dsLISTA_BORDERO_COB_ITEM
              DataController.Filter.IgnoreOrigin = False
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PDCI_SEQUENCIA'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PDCI_VALOR_TOTAL'
                end
                item
                  Kind = skCount
                  Column = cxgrdbtblvwItensBCI_GERAR
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbtblvwItensBCI_GERAR: TcxGridDBColumn
                Caption = 'Sel.'
                DataBinding.FieldName = 'BCI_GERAR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taCenter
                Properties.ImmediatePost = True
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnChange = cxgrdbtblvwItensBCI_GERARPropertiesChange
                Width = 35
              end
              object cxgrdbtblvwItensBCI_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'BCI_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'ABERTO'
                    ImageIndex = 0
                    Value = 'A'
                  end
                  item
                    Description = 'BOLETO'
                    ImageIndex = 3
                    Value = 'B'
                  end
                  item
                    Description = 'FATURADO'
                    ImageIndex = 1
                    Value = 'F'
                  end
                  item
                    Description = 'E-MAIL'
                    ImageIndex = 6
                    Value = 'E'
                  end>
                Properties.ShowDescriptions = False
                Options.Editing = False
                Width = 50
              end
              object cxgrdbtblvwItensBCI_SEQUENCIAL: TcxGridDBColumn
                Caption = 'Seq.'
                DataBinding.FieldName = 'BCI_SEQUENCIAL'
                Options.Editing = False
                Width = 42
              end
              object cxgrdbtblvwItensBCI_CLIENTE: TcxGridDBColumn
                Caption = 'C'#243'digo'
                DataBinding.FieldName = 'BCI_CLIENTE'
                Options.Editing = False
                Width = 52
              end
              object cxgrdbtblvwItensCLI_RSOCIAL_NOME: TcxGridDBColumn
                Caption = 'Raz'#227'o Social'
                DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                Visible = False
                Width = 351
              end
              object cxgrdbtblvwItensCLI_FANTASIA_APELIDO: TcxGridDBColumn
                Caption = 'Nome Fantasia'
                DataBinding.FieldName = 'CLI_FANTASIA_APELIDO'
                Options.Editing = False
                Width = 268
              end
              object cxgrdbtblvwItensCID_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'CID_NOME'
                Width = 140
              end
              object cxgrdbtblvwItensCLI_EMAIL: TcxGridDBColumn
                DataBinding.FieldName = 'CLI_EMAIL'
                Width = 183
              end
              object cxgrdbtblvwItensCLI_TELEFONE: TcxGridDBColumn
                DataBinding.FieldName = 'CLI_TELEFONE'
                Visible = False
                Width = 96
              end
              object cxgrdbtblvwItensCLI_CELULAR: TcxGridDBColumn
                DataBinding.FieldName = 'CLI_CELULAR'
                Visible = False
                Width = 96
              end
              object cxgrdbtblvwItensREC_RCBTO: TcxGridDBColumn
                DataBinding.FieldName = 'REC_RCBTO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'ABERTO'
                    ImageIndex = 0
                    Value = 'NAO'
                  end
                  item
                    Description = 'BAIXADO'
                    ImageIndex = 1
                    Value = 'SIM'
                  end
                  item
                    Description = 'PARCIALMENTE BAIXADO'
                    ImageIndex = 5
                    Value = 'PAR'
                  end>
                Properties.ShowDescriptions = False
                Width = 63
              end
              object cxgrdbtblvwItensBCI_VALOR: TcxGridDBColumn
                Caption = 'Valor Dcto'
                DataBinding.FieldName = 'BCI_VALOR'
                Options.Editing = False
                Width = 69
              end
              object cxgrdbtblvwItensBCI_DT_EMISSAO: TcxGridDBColumn
                Caption = 'Dt. Emiss'#227'o'
                DataBinding.FieldName = 'BCI_DT_EMISSAO'
                Options.Editing = False
                Width = 73
              end
              object cxgrdbtblvwItensBCI_DT_VCTO: TcxGridDBColumn
                Caption = 'Dt. Vcto'
                DataBinding.FieldName = 'BCI_DT_VCTO'
                Options.Editing = False
                Width = 73
              end
              object cxgrdbtblvwItensBCI_RECEBIMENTO: TcxGridDBColumn
                Caption = 'C'#243'd. Rcbto'
                DataBinding.FieldName = 'BCI_RECEBIMENTO'
                Options.Editing = False
                Width = 70
              end
              object cxgrdbtblvwItensBCI_PARCELA: TcxGridDBColumn
                Caption = 'Parc.'
                DataBinding.FieldName = 'BCI_PARCELA'
                Width = 37
              end
            end
            object cxgrdlvl1: TcxGridLevel
              GridView = cxgrdbtblvwItens
            end
          end
          object pnlTotais: TPanel
            Left = 2
            Top = 452
            Width = 1186
            Height = 52
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlTotais'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            ShowCaption = False
            TabOrder = 1
            ExplicitTop = 466
            DesignSize = (
              1186
              52)
            object lbl4: TLabel
              Left = 1069
              Top = 4
              Width = 100
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Total Selecionado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label1: TLabel
              Left = 957
              Top = 4
              Width = 77
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Total Border'#244
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dbedtFC_TOTAL_SELECIONADO: TcxDBCurrencyEdit
              Left = 1069
              Top = 20
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'FC_TOTAL_SELECIONADO'
              DataBinding.DataSource = DMBorderoCobranca.dsTB_BORDERO_COB
              Enabled = False
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Style.BorderColor = clWindowFrame
              Style.BorderStyle = ebsFlat
              Style.Color = clCream
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlue
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.HotTrack = True
              Style.Shadow = False
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowFrame
              StyleDisabled.Color = clCream
              StyleDisabled.TextColor = clBlue
              TabOrder = 0
              Width = 106
            end
            object btnIncluirItem: TBitBtn
              Left = 119
              Top = 65
              Width = 112
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Incluir [F2]'
              Enabled = False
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
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0977110977110977
                11097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770CFFFFFF0EA41B0EA5
                1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770DFFFFFF0EA41B0EA5
                1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF08780EFFFFFF10A61F0EA51B0EA51B097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF686868FFFFFF838383818181818181686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF08780EFFFFFF17AB2911A8
                2111A821097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                FFFFFF898989848484848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09771109771109771109771109
                771109771108780EFFFFFF1DB13218AD2A18AD2A08780E097711097711097711
                097711097711097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6868686868
                68686868686868686868686868686868FFFFFF8F8F8F8A8A8A8A8A8A68686868
                6868686868686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FF
                097711FFFFFF52DD7E4CD87546D46D41CF663CCC5F36C65529BA4324B53B1FB1
                3319AC2B1BB02F17AC2812A8210EA51C0EA51B0EA51B0EA51B097711FF00FFFF
                00FFFF00FFFF00FF686868FFFFFFBFBFBFBABABAB5B5B5B0B0B0ACACACA6A6A6
                9999999494949090908A8A8A8D8D8D8989898585858181818181818181818181
                81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFF52DD7E4CD87546D46D41
                CF663CCC5F36C65530BE4C2BBA4426B63D20B2361BB02F17AC2812A8210EA51C
                0EA51B0EA51C0EA51C097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFBFBF
                BFBABABAB5B5B5B0B0B0ACACACA6A6A69F9F9F9A9A9A9696969191918D8D8D89
                8989858585818181818181818181818181686868FF00FFFF00FFFF00FFFF00FF
                097711FFFFFF56E08551DA7C4CD67546D26D42CE663CC95E37C55631C04F2CBC
                4827B74022B4381EB03219AC2B13A8230FA41D0EA31B0EA41B097711FF00FFFF
                00FFFF00FFFF00FF686868FFFFFFC3C3C3BDBDBDB9B9B9B4B4B4B0B0B0AAAAAA
                A6A6A6A0A0A09C9C9C9797979393938F8F8F8A8A8A8585858181818080808181
                81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFF38C55833C1512EBE4AFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFF097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA6A6A6A2A2A29E9E9EFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FF
                FF00FF09771109771109771109771109771109771108780EFFFFFF3FCC633BC9
                5C3BC95C08780E097711097711097711097711097711097711FF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FF686868686868686868686868686868686868686868
                FFFFFFADADADAAAAAAAAAAAA6868686868686868686868686868686868686868
                68FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF097711FFFFFF46D36E42D06842D068097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFB4B4B4B1B1B1B1B1B1686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF4DD87749D5
                7149D571097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                FFFFFFBABABAB7B7B7B7B7B7686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF097711FFFFFF54DD8150DB7B50DB7B097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC0C0C0BDBDBDBDBDBD686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF59E28957E1
                855EE890097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                FFFFFFC5C5C5C4C4C4CBCBCB686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF097711FFFFFF5AE38A5CE58C5EE890097711FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC6C6C6C8C8C8CBCBCB686868FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFF
                FFFFFFFF097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                FFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FF097711097711097711097711FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF686868686868686868686868FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 1
              Visible = False
            end
            object btnAlterarItem: TBitBtn
              Left = 10
              Top = 11
              Width = 153
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Alterar [F3]'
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
                FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 2
              OnClick = btnAlterarItemClick
            end
            object btnExcluirItem: TBitBtn
              Left = 345
              Top = 65
              Width = 112
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Excluir [F10]'
              Enabled = False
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
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAA6BF0
                B477F0BA7FF0B77BEFB276F0AD6EEEAC6DEFAF6FEEAC6DFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FF9292929999999C9C9C9B9B9B989898959595939393959595939393FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFF6CE97FAE2B1FAE2B1F8D7A3F4CA92F0BC81EFB073EFAF
                6FF2B77AF3C086F4C58BF2BF84EFAF72EEAC6DFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9CBCBCBCBCBCBC5C5C5BCBCBC
                B2B2B2AAAAAA9595959B9B9BA0A0A0A3A3A39F9F9F969696939393FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFAE2B1FFFCD4FEF7CEFB
                E5B6F8D7A3F3C991F7BF86F4B175F0AD6EFFBF8BFFCC9FFFD9ADFFE2B4FBE5B6
                F3C187EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5
                B5DBDBDBD8D8D8CECECEC5C5C5BBBBBBB8B8B8ADADAD959595A7A7A7B0B0B0B6
                B6B6B8B8B8B8B8B8A1A1A1939393FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFCF2C6FFFFD8FEF3C9FBE5B5F8D7A3F8CB95D0C284E2C18AF4C0
                8F7EAD5558A54182B763E9E1B4FFF7CFFFF6CAF2BC82EEAC6DFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFBFBFBFDDDDDDD6D6D6CDCDCDC5C5C5BFBFBF
                A5A5A5B1B1B1B0B0B09595958F8F8F9B9B9BB5B5B5C3C3C3C1C1C19E9E9E9393
                93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF6D09AFFFFD9FEF7CEFA
                E5B6F7D7A4FFCE9CA4BB6F3199283C9C2D007B000079000078001F931BD3E5B4
                FFFFE0F8DAA9EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAAAA
                AADDDDDDD8D8D8CDCDCDC5C5C5C4C4C4B3B3B39797978888886060605F5F5F5E
                5E5E818181B4B4B4CACACAB1B1B1939393FF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFEEAB6CEEA969F4CA92FEF2C6FCEFC2F7DAA6FFCB97BAC07B018002007B
                00017F010481030D890B00760033A02EFBFCE0FAD4A0EEAC6DFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FF939393919191A6A6A6D5D5D5D3D3D3C6C6C6C2C2C2
                B8B8B86E6E6E6060606363636767677272725D5D5D898989C9C9C9AEAEAE9393
                93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAB6CEEAA6BEDA667EFB476F6
                D39EFAE2B1FFDEB0C9CE91068305007B000A8609B1DAABEBF6E9EEAC6D028103
                99C174FEB781EEAC6DEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9393939292
                92909090989898ACACACCBCBCBCDCDCDC0C0C07676766060606E6E6EB1B1B1CA
                CACAA8A8A8666666858585A2A2A2939393939393FF00FFFF00FFFF00FFFF00FF
                FF00FFEEAD6FEFAF72EEAD6FEEAA6BEEA969EFAF6FF8BD86D3CC930281030078
                000079006DBD6AFBFEFAFFFFFF7DC5794A9A2FFAB57EEEAA6BEEAC6DFF00FFFF
                00FFFF00FFFF00FFFF00FF949494969696949494929292919191959595A2A2A2
                C1C1C17272725E5E5E5F5F5F9E9E9ED3D3D3D6D6D68989895252529F9F9F9292
                92939393FF00FFFF00FFFF00FFFF00FFFF00FFF2B57AF3B780F2B67EF2B57BF2
                B278F0B176F4AD72E3BC8745A74145A9424FAF4C67B760E7F3E2FFFFFFFFFFFF
                B1CC95E5B174EEAA6BEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9B9E9E
                9E9C9C9C9B9B9B9A9A9A989898989898C2C2C2A2A2A29090909393939A9A9AC6
                C6C6D6D6D6D6D6D6989898939393929292939393FF00FFFF00FFFF00FFFF00FF
                EEAC6DF6C08CF7C190F7C08EF6BF8BF6BD89F4BC87F7BB84E2C693FAF6EDFFFF
                FFFFFFFFEEF4E9CAE6C5C0E2BCB1DCADC7D3A3F3B67DEEAB6CEEAC6DFF00FFFF
                00FFFF00FFFF00FF939393A4A4A4A6A6A6A5A5A5A4A4A4A3A3A3A1A1A1A1A1A1
                A0A0A0CDCDCDD6D6D6D6D6D6CECECEC3C3C3C1C1C1BBBBBBB7B7B79C9C9C9393
                93939393FF00FFFF00FFFF00FFFF00FFF2B278FBCBA1FBCBA1FBC99EFAC99CFA
                C699F8C598FFC698CBC48B62B65BFFFFFFFFFFFFA3D59E0D880C038003007B00
                429D30FEC295F0B073F0B073FF00FFFF00FFFF00FFFF00FF9A9A9AAFAFAFAFAF
                AFAEAEAEACACACABABABAAAAAAADADADB4B4B4A8A8A8D6D6D6D6D6D6B6B6B672
                72726666666060608B8B8BABABAB979797979797FF00FFFF00FFFF00FFFF00FF
                F4C08BFED8B2FCD4ADFCD3ABFCD0A9FCD0A9FCD0A9FFCEA6F7D5B221921A66BA
                63FFFFFFFFFFFF83C67E007B00007B00379C2CFECCA4F4B57DF4B57DFF00FFFF
                00FFFF00FFFF00FFA3A3A3B7B7B7B5B5B5B4B4B4B3B3B3B3B3B3B3B3B3B3B3B3
                C2C2C2818181ABABABD6D6D6D6D6D6ABABAB606060606060898989B1B1B19D9D
                9D9D9D9DFF00FFFF00FFFF00FFFF00FFFAD1A3FFE2BCFEDEB7FEDDB6FEDCB5FE
                DAB4FED9B2FED7AFFFDEC28BBF7200790038A13462B75E1F951E017E01007B00
                2F9927FCD5B4F8BD8AF8BD8AEEAC6DFF00FFFF00FFFF00FFAFAFAFBCBCBCB9B9
                B9B9B9B9B8B8B8B8B8B8B7B7B7B6B6B6C6C6C6AEAEAE5F5F5F8D8D8D9F9F9F82
                8282636363606060878787B7B7B7A4A4A4A4A4A4939393FF00FFFF00FFEFB274
                FEE7BFFEEDC5FEEAC2FEE9C0FEE7BFFEE5BDFEE5BDFEE3BBFFE2BCFBE9CB39A0
                31007300007600007B00007B000A8709269721F8DDBCFCC99AFCC99AEEAC6DFF
                00FFFF00FF979797BCBCBCBFBFBFBEBEBEBDBDBDBCBCBCBCBCBCBCBCBCBBBBBB
                BCBCBCC0C0C08C8C8C5C5C5C5D5D5D6060606060606F6F6F848484B9B9B9ADAD
                ADADADAD939393FF00FFFF00FFF3BF84FFF7CFFFF7CFFFF6CCFFF2CAFFF2C9FF
                F0C7FFEFC7FFEEC6FEEDC4FFEDCAE9E9C252AD48138B110986083FA436CADEB1
                7EBF6CEEE2BAFFD7ABFFD7ABEEAC6DFF00FFFF00FFA0A0A0C3C3C3C3C3C3C2C2
                C2C1C1C1C1C1C1C0C0C0C0C0C0C0C0C0BEBEBEC1C1C1C3C3C39696967777776E
                6E6E8E8E8EBEBEBEA4A4A4B4B4B4B5B5B5B5B5B5939393FF00FFFF00FFF6D09A
                FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFF8D1FFF8D0FFF8D0FFF7CFFFF6CCFFF8
                D1FFF8DAF0F0CCEAEEC6FFF3D4FFF2D0FFF2D0FCEDC7FCE6BBFCE6BBEEAC6DFF
                00FFFF00FFAAAAAAC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C4C4C4C4C4C4C4C4C4
                C3C3C3C2C2C2C4C4C4CECECEC8C8C8C6C6C6CCCCCCC4C4C4C4C4C4BFBFBFBABA
                BABABABA939393FF00FFFF00FFFAE2B1FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FF
                FBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFED5FFFFD9FFFFDCFFFFD9FFFFD9FFFCD4
                FFF8D0FFF7CFFEF3C9FEF3C9F2B77AFF00FFFF00FFB5B5B5C7C7C7C5C5C5C5C5
                C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6C7C7C7C8C8C8C7
                C7C7C7C7C7C5C5C5C4C4C4C3C3C3C0C0C0C0C0C09B9B9BFF00FFFF00FFFBEABD
                FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFCD4FFFED5FFFFD9FFFFD9FCF2
                C6F7D499F4C481F4C481F6D095FBE6B6FFF6CCFFFFD8FFFED5FFFED5F3C086FF
                00FFFF00FFBBBBBBC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6
                C7C7C7C7C7C7BFBFBFAAAAAA9F9F9F9F9F9FA8A8A8B8B8B8C2C2C2C7C7C7C6C6
                C6C6C6C6A0A0A0FF00FFFF00FFF4CA92FEFBD3FFFFD9FFFFD8FFFED5FFFCD4FF
                FBD3FEF7CEFBEBBBF8D9A1F3C07EEEA75CEB9D4EEB9D4EEB9D4EEBA159EFAF6F
                F8C188FCD9A7FFF2C9FFF2C9F3C991FF00FFFF00FFA6A6A6C4C4C4C7C7C7C7C7
                C7C6C6C6C5C5C5C5C5C5C2C2C2BABABAAEAEAE9D9D9D8B8B8B83838383838383
                8383898989959595A3A3A3B2B2B2C1C1C1C1C1C1A5A5A5FF00FFFF00FFFF00FF
                F0BA7FF6CE97F4CB95F4C68FF3C28AF2BD83EFB274EEA965EDA45CEDA058EDA1
                55EDA154EDA154EDA359EEAA69F3B579F8BD86FABC84FBC48CF7BF86F8BD86FF
                00FFFF00FFFF00FF9C9C9CA9A9A9A7A7A7A5A5A5A2A2A29F9F9F9797978F8F8F
                8B8B8B8989898787878787878787878989899191919B9B9BA2A2A2A2A2A2A6A6
                A6A2A2A2A2A2A2FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEDA355EEA762F0B073F8BC83
                FAC089FAC088FABF87FABF87F8BD86FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8787878E
                8E8E979797A1A1A1A4A4A4A4A4A4A3A3A3A3A3A3A2A2A2FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFF4B67AFAC088FAC088FAC088FAC088FAC088FAC089FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9C9C9CA4A4A4A4A4A4A4A4A4A4A4
                A4A4A4A4A4A4A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FAC088FAC088FAC088FAC088FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFA4A4A4A4A4A4A4A4A4A4A4A4FF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 3
              Visible = False
            end
            object btnVisualizarItem: TBitBtn
              Left = 6
              Top = 65
              Width = 112
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Visualizar [F4]'
              Enabled = False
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
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 4
              Visible = False
            end
            object btnGerarRecebimentos: TBitBtn
              Left = 164
              Top = 11
              Width = 153
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Importar [F1]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                B60D0000424DB60D000000000000360000002800000030000000180000000100
                180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFA46769A66A6BA6696BA6696AA6696AA5696AA5696AA5696AA6696AA6696AA4
                6769FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF9C9C9C9E9E9E9E9E9E9E9E9E9E9E9E9D9D9D9D9D9D9D9D
                9D9E9E9E9E9E9E9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFAA7070FFFED7FAE2B7FBE0ADF8D9A0
                F6D191F4CC86F3CA82F8D484FCD484A5696AFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA3A3A3EFEFEFE1
                E1E1DDDDDDD7D7D7CFCFCFCACACAC8C8C8CBCBCBCCCCCC9D9D9DFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFAA6F70FFF6D8F2D9BB8087CF2C46E60323FB2B44DE7B79AFEEC280F4CB82A5
                696AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFA2A2A2F0F0F0DFDFDFB9B9B9989898828282949494A9A9
                A9C5C5C5C8C8C89D9D9DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFAB7572FFFCE6828CDC0222FE001EFF
                001EFF001EFF0221FC7F7EB0F4CB82A5696AFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4F5F5F5BF
                BFBF8282827F7F7F7F7F7F7F7F7F828282ABABABC8C8C89D9D9DFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFAC7F75FFFFF62D4BF2001EFF001EFF001EFF001EFF001EFF2C46DEF6CE89A5
                696AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFA6A6A6FBFBFB9D9D9D7F7F7F7F7F7F7F7F7F7F7F7F7F7F
                7F959595CCCCCC9D9D9DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58374FFFFFF0323FE001EFF001EFF
                001EFF001EFF001EFF0323FBF8D396A5696AFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9FFFFFF84
                84847F7F7F7F7F7F7F7F7F7F7F7F7F7F7F838383D2D2D29D9D9DFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFCE9575FFFFFF2D4EFA001EFF001EFF001EFF001EFF001EFF2D48E6FFE0A4A6
                696AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFB3B3B3FFFFFFA0A0A07F7F7F7F7F7F7F7F7F7F7F7F7F7F
                7F999999DBDBDB9E9E9EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFD59A77FFFFFF889DFC0222FF001EFF
                001EFF001EFF0222FE8692D7E0C2A0A5686AFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB7B7B7FFFFFFCE
                CECE8383837F7F7F7F7F7F7F7F7F828282BEBEBECDCDCD9D9D9DFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFDCA17DFFFFFFFFFFFF889EFF2E50FC0324FE2D4DF47E84D5CBAF98AF8B7BA3
                676BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFBCBCBCFFFFFFFFFFFFCFCFCFA2A2A28484849E9E9EBABA
                BAC2C2C2AAAAAA9B9B9BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFDCA37EFFFFFFFFFFFFFFFFFFFFFFFF
                FFFEFCF8F0E7BD9082A36B649F6B65AC6959FF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBDBDBDFFFFFFFF
                FFFFFFFFFFFFFFFFFEFEFEF3F3F3B3B3B39A9A9A999999999999A46769A46769
                A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769FF00
                FFE7B082FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4F6FAAF8282D18A4FD4894AFF
                00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                9C9C9C9C9C9CFF00FFC3C3C3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9F9F9ADAD
                ADA3A3A3A1A1A1FF00FFA46769FEE9C7F4DAB5F6D9ABF4D4A0F2CE95F0C788EF
                C581EEC580F4CC83EFC480A46769FF00FFE9B081FBFAFBFAF3EFFAF3EFFAF3EF
                FCF8F4EEE0D8B07F76B67660FF00FFFF00FF9C9C9CE9E9E9DEDEDEDADADAD5D5
                D5CFCFCFC9C9C9C6C6C6C5C5C5C9C9C9C5C5C59C9C9CFF00FFC3C3C3FBFBFBF7
                F7F7F7F7F7F7F7F7FAFAFAE9E9E9A8A8A8A0A0A0FF00FFFF00FFA46769FCEACE
                F3DABCF0D5B4F0D0A9EECB9EEDC693EAC088E9BC7FEFC581EFC480A46769FF00
                FFE6A978CF906CD1926DD1926DD1926DD1926D05620A0A6E12FF00FFFF00FFFF
                00FF9C9C9CEBEBEBE0E0E0DCDCDCD7D7D7D2D2D2CDCDCDC7C7C7C2C2C2C6C6C6
                C5C5C59C9C9CFF00FFBEBEBEB0B0B0B1B1B1B1B1B1B1B1B1B1B1B1B4B4B49F9F
                9FFF00FF6B6B6BFF00FFA46769E7C6AC973D17963D16963C15963B13963A1395
                391195380FB4642FEFC480A46769FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                0052011A922F42E075015503FF00FFFF00FF9C9C9CD5D5D59292929191919191
                919090908F8F8F8E8E8E8D8D8D868686C5C5C59C9C9CFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171707070A7756BFFF4E5
                A4512C811E00811E00811E00811E00811E00832001E0AB6FEFC583A46769FF00
                FFFF00FFFF00FFFF00FFFF00FF004F001384233ED96F45E67A2DC24F015503FF
                00FF9F9F9FF5F5F57D7D7D7E7E7E7E7E7E7E7E7E7E7E7E7E7E7E808080B8B8B8
                C7C7C79C9C9CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FF7A7A7A707070A7756BFFFFFCE6C7B2832101811E00811E00811E0081
                1E00B06437F0CE93F2C98CA46769FF00FFFF00FFFF00FFFF00FF0155030F821C
                35C6603FDC6F30C65618A92D15A4280155039F9F9FFEFEFED7D7D78080807E7E
                7E7E7E7E7E7E7E7E7E7E898989CECECECCCCCC9C9C9CFF00FFFF00FFFF00FF6C
                6C6C6C6C6CFF00FFFF00FFFF00FFFF00FFFF00FF838383707070BC8268FFFFFC
                FAF0E6B87555811E00811E00811E008A2B07EBC59CF3D3A0F3CE97A46769FF00
                FFFF00FFFF00FFFF00FF0155030155030155031CA03523BC4101550301550301
                5503A6A6A6FEFEFEF3F3F3B0B0B07E7E7E7E7E7E7E7E7E8B8B8BD0D0D0D5D5D5
                D1D1D19C9C9CFF00FFFF00FF6767678D8D8D6C6C6CFF00FFFF00FFFF00FFFF00
                FF7B7B7B8484846E6E6ED1926DFFFFFCFEF7F2F6E9E18E2F0C811E00811E00C4
                8662F4D7B5FBDCADF6D3A0A46769FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                004C000B7B161BB733015503FF00FFFF00FFB1B1B1FEFEFEF9F9F9F0F0F09191
                917E7E7E7E7E7EA6A6A6DEDEDEDDDDDDD6D6D6B4B4B4FF00FF69696989898991
                91916C6C6C6464646B6B6B7373737878788B8B8B7C7C7C6C6C6CD1926DFFFFFC
                FFFFFFFFFEFECF9D84811E00983E19F8E5CCF8E3C5EBD9B7C5A48FA46769FF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF0154030978110EA51D015503FF00FFFF
                00FFB1B1B1FEFEFEFFFFFFFEFEFEBBBBBB7E7E7E9F9F9FE9E9E9E6E6E6DBDBDB
                BBBBBBB4B4B47676769292929D9D9D9E9E9E9999998383838080808181818888
                888181816C6C6CFF00FFDA9D75FFFFFCFFFFFFFFFFFFFFFEFE9A4420E0BBA5F4
                E3D1D5B19FB79280A77D70A46769FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                035F06067F0D069810015503FF00FFFF00FFB8B8B8FEFEFEFFFFFFFFFFFFFEFE
                FE969696CFCFCFE9E9E9C9C9C9AFAFAFA2A2A2B4B4B4818181A2A2A2A6A6A68E
                8E8EA6A6A6A0A0A09393938989898181816C6C6CFF00FFFF00FFDA9D75FFFFFC
                FFFFFFFFFFFFFFFFFFF3E7E0FFFEF8E6D5CCA56B5FA56B5FA56B5FAF6A56FF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF03690706920E05840C015503FF00FFFF
                00FFB8B8B8FEFEFEFFFFFFFFFFFFFFFFFFEEEEEEFCFCFCE2E2E2999999999999
                999999989898FF00FF6C6C6C8A8A8A9A9A9A6C6C6C6C6C6C6C6C6C6C6C6C6C6C
                6CFF00FFFF00FFFF00FFE7AB79FFFFFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2
                D9DCA56B5FE1974ED38749FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF036E07
                068F0D05890C015503FF00FFFF00FFFF00FFBFBFBFFEFEFEFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFE5E5E5999999A8A8A8A0A0A0FF00FFFF00FFFF00FF6C6C6C97
                97976C6C6CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFE7AB79FAF3EF
                FAF3EFFAF3EFFAF3EFFAF3EFFAF3EFDCC2B8A56B5FBF7D60FF00FF0155030155
                03015403025C05056F0C057E0C04800B037208015503FF00FFFF00FFFF00FFFF
                00FFBFBFBFF7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7D6D6D6999999A4A4A4
                FF00FFFF00FFFF00FFFF00FFFF00FF6C6C6C6C6C6CFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFE7AB79D1926DD1926DD1926DD1926DD1926DD1926DD1
                926DA56B5FFF00FFFF00FFFF00FF015503015503025C04025B05025C04025803
                015403FF00FFFF00FFFF00FFFF00FFFF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1
                B1B1B1B1B1B1B1B1B1B1999999FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 5
              OnClick = btnGerarRecebimentosClick
            end
            object btnBoletos: TBitBtn
              Left = 472
              Top = 11
              Width = 153
              Height = 30
              Caption = 'Gerar Boletos [F6]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                B60D0000424DB60D000000000000360000002800000030000000180000000100
                180000000000800D0000120B0000120B00000000000000000000F7F7F7EEEEEE
                EBEBEBECECECECECECECECECECECECECECECECECECECECECECECECECECECECEC
                ECECECECECECECECECECECECECECECECECECECECECECECECECECECECEDEDEDF6
                F6F6F8F8F8EEEEEEEAEAEAEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEB
                EBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEB
                EBEBEBEBEDEDEDF6F6F6F1F1F1F1F1F1F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                F3F3F3F3F3F3F3F3F3F3F3F3F2F2F2EDEDEDF0F0F0EFEFEFF2F2F2F2F2F2F2F2
                F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2
                F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F1F1F1ECECECEBEBEBFBFBFB
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEEB
                EBEBEBEBEBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFEFEFEEAEAEAECECECFAFAFAFFFFFFFBFBFBF6F6F6FEFEFEFFFFFFFE
                FEFEF1F1F1FDFDFDFEFEFEFCFCFCFFFFFFF5F5F5F5F5F5FFFFFFFCFCFCF8F8F8
                FFFFFFF1F1F1FFFFFFFFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFFF7F7F7EEEE
                EEFAFAFAFFFFFFFEFEFEEAEAEAFBFBFBFEFEFEF9F9F9FFFFFFEFEFEFF0F0F0FF
                FFFFFBFBFBF4F4F4FFFFFFE3E3E3DFDFDFFFFFFFFCFCFCEBEBEBECECECF9F9F9
                FFFFFF898989212121545454EDEDEDD1D1D1333333919191F3F3F3959595EAEA
                EA626262414141EDEDEDA6A6A68C8C8CDBDBDB3E3E3E848484FFFFFFFDFDFDEB
                EBEBECECECF9F9F9FFFFFFB3B3B36161615F5F5FD2D2D2D5D5D58E8E8EBEBEBE
                E8E8E8A6A6A6E5E5E5919191969696CACACABEBEBEC5C5C5CACACA8E8E8EB0B0
                B0FFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFF808080C5C5C58A8A8AA8A8A893
                9393BBBBBB8B8B8BC3C3C3999999BCBCBC8C8C8CB4B4B4C9C9C99A9A9AC9C9C9
                8E8E8EB7B7B77F7F7FDDDDDDFFFFFFEBEBEBECECECF9F9F9FFFFFFB3B3B3CDCD
                CD949494B5B5B5C2C2C2B9B9B97F7F7FC0C0C0B0B0B0D8D8D8BEBEBE9F9F9FC9
                C9C9989898BCBCBCC7C7C7C7C7C7979797D8D8D8FFFFFFEBEBEBECECECF9F9F9
                FFFFFF838383DADADAA0A0A0A6A6A6959595E7E7E79E9E9EB3B3B3A2A2A2C2C2
                C2313131525252C8C8C8A6A6A6D4D4D4979797D5D5D5959595C6C6C6FFFFFFEB
                EBEBECECECF9F9F9FFFFFFB3B3B3DEDEDEBEBEBECCCCCCBBBBBBEFEFEF9C9C9C
                ADADADB3B3B3DADADA939393959595CFCFCFA5A5A5CCCCCCC0C0C0E2E2E28F8F
                8FC3C3C3FFFFFFEBEBEBECECECF9F9F9FFFFFF7E7E7E202020393939EBEBEB8A
                8A8ABEBEBE8B8B8BC2C2C29D9D9DC1C1C17A7A7A8A8A8ABDBDBDA0A0A0D0D0D0
                8C8C8CBABABA808080DBDBDBFFFFFFEBEBEBECECECF9F9F9FFFFFFB4B4B45F5F
                5F696969E0E0E0BFBFBFBBBBBB808080C0C0C0B1B1B1DEDEDEA2A2A2A4A4A4CC
                CCCCA0A0A0CFCFCFC3C3C3CACACA979797D7D7D7FFFFFFEBEBEBECECECF9F9F9
                FFFFFF838383D0D0D0959595BBBBBBD8D8D83232328F8F8FF2F2F28A8A8AE9E9
                E9666666535353E7E7E74E4E4E949494DDDDDD3C3C3C808080FFFFFFFDFDFDEB
                EBEBECECECF9F9F9FFFFFFB3B3B3B4B4B4A3A3A3D4D4D4D5D5D58F8F8FC1C1C1
                E5E5E5A5A5A5E4E4E48E8E8E949494E9E9E9939393D0D0D0CCCCCC8C8C8CB0B0
                B0FFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFF7B7B7B999999717171B1B1B1FF
                FFFFF6F6F6FFFFFFD5D5D57D7D7DF3F3F3FAFAFAFAFAFAF8F8F88D8D8DB2B2B2
                FFFFFFF1F1F1FFFFFFFFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFFB3B3B39292
                928E8E8ECBCBCBF9F9F9F3F3F3ECECECB6B6B6A0A0A0F8F8F8F4F4F4F5F5F5F7
                F7F7898989AEAEAEFFFFFFDFDFDFCFCFCFFFFFFFFCFCFCEBEBEBECECECF9F9F9
                FFFFFF9D9D9D383838979797CECECE787878CECECE838383A7A7A7B9B9B9DDDD
                DDCBCBCBA8A8A8AFAFAFEDEDEDDDDDDDD0D0D0D8D8D8C6C6C6FEFEFEFEFEFEEB
                EBEBECECECF9F9F9FFFFFFB3B3B38F8F8FABABABB1B1B17E7E7EC3C3C3979797
                A9A9A9AAAAAADFDFDFBABABA9C9C9CA4A4A4ECECECE1E1E1CFCFCFD3D3D3AEAE
                AEFFFFFFFDFDFDEBEBEBECECECF9F9F9FFFFFFFFFFFFFFFFFFFFFFFF8585855C
                5C5C8787873A3A3AA8A8A8FFFFFFCDCDCD8E8E8E5F5F5F7D7D7DDCDCDCE5E5E5
                B8B8B8ABABAB9B9B9BFFFFFFFEFEFEEBEBEBECECECF9F9F9FFFFFFFCFCFCF7F7
                F7FEFEFEB7B7B78F8F8F888888939393BABABAF8F8F8C3C3C3ACACAC94949497
                9797B0B0B0CBCBCBB8B8B8ACACACACACACFEFEFEFEFEFEEBEBEBECECECFAFAFA
                FFFFFFCCCCCCACACACACACAC5C5C5C6767679292924B4B4B898989989898A2A2
                A2A1A1A16D6D6D777777737373767676C2C2C2B5B5B5A2A2A2FFFFFFFEFEFEEB
                EBEBECECECFAFAFAFFFFFFCCCCCCB1B1B1A1A1A19393939999998E8E8E9A9A9A
                9999999494949E9E9EB9B9B9939393999999989898979797B9B9B9B5B5B5ACAC
                ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFB9B9B988888899999962626266
                66669191914F4F4F828282707070A2A2A2A1A1A16B6B6B7B7B7B7373736F6F6F
                C6C6C6B5B5B5A1A1A1FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB4B4B48383
                838C8C8C9A9A9A9999999090909A9A9A999999969696A1A1A1B9B9B993939399
                99999898989A9A9ABBBBBBB6B6B6ACACACFFFFFFFDFDFDEBEBEBECECECFAFAFA
                FFFFFFBCBCBC8D8D8D9D9D9D6161616666669191914E4E4E838383777777A2A2
                A2A0A0A06B6B6B7A7A7A747474717171C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEB
                EBEBECECECFAFAFAFFFFFFBABABA8D8D8D9292929999999999999090909A9A9A
                999999969696A1A1A1B9B9B99393939999999898989A9A9ABBBBBBB6B6B6ACAC
                ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFBCBCBC8D8D8D9D9D9D61616166
                66669191914E4E4E838383777777A2A2A2A0A0A06B6B6B7A7A7A747474717171
                C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB9B9B98B8B
                8B9191919999999999999090909A9A9A999999969696A1A1A1B9B9B993939399
                99999898989A9A9ABBBBBBB6B6B6ACACACFFFFFFFDFDFDEBEBEBECECECFAFAFA
                FFFFFFBCBCBC8D8D8D9D9D9D6161616666669191914E4E4E838383777777A2A2
                A2A0A0A06B6B6B7A7A7A747474717171C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEB
                EBEBECECECFAFAFAFFFFFFB9B9B98B8B8B9191919999999999999090909A9A9A
                999999969696A1A1A1B9B9B99393939999999898989A9A9ABBBBBBB6B6B6ACAC
                ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFBCBCBC8D8D8D9D9D9D61616166
                66669191914E4E4E838383777777A2A2A2A0A0A06B6B6B7A7A7A747474717171
                C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB9B9B98B8B
                8B9191919999999999999090909A9A9A999999969696A1A1A1B9B9B993939399
                99999898989A9A9ABBBBBBB6B6B6ACACACFFFFFFFDFDFDEBEBEBECECECFAFAFA
                FFFFFFBCBCBC8D8D8D9D9D9D6161616666669191914E4E4E838383777777A2A2
                A2A0A0A06B6B6B7A7A7A747474717171C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEB
                EBEBECECECFAFAFAFFFFFFB9B9B98B8B8B9191919999999797978F8F8F9A9A9A
                999999969696A1A1A1B9B9B99393939999999898989A9A9ABBBBBBB6B6B6ACAC
                ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFB8B8B88585859494945E5E5E60
                60608888884141417A7A7A6E6E6E9B9B9B999999606060707070696969676767
                C0C0C0AFAFAF999999FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB4B4B48383
                838888889696969A9A9A979797999999999999979797A5A5A5B5B5B594949499
                9999999999969696B5B5B5B1B1B1ACACACFEFEFEFEFEFEEBEBEBECECECFAFAFA
                FFFFFFD8D8D8BDBDBDC4C4C4A1A1A1A5A5A5BEBEBE969696B5B5B5AFAFAFC9C9
                C9C6C6C6A7A7A7B5B5B5AFAFAFABABABDDDDDDD2D2D2C7C7C7FFFFFFFDFDFDEB
                EBEBECECECFAFAFAFFFFFFD4D4D4B8B8B8C0C0C0A9A9A9949494A4A4A49C9C9C
                BCBCBCAAAAAAC5C5C5C3C3C3A5A5A5B0B0B0AAAAAAA8A8A8DADADACFCFCFC5C5
                C5FFFFFFFDFDFDEBEBEBEBEBEBFAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEEBEBEBEBEBEBF9F9F9FFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCE9E9E9F3F3F3EEEEEE
                F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
                F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0EEEEEEEF
                EFEFF2F2F2EDEDEDEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEF
                EFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEF
                EFEFEFEFEEEEEEEFEFEFF8F8F8F4F4F4F2F2F2F3F3F3F3F3F3F3F3F3F3F3F3F3
                F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                F3F3F3F3F3F3F3F3F3F2F2F2F3F3F3F8F8F8F8F8F8F5F5F5F2F2F2F3F3F3F3F3
                F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F2F2F2F3F3F3F7F7F7}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 0
              TabOrder = 6
              OnClick = btnBoletosClick
            end
            object btnGerarFinanceiro: TBitBtn
              Left = 318
              Top = 11
              Width = 153
              Height = 30
              Caption = 'Gerar Financeiro [F5]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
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
                FFFF00FFFF00FFFF00FFFF00FFFF00FF035C08035C08035807025206024D0502
                4804014303014103014103014103014103014103014103014103014103014103
                014103014103013802013802FF00FFFF00FFFF00FFFF00FF9090909090908F8F
                8F8C8C8C8A8A8A88888886868685858585858585858585858585858585858585
                8585858585858585858585848484828282828282FF00FFFF00FFFF00FF05750E
                056B0C06781205750F04700D036C0B0368080264060263060263060263060263
                06026306026306026306026306026306026406026406014E04013402013802FF
                00FFFF00FF9A9A9A9797979B9B9B9A9A9A989898969696949494929292919191
                9191919191919191919191919191919191919191919191919292929292928A8A
                8A7F7F7F828282FF00FFFF00FF05750E0DA0280EAC2B0CA9230AA61E08A51A07
                A31505A11103A10D03A00C03A00C03A00C03A00C03A00C03A00C03A00C03A00C
                03A00C03A40C03970B024E04013802FF00FFFF00FF9A9A9AACACACB0B0B0AEAE
                AEACACACAAAAAAA9A9A9A7A7A7A6A6A6A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5
                A5A5A5A5A5A5A5A5A5A5A5A7A7A7A3A3A38A8A8A828282FF00FFFF00FF098817
                12AD3611AF330EAB2B0CAA260AA92109A71C07A51705A31304A10FFFFFFF03A0
                0C03A00C03A00C03A00C03A00C03A00C03A00C03A40C03A40C026406014103FF
                00FFFF00FFA2A2A2B3B3B3B3B3B3B0B0B0AEAEAEADADADACACACAAAAAAA8A8A8
                A7A7A7FFFFFFA5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A7A7A7A7A7
                A7929292848484FF00FFFF00FF0A8F1A16AD3D13AF3911AB320FAA2C0DA7270C
                A62209A41D08A31906A113FFFFFF039E0C039E0C039E0C039E0C039E0C039E0C
                039E0C03A00C03A00C026406014103FF00FFFF00FFA5A5A5B4B4B4B3B3B3B1B1
                B1B0B0B0AEAEAEADADADABABABAAAAAAA8A8A8FFFFFFA5A5A5A5A5A5A5A5A5A5
                A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5929292858585FF00FFFF00FF0B961E
                1AB04718B04316AC3B13AB3511AA3084D897B6E7C0FFFFFFFFFFFFFFFFFFC5ED
                C98CD99516AA20039E0C039E0C039E0C039E0C03A00C03A00C026306014103FF
                00FFFF00FFA7A7A7B7B7B7B6B6B6B4B4B4B3B3B3B1B1B1E9E9E9FCFCFCFFFFFF
                FFFFFFFFFFFFFFFFFFECECECB3B3B3A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5
                A5919191858585FF00FFFF00FF0C981F20B45220B4521CB14618AD3E14AC37FF
                FFFFEDFAEF48C25F0BA621FFFFFF41BF53EBF8EDFFFFFF2EB539039E0B039E0C
                039E0C03A00C03A00C026306014103FF00FFFF00FFA9A9A9BBBBBBBBBBBBB8B8
                B8B5B5B5B3B3B3FFFFFFFFFFFFCFCFCFACACACFFFFFFCBCBCBFFFFFFFFFFFFC1
                C1C1A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5919191858585FF00FFFF00FF0C981F
                29B85A2ABA5D24B6541EB24A19B142FFFFFF88D99D0FA92E0DA728FFFFFF0AA5
                1F7FD58CFFFFFFD8F2DA039E0D039E0C039E0C03A00C03A00C026306014103FF
                00FFFF00FFA9A9A9C0C0C0C1C1C1BDBDBDBABABAB7B7B7FFFFFFEAEAEAB0B0B0
                AEAEAEFFFFFFACACACE7E7E7FFFFFFFFFFFFA5A5A5A5A5A5A5A5A5A5A5A5A5A5
                A5919191858585FF00FFFF00FF0C981F35BD6636BF682DBA5E24B7561FB44DFF
                FFFF43C06713AB3510AA30FFFFFF0CA72581D791FFFFFFFFFFFF06A113039E0F
                039E0C03A00C03A00C026306014103FF00FFFF00FFA9A9A9C6C6C6C7C7C7C2C2
                C2BEBEBEBABABAFFFFFFCDCDCDB3B3B3B1B1B1FFFFFFAEAEAEE7E7E7FFFFFFFF
                FFFFA8A8A8A5A5A5A5A5A5A5A5A5A5A5A5919191858585FF00FFFF00FF0C981F
                47C57448C57635BD6625B75825B7584BC77623B55016AD3E13AC37FFFFFF3DBD
                59EDFAEFFFFFFFFFFFFF08A31906A015059F1003A10D03A00C026306014103FF
                00FFFF00FFA9A9A9CFCFCFCFCFCFC6C6C6BEBEBEBEBEBED2D2D2BCBCBCB4B4B4
                B3B3B3FFFFFFC9C9C9FFFFFFFFFFFFFFFFFFAAAAAAA8A8A8A7A7A7A6A6A6A5A5
                A5919191858585FF00FFFF00FF0C981F58CB8259CB8441C16E29B85A29B85A22
                B5541CB24E54C77999E0B0FFFFFFFFFFFFFFFFFFFFFFFFEDFAEF0AA52009A41B
                07A31605A31304A10D026406014203FF00FFFF00FFA9A9A9D7D7D7D7D7D7CCCC
                CCC0C0C0C0C0C0BCBCBCB9B9B9D4D4D4F1F1F1FFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFACACACAAAAAAA9A9A9A8A8A8A7A7A7929292858585FF00FFFF00FF0C981F
                64CE8B66D08E47C5742DBA5E2DBA5D45C573CEF0DAFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFEDFAF04AC2650DA7270BA62109A41D07A51806A113036909024804FF
                00FFFF00FFA9A9A9DBDBDBDDDDDDCFCFCFC2C2C2C2C2C2CFCFCFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCFAEAEAEACACACABABABAAAAAAA8A8
                A8949494888888FF00FFFF00FF0C981F6BD0906DD3954DC67830BB602EBA5FC0
                EDD1FFFFFFFFFFFFFFFFFFFFFFFFBBEACB6CD08B1EB14311AA330FA92E0DA728
                0BA6230AA71F08A51A046E0C025005FF00FFFF00FFA9A9A9DFDFDFE0E0E0D2D2
                D2C4C4C4C3C3C3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEDFDFDFB9B9B9B1
                B1B1B0B0B0AEAEAEACACACACACACAAAAAA9797978B8B8BFF00FFFF00FF0C981F
                6FD39573D49852C77D34BC6434BC64FFFFFFFFFFFFEFFAF365CF8CFFFFFF1CB2
                4E18B14716B04114AD3B12AD3510AA300EA92A0CAA260AA92105740F035807FF
                00FFFF00FFA9A9A9E1E1E1E2E2E2D4D4D4C6C6C6C6C6C6FFFFFFFFFFFFFFFFFF
                DCDCDCFFFFFFB9B9B9B7B7B7B5B5B5B3B3B3B3B3B3B1B1B1AFAFAFAEAEAEADAD
                AD9999998F8F8FFF00FFFF00FF0C981F73D39678D59D58CB8238BF683CC06BFF
                FFFFFFFFFF92DEAF20B452FFFFFF1FB2501DB250FFFFFF38BF6216AD3E13AC38
                11AB320FAC2D0DA728067A11035F09FF00FFFF00FFA9A9A9E2E2E2E5E5E5D7D7
                D7C8C8C8CACACAFFFFFFFFFFFFEFEFEFBBBBBBFFFFFFBABABAB9B9B9FFFFFFC8
                C8C8B4B4B4B3B3B3B1B1B1B1B1B1AEAEAE9C9C9C929292FF00FFFF00FF0C981F
                76D49980D8A163CE8A3EC06C48C575CAEFD8FFFFFFA6E5BF29B85AFFFFFF23B5
                555ACB83FFFFFF4AC4751AB04716AF4014AD3B12AD3510AA3008801604680AFF
                00FFFF00FFA9A9A9E3E3E3E7E7E7DBDBDBCBCBCBCFCFCFFFFFFFFFFFFFF7F7F7
                C0C0C0FFFFFFBCBCBCD8D8D8FFFFFFD0D0D0B7B7B7B5B5B5B3B3B3B3B3B3B1B1
                B19F9F9F959595FF00FFFF00FF0C981F79D59C87DAA772D39541C16E48C57556
                CA81D5F3E1FFFFFF9AE1B5FFFFFF8CDCAAEFFAF3FFFFFF74D3971DB2501AB049
                17AF4215AF3E13AC370A871A056F0CFF00FFFF00FFA9A9A9E5E5E5EAEAEAE2E2
                E2CCCCCCCFCFCFD6D6D6FFFFFFFFFFFFF2F2F2FFFFFFECECECFFFFFFFFFFFFE2
                E2E2B9B9B9B7B7B7B5B5B5B4B4B4B3B3B3A3A3A3989898FF00FFFF00FF0C981F
                78D5998CDCAA87DAA558CB8252C77D4BC57742C2707FD7A092DEAFFFFFFF92DE
                AF8CDCAA6BD1922BBA5C1FB2501DB2501AB24B18B14616AF400A8B1D05780DFF
                00FFFF00FFA9A9A9E5E5E5ECECECEAEAEAD7D7D7D4D4D4D1D1D1CDCDCDE7E7E7
                EFEFEFFFFFFFEFEFEFECECECDFDFDFC1C1C1BABABAB9B9B9B8B8B8B7B7B7B5B5
                B5A4A4A49B9B9BFF00FFFF00FF0C981F6FD39589DCA993DEAF8CDCAA86DAA57F
                D7A075D4986BD0905ECC87FFFFFF46C47337BD662BBA5C23B5551FB2501DB250
                1CB44E1CB44E19B1490C932206810FFF00FFFF00FFA9A9A9E1E1E1ECECECEFEF
                EFECECECEAEAEAE7E7E7E3E3E3DFDFDFD9D9D9FFFFFFCFCFCFC7C7C7C1C1C1BC
                BCBCBABABAB9B9B9B9B9B9B9B9B9B7B7B7A7A7A79E9E9EFF00FFFF00FF0C991F
                62CE8B7AD79F89DCA990DDAD90DDAD8CDCAA86DAA57AD79F6FD39560CE894FC7
                7B3FC16E2FBB6325B8591FB6551EB5531CB4511EB5531CB5520E9826078911FF
                00FFFF00FFAAAAAADBDBDBE5E5E5ECECECEEEEEEEEEEEEECECECEAEAEAE5E5E5
                E1E1E1DBDBDBD3D3D3CBCBCBC4C4C4BFBFBFBBBBBBBABABAB9B9B9BABABABABA
                BAAAAAAAA1A1A1FF00FFFF00FF0C991F17AB4060CE896ED19278D59979D59C79
                D59C74D3976DD19263CE8A56C98048C5753ABF682DBA5D24B7561FB5521DB250
                1CB44E1CB45118AD44099518078911FF00FFFF00FFAAAAAAB4B4B4DBDBDBE0E0
                E0E5E5E5E5E5E5E5E5E5E2E2E2E0E0E0DBDBDBD6D6D6CFCFCFC8C8C8C2C2C2BE
                BEBEBABABAB9B9B9B9B9B9B9B9B9B5B5B5A6A6A6A1A1A1FF00FFFF00FFFF00FF
                0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C98
                1F0C981F0C981F0C981F0C981F0D98200C981F0C981F089215089215FF00FFFF
                00FFFF00FFFF00FFA9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9
                A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9AAAAAAA9A9A9A9A9A9A5A5
                A5A5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 0
              TabOrder = 7
              OnClick = btnGerarFinanceiroClick
            end
            object btnBoletoEmail: TBitBtn
              Left = 626
              Top = 11
              Width = 153
              Height = 30
              Caption = 'Enviar E-Mail [F7]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                F6060000424DF606000000000000360000002800000018000000180000000100
                180000000000C0060000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFA47874A47874A47874A47874A47874A4
                7874A47874A47874A47874A47874A47874A47874A47874A47874A47874A47874
                A47874A47874A47874A47874A47874FF00FFFF00FFA47874BE9281F0C39BFFD1
                A2FFD1A1FED1A1FFD1A2FFD1A2FFD1A1FFD1A1FFD1A2FFD1A1FFD1A1FFD1A1FF
                D1A1FFD1A2FFD1A2FFD1A2FFD1A2FFD2A2F0C39ABE9281A47874FF00FFA47874
                E2BA9CB98E81F9D2ABFFD7ADFED7ADFFD7AEFFD7ADFFD7AEFED7ADFFD6ADFED7
                AEFED7AEFFD7ADFFD7AEFFD7ADFED7ADFFD7AEFFD7ADFAD2ABB98E81E2B99CA4
                7874FF00FFA47874FEDEBCD0A996C9A191FFDEBBFFDEBCFFDEBCFFDEBCFEDEBC
                FEDEBCFFDEBBFFDEBCFEDEBCFFDEBCFEDEBCFEDEBCFFDEBCFFDEBCFFDEBCC8A1
                91D0A996FEDEBCA47874FF00FFA47874FEE6CCFCE3CABE988EDCBCAAFEE6CBFF
                E5CBFFE6CBFEE6CBFEE5CCFFE5CCFFE5CCFFE6CBFEE5CCFEE6CCFEE6CBFFE5CB
                FFE5CCDCBCAABE988DFDE3C9FFE6CBA47874FF00FFA47874FEEDDBFFEDDBF4DF
                D0B58E87EED7C7FFEDDBFFEDDBFEEDDBFFEDDBFEEDDBFFEDDBFEEDDBFEEDDBFE
                EDDBFEEDDBFEEDDBEDD7C8B58E87F3DFCFFEEDDBFEEDDBA47874FF00FFA47874
                FEF4E9FEF4EAFEF4E9E5D2CAB6918CF8ECE3FFF4EAFEF4EAFEF4EAFEF4E9FEF4
                EAFEF4E9FEF4EAFEF4E9FEF4E9F9ECE3B6918CE6D2C9FEF4E9FEF4EAFEF4E9A4
                7874FF00FFA47874FEFAF5FEFAF6FEFAF5FFF9F6D2BAB6C5A7A3FEFAF6FEFAF6
                FEFAF5FEF9F5FEFAF6FEFAF5FEFAF6FEFAF5FFFAF6C5A7A3D2BBB7FEF9F6FEFA
                F6FEFAF5FEFAF5A47874FF00FFA47874FEFEFEFEFEFEFEFEFEFEFEFEFDFCFCBF
                A09ED8C5C4FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFED6C3C1C0A29F
                FDFCFCFEFEFEFEFEFEFEFEFEFEFEFEA47874FF00FFA47874FEFEFEFEFEFEFEFE
                FEFDFCFCD4BFBEBE9F9CAD8582AD8582AD8582AD8582AD8582AD8582AD8582AD
                8582AD8582D0B9B7FDFCFCFEFEFEFEFEFEFEFEFEFEFEFEA47874FF00FFA47874
                FEFEFEFEFEFEF4F0EFBFA09DC4A7A5F7F4F4FEFEFEFEFEFEFEFEFEFEFEFEFEFE
                FEFEFEFEFEFEFEFEFEFEF7F4F4C4A7A5BFA09DF4F0EFFEFEFEFEFEFEFEFEFEA4
                7874FF00FFA47874FEFEFEE4D8D6B48F8CD9C6C5FEFEFEFEFEFEFEFEFEFEFEFE
                FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFED9C6C5B48F8CE4D8
                D6FEFEFEFEFEFEA47874FF00FFA47874D3BEBCB89693BEBEBEFEFEFEFEFEFEFE
                FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFE
                FEFEFEEEE6E5B89693D3BEBCFEFEFEA47874FF00FFA47874B59D9EB8ECECBEBE
                BEFFFFFFFCFFFFFBFFFFF8FFFFF8FFFFF3FFFFF3FFFFF3FFFFF5FFFFF5FFFFF7
                FFFFF8FFFFF7FFFFF3FFFFEDF8F8DCE8E8C5C7C7C3B1B1A47874FF00FFA47874
                B9AAADBAFEFFBEBEBEFEFFFFFCFFFFFCFFFFFCFFFFFFFFFFFFFFFFFFFFFFFCFF
                FFF2F9F9DFE6E7CFD8D9C6CCCDBFC4C5BEBFBFBCBFC0B5C0C4AFBEC3B6A6A8A4
                7874FF00FFFF00FFA47874C8ABABBEBEBEFFFFFFFFFFFFFFFFFFEEF0F0D9DFE0
                CCD2D3C2C9C9BCC0C1BCBEBFB6BFC1ACC0C5A0C0C996C0CE8CC2D881C9E792BC
                D4B99BA0A47874FF00FFFF00FFFF00FFFF00FFA47874D3ABAABFC4C5BDC9C9BE
                BEBEB8C6C8AFC9CBA5CDD299D5DA8FDCE387E1ED88E1F08ADEF08BDCF189E0F9
                87E0FDA7BFD0A47874A47874FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA478
                74AC8D8BAEC6CA8BF4FC85F8FF8AEFFB8BF0FC8BF2FD8DF3FF8DF4FF8EF1FE8F
                EDFD89F0FF90E3F7AFBBC6A47874FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFA47874C1AAAB9DDCE285FFFF8BF8FF8DF3FF8DF3
                FF8DF3FF8AF7FF87FAFF9ED6E2C1A8ABA47874FF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA47874A47874ADC9CD
                90F0F887FCFF87FCFF88FAFF8EF2FCADC9CDA47874A47874FF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFA47874A47874B1C0C3AACACFB2BFC1A47874A47874FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA47874A47874A47874FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              Spacing = 0
              TabOrder = 8
              OnClick = btnBoletoEmailClick
            end
            object btnEmailCobranca: TBitBtn
              Left = 780
              Top = 11
              Width = 153
              Height = 30
              Caption = 'E-Mail Reaviso[F9]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                F6060000424DF606000000000000360000002800000018000000180000000100
                180000000000C0060000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFA47874A47874A47874A47874A47874A4
                7874A47874A47874A47874A47874A47874A47874A47874A47874A47874A47874
                A47874A47874A47874A47874A47874FF00FFFF00FFA47874BE9281F0C39BFFD1
                A2FFD1A1FED1A1FFD1A2FFD1A2FFD1A1FFD1A1FFD1A2FFD1A1FFD1A1FFD1A1FF
                D1A1FFD1A2FFD1A2FFD1A2FFD1A2FFD2A2F0C39ABE9281A47874FF00FFA47874
                E2BA9CB98E81F9D2ABFFD7ADFED7ADFFD7AEFFD7ADFFD7AEFED7ADFFD6ADFED7
                AEFED7AEFFD7ADFFD7AEFFD7ADFED7ADFFD7AEFFD7ADFAD2ABB98E81E2B99CA4
                7874FF00FFA47874FEDEBCD0A996C9A191FFDEBBFFDEBCFFDEBCFFDEBCFEDEBC
                FEDEBCFFDEBBFFDEBCFEDEBCFFDEBCFEDEBCFEDEBCFFDEBCFFDEBCFFDEBCC8A1
                91D0A996FEDEBCA47874FF00FFA47874FEE6CCFCE3CABE988EDCBCAAFEE6CBFF
                E5CBFFE6CBFEE6CBFEE5CCFFE5CCFFE5CCFFE6CBFEE5CCFEE6CCFEE6CBFFE5CB
                FFE5CCDCBCAABE988DFDE3C9FFE6CBA47874FF00FFA47874FEEDDBFFEDDBF4DF
                D0B58E87EED7C7FFEDDBFFEDDBFEEDDBFFEDDBFEEDDBFFEDDBFEEDDBFEEDDBFE
                EDDBFEEDDBFEEDDBEDD7C8B58E87F3DFCFFEEDDBFEEDDBA47874FF00FFA47874
                FEF4E9FEF4EAFEF4E9E5D2CAB6918CF8ECE3FFF4EAFEF4EAFEF4EAFEF4E9FEF4
                EAFEF4E9FEF4EAFEF4E9FEF4E9F9ECE3B6918CE6D2C9FEF4E9FEF4EAFEF4E9A4
                7874FF00FFA47874FEFAF5FEFAF6FEFAF5FFF9F6D2BAB6C5A7A3FEFAF6FEFAF6
                FEFAF5FEF9F5FEFAF6FEFAF5FEFAF6FEFAF5FFFAF6C5A7A3D2BBB7FEF9F6FEFA
                F6FEFAF5FEFAF5A47874FF00FFA47874FEFEFEFEFEFEFEFEFEFEFEFEFDFCFCBF
                A09ED8C5C4FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFED6C3C1C0A29F
                FDFCFCFEFEFEFEFEFEFEFEFEFEFEFEA47874FF00FFA47874FEFEFEFEFEFEFEFE
                FEFDFCFCD4BFBEBE9F9CAD8582AD8582AD8582AD8582AD8582AD8582AD8582AD
                8582AD8582D0B9B7FDFCFCFEFEFEFEFEFEFEFEFEFEFEFEA47874FF00FFA47874
                FEFEFEFEFEFEF4F0EFBFA09DC4A7A5F7F4F4FEFEFEFEFEFEFEFEFEFEFEFEFEFE
                FEFEFEFEFEFEFEFEFEFEF7F4F4C4A7A5BFA09DF4F0EFFEFEFEFEFEFEFEFEFEA4
                7874FF00FFA47874FEFEFEE4D8D6B48F8CD9C6C5FEFEFEFEFEFEFEFEFEFEFEFE
                FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFED9C6C5B48F8CE4D8
                D6FEFEFEFEFEFEA47874FF00FFA47874D3BEBCB89693BEBEBEFEFEFEFEFEFEFE
                FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFE
                FEFEFEEEE6E5B89693D3BEBCFEFEFEA47874FF00FFA47874B59D9EB8ECECBEBE
                BEFFFFFFFCFFFFFBFFFFF8FFFFF8FFFFF3FFFFF3FFFFF3FFFFF5FFFFF5FFFFF7
                FFFFF8FFFFF7FFFFF3FFFFEDF8F8DCE8E8C5C7C7C3B1B1A47874FF00FFA47874
                B9AAADBAFEFFBEBEBEFEFFFFFCFFFFFCFFFFFCFFFFFFFFFFFFFFFFFFFFFFFCFF
                FFF2F9F9DFE6E7CFD8D9C6CCCDBFC4C5BEBFBFBCBFC0B5C0C4AFBEC3B6A6A8A4
                7874FF00FFFF00FFA47874C8ABABBEBEBEFFFFFFFFFFFFFFFFFFEEF0F0D9DFE0
                CCD2D3C2C9C9BCC0C1BCBEBFB6BFC1ACC0C5A0C0C996C0CE8CC2D881C9E792BC
                D4B99BA0A47874FF00FFFF00FFFF00FFFF00FFA47874D3ABAABFC4C5BDC9C9BE
                BEBEB8C6C8AFC9CBA5CDD299D5DA8FDCE387E1ED88E1F08ADEF08BDCF189E0F9
                87E0FDA7BFD0A47874A47874FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA478
                74AC8D8BAEC6CA8BF4FC85F8FF8AEFFB8BF0FC8BF2FD8DF3FF8DF4FF8EF1FE8F
                EDFD89F0FF90E3F7AFBBC6A47874FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFA47874C1AAAB9DDCE285FFFF8BF8FF8DF3FF8DF3
                FF8DF3FF8AF7FF87FAFF9ED6E2C1A8ABA47874FF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA47874A47874ADC9CD
                90F0F887FCFF87FCFF88FAFF8EF2FCADC9CDA47874A47874FF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFA47874A47874B1C0C3AACACFB2BFC1A47874A47874FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA47874A47874A47874FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              Spacing = 0
              TabOrder = 9
              OnClick = btnEmailCobrancaClick
            end
            object dbedtFC_TOTAL_BORDERO: TcxDBCurrencyEdit
              Left = 957
              Top = 20
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'FC_TOTAL_BORDERO'
              DataBinding.DataSource = DMBorderoCobranca.dsTB_BORDERO_COB
              Enabled = False
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Style.BorderColor = clWindowFrame
              Style.BorderStyle = ebsFlat
              Style.Color = clCream
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlue
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.HotTrack = True
              Style.Shadow = False
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowFrame
              StyleDisabled.Color = clCream
              StyleDisabled.TextColor = clBlue
              TabOrder = 10
              Width = 106
            end
          end
          object pnlTituloItens: TPanel
            Tag = 50
            Left = 2
            Top = 76
            Width = 1186
            Height = 33
            Align = alTop
            Alignment = taLeftJustify
            BevelInner = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 3
            DesignSize = (
              1186
              33)
            object lbl57: TLabel
              Left = 55
              Top = 5
              Width = 134
              Height = 23
              Align = alLeft
              Caption = '   Visualizando:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ExplicitHeight = 19
            end
            object lbl60: TLabel
              Left = 300
              Top = 5
              Width = 5
              Height = 23
              Align = alLeft
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ExplicitHeight = 19
            end
            object img4: TImage
              Left = 893
              Top = 8
              Width = 18
              Height = 18
              Anchors = [akTop, akRight]
              Center = True
              Picture.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
                0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
                91494441546843CDDA09588FE9FA077095286B732C236B0989C9321185B1946D
                2CA71963CB6499610A59B294A4929CB2A610598A9A21AA115AFC434914095151
                4A44A5B4EFFBF13DF7F3FCDEDF12329899F33FF7757DAEDFF63ECF7BDFF77BBF
                BFBAA4D9DF1947D04C81115EFEEF0625A9480C890B0924B12493D40BD873F61E
                FB8C1DC38E551496FFFF84C79B66F26416F1252594103E115BE34B66117961DB
                FF4E1CAC919F72B0563E9E40CCBD4E4EAA5E0E876435C8E130D70C87FF2DE5C1
                BCE1E2C91461FBBF2FF6952B0C22E1AEE50A70AD68CCAD521E07AA14E153AD85
                73B586B8583B0DA1B5B311543B037EB57AF8AD560B9E35AA54AC020ED4D0B184
                1A216980D08470324838DD5F1BBB0B9BCFD95DD4BC92600F532CE252A204BF8A
                4988ABDD838CFA30BC6CB886E70DA148AD0FC0A3BA9388AF3BC0DDA975464CAD
                2D226A57E25CF5141CABEC09B78AE6EF3481549239C269FF7C38E72ACA1107F2
                C6F9B522760876E52B23B86C095ED44522B7FE1EF7BAE10132EB6F20BBFE1615
                7305697517F1B8F6341ED41EC5DD9A7DB85DED84A8AACD08AF5A8DE00A630494
                4FC1A1D2AED85BA2C89BB1B74441EC0D717029559013D2F8BC70CC6C294F4E6D
                CF6C89ED992DB03D4BC4336F04526B8250509F2C51D8F004450D4F91579F8857
                F571BCB0A7B5979052F33B12AABD71AFEA30622BF7E166A523AE555823B46C19
                2E941AE34CE91478160D854BBE0A76E6376F645741F353E4F36F70FB674A8E04
                5BC59E2BC13F6F019E5547E055ED7DE4D7A5A0AC218BBC42F9BF7350DCF00CF9
                F58F9153178F97B5D17856138E27D54148AA3A8B07952770B7E2306E95EF4154
                9923C24A2C1052FC0BFC8B7EC06F0513712C4F07FB723BC3E995A2540EE728A4
                F3696193A23CD7E689F21B822DC436B51542F2D6E359D57564D788922FA5E465
                A3A2E1354AEA5FA0A02E15B9B589C8AAB9838CEA28A4558521B9F23C122A7C11
                5F7E12D1A52E882CD98E4B8516B858688AB37973E09D3B09477286C125AB17B6
                BD68C939BEE4DE90B9425A1F175689AD86902AABA45660369133598BF1A0D40F
                8FCB83915E4945545311B5A9D4FD5C9453E24C31255F58978E1C4A3EBB86AE42
                F56D3A36124F2A2F21A93C100FCBCEE06EE949DC2876C1B5422784E4AF47C0EB
                25F0CB5D08EF573371346B145C5F0C84F3F32EB07BAA04FB74892A9A8421427A
                7F1CEBEFB78EDA70BF3536C48BB8A719E2768117E28BFDF0A834044FCBAF23AB
                2A9E1750509B8EC2DAE728AE7B8192BA2CFEFA754D32726A1291597D0FCF2B63
                90561181E4F25024955DA0269CC5AD220F84E73B232CCF0EE77356E14CF6229C
                783913873246636FFA40EC7AAA09FB275F80A640EA89729490DE87634D6CDB99
                6B63DB82BBD316B6F1BD71F5D55EC4E479E17EA11F924A429056761DE9E5D1C8
                A94A426E7532F26A52B9829A74FE3ABF268D8A48C1ABAA04BCACBC8B6715D148
                2D8F404A5918924A2F22AEC81BD7F3DD7029C71EE7B25623206B257C3216E0E8
                F3A9704D1B09E7144D3826ABC33AA90D6812444493305348F3FDB1F2463B8595
                37DB3D32BFD90E5C743B9C7E6A8EF06C372EFA35DD8805FE482CA2AB50168DE7
                E5B17851710F99950F902D2EA63A8D1E53E8358D5165027D4EDF4824BD9CAE04
                159E507C11F78BFC11937F1C577276E162A635FC32CCE19DFE230EA77E0B9764
                3D6C4FEC0F87040DD83CEC029A06C84CC323D2F42F87A611ED8D4DAFB58799C0
                E6B6367E4FDF82A00C275CC9DC8F1B3927B8B83C7F3C2ABA8CE4E208A496DCC0
                D352FADE2F8FC3CB0A2AA432095995740353F2395529FC9115C98A4D2BBB89C4
                E250DC2B08C0CDD79E08CBDA8DF32F6CE0FBCC1C5EA926704F9E865D49A3E010
                3F00B6F7FBC0E6BE1AD6DD51914C8305D7C65848F7DDF8394C25F0E7CB2A582A
                D8113719FEA9B6B890EEC485BDD88FA8EC93DCBD3C9AE7FC502416522145D790
                5A7C13E9A5B1C828BB8FE7657455CA13F0ACF40ED24AA291527C9D0ABE82D8D7
                6710997D1461992EB898E148CDD90CBFA71BE093BA1C1E8FE6C32D713A76C48F
                866DDC4058C7F68555AC3AD6DF52954CC32A914021DDC6F16360076593F31D2A
                4D2E7400B3F0E23FB028B8039C62A6E1CC633B9C7BE28CC054675C7A76005732
                8EE0F62B7FC4E55E407C1E15917F15C985D791567C0B29453710F73A1031AF7C
                119BE38F84FCCB4828B88C44C25E476679E252C63E9C7BBA15A752D6E1F8A3A5
                F0485C884309C638F0701676DE9B08BBDB3A587F431D16377A607554172C8F54
                8159647B7AE42A89B290B634E6F9759C4930CFBF23E68B0588D8841BE054823D
                021EEFE042520F222CFD28C29F7B23EA852F62327F474C560002929D70F2E106
                9C7DBC0D4169AE08CFF0E2EFDFCA1661AF83D35DE19FE2009FA4F538F260195C
                EFCE8573EC54D8458F82659436365C1F807591FDB0E65A6FAC8AE88915E1AA58
                76E50B2CBDA2428F12EFDECC3F9CEA7484E087D39D305BCC57640EB108D187CF
                037BFC4AFC127722F0F13E043F3984B0344FFEDEDEE8853870DB149EF736C237
                D11117525C7125DDEB1D179FB8E24C9223BCE237C2FD8E2976C7CCC7B6EBD3B0
                297C0CD6840DC2B260752CBCD009BF84A8E39750752C0DE98EC5411DB128884D
                84C8E2E07F1C11D29686D1C9CE57098CBC3BE33B311F91EF0566813A70BFB506
                DEF7B6C2F7A133FC13F7E05FD78C617379069C228DE11A6D8A637736E2D40347
                2EF0919BC863379C179C7EE8C81DBFBB11FB6F9962C70D63D8874FC7C6FFFB06
                E6C183F153A03AF8249005015F92CE1C9B0463A9AB42DAD29871ECCB4704338E
                8BCC643CDFE2F5254C4E0F805BD42A78DCB6C286A0C9587D7E1C3685CE80F5A5
                1970BC6A0C972833FACC12BFDEDFDEC86F62F1DB7124D612FB6E9AC12942543C
                63113C1666E78760A15F6FF049206C0AE6F876964C039B04C163216D694C3DA4
                5A4C30F5B02A661CE941BAE35B0F556E1AD705D38E88CC39D107F37DB430E764
                5F2C39AD03F380F1B00A9A0187B005DC9E6BCB7128DA923BCCC434B63772391C
                AF2CE058F1AC094BFDBE86F1690DF029104826419806F1249062216D514C74EB
                DA8A80DBDF15461EFDF0CBA9F1303EA183A9EE3D30F940579183225318F7AE98
                754C13263EC361766602969F1D8F0D81FF847D8809EC434DB0EBEA0AA9F015D8
                CD2DE7B65EFA91B3BC309317CFB046CCF5EE033E05621F9E865642FACD9A8DDF
                D3AD0D01B7B71BA6EEEF83653E13B1ECD78930FD6D32E61D1B8E49AEBD60B0AF
                1B67C8B88AFCF3707F187BEA52C113380B7F2358041861CB4513A92013D88A05
                9B60DDEF469C99EF045E3C6B026B069F0019DFD23448C84E82681ADA08E98B62
                8C73F73282313BBA63C26E75981C1B0793E3E3B0E4C42498FA4CC332EFA9F8FE
                900EC6EEEA8E71CC6EA969FBB530F7A82E7E3A69C0AD3E63D4D85923AC11F313
                59FAAB0135C88017CF9AC09A219902C1249A0609F114889409694B437F5B8F14
                027DC71E18B5BD27E6BA8F81B1078D1159746C1237DD752846FFAB8788536353
                5CB4F083BB2EB7C8D3108B6579196289D80991D91EBA984358F1E24648A64030
                81A641C285AEBE548A90B634746D7B4510E8DAF5C208327D8F2E66B97DC3CD3B
                68803907C641CFA117466EED093DC6A13156FCC49D03B8EFF68F90F89E39D0D8
                2C3279CF004EB6097C02647C43D320B1B33BC64A4508694BE3EB4D6A5E045F5B
                AB41878C75D0C6F45DA338A3BD6331C9691886D9A871C3992D8DF1E205139CBE
                82812C67B18130D821F2BE46F0099045D3C027824F45235E42DAD218B45E7D36
                C1A00DEA184C74ADFBC3C051979BEA341A2336F7C7104B756E2863D5182F5E4C
                6882D848BB7ED013B397D267B64A8D72E8DBA8116C1224ECE9EA733D99D942DA
                D218B0BA775B5233604D6F0C14E86F1E8A71762330CE7604B42D34F095456F4E
                9B59D7182F5E4C6802336C932686596B6294ADB6889DD4E8B78CD8D28F133742
                B6093A9BE9EA8BD490B642DA8D437385462881E64A0DF42783D66841CF6A1874
                2D87A2BF39BD47B49855EFA2E2A5A8F8A1EBFB73BA5683A0BB6910BED9325CC4
                566A2C6327A567A3CDE9586972E226701BE9EA8B840AE9BE1B9A2BFAFC4420D6
                7F655FE8AC1B82C16BBF92BCD7342A5CA0BD5A0BDA54BCCEFAC1D0DFA4CB8DB3
                1D2D315ECCAEB1D19B8773C32D0761C83A5103C4D330702D5D7D919F8574DF0D
                4AA40549974D6C80B926BE5AA52579FD47B4570FE058E17A562330D6660C37D1
                DEE00F8DB519CDE959E9D2FAC1BC090C9B06CE5C239DB410D27D7F5012F3DF4E
                8A5D89B7DF6BCA87929FBEFDDB26498B10AD61EBD93E6F356FBE9066D34107C9
                91BB328B3E5A53C98B93FC7E875193640B912D42A60096D3C7FD5B291DA84FEA
                84851FE57DA3F376F2F3F7CE6DD2FB8A18B17198787F968BBE90DEC7052D3013
                167F94F7252F2E409CFC22379326C916C1D619DA4DA0F91F28DEDF4C48EBD382
                16BA8B13FC234D75FFEDE497B9FFFC8EF715316CFD50F1DEEE423A9F1EB45891
                84091B7DD0C714C092353FB2FC1DE222C4058CB1D617EFCBCEFDE7FE18C83620
                1EC2864DFA94022CBCD64AC816306FCF1C8CDA3452BC273BE75FF7974CDA6C05
                79EF8DFDA9C96FF2B1941017B178FF428CB41CCEF663E758219CF6AF898E1D3B
                CA2B2B2BB7D058A466D86FB946826CF262ECEBEE73AEC0720F534C7198C87F60
                B2BD3516AA192A2929B568D5AAD59FFF03B99A9A9A7CF3E6CD95E829FBE5E90B
                D24941495E556D7ECFB5FDCC34B2DF57C4F00D5FE39BCDA33F58C04A62B26F01
                4F9C7DD3B0BDD89E6C6F760EE15C6DE5E5E5953A77EEFCF9855017D88FEDD644
                8574245D4877A2D6B2438B816A737B6CEBB3B4771C25DF205B8896793F0C59AB
                0DDD0D3AFC86645F898676E37961FA7485D8C8B1356C2DDB83EDC5F614F666E7
                60E762E76C2D2727D7921E3F2FFAF4E923D7A2450BB681E40A104911448368B6
                516FADD7E3BB6ED61A8BD52EF55DDA3BB19FA9462E8D83A428F69CBDC73E63C7
                B063D91AB656D8433679C91550505050525555FDF3A3D4A54B17F9D6AD5B2BD2
                38295347C4C5B02E7D49D865EF467A1296486FA221AF28D7A7FDC076BA0C7BCE
                DE133E63C7B063D91AB696EDC1F6627BB6A3A45BB17B404545E5EFFBEF079D3A
                7592A39B5A4191828A6A492755A6796D4DDA90B65464FB26B0CFD831EC58655A
                D792ED41CD694EFEBBFF5FE27F239A35FB0F46367911F3CB50AC000000004945
                4E44AE426082}
              Proportional = True
              Stretch = True
            end
            object lblAberto: TLabel
              Left = 915
              Top = 11
              Width = 40
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'ABERTO'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object img8: TImage
              Left = 1055
              Top = 8
              Width = 18
              Height = 18
              Anchors = [akTop, akRight]
              AutoSize = True
              Center = True
              Picture.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                72650041646F62652046697265776F726B732043533571B5E3360000032B4944
                4154384F6D925D28F37114C7FFCB6E76B1D2A356E4D69D0BB951AE45796D26B2
                9277B591B791B7212143489A10851B170899970B89BC2569CF104F8C301461A4
                9194EF73CEAFFCDBF3B0FAEE777EBFFDCEE77CCFF94D02F0A3DEDFDFD5373737
                DAABABAB72D6F5F5B596A4FEE92EEBDBC1D9D999FFF1F1B185D63F2E97EB9592
                4140D0CAF11F8A2D4F4F4FFEFFE7FDB3D9D9D9D192DC878787B8BDBDC5F3F3B3
                D0C3C383D81318A7A7A7703A9D6E92D63B570E969797B5241C1C1CC0E3F1E0F3
                F313D41E5E5E5EF0F8F82883C82D1C0E07EC763B4B86892F9BCD16303535F5BA
                B1B181FBFB7B91CC90B7B7371974777787F3F3731C1D1D61777717EBEBEB585B
                5B7BDDDADA0A9041232323D6F1F171704B7C99AB733243586EB75B9CD1DCB0B7
                B787CDCD4D2C2D2D616161018B8B8B5601B25AAD9ADEDEDE8B818101F1E3FEFE
                3E4E4E4E707979C9B31033A1571367EC6475755500A6A7A7C1C549179393931A
                A9B5B555DFD6D6F661B158402BE850D89E9D9D1509DBDBDB621E0C595959C1CC
                CC0CA8030C0E0E62686888F5313C3CAC976A6A6ACC75757520201A1A1A505F5F
                8F96961690538C8D8D09E0DCDC1CE6E7E73131312120DDDDDDE8E8E840575797
                884966A9A8A8C85452520276D4D9D989EAEA6A984C26D4D6D68A3DB58DBEBE3E
                F4F7F7A3A7A707CDCDCDE0C25CB4B1B151A8A9A9C924E5E4E444E6E6E67A38D9
                6C36233F3F1F46A351AC5404E5E5E5A8A8A84055559588F95E5959997C5E5959
                E921454A5AAD56999A9AFA3B232303797979484B4B437A7A3A32333385B2B3B3
                65283B67487171B13863151414D8B3B2B294E2F91312128C242426260AE9743A
                24252521252545800A0B0B851376C16220BBE6E254D420FF8FC2C3C395313131
                761262636385E2E2E2909C9C2C83BEDAA336505A5A0A1A0917B38786862A6510
                8B9203494E6F10B52CDAE57678B8FC9A3458D11A39779281C0AF7C19C48A8A8A
                D2444747DB18141F1F0FBD5E0F83C1205C30A4BDBD5DB448105B7070B0C63B57
                0E542A95441F2549151616A68B888818A5561D64DF450FE0A25938E861464342
                42747C87EF2A148AEF20969F9F9F80C93F4AD22F5F5FDF201F1F9F208EBDCE95
                6AB55AF1B50720FD0589EB4C83E89D66B70000000049454E44AE426082}
              Proportional = True
            end
            object lbl58: TLabel
              Left = 1077
              Top = 11
              Width = 39
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'BOLETO'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object img5: TImage
              Left = 967
              Top = 8
              Width = 18
              Height = 18
              Anchors = [akTop, akRight]
              Picture.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
                0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
                69494441546843D5DA09589565DA07F007148F2BC7298D3ADAC95CC22F3CA665
                4E8E68595A2A8EE3E4652A8ECE94D6407D5A4D6964A4B9418AA622E22E2A8880
                E08228A08880B2AFCA8E22FB228BAC0750ACFFDCCFBB1C5E495472E6FB66EEEB
                FA5DE770CEFB3ECF7DDFCF7D8E5C17B27F7924C0840C2463C92C097FCE5F3391
                AEFA0F8AF85F54642A25B78BE4937B041DE0EFF16BF8B5FC1E95B4CAFF435CB9
                A36391773C491D018BBADB26BAB54D0C770F2C56F633589C411D15EF4974D2AA
                FF0711DAA8256E2C547F8F5DD2C320ACA94D38D72C8A905C6E6973454685F3E2
                23EFDC236E54BC56DAE5DF1081355DC81A1654D3CC826A21086EA30AA9874554
                23A626E9B138A3054BB3448BD29B6195D28CF1894D7839A60903239BA08EA082
                431B45F737A199AC215DA45DFF4571BA524DCE12307FAE4A74A60A2F87D5E2CB
                743D7CCBEE22A8F22E8ED3E3E1E23BD859D0824DB9E4660B5666376359661316
                A7356176B21ED3121B31E24A3D9EBB547F5F13D8F93AD95976A14E2DEDFE84E1
                533A941D2FCD2060C7CBC07C45C382AAB0FD4613C229692EB2BA1521157705E7
                CAEFE058710BF6E737C339B719EBB2F5B0CBD063696A23162535605E6203A6C7
                D6E3DD183AB5703ABDB3D5423358003DCACE5667B0B3B7874A59FCC6F0281846
                2AD9D142C8BA7A156159622DAED6DCC5B5DA56417A5D2BB2EA5B91709B8AA9B8
                830B54805F7133DCA9803DB94DD89CDD88B5190DB04BADC7A749F5589258870F
                626B313BA616932FD7E0B5D0DBE817500176E2569B935C4525192665D3C93898
                AB261904CCEDA6E029CF026C4EAB4378790BAE5101F98DF750A8BF876292C30B
                A8BE83485E40593302A8009F82261CBEA9874B76039C321BB036AD1ECB936BB1
                24F6363E22B32F5763D6E52A4C0AADC4E8A05B78F654198CBD4BC0BC8AC1BC39
                7AEE5D92C17C4A3A394EBBB2BAB0DD59E7D8EE6C08F664E3A94337B03F8B922F
                6BC2B5DB7790DFD00A659436DD432E159146A71057D982A85B2D385FD204FF42
                3DBCF31A71E07A037666D6630B356079C26D7C11578D8F22AB303BAC02B32E55
                6052703946079462A06F31BAB81780B9E713FE483C0ACE914E7CB0B7A7AD67CE
                6990F5DE9D89D5B115F0CCA9C399BC068497E871ADBA0585544471632B4AF5AD
                C8ADBB8B343A81B85BCD882A6F46586913828BF4389DDF00CF1BF570CBAEC3AE
                8C5A6CBE5A03FB842A2C8BAAC46791155818760B33CF9761624009469E2882D6
                2B1FFD3DF260C44FFE80843F3F98BB5ECAEE11E1943C88B4B0CDC9609B53048B
                838BE0925C05CFAC1A9CB9598FF0E246A45301597412393577905BCB5101552D
                48AA68463C15114D271556AC477061234ED23D5ED7EB7038AB16BBD36AF06362
                1556C654E0B388722C0C2985F585124C0F28C2F81305B0F0CA83E6F075F43D98
                039A04D16E2EBB8526619094E54362439C07DB100FE6201A7738138ED1657049
                A41348BF8D33376A491D22A988D8523D12CAF548A968425A6533926E3521951E
                53A888687A8F0B2F6A44505E3DFC73EBE07B9D0AB85A0D97942A38C455C0EE72
                396C43A980A0224C3F958FF13E3761E17E1D9A7D5930DB97891E3B3340D36098
                04B623DD43CAB2835815359AAD8EFA99AD8E06FB211ABD1CE2B0E24201568616
                C1F14A295CE2CAE199568533393508A24242F2E83351508FC8A206C495342289
                8A89E789D3732E96468D0B2F6C40487E3DCE5111EEE9540035C3819A62175602
                DBF385B03E9387E9BE3730FE680E2C0E6642E39A0A33F2D48E54180953204DC3
                96949FC96829DB07845DB82FFB360282951118EB9A029B5337B0F27C3E1CC3A9
                88F062B8C494C1F35A258EA755E374E66D9CA3622EE4D6222CBF0E5194681875
                3B8C0A8BA6A2628BC5C27881BCD0933482EED7AAE0125F0E87C852D85D2C826D
                603EAC4FE662BA570EC6D3695BEC4985667B0ACCB625A3DFD664F4D898689806
                E698C0F94AD9B68BAF2EF6207AF6F545B0AF430593F752017ED982958137E178
                A940B037B60C8713CB712CA5027E699508C8ACC6F9EB3508BB498590E8C27AC4
                90B09BBC28FACC50412154A4776A25F652F25B28F91F2E156245703E969ECDC3
                126AD25C9F1C4C75CFC01BFB5261EE4C0538C5A3DFC604A81DE361B426469808
                C61FD7C4E8490F296B452C0D9E49C09671E7C13E3F0FE32F2E60A2733C6C7C32
                052BCFD26910C7907CFC1456889D91C5D81F5B0AF78432F85CAD807F7A150EC5
                97614764119CC20BE11A5582A349E5389ACCDD127EE60DB00BCC85EDC91C581F
                CB84955B2ADEDC938271AE4918E3920CF32DF1305B1F8D7EEBA3D0778DC8E4FB
                CB3411E43B839952D68AF87BC0010266735664CB9D138CDD14059B6369241D2B
                FD73046B036F60D3853C388715600F25BC8312FEDC2F0BB6DE19B0A3F71DE93D
                D72B45BFE2189207BB80EBB0F5CD84B57B1AACF6A7C0724702744E31D0AE8B44
                FFD597D16F5584A0EFF711E8F35D0454766160CB692A965F921D90B256C487A7
                4A09D847DC69B0C50A4BFCA15B1D8605FB9260E3714DF0A5371573320BABFDB3
                F1E1A114CCD8190FEB03C9B0F54C851DBDCE3906E5C231F87E76A7B261773A1B
                B65EE9B076BB0AAB5D89B0DC1A0B9D4324B4ABC2A15E7111463401BDBE0EA1E7
                A1E84389F7E0634D13C1682224A552D6522CF0ED4120F80BE707B65061D109C1
                0BFF08C2FC5DF158B03B011F1F4C86CD61EADE860891C365586D8B81F59E04D8
                BA5F859D2F9D04E727CB34B03D7A0DD6FB1261E51C07CB4D9102DD9A7068BFBD
                08F51734C2C22404A0CBA7E7D0FBF360F4FC3C08469F0682D1CF6D02159F8339
                C70613083EF012CDE5BC45F3643E30B3F187D5A6CB98E21001CD6701D02E3D0B
                DD37E761B9360C564E91026BD738D8BAD1697087642906D6BBE361F553148916
                8AD7D95F84F6AB60A83FA5B1E553A09804E3C5FE30F9E40C8C680AF824280C96
                B2A7F893BB258160963B545488D1FB47C1FEEC21E2CF65B38FA2CF5F8E434505
                A9171D87D6E63474FF3807DD5781B0FC3E04568EE1B0FA3102D6CED10A74323B
                DAF00670963F840AC573BC11EA8F695CDB4F0231A2D3E7E44990584AD9534C3B
                38874030DD0DCFCC3F06F34F4EA0BFB5178C661C069B714842CFFF283B0236F3
                08D4F3BCA05DEC07DDB233024BBB60587E1B0CAB759744EB251BE8842496DFD1
                8911DD97543815CF9BC09B61980261121E300D864910A6618E943DC53B7BE712
                0826EFC5D3EFBB63F847C761B1C417E61FFAA0FF1C0F18BD7700ECDDFD60EF71
                F49C9B2A52CF768776910F74B6270596CBCFB543A7B342E19B40E8FE97BE1808
                2F9E378137C33005D224B05974FADC8326E1FDA373A5EC2926B84E20104C7485
                292535D4DA13C3171E83C55FBD61F1371F982FF442DF196E609376933DA2B7DB
                A8671E8276BEA740F7B12FA153E13E91FCFDC47DB4B49E76218D21152F37C230
                05C22488D320B0E2E429304CC304297B8ADF6F1F422078C3193DDF72C5D03947
                04C3E77960F87C91E9143AA1F12E929D60960A54BC7AEA7E8196EED3CEA15351
                FAC0A3CD5C0FA8671C249498A20986299026814DDE279A22E113D06688943DC5
                E82D3D0904AF6E41D7D7B7E1C53F1E100C9D7590B8413B836E1AB315EC756E9B
                68AC82DC00A27E874E4436593245B617EA77158D68D704E524B089BB446F4ADE
                A2D36FD353CA5E0A8B8D15046C04B7099AB75DA19DB21B2F4EDD8317A7EDC5EF
                2C77808D74027B85DB2C1AA52037406A027BF527D16B125EBC4C6882D4880E9A
                C0DEE09C45E338DAFF0F061552D68A18B6FE08017B698340FDDA6668263843FB
                960BB4935C6032E247B0E18E60FF23A39F5F56E0C5CBA4260874125EBC4C6882
                D488DFD6842352D68A78E187D9046C10B70626C3D641F3FB9F04666369B1C16B
                4543B875A2A10ABC7899D40481F906A8741BA11A29DB04D52B0AA39CDA8CA622
                1EAF09B3A5AC15A1B1EF4D9AD9007BB001DF0B9E1AE100B3511BD1F76507B081
                ABC09E97AD06D3B6C38B97494DE054E6EB05A694BCC12BB24D301DD54665E128
                109BA06804358199530EC305CDA4B79475BBD0D8FB13C8BABDB01AFDA8889E43
                2819C5EB8F444D50BD48C913539EFCF0F5788612165043DA6CC233A3DB9852F2
                9C8A0A50F102A426305A47204E81BF94ED0342633F8EFCA24CA6D7D0B550F18E
                2A5E7B147E3D67FAD23A3CA373143C3FC6E991E46BF97DC21A3C69691AD8406E
                D52F649C946D07A1B1F753266344379BF01151BCF630ED9397931BFA87AD8FA4
                2CC4500451ACEF2765F990D0D89B9356C54D9DF2B0E4474CDAD1A18E8A50348F
                E7642E65F988D0D86F956EEA948E9297937C6DAA6B879485C8F7F6A7758CF9F8
                88EB6F95B27B8CD0D87723E1D28D8F453E6E6501ED931FFFA7BD1D7A5011BDE9
                F327ADCF73E92665F798A1B1EF476E4A0B3CD28392970B90937F7BCEC10E298B
                E0F70D7895BEF7C5B5790EFDA4AC3A191A7B1DA993167AA88EBADF3EF9690B8E
                FC4AFB225EB2DC268F0EDFFB09FF7EA6B11F49F278920FF33805F064FFBCD8F3
                57E422F875E613B6A12BFFC752DC73A494C51386C6BE3F89E08976A43305CCB3
                F5365016306CFC56E16B9BD6E37BF597767FB21830608071CF9E3D4D8C7B8F31
                65CF7DB38B16BE27272DE35F759D49FE6F5FF819F09FF9FBFC1B47589BF6E07B
                75EFDEBD9BA9A9A9B194C66F0B131393EEF4C07FEFE84BF807C98CF59DF5267B
                764570FB22F8CCF25F3978228F53C45C1B31717EADB0065F93AFCDF710F7E27B
                F6363636EE6E66666644CF3B17BD7AF5E27F11E945F89F779E267CE101E40532
                98FDEEFDF9ECD9AF23D873DFDDF78F1E1F01B910EDEB4E183E71BB50C498A9BB
                F0EA7BAE183565A7F03AFF3D4BB897AFC1D7E26B8A6BF33DF85E7C4FBE772F23
                23A3AEF4D8F9A063E4FF15E0FE131037E07F90E61B0E63AA2163D8D30B9733B3
                2F0329A10665310FC4AFE1D7F27BF8BD7C0D712DBEA69CBCE104BA74E9D29DC6
                B8F32720C7A041838CF867808F131DA75C0CEF0EFF903D4B34E479C2BB3788F5
                D08D666AAB69ECE9057F65FD3F5E21E0CFF96BFC3D7E8D782DBF87DFCBD7E06B
                F135FB52B7FB74EDDAB50735CF8446E7C93E030F8AC183071BF5E9D3A70B6D40
                FB74EDC63B4485F520FCA87B1353A2EE80295DD7875F4B7AF27B4937954AD595
                AFF99B66FDBF3B18FB2764058D11FDD060610000000049454E44AE426082}
              Proportional = True
            end
            object lbl59: TLabel
              Left = 989
              Top = 11
              Width = 55
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'FATURADO'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object img1: TImage
              Left = 1125
              Top = 8
              Width = 18
              Height = 18
              AutoSize = True
              Center = True
              Picture.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                72650041646F62652046697265776F726B732043533571B5E336000003954944
                4154384F6D946B4C935718804F0B02AD0A3F4408ACB2CE293A50862211DD2633
                C1859B8641452D43B63F236313B36546B4206326C625BB3A8D2EF107CB509299
                2C5B66C6CCFCB10D25EAE67059DC904B5BE868A180655C6A55DA676F8B370C4D
                9E9ED373DEF739EF39DFF9AA8059F82111BFB19E80E102E87AC128EDB27A6849
                9C3D1EF5F8401843861ADCCA8A27162656C164A6F0B4F4E7C2589495D1E49A50
                DCCCBC474413450BE9D4B76115C1F82770D72674C32D2966E20CFCF73E0C6581
                331C5C716DF80A16CE22FA3B82CBFA4BB41BC1D72543F2F14FC26DE97B2F8BB8
                053C8D30D800B617245C0B376265E252C474FE7DD1CF497B6991D287CFC19D11
                110C4A2BF8A42AEF75D992E48C7C0B8E432229862B09705152DB97EE7D28EAB0
                C4D3A4B1D2BA1546AF4AF9BF4AFBA708E48CBD76D95627DC1491E314741C84AB
                3BE0FC22F85EAA3AA7B762AB8B9F1635A7EDE7A89AE2F802F8E3B09CC179D982
                9C4B4F33FCF531743741E749A9E21DF8A900BE4B85E618F852034D61539C5DB9
                7F5AF4C58A560E6A02D44A850764F29703F063257CB55656AE82560B5CA815C9
                EBF0F54638210FE34389FD54F84CF9392DF921916581034BEC14479F873D7AA8
                96807D517024031AA5822639935342E326194B91C5E47CEB24E6BD107E3E4A70
                8444537B165F9BAA9CEB0F9CD84EE0C816FC150AFF6B8A40750C81BA64A85F06
                0DCB45B0581689842A11ECBAC76E111D5A7E2D241AAF7EE6D858B126E07D379D
                C9B796325E24576A9B62B254D8AEC56BD672AB2C0C9F59E1DBA1B8FD8A502EEC
                54DC795513B86B493D16128D3498D206722387DD45D1B80B75B85F52B8731543
                7982B4C385618C94E8B969124AE7E129D1E1D9A2428C96EA86270E97A44D9F91
                7CF5E5279EB4662A6C590AFB3A698560DBF76224FD857138B71A719506798A01
                930157FE7CFAB31583A644799C8F5CC8FE7D1506EB73D19EAE67155D19C26A45
                F79A30AC39F1F4BE9C8CA36C358E9D9938CA856D2BB0E72660CB8EF6B86ACA0C
                334441FA4CA91BACEBE78F77A78B44443DEBF5D80B9EC4615E85F38D1C9CD5F9
                B8DEDECCBF156BB1E5C48FD9739FD8703F77862888F3CDBC949E1CC3C59E3511
                B2CD287A0B92428903BBF319AA35E3AADA84B528B9CD6E4A915BF9302FC8838E
                56ABD5C84F8DDAF5C1BCB3C559E5BF67279EBE9E6BBCD29197F4CF0D73C66FED
                A6F4E66FF25756A825EB629452E11A8D66CEACA220415930E8C164E5E7D18B74
                E1716AC9467927EE8D293547E21EFB3F42FD0F83F157EAF81ECFAF0000000049
                454E44AE426082}
              Proportional = True
            end
            object lbl8: TLabel
              Left = 1147
              Top = 11
              Width = 34
              Height = 13
              Caption = 'E-MAIL'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtBCI_CLIENTE: TcxDBTextEdit
              Left = 189
              Top = 5
              Margins.Left = 10
              Margins.Right = 10
              Align = alLeft
              DataBinding.DataField = 'BCI_CLIENTE'
              DataBinding.DataSource = DMBorderoCobranca.dsLISTA_BORDERO_COB_ITEM
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlack
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              StyleDisabled.TextStyle = []
              TabOrder = 0
              ExplicitHeight = 21
              Width = 111
            end
            object dbedtCLI_FANTASIA_APELIDO: TcxDBTextEdit
              Left = 305
              Top = 5
              Align = alLeft
              Anchors = [akLeft, akTop, akRight]
              DataBinding.DataField = 'CLI_FANTASIA_APELIDO'
              DataBinding.DataSource = DMBorderoCobranca.dsLISTA_BORDERO_COB_ITEM
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlack
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              StyleDisabled.TextStyle = []
              TabOrder = 1
              ExplicitHeight = 21
              Width = 580
            end
            object btnDesmarcar: TBitBtn
              Left = 30
              Top = 5
              Width = 25
              Height = 23
              Hint = 'Desmarcar Todos'
              Align = alLeft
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
              TabOrder = 2
              OnClick = btnDesmarcarClick
            end
            object btnMarcar: TBitBtn
              Left = 5
              Top = 5
              Width = 25
              Height = 23
              Hint = 'Marcar Todos'
              Align = alLeft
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
              TabOrder = 3
              OnClick = btnMarcarClick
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
