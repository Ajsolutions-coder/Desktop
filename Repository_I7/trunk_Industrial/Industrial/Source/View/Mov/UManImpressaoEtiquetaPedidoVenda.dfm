inherited frmManImpressaoEtiquetaPedidoVenda: TfrmManImpressaoEtiquetaPedidoVenda
  Caption = 'Impress'#227'o de Etiquetas'
  ClientHeight = 544
  ClientWidth = 949
  OnClose = FormClose
  ExplicitTop = 2
  ExplicitWidth = 955
  ExplicitHeight = 573
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 498
    Width = 949
    ExplicitTop = 498
    ExplicitWidth = 949
    inherited btnFechar: TBitBtn
      Left = 817
      Top = 60
      ExplicitLeft = 817
      ExplicitTop = 60
    end
    inherited btnCancelar: TBitBtn
      Left = 694
      ExplicitLeft = 694
    end
    inherited btnConfirmar: TBitBtn
      Left = 819
      ExplicitLeft = 819
    end
  end
  inherited pnlDados: TPanel
    Width = 949
    Height = 498
    ExplicitWidth = 949
    ExplicitHeight = 498
    inherited pgcManutencao: TPageControl
      Width = 945
      Height = 494
      ExplicitWidth = 945
      ExplicitHeight = 494
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 937
        ExplicitHeight = 466
        inherited pnlDadosPrincipais: TPanel
          Width = 937
          Height = 466
          ExplicitWidth = 937
          ExplicitHeight = 466
          object grpProdutos: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 69
            Width = 927
            Height = 392
            Align = alClient
            BiDiMode = bdLeftToRight
            Caption = '| Itens do Pedido  |'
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
            TabOrder = 0
            object cxgrdItens: TcxGrid
              Left = 5
              Top = 15
              Width = 917
              Height = 372
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              ExplicitLeft = 4
              ExplicitTop = 14
              object cxgrdItensDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DMPedidoVenda.dsLISTA_PEDIDO_VENDA_ITEM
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
                    Format = ',0.00'
                    Kind = skSum
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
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
                OptionsView.RowSeparatorColor = clBtnHighlight
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdItensDBTableView1PEVI_SEQUENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_SEQUENCIA'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Options.Editing = False
                  Width = 37
                end
                object cxgrdItensDBTableView1PEVI_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_PRODUTO'
                  Options.Editing = False
                  Width = 69
                end
                object cxgrdItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Options.Editing = False
                  Width = 602
                end
                object cxgrdItensDBTableView1PEVI_UN_VENDA: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_UN_VENDA'
                  Options.Editing = False
                end
                object cxgrdItensDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_QUANTIDADE'
                  Options.Editing = False
                  Width = 74
                end
                object cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETA: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_QUANTIDADE_ETIQUETA'
                  PropertiesClassName = 'TcxCalcEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.ImmediatePost = True
                  Properties.OnEditValueChanged = cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETAPropertiesEditValueChanged
                  Styles.Content = cxstylCor3
                  Width = 75
                end
                object cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETA_CX: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_QUANTIDADE_ETIQUETA_CX'
                  PropertiesClassName = 'TcxCalcEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.ImmediatePost = True
                  Properties.OnEditValueChanged = cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETA_CXPropertiesEditValueChanged
                  Visible = False
                  Styles.Content = cxstyl1
                  Width = 75
                end
              end
              object cxgrdItensItens: TcxGridLevel
                GridView = cxgrdItensDBTableView1
              end
            end
          end
          object grpCabecalho: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 927
            Height = 58
            Align = alTop
            Caption = '| N'#250'mero Pedido |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            DesignSize = (
              927
              58)
            object btnFiltrarDados: TBitBtn
              Left = 136
              Top = 20
              Width = 139
              Height = 31
              Anchors = [akLeft, akBottom]
              Caption = 'Filtrar Dados [F2]'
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
                00FFFF00FFFF00FF004B00004B00004B00004B00FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF7A7A7A7A7A7A7A7A7A7A7A7AFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF015D0428CC4F45F6802FD7
                51008100004B00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF848484
                C1C1C1DADADAC1C1C19292927A7A7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF015D0428CC4F45F6802FD751008100004B00FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF848484C1C1C1DADADAC9C9C98D8D8D7A7A7AFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF015D0428CC4F45F6802FD7
                51008100004B00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF848484
                C1C1C1DADADAC1C1C19292927A7A7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF015D0428CC4F45F67F2FD751008100004B00FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF848484C1C1C1DADADAC9C9C98D8D8D7A7A7AFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF015D0428CC4F45F6802FD7
                51008100004B00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF848484
                C1C1C1DADADAC1C1C19292927A7A7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF015D0432A54B2EBB551CA92F149110004B00FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF848484B8B8B8B8B8B8B5B5B5A1A1A17A7A7AFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF015D04189D3323C55319B64111A7
                2C0A9A19038108004B00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF848484A9A9A9
                B8B8B8B5B5B5A9A9A9A1A1A19292927A7A7AFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF01
                5D041DA5392DD35E23C55318B23D11A72C099816028906007600004B00FF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FF848484A9A9A9C9C9C9B8B8B8B5B5B5A1A1A1A1A1A19292928D
                8D8D7A7A7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF015D0423AC4036E16A29CD5A1FBF4D18B23D0DA0
                21079613028906008100007600004B00FF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF848484B5B5B5D0D0D0C1C1C1
                B8B8B8A9A9A9A9A9A99E9E9E9292928D8D8D8D8D8D7A7A7AFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF015D0428B44541
                EF7634DD6729CD5A1FBF4D13AB300DA02105910E008100008100008100007600
                004B00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FF848484B8B8B8D0D0D0C9C9C9C1C1C1B8B8B8A9A9A9A1A1A19E9E9E9292928D
                8D8D8D8D8D8D8D8D7A7A7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF015D0428B44549FB803EEB7334DD6723C55319B64113AB300A9A
                19079613008100008100008100008100007600004B00FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FF848484B8B8B8DADADADADADAC9C9C9C1C1C1
                B5B5B5A9A9A9A1A1A19E9E9E8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D7A7A7AFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF015D0428B44549FB8047F87E3B
                E76F2FD76223C55319B64111A72C0A9A19048E0A008100008100008100008100
                008100007600004B00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF848484B8B8
                B8E1E1E1DADADAD0D0D0C9C9C9B8B8B8B5B5B5A9A9A9A1A1A19292928D8D8D8D
                8D8D8D8D8D8D8D8D8D8D8D8D8D8D7A7A7AFF00FFFF00FFFF00FFFF00FFFF00FF
                015D04189D3334CC59189D33189D3310801E076A0F05670D05670D015D04015D
                04015D04015D04015D04015D04006600006600007600007600004B00FF00FFFF
                00FFFF00FFFF00FF848484A9A9A9C1C1C1B5B5B5A9A9A99E9E9E8D8D8D8D8D8D
                8484848484848484848484847A7A7A8484848484848484848484848D8D8D8484
                847A7A7AFF00FFFF00FFFF00FF015D04004B00004B00015D04015D0401690200
                76000786120A8C1B81FFFE00CCE900B1CA00A6BD0A4A5228B44520A539189D33
                1488230C7315004B00004B00004B00FF00FFFF00FF8484847A7A7A7A7A7A8484
                847A7A7A8D8D8D8D8D8D9292929E9E9EF4F4F4B5B5B5A1A1A1A1A1A1848484B5
                B5B5B5B5B5A9A9A99E9E9E9292927A7A7A7A7A7A7A7A7AFF00FF015D04015D04
                007600007600C47B00C47B00C47B00C47B000A9A1911A72C13AB3081FFFE00C9
                E300C4E000C9E30D586245F67F49FB8049FB8049FB8049FB8034CC59055E0800
                4B008484847A7A7A8D8D8D8D8D8DA1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A1
                A9A9A9F4F4F4A9A9A9B5B5B5A9A9A98D8D8DDADADADADADAE1E1E1DADADAE1E1
                E1C1C1C18D8D8D7A7A7AFF00FF015D04006600C47B00E5C65BE3C152E0B83BDA
                AB1FC47B0011A72C13AB3019B64181FFFE00D7F400D7F400D7F40D586234CC59
                20A53919932BFF78FF004B00004B00FF00FFFF00FF848484848484696969B5B5
                B5A9A9A9A1A1A18D8D8DA1A1A1A9A9A9B5B5B5B5B5B5F4F4F4B5B5B5B5B5B5B5
                B5B58D8D8DC9C9C9A9A9A9A9A9A9F4F4F47A7A7A7A7A7AFF00FFFF00FFFF00FF
                FF00FFE2AB6FEFDC98EDD78AE7C966E0B83BC47B00004B00004B00004B00004B
                0081FFFE00D7F40D5862004B00004B00004B00FF78FFFF78FF760376FF00FFFF
                00FFFF00FFFF00FFFF00FFB8B8B8D0D0D0C9C9C9B5B5B5A1A1A1A9A9A97A7A7A
                7A7A7A7A7A7A7A7A7AF4F4F4B5B5B58D8D8D7A7A7A7A7A7A7A7A7AF4F4F4F4F4
                F48D8D8DFF00FFFF00FFFF00FFFF00FFFF00FFE2AB6FF8F2D4F6E9BDEDD78AE3
                C152C47B00FF00FFFF00FFFF00FFFF00FFFF00FF54E6F7FF00FFFF00FFFF00FF
                FA95FAFF78FFFC00FC760376760376FF00FFFF00FFFF00FFFF00FFB8B8B8F4F4
                F4E1E1E1C9C9C9A9A9A9A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFE1E1E1FF
                00FFFF00FFFF00FFF9F9F9F4F4F4B5B5B58D8D8D8D8D8DFF00FFFF00FFFF00FF
                FF00FFE2AB6FFFFFFFF8F2D4EFDC98E5C65BFF7E00FF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFA95FAFA95FAFC00FCFC00FCFC00FC76037676
                0376FF00FFFF00FFFF00FFB5B5B5F9F9F9F4F4F4C9C9C9B8B8B8B5B5B5FF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF9F9F9F9F9F9B5B5B5B5B5
                B5B5B5B58D8D8D8D8D8DFF00FFFF00FFFF00FFFF00FFE2AB6FE2AB6FE2AB6FE2
                AB6FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FA95FAFA95FAFC00FC760376760376FF00FFFF00FFFF00FFFF00FFFF00FFB5B5
                B5B8B8B8B8B8B8B8B8B8FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFF9F9F9F9F9F9B5B5B58D8D8D8D8D8DFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFA95FAFF78FF760376FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF9F9F9F4F4
                F48D8D8DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF78FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFF4F4F4FF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 1
              OnClick = btnFiltrarDadosClick
            end
            object edtCodigo: TcxTextEdit
              Left = 10
              Top = 20
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -19
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 122
            end
            object btnRepetirQtde: TBitBtn
              Left = 278
              Top = 20
              Width = 139
              Height = 31
              Anchors = [akLeft, akBottom]
              Caption = 'Atualizar Qtde [F3]'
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
                FFFF00FFFF00FFFF00FFFF00FFFF00FF92635D8E5D598E5D598E5D598E5D598E
                5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D59
                8E5D598E5D5980504BFF00FFFF00FFFF00FFFF00FFFF00FF9F9F9F9C9C9C9C9C
                9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                9C9C9C9C9C9C9C9C9C9C9C9C9C9C909090FF00FFFF00FFFF00FFFF00FFFF00FF
                93655EEFD3B4F6DAB6F3D5ADF2D1A5F0CE9EEFCB97EFC791EEC589EBC182EBC0
                80EBC080EBC080EBC080EBC080EBC080EDC180EABF7F80504BFF00FFFF00FFFF
                00FFFF00FFFF00FFA0A0A0E3E3E3E7E7E7E2E2E2DFDFDFDCDCDCD8D8D8D6D6D6
                D3D3D3CFCFCFCECECECECECECECECECECECECECECECECECECECECECDCDCD9090
                90FF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8F4DABBF2D5B1F0D1AAEF
                CFA3EECB9DEDC796EDC58FEBC188EABF82E9BD7FE9BD7FE9BD7FE9BD7FE9BD7F
                EABF7FE7BC7E80504BFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0E5E5E5E8E8
                E8E3E3E3E0E0E0DDDDDDDADADAD7D7D7D5D5D5D1D1D1CECECECCCCCCCCCCCCCC
                CCCCCCCCCCCCCCCCCDCDCDCCCCCC909090FF00FFFF00FFFF00FFFF00FFFF00FF
                93655FEED7C0F6E0C1F2D9B8F2D4B1F0D1AAEFCFA4EECB9DEDC796EDC58FEBC1
                89EABF82E9BD7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E80504BFF00FFFF00FFFF
                00FFFF00FFFF00FFA0A0A0E8E8E8EAEAEAE6E6E6E3E3E3E0E0E0DEDEDEDADADA
                D7D7D7D5D5D5D2D2D2CECECECCCCCCCCCCCCCCCCCCCCCCCCCDCDCDCCCCCC9090
                90FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5F7E2C7F3DCBFF2D8B700
                7000F0D1AAEFCEA3B1B874007000007000007000ADAD60E9BD7FE9BD7FE9BD7F
                EABF7FE7BC7E80504BFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0E9E9E9EDED
                EDE8E8E8E6E6E6A9A9A9E0E0E0DDDDDDB7B7B7A9A9A9A9A9A9A9A9A9ABABABCC
                CCCCCCCCCCCCCCCCCDCDCDCCCCCC909090FF00FFFF00FFFF00FFFF00FFFF00FF
                936560F0DECCF8E6CFF6E0C6F3DCBD007000047503B2BD7F007000B1B874EDC7
                96B0B46B007000ADAF62E9BD7FE9BD7FEABF7FE7BC7E80504BFF00FFFF00FFFF
                00FFFF00FFFF00FFA1A1A1EDEDEDF1F1F1ECECECE8E8E8A9A9A9A9A9A9BDBDBD
                A9A9A9B7B7B7D7D7D7B1B1B1A9A9A9ACACACCCCCCCCCCCCCCDCDCDCCCCCC9090
                90FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3FAEAD7F6E3CEF4DEC500
                7000007000007000B2BD7FEFCEA3EECB9DEDC797B0B46B007000E9BD81E9BD7F
                EABF7FE7BC7E80504BFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1F0F0F0F3F3
                F3EFEFEFEBEBEBA9A9A9A9A9A9A9A9A9BDBDBDDDDDDDDADADAD7D7D7B1B1B1A9
                A9A9CDCDCDCCCCCCCDCDCDCCCCCC909090FF00FFFF00FFFF00FFFF00FFFF00FF
                986963F2E6DAFAEEDEF7E7D4F6E2CB007000007000007000007000F0D1A9EFCE
                A3EECB9DEDC796007000EBC189E9BD81EABF7FE7BC7E80504BFF00FFFF00FFFF
                00FFFF00FFFF00FFA4A4A4F2F2F2F6F6F6F1F1F1EEEEEEA9A9A9A9A9A9A9A9A9
                A9A9A9DFDFDFDDDDDDDADADAD7D7D7A9A9A9D2D2D2CDCDCDCDCDCDCCCCCC9090
                90FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1FBF2E6F8EADCF7E6D300
                7000007000007000007000007000F0D1AAEFCEA4EDCB9CEDC796EBC58FEBC188
                EABF82E7BB7E80504BFF00FFFF00FFFF00FFFF00FFFF00FFA7A7A7F5F5F5FAFA
                FAF5F5F5F1F1F1A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9E0E0E0DEDEDED9D9D9D7
                D7D7D4D4D4D1D1D1CECECECCCCCC909090FF00FFFF00FFFF00FFFF00FFFF00FF
                A37266F6EEE9FCF6EDF8EFE3F7EADAF7E6D3F6E2CCF4DEC5F3DCBDF2D8B6F0D5
                B0F0D1AAEFCEA3EECA9CEDC795EBC48EEBC288E7BC8080504BFF00FFFF00FFFF
                00FFFF00FFFF00FFA9A9A9F9F9F9FAFAFAF8F8F8F4F4F4F1F1F1EFEFEFEBEBEB
                E8E8E8E5E5E5E2E2E2E0E0E0DDDDDDDADADAD6D6D6D4D4D4D1D1D1CCCCCC9090
                90FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0FEFBF6FBF3EBF8EEE3F8
                EBDCF7E7D3F6E2CCF4E0C5007000007000007000007000007000EDCB9CEDC795
                EDC58FE9BF8780504BFF00FFFF00FFFF00FFFF00FFFF00FFACACACFAFAFAFAFA
                FAFAFAFAF8F8F8F5F5F5F1F1F1EFEFEFEBEBEBA9A9A9A9A9A9A9A9A9A9A9A9A9
                A9A9D9D9D9D6D6D6D5D5D5D0D0D0909090FF00FFFF00FFFF00FFFF00FFFF00FF
                AC7969FAF6F4FFFFFEFEF8F3FBF2EA007000F8EBDAF7E6D3F7E2CCF6E0C50070
                00007000007000007000EFCEA3EECB9CEEC996EAC18E80504BFF00FFFF00FFFF
                00FFFF00FFFF00FFAEAEAEFAFAFAFAFAFAFAFAFAFAFAFAA9A9A9F4F4F4F1F1F1
                EFEFEFECECECA9A9A9A9A9A9A9A9A9A9A9A9DDDDDDDADADAD7D7D7D3D3D39090
                90FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4FFFFFFFFFEFBFEF7F000
                7000BAD4AAF8EADAF7E7D3F6E2CBB7C792007000007000007000F0D1A9EFCEA1
                EECB9CEBC59280504BFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1FAFAFAFAFA
                FAFAFAFAFAFAFAA9A9A9D6D6D6F4F4F4F1F1F1EEEEEEC9C9C9A9A9A9A9A9A9A9
                A9A9DFDFDFDDDDDDDADADAD6D6D6909090FF00FFFF00FFFF00FFFF00FFFF00FF
                B6816CFAF6F4FFFFFFFFFFFFFFFCFBBCDAB4007000B8D3AAF8EBDCB7CC9D0070
                00B7C792047503007000F2D4AFF0D1A9F0CFA3EDC99980504BFF00FFFF00FFFF
                00FFFF00FFFF00FFB3B3B3FAFAFAFAFAFAFAFAFAFAFAFADCDCDCA9A9A9D6D6D6
                F5F5F5CECECEA9A9A9C9C9C9A9A9A9A9A9A9E2E2E2DFDFDFDEDEDED8D8D89090
                90FF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4FFFFFFFFFFFFFFFFFFFF
                FEFBBCDAB4007000007000007000B7CC9DF6E2CBF6DEC4007000F2D8B6F0D4AF
                EFD0A7CEB49180504BFF00FFFF00FFFF00FFFF00FFFF00FFB6B6B6FAFAFAFAFA
                FAFAFAFAFAFAFAFAFAFADCDCDCA9A9A9A9A9A9A9A9A9CECECEEEEEEEEBEBEBA9
                A9A9E5E5E5E2E2E2DFDFDFCBCBCB909090FF00FFFF00FFFF00FFFF00FFFF00FF
                C0896FFBF7F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF2EAFAEEE2F8EB
                DAF7E6D3F6E2CBF6DEC4F3DCBDE5CEAFC4B096A1927F80504BFF00FFFF00FFFF
                00FFFF00FFFF00FFB8B8B8FAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFA
                FAFAFAF8F8F8F4F4F4F1F1F1EEEEEEEBEBEBE8E8E8DEDEDEC9C9C9B3B3B39090
                90FF00FFFF00FFFF00FFFF00FFFF00FFC58C70FBF7F4FFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFCFBFCF8F2FBF3EAF8EEE2F8EAD9F8E7D4FAE9D0E0D0BAB8AB9A
                A79C8BA4978680504BFF00FFFF00FFFF00FFFF00FFFF00FFBABABAFAFAFAFAFA
                FAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAF7F7F7F4F4F4F2F2F2F1
                F1F1E0E0E0C6C6C6BABABAB7B7B7909090FF00FFFF00FFFF00FFFF00FFFF00FF
                CB9173FBF7F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFCF7F0FBF2
                E9FBF2E5E9D3C4A0675BA0675BA0675BA0675BA0675BA0675BFF00FFFF00FFFF
                00FFFF00FFFF00FFBDBDBDFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFA
                FAFAFAFAFAFAFAFAFAF9F9F9E7E7E7A4A4A4A4A4A4A4A4A4A4A4A4A4A4A4A4A4
                A4FF00FFFF00FFFF00FFFF00FFFF00FFCF9674FBF7F6FFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFCFAFCF7F0FFFAEFDAC0B6A0675BDAA16BDD984F
                E2903AEA8923A5686BFF00FFFF00FFFF00FFFF00FFFF00FFBFBFBFFAFAFAFAFA
                FAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFADDDDDDA4
                A4A4C0C0C0B4B4B4ACACACA3A3A3ABABABFF00FFFF00FFFF00FFFF00FFFF00FF
                D49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC
                FBFFFEF7DDC4BCA0675BEAB474EFA952F6A036A5686BFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFC2C2C2FAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFA
                FAFAFAFAFAFAFAFAFAFAFAFAE0E0E0A4A4A4C9C9C9BCBCBCB1B1B1ABABABFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7C2A0675BEAB273EFA751
                A5686BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC2C2C2FAFAFAFAFA
                FAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAE2E2E2A4
                A4A4C8C8C8BBBBBBABABABFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                D49875FFFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFE2D0CEA0675BEDB572A5686BFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFC2C2C2FAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFAFA
                FAFAFAFAFAFAFAFAFAFAFAFAE8E8E8A4A4A4C9C9C9ABABABFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFCF8E68CF8E68CF8E68CF8E68CF8E68CF
                8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68A0675BA5686BFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBABABABABABABABA
                BABABABABABABABABABABABABABABABABABABABABABABABABABABABABABABAA4
                A4A4ABABABFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 2
              OnClick = btnRepetirQtdeClick
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 96
    Top = 508
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 184
    Top = 508
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 256
    Top = 508
    PixelsPerInch = 96
  end
  object cxstylrpstry1: TcxStyleRepository
    PixelsPerInch = 96
    object cxstyl1: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 14147071
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object fdmEtiquetas: TFDMemTable
    Active = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 728
    Top = 177
    object fdqryEtiquetasCol01_Linha01: TStringField
      FieldName = 'Col01_Linha01'
      Size = 255
    end
    object fdqryEtiquetasCol01_Linha02: TStringField
      FieldName = 'Col01_Linha02'
      Size = 255
    end
    object fdqryEtiquetasCol01_Linha03: TStringField
      FieldName = 'Col01_Linha03'
      Size = 255
    end
    object fdqryEtiquetasCol01_Linha04: TStringField
      FieldName = 'Col01_Linha04'
      Size = 255
    end
    object fdqryEtiquetasCol02_Linha01: TStringField
      FieldName = 'Col02_Linha01'
      Size = 255
    end
    object fdqryEtiquetasCol02_Linha02: TStringField
      FieldName = 'Col02_Linha02'
      Size = 255
    end
    object fdqryEtiquetasCol02_Linha03: TStringField
      FieldName = 'Col02_Linha03'
      Size = 255
    end
    object fdqryEtiquetasCol02_Linha04: TStringField
      FieldName = 'Col02_Linha04'
      Size = 255
    end
  end
  object frxdbdtstEtiqueta: TfrxDBDataset
    UserName = 'frxDBDatasetEtiqueta'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Col01_Linha01=Col01_Linha01'
      'Col01_Linha02=Col01_Linha02'
      'Col01_Linha03=Col01_Linha03'
      'Col01_Linha04=Col01_Linha04'
      'Col02_Linha01=Col02_Linha01'
      'Col02_Linha02=Col02_Linha02'
      'Col02_Linha03=Col02_Linha03'
      'Col02_Linha04=Col02_Linha04')
    DataSet = fdmEtiquetas
    BCDToCurrency = False
    Left = 728
    Top = 225
  end
  object frxEtiqueta: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42970.689604062500000000
    ReportOptions.LastChange = 42971.372330324080000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 728
    Top = 273
    Datasets = <
      item
        DataSet = frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = ''
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelEtiquetaPedidoVendaZebra100x40: TfrxReportPage
      PaperWidth = 100.000000000000000000
      PaperHeight = 40.000000000000000000
      PaperSize = 256
      LeftMargin = 2.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 2.000000000000000000
      BottomMargin = 5.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 120.944877010000000000
        Top = 18.897650000000000000
        Width = 362.834880000000000000
        Columns = 1
        ColumnWidth = 377.952755905512000000
        DataSet = frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
        RowCount = 0
        object frxDBDatasetEtiquetaCol01_Linha01: TfrxMemoView
          Left = 4.000000000000000000
          Top = 24.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha01'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha01"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha02: TfrxMemoView
          Left = 4.000000000000000000
          Top = 49.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha02'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha02"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha03: TfrxMemoView
          Left = 4.000000000000000000
          Top = 74.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha03'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha03"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha04: TfrxMemoView
          Left = 4.000000000000000000
          Top = 99.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha04'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha04"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 4.000000000000000000
          Top = 0.102350000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
      end
    end
  end
end
