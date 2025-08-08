object DMGeradorRelatorios: TDMGeradorRelatorios
  Height = 368
  Width = 646
  object frxBMPExport1: TfrxBMPExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 32
    Top = 8
  end
  object frxJPEGExport1: TfrxJPEGExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 464
    Top = 8
  end
  object frxTIFFExport1: TfrxTIFFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 112
    Top = 8
  end
  object frxRTFExport1: TfrxRTFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    PictureType = gpPNG
    OpenAfterExport = False
    Wysiwyg = True
    Creator = 'Vision'
    SuppressPageHeadersFooters = False
    HeaderFooterMode = hfText
    AutoSize = False
    Left = 200
    Top = 8
  end
  object frxSimpleTextExport1: TfrxSimpleTextExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Frames = False
    EmptyLines = False
    OEMCodepage = False
    UTF8 = False
    OpenAfterExport = False
    DeleteEmptyColumns = True
    Left = 288
    Top = 64
  end
  object frxHTMLExport1: TfrxHTMLExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    OpenAfterExport = False
    FixedWidth = True
    Background = False
    Centered = False
    EmptyLines = True
    Print = False
    PictureType = gpPNG
    Outline = False
    Left = 280
    Top = 8
  end
  object frxPDFExport1: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    EmbedFontsIfProtected = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Transparency = False
    Author = 'Vision'
    Subject = 'Sisgem PDF'
    Creator = 'Vision'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    Left = 376
    Top = 8
  end
  object frxCSVExport1: TfrxCSVExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Separator = ';'
    OEMCodepage = False
    UTF8 = False
    OpenAfterExport = False
    NoSysSymbols = True
    ForcedQuotes = False
    Left = 128
    Top = 60
  end
  object frxGIFExport1: TfrxGIFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 208
    Top = 60
  end
  object frxDotMatrixExport1: TfrxDotMatrixExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    EscModel = 0
    GraphicFrames = False
    SaveToFile = False
    UseIniSettings = True
    Left = 32
    Top = 60
  end
  object frxPreview: TfrxReport
    Tag = 1
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 43180.824584838000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure ReportTitle1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  //Se tiver vendedor imprime'
      '//  if <vMostraDados> = '#39'N'#39' then'
      '//  begin'
      '//    mmDadosEmpresa.Visible := False;'
      '//    ReportTitle1.Height := 30;'
      '//  end;'
      ''
      '  //Se cliente for do tipo consumidor final n'#227'o imprime'
      '  if (<PDV."CLI_TIPO_PESSOA"> = '#39'C'#39') then'
      '  begin'
      '    ClienteHeader.Visible := False;'
      '  end;'
      '  //Se tiver vendedor imprime'
      '  if not(<PDV."PEV_VENDEDOR"> > 0) then'
      '  begin'
      '    VendedorHeader.Visible := False;'
      '  //  PedidoHeader.Height := 0.90;'
      '  end;'
      ''
      '  if not(<PDV."PEV_VALOR_DIFERENCA"> > 0) then'
      '  begin'
      '    TrocoFooter.Visible := False;'
      '  end;'
      ''
      'end;'
      ''
      ''
      'begin'
      ''
      'end.')
    OnUserFunction = frxPreviewUserFunction
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 376
    Top = 60
    Datasets = <
      item
      end
      item
      end
      item
      end>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vMostraRestante'
        Value = Null
      end
      item
        Name = 'vValorRestante'
        Value = Null
      end
      item
        Name = 'vMostraVendedor'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketOrcamento: TfrxReportPage
      PaperWidth = 72.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      ResetPageNumbers = True
      object VendedorHeader: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 16.411108940000000000
        Top = 321.260050000000000000
        Width = 260.787570000000000000
        object mmVendedor: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
          Height = 16.411108940000000000
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            'VENDEDOR: [PDV."PEV_VENDEDOR"] - [PDV."VDR_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 81.259844960000000000
        Top = 18.897650000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Width = 260.787570000000000000
          Height = 81.259844960000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          LineSpacing = 4.000000000000000000
          Memo.UTF8W = (
            '[PDV."EMP_FANTASIA"]'
            'CNPJ: [PDV."EMP_CNPJ"] '
            '[PDV."EMP_ENDERECO"], [PDV."EMP_NUMERO"] - [PDV."EMP_BAIRRO"]'
            '[PDV."EMP_CID_NOME"] - [PDV."EMP_UF"]'
            '[IIF(<PDV."EMP_TELEFONE"><>'#39#39','#39'Fone: '#39'+<PDV."EMP_TELEFONE">,'#39#39')]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end>
        end
      end
      object ItensOrcamento: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 32.125984250000000000
        Top = 419.527830000000000000
        Width = 260.787570000000000000
        RowCount = 0
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 0.934006839999995000
          Width = 26.738551050000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PDV_ITEM."PEVI_SEQUENCIA"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 15.670848949999990000
          Width = 72.092911050000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PDV_ITEM."PRD_CODIGO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 29.364705900000000000
          Top = 0.934006839999995000
          Width = 231.307120790000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PDV_ITEM."PEVI_DESCRICAO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 73.921259840000000000
          Top = 15.670848949999990000
          Width = 39.685039370000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDV_ITEM."PEVI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 114.631578950000000000
          Top = 15.670848949999990000
          Width = 26.456710000000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PDV_ITEM."PEVI_UN_VENDA"] X')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 143.305845790000000000
          Top = 15.670848949999990000
          Width = 51.779515350000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDV_ITEM."PEVI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 196.388276690000000000
          Top = 15.670848949999990000
          Width = 64.252010000000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDV_ITEM."PEVI_SUB_TOTAL"]')
          ParentFont = False
        end
      end
      object PedidoHeader: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.015738270000000000
        Top = 124.724490000000000000
        Width = 260.787570000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
          Height = 34.015738270000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 16.564978700000010000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'NUMERO: [PDV."PEV_ID"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 1.517359650000003000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'ARial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DATA: [PDV."PEV_DT_EMISSAO"]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 62.362204720000000000
        Top = 476.220780000000000000
        Width = 260.787570000000000000
        object Memo23: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
          Height = 62.362204720000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 167.279673750000000000
          Top = 2.161002629999985000
          Width = 92.598417870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDV."PEV_SUB_TOTAL"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 2.161002629999985000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'SUB-TOTAL (+):')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 167.279673750000000000
          Top = 16.842494740000010000
          Width = 92.598417870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDV."PEV_VALOR_DESCONTO"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 16.842494740000010000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'DESCONTO (-):')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 167.279673750000000000
          Top = 31.526705260000030000
          Width = 92.598417870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDV."PEV_VALOR_ACRESCIMO"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 31.526705260000030000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'ACR'#201'SCIMO (+):')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 167.279673750000000000
          Top = 46.474073679999950000
          Width = 92.598417870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDV."PEV_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 46.474073679999950000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR TOTAL:')
          ParentFont = False
        end
      end
      object Pagamentos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 15.874015750000000000
        Top = 563.149970000000000000
        Width = 260.787570000000000000
        RowCount = 0
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 167.279673750000000000
          Width = 92.598417870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDV_RECEBIMENTOS."REC_VALOR"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            '[PDV_RECEBIMENTOS."ESP_DESCRICAO"]')
          ParentFont = False
        end
      end
      object TRocoFooter: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 16.629911500000000000
        Top = 600.945270000000000000
        Width = 260.787570000000000000
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 167.279673750000000000
          Width = 92.598417870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDV."PEV_VALOR_DIFERENCA"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'TROCO:')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 111.248608570000000000
        Top = 676.535870000000000000
        Width = 260.787570000000000000
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Top = 0.755905510000047700
          Width = 266.456690470000000000
          Height = 106.166634210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            ''
            'OBRIGADO PELA PREFERENCIA'
            'VOLTE SEMPRE!'
            '*** SEM VALOR FISCAL ***'
            ''
            '.')
          ParentFont = False
        end
      end
      object CLienteHeader: TfrxColumnHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 77.781777270000000000
        Top = 181.417440000000000000
        Width = 260.787570000000000000
        object mmCliente: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 0.619665709999992400
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CLIENTE: [PDV."PEV_CLIENTE"] - [PDV."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmEndereco: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 30.823666229999990000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PDV."CLI_ENDERECO"], [PDV."CLI_NUMERO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmEndBaiCid: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 45.613139920000010000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PDV."CLI_BAIRRO"] - [PDV."CLI_CID_NOME"] - [PDV."CLI_UF"]')
          ParentFont = False
        end
        object mmEstCepTel: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 60.455245179999990000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CEP: [PDV."CLI_CEP"] - TEL: [PDV."CLI_TELEFONE"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object mmDocumentacao: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 15.737785710000000000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CNPJ/CPF: [PDV."CLI_CNPJ_CPF"]  I.E/C.I: [PDV."CLI_IE_RG"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object TituloHeader: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795300000000000000
        Top = 359.055350000000000000
        Width = 260.787570000000000000
        Condition = 'PDV."PEV_VENDEDOR"'
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
          Height = 37.795300000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 3.780229469999995000
          Width = 26.738551050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'SEQ.')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 19.517071579999990000
          Width = 72.092911050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'C'#211'DIGO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 29.364705900000000000
          Top = 3.780229469999995000
          Width = 231.307120790000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 73.921259840000000000
          Top = 19.517071579999990000
          Width = 39.685039370000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 114.631578950000000000
          Top = 19.517071579999990000
          Width = 22.677180000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'UN.')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 139.526315790000000000
          Top = 19.517071579999990000
          Width = 55.559045350000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'UNIT.(R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 196.388276690000000000
          Top = 19.517071579999990000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. ITEM(R$)')
          ParentFont = False
        end
      end
    end
  end
  object fdtrnsRel: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 32
    Top = 128
  end
  object fdqry_relatorio: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRel
    SQL.Strings = (
      'select * from RELATORIOARQUIVO'
      'where CDARQUIVO = :arquivo')
    Left = 432
    Top = 128
    ParamData = <
      item
        Name = 'ARQUIVO'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqry_relatorioCDARQUIVO: TStringField
      FieldName = 'CDARQUIVO'
      Origin = 'CDARQUIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry_relatorioCDPASTAMAE: TStringField
      FieldName = 'CDPASTAMAE'
      Origin = 'CDPASTAMAE'
    end
    object fdqry_relatorioNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 60
    end
    object fdqry_relatorioDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      Size = 150
    end
    object fdqry_relatorioARQUIVO: TBlobField
      FieldName = 'ARQUIVO'
      Origin = 'ARQUIVO'
    end
    object fdqry_relatorioEXPORTAR: TStringField
      FieldName = 'EXPORTAR'
      Origin = 'EXPORTAR'
      Size = 1
    end
    object fdqry_relatorioPERIODO_APP: TStringField
      FieldName = 'PERIODO_APP'
      Origin = 'PERIODO_APP'
      Size = 1
    end
    object fdqry_relatorioVENDEDOR_APP: TStringField
      FieldName = 'VENDEDOR_APP'
      Origin = 'VENDEDOR_APP'
      Size = 1
    end
    object fdqry_relatorioCLIENTE_APP: TStringField
      FieldName = 'CLIENTE_APP'
      Origin = 'CLIENTE_APP'
      Size = 1
    end
    object fdqry_relatorioEMPRESA_APP: TStringField
      FieldName = 'EMPRESA_APP'
      Origin = 'EMPRESA_APP'
      Size = 1
    end
    object fdqry_relatorioULTIMA_ALTERACAO: TSQLTimeStampField
      FieldName = 'ULTIMA_ALTERACAO'
      Origin = 'ULTIMA_ALTERACAO'
    end
  end
  object fdqry_relatorios: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRel
    SQL.Strings = (
      
        'select RELATORIOARQUIVO.*, relatoriopasta.nome as nome_pasta fro' +
        'm RELATORIOARQUIVO'
      
        'left outer join relatoriopasta on (relatorioarquivo.cdpastamae =' +
        ' relatoriopasta.cdpasta)'
      'where RELATORIOARQUIVO.CDPASTAMAE = :pastamae'
      'order by NOME')
    Left = 336
    Top = 128
    ParamData = <
      item
        Name = 'PASTAMAE'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqry_relatoriosCDARQUIVO: TStringField
      FieldName = 'CDARQUIVO'
      Origin = 'CDARQUIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry_relatoriosCDPASTAMAE: TStringField
      FieldName = 'CDPASTAMAE'
      Origin = 'CDPASTAMAE'
    end
    object fdqry_relatoriosNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 60
    end
    object fdqry_relatoriosDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      Size = 150
    end
    object fdqry_relatoriosARQUIVO: TBlobField
      FieldName = 'ARQUIVO'
      Origin = 'ARQUIVO'
    end
    object fdqry_relatoriosNOME_PASTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOME_PASTA'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqry_relatoriosEXPORTAR: TStringField
      FieldName = 'EXPORTAR'
      Origin = 'EXPORTAR'
      Size = 1
    end
    object fdqry_relatoriosPERIODO_APP: TStringField
      FieldName = 'PERIODO_APP'
      Origin = 'PERIODO_APP'
      Size = 1
    end
    object fdqry_relatoriosVENDEDOR_APP: TStringField
      FieldName = 'VENDEDOR_APP'
      Origin = 'VENDEDOR_APP'
      Size = 1
    end
    object fdqry_relatoriosCLIENTE_APP: TStringField
      FieldName = 'CLIENTE_APP'
      Origin = 'CLIENTE_APP'
      Size = 1
    end
    object fdqry_relatoriosEMPRESA_APP: TStringField
      FieldName = 'EMPRESA_APP'
      Origin = 'EMPRESA_APP'
      Size = 1
    end
    object fdqry_relatoriosULTIMA_ALTERACAO: TSQLTimeStampField
      FieldName = 'ULTIMA_ALTERACAO'
      Origin = 'ULTIMA_ALTERACAO'
    end
  end
  object fdqry_ultimotagpasta: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRel
    SQL.Strings = (
      'select MAX(CDPASTA) as MAIORPASTA'
      'from RELATORIOPASTA where '
      'CDPASTAMAE = :pasta')
    Left = 232
    Top = 128
    ParamData = <
      item
        Name = 'PASTA'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqry_ultimotagpastaMAIORPASTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MAIORPASTA'
      Origin = 'MAIORPASTA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqry_ultimotagrel: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRel
    SQL.Strings = (
      'select MAX(CDARQUIVO) as MAIORPASTA'
      'from RELATORIOARQUIVO where '
      'CDPASTAMAE = :pasta')
    Left = 128
    Top = 128
    ParamData = <
      item
        Name = 'PASTA'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqry_ultimotagrelMAIORPASTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MAIORPASTA'
      Origin = 'MAIORPASTA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object frxXLSExport1: TfrxXLSExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    ExportEMF = True
    AsText = False
    Background = True
    FastExport = True
    PageBreaks = True
    EmptyLines = True
    SuppressPageHeadersFooters = False
    Left = 48
    Top = 184
  end
  object frxXLSXExport1: TfrxXLSXExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    ChunkSize = 0
    OpenAfterExport = False
    PictureType = gpPNG
    Left = 136
    Top = 184
  end
  object frxFDComponents1: TfrxFDComponents
    DefaultDatabase = DMBase.fdconBase
    Left = 464
    Top = 64
  end
end
