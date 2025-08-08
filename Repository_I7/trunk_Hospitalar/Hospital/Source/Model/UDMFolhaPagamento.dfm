object DMFolhaPagamento: TDMFolhaPagamento
  OldCreateOrder = False
  Height = 477
  Width = 938
  object fdtrnsFolhaPagamento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryTB_FOLHA_PAGAMENTO: TFDQuery
    OnCalcFields = fdqryTB_FOLHA_PAGAMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFolhaPagamento
    SQL.Strings = (
      'select '
      '    tb_folha_pagamento.flp_empresa,'
      '    tb_folha_pagamento.flp_id,'
      '    tb_folha_pagamento.flp_status,'
      '    tb_folha_pagamento.flp_dt_emissao,'
      '    tb_folha_pagamento.flp_dt_pagamento,'
      '    tb_folha_pagamento.flp_colaborador,'
      '    tb_folha_pagamento.flp_usuario,'
      '    tb_folha_pagamento.flp_valor_total,'
      '    tb_folha_pagamento.flp_valor_debito,'
      '    tb_folha_pagamento.flp_valor_credito,'
      '    tb_folha_pagamento.flp_salario_base,'
      '    tb_folha_pagamento.flp_bordero,'
      '    tb_folha_pagamento.flp_mes,'
      '    tb_folha_pagamento.flp_ano'
      'from tb_folha_pagamento'
      'where '
      '   ('
      '      (tb_folha_pagamento.flp_empresa = :flp_empresa)'
      '   and '
      '      (tb_folha_pagamento.flp_id = :flp_id)'
      '   )')
    Left = 256
    Top = 112
    ParamData = <
      item
        Name = 'FLP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FLP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FOLHA_PAGAMENTOFLP_EMPRESA: TIntegerField
      FieldName = 'FLP_EMPRESA'
      Origin = 'FLP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FLP_ID'
      Origin = 'FLP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FLP_STATUS'
      Origin = 'FLP_STATUS'
      Size = 1
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'FLP_DT_EMISSAO'
      Origin = 'FLP_DT_EMISSAO'
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_DT_PAGAMENTO: TDateField
      DisplayLabel = 'Dt. Pagamento'
      FieldName = 'FLP_DT_PAGAMENTO'
      Origin = 'FLP_DT_PAGAMENTO'
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'FLP_COLABORADOR'
      Origin = 'FLP_COLABORADOR'
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'FLP_USUARIO'
      Origin = 'FLP_USUARIO'
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor total'
      FieldName = 'FLP_VALOR_TOTAL'
      Origin = 'FLP_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_VALOR_DEBITO: TBCDField
      DisplayLabel = 'Descontos'
      FieldName = 'FLP_VALOR_DEBITO'
      Origin = 'FLP_VALOR_DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_VALOR_CREDITO: TBCDField
      DisplayLabel = 'Vencimentos'
      FieldName = 'FLP_VALOR_CREDITO'
      Origin = 'FLP_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'FLP_MES'
      Origin = 'FLP_MES'
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'FLP_ANO'
      Origin = 'FLP_ANO'
    end
    object fdqryTB_FOLHA_PAGAMENTOFC_VALOR_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_FOLHA_PAGAMENTOFC_VALOR_DEBITO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_FOLHA_PAGAMENTOFC_VALOR_CREDITO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_BORDERO: TIntegerField
      DisplayLabel = 'Border'#244
      FieldName = 'FLP_BORDERO'
      Origin = 'FLP_BORDERO'
    end
    object fdqryTB_FOLHA_PAGAMENTOFLP_SALARIO_BASE: TBCDField
      DisplayLabel = 'Sal'#225'rio Base'
      FieldName = 'FLP_SALARIO_BASE'
      Origin = 'FLP_SALARIO_BASE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_FOLHA_PAGAMENTO: TDataSource
    DataSet = fdqryTB_FOLHA_PAGAMENTO
    Left = 256
    Top = 168
  end
  object fdqryLISTA_FOLHA_PAG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFolhaPagamento
    SQL.Strings = (
      'select '
      '    tb_folha_pagamento.flp_empresa,'
      '    tb_folha_pagamento.flp_id,'
      '    tb_folha_pagamento.flp_status,'
      '    tb_folha_pagamento.flp_dt_emissao,'
      '    tb_folha_pagamento.flp_dt_pagamento,'
      '    tb_folha_pagamento.flp_colaborador,'
      '    tb_folha_pagamento.flp_usuario,'
      '    tb_folha_pagamento.flp_valor_total,'
      '    tb_folha_pagamento.flp_valor_debito,'
      '    tb_folha_pagamento.flp_valor_credito,'
      '    tb_folha_pagamento.flp_salario_base,'
      '    tb_folha_pagamento.flp_mes,'
      '    tb_folha_pagamento.flp_ano,'
      '    tb_colaborador.col_apelido,'
      '    tb_colaborador.col_nome,'
      '    tb_colaborador.col_cpf,'
      '    tb_cidade.cid_nome'
      'from tb_folha_pagamento'
      
        '   left outer join tb_colaborador on (tb_folha_pagamento.flp_emp' +
        'resa = tb_colaborador.col_empresa) and (tb_folha_pagamento.flp_c' +
        'olaborador = tb_colaborador.col_id)'
      
        '   left outer join tb_cidade on (tb_colaborador.col_cidade = tb_' +
        'cidade.cid_id)'
      'where '
      '   ('
      '      (tb_folha_pagamento.flp_empresa = :flp_empresa)'
      '   and '
      '      (tb_folha_pagamento.flp_status = '#39'A'#39')'
      '   )')
    Left = 96
    Top = 112
    ParamData = <
      item
        Name = 'FLP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_FOLHA_PAGFLP_EMPRESA: TIntegerField
      FieldName = 'FLP_EMPRESA'
      Origin = 'FLP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FOLHA_PAGFLP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FLP_ID'
      Origin = 'FLP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FOLHA_PAGFLP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FLP_STATUS'
      Origin = 'FLP_STATUS'
      Size = 1
    end
    object fdqryLISTA_FOLHA_PAGFLP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'FLP_DT_EMISSAO'
      Origin = 'FLP_DT_EMISSAO'
    end
    object fdqryLISTA_FOLHA_PAGFLP_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'FLP_COLABORADOR'
      Origin = 'FLP_COLABORADOR'
    end
    object fdqryLISTA_FOLHA_PAGFLP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'FLP_USUARIO'
      Origin = 'FLP_USUARIO'
    end
    object fdqryLISTA_FOLHA_PAGFLP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor total'
      FieldName = 'FLP_VALOR_TOTAL'
      Origin = 'FLP_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAGFLP_VALOR_DEBITO: TBCDField
      DisplayLabel = 'Descontos'
      FieldName = 'FLP_VALOR_DEBITO'
      Origin = 'FLP_VALOR_DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAGFLP_VALOR_CREDITO: TBCDField
      DisplayLabel = 'Vencimentos'
      FieldName = 'FLP_VALOR_CREDITO'
      Origin = 'FLP_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAGFLP_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'FLP_MES'
      Origin = 'FLP_MES'
    end
    object fdqryLISTA_FOLHA_PAGFLP_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'FLP_ANO'
      Origin = 'FLP_ANO'
    end
    object fdqryLISTA_FOLHA_PAGCOL_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Apelido'
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_FOLHA_PAGCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Colaborador'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_FOLHA_PAGCOL_CPF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CPF'
      FieldName = 'COL_CPF'
      Origin = 'COL_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryLISTA_FOLHA_PAGCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_FOLHA_PAGFLP_DT_PAGAMENTO: TDateField
      DisplayLabel = 'Dt. Pagamento'
      FieldName = 'FLP_DT_PAGAMENTO'
      Origin = 'FLP_DT_PAGAMENTO'
    end
    object fdqryLISTA_FOLHA_PAGFLP_SALARIO_BASE: TBCDField
      DisplayLabel = 'Sal'#225'rio Base'
      FieldName = 'FLP_SALARIO_BASE'
      Origin = 'FLP_SALARIO_BASE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_FOLHA_PAG: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FOLHA_PAG
    Left = 96
    Top = 168
  end
  object fdqryTB_FOLHA_PAG_OCORRENCIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFolhaPagamento
    SQL.Strings = (
      'select '
      '    tb_folha_pag_ocorrencia.flpc_empresa,'
      '    tb_folha_pag_ocorrencia.flpc_folha_pag,'
      '    tb_folha_pag_ocorrencia.flpc_ocorrencia,'
      '    tb_folha_pag_ocorrencia.flpc_col_ocorrencia,'
      '    tb_folha_pag_ocorrencia.flpc_descricao,'
      '    tb_folha_pag_ocorrencia.flpc_tipo,'
      '    tb_folha_pag_ocorrencia.flpc_fator,'
      '    tb_folha_pag_ocorrencia.flpc_valor,'
      '    tb_folha_pag_ocorrencia.flpc_valor_total'
      'from tb_folha_pag_ocorrencia'
      'where '
      '   ('
      '      (tb_folha_pag_ocorrencia.flpc_empresa = :flpc_empresa)'
      '   and '
      '      (tb_folha_pag_ocorrencia.flpc_folha_pag = :flpc_folha_pag)'
      '   and'
      
        '      (tb_folha_pag_ocorrencia.flpc_col_ocorrencia = :flpc_col_o' +
        'correncia)'
      '   )'
      'order by tb_folha_pag_ocorrencia.flpc_col_ocorrencia')
    Left = 648
    Top = 112
    ParamData = <
      item
        Name = 'FLPC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FLPC_FOLHA_PAG'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'FLPC_COL_OCORRENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FOLHA_PAG_OCORRENCIAFLPC_EMPRESA: TIntegerField
      FieldName = 'FLPC_EMPRESA'
      Origin = 'FLPC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FOLHA_PAG_OCORRENCIAFLPC_FOLHA_PAG: TIntegerField
      DisplayLabel = 'Folha Pagamento'
      FieldName = 'FLPC_FOLHA_PAG'
      Origin = 'FLPC_FOLHA_PAG'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FOLHA_PAG_OCORRENCIAFLPC_COL_OCORRENCIA: TIntegerField
      DisplayLabel = 'Evento'
      FieldName = 'FLPC_COL_OCORRENCIA'
      Origin = 'FLPC_COL_OCORRENCIA'
      Required = True
    end
    object fdqryTB_FOLHA_PAG_OCORRENCIAFLPC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'FLPC_DESCRICAO'
      Origin = 'FLPC_DESCRICAO'
      Size = 100
    end
    object fdqryTB_FOLHA_PAG_OCORRENCIAFLPC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'FLPC_TIPO'
      Origin = 'FLPC_TIPO'
      Size = 1
    end
    object fdqryTB_FOLHA_PAG_OCORRENCIAFLPC_FATOR: TStringField
      DisplayLabel = 'Fator'
      FieldName = 'FLPC_FATOR'
      Origin = 'FLPC_FATOR'
      Size = 1
    end
    object fdqryTB_FOLHA_PAG_OCORRENCIAFLPC_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'FLPC_VALOR'
      Origin = 'FLPC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FOLHA_PAG_OCORRENCIAFLPC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'FLPC_VALOR_TOTAL'
      Origin = 'FLPC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_FOLHA_PAG_OCORRENCIA: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_FOLHA_PAG_OCORRENCIA
    Left = 648
    Top = 168
  end
  object fdqryLISTA_FOLHA_PAG_OCORRENCIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFolhaPagamento
    SQL.Strings = (
      'select '
      '    tb_folha_pag_ocorrencia.flpc_empresa,'
      '    tb_folha_pag_ocorrencia.flpc_folha_pag,'
      '    tb_folha_pag_ocorrencia.flpc_col_ocorrencia,'
      '    tb_folha_pag_ocorrencia.flpc_ocorrencia,'
      '    tb_folha_pag_ocorrencia.flpc_descricao,'
      '    tb_folha_pag_ocorrencia.flpc_tipo,'
      '    tb_folha_pag_ocorrencia.flpc_fator,'
      '    tb_folha_pag_ocorrencia.flpc_valor,'
      '    tb_folha_pag_ocorrencia.flpc_valor_total,'
      '    tb_colaborador_ocorrencia.coc_status,'
      
        '    case tb_folha_pag_ocorrencia.flpc_tipo when '#39'C'#39' then tb_folh' +
        'a_pag_ocorrencia.flpc_valor_total'
      '                                          else 0'
      '    end as vencimentos,'
      
        '    case tb_folha_pag_ocorrencia.flpc_tipo when '#39'D'#39' then tb_folh' +
        'a_pag_ocorrencia.flpc_valor_total'
      '                                          else 0'
      '    end as descontos'
      'from tb_folha_pag_ocorrencia'
      
        '   left outer join tb_colaborador_ocorrencia on (tb_folha_pag_oc' +
        'orrencia.flpc_empresa = tb_colaborador_ocorrencia.coc_empresa) a' +
        'nd (tb_folha_pag_ocorrencia.flpc_col_ocorrencia = tb_colaborador' +
        '_ocorrencia.coc_id)'
      'where'
      '   ('
      '      (tb_folha_pag_ocorrencia.flpc_empresa = :flpc_empresa)'
      '   and '
      '      (tb_folha_pag_ocorrencia.flpc_folha_pag = :flpc_folha_pag)'
      '   )'
      'order by tb_folha_pag_ocorrencia.flpc_col_ocorrencia')
    Left = 448
    Top = 112
    ParamData = <
      item
        Name = 'FLPC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FLPC_FOLHA_PAG'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FOLHA_PAG_OCORRENCIAFLPC_EMPRESA: TIntegerField
      FieldName = 'FLPC_EMPRESA'
      Origin = 'FLPC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FOLHA_PAG_OCORRENCIAFLPC_FOLHA_PAG: TIntegerField
      DisplayLabel = 'Folha Pagamento'
      FieldName = 'FLPC_FOLHA_PAG'
      Origin = 'FLPC_FOLHA_PAG'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FOLHA_PAG_OCORRENCIAVENCIMENTOS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vencimentos'
      FieldName = 'VENCIMENTOS'
      Origin = 'VENCIMENTOS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAG_OCORRENCIADESCONTOS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descontos'
      FieldName = 'DESCONTOS'
      Origin = 'DESCONTOS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAG_OCORRENCIAFLPC_COL_OCORRENCIA: TIntegerField
      DisplayLabel = 'Evento'
      FieldName = 'FLPC_COL_OCORRENCIA'
      Origin = 'FLPC_COL_OCORRENCIA'
      Required = True
    end
    object fdqryLISTA_FOLHA_PAG_OCORRENCIAFLPC_OCORRENCIA: TIntegerField
      DisplayLabel = 'Ocorr'#234'ncia'
      FieldName = 'FLPC_OCORRENCIA'
      Origin = 'FLPC_OCORRENCIA'
    end
    object fdqryLISTA_FOLHA_PAG_OCORRENCIAFLPC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'FLPC_DESCRICAO'
      Origin = 'FLPC_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_FOLHA_PAG_OCORRENCIAFLPC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'FLPC_TIPO'
      Origin = 'FLPC_TIPO'
      Size = 1
    end
    object fdqryLISTA_FOLHA_PAG_OCORRENCIAFLPC_FATOR: TStringField
      DisplayLabel = 'Fator'
      FieldName = 'FLPC_FATOR'
      Origin = 'FLPC_FATOR'
      Size = 1
    end
    object fdqryLISTA_FOLHA_PAG_OCORRENCIAFLPC_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'FLPC_VALOR'
      Origin = 'FLPC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAG_OCORRENCIAFLPC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'FLPC_VALOR_TOTAL'
      Origin = 'FLPC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAG_OCORRENCIACOC_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'COC_STATUS'
      Origin = 'COC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object dsLISTA_FOLHA_PAG_OCORRENCIA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FOLHA_PAG_OCORRENCIA
    Left = 448
    Top = 168
  end
  object fdqryCARREGAR_OCORRENCIAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFolhaPagamento
    SQL.Strings = (
      'select '
      '    tb_colaborador_ocorrencia.coc_empresa,'
      '    tb_colaborador_ocorrencia.coc_id,'
      '    tb_colaborador_ocorrencia.coc_descricao,'
      '    tb_colaborador_ocorrencia.coc_colaborador,'
      '    tb_colaborador_ocorrencia.coc_dt_emissao,'
      '    tb_colaborador_ocorrencia.coc_fator,'
      '    tb_colaborador_ocorrencia.coc_valor,'
      '    tb_colaborador_ocorrencia.coc_observacao,'
      '    tb_colaborador_ocorrencia.coc_status,'
      '    tb_colaborador_ocorrencia.coc_usuario,'
      '    tb_colaborador_ocorrencia.coc_tipo,'
      '    tb_colaborador_ocorrencia.coc_ocorrencia,'
      '    tb_colaborador_ocorrencia.coc_janeiro,'
      '    tb_colaborador_ocorrencia.coc_fevereiro,'
      '    tb_colaborador_ocorrencia.coc_marco,'
      '    tb_colaborador_ocorrencia.coc_abril,'
      '    tb_colaborador_ocorrencia.coc_maio,'
      '    tb_colaborador_ocorrencia.coc_junho,'
      '    tb_colaborador_ocorrencia.coc_julho,'
      '    tb_colaborador_ocorrencia.coc_agosto,'
      '    tb_colaborador_ocorrencia.coc_setembro,'
      '    tb_colaborador_ocorrencia.coc_outubro,'
      '    tb_colaborador_ocorrencia.coc_novembro,'
      '    tb_colaborador_ocorrencia.coc_dezembro,'
      '    tb_colaborador_ocorrencia.coc_repetir_anual'
      'from tb_colaborador_ocorrencia'
      'where '
      '   ('
      '      (tb_colaborador_ocorrencia.coc_empresa = :coc_empresa)'
      '     and'
      
        '      (tb_colaborador_ocorrencia.coc_colaborador = :coc_colabora' +
        'dor)'
      '     and'
      '      (tb_colaborador_ocorrencia.coc_status in ('#39'A'#39', '#39'F'#39'))'
      '     and'
      '       ('
      
        '         (case :mes when 1 then tb_colaborador_ocorrencia.coc_ja' +
        'neiro'
      
        '                    when 2 then tb_colaborador_ocorrencia.coc_fe' +
        'vereiro'
      
        '                    when 3 then tb_colaborador_ocorrencia.coc_ma' +
        'rco'
      
        '                    when 4 then tb_colaborador_ocorrencia.coc_ab' +
        'ril'
      
        '                    when 5 then tb_colaborador_ocorrencia.coc_ma' +
        'io'
      
        '                    when 6 then tb_colaborador_ocorrencia.coc_ju' +
        'nho'
      
        '                    when 7 then tb_colaborador_ocorrencia.coc_ju' +
        'lho'
      
        '                    when 8 then tb_colaborador_ocorrencia.coc_ag' +
        'osto'
      
        '                    when 9 then tb_colaborador_ocorrencia.coc_se' +
        'tembro'
      
        '                    when 10 then tb_colaborador_ocorrencia.coc_o' +
        'utubro'
      
        '                    when 11 then tb_colaborador_ocorrencia.coc_n' +
        'ovembro'
      
        '                    when 12 then tb_colaborador_ocorrencia.coc_d' +
        'ezembro'
      '                    end) = '#39'S'#39
      '        )'
      '   )'
      'order by tb_colaborador_ocorrencia.coc_id desc')
    Left = 96
    Top = 272
    ParamData = <
      item
        Name = 'COC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COC_COLABORADOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MES'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCARREGAR_OCORRENCIASCOC_EMPRESA: TIntegerField
      FieldName = 'COC_EMPRESA'
      Origin = 'COC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryCARREGAR_OCORRENCIASCOC_ID: TIntegerField
      FieldName = 'COC_ID'
      Origin = 'COC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryCARREGAR_OCORRENCIASCOC_DESCRICAO: TStringField
      FieldName = 'COC_DESCRICAO'
      Origin = 'COC_DESCRICAO'
      Size = 100
    end
    object fdqryCARREGAR_OCORRENCIASCOC_COLABORADOR: TIntegerField
      FieldName = 'COC_COLABORADOR'
      Origin = 'COC_COLABORADOR'
    end
    object fdqryCARREGAR_OCORRENCIASCOC_DT_EMISSAO: TDateField
      FieldName = 'COC_DT_EMISSAO'
      Origin = 'COC_DT_EMISSAO'
    end
    object fdqryCARREGAR_OCORRENCIASCOC_FATOR: TStringField
      FieldName = 'COC_FATOR'
      Origin = 'COC_FATOR'
      Size = 10
    end
    object fdqryCARREGAR_OCORRENCIASCOC_VALOR: TBCDField
      FieldName = 'COC_VALOR'
      Origin = 'COC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryCARREGAR_OCORRENCIASCOC_OBSERVACAO: TBlobField
      FieldName = 'COC_OBSERVACAO'
      Origin = 'COC_OBSERVACAO'
    end
    object fdqryCARREGAR_OCORRENCIASCOC_STATUS: TStringField
      FieldName = 'COC_STATUS'
      Origin = 'COC_STATUS'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_USUARIO: TIntegerField
      FieldName = 'COC_USUARIO'
      Origin = 'COC_USUARIO'
    end
    object fdqryCARREGAR_OCORRENCIASCOC_TIPO: TStringField
      FieldName = 'COC_TIPO'
      Origin = 'COC_TIPO'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_OCORRENCIA: TIntegerField
      FieldName = 'COC_OCORRENCIA'
      Origin = 'COC_OCORRENCIA'
    end
    object fdqryCARREGAR_OCORRENCIASCOC_JANEIRO: TStringField
      FieldName = 'COC_JANEIRO'
      Origin = 'COC_JANEIRO'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_FEVEREIRO: TStringField
      FieldName = 'COC_FEVEREIRO'
      Origin = 'COC_FEVEREIRO'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_MARCO: TStringField
      FieldName = 'COC_MARCO'
      Origin = 'COC_MARCO'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_ABRIL: TStringField
      FieldName = 'COC_ABRIL'
      Origin = 'COC_ABRIL'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_MAIO: TStringField
      FieldName = 'COC_MAIO'
      Origin = 'COC_MAIO'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_JUNHO: TStringField
      FieldName = 'COC_JUNHO'
      Origin = 'COC_JUNHO'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_JULHO: TStringField
      FieldName = 'COC_JULHO'
      Origin = 'COC_JULHO'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_AGOSTO: TStringField
      FieldName = 'COC_AGOSTO'
      Origin = 'COC_AGOSTO'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_SETEMBRO: TStringField
      FieldName = 'COC_SETEMBRO'
      Origin = 'COC_SETEMBRO'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_OUTUBRO: TStringField
      FieldName = 'COC_OUTUBRO'
      Origin = 'COC_OUTUBRO'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_NOVEMBRO: TStringField
      FieldName = 'COC_NOVEMBRO'
      Origin = 'COC_NOVEMBRO'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_DEZEMBRO: TStringField
      FieldName = 'COC_DEZEMBRO'
      Origin = 'COC_DEZEMBRO'
      Size = 1
    end
    object fdqryCARREGAR_OCORRENCIASCOC_REPETIR_ANUAL: TStringField
      FieldName = 'COC_REPETIR_ANUAL'
      Origin = 'COC_REPETIR_ANUAL'
      Size = 1
    end
  end
  object fdqryPESQUISA_FOLHA_PAG_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFolhaPagamento
    SQL.Strings = (
      'select '
      '    tb_folha_pag_conf.flc_empresa,'
      '    tb_folha_pag_conf.flc_id,'
      '    tb_folha_pag_conf.flc_banco,'
      '    tb_folha_pag_conf.flc_conta,'
      '    tb_folha_pag_conf.flc_conta_dig,'
      '    tb_folha_pag_conf.flc_agencia,'
      '    tb_folha_pag_conf.flc_agencia_dig,'
      '    tb_folha_pag_conf.flc_ag_conta_dig,'
      '    tb_folha_pag_conf.flc_convenio,'
      '    tb_folha_pag_conf.flc_tipo_servico,'
      '    tb_folha_pag_conf.flc_forma_lancamento,'
      '    tb_folha_pag_conf.flc_camara,'
      '    tb_folha_pag_conf.flc_layout,'
      '    tb_folha_pag_conf.flc_emp_nome,'
      '    tb_folha_pag_conf.flc_emp_tipo_insc,'
      '    tb_folha_pag_conf.flc_emp_numero_inc,'
      '    tb_folha_pag_conf.flc_endereco,'
      '    tb_folha_pag_conf.flc_numero,'
      '    tb_folha_pag_conf.flc_bairro,'
      '    tb_folha_pag_conf.flc_complemento,'
      '    tb_folha_pag_conf.flc_cidade,'
      '    tb_folha_pag_conf.flc_cep,'
      '    tb_folha_pag_conf.flc_caminho_arquivos,'
      '    tb_folha_pag_conf.flc_lote,'
      '    tb_folha_pag_conf.flc_padrao,'
      '    tb_folha_pag_conf.flc_conta_numero,'
      '    tb_folha_pag_conf.flc_conta_banco,'
      '    tb_folha_pag_conf.flc_conta_agencia,'
      '    tb_banco.bco_nome_banco'
      'from tb_folha_pag_conf'
      
        '   left outer join tb_banco on (tb_folha_pag_conf.flc_banco = tb' +
        '_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_folha_pag_conf.flc_empresa = :flc_empresa)'
      '   )')
    Left = 632
    Top = 264
    ParamData = <
      item
        Name = 'FLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_FOLHA_PAG_CONFFLC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FLC_ID'
      Origin = 'FLC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_FOLHA_PAG_CONFFLC_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'FLC_BANCO'
      Origin = 'FLC_BANCO'
      Size = 10
    end
    object fdqryPESQUISA_FOLHA_PAG_CONFBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      DisplayWidth = 30
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_FOLHA_PAG_CONFFLC_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'FLC_CONTA'
      Origin = 'FLC_CONTA'
      Size = 15
    end
    object fdqryPESQUISA_FOLHA_PAG_CONFFLC_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'FLC_AGENCIA'
      Origin = 'FLC_AGENCIA'
      Size = 15
    end
    object fdqryPESQUISA_FOLHA_PAG_CONFFLC_EMP_NOME: TStringField
      DisplayLabel = 'Nome da Empresa'
      FieldName = 'FLC_EMP_NOME'
      Origin = 'FLC_EMP_NOME'
      Size = 30
    end
    object fdqryPESQUISA_FOLHA_PAG_CONFFLC_CONVENIO: TStringField
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'FLC_CONVENIO'
      Origin = 'FLC_CONVENIO'
    end
    object fdqryPESQUISA_FOLHA_PAG_CONFFLC_EMPRESA: TIntegerField
      FieldName = 'FLC_EMPRESA'
      Origin = 'FLC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_FOLHA_PAG_CONF: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_FOLHA_PAG_CONF
    Left = 632
    Top = 320
  end
  object fdqryTB_FOLHA_PAG_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFolhaPagamento
    SQL.Strings = (
      'select '
      '    tb_folha_pag_conf.flc_empresa,'
      '    tb_folha_pag_conf.flc_id,'
      '    tb_folha_pag_conf.flc_banco,'
      '    tb_folha_pag_conf.flc_conta,'
      '    tb_folha_pag_conf.flc_conta_dig,'
      '    tb_folha_pag_conf.flc_agencia,'
      '    tb_folha_pag_conf.flc_agencia_dig,'
      '    tb_folha_pag_conf.flc_ag_conta_dig,'
      '    tb_folha_pag_conf.flc_convenio,'
      '    tb_folha_pag_conf.flc_tipo_servico,'
      '    tb_folha_pag_conf.flc_forma_lancamento,'
      '    tb_folha_pag_conf.flc_camara,'
      '    tb_folha_pag_conf.flc_layout,'
      '    tb_folha_pag_conf.flc_emp_nome,'
      '    tb_folha_pag_conf.flc_emp_tipo_insc,'
      '    tb_folha_pag_conf.flc_emp_numero_inc,'
      '    tb_folha_pag_conf.flc_endereco,'
      '    tb_folha_pag_conf.flc_numero,'
      '    tb_folha_pag_conf.flc_bairro,'
      '    tb_folha_pag_conf.flc_complemento,'
      '    tb_folha_pag_conf.flc_cidade,'
      '    tb_folha_pag_conf.flc_cep,'
      '    tb_folha_pag_conf.flc_caminho_arquivos,'
      '    tb_folha_pag_conf.flc_lote,'
      '    tb_folha_pag_conf.flc_padrao,'
      '    tb_folha_pag_conf.flc_conta_numero,'
      '    tb_folha_pag_conf.flc_conta_banco,'
      '    tb_folha_pag_conf.flc_conta_agencia'
      'from tb_folha_pag_conf'
      'where '
      '   ('
      '      (tb_folha_pag_conf.flc_empresa = :flc_empresa)'
      '   and '
      '      (tb_folha_pag_conf.flc_id = :flc_id)'
      '   )')
    Left = 456
    Top = 263
    ParamData = <
      item
        Name = 'FLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FLC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FOLHA_PAG_CONFFLC_EMPRESA: TIntegerField
      FieldName = 'FLC_EMPRESA'
      Origin = 'FLC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FLC_ID'
      Origin = 'FLC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'FLC_BANCO'
      Origin = 'FLC_BANCO'
      Size = 10
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'FLC_CONTA'
      Origin = 'FLC_CONTA'
      Size = 15
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CONTA_DIG: TStringField
      DisplayLabel = 'Conta Dig'
      FieldName = 'FLC_CONTA_DIG'
      Origin = 'FLC_CONTA_DIG'
      Size = 1
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'FLC_AGENCIA'
      Origin = 'FLC_AGENCIA'
      Size = 15
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_AGENCIA_DIG: TStringField
      DisplayLabel = 'Ag'#234'ncia Dig'
      FieldName = 'FLC_AGENCIA_DIG'
      Origin = 'FLC_AGENCIA_DIG'
      Size = 1
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_AG_CONTA_DIG: TStringField
      DisplayLabel = 'Ag / CC Dig'
      FieldName = 'FLC_AG_CONTA_DIG'
      Origin = 'FLC_AG_CONTA_DIG'
      Size = 1
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_TIPO_SERVICO: TStringField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'FLC_TIPO_SERVICO'
      Origin = 'FLC_TIPO_SERVICO'
      Size = 2
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_FORMA_LANCAMENTO: TStringField
      DisplayLabel = 'Fomra Lan'#231'amento'
      FieldName = 'FLC_FORMA_LANCAMENTO'
      Origin = 'FLC_FORMA_LANCAMENTO'
      Size = 2
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CONVENIO: TStringField
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'FLC_CONVENIO'
      Origin = 'FLC_CONVENIO'
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_LAYOUT: TStringField
      DisplayLabel = 'Layout'
      FieldName = 'FLC_LAYOUT'
      Origin = 'FLC_LAYOUT'
      Size = 3
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_EMP_NOME: TStringField
      DisplayLabel = 'Nome da Empresa'
      FieldName = 'FLC_EMP_NOME'
      Origin = 'FLC_EMP_NOME'
      Size = 30
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_EMP_TIPO_INSC: TStringField
      DisplayLabel = 'Tipo Inscri'#231#227'o'
      FieldName = 'FLC_EMP_TIPO_INSC'
      Origin = 'FLC_EMP_TIPO_INSC'
      Size = 1
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_EMP_NUMERO_INC: TStringField
      DisplayLabel = 'N'#250'mero Inscri'#231#227'o'
      FieldName = 'FLC_EMP_NUMERO_INC'
      Origin = 'FLC_EMP_NUMERO_INC'
      Size = 14
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'FLC_ENDERECO'
      Origin = 'FLC_ENDERECO'
      Size = 30
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'FLC_NUMERO'
      Origin = 'FLC_NUMERO'
      Size = 5
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'FLC_COMPLEMENTO'
      Origin = 'FLC_COMPLEMENTO'
      Size = 15
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'FLC_CIDADE'
      Origin = 'FLC_CIDADE'
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'FLC_CEP'
      Origin = 'FLC_CEP'
      Size = 8
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CAMINHO_ARQUIVOS: TStringField
      DisplayLabel = 'Caminho Arquivos'
      FieldName = 'FLC_CAMINHO_ARQUIVOS'
      Origin = 'FLC_CAMINHO_ARQUIVOS'
      Size = 200
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_LOTE: TIntegerField
      DisplayLabel = 'Lote'
      FieldName = 'FLC_LOTE'
      Origin = 'FLC_LOTE'
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CAMARA: TStringField
      DisplayLabel = 'C'#226'mara'
      FieldName = 'FLC_CAMARA'
      Origin = 'FLC_CAMARA'
      Size = 3
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'FLC_BAIRRO'
      Origin = 'FLC_BAIRRO'
      Size = 15
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_PADRAO: TStringField
      DisplayLabel = 'Padr'#227'o'
      FieldName = 'FLC_PADRAO'
      Origin = 'FLC_PADRAO'
      Size = 1
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CONTA_NUMERO: TStringField
      DisplayLabel = 'Conta Movimentar'
      FieldName = 'FLC_CONTA_NUMERO'
      Origin = 'FLC_CONTA_NUMERO'
      Size = 15
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CONTA_BANCO: TStringField
      DisplayLabel = 'Banco Conta'
      FieldName = 'FLC_CONTA_BANCO'
      Origin = 'FLC_CONTA_BANCO'
      Size = 10
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CONTA_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia Conta'
      FieldName = 'FLC_CONTA_AGENCIA'
      Origin = 'FLC_CONTA_AGENCIA'
      Size = 15
    end
  end
  object dsTB_FOLHA_PAG_CONF: TDataSource
    DataSet = fdqryTB_FOLHA_PAG_CONF
    Left = 456
    Top = 319
  end
  object fdqryLISTA_FOLHA_PAG_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFolhaPagamento
    SQL.Strings = (
      'select '
      '    tb_folha_pag_conf.flc_empresa,'
      '    tb_folha_pag_conf.flc_id,'
      '    tb_folha_pag_conf.flc_banco,'
      '    tb_folha_pag_conf.flc_conta,'
      '    tb_folha_pag_conf.flc_conta_dig,'
      '    tb_folha_pag_conf.flc_agencia,'
      '    tb_folha_pag_conf.flc_agencia_dig,'
      '    tb_folha_pag_conf.flc_ag_conta_dig,'
      '    tb_folha_pag_conf.flc_convenio,'
      '    tb_folha_pag_conf.flc_tipo_servico,'
      '    tb_folha_pag_conf.flc_forma_lancamento,'
      '    tb_folha_pag_conf.flc_camara,'
      '    tb_folha_pag_conf.flc_layout,'
      '    tb_folha_pag_conf.flc_emp_nome,'
      '    tb_folha_pag_conf.flc_emp_tipo_insc,'
      '    tb_folha_pag_conf.flc_emp_numero_inc,'
      '    tb_folha_pag_conf.flc_endereco,'
      '    tb_folha_pag_conf.flc_numero,'
      '    tb_folha_pag_conf.flc_bairro,'
      '    tb_folha_pag_conf.flc_complemento,'
      '    tb_folha_pag_conf.flc_cidade,'
      '    tb_folha_pag_conf.flc_cep,'
      '    tb_folha_pag_conf.flc_caminho_arquivos,'
      '    tb_folha_pag_conf.flc_lote,'
      '    tb_folha_pag_conf.flc_padrao,'
      '    tb_folha_pag_conf.flc_conta_numero,'
      '    tb_folha_pag_conf.flc_conta_banco,'
      '    tb_folha_pag_conf.flc_conta_agencia,'
      '    tb_banco.bco_nome_banco'
      'from tb_folha_pag_conf'
      
        '   left outer join tb_banco on (tb_folha_pag_conf.flc_banco = tb' +
        '_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_folha_pag_conf.flc_empresa = :flc_empresa)'
      '   )')
    Left = 288
    Top = 262
    ParamData = <
      item
        Name = 'FLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_FOLHA_PAG_CONFFLC_EMPRESA: TIntegerField
      FieldName = 'FLC_EMPRESA'
      Origin = 'FLC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FLC_ID'
      Origin = 'FLC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'FLC_BANCO'
      Origin = 'FLC_BANCO'
      Size = 10
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'FLC_CONTA'
      Origin = 'FLC_CONTA'
      Size = 15
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_CONTA_DIG: TStringField
      DisplayLabel = 'DV'
      FieldName = 'FLC_CONTA_DIG'
      Origin = 'FLC_CONTA_DIG'
      Size = 1
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'FLC_AGENCIA'
      Origin = 'FLC_AGENCIA'
      Size = 15
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_AGENCIA_DIG: TStringField
      DisplayLabel = 'DV'
      FieldName = 'FLC_AGENCIA_DIG'
      Origin = 'FLC_AGENCIA_DIG'
      Size = 1
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_AG_CONTA_DIG: TStringField
      DisplayLabel = 'Ag / CC Dig'
      FieldName = 'FLC_AG_CONTA_DIG'
      Origin = 'FLC_AG_CONTA_DIG'
      Size = 1
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_TIPO_SERVICO: TStringField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'FLC_TIPO_SERVICO'
      Origin = 'FLC_TIPO_SERVICO'
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_FORMA_LANCAMENTO: TStringField
      DisplayLabel = 'Fomra Lan'#231'amento'
      FieldName = 'FLC_FORMA_LANCAMENTO'
      Origin = 'FLC_FORMA_LANCAMENTO'
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_CONVENIO: TStringField
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'FLC_CONVENIO'
      Origin = 'FLC_CONVENIO'
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_LAYOUT: TStringField
      DisplayLabel = 'Layout'
      FieldName = 'FLC_LAYOUT'
      Origin = 'FLC_LAYOUT'
      Size = 3
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_EMP_NOME: TStringField
      DisplayLabel = 'Nome da Empresa'
      FieldName = 'FLC_EMP_NOME'
      Origin = 'FLC_EMP_NOME'
      Size = 30
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_EMP_TIPO_INSC: TStringField
      DisplayLabel = 'Tipo Inscri'#231#227'o'
      FieldName = 'FLC_EMP_TIPO_INSC'
      Origin = 'FLC_EMP_TIPO_INSC'
      Size = 1
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_EMP_NUMERO_INC: TStringField
      DisplayLabel = 'N'#250'mero Inscri'#231#227'o'
      FieldName = 'FLC_EMP_NUMERO_INC'
      Origin = 'FLC_EMP_NUMERO_INC'
      Size = 14
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'FLC_ENDERECO'
      Origin = 'FLC_ENDERECO'
      Size = 30
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'FLC_NUMERO'
      Origin = 'FLC_NUMERO'
      Size = 5
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'FLC_COMPLEMENTO'
      Origin = 'FLC_COMPLEMENTO'
      Size = 15
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'FLC_CIDADE'
      Origin = 'FLC_CIDADE'
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'FLC_CEP'
      Origin = 'FLC_CEP'
      Size = 8
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_CAMINHO_ARQUIVOS: TStringField
      DisplayLabel = 'Caminho Arquivos'
      FieldName = 'FLC_CAMINHO_ARQUIVOS'
      Origin = 'FLC_CAMINHO_ARQUIVOS'
      Size = 200
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_LOTE: TIntegerField
      DisplayLabel = 'Lote'
      FieldName = 'FLC_LOTE'
      Origin = 'FLC_LOTE'
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_CAMARA: TStringField
      DisplayLabel = 'C'#226'mara'
      FieldName = 'FLC_CAMARA'
      Origin = 'FLC_CAMARA'
      Size = 3
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'FLC_BAIRRO'
      Origin = 'FLC_BAIRRO'
      Size = 15
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_PADRAO: TStringField
      DisplayLabel = 'Padr'#227'o'
      FieldName = 'FLC_PADRAO'
      Origin = 'FLC_PADRAO'
      Size = 1
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_CONTA_NUMERO: TStringField
      DisplayLabel = 'Conta Movimentar'
      FieldName = 'FLC_CONTA_NUMERO'
      Origin = 'FLC_CONTA_NUMERO'
      Size = 15
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_CONTA_BANCO: TStringField
      DisplayLabel = 'Banco Conta'
      FieldName = 'FLC_CONTA_BANCO'
      Origin = 'FLC_CONTA_BANCO'
      Size = 10
    end
    object fdqryLISTA_FOLHA_PAG_CONFFLC_CONTA_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia Conta'
      FieldName = 'FLC_CONTA_AGENCIA'
      Origin = 'FLC_CONTA_AGENCIA'
      Size = 15
    end
    object fdqryLISTA_FOLHA_PAG_CONFBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_FOLHA_PAG_CONF: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FOLHA_PAG_CONF
    Left = 288
    Top = 318
  end
end
