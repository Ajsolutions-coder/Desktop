object FrmFinalizarOrcamento: TFrmFinalizarOrcamento
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Finaliza'#231#227'o de Or'#231'amento'
  ClientHeight = 724
  ClientWidth = 1024
  Color = clBtnFace
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poMainFormCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlFinalizarCupom: TPanel
    Left = 0
    Top = 0
    Width = 1024
    Height = 445
    Align = alClient
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Caption = 'pnlFinalizarCupom'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ShowCaption = False
    TabOrder = 0
    object pnlPgtoDigitacao: TPanel
      Left = 2
      Top = 2
      Width = 1020
      Height = 338
      Align = alTop
      Padding.Left = 3
      Padding.Top = 3
      Padding.Right = 3
      Padding.Bottom = 3
      TabOrder = 0
      object pnlResumo: TPanel
        AlignWithMargins = True
        Left = 7
        Top = 7
        Width = 514
        Height = 324
        Align = alLeft
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Caption = 'pnlResumo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object lbl2: TLabel
          Left = 15
          Top = 112
          Width = 114
          Height = 32
          Caption = 'Volumes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object lbl3: TLabel
          Left = 211
          Top = 112
          Width = 65
          Height = 32
          Caption = 'Total'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object lbl4: TLabel
          Left = 15
          Top = 217
          Width = 265
          Height = 32
          Caption = 'Valor de Pagamento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object lbl8: TLabel
          Left = 211
          Top = 10
          Width = 247
          Height = 32
          Caption = 'Desc(-) / Acr'#233'sc(+) '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label1: TLabel
          Left = 15
          Top = 10
          Width = 109
          Height = 32
          Caption = 'Perc (%)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object edtValorFPG: TJvCalcEdit
          Left = 15
          Top = 255
          Width = 484
          Height = 62
          Flat = False
          ParentFlat = False
          ImeMode = imDisable
          CheckOnExit = True
          DisplayFormat = ',0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -45
          Font.Name = 'Tahoma'
          Font.Style = []
          Glyph.Data = {
            F6060000424DF606000000000000360000002800000018000000180000000100
            180000000000C0060000EF0A0000EF0A00000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFDA8542BC3E04C24105C34F0ECB5F1DD17332DA894C
            E1A06BE9BA90F3D5BAFCF2E8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC33F04D9853BFF822AFF7F26F7
            711BEF6413E25B0EDA5009CF4906C73F03BE3801CF3F03CF4A08D35913D86C25
            E0803CE2975AEDB88BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC94205DC8E
            43FF8229FB791DE28F41EB8F3EE98838FF7920FF7113FF7315FF7318FF7118FF
            6D16FF6410F5590BE85108DC4B06AC3000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFCA4405E0944DFF862CEB6713EDFFFFE8F1FFA2ADBCFF7C1CD1AD82DCE0
            E0B2AFA5E9802FE07C29C18C59C5864DE67C2DFF6C13B13200FFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFCE4405E49B57FF8930E4671ADCBAA2EBD7BEAAAAA5
            FF7716DEBA9EFFFFFFB9C8E0E47B2AE29244BAC1D1A2AAB7C38C54FF6B13B133
            00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD04605E8A563FF8C33FF862BF1
            7E21F5771BFF7E1AFF8026E45E10ED6C17ED791DFD7318F19E51F1F9FFCED1D9
            D99454FF6C15B23400FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD34606EBB0
            70FF8F38EF7018E2F1FFDAE6F39AA6B4FF8826D7A064DED1B9B7A895E98531E9
            9752FFFFFFEFF5FFE69B52FF6F17B93601FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFD54806EFBA7FFF923BDE661AF3FFFFF3FFFFA5B0BEFF7F1DE0BA9DFFFF
            FFB9C8DEE4832FDE9157FFFFFFF9FFFFEB9B4FFF731AB93700FFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFD54806F5C78FFF953CFF943AE45D0DF36F12FD7F1D
            FF882EDC6921EB7E2AE6802AFB7E21DC6B26E48C4BE99851ED7B23FF771FBE39
            01FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB4B06F9D3A2FF9841F37B1FD3
            DAE0D5CFCAA2A09AFF8F32D9974EDEC095BCA282ED8B3AE87F29E4A666D59B5F
            E0883DFF7C20BE3B01FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB4A07FFE2
            B7FF9B44E06F20FDFFFFF9FFFFA6B0C0FF8926E2BC9BFFFFFFB7C5DAE48838DE
            9558FFFFFFCCDAEFC58F57FF7E23C53C02FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFDF4D07FFE9C5FFA047F7913FE48237F38E36EF8C32FF9135D77534ED91
            44E08E3CF9852AD76F2CE89754DE9246E47F2BFF8228C73D03FFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFDF5007FFEBC8FFA24CFF9D3D855440915D4C8E5D51
            FFA241DA7924D57E31D18038FB8F38F17B21E27B25E47E2DF38330FF862BC93E
            04FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE45008FFF1CFFFA652FF882704
            19EB071ADA0005A0FFAB3A88684C7B83914D5763D18039A86B377B869758636F
            91693DFF892FCC4104FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE65308FFF1
            D9FFAA55EF822E0D189B131F97090B6BFFA5368C593B9A836D6F5F47DE7E2CA6
            5D2F9D8977796951A8692BFF8E32CE4304FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFE95309FFF7DEFFAB58FFB25DFFAA4AFFAB45FFAB44FFA24CFF9741FF94
            38FF9438FF953CFF8F37FF882FFF892CFF892FFF8C35D14304FFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFEB550AFFF7E6FFB25FC59E3571B95178BC587EC05C
            80C06186C5648CC86994CF6F9BD177A3D97CADDE85B7E68FC5EB98FF9E49D345
            05FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEF590AFFFBEFFFB5677179120C
            B03417B43A20BA4328C04C33C7543DCE5D4BD76759DE7167E67B78ED8886F392
            9AFB9EFFA04AD54505FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1590BFFFB
            F3FFBA6C646B140FB73819B73D21BE4529C54D33CE573CD16247D96B54E27461
            E67E6DEF8978F18F83F597FFA34FDB4706FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFF55C0BFFFFFDFFC17356460C18771928731835711846741A597B1C6B82
            20808923958E24AA9426BC9826CAA234D5B44EFFA650DB4B06FFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFF75D0CFFFFFFFFCA80F5AA67FFA662FFAA62FFAB5D
            FFA858FFA04DFF9742FF8C38FF8332FB7C2AF77522F16D1CED6817EB6314DE4C
            07FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB9648F76312F76411F66513F3
            6817F56E1BF57524F27B2CF38335F38B3FF3924CF39C57F5A566F5AF73F5B783
            F7C295F7CDA6F9E0C7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          ImageKind = ikCustom
          ButtonWidth = 30
          ParentFont = False
          TabOrder = 2
          ZeroEmpty = False
          DisabledTextColor = clBlack
          DecimalPlacesAlwaysShown = True
          OnExit = edtValorFPGExit
          OnKeyDown = edtValorFPGKeyDown
        end
        object dbedtORC_VALOR_TOTAL: TcxDBCurrencyEdit
          Left = 211
          Top = 144
          DataBinding.DataField = 'ORC_VALOR_TOTAL'
          DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = ',0.00'
          Properties.EditFormat = ',0.00'
          Properties.ReadOnly = True
          Style.BorderColor = clBackground
          Style.BorderStyle = ebsUltraFlat
          Style.Color = 15329769
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clNavy
          Style.Font.Height = -45
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.TextColor = clBlack
          Style.TextStyle = [fsBold]
          Style.IsFontAssigned = True
          StyleDisabled.BorderColor = clBackground
          StyleDisabled.Color = 15329769
          StyleDisabled.TextColor = clBlack
          TabOrder = 1
          Width = 288
        end
        object dbedtORC_NR_ITENS: TcxDBCurrencyEdit
          Left = 15
          Top = 144
          DataBinding.DataField = 'ORC_NR_ITENS'
          DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = ',0.00'
          Properties.EditFormat = ',0.00'
          Properties.ReadOnly = True
          Style.BorderColor = clBackground
          Style.BorderStyle = ebsUltraFlat
          Style.Color = 15329769
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clNavy
          Style.Font.Height = -45
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.TextColor = clBlack
          Style.TextStyle = [fsBold]
          Style.IsFontAssigned = True
          StyleDisabled.BorderColor = clBackground
          StyleDisabled.Color = 15329769
          StyleDisabled.TextColor = clBlack
          TabOrder = 0
          Width = 190
        end
        object edtPercDiferenca: TcxCurrencyEdit
          Left = 15
          Top = 45
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = ',0.00'
          Style.Color = 15329769
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -45
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          StyleDisabled.Color = 15329769
          StyleDisabled.TextColor = clBlack
          TabOrder = 3
          Width = 190
        end
        object edtDescAcresc: TcxCurrencyEdit
          Left = 211
          Top = 45
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '+,0.00;-,0.00'
          Style.Color = 15329769
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -45
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          StyleDisabled.Color = 15329769
          StyleDisabled.TextColor = clBlack
          TabOrder = 4
          Width = 288
        end
      end
      object pnlFormaPagto: TPanel
        AlignWithMargins = True
        Left = 527
        Top = 7
        Width = 486
        Height = 324
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Caption = 'pnlFormaPagto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        ParentFont = False
        TabOrder = 1
        object lbl1: TLabel
          Left = 15
          Top = 6
          Width = 341
          Height = 37
          Caption = 'Formas de Pagamento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -32
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object cxgrdFormaPgto: TcxGrid
          Left = 5
          Top = 49
          Width = 476
          Height = 269
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -24
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxgrdbtblvw1: TcxGridDBTableView
            OnKeyDown = cxgrdbtblvwFormasPagamentoDBTableView1KeyDown
            Navigator.Buttons.CustomButtons = <>
            OnCellDblClick = cxgrdbtblvw1CellDblClick
            DataController.DataModeController.DetailInSQLMode = True
            DataController.DataModeController.GridMode = True
            DataController.DataModeController.SmartRefresh = True
            DataController.DataSource = DMOrcamento.dsLISTA_FORMA_PGTO
            DataController.KeyFieldNames = 'FPG_ID'
            DataController.Options = [dcoAnsiSort, dcoSaveExpanding, dcoSortByDisplayText]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            DataController.Summary.Options = [soSelectedRecords]
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.IncSearch = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsSelection.HideFocusRectOnExit = False
            OptionsSelection.InvertSelect = False
            OptionsView.NoDataToDisplayInfoText = 'Usu'#225'rio n'#227'o possui permiss'#227'o para Finalizar Or'#231'amento'
            OptionsView.CellAutoHeight = True
            OptionsView.ColumnAutoWidth = True
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            OptionsView.Indicator = True
            Styles.Content = cxStyle3
            Styles.ContentEven = cxStyle4
            Styles.Inactive = cxStyle1
            Styles.Selection = cxStyle2
            Styles.Preview = cxStyle2
            object gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_EMPRESA: TcxGridDBColumn
              DataBinding.FieldName = 'FPG_EMPRESA'
              Visible = False
            end
            object gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_ID: TcxGridDBColumn
              DataBinding.FieldName = 'FPG_ID'
              Visible = False
            end
            object gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'FPG_DESCRICAO'
            end
            object gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_NR_PARCELAS: TcxGridDBColumn
              DataBinding.FieldName = 'FPG_NR_PARCELAS'
              Visible = False
            end
            object gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_ENTRADA: TcxGridDBColumn
              DataBinding.FieldName = 'FPG_ENTRADA'
              Visible = False
            end
            object gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_STATUS: TcxGridDBColumn
              DataBinding.FieldName = 'FPG_STATUS'
              Visible = False
            end
            object gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_APLICAR_DESPESA: TcxGridDBColumn
              DataBinding.FieldName = 'FPG_APLICAR_DESPESA'
              Visible = False
            end
            object gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_VALOR_DESPESA: TcxGridDBColumn
              DataBinding.FieldName = 'FPG_VALOR_DESPESA'
              Visible = False
            end
            object gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_VALOR_PEDIDO_DESPESA: TcxGridDBColumn
              DataBinding.FieldName = 'FPG_VALOR_PEDIDO_DESPESA'
              Visible = False
            end
          end
          object cxgrdlvl1: TcxGridLevel
            GridView = cxgrdbtblvw1
          end
        end
      end
    end
    object pnlBotoes: TPanel
      Left = 2
      Top = 397
      Width = 1020
      Height = 46
      Align = alBottom
      Padding.Left = 3
      Padding.Top = 3
      Padding.Right = 3
      Padding.Bottom = 3
      TabOrder = 1
      object pnlMenuAjuda: TPanel
        Left = 4
        Top = 4
        Width = 1012
        Height = 38
        Align = alClient
        BevelOuter = bvNone
        Caption = 'pnlMenuAjuda'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object lbl9: TLabel
          Left = 27
          Top = 3
          Width = 77
          Height = 13
          Caption = 'F7 - Desconto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl10: TLabel
          Left = 20
          Top = 22
          Width = 90
          Height = 13
          Caption = 'F11 - Acr'#233'scimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl11: TLabel
          Left = 154
          Top = 3
          Width = 139
          Height = 13
          Caption = 'Ctrl + F5 - Cliente Avulso'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl12: TLabel
          Left = 343
          Top = 3
          Width = 115
          Height = 13
          Caption = 'F6 - Ident. vendedor'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl14: TLabel
          Left = 343
          Top = 22
          Width = 80
          Height = 13
          Caption = 'ESC - Cancelar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl15: TLabel
          Left = 154
          Top = 22
          Width = 133
          Height = 13
          Caption = 'F12 - Gravar em Aberto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblLimparPgto: TLabel
          Left = 526
          Top = 3
          Width = 137
          Height = 13
          Caption = 'F9 - Limpar Pagamentos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblVendedor: TLabel
          Left = 864
          Top = 0
          Width = 148
          Height = 38
          Align = alRight
          Alignment = taCenter
          AutoSize = False
          Color = 14680063
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
          WordWrap = True
        end
        object lblLimparPgto1: TLabel
          Left = 526
          Top = 22
          Width = 123
          Height = 13
          Caption = 'Ctrl + C - Usar Cr'#233'dito'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblCredito: TLabel
          Left = 716
          Top = 0
          Width = 148
          Height = 38
          Align = alRight
          Alignment = taCenter
          AutoSize = False
          Caption = 'CLIENTE POSSUI CR'#201'DITO'
          Color = 14277119
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
          Visible = False
          WordWrap = True
          ExplicitLeft = 710
          ExplicitTop = 2
        end
      end
    end
    object pnlPgtoMostra: TPanel
      Left = 2
      Top = 340
      Width = 1020
      Height = 57
      Align = alClient
      Padding.Left = 3
      Padding.Top = 3
      Padding.Right = 3
      Padding.Bottom = 3
      TabOrder = 2
      object Panel2: TPanel
        AlignWithMargins = True
        Left = 7
        Top = 7
        Width = 514
        Height = 43
        Align = alLeft
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Caption = 'pnl2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object lbl5: TLabel
          Left = 15
          Top = 114
          Width = 64
          Height = 32
          Caption = 'Falta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object lbl6: TLabel
          Left = 15
          Top = 213
          Width = 77
          Height = 32
          Caption = 'Troco'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object lbl7: TLabel
          Left = 15
          Top = 14
          Width = 143
          Height = 32
          Caption = 'Valor Pago'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object dbedtFC_TOTAL_PAGO: TcxDBCurrencyEdit
          Left = 15
          Top = 46
          DataBinding.DataField = 'FC_TOTAL_PAGO'
          DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = ',0.00'
          Properties.EditFormat = ',0.00'
          Properties.ReadOnly = True
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clNavy
          Style.Font.Height = -45
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.TextStyle = [fsBold]
          Style.IsFontAssigned = True
          StyleDisabled.TextColor = clNavy
          TabOrder = 0
          Width = 484
        end
        object dbedtFC_VALOR_FALTA: TcxDBCurrencyEdit
          Left = 15
          Top = 145
          DataBinding.DataField = 'FC_VALOR_FALTA'
          DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = ',0.00'
          Properties.EditFormat = ',0.00'
          Properties.ReadOnly = True
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clNavy
          Style.Font.Height = -45
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.TextStyle = [fsBold]
          Style.IsFontAssigned = True
          StyleDisabled.TextColor = clNavy
          TabOrder = 1
          Width = 484
        end
        object dbedtFC_VALOR_TROCO: TcxDBCurrencyEdit
          Left = 15
          Top = 244
          DataBinding.DataField = 'FC_VALOR_TROCO'
          DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = ',0.00'
          Properties.EditFormat = ',0.00'
          Properties.ReadOnly = True
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clNavy
          Style.Font.Height = -45
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.TextColor = clRed
          Style.TextStyle = [fsBold]
          Style.IsFontAssigned = True
          StyleDisabled.TextColor = clRed
          TabOrder = 2
          Width = 484
        end
      end
      object pgcParcelas: TPageControl
        Left = 524
        Top = 4
        Width = 492
        Height = 49
        ActivePage = tsParcelas
        Align = alClient
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnChange = pgcParcelasChange
        object tsParcelas: TTabSheet
          Caption = 'Parcelas'
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel1: TPanel
            Left = 0
            Top = 0
            Width = 484
            Height = 5
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCupom'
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
            object cxgrdParcelas: TcxGrid
              Left = 5
              Top = 5
              Width = 474
              Height = 274
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdParcelasDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                DataController.DataSource = DMOrcamento.dsLISTA_ORCAMENTO_PARCELA
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'PEV_ID'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEV_VALOR_TOTAL'
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.ApplyChanges = fracImmediately
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxStyle3
                Styles.ContentEven = cxStyle4
                Styles.Inactive = cxStyle1
                Styles.Selection = cxStyle2
                Styles.Header = cxStyle5
                Styles.Preview = cxStyle2
                object cxgrdParcelasDBTableView1ORCP_PARCELA: TcxGridDBColumn
                  DataBinding.FieldName = 'ORCP_PARCELA'
                  Width = 74
                end
                object gridItensDBTableViewInventarioDBTableView1ParcelasDBTableView1Column1: TcxGridDBColumn
                  DataBinding.FieldName = 'ORCP_DESCRICAO'
                  Width = 230
                end
                object cxgrdParcelasDBTableView1ORCP_VALOR: TcxGridDBColumn
                  DataBinding.FieldName = 'ORCP_VALOR'
                  Styles.Content = cxStyle6
                  Width = 133
                end
              end
              object cxgrdParcelasLevel1: TcxGridLevel
                GridView = cxgrdParcelasDBTableView1
              end
            end
          end
        end
        object tsCheques: TTabSheet
          Caption = 'Cheques '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -32
          Font.Name = 'Tahoma'
          Font.Style = []
          ImageIndex = 1
          ParentFont = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel3: TPanel
            Left = 0
            Top = 0
            Width = 484
            Height = 5
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCupom'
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
            object cxgrdCheques: TcxGrid
              Left = 5
              Top = 5
              Width = 474
              Height = 274
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxGridDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DMOrcamento.dsLISTA_CHEQUE_RECEBIDO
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
                OptionsView.Indicator = True
                Styles.Content = cxStyle3
                Styles.ContentEven = cxStyle4
                Styles.Inactive = cxStyle1
                Styles.Selection = cxStyle2
                Styles.Header = cxStyle5
                object cxGridDBTableView1CHR_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'CHR_STATUS'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = DMBase.ilCirculosStatus
                  Properties.Items = <
                    item
                      Description = 'ABERTO'
                      ImageIndex = 0
                      Value = 'AB'
                    end
                    item
                      Description = 'BAIXADO'
                      ImageIndex = 1
                      Value = 'BX'
                    end
                    item
                      Description = 'CANCELADO'
                      ImageIndex = 2
                      Value = 'CN'
                    end>
                  Properties.PopupAlignment = taCenter
                  Properties.ShowDescriptions = False
                  Width = 23
                  IsCaptionAssigned = True
                end
                object cxGridDBTableView1CHR_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'CHR_ID'
                  Width = 65
                end
                object cxGridDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn
                  Caption = 'N'#186' Cheque'
                  DataBinding.FieldName = 'CHR_NUMERO_CHEQUE'
                  Width = 76
                end
                object cxGridDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'CHR_DT_VENCIMENTO'
                  Width = 89
                end
                object cxGridDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn
                  DataBinding.FieldName = 'CHR_VALOR_CHEQUE'
                  Styles.Content = cxStyle6
                  Width = 62
                end
                object cxGridDBTableView1EMT_RSOCIAL_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'EMT_RSOCIAL_NOME'
                  Width = 291
                end
              end
              object cxGridLevel1: TcxGridLevel
                GridView = cxGridDBTableView1
              end
            end
          end
        end
        object tsRecebimentos: TTabSheet
          Caption = 'Recebimentos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -32
          Font.Name = 'Tahoma'
          Font.Style = []
          ImageIndex = 2
          ParentFont = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel4: TPanel
            Left = 0
            Top = 0
            Width = 484
            Height = 5
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCupom'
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
            object cxgrdRecebimentos: TcxGrid
              Left = 5
              Top = 5
              Width = 474
              Height = 274
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DMOrcamento.dsLISTA_RECEBIMENTO
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'REC_ID'
                    Column = cxgrdbclmnRecebimentosDBTableView1REC_STATUS
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'REC_VALOR'
                    Column = cxgrdbclmnRecebimentosDBTableView1REC_VALOR
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'VALOR_ABERTO'
                  end>
                DataController.Summary.SummaryGroups = <>
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxStyle3
                Styles.ContentEven = cxStyle4
                Styles.Inactive = cxStyle1
                Styles.Selection = cxStyle2
                Styles.Header = cxStyle5
                object cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_STATUS'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = DMBase.ilCirculosStatus
                  Properties.Items = <
                    item
                      Description = 'ABERTO'
                      ImageIndex = 0
                      Value = 'AB'
                    end
                    item
                      Description = 'CANCELADO'
                      ImageIndex = 2
                      Value = 'CN'
                    end
                    item
                      Description = 'BAIXADO'
                      ImageIndex = 1
                      Value = 'BX'
                    end
                    item
                      Description = 'PARCIALMENTE BAIXADO'
                      ImageIndex = 5
                      Value = 'PB'
                    end
                    item
                      Description = 'PAGO NO CART'#195'O'
                      ImageIndex = 6
                      Value = 'PC'
                    end
                    item
                      Description = 'BOLETO'
                      ImageIndex = 3
                      Value = 'BL'
                    end>
                  Properties.PopupAlignment = taCenter
                  Properties.ShowDescriptions = False
                  Options.Editing = False
                  Width = 23
                  IsCaptionAssigned = True
                end
                object cxgrdbclmnRecebimentosDBTableView1REC_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_ID'
                  Width = 101
                end
                object cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_DOCUMENTO'
                  Options.Editing = False
                  Width = 105
                end
                object cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                  Width = 147
                end
                object cxgrdbclmnRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn
                  Caption = 'Valor '#224' receber'
                  DataBinding.FieldName = 'REC_VALOR'
                  Options.Editing = False
                  Styles.Content = cxStyle6
                  Width = 103
                end
                object cxgrdbtblvwRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn
                  DataBinding.FieldName = 'VALOR_ABERTO'
                  Styles.Content = cxStyle6
                  Width = 84
                end
              end
              object cxgrdlvlRecebimentosLevel1: TcxGridLevel
                GridView = cxgrdbtblvwRecebimentosDBTableView1
              end
            end
          end
        end
      end
    end
  end
  object panTEFADM: TPanel
    Left = 0
    Top = 445
    Width = 1024
    Height = 279
    Align = alBottom
    TabOrder = 1
    Visible = False
    object pImpressao: TPanel
      Left = 1
      Top = -620
      Width = 1022
      Height = 898
      Align = alBottom
      BevelOuter = bvNone
      Constraints.MinWidth = 230
      TabOrder = 0
      object lSaidaImpressao: TLabel
        Left = 0
        Top = 768
        Width = 142
        Height = 20
        Align = alBottom
        Alignment = taCenter
        Caption = 'Sa'#237'da de Impress'#227'o'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object lURLTEF: TLabel
        Left = 0
        Top = 0
        Width = 93
        Height = 20
        Cursor = crHandPoint
        Align = alTop
        Alignment = taCenter
        Caption = 'Mensagens'
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = True
      end
      object mLog: TMemo
        Left = 0
        Top = 788
        Width = 1022
        Height = 76
        Align = alBottom
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Lucida Console'
        Font.Pitch = fpFixed
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        ScrollBars = ssBoth
        TabOrder = 0
        WordWrap = False
      end
      object pMensagem: TPanel
        Left = 0
        Top = 618
        Width = 1022
        Height = 150
        Align = alBottom
        BevelInner = bvLowered
        BevelWidth = 2
        BorderStyle = bsSingle
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        object pMensagemOperador: TPanel
          Left = 4
          Top = 4
          Width = 1010
          Height = 70
          Align = alTop
          TabOrder = 0
          object lTituloMsgOperador: TLabel
            Left = 1
            Top = 1
            Width = 117
            Height = 13
            Align = alTop
            Caption = 'Mensagem Operador'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
          object lMensagemOperador: TLabel
            Left = 1
            Top = 14
            Width = 167
            Height = 20
            Align = alClient
            Alignment = taCenter
            Caption = 'lMensagemOperador'
            Layout = tlCenter
            WordWrap = True
          end
        end
        object pMensagemCliente: TPanel
          Left = 4
          Top = 74
          Width = 1010
          Height = 68
          Align = alClient
          TabOrder = 1
          object lTituloMensagemCliente: TLabel
            Left = 1
            Top = 1
            Width = 104
            Height = 13
            Align = alTop
            Caption = 'Mensagem Cliente'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
          object lMensagemCliente: TLabel
            Left = 1
            Top = 14
            Width = 148
            Height = 20
            Align = alClient
            Alignment = taCenter
            Caption = 'lMensagemCliente'
            Layout = tlCenter
            WordWrap = True
          end
        end
      end
      object pImpressoraBotes: TPanel
        Left = 0
        Top = 864
        Width = 1022
        Height = 34
        Align = alBottom
        TabOrder = 2
        object btLimparImpressora: TBitBtn
          Left = 1
          Top = 1
          Width = 1020
          Height = 32
          Align = alClient
          Caption = 'Limpar'
          TabOrder = 0
        end
      end
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 1136
    Top = 728
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 15395562
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8404992
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clGray
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clWhite
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWindow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clGradientInactiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle5: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle6: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object ACBrTEFD1: TACBrTEFD
    AutoFinalizarCupom = False
    EsperaSTS = 7
    ConfirmarAntesDosComprovantes = True
    TEFPayGo.ArqTemp = 'C:\PAYGO\REQ\intpos.tmp'
    TEFPayGo.ArqReq = 'C:\PAYGO\REQ\intpos.001'
    TEFPayGo.ArqSTS = 'C:\PAYGO\RESP\intpos.sts'
    TEFPayGo.ArqResp = 'C:\PAYGO\RESP\intpos.001'
    TEFPayGoWeb.SuportaViasDiferenciadas = True
    TEFPayGoWeb.UtilizaSaldoTotalVoucher = False
    TEFPayGoWeb.ConfirmarTransacoesPendentes = True
    TEFPayGoWeb.PerguntarCartaoDigitadoAposCancelarLeitura = False
    TEFPayGoWeb.OnExibeMenu = ACBrTEFD1PayGoWebExibeMenu
    TEFPayGoWeb.OnObtemCampo = ACBrTEFD1PayGoWebObtemCampo
    TEFPayGoWeb.OnExibeMensagem = ACBrTEFD1PayGoWebExibeMensagem
    TEFPayGoWeb.OnAguardaPinPad = ACBrTEFD1PayGoWebAguardaPinPad
    TEFDial.ArqTemp = 'C:\TEF_DIAL\req\intpos.tmp'
    TEFDial.ArqReq = 'C:\TEF_DIAL\req\intpos.001'
    TEFDial.ArqSTS = 'C:\TEF_DIAL\resp\intpos.sts'
    TEFDial.ArqResp = 'C:\TEF_DIAL\resp\intpos.001'
    TEFDial.GPExeName = 'C:\TEF_DIAL\tef_dial.exe'
    TEFDisc.ArqTemp = 'C:\TEF_Disc\req\intpos.tmp'
    TEFDisc.ArqReq = 'C:\TEF_Disc\req\intpos.001'
    TEFDisc.ArqSTS = 'C:\TEF_Disc\resp\intpos.sts'
    TEFDisc.ArqResp = 'C:\TEF_Disc\resp\intpos.001'
    TEFDisc.GPExeName = 'C:\TEF_Disc\tef_Disc.exe'
    TEFHiper.ArqTemp = 'c:\HiperTEF\req\IntPos.tmp'
    TEFHiper.ArqReq = 'C:\HiperTEF\req\IntPos.001'
    TEFHiper.ArqSTS = 'C:\HiperTEF\resp\IntPos.sts'
    TEFHiper.ArqResp = 'C:\HiperTEF\resp\IntPos.001'
    TEFHiper.GPExeName = 'C:\HiperTEF\HiperTEF.exe'
    TEFVeSPague.EnderecoIP = 'localhost'
    TEFVeSPague.Porta = '60906'
    TEFVeSPague.TemPendencias = False
    TEFVeSPague.TransacaoCRT = 'Cartao Vender'
    TEFVeSPague.TransacaoCHQ = 'Cheque Consultar'
    TEFVeSPague.TransacaoCNC = 'Administracao Cancelar'
    TEFVeSPague.TransacaoReImpressao = 'Administracao Reimprimir'
    TEFVeSPague.TransacaoPendente = 'Administracao Pendente'
    TEFGPU.ArqTemp = 'C:\TEF_GPU\req\intpos.tmp'
    TEFGPU.ArqReq = 'C:\TEF_GPU\req\intpos.001'
    TEFGPU.ArqSTS = 'C:\TEF_GPU\resp\intpos.sts'
    TEFGPU.ArqResp = 'C:\TEF_GPU\resp\intpos.001'
    TEFGPU.GPExeName = 'C:\TEF_GPU\GPU.exe'
    TEFBanese.ArqTemp = 'C:\bcard\req\pergunta.tmp'
    TEFBanese.ArqReq = 'C:\bcard\req\pergunta.txt'
    TEFBanese.ArqSTS = 'C:\bcard\resp\status.txt'
    TEFBanese.ArqResp = 'C:\bcard\resp\resposta.txt'
    TEFBanese.ArqRespBkp = 'C:\bcard\resposta.txt'
    TEFBanese.ArqRespMovBkp = 'C:\bcard\copiamovimento.txt'
    TEFAuttar.ArqTemp = 'C:\Auttar_TefIP\req\intpos.tmp'
    TEFAuttar.ArqReq = 'C:\Auttar_TefIP\req\intpos.001'
    TEFAuttar.ArqSTS = 'C:\Auttar_TefIP\resp\intpos.sts'
    TEFAuttar.ArqResp = 'C:\Auttar_TefIP\resp\intpos.001'
    TEFAuttar.GPExeName = 'C:\Program Files (x86)\Auttar\IntegradorTEF-IP.exe'
    TEFGood.ArqTemp = 'C:\good\gettemp.dat'
    TEFGood.ArqReq = 'C:\good\getreq.dat'
    TEFGood.ArqSTS = 'C:\good\getstat.dat'
    TEFGood.ArqResp = 'C:\good\getresp.dat'
    TEFGood.GPExeName = 'C:\good\GETGoodMed.exe'
    TEFFoxWin.ArqTemp = 'C:\FwTEF\req\intpos.tmp'
    TEFFoxWin.ArqReq = 'C:\FwTEF\req\intpos.001'
    TEFFoxWin.ArqSTS = 'C:\FwTEF\rsp\intpos.sts'
    TEFFoxWin.ArqResp = 'C:\FwTEF\rsp\intpos.001'
    TEFFoxWin.GPExeName = 'C:\FwTEF\bin\FwTEF.exe'
    TEFCliDTEF.ArqResp = ''
    TEFPetrocard.ArqTemp = 'C:\CardTech\req\intpos.tmp'
    TEFPetrocard.ArqReq = 'C:\CardTech\req\intpos.001'
    TEFPetrocard.ArqSTS = 'C:\CardTech\resp\intpos.sts'
    TEFPetrocard.ArqResp = 'C:\CardTech\resp\intpos.001'
    TEFPetrocard.GPExeName = 'C:\CardTech\sac.exe'
    TEFCrediShop.ArqTemp = 'C:\tef_cshp\req\intpos.tmp'
    TEFCrediShop.ArqReq = 'C:\tef_cshp\req\intpos.001'
    TEFCrediShop.ArqSTS = 'C:\tef_cshp\resp\intpos.sts'
    TEFCrediShop.ArqResp = 'C:\tef_cshp\resp\intpos.001'
    TEFCrediShop.GPExeName = 'C:\tef_cshp\vpos_tef.exe'
    TEFTicketCar.ArqTemp = 'C:\TCS\TX\INTTCS.tmp'
    TEFTicketCar.ArqReq = 'C:\TCS\TX\INTTCS.001'
    TEFTicketCar.ArqSTS = 'C:\TCS\RX\INTTCS.RET'
    TEFTicketCar.ArqResp = 'C:\TCS\RX\INTTCS.001'
    TEFTicketCar.GPExeName = 'C:\TCS\tcs.exe'
    TEFTicketCar.NumLoja = 0
    TEFTicketCar.NumCaixa = 0
    TEFTicketCar.AtualizaPrecos = False
    TEFConvCard.ArqTemp = 'C:\ger_convenio\tx\crtsol.tmp'
    TEFConvCard.ArqReq = 'C:\ger_convenio\tx\crtsol.001'
    TEFConvCard.ArqSTS = 'C:\ger_convenio\rx\crtsol.ok'
    TEFConvCard.ArqResp = 'C:\ger_convenio\rx\crtsol.001'
    TEFConvCard.GPExeName = 'C:\ger_convcard\convcard.exe'
    TEFCliSiTefModular.ArqTemp = 'C:\Client\req\intpos.tmp'
    TEFCliSiTefModular.ArqReq = 'C:\Client\req\intpos.001'
    TEFCliSiTefModular.ArqSTS = 'C:\Client\resp\intpos.sts'
    TEFCliSiTefModular.ArqResp = 'C:\Client\resp\intpos.001'
    TEFCliSiTefModular.GPExeName = 'C:\Client\ClientSiTef.exe'
    TEFDirecao.ArqTemp = 'C:\TEF_DIAL\req\intpos.tmp'
    TEFDirecao.ArqReq = 'C:\TEF_DIAL\req\intpos.001'
    TEFDirecao.ArqSTS = 'C:\TEF_DIAL\resp\intpos.sts'
    TEFDirecao.ArqResp = 'C:\TEF_DIAL\resp\intpos.001'
    TEFDirecao.GPExeName = 'C:\DPOS8\Bin\GPDirecao.exe'
    TEFElgin.ArqTemp = 'C:\Cliente\req\intpos.tmp'
    TEFElgin.ArqReq = 'C:\Cliente\req\intpos.001'
    TEFElgin.ArqSTS = 'C:\Cliente\resp\intpos.sts'
    TEFElgin.ArqResp = 'C:\Cliente\resp\intpos.001'
    TEFElgin.GPExeName = 'C:\ELGIN\TEFPassivo\E1_TEFPay_Passivo.exe'
    OnAguardaResp = ACBrTEFD1AguardaResp
    OnExibeMsg = ACBrTEFD1ExibeMsg
    OnBloqueiaMouseTeclado = ACBrTEFD1BloqueiaMouseTeclado
    OnComandaECF = ACBrTEFD1ComandaECF
    OnComandaECFAbreVinculado = ACBrTEFD1ComandaECFAbreVinculado
    OnComandaECFImprimeVia = ACBrTEFD1ComandaECFImprimeVia
    OnInfoECF = ACBrTEFD1InfoECF
    OnAntesFinalizarRequisicao = ACBrTEFD1AntesFinalizarRequisicao
    OnDepoisConfirmarTransacoes = ACBrTEFD1DepoisConfirmarTransacoes
    OnDepoisCancelarTransacoes = ACBrTEFD1DepoisCancelarTransacoes
    Left = 605
    Top = 429
  end
  object ACBrPosPrinter1: TACBrPosPrinter
    ConfigBarras.MostrarCodigo = False
    ConfigBarras.LarguraLinha = 0
    ConfigBarras.Altura = 0
    ConfigBarras.Margem = 0
    ConfigQRCode.Tipo = 2
    ConfigQRCode.LarguraModulo = 4
    ConfigQRCode.ErrorLevel = 0
    LinhasEntreCupons = 0
    Left = 736
    Top = 432
  end
end
