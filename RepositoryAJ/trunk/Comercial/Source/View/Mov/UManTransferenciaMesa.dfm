inherited frmManTransferenciaMesa: TfrmManTransferenciaMesa
  Caption = 'Manuten'#231#227'o Transfer'#234'ncia de Comanda'
  ClientHeight = 525
  ClientWidth = 577
  OnClose = FormClose
  ExplicitWidth = 583
  ExplicitHeight = 554
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 470
    Width = 577
    Height = 55
    ExplicitTop = 470
    ExplicitWidth = 577
    ExplicitHeight = 55
    inherited btnFechar: TBitBtn
      Left = 444
      Top = 72
      ExplicitLeft = 444
      ExplicitTop = 72
    end
    inherited btnCancelar: TBitBtn
      Left = 331
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 331
      ExplicitTop = 2
      ExplicitHeight = 51
    end
    inherited btnConfirmar: TBitBtn
      Left = 453
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 453
      ExplicitTop = 2
      ExplicitHeight = 51
    end
    object grpMarcar: TGroupBox
      AlignWithMargins = True
      Left = 5
      Top = 2
      Width = 78
      Height = 48
      Margins.Top = 0
      Align = alLeft
      Caption = ' Selecionar '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      object btnDesmarcar: TBitBtn
        Left = 39
        Top = 21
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
        TabOrder = 0
        OnClick = btnDesmarcarClick
      end
      object btnMarcar: TBitBtn
        Left = 12
        Top = 21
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
        TabOrder = 1
        OnClick = btnMarcarClick
      end
    end
  end
  inherited pnlDados: TPanel
    Width = 577
    Height = 470
    ExplicitWidth = 577
    ExplicitHeight = 470
    inherited pgcManutencao: TPageControl
      Width = 573
      Height = 466
      ExplicitWidth = 573
      ExplicitHeight = 466
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 565
        ExplicitHeight = 438
        inherited pnlDadosPrincipais: TPanel
          Width = 565
          Height = 438
          ExplicitWidth = 565
          ExplicitHeight = 438
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 561
            Height = 434
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            object pnl2: TPanel
              AlignWithMargins = True
              Left = 5
              Top = 5
              Width = 551
              Height = 82
              Align = alTop
              TabOrder = 0
              object grp1: TGroupBox
                AlignWithMargins = True
                Left = 4
                Top = 4
                Width = 153
                Height = 74
                Align = alLeft
                Caption = '| Op'#231#227'o |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                object rbComanda: TRadioButton
                  Left = 16
                  Top = 25
                  Width = 113
                  Height = 17
                  Caption = 'Comanda'
                  TabOrder = 0
                  OnClick = rbComandaClick
                  OnKeyDown = rbComandaKeyDown
                end
                object rbMesa: TRadioButton
                  Left = 16
                  Top = 48
                  Width = 113
                  Height = 17
                  Caption = 'Mesa'
                  TabOrder = 1
                  OnClick = rbMesaClick
                  OnKeyDown = rbMesaKeyDown
                end
              end
              object grpOrigem: TcxGroupBox
                AlignWithMargins = True
                Left = 163
                Top = 4
                Align = alLeft
                Caption = '| Origem |'
                ParentFont = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -13
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 1
                Height = 74
                Width = 189
                object edtMesaOrigem: TcxTextEdit
                  Left = 11
                  Top = 34
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.UseLeftAlignmentOnEditing = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -16
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 0
                  OnKeyDown = edtMesaOrigemKeyDown
                  Width = 169
                end
              end
              object grpDestino: TcxGroupBox
                AlignWithMargins = True
                Left = 358
                Top = 4
                Align = alRight
                Caption = '| Destino |'
                ParentFont = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -13
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 2
                Height = 74
                Width = 189
                object edtMesaDestino: TcxTextEdit
                  Left = 10
                  Top = 34
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.UseLeftAlignmentOnEditing = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -16
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 0
                  OnKeyDown = edtMesaDestinoKeyDown
                  Width = 169
                end
              end
            end
            object pnl3: TPanel
              Left = 2
              Top = 90
              Width = 557
              Height = 342
              Align = alClient
              TabOrder = 1
              ExplicitLeft = 192
              ExplicitTop = 200
              ExplicitWidth = 185
              ExplicitHeight = 41
              object cxgrdMesa: TcxGrid
                Left = 271
                Top = -1
                Width = 280
                Height = 342
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                OnEnter = cxgrdComandaEnter
                object cxgrdbtblvwMesa: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  DataController.DataSource = DMOrcamento.dsJUNTAR_MESA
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
                  Styles.Selection = cxstylCorSel
                  object gridItensDBTableView1MesaORC_SELECIONADO: TcxGridDBColumn
                    DataBinding.FieldName = 'ORC_SELECIONADO'
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnChange = gridItensDBTableView1MesaORC_SELECIONADOPropertiesChange
                    Options.Filtering = False
                    Options.FilteringAddValueItems = False
                    Options.FilteringFilteredItemsList = False
                    Options.FilteringMRUItemsList = False
                    Width = 29
                  end
                  object gridItensDBTableView1MesaORC_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'ORC_ID'
                    Options.Editing = False
                  end
                  object gridItensDBTableView1MesaORC_MESA: TcxGridDBColumn
                    DataBinding.FieldName = 'ORC_MESA'
                    Options.Editing = False
                  end
                  object gridItensDBTableView1MesaORC_COMANDA: TcxGridDBColumn
                    DataBinding.FieldName = 'ORC_COMANDA'
                    Options.Editing = False
                  end
                  object gridItensDBTableView1MesaORC_VALOR_TOTAL: TcxGridDBColumn
                    DataBinding.FieldName = 'ORC_VALOR_TOTAL'
                    Options.Editing = False
                    Width = 88
                  end
                end
                object cxGridLevel1: TcxGridLevel
                  GridView = cxgrdbtblvwMesa
                end
              end
              object cxgrdComanda: TcxGrid
                Left = 2
                Top = 0
                Width = 263
                Height = 346
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                OnEnter = cxgrdComandaEnter
                object cxgrdbtblvwComanda: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  DataController.DataSource = DMOrcamento.dsJUNTAR_COMANDA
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
                  Styles.Selection = cxstylCorSel
                  object gridItensDBTableViewInventarioDBTableView1ORCI_SELECIONADO: TcxGridDBColumn
                    Caption = 'Sel.'
                    DataBinding.FieldName = 'ORCI_SELECIONADO'
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnChange = gridItensDBTableViewInventarioDBTableView1PRD_SELECIONADOPropertiesChange
                    Options.Filtering = False
                    Options.FilteringAddValueItems = False
                    Options.FilteringFilteredItemsList = False
                    Options.FilteringMRUItemsList = False
                    Width = 29
                  end
                  object gridItensDBTableViewInventarioDBTableView1ORCI_SEQUENCIAL: TcxGridDBColumn
                    Caption = 'Seq.'
                    DataBinding.FieldName = 'ORCI_SEQUENCIAL'
                    Options.Editing = False
                    Width = 31
                  end
                  object gridItensDBTableViewInventarioDBTableView1ORCI_PRODUTO_DIGITADO: TcxGridDBColumn
                    Caption = 'Produto'
                    DataBinding.FieldName = 'ORCI_PRODUTO_DIGITADO'
                    Options.Editing = False
                    Width = 59
                  end
                  object gridItensDBTableViewInventarioDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                    Caption = 'Descri'#231#227'o'
                    DataBinding.FieldName = 'PRD_DESCRICAO'
                    Options.Editing = False
                    Width = 171
                  end
                  object gridItensDBTableViewInventarioDBTableView1PRD_ESTOQUE: TcxGridDBColumn
                    Caption = 'Qtde'
                    DataBinding.FieldName = 'ORCI_QUANTIDADE'
                    HeaderHint = 'Estoque Atual'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 64
                  end
                  object gridItensDBTableViewInventarioDBTableView1ORCI_VALOR_TOTAL: TcxGridDBColumn
                    Caption = 'Vlr Item'
                    DataBinding.FieldName = 'ORCI_VALOR_TOTAL'
                    Options.Editing = False
                    Width = 62
                  end
                  object gridItensDBTableViewInventarioDBTableView1ORC_MESA: TcxGridDBColumn
                    Caption = 'Mesa'
                    DataBinding.FieldName = 'ORC_MESA'
                    Width = 51
                  end
                  object gridItensDBTableViewInventarioDBTableView1ORC_COMANDA: TcxGridDBColumn
                    Caption = 'Comanda'
                    DataBinding.FieldName = 'ORC_COMANDA'
                    Width = 54
                  end
                end
                object cxgrdlvlSelecao: TcxGridLevel
                  GridView = cxgrdbtblvwComanda
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    EnterAsTab = False
    Left = 264
    Top = 520
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 160
    Top = 520
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 64
    Top = 520
    PixelsPerInch = 96
  end
end
