object DMFichaProducao: TDMFichaProducao
  OldCreateOrder = False
  Height = 356
  Width = 784
  object fdtrnsFichaProducao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryTB_FICHA_PRODUCAO: TFDQuery
    OnCalcFields = fdqryTB_FICHA_PRODUCAOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFichaProducao
    SQL.Strings = (
      'select '
      '    tb_ficha_producao.fprd_empresa,'
      '    tb_ficha_producao.fprd_id,'
      '    tb_ficha_producao.fprd_status,'
      '    tb_ficha_producao.fprd_dt_emissao,'
      '    tb_ficha_producao.fprd_dt_producao,'
      '    tb_ficha_producao.fprd_dt_lancamento,'
      '    tb_ficha_producao.fprd_qtde_produtos,'
      '    tb_ficha_producao.fprd_usuario,'
      '    tb_ficha_producao.fprd_observacao,'
      '    tb_ficha_producao.fprd_peso_bruto,'
      '    tb_ficha_producao.fprd_peso_liquido,'
      '    tb_ficha_producao.fprd_colaborador'
      'from tb_ficha_producao'
      'where '
      '   ('
      '      (tb_ficha_producao.fprd_empresa = :fprd_empresa)'
      '   and '
      '      (tb_ficha_producao.fprd_id = :fprd_id)'
      '   )'
      '')
    Left = 80
    Top = 96
    ParamData = <
      item
        Name = 'FPRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FPRD_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FICHA_PRODUCAOFPRD_EMPRESA: TIntegerField
      FieldName = 'FPRD_EMPRESA'
      Origin = 'FPRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FICHA_PRODUCAOFPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FPRD_ID'
      Origin = 'FPRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FICHA_PRODUCAOFPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FPRD_STATUS'
      Origin = 'FPRD_STATUS'
      Size = 1
    end
    object fdqryTB_FICHA_PRODUCAOFPRD_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'FPRD_DT_EMISSAO'
      Origin = 'FPRD_DT_EMISSAO'
    end
    object fdqryTB_FICHA_PRODUCAOFPRD_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'FPRD_DT_LANCAMENTO'
      Origin = 'FPRD_DT_LANCAMENTO'
    end
    object fdqryTB_FICHA_PRODUCAOFPRD_QTDE_PRODUTOS: TIntegerField
      DisplayLabel = 'Qtde Produto'
      FieldName = 'FPRD_QTDE_PRODUTOS'
      Origin = 'FPRD_QTDE_PRODUTOS'
    end
    object fdqryTB_FICHA_PRODUCAOFPRD_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'FPRD_USUARIO'
      Origin = 'FPRD_USUARIO'
    end
    object fdqryTB_FICHA_PRODUCAOFPRD_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'FPRD_OBSERVACAO'
      Origin = 'FPRD_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_FICHA_PRODUCAOFPRD_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'FPRD_COLABORADOR'
      Origin = 'FPRD_COLABORADOR'
    end
    object fdqryTB_FICHA_PRODUCAOFPRD_DT_PRODUCAO: TDateField
      DisplayLabel = 'Dt. Produ'#231#227'o'
      FieldName = 'FPRD_DT_PRODUCAO'
      Origin = 'FPRD_DT_PRODUCAO'
    end
    object fdqryTB_FICHA_PRODUCAOFPRD_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'FPRD_PESO_BRUTO'
      Origin = 'FPRD_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FICHA_PRODUCAOFPRD_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'FPRD_PESO_LIQUIDO'
      Origin = 'FPRD_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FICHA_PRODUCAOFC_QTDE_PRODUTO: TIntegerField
      DisplayLabel = 'Qtde Produtos'
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_PRODUTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_FICHA_PRODUCAOFC_PESO_BRUTO: TCurrencyField
      DisplayLabel = 'Peso Bruto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_FICHA_PRODUCAOFC_PESO_LIQUIDO: TCurrencyField
      DisplayLabel = 'Peso L'#237'quido'
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object dsTB_FICHA_PRODUCAO: TDataSource
    DataSet = fdqryTB_FICHA_PRODUCAO
    Left = 80
    Top = 152
  end
  object fdqryLISTA_FICHA_PRODUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFichaProducao
    SQL.Strings = (
      'select '
      '    tb_ficha_producao.fprd_empresa,'
      '    tb_ficha_producao.fprd_id,'
      '    tb_ficha_producao.fprd_status,'
      '    tb_ficha_producao.fprd_dt_emissao,'
      '    tb_ficha_producao.fprd_dt_producao,'
      '    tb_ficha_producao.fprd_dt_lancamento,'
      '    tb_ficha_producao.fprd_qtde_produtos,'
      '    tb_ficha_producao.fprd_peso_bruto,'
      '    tb_ficha_producao.fprd_peso_liquido,'
      '    tb_ficha_producao.fprd_usuario,'
      '    tb_ficha_producao.fprd_observacao,'
      '    tb_ficha_producao.fprd_colaborador,'
      
        '    coalesce(tb_colaborador.col_nome, tb_colaborador.col_apelido' +
        ') as col_nome'
      'from tb_ficha_producao'
      
        '   left outer join tb_colaborador on (tb_ficha_producao.fprd_emp' +
        'resa = tb_colaborador.col_empresa) and (tb_ficha_producao.fprd_c' +
        'olaborador = tb_colaborador.col_id)'
      'where '
      '   ('
      '      (tb_ficha_producao.fprd_empresa = :fprd_empresa)'
      '   and '
      '      (tb_ficha_producao.fprd_dt_emissao = :fprd_dt_emissao)'
      '   )'
      'order by tb_ficha_producao.fprd_id desc')
    Left = 272
    Top = 96
    ParamData = <
      item
        Name = 'FPRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FPRD_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_FICHA_PRODUCAOFPRD_EMPRESA: TIntegerField
      FieldName = 'FPRD_EMPRESA'
      Origin = 'FPRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FICHA_PRODUCAOFPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FPRD_ID'
      Origin = 'FPRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FICHA_PRODUCAOFPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FPRD_STATUS'
      Origin = 'FPRD_STATUS'
      Size = 1
    end
    object fdqryLISTA_FICHA_PRODUCAOFPRD_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'FPRD_DT_EMISSAO'
      Origin = 'FPRD_DT_EMISSAO'
    end
    object fdqryLISTA_FICHA_PRODUCAOFPRD_DT_PRODUCAO: TDateField
      DisplayLabel = 'Dt. Produ'#231#227'o'
      FieldName = 'FPRD_DT_PRODUCAO'
      Origin = 'FPRD_DT_PRODUCAO'
    end
    object fdqryLISTA_FICHA_PRODUCAOFPRD_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'FPRD_DT_LANCAMENTO'
      Origin = 'FPRD_DT_LANCAMENTO'
    end
    object fdqryLISTA_FICHA_PRODUCAOFPRD_QTDE_PRODUTOS: TIntegerField
      DisplayLabel = 'Qtde Produto'
      FieldName = 'FPRD_QTDE_PRODUTOS'
      Origin = 'FPRD_QTDE_PRODUTOS'
    end
    object fdqryLISTA_FICHA_PRODUCAOFPRD_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'FPRD_USUARIO'
      Origin = 'FPRD_USUARIO'
    end
    object fdqryLISTA_FICHA_PRODUCAOFPRD_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'FPRD_OBSERVACAO'
      Origin = 'FPRD_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_FICHA_PRODUCAOFPRD_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'FPRD_COLABORADOR'
      Origin = 'FPRD_COLABORADOR'
    end
    object fdqryLISTA_FICHA_PRODUCAOCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome do Colaborador'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_FICHA_PRODUCAOFPRD_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'FPRD_PESO_BRUTO'
      Origin = 'FPRD_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FICHA_PRODUCAOFPRD_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'FPRD_PESO_LIQUIDO'
      Origin = 'FPRD_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_FICHA_PRODUCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FICHA_PRODUCAO
    Left = 272
    Top = 152
  end
  object fdqryTB_FICHA_PRODUCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFichaProducao
    SQL.Strings = (
      'select '
      '    tb_ficha_producao_item.fprdi_empresa,'
      '    tb_ficha_producao_item.fprdi_ficha_producao,'
      '    tb_ficha_producao_item.fprdi_sequencia,'
      '    tb_ficha_producao_item.fprdi_produto,'
      '    tb_ficha_producao_item.fprdi_quantidade,'
      '    tb_ficha_producao_item.fprdi_grade,'
      '    tb_ficha_producao_item.fprdi_unidade,'
      '    tb_ficha_producao_item.fprdi_tipo_produto,'
      '    tb_ficha_producao_item.fprdi_qtde_estoque,'
      '    tb_ficha_producao_item.fprdi_peso_liquido,'
      '    tb_ficha_producao_item.fprdi_peso_bruto,'
      '    tb_ficha_producao_item.fprdi_qtde_conversao,'
      '    tb_ficha_producao_item.fprdi_fator_conversao,'
      '    tb_ficha_producao_item.fprdi_observacao'
      'from tb_ficha_producao_item'
      'where '
      '   ('
      '      (tb_ficha_producao_item.fprdi_empresa = :fprdi_empresa)'
      '   and '
      
        '      (tb_ficha_producao_item.fprdi_ficha_producao = :fprdi_fich' +
        'a_producao)'
      '   and '
      
        '      (tb_ficha_producao_item.fprdi_sequencia = :fprdi_sequencia' +
        ')'
      '   )')
    Left = 88
    Top = 216
    ParamData = <
      item
        Name = 'FPRDI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FPRDI_FICHA_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'FPRDI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'FPRDI_EMPRESA'
      Origin = 'FPRDI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_FICHA_PRODUCAO: TIntegerField
      DisplayLabel = 'Ficha Produ'#231#227'o'
      FieldName = 'FPRDI_FICHA_PRODUCAO'
      Origin = 'FPRDI_FICHA_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'FPRDI_SEQUENCIA'
      Origin = 'FPRDI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'FPRDI_PRODUTO'
      Origin = 'FPRDI_PRODUTO'
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'FPRDI_QUANTIDADE'
      Origin = 'FPRDI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'FPRDI_GRADE'
      Origin = 'FPRDI_GRADE'
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 4
      FieldName = 'FPRDI_UNIDADE'
      Origin = 'FPRDI_UNIDADE'
      Size = 4
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_ESTOQUE: TBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'FPRDI_QTDE_ESTOQUE'
      Origin = 'FPRDI_QTDE_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'FPRDI_TIPO_PRODUTO'
      Origin = 'FPRDI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso l'#237'quido'
      FieldName = 'FPRDI_PESO_LIQUIDO'
      Origin = 'FPRDI_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'FPRDI_PESO_BRUTO'
      Origin = 'FPRDI_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'FPRDI_FATOR_CONVERSAO'
      Origin = 'FPRDI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'FPRDI_QTDE_CONVERSAO'
      Origin = 'FPRDI_QTDE_CONVERSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO: TStringField
      FieldName = 'FPRDI_OBSERVACAO'
      Origin = 'FPRDI_OBSERVACAO'
      Size = 1000
    end
  end
  object dsTB_FICHA_PRODUCAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_FICHA_PRODUCAO_ITEM
    Left = 88
    Top = 272
  end
  object fdqryLISTA_FICHA_PRODUCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFichaProducao
    SQL.Strings = (
      'select '
      '    tb_ficha_producao_item.fprdi_empresa,'
      '    tb_ficha_producao_item.fprdi_ficha_producao,'
      '    tb_ficha_producao_item.fprdi_sequencia,'
      '    tb_ficha_producao_item.fprdi_produto,'
      '    tb_ficha_producao_item.fprdi_quantidade,'
      '    tb_ficha_producao_item.fprdi_grade,'
      '    tb_ficha_producao_item.fprdi_unidade,'
      '    tb_ficha_producao_item.fprdi_qtde_estoque,'
      '    tb_ficha_producao_item.fprdi_peso_liquido,'
      '    tb_ficha_producao_item.fprdi_tipo_produto,'
      '    tb_ficha_producao_item.fprdi_peso_bruto,'
      
        '    (tb_ficha_producao_item.fprdi_peso_liquido * tb_ficha_produc' +
        'ao_item.fprdi_qtde_estoque) as fprdi_peso_liquido_total,'
      
        '    (tb_ficha_producao_item.fprdi_peso_bruto * tb_ficha_producao' +
        '_item.fprdi_qtde_estoque) as fprdi_peso_bruto_total,'
      '    tb_ficha_producao_item.fprdi_qtde_conversao,'
      '    tb_ficha_producao_item.fprdi_fator_conversao,'
      '    tb_ficha_producao_item.fprdi_observacao, '
      '    tb_grade.gra_descricao,'
      '    tb_produto.prd_descricao'
      'from tb_ficha_producao_item'
      
        '   left outer join tb_produto on (tb_ficha_producao_item.fprdi_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_ficha_producao_item.fpr' +
        'di_produto = tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_ficha_producao_item.fprdi_emp' +
        'resa = tb_grade.gra_empresa) and (tb_ficha_producao_item.fprdi_g' +
        'rade = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_ficha_producao_item.fprdi_empresa = :fprdi_empresa)'
      '   and '
      
        '      (tb_ficha_producao_item.fprdi_ficha_producao = :fprdi_fich' +
        'a_producao)'
      '   )'
      'order by tb_ficha_producao_item.fprdi_sequencia')
    Left = 272
    Top = 216
    ParamData = <
      item
        Name = 'FPRDI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FPRDI_FICHA_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'FPRDI_EMPRESA'
      Origin = 'FPRDI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_FICHA_PRODUCAO: TIntegerField
      DisplayLabel = 'Ficha Produ'#231#227'o'
      FieldName = 'FPRDI_FICHA_PRODUCAO'
      Origin = 'FPRDI_FICHA_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'FPRDI_SEQUENCIA'
      Origin = 'FPRDI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'FPRDI_PRODUTO'
      Origin = 'FPRDI_PRODUTO'
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'FPRDI_QUANTIDADE'
      Origin = 'FPRDI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 4
      FieldName = 'FPRDI_UNIDADE'
      Origin = 'FPRDI_UNIDADE'
      Size = 4
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_QTDE_ESTOQUE: TBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'FPRDI_QTDE_ESTOQUE'
      Origin = 'FPRDI_QTDE_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'FPRDI_GRADE'
      Origin = 'FPRDI_GRADE'
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grade'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'FPRDI_PESO_LIQUIDO'
      Origin = 'FPRDI_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'FPRDI_PESO_BRUTO'
      Origin = 'FPRDI_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'FPRDI_QTDE_CONVERSAO'
      Origin = 'FPRDI_QTDE_CONVERSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'FPRDI_FATOR_CONVERSAO'
      Origin = 'FPRDI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PESO_LIQUIDO_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pedo L'#237'q. Total '
      FieldName = 'FPRDI_PESO_LIQUIDO_TOTAL'
      Origin = 'FPRDI_PESO_LIQUIDO_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PESO_BRUTO_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Peso Bruto Total'
      FieldName = 'FPRDI_PESO_BRUTO_TOTAL'
      Origin = 'FPRDI_PESO_BRUTO_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'FPRDI_TIPO_PRODUTO'
      Origin = 'FPRDI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'FPRDI_OBSERVACAO'
      Origin = 'FPRDI_OBSERVACAO'
      Size = 1000
    end
  end
  object dsLISTA_FICHA_PRODUCAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FICHA_PRODUCAO_ITEM
    Left = 272
    Top = 272
  end
  object fdqryLISTA_PRODUTO_COMPOSICAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFichaProducao
    SQL.Strings = (
      'select '
      '    tb_ficha_producao_item.fprdi_sequencia,'
      '    tb_produto_composicao.prdc_produto,'
      '    tb_produto_composicao.prdc_materia_prima,'
      '    tb_produto_composicao.prdc_dt_inicio,'
      '    tb_produto_composicao.prdc_quantidade,'
      
        '    (tb_produto_composicao.prdc_quantidade * tb_ficha_producao_i' +
        'tem.fprdi_qtde_estoque) as Qtde_Estoque,'
      '    tb_produto.prd_descricao'
      'from tb_produto_composicao'
      
        '   left outer join tb_ficha_producao_item on (tb_produto_composi' +
        'cao.prdc_empresa = tb_ficha_producao_item.fprdi_empresa) and (tb' +
        '_produto_composicao.prdc_produto = tb_ficha_producao_item.fprdi_' +
        'produto)'
      
        '   left outer join tb_produto on (tb_produto_composicao.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_produto_composicao.prdc_m' +
        'ateria_prima = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_produto_composicao.prdc_empresa = :prdc_empresa)'
      '   and '
      
        '      (tb_ficha_producao_item.fprdi_ficha_producao = :fprdi_fich' +
        'a_producao)'
      '   and '
      '      (tb_produto_composicao.prdc_dt_inicio <= :prdc_dt_inicio )'
      '   )'
      
        'order by tb_ficha_producao_item.fprdi_sequencia, tb_produto_comp' +
        'osicao.prdc_dt_inicio, tb_produto.prd_descricao')
    Left = 472
    Top = 96
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FPRDI_FICHA_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDC_DT_INICIO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA: TIntegerField
      DisplayLabel = 'Mat'#233'ria Prima'
      FieldName = 'PRDC_MATERIA_PRIMA'
      Origin = 'PRDC_MATERIA_PRIMA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Mat'#233'ria Prima'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_QUANTIDADE: TBCDField
      DisplayLabel = 'Qtde Un'
      FieldName = 'PRDC_QUANTIDADE'
      Origin = 'PRDC_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOQTDE_ESTOQUE: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Total'
      FieldName = 'QTDE_ESTOQUE'
      Origin = 'QTDE_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOFPRDI_SEQUENCIA: TIntegerField
      FieldName = 'FPRDI_SEQUENCIA'
      Origin = 'FPRDI_SEQUENCIA'
    end
  end
  object dsLISTA_PRODUTO_COMPOSICAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_COMPOSICAO
    Left = 472
    Top = 160
  end
  object rdprntFichaProducaoModelo01: TRDprint
    ImpressoraPersonalizada.NomeImpressora = 'Modelo Personalizado - (Epson)'
    ImpressoraPersonalizada.AvancaOitavos = '27 48'
    ImpressoraPersonalizada.AvancaSextos = '27 50'
    ImpressoraPersonalizada.SaltoPagina = '12'
    ImpressoraPersonalizada.TamanhoPagina = '27 67 66'
    ImpressoraPersonalizada.Negrito = '27 69'
    ImpressoraPersonalizada.Italico = '27 52'
    ImpressoraPersonalizada.Sublinhado = '27 45 49'
    ImpressoraPersonalizada.Expandido = '27 14'
    ImpressoraPersonalizada.Normal10 = '18 27 80'
    ImpressoraPersonalizada.Comprimir12 = '18 27 77'
    ImpressoraPersonalizada.Comprimir17 = '27 80 27 15'
    ImpressoraPersonalizada.Comprimir20 = '27 77 27 15'
    ImpressoraPersonalizada.Reset = '27 80 18 20 27 53 27 70 27 45 48'
    ImpressoraPersonalizada.Inicializar = '27 64'
    OpcoesPreview.PaginaZebrada = True
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Rdprint Preview'
    OpcoesPreview.PreviewZoom = -1
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = True
    OpcoesPreview.BotaoSetup = Ativo
    OpcoesPreview.BotaoImprimir = Ativo
    OpcoesPreview.BotaoGravar = Ativo
    OpcoesPreview.BotaoLer = Ativo
    OpcoesPreview.BotaoProcurar = Ativo
    OpcoesPreview.BotaoPDF = Ativo
    OpcoesPreview.BotaoEMAIL = Ativo
    Margens.Left = 10
    Margens.Right = 10
    Margens.Top = 10
    Margens.Bottom = 10
    Autor = Deltress
    RegistroUsuario.NomeRegistro = 'PARMASOFT LTDA'
    RegistroUsuario.SerieProduto = 'SITE-0216/02017'
    RegistroUsuario.AutorizacaoKey = '5HU0-11WS-U4HH-XZSX-FGI3'
    About = 'RDprint 6.0 - Registrado'
    Acentuacao = Transliterate
    CaptionSetup = 'Rdprint Setup'
    TitulodoRelatorio = 'Gerado por RDprint'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Epson
    Mapeamento.Strings = (
      '//--- Grafico Compativel com Windows/USB ---//'
      '//'
      'GRAFICO=GRAFICO'
      'HP=GRAFICO'
      'DESKJET=GRAFICO'
      'LASERJET=GRAFICO'
      'INKJET=GRAFICO'
      'STYLUS=GRAFICO'
      'EPL=GRAFICO'
      'USB=GRAFICO'
      '//'
      '//--- Linha Epson Matricial 9 e 24 agulhas ---//'
      '//'
      'EPSON=EPSON'
      'GENERIC=EPSON'
      'TEXT=EPSON'
      'LX-300=EPSON'
      'LX-810=EPSON'
      'FX-2170=EPSON'
      'FX-1170=EPSON'
      'LQ-1170=EPSON'
      'LQ-2170=EPSON'
      'OKIDATA=EPSON'
      '//'
      '//--- Rima e Emilia ---//'
      '//'
      'RIMA=RIMA'
      'EMILIA=RIMA'
      '//'
      '//--- Linha HP/Xerox padr'#227'o PCL ---//'
      '//'
      'PCL=HP'
      '//'
      '//--- Impressoras 40 Colunas ---//'
      '//'
      'DARUMA=BOBINA'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 66
    TamanhoQteColunas = 96
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprntFichaProducaoNewPageModelo01
    Left = 288
    Top = 16
  end
  object fdqryIMPRESSAO_FICHA_PRODUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFichaProducao
    SQL.Strings = (
      'select '
      '    tb_ficha_producao.fprd_empresa,'
      '    tb_ficha_producao.fprd_id,'
      '    tb_ficha_producao.fprd_status,'
      '    tb_ficha_producao.fprd_dt_emissao,'
      '    tb_ficha_producao.fprd_dt_producao,'
      '    tb_ficha_producao.fprd_dt_lancamento,'
      '    tb_ficha_producao.fprd_qtde_produtos,'
      '    tb_ficha_producao.fprd_peso_bruto,'
      '    tb_ficha_producao.fprd_peso_liquido,'
      '    tb_ficha_producao.fprd_usuario,'
      '    tb_ficha_producao.fprd_observacao,'
      '    tb_ficha_producao.fprd_colaborador,'
      
        '    coalesce(tb_colaborador.col_nome, tb_colaborador.col_apelido' +
        ') as col_nome'
      'from tb_ficha_producao'
      
        '   left outer join tb_colaborador on (tb_ficha_producao.fprd_emp' +
        'resa = tb_colaborador.col_empresa) and (tb_ficha_producao.fprd_c' +
        'olaborador = tb_colaborador.col_id)'
      'where '
      '   ('
      '      (tb_ficha_producao.fprd_empresa = :fprd_empresa)'
      '   and '
      '      (tb_ficha_producao.fprd_id = :fprd_id)'
      '   )'
      '')
    Left = 472
    Top = 216
    ParamData = <
      item
        Name = 'FPRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FPRD_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_EMPRESA: TIntegerField
      FieldName = 'FPRD_EMPRESA'
      Origin = 'FPRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_ID: TIntegerField
      FieldName = 'FPRD_ID'
      Origin = 'FPRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_STATUS: TStringField
      FieldName = 'FPRD_STATUS'
      Origin = 'FPRD_STATUS'
      Size = 1
    end
    object fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_DT_EMISSAO: TDateField
      FieldName = 'FPRD_DT_EMISSAO'
      Origin = 'FPRD_DT_EMISSAO'
    end
    object fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_DT_PRODUCAO: TDateField
      FieldName = 'FPRD_DT_PRODUCAO'
      Origin = 'FPRD_DT_PRODUCAO'
    end
    object fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'FPRD_DT_LANCAMENTO'
      Origin = 'FPRD_DT_LANCAMENTO'
    end
    object fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_QTDE_PRODUTOS: TIntegerField
      FieldName = 'FPRD_QTDE_PRODUTOS'
      Origin = 'FPRD_QTDE_PRODUTOS'
    end
    object fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_PESO_BRUTO: TBCDField
      FieldName = 'FPRD_PESO_BRUTO'
      Origin = 'FPRD_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_PESO_LIQUIDO: TBCDField
      FieldName = 'FPRD_PESO_LIQUIDO'
      Origin = 'FPRD_PESO_LIQUIDO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_USUARIO: TIntegerField
      FieldName = 'FPRD_USUARIO'
      Origin = 'FPRD_USUARIO'
    end
    object fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_OBSERVACAO: TStringField
      FieldName = 'FPRD_OBSERVACAO'
      Origin = 'FPRD_OBSERVACAO'
      Size = 2000
    end
    object fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_COLABORADOR: TIntegerField
      FieldName = 'FPRD_COLABORADOR'
      Origin = 'FPRD_COLABORADOR'
    end
    object fdqryIMPRESSAO_FICHA_PRODUCAOCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object rdprntFichaProducaoModelo02: TRDprint
    ImpressoraPersonalizada.NomeImpressora = 'Modelo Personalizado - (Epson)'
    ImpressoraPersonalizada.AvancaOitavos = '27 48'
    ImpressoraPersonalizada.AvancaSextos = '27 50'
    ImpressoraPersonalizada.SaltoPagina = '12'
    ImpressoraPersonalizada.TamanhoPagina = '27 67 66'
    ImpressoraPersonalizada.Negrito = '27 69'
    ImpressoraPersonalizada.Italico = '27 52'
    ImpressoraPersonalizada.Sublinhado = '27 45 49'
    ImpressoraPersonalizada.Expandido = '27 14'
    ImpressoraPersonalizada.Normal10 = '18 27 80'
    ImpressoraPersonalizada.Comprimir12 = '18 27 77'
    ImpressoraPersonalizada.Comprimir17 = '27 80 27 15'
    ImpressoraPersonalizada.Comprimir20 = '27 77 27 15'
    ImpressoraPersonalizada.Reset = '27 80 18 20 27 53 27 70 27 45 48'
    ImpressoraPersonalizada.Inicializar = '27 64'
    OpcoesPreview.PaginaZebrada = True
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Rdprint Preview'
    OpcoesPreview.PreviewZoom = -1
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = True
    OpcoesPreview.BotaoSetup = Ativo
    OpcoesPreview.BotaoImprimir = Ativo
    OpcoesPreview.BotaoGravar = Ativo
    OpcoesPreview.BotaoLer = Ativo
    OpcoesPreview.BotaoProcurar = Ativo
    OpcoesPreview.BotaoPDF = Ativo
    OpcoesPreview.BotaoEMAIL = Ativo
    Margens.Left = 10
    Margens.Right = 10
    Margens.Top = 10
    Margens.Bottom = 10
    Autor = Deltress
    RegistroUsuario.NomeRegistro = 'PARMASOFT LTDA'
    RegistroUsuario.SerieProduto = 'SITE-0216/02017'
    RegistroUsuario.AutorizacaoKey = '5HU0-11WS-U4HH-XZSX-FGI3'
    About = 'RDprint 6.0 - Registrado'
    Acentuacao = Transliterate
    CaptionSetup = 'Rdprint Setup'
    TitulodoRelatorio = 'Gerado por RDprint'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Epson
    Mapeamento.Strings = (
      '//--- Grafico Compativel com Windows/USB ---//'
      '//'
      'GRAFICO=GRAFICO'
      'HP=GRAFICO'
      'DESKJET=GRAFICO'
      'LASERJET=GRAFICO'
      'INKJET=GRAFICO'
      'STYLUS=GRAFICO'
      'EPL=GRAFICO'
      'USB=GRAFICO'
      '//'
      '//--- Linha Epson Matricial 9 e 24 agulhas ---//'
      '//'
      'EPSON=EPSON'
      'GENERIC=EPSON'
      'TEXT=EPSON'
      'LX-300=EPSON'
      'LX-810=EPSON'
      'FX-2170=EPSON'
      'FX-1170=EPSON'
      'LQ-1170=EPSON'
      'LQ-2170=EPSON'
      'OKIDATA=EPSON'
      '//'
      '//--- Rima e Emilia ---//'
      '//'
      'RIMA=RIMA'
      'EMILIA=RIMA'
      '//'
      '//--- Linha HP/Xerox padr'#227'o PCL ---//'
      '//'
      'PCL=HP'
      '//'
      '//--- Impressoras 40 Colunas ---//'
      '//'
      'DARUMA=BOBINA'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 66
    TamanhoQteColunas = 96
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprntFichaProducaoNewPageModelo02
    Left = 456
    Top = 16
  end
end
