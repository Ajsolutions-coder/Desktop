object DMControleGeladeira: TDMControleGeladeira
  OldCreateOrder = False
  Height = 565
  Width = 1034
  object fdtrnsControleGeladeira: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 85
    Top = 32
  end
  object fdqryTB_CONT_GELADEIRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsControleGeladeira
    SQL.Strings = (
      'select *'
      'from tb_vitrine'
      'where '
      '   ('
      '      (tb_vitrine.vit_empresa = :vit_empresa)'
      '   and '
      '      (tb_vitrine.vit_id = :vit_id)'
      '   )'
      '')
    Left = 285
    Top = 94
    ParamData = <
      item
        Name = 'VIT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VIT_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CONT_GELADEIRAVIT_EMPRESA: TIntegerField
      FieldName = 'VIT_EMPRESA'
      Origin = 'VIT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONT_GELADEIRAVIT_ID: TIntegerField
      FieldName = 'VIT_ID'
      Origin = 'VIT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONT_GELADEIRAVIT_DT_EMISSAO: TDateField
      FieldName = 'VIT_DT_EMISSAO'
      Origin = 'VIT_DT_EMISSAO'
    end
    object fdqryTB_CONT_GELADEIRAVIT_USUARIO: TIntegerField
      FieldName = 'VIT_USUARIO'
      Origin = 'VIT_USUARIO'
    end
    object fdqryTB_CONT_GELADEIRAVIT_STATUS: TStringField
      FieldName = 'VIT_STATUS'
      Origin = 'VIT_STATUS'
      Size = 1
    end
  end
  object dsTB_CONT_GELADEIRA: TDataSource
    DataSet = fdqryTB_CONT_GELADEIRA
    Left = 285
    Top = 144
  end
  object fdqryLISTA_CONT_GELADEIRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsControleGeladeira
    SQL.Strings = (
      'select '
      '    tb_vitrine.*,'
      '    tb_usuario.usu_nome'
      'from tb_vitrine'
      
        '   left outer join tb_usuario on (tb_vitrine.vit_usuario = tb_us' +
        'uario.usu_id)'
      'where '
      '   ('
      '      (tb_vitrine.vit_empresa = :vit_empresa)  '
      '   and '
      '      (tb_vitrine.vit_status <> '#39'C'#39')'
      '   )'
      'order by tb_vitrine.vit_id desc')
    Left = 85
    Top = 94
    ParamData = <
      item
        Name = 'VIT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CONT_GELADEIRAVIT_EMPRESA: TIntegerField
      FieldName = 'VIT_EMPRESA'
      Origin = 'VIT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONT_GELADEIRAVIT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VIT_ID'
      Origin = 'VIT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONT_GELADEIRAVIT_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'VIT_DT_EMISSAO'
      Origin = 'VIT_DT_EMISSAO'
    end
    object fdqryLISTA_CONT_GELADEIRAVIT_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'VIT_USUARIO'
      Origin = 'VIT_USUARIO'
    end
    object fdqryLISTA_CONT_GELADEIRAVIT_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'VIT_STATUS'
      Origin = 'VIT_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONT_GELADEIRAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Respons'#225'vel Confer'#234'ncia'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_CONT_GELADEIRA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONT_GELADEIRA
    Left = 85
    Top = 144
  end
  object fdqryTB_CONT_GELADEIRA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsControleGeladeira
    SQL.Strings = (
      'select *'
      'from tb_vitrine_itens'
      'where '
      '   ('
      '      (tb_vitrine_itens.viti_empresa = :viti_empresa)'
      '   and '
      '      (tb_vitrine_itens.viti_vitrine = :viti_vitrine)'
      '   and '
      '      (tb_vitrine_itens.viti_sequencial = :viti_sequencial)'
      '   )')
    Left = 285
    Top = 193
    ParamData = <
      item
        Name = 'VITI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VITI_VITRINE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VITI_SEQUENCIAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CONT_GELADEIRA_ITEMVITI_EMPRESA: TIntegerField
      FieldName = 'VITI_EMPRESA'
      Origin = 'VITI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONT_GELADEIRA_ITEMVITI_VITRINE: TIntegerField
      FieldName = 'VITI_VITRINE'
      Origin = 'VITI_VITRINE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONT_GELADEIRA_ITEMVITI_SEQUENCIAL: TIntegerField
      FieldName = 'VITI_SEQUENCIAL'
      Origin = 'VITI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONT_GELADEIRA_ITEMVITI_PRODUTO: TIntegerField
      FieldName = 'VITI_PRODUTO'
      Origin = 'VITI_PRODUTO'
    end
    object fdqryTB_CONT_GELADEIRA_ITEMVITI_QTDE: TBCDField
      FieldName = 'VITI_QTDE'
      Origin = 'VITI_QTDE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONT_GELADEIRA_ITEMVITI_ORIGEM: TStringField
      FieldName = 'VITI_ORIGEM'
      Origin = 'VITI_ORIGEM'
      Size = 30
    end
    object fdqryTB_CONT_GELADEIRA_ITEMVITI_ID_ORIGEM: TIntegerField
      FieldName = 'VITI_ID_ORIGEM'
      Origin = 'VITI_ID_ORIGEM'
    end
  end
  object dsTB_CONT_GELADEIRA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_CONT_GELADEIRA_ITEM
    Left = 285
    Top = 242
  end
  object fdqryLISTA_CONT_GELADEIRA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsControleGeladeira
    SQL.Strings = (
      'select'
      '    tb_vitrine_itens.*,'
      '    tb_produto.prd_descricao'
      'from tb_vitrine_itens'
      
        '   left outer join tb_produto on (tb_vitrine_itens.viti_empresa ' +
        '= tb_produto.prd_empresa) and (tb_vitrine_itens.viti_produto = t' +
        'b_produto.prd_id)'
      'where '
      '   ('
      '      (tb_vitrine_itens.viti_empresa = :viti_empresa)'
      '   and '
      '      (tb_vitrine_itens.viti_vitrine = :viti_vitrine)'
      '   )'
      'order by tb_vitrine_itens.viti_sequencial desc')
    Left = 85
    Top = 193
    ParamData = <
      item
        Name = 'VITI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VITI_VITRINE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CONT_GELADEIRA_ITEMVITI_EMPRESA: TIntegerField
      FieldName = 'VITI_EMPRESA'
      Origin = 'VITI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONT_GELADEIRA_ITEMVITI_VITRINE: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VITI_VITRINE'
      Origin = 'VITI_VITRINE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONT_GELADEIRA_ITEMVITI_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'VITI_SEQUENCIAL'
      Origin = 'VITI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONT_GELADEIRA_ITEMVITI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'VITI_PRODUTO'
      Origin = 'VITI_PRODUTO'
    end
    object fdqryLISTA_CONT_GELADEIRA_ITEMVITI_QTDE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'VITI_QTDE'
      Origin = 'VITI_QTDE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONT_GELADEIRA_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryLISTA_CONT_GELADEIRA_ITEMVITI_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'VITI_ORIGEM'
      Origin = 'VITI_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_CONT_GELADEIRA_ITEMVITI_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'VITI_ID_ORIGEM'
      Origin = 'VITI_ID_ORIGEM'
    end
  end
  object dsLISTA_CONT_GELADEIRA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONT_GELADEIRA_ITEM
    Left = 85
    Top = 242
  end
  object fdqryLISTA_MOV_GELADEIRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsControleGeladeira
    SQL.Strings = (
      'SELECT '
      '    vi.vit_id,'
      '    vi.vit_dt_emissao,'
      '    p.prd_id,'
      '    p.prd_descricao,'
      '    SUM(vti.viti_qtde) AS viti_qtde,'
      
        '    SUM(COALESCE(v.quantidade_vendida, 0)) AS quantidade_vendida' +
        ','
      
        '    (SUM(vti.viti_qtde) - SUM(COALESCE(v.quantidade_vendida, 0))' +
        ') AS quantidade_disponivel'
      'FROM '
      '    tb_vitrine_itens vti'
      'JOIN '
      
        '    tb_produto p ON vti.viti_empresa = p.prd_empresa AND vti.vit' +
        'i_produto = p.prd_id'
      'JOIN '
      
        '    tb_vitrine vi ON vi.vit_empresa = vti.viti_empresa AND vi.vi' +
        't_id = vti.viti_vitrine'
      'LEFT JOIN '
      '    (SELECT '
      '         pv.prdm_empresa,'
      '         pv.prdm_dt_movimento,'
      '         pv.prdm_produto,'
      '         pv.prdm_origem_movimento,'
      '         pv.prdm_tipo,'
      '         SUM(pv.prdm_quantidade) AS quantidade_vendida'
      '     FROM '
      '         tb_produto_movimento pv'
      '     GROUP BY'
      '         pv.prdm_empresa,'
      '         pv.prdm_dt_movimento,'
      '         pv.prdm_produto,'
      '         pv.prdm_origem_movimento,'
      '         pv.prdm_tipo) v'
      '    ON vti.viti_empresa = v.prdm_empresa'
      '       AND vti.viti_produto = v.prdm_produto'
      '       AND vi.vit_dt_emissao = v.prdm_dt_movimento'
      
        '       AND (v.prdm_origem_movimento = '#39'ORCAMENTO'#39' OR v.prdm_orig' +
        'em_movimento = '#39'BX.COMPOSICAO'#39')'
      '       AND (v.prdm_tipo = '#39'SAI'#39')'
      'WHERE'
      '    vi.vit_empresa = :vit_empresa'
      '    AND (vi.vit_status = '#39'A'#39' OR vi.vit_status = '#39'F'#39')'
      '    AND vi.vit_dt_emissao = :vit_dt_emissao'
      'GROUP BY '
      '    vi.vit_id,'
      '    vi.vit_dt_emissao,'
      '    p.prd_id,'
      '    p.prd_descricao'
      'ORDER BY '
      '    p.prd_id;')
    Left = 509
    Top = 97
    ParamData = <
      item
        Name = 'VIT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VIT_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_MOV_GELADEIRAVIT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VIT_ID'
      Origin = 'VIT_ID'
      Required = True
    end
    object fdqryLISTA_MOV_GELADEIRAVIT_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'VIT_DT_EMISSAO'
      Origin = 'VIT_DT_EMISSAO'
    end
    object fdqryLISTA_MOV_GELADEIRAPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      Required = True
    end
    object fdqryLISTA_MOV_GELADEIRAPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryLISTA_MOV_GELADEIRAVITI_QTDE: TBCDField
      DisplayLabel = 'Entrada'
      FieldName = 'VITI_QTDE'
      Origin = 'VITI_QTDE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_GELADEIRAQUANTIDADE_VENDIDA: TBCDField
      DisplayLabel = 'Qtde Vendida'
      FieldName = 'QUANTIDADE_VENDIDA'
      Origin = 'QUANTIDADE_VENDIDA'
      Precision = 18
    end
    object fdqryLISTA_MOV_GELADEIRAQUANTIDADE_DISPONIVEL: TBCDField
      DisplayLabel = 'Qtde Dispon'#237'vel'
      FieldName = 'QUANTIDADE_DISPONIVEL'
      Origin = 'QUANTIDADE_DISPONIVEL'
      Precision = 18
    end
  end
  object dsLISTA_MOV_GELADEIRA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOV_GELADEIRA
    Left = 509
    Top = 146
  end
  object frxDBDtsControleGeladeira: TfrxDBDataset
    UserName = 'frxDBDtsControleGeladeira'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRD_ID=PRD_ID'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'VITI_QTDE=VITI_QTDE'
      'QUANTIDADE_VENDIDA=QUANTIDADE_VENDIDA'
      'QUANTIDADE_DISPONIVEL=QUANTIDADE_DISPONIVEL'
      'VIT_ID=VIT_ID'
      'VIT_DT_EMISSAO=VIT_DT_EMISSAO')
    DataSet = fdqryLISTA_MOV_GELADEIRA
    BCDToCurrency = False
    Left = 509
    Top = 193
  end
  object frxREL_LISTA_GELADEIRA: TfrxReport
    Tag = 1
    Version = '5.3.16'
    DotMatrixReport = False
    EngineOptions.PrintIfEmpty = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 45597.758272581020000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      '                    '
      'begin       '
      '          '
      'end.')
    ShowProgress = False
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 509
    Top = 242
    Datasets = <
      item
        DataSet = frxDBDtsControleGeladeira
        DataSetName = 'frxDBDtsControleGeladeira'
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
    object RelListagemControleGeladeira: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -8
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 72.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      EndlessHeight = True
      ResetPageNumbers = True
      object ItensOrcamento: TfrxMasterData
        FillType = ftBrush
        Height = 16.629923700000000000
        Top = 211.653680000000000000
        Width = 260.787570000000000000
        DataSet = frxDBDtsControleGeladeira
        DataSetName = 'frxDBDtsControleGeladeira'
        RowCount = 0
        Stretched = True
        object Memo5: TfrxMemoView
          Align = baClient
          Width = 260.787570000000000000
          Height = 16.629923700000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.377952760000000000
          Width = 120.188976380000000000
          Height = 11.338582680000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxDBDtsControleGeladeira
          DataSetName = 'frxDBDtsControleGeladeira'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsControleGeladeira."PRD_DESCRICAO"]')
          ParentFont = False
          WordBreak = True
        end
        object Memo18: TfrxMemoView
          Left = 121.921259840000000000
          Top = 2.377952760000000000
          Width = 44.220455350000000000
          Height = 11.338582680000000000
          DataField = 'VITI_QTDE'
          DataSet = frxDBDtsControleGeladeira
          DataSetName = 'frxDBDtsControleGeladeira'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsControleGeladeira."VITI_QTDE"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 167.203495790000000000
          Top = 2.377952760000000000
          Width = 44.220455350000000000
          Height = 11.338582680000000000
          DataField = 'QUANTIDADE_VENDIDA'
          DataSet = frxDBDtsControleGeladeira
          DataSetName = 'frxDBDtsControleGeladeira'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsControleGeladeira."QUANTIDADE_VENDIDA"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 212.671841340000000000
          Top = 2.377952760000000000
          Width = 44.220455350000000000
          Height = 11.338582680000000000
          DataField = 'QUANTIDADE_DISPONIVEL'
          DataSet = frxDBDtsControleGeladeira
          DataSetName = 'frxDBDtsControleGeladeira'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsControleGeladeira."QUANTIDADE_DISPONIVEL"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 108.089010350000000000
        Top = 18.897650000000000000
        Width = 260.787570000000000000
        object Memo24: TfrxMemoView
          Top = 91.868540350000000000
          Width = 260.787570000000000000
          Height = 13.228346460000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 0.921259840000000000
          Top = 92.624445860000000000
          Width = 120.188976380000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DESCRICAO DO PRODUTO')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 121.921259840000000000
          Top = 92.624445860000000000
          Width = 44.220455350000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'ENTRADA')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 167.203495790000000000
          Top = 92.624445860000000000
          Width = 44.220455350000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'VENDIDO')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 212.671841340000000000
          Top = 92.624445860000000000
          Width = 44.220455350000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'RESTA')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 0.921259840000000000
          Top = 75.047619050000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'CONTROLE: [frxDBDtsControleGeladeira."VIT_ID"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 0.921259840000000000
          Top = 60.000000000000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'DATA: [frxDBDtsControleGeladeira."VIT_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Top = 31.456710000000000000
          Width = 260.787570000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Controle Geladeira/Vitrine')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Top = 2.482640350000000000
          Width = 260.787570000000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Top = 188.976500000000000000
        Width = 260.787570000000000000
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 111.118110236220000000
        Top = 249.448980000000000000
        Width = 260.787570000000000000
        object Memo1: TfrxMemoView
          Top = 1.078850000000000000
          Width = 266.456690470000000000
          Height = 106.166634210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            ''
            ''
            ''
            'Ass: ___________________________________'
            ''
            '.')
          ParentFont = False
        end
      end
    end
  end
end
