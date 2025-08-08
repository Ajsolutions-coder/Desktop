object DMManifestoEletronico: TDMManifestoEletronico
  OldCreateOrder = False
  Height = 526
  Width = 842
  object fdtrnsManifesto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_MANIFESTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico.man_empresa,'
      '    tb_manifesto_eletronico.man_status,'
      '    tb_manifesto_eletronico.man_id,'
      '    tb_manifesto_eletronico.man_numero,'
      '    tb_manifesto_eletronico.man_modelo,'
      '    tb_manifesto_eletronico.man_serie,'
      '    tb_manifesto_eletronico.man_dt_emissao,'
      '    tb_manifesto_eletronico.man_uf_inicio,'
      '    tb_manifesto_eletronico.man_uf_termino,'
      '    tb_manifesto_eletronico.man_peso_bruto,'
      '    tb_manifesto_eletronico.man_valor_carga,'
      '    tb_manifesto_eletronico_mdf.mem_chave_acesso,'
      '    tb_manifesto_eletronico_mdf.mem_recibo,'
      '    tb_manifesto_eletronico_mdf.mem_protocolo_aut,'
      '    tb_manifesto_eletronico_mdf.mem_data_hora_trans,'
      '    tb_manifesto_eletronico_mdf.mem_caminho_pdf,'
      '    tb_manifesto_eletronico_mdf.mem_forma_emissao,'
      '    tb_veiculo.vei_placa'
      'from tb_manifesto_eletronico'
      
        '   left outer join tb_manifesto_eletronico_mdf on (tb_manifesto_' +
        'eletronico.man_empresa = tb_manifesto_eletronico_mdf.mem_empresa' +
        ') and (tb_manifesto_eletronico.man_id = tb_manifesto_eletronico_' +
        'mdf.mem_manifesto)'
      
        '   left outer join tb_veiculo on (tb_manifesto_eletronico.man_em' +
        'presa = tb_veiculo.vei_empresa) and (tb_manifesto_eletronico.man' +
        '_veiculo = tb_veiculo.vei_id)'
      'where '
      '   ('
      '      (tb_manifesto_eletronico.man_empresa = :man_empresa)  '
      '    and'
      
        '      (tb_manifesto_eletronico.man_dt_emissao = :man_dt_emissao)' +
        '     '
      '   )'
      'order by tb_manifesto_eletronico.man_id desc')
    Left = 75
    Top = 88
    ParamData = <
      item
        Name = 'MAN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MAN_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_MANIFESTOMAN_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'MAN_EMPRESA'
      Origin = 'MAN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTOMAN_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MAN_STATUS'
      Origin = 'MAN_STATUS'
      Size = 1
    end
    object fdqryLISTA_MANIFESTOMAN_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MAN_ID'
      Origin = 'MAN_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTOMAN_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'MAN_NUMERO'
      Origin = 'MAN_NUMERO'
    end
    object fdqryLISTA_MANIFESTOMAN_MODELO: TIntegerField
      DisplayLabel = 'Modelo'
      FieldName = 'MAN_MODELO'
      Origin = 'MAN_MODELO'
    end
    object fdqryLISTA_MANIFESTOMAN_SERIE: TStringField
      DisplayLabel = 'Sr.'
      FieldName = 'MAN_SERIE'
      Origin = 'MAN_SERIE'
      Size = 10
    end
    object fdqryLISTA_MANIFESTOMAN_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'MAN_DT_EMISSAO'
      Origin = 'MAN_DT_EMISSAO'
    end
    object fdqryLISTA_MANIFESTOMAN_UF_INICIO: TStringField
      DisplayLabel = 'UF Car.'
      FieldName = 'MAN_UF_INICIO'
      Origin = 'MAN_UF_INICIO'
      Size = 2
    end
    object fdqryLISTA_MANIFESTOMAN_UF_TERMINO: TStringField
      DisplayLabel = 'UF Des.'
      FieldName = 'MAN_UF_TERMINO'
      Origin = 'MAN_UF_TERMINO'
      Size = 2
    end
    object fdqryLISTA_MANIFESTOMAN_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'MAN_PESO_BRUTO'
      Origin = 'MAN_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_MANIFESTOMAN_VALOR_CARGA: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'MAN_VALOR_CARGA'
      Origin = 'MAN_VALOR_CARGA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MANIFESTOVEI_PLACA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Placa'
      FieldName = 'VEI_PLACA'
      Origin = 'VEI_PLACA'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object fdqryLISTA_MANIFESTOMEM_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Chave de Acesso'
      FieldName = 'MEM_CHAVE_ACESSO'
      Origin = 'MEM_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqryLISTA_MANIFESTOMEM_RECIBO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero Recibo'
      FieldName = 'MEM_RECIBO'
      Origin = 'MEM_RECIBO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_MANIFESTOMEM_DATA_HORA_TRANS: TSQLTimeStampField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data Hora Transmiss'#227'o'
      FieldName = 'MEM_DATA_HORA_TRANS'
      Origin = 'MEM_DATA_HORA_TRANS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MANIFESTOMEM_PROTOCOLO_AUT: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero Protocolo'
      FieldName = 'MEM_PROTOCOLO_AUT'
      Origin = 'MEM_PROTOCOLO_AUT'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_MANIFESTOMEM_CAMINHO_PDF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caminho PDF'
      FieldName = 'MEM_CAMINHO_PDF'
      Origin = 'MEM_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_MANIFESTOMEM_FORMA_EMISSAO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Emiss'#227'o'
      FieldName = 'MEM_FORMA_EMISSAO'
      Origin = 'MEM_FORMA_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_MANIFESTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MANIFESTO
    Left = 75
    Top = 145
  end
  object fdqryTB_MANIFESTO: TFDQuery
    OnCalcFields = fdqryTB_MANIFESTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico.man_empresa,'
      '    tb_manifesto_eletronico.man_id,'
      '    tb_manifesto_eletronico.man_status,'
      '    tb_manifesto_eletronico.man_numero,'
      '    tb_manifesto_eletronico.man_modelo,'
      '    tb_manifesto_eletronico.man_serie,'
      '    tb_manifesto_eletronico.man_dt_emissao,'
      '    tb_manifesto_eletronico.man_dt_lancamento,'
      '    tb_manifesto_eletronico.man_data_saida,'
      '    tb_manifesto_eletronico.man_hora_saida,'
      '    tb_manifesto_eletronico.man_uf_inicio,'
      '    tb_manifesto_eletronico.man_uf_termino,'
      '    tb_manifesto_eletronico.man_finalidade,'
      '    tb_manifesto_eletronico.man_modalidade,'
      '    tb_manifesto_eletronico.man_tipo_emitente,'
      '    tb_manifesto_eletronico.man_veiculo,'
      '    tb_manifesto_eletronico.man_peso_bruto,'
      '    tb_manifesto_eletronico.man_valor_carga,'
      '    tb_manifesto_eletronico.man_qtde_nfe,'
      '    tb_manifesto_eletronico.man_qtde_nf,'
      '    tb_manifesto_eletronico.man_qtde_cte,'
      '    tb_manifesto_eletronico.man_qtde_ct,'
      '    tb_manifesto_eletronico.man_unidade,'
      '    tb_manifesto_eletronico.man_transportador,'
      '    tb_manifesto_eletronico.man_rntrc,'
      '    tb_manifesto_eletronico.man_ciot,'
      '    tb_manifesto_eletronico.man_cidade_encerramento'
      'from tb_manifesto_eletronico'
      'where '
      '   ('
      '      (tb_manifesto_eletronico.man_empresa = :man_empresa)'
      '    and'
      '      (tb_manifesto_eletronico.man_id = :man_id)'
      '   )'
      '')
    Left = 211
    Top = 88
    ParamData = <
      item
        Name = 'MAN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MAN_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MANIFESTOMAN_EMPRESA: TIntegerField
      FieldName = 'MAN_EMPRESA'
      Origin = 'MAN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MANIFESTOMAN_ID: TIntegerField
      FieldName = 'MAN_ID'
      Origin = 'MAN_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MANIFESTOMAN_STATUS: TStringField
      FieldName = 'MAN_STATUS'
      Origin = 'MAN_STATUS'
      Size = 1
    end
    object fdqryTB_MANIFESTOMAN_NUMERO: TIntegerField
      FieldName = 'MAN_NUMERO'
      Origin = 'MAN_NUMERO'
    end
    object fdqryTB_MANIFESTOMAN_MODELO: TIntegerField
      FieldName = 'MAN_MODELO'
      Origin = 'MAN_MODELO'
    end
    object fdqryTB_MANIFESTOMAN_SERIE: TStringField
      FieldName = 'MAN_SERIE'
      Origin = 'MAN_SERIE'
      Size = 10
    end
    object fdqryTB_MANIFESTOMAN_DT_EMISSAO: TDateField
      FieldName = 'MAN_DT_EMISSAO'
      Origin = 'MAN_DT_EMISSAO'
    end
    object fdqryTB_MANIFESTOMAN_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'MAN_DT_LANCAMENTO'
      Origin = 'MAN_DT_LANCAMENTO'
    end
    object fdqryTB_MANIFESTOMAN_DATA_SAIDA: TDateField
      FieldName = 'MAN_DATA_SAIDA'
      Origin = 'MAN_DATA_SAIDA'
    end
    object fdqryTB_MANIFESTOMAN_HORA_SAIDA: TTimeField
      FieldName = 'MAN_HORA_SAIDA'
      Origin = 'MAN_HORA_SAIDA'
    end
    object fdqryTB_MANIFESTOMAN_UF_INICIO: TStringField
      FieldName = 'MAN_UF_INICIO'
      Origin = 'MAN_UF_INICIO'
      Size = 2
    end
    object fdqryTB_MANIFESTOMAN_UF_TERMINO: TStringField
      FieldName = 'MAN_UF_TERMINO'
      Origin = 'MAN_UF_TERMINO'
      Size = 2
    end
    object fdqryTB_MANIFESTOMAN_FINALIDADE: TIntegerField
      FieldName = 'MAN_FINALIDADE'
      Origin = 'MAN_FINALIDADE'
    end
    object fdqryTB_MANIFESTOMAN_TIPO_EMITENTE: TIntegerField
      FieldName = 'MAN_TIPO_EMITENTE'
      Origin = 'MAN_TIPO_EMITENTE'
    end
    object fdqryTB_MANIFESTOMAN_MODALIDADE: TIntegerField
      FieldName = 'MAN_MODALIDADE'
      Origin = 'MAN_MODALIDADE'
    end
    object fdqryTB_MANIFESTOMAN_VEICULO: TIntegerField
      FieldName = 'MAN_VEICULO'
      Origin = 'MAN_VEICULO'
    end
    object fdqryTB_MANIFESTOMAN_PESO_BRUTO: TBCDField
      FieldName = 'MAN_PESO_BRUTO'
      Origin = 'MAN_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_MANIFESTOMAN_VALOR_CARGA: TBCDField
      FieldName = 'MAN_VALOR_CARGA'
      Origin = 'MAN_VALOR_CARGA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_MANIFESTOMAN_QTDE_NFE: TIntegerField
      FieldName = 'MAN_QTDE_NFE'
      Origin = 'MAN_QTDE_NFE'
    end
    object fdqryTB_MANIFESTOMAN_QTDE_NF: TIntegerField
      FieldName = 'MAN_QTDE_NF'
      Origin = 'MAN_QTDE_NF'
    end
    object fdqryTB_MANIFESTOMAN_QTDE_CTE: TIntegerField
      FieldName = 'MAN_QTDE_CTE'
      Origin = 'MAN_QTDE_CTE'
    end
    object fdqryTB_MANIFESTOMAN_QTDE_CT: TIntegerField
      FieldName = 'MAN_QTDE_CT'
      Origin = 'MAN_QTDE_CT'
    end
    object fdqryTB_MANIFESTOMAN_UNIDADE: TStringField
      FieldName = 'MAN_UNIDADE'
      Origin = 'MAN_UNIDADE'
      Size = 8
    end
    object fdqryTB_MANIFESTOMAN_TRANSPORTADOR: TIntegerField
      FieldName = 'MAN_TRANSPORTADOR'
      Origin = 'MAN_TRANSPORTADOR'
    end
    object fdqryTB_MANIFESTOMAN_RNTRC: TIntegerField
      FieldName = 'MAN_RNTRC'
      Origin = 'MAN_RNTRC'
      DisplayFormat = ',0'
    end
    object fdqryTB_MANIFESTOMAN_CIOT: TIntegerField
      FieldName = 'MAN_CIOT'
      Origin = 'MAN_CIOT'
      DisplayFormat = ',0'
    end
    object fdqryTB_MANIFESTOMAN_CIDADE_ENCERRAMENTO: TIntegerField
      FieldName = 'MAN_CIDADE_ENCERRAMENTO'
      Origin = 'MAN_CIDADE_ENCERRAMENTO'
    end
    object fdqryTB_MANIFESTOFC_QTDE_NFE: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_NFE'
    end
    object fdqryTB_MANIFESTOFC_QTDE_NF: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_NF'
    end
    object fdqryTB_MANIFESTOFC_QTDE_CTE: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_CTE'
    end
    object fdqryTB_MANIFESTOFC_QTDE_CT: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_CT'
    end
    object fdqryTB_MANIFESTOFC_TOTAL_MDF: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_MDF'
    end
    object fdqryTB_MANIFESTOFC_TOTAL_PESO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PESO'
    end
  end
  object dsTB_MANIFESTO: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_MANIFESTO
    Left = 211
    Top = 144
  end
  object fdqryLISTA_PERCURSO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico_per.mep_empresa,'
      '    tb_manifesto_eletronico_per.mep_numero,'
      '    tb_manifesto_eletronico_per.mep_uf'
      'from tb_manifesto_eletronico_per'
      'where'
      '   ('
      '      (tb_manifesto_eletronico_per.mep_empresa = :mep_empresa)'
      '    and'
      '      (tb_manifesto_eletronico_per.mep_numero = :mep_numero)'
      '    )')
    Left = 75
    Top = 208
    ParamData = <
      item
        Name = 'MEP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MEP_NUMERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PERCURSOMEP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'MEP_EMPRESA'
      Origin = 'MEP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PERCURSOMEP_NUMERO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MEP_NUMERO'
      Origin = 'MEP_NUMERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PERCURSOMEP_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'MEP_UF'
      Origin = 'MEP_UF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
  end
  object dsLISTA_PERCURSO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PERCURSO
    Left = 75
    Top = 264
  end
  object fdqryLISTA_DOCUMENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico_doc.med_empresa,'
      '    tb_manifesto_eletronico_doc.med_numero,'
      '    tb_manifesto_eletronico_doc.med_tipo_doc,'
      '    tb_manifesto_eletronico_doc.med_chave_acesso,'
      '    tb_manifesto_eletronico_doc.med_valor_nota,'
      '    tb_manifesto_eletronico_doc.med_peso_bruto,'
      '    tb_manifesto_eletronico_doc.med_ordem,'
      '    tb_cidade.cid_nome,'
      '    tb_cidade.cid_codigo_municipio,'
      '    tb_estado.est_sigla'
      'from tb_manifesto_eletronico_doc'
      
        '    left outer join tb_cidade on (tb_manifesto_eletronico_doc.me' +
        'd_cidade = tb_cidade.cid_id)'
      
        '    left outer join tb_estado on (tb_cidade.cid_estado = tb_esta' +
        'do.est_id)'
      'where'
      '   ('
      '      (tb_manifesto_eletronico_doc.med_empresa = :med_empresa)'
      '    and'
      '      (tb_manifesto_eletronico_doc.med_numero = :med_numero)'
      '    )'
      'order by tb_manifesto_eletronico_doc.med_ordem')
    Left = 75
    Top = 328
    ParamData = <
      item
        Name = 'MED_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MED_NUMERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_DOCUMENTOSMED_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'MED_EMPRESA'
      Origin = 'MED_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DOCUMENTOSMED_NUMERO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MED_NUMERO'
      Origin = 'MED_NUMERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DOCUMENTOSMED_TIPO_DOC: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'MED_TIPO_DOC'
      Origin = 'MED_TIPO_DOC'
      Size = 10
    end
    object fdqryLISTA_DOCUMENTOSMED_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave de Acesso'
      FieldName = 'MED_CHAVE_ACESSO'
      Origin = 'MED_CHAVE_ACESSO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 44
    end
    object fdqryLISTA_DOCUMENTOSMED_VALOR_NOTA: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'MED_VALOR_NOTA'
      Origin = 'MED_VALOR_NOTA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DOCUMENTOSMED_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'MED_PESO_BRUTO'
      Origin = 'MED_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_DOCUMENTOSMED_ORDEM: TIntegerField
      DisplayLabel = 'Ordem'
      FieldName = 'MED_ORDEM'
      Origin = 'MED_ORDEM'
    end
    object fdqryLISTA_DOCUMENTOSCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_DOCUMENTOSCID_CODIGO_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Munic'#237'pio'
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_DOCUMENTOSEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object dsLISTA_DOCUMENTOS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DOCUMENTOS
    Left = 75
    Top = 384
  end
  object fdqryTB_PERCURSO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico_per.mep_empresa,'
      '    tb_manifesto_eletronico_per.mep_numero,'
      '    tb_manifesto_eletronico_per.mep_uf'
      'from tb_manifesto_eletronico_per'
      'where'
      '   ('
      '      (tb_manifesto_eletronico_per.mep_empresa = :mep_empresa)'
      '    and'
      '      (tb_manifesto_eletronico_per.mep_numero = :mep_numero)'
      '    )')
    Left = 211
    Top = 208
    ParamData = <
      item
        Name = 'MEP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MEP_NUMERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PERCURSOMEP_EMPRESA: TIntegerField
      FieldName = 'MEP_EMPRESA'
      Origin = 'MEP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERCURSOMEP_NUMERO: TIntegerField
      FieldName = 'MEP_NUMERO'
      Origin = 'MEP_NUMERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERCURSOMEP_UF: TStringField
      FieldName = 'MEP_UF'
      Origin = 'MEP_UF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
  end
  object dsTB_PERCURSO: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_PERCURSO
    Left = 211
    Top = 264
  end
  object fdqryTB_DOCUMENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico_doc.med_empresa,'
      '    tb_manifesto_eletronico_doc.med_numero,'
      '    tb_manifesto_eletronico_doc.med_tipo_doc,'
      '    tb_manifesto_eletronico_doc.med_chave_acesso,'
      '    tb_manifesto_eletronico_doc.med_valor_nota,'
      '    tb_manifesto_eletronico_doc.med_peso_bruto,'
      '    tb_manifesto_eletronico_doc.med_ordem,'
      '    tb_manifesto_eletronico_doc.med_cidade'
      'from tb_manifesto_eletronico_doc'
      'where'
      '   ('
      '      (tb_manifesto_eletronico_doc.med_empresa = :med_empresa)'
      '    and'
      '      (tb_manifesto_eletronico_doc.med_numero = :med_numero)'
      '    )')
    Left = 211
    Top = 330
    ParamData = <
      item
        Name = 'MED_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MED_NUMERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_DOCUMENTOSMED_EMPRESA: TIntegerField
      FieldName = 'MED_EMPRESA'
      Origin = 'MED_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DOCUMENTOSMED_NUMERO: TIntegerField
      FieldName = 'MED_NUMERO'
      Origin = 'MED_NUMERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DOCUMENTOSMED_TIPO_DOC: TStringField
      FieldName = 'MED_TIPO_DOC'
      Origin = 'MED_TIPO_DOC'
      Size = 10
    end
    object fdqryTB_DOCUMENTOSMED_CHAVE_ACESSO: TStringField
      FieldName = 'MED_CHAVE_ACESSO'
      Origin = 'MED_CHAVE_ACESSO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 44
    end
    object fdqryTB_DOCUMENTOSMED_VALOR_NOTA: TBCDField
      FieldName = 'MED_VALOR_NOTA'
      Origin = 'MED_VALOR_NOTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DOCUMENTOSMED_PESO_BRUTO: TBCDField
      FieldName = 'MED_PESO_BRUTO'
      Origin = 'MED_PESO_BRUTO'
      Precision = 18
    end
    object fdqryTB_DOCUMENTOSMED_ORDEM: TIntegerField
      FieldName = 'MED_ORDEM'
      Origin = 'MED_ORDEM'
    end
    object fdqryTB_DOCUMENTOSMED_CIDADE: TIntegerField
      FieldName = 'MED_CIDADE'
      Origin = 'MED_CIDADE'
    end
  end
  object dsTB_DOCUMENTOS: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_DOCUMENTOS
    Left = 211
    Top = 386
  end
  object fdqryTB_MANIFESTO_MDF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico_mdf.mem_empresa,'
      '    tb_manifesto_eletronico_mdf.mem_manifesto,'
      '    tb_manifesto_eletronico_mdf.mem_status,'
      '    tb_manifesto_eletronico_mdf.mem_chave_acesso,'
      '    tb_manifesto_eletronico_mdf.mem_protocolo_aut,'
      '    tb_manifesto_eletronico_mdf.mem_recibo,'
      '    tb_manifesto_eletronico_mdf.mem_cod_retorno,'
      '    tb_manifesto_eletronico_mdf.mem_msg_retorno,'
      '    tb_manifesto_eletronico_mdf.mem_caminho_pdf,'
      '    tb_manifesto_eletronico_mdf.mem_caminho_xml,'
      '    tb_manifesto_eletronico_mdf.mem_caminho_xml_aut,'
      '    tb_manifesto_eletronico_mdf.mem_data_hora_trans,'
      '    tb_manifesto_eletronico_mdf.mem_caminho_xml_canc,'
      '    tb_manifesto_eletronico_mdf.mem_data_hora_canc,'
      '    tb_manifesto_eletronico_mdf.mem_protocolo_canc,'
      '    tb_manifesto_eletronico_mdf.mem_motivo_cancelamento,'
      '    tb_manifesto_eletronico_mdf.mem_usuario,'
      '    tb_manifesto_eletronico_mdf.mem_usuario_cancel,'
      '    tb_manifesto_eletronico_mdf.mem_ambiente,'
      '    tb_manifesto_eletronico_mdf.mem_forma_emissao,'
      '    tb_manifesto_eletronico_mdf.mem_caminho_xml_enc,'
      '    tb_manifesto_eletronico_mdf.mem_data_hora_enc,'
      '    tb_manifesto_eletronico_mdf.mem_protocolo_enc'
      'from tb_manifesto_eletronico_mdf'
      'where '
      '   ('
      '      (tb_manifesto_eletronico_mdf.mem_empresa = :mem_empresa)'
      '   and '
      
        '      (tb_manifesto_eletronico_mdf.mem_manifesto = :mem_manifest' +
        'o)'
      '   )')
    Left = 355
    Top = 88
    ParamData = <
      item
        Name = 'MEM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MEM_MANIFESTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MANIFESTO_MDFMEM_EMPRESA: TIntegerField
      FieldName = 'MEM_EMPRESA'
      Origin = 'MEM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MANIFESTO_MDFMEM_MANIFESTO: TIntegerField
      FieldName = 'MEM_MANIFESTO'
      Origin = 'MEM_MANIFESTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MANIFESTO_MDFMEM_STATUS: TStringField
      FieldName = 'MEM_STATUS'
      Origin = 'MEM_STATUS'
      Size = 1
    end
    object fdqryTB_MANIFESTO_MDFMEM_CHAVE_ACESSO: TStringField
      FieldName = 'MEM_CHAVE_ACESSO'
      Origin = 'MEM_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_AUT: TStringField
      FieldName = 'MEM_PROTOCOLO_AUT'
      Origin = 'MEM_PROTOCOLO_AUT'
      Size = 50
    end
    object fdqryTB_MANIFESTO_MDFMEM_RECIBO: TStringField
      FieldName = 'MEM_RECIBO'
      Origin = 'MEM_RECIBO'
      Size = 50
    end
    object fdqryTB_MANIFESTO_MDFMEM_COD_RETORNO: TIntegerField
      FieldName = 'MEM_COD_RETORNO'
      Origin = 'MEM_COD_RETORNO'
    end
    object fdqryTB_MANIFESTO_MDFMEM_MSG_RETORNO: TStringField
      FieldName = 'MEM_MSG_RETORNO'
      Origin = 'MEM_MSG_RETORNO'
      Size = 200
    end
    object fdqryTB_MANIFESTO_MDFMEM_CAMINHO_PDF: TStringField
      FieldName = 'MEM_CAMINHO_PDF'
      Origin = 'MEM_CAMINHO_PDF'
      Size = 200
    end
    object fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML: TStringField
      FieldName = 'MEM_CAMINHO_XML'
      Origin = 'MEM_CAMINHO_XML'
      Size = 200
    end
    object fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT: TStringField
      FieldName = 'MEM_CAMINHO_XML_AUT'
      Origin = 'MEM_CAMINHO_XML_AUT'
      Size = 200
    end
    object fdqryTB_MANIFESTO_MDFMEM_DATA_HORA_TRANS: TSQLTimeStampField
      FieldName = 'MEM_DATA_HORA_TRANS'
      Origin = 'MEM_DATA_HORA_TRANS'
    end
    object fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_CANC: TStringField
      FieldName = 'MEM_CAMINHO_XML_CANC'
      Origin = 'MEM_CAMINHO_XML_CANC'
      Size = 200
    end
    object fdqryTB_MANIFESTO_MDFMEM_DATA_HORA_CANC: TSQLTimeStampField
      FieldName = 'MEM_DATA_HORA_CANC'
      Origin = 'MEM_DATA_HORA_CANC'
    end
    object fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_CANC: TStringField
      FieldName = 'MEM_PROTOCOLO_CANC'
      Origin = 'MEM_PROTOCOLO_CANC'
      Size = 50
    end
    object fdqryTB_MANIFESTO_MDFMEM_MOTIVO_CANCELAMENTO: TStringField
      FieldName = 'MEM_MOTIVO_CANCELAMENTO'
      Origin = 'MEM_MOTIVO_CANCELAMENTO'
      Size = 255
    end
    object fdqryTB_MANIFESTO_MDFMEM_USUARIO: TIntegerField
      FieldName = 'MEM_USUARIO'
      Origin = 'MEM_USUARIO'
    end
    object fdqryTB_MANIFESTO_MDFMEM_USUARIO_CANCEL: TIntegerField
      FieldName = 'MEM_USUARIO_CANCEL'
      Origin = 'MEM_USUARIO_CANCEL'
    end
    object fdqryTB_MANIFESTO_MDFMEM_AMBIENTE: TIntegerField
      FieldName = 'MEM_AMBIENTE'
      Origin = 'MEM_AMBIENTE'
    end
    object fdqryTB_MANIFESTO_MDFMEM_FORMA_EMISSAO: TIntegerField
      FieldName = 'MEM_FORMA_EMISSAO'
      Origin = 'MEM_FORMA_EMISSAO'
    end
    object fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_ENC: TStringField
      FieldName = 'MEM_CAMINHO_XML_ENC'
      Origin = 'MEM_CAMINHO_XML_ENC'
      Size = 200
    end
    object fdqryTB_MANIFESTO_MDFMEM_DATA_HORA_ENC: TSQLTimeStampField
      FieldName = 'MEM_DATA_HORA_ENC'
      Origin = 'MEM_DATA_HORA_ENC'
    end
    object fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_ENC: TStringField
      FieldName = 'MEM_PROTOCOLO_ENC'
      Origin = 'MEM_PROTOCOLO_ENC'
      Size = 50
    end
  end
  object dsTB_MANIFESTO_MDF: TDataSource
    DataSet = fdqryTB_MANIFESTO_MDF
    Left = 355
    Top = 144
  end
  object fdqryLISTA_CIDADE: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_cidade.cid_id,'
      '    tb_cidade.cid_nome,'
      '    tb_cidade.cid_codigo_municipio,'
      '    tb_cidade.cid_cep,'
      '    tb_cidade.cid_estado,'
      '    tb_estado.est_id,'
      '    tb_estado.est_sigla'
      'from tb_cidade'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where'
      '   (tb_estado.est_sigla = :est_sigla)'
      'order by tb_cidade.cid_nome ')
    Left = 640
    Top = 80
    ParamData = <
      item
        Name = 'EST_SIGLA'
        DataType = ftString
        ParamType = ptInput
        Size = 2
        Value = Null
      end>
    object fdqryLISTA_CIDADECID_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CID_ID'
      Origin = 'CID_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CIDADECID_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryLISTA_CIDADECID_CODIGO_MUNICIPIO: TStringField
      DisplayLabel = 'C'#243'digo Municipio'
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      Size = 10
    end
    object fdqryLISTA_CIDADECID_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'CID_CEP'
      Origin = 'CID_CEP'
      Size = 10
    end
    object fdqryLISTA_CIDADECID_ESTADO: TIntegerField
      FieldName = 'CID_ESTADO'
      Origin = 'CID_ESTADO'
    end
    object fdqryLISTA_CIDADEEST_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'EST_ID'
      Origin = 'EST_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CIDADEEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object dsLISTA_CIDADE: TDataSource
    DataSet = fdqryLISTA_CIDADE
    Left = 641
    Top = 128
  end
  object fdqryLISTA_ENCERRAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_cidade.cid_id,'
      '    tb_cidade.cid_nome,'
      '    tb_cidade.cid_codigo_municipio,'
      '    tb_cidade.cid_cep,'
      '    tb_cidade.cid_estado,'
      '    tb_estado.est_id,'
      '    tb_estado.est_sigla'
      'from tb_cidade'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'order by tb_cidade.cid_nome ')
    Left = 640
    Top = 177
    object fdqry2: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CID_ID'
      Origin = 'CID_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry3: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqry4: TStringField
      DisplayLabel = 'C'#243'digo Municipio'
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      Size = 10
    end
    object fdqry5: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'CID_CEP'
      Origin = 'CID_CEP'
      Size = 10
    end
    object fdqry6: TIntegerField
      FieldName = 'CID_ESTADO'
      Origin = 'CID_ESTADO'
    end
    object fdqry7: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'EST_ID'
      Origin = 'EST_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqry8: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object dsLISTA_ENCERRAMENTO: TDataSource
    DataSet = fdqryLISTA_ENCERRAMENTO
    Left = 642
    Top = 226
  end
  object fdqryPESQUISA_TRANSPORTADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_transportador.transp_id,'
      '    tb_transportador.transp_empresa,'
      '    tb_transportador.transp_rsocial_nome,'
      '    tb_transportador.transp_fantasia,'
      '    tb_transportador.transp_cpf_cnpj,'
      '    tb_transportador.transp_ie_rg,'
      '    tb_transportador.transp_dt_cadastro,'
      '    tb_transportador.transp_email,'
      '    tb_transportador.transp_endereco,'
      '    tb_transportador.transp_telefone,'
      '    tb_transportador.transp_fax,'
      '    tb_transportador.transp_cidade,'
      '    tb_transportador.transp_obs,'
      '    tb_transportador.transp_tipo_pessoa,'
      '    tb_transportador.transp_placa,'
      '    tb_transportador.transp_status,'
      '    tb_transportador.transp_cep,'
      '    tb_transportador.transp_numero,'
      '    tb_transportador.transp_complemento,'
      '    tb_transportador.transp_bairro,'
      '    tb_transportador.transp_contato'
      'from tb_transportador'
      'where '
      '   ('
      '      (tb_transportador.transp_empresa = :transp_empresa)'
      '   )'
      'order by tb_transportador.transp_rsocial_nome')
    Left = 648
    Top = 280
    ParamData = <
      item
        Name = 'TRANSP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_TRANSPORTADORTRANSP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TRANSP_ID'
      Origin = 'TRANSP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_TRANSPORTADORTRANSP_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      DisplayWidth = 60
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      Size = 150
    end
    object fdqryPESQUISA_TRANSPORTADORTRANSP_FANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia'
      DisplayWidth = 40
      FieldName = 'TRANSP_FANTASIA'
      Origin = 'TRANSP_FANTASIA'
      Size = 150
    end
    object fdqryPESQUISA_TRANSPORTADORTRANSP_CPF_CNPJ: TStringField
      DisplayLabel = 'CNPJ / CPF'
      DisplayWidth = 15
      FieldName = 'TRANSP_CPF_CNPJ'
      Origin = 'TRANSP_CPF_CNPJ'
      Size = 14
    end
    object fdqryPESQUISA_TRANSPORTADORTRANSP_PLACA: TStringField
      DisplayLabel = 'Placa'
      DisplayWidth = 9
      FieldName = 'TRANSP_PLACA'
      Origin = 'TRANSP_PLACA'
      FixedChar = True
      Size = 7
    end
  end
  object dsPESQUISA_TRANSPORTADOR: TDataSource
    DataSet = fdqryPESQUISA_TRANSPORTADOR
    Left = 649
    Top = 328
  end
  object ACBrMDFe: TACBrMDFe
    Configuracoes.Geral.SSLLib = libCustom
    Configuracoes.Geral.SSLCryptLib = cryWinCrypt
    Configuracoes.Geral.SSLHttpLib = httpWinHttp
    Configuracoes.Geral.SSLXmlSignLib = xsMsXml
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'SP'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.RespTec.IdCSRT = 0
    DAMDFE = ACBrMDFeDAMDFEFast
    Left = 216
    Top = 32
  end
  object ACBrMDFeDAMDFEFast: TACBrMDFeDAMDFEFR
    Sistema = 'Projeto ACBr - www.projetoacbr.com.br'
    MargemInferior = 0.800000000000000000
    MargemSuperior = 0.800000000000000000
    MargemEsquerda = 0.600000000000000000
    MargemDireita = 0.510000000000000000
    CasasDecimais.Formato = tdetInteger
    CasasDecimais.qCom = 2
    CasasDecimais.vUnCom = 2
    CasasDecimais.MaskqCom = ',0.00'
    CasasDecimais.MaskvUnCom = ',0.00'
    ACBrMDFe = ACBrMDFe
    ImprimeHoraSaida = False
    TipoDAMDFe = tiSemGeracao
    TamanhoPapel = tpA4
    Cancelada = False
    Encerrado = False
    SelecionaImpressora = False
    EspessuraBorda = 1
    Left = 408
    Top = 248
  end
end
