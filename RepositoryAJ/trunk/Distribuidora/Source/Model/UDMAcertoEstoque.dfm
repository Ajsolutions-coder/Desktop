object DMAcertoEstoque: TDMAcertoEstoque
  OldCreateOrder = False
  Height = 265
  Width = 574
  object fdtrnsAcertoEstoque: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 40
  end
  object fdqryLISTA_ACERTO_ESTOQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAcertoEstoque
    SQL.Strings = (
      'select '
      '    tb_acerto_estoque.ace_empresa,'
      '    tb_acerto_estoque.ace_id,'
      '    tb_acerto_estoque.ace_tipo_estoque,'
      '    tb_acerto_estoque.ace_status,'
      '    tb_acerto_estoque.ace_produto,'
      '    tb_acerto_estoque.ace_estoque_novo,'
      '    tb_acerto_estoque.ace_estoque_antigo,'
      '    tb_acerto_estoque.ace_preco_venda_antigo,'
      '    tb_acerto_estoque.ace_preco_venda_novo,'
      '    tb_acerto_estoque.ace_dt_emissao,'
      '    tb_acerto_estoque.ace_dt_lancamento,'
      '    tb_acerto_estoque.ace_usuario,'
      '    tb_acerto_estoque.ace_grade,'
      '    tb_acerto_estoque.ace_historico,'
      '    tb_produto.prd_descricao,'
      '    tb_grade.gra_descricao'
      'from tb_acerto_estoque'
      
        '   left outer join tb_grade on (tb_acerto_estoque.ace_empresa = ' +
        'tb_grade.gra_empresa) and (tb_acerto_estoque.ace_grade = tb_grad' +
        'e.gra_id)'
      
        '   left outer join tb_produto on (tb_acerto_estoque.ace_empresa ' +
        '= tb_produto.prd_empresa) and (tb_acerto_estoque.ace_produto = t' +
        'b_produto.prd_id)'
      'where '
      '   ('
      '      (tb_acerto_estoque.ace_empresa = :ace_empresa)'
      '   )'
      'order by tb_acerto_estoque.ace_id desc')
    Left = 72
    Top = 112
    ParamData = <
      item
        Name = 'ACE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_ACERTO_ESTOQUEACE_EMPRESA: TIntegerField
      FieldName = 'ACE_EMPRESA'
      Origin = 'ACE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ACE_ID'
      Origin = 'ACE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'ACE_PRODUTO'
      Origin = 'ACE_PRODUTO'
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_ESTOQUE_NOVO: TBCDField
      DisplayLabel = 'Estoque Novo'
      FieldName = 'ACE_ESTOQUE_NOVO'
      Origin = 'ACE_ESTOQUE_NOVO'
      Precision = 18
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_ESTOQUE_ANTIGO: TBCDField
      DisplayLabel = 'Estoque Antigo'
      FieldName = 'ACE_ESTOQUE_ANTIGO'
      Origin = 'ACE_ESTOQUE_ANTIGO'
      Precision = 18
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Acerto'
      FieldName = 'ACE_DT_EMISSAO'
      Origin = 'ACE_DT_EMISSAO'
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'ACE_DT_LANCAMENTO'
      Origin = 'ACE_DT_LANCAMENTO'
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'ACE_USUARIO'
      Origin = 'ACE_USUARIO'
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'ACE_GRADE'
      Origin = 'ACE_GRADE'
    end
    object fdqryLISTA_ACERTO_ESTOQUEPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ACERTO_ESTOQUEGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grade'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ACE_STATUS'
      Origin = 'ACE_STATUS'
      Size = 1
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'ACE_HISTORICO'
      Origin = 'ACE_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_TIPO_ESTOQUE: TStringField
      DisplayLabel = 'Tipo Estoque'
      FieldName = 'ACE_TIPO_ESTOQUE'
      Origin = 'ACE_TIPO_ESTOQUE'
      Size = 1
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_PRECO_VENDA_ANTIGO: TBCDField
      FieldName = 'ACE_PRECO_VENDA_ANTIGO'
      Origin = 'ACE_PRECO_VENDA_ANTIGO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ACERTO_ESTOQUEACE_PRECO_VENDA_NOVO: TBCDField
      FieldName = 'ACE_PRECO_VENDA_NOVO'
      Origin = 'ACE_PRECO_VENDA_NOVO'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_ACERTO_ESTOQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAcertoEstoque
    SQL.Strings = (
      'select '
      '    tb_acerto_estoque.ace_empresa,'
      '    tb_acerto_estoque.ace_id,'
      '    tb_acerto_estoque.ace_tipo_estoque,'
      '    tb_acerto_estoque.ace_status,'
      '    tb_acerto_estoque.ace_produto,'
      '    tb_acerto_estoque.ace_estoque_novo,'
      '    tb_acerto_estoque.ace_estoque_antigo,'
      '    tb_acerto_estoque.ace_dt_emissao,'
      '    tb_acerto_estoque.ace_dt_lancamento,'
      '    tb_acerto_estoque.ace_usuario,'
      '    tb_acerto_estoque.ace_historico,'
      '    tb_acerto_estoque.ace_grade,'
      '    tb_acerto_estoque.ace_setor_movimento,'
      '    tb_acerto_estoque.ace_referencia,'
      '    tb_acerto_estoque.ace_preco_venda_novo,'
      '    tb_acerto_estoque.ace_preco_venda_antigo'
      'from tb_acerto_estoque'
      'where '
      '   ('
      '      (tb_acerto_estoque.ace_empresa = :ace_empresa)'
      '   and '
      '      (tb_acerto_estoque.ace_id = :ace_id)'
      '   )')
    Left = 249
    Top = 112
    ParamData = <
      item
        Name = 'ACE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ACE_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ACERTO_ESTOQUEACE_EMPRESA: TIntegerField
      FieldName = 'ACE_EMPRESA'
      Origin = 'ACE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ACERTO_ESTOQUEACE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ACE_ID'
      Origin = 'ACE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ACERTO_ESTOQUEACE_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'ACE_PRODUTO'
      Origin = 'ACE_PRODUTO'
    end
    object fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_NOVO: TBCDField
      DisplayLabel = 'Estoque Novo'
      FieldName = 'ACE_ESTOQUE_NOVO'
      Origin = 'ACE_ESTOQUE_NOVO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_ANTIGO: TBCDField
      DisplayLabel = 'Estoque Antigo'
      FieldName = 'ACE_ESTOQUE_ANTIGO'
      Origin = 'ACE_ESTOQUE_ANTIGO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_ACERTO_ESTOQUEACE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Acerto'
      FieldName = 'ACE_DT_EMISSAO'
      Origin = 'ACE_DT_EMISSAO'
    end
    object fdqryTB_ACERTO_ESTOQUEACE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'ACE_DT_LANCAMENTO'
      Origin = 'ACE_DT_LANCAMENTO'
    end
    object fdqryTB_ACERTO_ESTOQUEACE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'ACE_USUARIO'
      Origin = 'ACE_USUARIO'
    end
    object fdqryTB_ACERTO_ESTOQUEACE_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'ACE_GRADE'
      Origin = 'ACE_GRADE'
    end
    object fdqryTB_ACERTO_ESTOQUEACE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ACE_STATUS'
      Origin = 'ACE_STATUS'
      Size = 1
    end
    object fdqryTB_ACERTO_ESTOQUEACE_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'ACE_HISTORICO'
      Origin = 'ACE_HISTORICO'
      Size = 100
    end
    object fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE: TStringField
      DisplayLabel = 'Tipo Estoque'
      FieldName = 'ACE_TIPO_ESTOQUE'
      Origin = 'ACE_TIPO_ESTOQUE'
      Size = 1
    end
    object fdqryTB_ACERTO_ESTOQUEACE_SETOR_MOVIMENTO: TIntegerField
      FieldName = 'ACE_SETOR_MOVIMENTO'
      Origin = 'ACE_SETOR_MOVIMENTO'
    end
    object fdqryTB_ACERTO_ESTOQUEACE_REFERENCIA: TStringField
      FieldName = 'ACE_REFERENCIA'
      Origin = 'ACE_REFERENCIA'
    end
    object fdqryTB_ACERTO_ESTOQUEACE_PRECO_VENDA_NOVO: TBCDField
      FieldName = 'ACE_PRECO_VENDA_NOVO'
      Origin = 'ACE_PRECO_VENDA_NOVO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ACERTO_ESTOQUEACE_PRECO_VENDA_ANTIGO: TBCDField
      FieldName = 'ACE_PRECO_VENDA_ANTIGO'
      Origin = 'ACE_PRECO_VENDA_ANTIGO'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_ACERTO_ESTOQUE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ACERTO_ESTOQUE
    Left = 72
    Top = 176
  end
  object dsTB_ACERTO_ESTOQUE: TDataSource
    DataSet = fdqryTB_ACERTO_ESTOQUE
    Left = 250
    Top = 176
  end
  object fdqryREL_ACERTO_ESTOQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAcertoEstoque
    SQL.Strings = (
      'select '
      '    tb_acerto_estoque.ace_empresa,'
      '    tb_acerto_estoque.ace_id,'
      '    Case tb_acerto_estoque.ace_status when '#39'A'#39' then '#39'ATIVO'#39
      '                                      when '#39'C'#39' then '#39'CANCELADO'#39
      '    end as ace_status,'
      '    tb_acerto_estoque.ace_produto,'
      '    tb_acerto_estoque.ace_estoque_novo,'
      '    tb_acerto_estoque.ace_estoque_antigo,'
      '    tb_acerto_estoque.ace_dt_emissao,'
      '    tb_acerto_estoque.ace_dt_lancamento,'
      '    tb_acerto_estoque.ace_usuario,'
      '    tb_acerto_estoque.ace_historico,    '
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_usuario.usu_nome'
      'from tb_acerto_estoque'
      
        '   left outer join tb_grade on (tb_acerto_estoque.ace_empresa = ' +
        'tb_grade.gra_empresa) and (tb_acerto_estoque.ace_grade = tb_grad' +
        'e.gra_id)'
      
        '   left outer join tb_produto on (tb_acerto_estoque.ace_empresa ' +
        '= tb_produto.prd_empresa) and (tb_acerto_estoque.ace_produto = t' +
        'b_produto.prd_id)'
      
        '   left outer join tb_usuario on (tb_acerto_estoque.ace_usuario ' +
        '= tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_acerto_estoque.ace_empresa = :ace_empresa)'
      '   )'
      
        'order by tb_acerto_estoque.ace_dt_emissao, tb_acerto_estoque.ace' +
        '_id')
    Left = 440
    Top = 56
    ParamData = <
      item
        Name = 'ACE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_ACERTO_ESTOQUEACE_EMPRESA: TIntegerField
      FieldName = 'ACE_EMPRESA'
      Origin = 'ACE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_ACERTO_ESTOQUEACE_ID: TIntegerField
      FieldName = 'ACE_ID'
      Origin = 'ACE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_ACERTO_ESTOQUEACE_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ACE_STATUS'
      Origin = 'ACE_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_ACERTO_ESTOQUEACE_PRODUTO: TIntegerField
      FieldName = 'ACE_PRODUTO'
      Origin = 'ACE_PRODUTO'
    end
    object fdqryREL_ACERTO_ESTOQUEACE_ESTOQUE_NOVO: TBCDField
      FieldName = 'ACE_ESTOQUE_NOVO'
      Origin = 'ACE_ESTOQUE_NOVO'
      Precision = 18
    end
    object fdqryREL_ACERTO_ESTOQUEACE_ESTOQUE_ANTIGO: TBCDField
      FieldName = 'ACE_ESTOQUE_ANTIGO'
      Origin = 'ACE_ESTOQUE_ANTIGO'
      Precision = 18
    end
    object fdqryREL_ACERTO_ESTOQUEACE_DT_EMISSAO: TDateField
      FieldName = 'ACE_DT_EMISSAO'
      Origin = 'ACE_DT_EMISSAO'
    end
    object sqltmstmpfldREL_ACERTO_ESTOQUEACE_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ACE_DT_LANCAMENTO'
      Origin = 'ACE_DT_LANCAMENTO'
    end
    object fdqryREL_ACERTO_ESTOQUEACE_USUARIO: TIntegerField
      FieldName = 'ACE_USUARIO'
      Origin = 'ACE_USUARIO'
    end
    object fdqryREL_ACERTO_ESTOQUEACE_HISTORICO: TStringField
      FieldName = 'ACE_HISTORICO'
      Origin = 'ACE_HISTORICO'
      Size = 100
    end
    object fdqryREL_ACERTO_ESTOQUEPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_ACERTO_ESTOQUEUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_ACERTO_ESTOQUEPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
  end
  object frxdbdtstREL_ACERTO_ESTOQUE: TfrxDBDataset
    UserName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ACE_EMPRESA=ACE_EMPRESA'
      'ACE_ID=ACE_ID'
      'ACE_STATUS=ACE_STATUS'
      'ACE_PRODUTO=ACE_PRODUTO'
      'ACE_ESTOQUE_NOVO=ACE_ESTOQUE_NOVO'
      'ACE_ESTOQUE_ANTIGO=ACE_ESTOQUE_ANTIGO'
      'ACE_DT_EMISSAO=ACE_DT_EMISSAO'
      'ACE_DT_LANCAMENTO=ACE_DT_LANCAMENTO'
      'ACE_USUARIO=ACE_USUARIO'
      'ACE_HISTORICO=ACE_HISTORICO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'USU_NOME=USU_NOME'
      'PRD_UN_VENDA=PRD_UN_VENDA')
    DataSet = fdqryREL_ACERTO_ESTOQUE
    BCDToCurrency = False
    Left = 440
    Top = 112
  end
  object frxrprtREL_ACERTO_ESTOQUE: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44914.599063842590000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 440
    Top = 176
    Datasets = <
      item
        DataSet = frxdbdtstREL_ACERTO_ESTOQUE
        DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelatorioAcertoEstoque: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_ACERTO_ESTOQUE
        DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetREL_ESTOQUE_ACERTOACE_ID: TfrxMemoView
          Left = 71.929190000000000000
          Top = 2.779530000000000000
          Width = 64.252010000000000000
          Height = 15.118107800000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_ESTOQUE_ACERTO."ACE_ID"]')
          ParentFont = False
        end
        object frxDBDatasetREL_ESTOQUE_ACERTOACE_STATUS: TfrxMemoView
          Left = 138.078850000000000000
          Top = 2.779530000000000000
          Width = 71.811070000000000000
          Height = 15.118107800000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_ESTOQUE_ACERTO."ACE_STATUS"]')
          ParentFont = False
        end
        object frxDBDatasetREL_ESTOQUE_ACERTOACE_DT_EMISSAO: TfrxMemoView
          Left = 1.779530000000000000
          Top = 2.779530000000000000
          Width = 68.031540000000000000
          Height = 15.118107800000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_ESTOQUE_ACERTO."ACE_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_ESTOQUE_ACERTOPRD_DESCRICAO: TfrxMemoView
          Left = 211.669450000000000000
          Top = 2.779530000000000000
          Width = 277.795275590000000000
          Height = 15.118107800000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_ESTOQUE_ACERTO."ACE_PRODUTO">] - [<frxDBDatase' +
              'tREL_ESTOQUE_ACERTO."PRD_DESCRICAO">]')
          ParentFont = False
        end
        object frxDBDatasetREL_ESTOQUE_ACERTOACE_ESTOQUE_ANTIGO: TfrxMemoView
          Left = 524.504330000000000000
          Top = 2.779530000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_ESTOQUE_ACERTO."ACE_ESTOQUE_ANTIGO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_ESTOQUE_ACERTOACE_ESTOQUE_NOVO: TfrxMemoView
          Left = 599.094930000000000000
          Top = 2.779530000000000000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataField = 'ACE_ESTOQUE_NOVO'
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_ESTOQUE_ACERTO."ACE_ESTOQUE_NOVO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_ESTOQUE_ACERTOACE_HISTORICO: TfrxMemoView
          Left = 673.535870000000000000
          Top = 2.779530000000000000
          Width = 260.787570000000000000
          Height = 15.118120000000000000
          DataField = 'ACE_HISTORICO'
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_ESTOQUE_ACERTO."ACE_HISTORICO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_ESTOQUE_ACERTOUSU_NOME: TfrxMemoView
          Left = 937.748610000000000000
          Top = 2.779530000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          DataField = 'USU_NOME'
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_ESTOQUE_ACERTO."USU_NOME"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 492.118430000000000000
          Top = 2.779530000000000000
          Width = 30.992128430000000000
          Height = 15.118120000000000000
          DataField = 'PRD_UN_VENDA'
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_ESTOQUE_ACERTO."PRD_UN_VENDA"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 264.567100000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          Align = baWidth
          Width = 1046.929810000000000000
          Frame.Typ = [ftTop]
          Frame.Width = 2.000000000000000000
        end
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 971.339210000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 103.724490000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Top = 84.826840000000000000
          Width = 1043.150280000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 683.629723540000000000
          Top = 35.015745590000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 683.629723540000000000
          Top = 64.251966060000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.559060000000000000
          Top = 3.779530000000000000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 1.559060000000000000
          Top = 38.015770000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 1.559060000000000000
          Top = 68.031540000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          Left = 153.519790000000000000
          Top = 68.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          Left = 66.590600000000000000
          Top = 68.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 683.630167800000000000
          Top = 7.779530000000000000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          Left = 194.315090000000000000
          Top = 68.031540000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          Left = 71.929190000000000000
          Top = 86.708720000000000000
          Width = 64.252010000000000000
          Height = 15.118107800000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Acerto')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 138.078850000000000000
          Top = 86.708720000000000000
          Width = 71.811070000000000000
          Height = 15.118107800000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 1.779530000000000000
          Top = 86.708720000000000000
          Width = 68.031540000000000000
          Height = 15.118107800000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 211.669450000000000000
          Top = 86.708720000000000000
          Width = 277.795275590551200000
          Height = 15.118107800000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 524.504330000000000000
          Top = 86.708720000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Salto Antigo')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 599.094930000000000000
          Top = 86.708720000000000000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Novo')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 673.535870000000000000
          Top = 86.708720000000000000
          Width = 260.787570000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Hist'#243'rico do Acerto')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 937.748610000000000000
          Top = 86.708720000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Usu'#225'rio')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 492.118430000000000000
          Top = 86.708720000000000000
          Width = 30.992128430000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_ACERTO_ESTOQUE
          DataSetName = 'frxDBDatasetREL_ESTOQUE_ACERTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Unid.')
          ParentFont = False
        end
      end
    end
  end
end
