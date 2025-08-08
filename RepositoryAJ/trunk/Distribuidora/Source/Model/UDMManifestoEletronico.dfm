object DMManifestoEletronico: TDMManifestoEletronico
  Height = 526
  Width = 1168
  object fdtrnsManifesto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 22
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
    Left = 95
    Top = 96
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
    Left = 95
    Top = 144
  end
  object fdqryTB_MANIFESTO: TFDQuery
    OnCalcFields = fdqryTB_MANIFESTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico.*'
      'from tb_manifesto_eletronico'
      'where '
      '   ('
      '      (tb_manifesto_eletronico.man_empresa = :man_empresa)'
      '    and'
      '      (tb_manifesto_eletronico.man_id = :man_id)'
      '   )'
      '')
    Left = 231
    Top = 96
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
      DisplayLabel = 'Status'
      FieldName = 'MAN_STATUS'
      Origin = 'MAN_STATUS'
      Size = 1
    end
    object fdqryTB_MANIFESTOMAN_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'MAN_NUMERO'
      Origin = 'MAN_NUMERO'
    end
    object fdqryTB_MANIFESTOMAN_MODELO: TIntegerField
      DisplayLabel = 'Modelo'
      FieldName = 'MAN_MODELO'
      Origin = 'MAN_MODELO'
    end
    object fdqryTB_MANIFESTOMAN_SERIE: TStringField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'MAN_SERIE'
      Origin = 'MAN_SERIE'
      Size = 10
    end
    object fdqryTB_MANIFESTOMAN_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'MAN_DT_EMISSAO'
      Origin = 'MAN_DT_EMISSAO'
    end
    object fdqryTB_MANIFESTOMAN_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'MAN_DT_LANCAMENTO'
      Origin = 'MAN_DT_LANCAMENTO'
    end
    object fdqryTB_MANIFESTOMAN_DATA_SAIDA: TDateField
      DisplayLabel = 'Dt. Sa'#237'da'
      FieldName = 'MAN_DATA_SAIDA'
      Origin = 'MAN_DATA_SAIDA'
    end
    object fdqryTB_MANIFESTOMAN_HORA_SAIDA: TTimeField
      DisplayLabel = 'Hora Sa'#237'da'
      FieldName = 'MAN_HORA_SAIDA'
      Origin = 'MAN_HORA_SAIDA'
    end
    object fdqryTB_MANIFESTOMAN_UF_INICIO: TStringField
      DisplayLabel = 'UF Inicio'
      FieldName = 'MAN_UF_INICIO'
      Origin = 'MAN_UF_INICIO'
      Size = 2
    end
    object fdqryTB_MANIFESTOMAN_UF_TERMINO: TStringField
      DisplayLabel = 'UF T'#233'rmino'
      FieldName = 'MAN_UF_TERMINO'
      Origin = 'MAN_UF_TERMINO'
      Size = 2
    end
    object fdqryTB_MANIFESTOMAN_FINALIDADE: TIntegerField
      DisplayLabel = 'Finalidade'
      FieldName = 'MAN_FINALIDADE'
      Origin = 'MAN_FINALIDADE'
    end
    object fdqryTB_MANIFESTOMAN_TIPO_EMITENTE: TIntegerField
      DisplayLabel = 'Tipo Emitente'
      FieldName = 'MAN_TIPO_EMITENTE'
      Origin = 'MAN_TIPO_EMITENTE'
    end
    object fdqryTB_MANIFESTOMAN_MODALIDADE: TIntegerField
      DisplayLabel = 'Modalidade'
      FieldName = 'MAN_MODALIDADE'
      Origin = 'MAN_MODALIDADE'
    end
    object fdqryTB_MANIFESTOMAN_VEICULO: TIntegerField
      DisplayLabel = 'Ve'#237'culo'
      FieldName = 'MAN_VEICULO'
      Origin = 'MAN_VEICULO'
    end
    object fdqryTB_MANIFESTOMAN_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'MAN_PESO_BRUTO'
      Origin = 'MAN_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_MANIFESTOMAN_VALOR_CARGA: TBCDField
      DisplayLabel = 'Valor Carga'
      FieldName = 'MAN_VALOR_CARGA'
      Origin = 'MAN_VALOR_CARGA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_MANIFESTOMAN_QTDE_NFE: TIntegerField
      DisplayLabel = 'Qtde NF-e'
      FieldName = 'MAN_QTDE_NFE'
      Origin = 'MAN_QTDE_NFE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_MANIFESTOMAN_QTDE_NF: TIntegerField
      DisplayLabel = 'Qtde NF'
      FieldName = 'MAN_QTDE_NF'
      Origin = 'MAN_QTDE_NF'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_MANIFESTOMAN_QTDE_CTE: TIntegerField
      DisplayLabel = 'Qtde CT-e'
      DisplayWidth = 10
      FieldName = 'MAN_QTDE_CTE'
      Origin = 'MAN_QTDE_CTE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_MANIFESTOMAN_QTDE_CT: TIntegerField
      DisplayLabel = 'Qtde CT'
      FieldName = 'MAN_QTDE_CT'
      Origin = 'MAN_QTDE_CT'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_MANIFESTOMAN_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'MAN_UNIDADE'
      Origin = 'MAN_UNIDADE'
      Size = 8
    end
    object fdqryTB_MANIFESTOMAN_CIDADE_ENCERRAMENTO: TIntegerField
      DisplayLabel = 'Cidade Encerramento'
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
    object fdqryTB_MANIFESTOMAN_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'MAN_PLACA'
      Origin = 'MAN_PLACA'
      Size = 8
    end
    object fdqryTB_MANIFESTOMAN_PLACA_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'MAN_PLACA_UF'
      Origin = 'MAN_PLACA_UF'
      Size = 2
    end
    object fdqryTB_MANIFESTOMAN_RENAVAM: TStringField
      DisplayLabel = 'Renavam'
      FieldName = 'MAN_RENAVAM'
      Origin = 'MAN_RENAVAM'
    end
    object fdqryTB_MANIFESTOMAN_TARA: TBCDField
      DisplayLabel = 'Tara'
      FieldName = 'MAN_TARA'
      Origin = 'MAN_TARA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_MANIFESTOMAN_CAPACIDADE_KG: TIntegerField
      DisplayLabel = 'Capacidade KG'
      FieldName = 'MAN_CAPACIDADE_KG'
      Origin = 'MAN_CAPACIDADE_KG'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdqryTB_MANIFESTOMAN_CAPACIDADE_M3: TIntegerField
      DisplayLabel = 'Capacidade M3'
      FieldName = 'MAN_CAPACIDADE_M3'
      Origin = 'MAN_CAPACIDADE_M3'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdqryTB_MANIFESTOMAN_TIPO_VEICULO: TIntegerField
      DisplayLabel = 'Tipo Ve'#237'culo'
      FieldName = 'MAN_TIPO_VEICULO'
      Origin = 'MAN_TIPO_VEICULO'
    end
    object fdqryTB_MANIFESTOMAN_TIPO_CARROCERIA: TIntegerField
      DisplayLabel = 'Tipo Carroceria'
      FieldName = 'MAN_TIPO_CARROCERIA'
      Origin = 'MAN_TIPO_CARROCERIA'
    end
    object fdqryTB_MANIFESTOMAN_PROPRIETARIO: TStringField
      DisplayLabel = 'Propriet'#225'rio'
      FieldName = 'MAN_PROPRIETARIO'
      Origin = 'MAN_PROPRIETARIO'
      Size = 1
    end
    object fdqryTB_MANIFESTOMAN_PROP_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'MAN_PROP_CNPJ_CPF'
      Origin = 'MAN_PROP_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_MANIFESTOMAN_PROP_RNTRC: TStringField
      DisplayLabel = 'RNTRC Propriet'#225'rio'
      FieldName = 'MAN_PROP_RNTRC'
      Origin = 'MAN_PROP_RNTRC'
      Size = 8
    end
    object fdqryTB_MANIFESTOMAN_PROP_NOME: TStringField
      DisplayLabel = 'Nome Pr'#243'priet'#225'rio,'
      FieldName = 'MAN_PROP_NOME'
      Origin = 'MAN_PROP_NOME'
      Size = 60
    end
    object fdqryTB_MANIFESTOMAN_PROP_IE: TStringField
      DisplayLabel = 'IE Propriet'#225'rio'
      FieldName = 'MAN_PROP_IE'
      Origin = 'MAN_PROP_IE'
      Size = 14
    end
    object fdqryTB_MANIFESTOMAN_PROP_UF: TStringField
      DisplayLabel = 'UF Propriet'#225'rio'
      FieldName = 'MAN_PROP_UF'
      Origin = 'MAN_PROP_UF'
      Size = 2
    end
    object fdqryTB_MANIFESTOMAN_PROP_TIPO: TIntegerField
      DisplayLabel = 'Tipo Propriet'#225'rio'
      FieldName = 'MAN_PROP_TIPO'
      Origin = 'MAN_PROP_TIPO'
    end
    object fdqryTB_MANIFESTOMAN_RNTRC: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'MAN_RNTRC'
      Origin = 'MAN_RNTRC'
    end
    object fdqryTB_MANIFESTOMAN_CIOT: TStringField
      DisplayLabel = 'CIOT'
      FieldName = 'MAN_CIOT'
      Origin = 'MAN_CIOT'
      Size = 12
    end
    object fdqryTB_MANIFESTOMAN_SEGURADORA: TIntegerField
      FieldName = 'MAN_SEGURADORA'
      Origin = 'MAN_SEGURADORA'
    end
    object fdqryTB_MANIFESTOMAN_SEG_NOME: TStringField
      FieldName = 'MAN_SEG_NOME'
      Origin = 'MAN_SEG_NOME'
      Size = 100
    end
    object fdqryTB_MANIFESTOMAN_SEG_CNPJ: TStringField
      FieldName = 'MAN_SEG_CNPJ'
      Origin = 'MAN_SEG_CNPJ'
      Size = 14
    end
    object fdqryTB_MANIFESTOMAN_SEG_APOLICE: TStringField
      FieldName = 'MAN_SEG_APOLICE'
      Origin = 'MAN_SEG_APOLICE'
    end
    object fdqryTB_MANIFESTOMAN_SEG_AVERBACAO: TStringField
      FieldName = 'MAN_SEG_AVERBACAO'
      Origin = 'MAN_SEG_AVERBACAO'
      Size = 10
    end
    object fdqryTB_MANIFESTOMAN_PROD_PREDOMINANTE: TStringField
      DisplayLabel = 'Produto Predominante'
      FieldName = 'MAN_PROD_PREDOMINANTE'
      Origin = 'MAN_PROD_PREDOMINANTE'
      Size = 120
    end
    object fdqryTB_MANIFESTOMAN_TIPO_CARGA: TIntegerField
      DisplayLabel = 'Tipo Carga'
      FieldName = 'MAN_TIPO_CARGA'
      Origin = 'MAN_TIPO_CARGA'
    end
    object fdqryTB_MANIFESTOMAN_PROD_EAN: TStringField
      DisplayLabel = 'EAN Produto Predominante'
      FieldName = 'MAN_PROD_EAN'
      Origin = 'MAN_PROD_EAN'
      Size = 14
    end
    object fdqryTB_MANIFESTOMAN_PROD_NCM: TStringField
      DisplayLabel = 'NCM Produto Predominante'
      FieldName = 'MAN_PROD_NCM'
      Origin = 'MAN_PROD_NCM'
      Size = 8
    end
    object fdqryTB_MANIFESTOMAN_CEP_CARREGA: TStringField
      DisplayLabel = 'Cep Carregamento'
      FieldName = 'MAN_CEP_CARREGA'
      Origin = 'MAN_CEP_CARREGA'
      Size = 10
    end
    object fdqryTB_MANIFESTOMAN_CEP_DESCARREGA: TStringField
      DisplayLabel = 'Cep Descarregamento'
      FieldName = 'MAN_CEP_DESCARREGA'
      Origin = 'MAN_CEP_DESCARREGA'
      Size = 10
    end
    object fdqryTB_MANIFESTOMAN_LONG_CARREGA: TFMTBCDField
      DisplayLabel = 'Longitude Carregamento'
      FieldName = 'MAN_LONG_CARREGA'
      Origin = 'MAN_LONG_CARREGA'
      DisplayFormat = ',00.000000'
      EditFormat = ',00.000000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_MANIFESTOMAN_LATITUDE_CARREGA: TFMTBCDField
      DisplayLabel = 'Latitude Carregamento'
      FieldName = 'MAN_LATITUDE_CARREGA'
      Origin = 'MAN_LATITUDE_CARREGA'
      DisplayFormat = ',00.000000'
      EditFormat = ',00.000000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_MANIFESTOMAN_LONG_DESCARREGA: TFMTBCDField
      DisplayLabel = 'Longitude Descarregamento'
      FieldName = 'MAN_LONG_DESCARREGA'
      Origin = 'MAN_LONG_DESCARREGA'
      DisplayFormat = ',00.000000'
      EditFormat = ',00.000000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_MANIFESTOMAN_LATITUDE_DESCARREGA: TFMTBCDField
      DisplayLabel = 'Latitude Descarregamento'
      FieldName = 'MAN_LATITUDE_DESCARREGA'
      Origin = 'MAN_LATITUDE_DESCARREGA'
      DisplayFormat = ',00.000000'
      EditFormat = ',00.000000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_MANIFESTOMAN_SEG_RESP: TIntegerField
      FieldName = 'MAN_SEG_RESP'
      Origin = 'MAN_SEG_RESP'
    end
    object fdqryTB_MANIFESTOMAN_SEG_RESP_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ/CPF Resp. Seguro'
      FieldName = 'MAN_SEG_RESP_CNPJ_CPF'
      Origin = 'MAN_SEG_RESP_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_MANIFESTOMAN_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MAN_OBSERVACAO'
      Origin = 'MAN_OBSERVACAO'
    end
  end
  object dsTB_MANIFESTO: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_MANIFESTO
    Left = 231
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
    Left = 535
    Top = 96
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
    Left = 535
    Top = 143
  end
  object fdqryLISTA_MANIFESTO_DOC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico_doc.med_empresa,'
      '    tb_manifesto_eletronico_doc.med_manifesto,'
      '    tb_manifesto_eletronico_doc.med_descarga,'
      '    tb_manifesto_eletronico_doc.med_sequencia,'
      '    tb_manifesto_eletronico_doc.med_tipo_doc,'
      '    tb_manifesto_eletronico_doc.med_numero,'
      '    tb_manifesto_eletronico_doc.med_chave_acesso,'
      '    tb_manifesto_eletronico_doc.med_valor,'
      '    tb_manifesto_eletronico_doc.med_peso_bruto,'
      '    tb_manifesto_elet_descarga.med_cidade_nome,'
      '    tb_manifesto_elet_descarga.med_uf,'
      '    tb_manifesto_elet_descarga.med_ordem'
      'from tb_manifesto_eletronico_doc'
      
        '   left outer join tb_manifesto_elet_descarga on (tb_manifesto_e' +
        'letronico_doc.med_empresa = tb_manifesto_elet_descarga.med_empre' +
        'sa) and (tb_manifesto_eletronico_doc.med_manifesto = tb_manifest' +
        'o_elet_descarga.med_manifesto) and (tb_manifesto_eletronico_doc.' +
        'med_descarga = tb_manifesto_elet_descarga.med_sequencia)'
      'where'
      '   ('
      '      (tb_manifesto_eletronico_doc.med_empresa = :med_empresa)'
      '    and'
      
        '      (tb_manifesto_eletronico_doc.med_manifesto = :med_manifest' +
        'o)'
      '    )'
      'order by tb_manifesto_elet_descarga.med_ordem')
    Left = 87
    Top = 311
    ParamData = <
      item
        Name = 'MED_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MED_MANIFESTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MANIFESTO_DOCMED_EMPRESA: TIntegerField
      FieldName = 'MED_EMPRESA'
      Origin = 'MED_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_DOCMED_MANIFESTO: TIntegerField
      DisplayLabel = 'Manifesto'
      FieldName = 'MED_MANIFESTO'
      Origin = 'MED_MANIFESTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_DOCMED_DESCARGA: TIntegerField
      DisplayLabel = 'Descarga'
      FieldName = 'MED_DESCARGA'
      Origin = 'MED_DESCARGA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_DOCMED_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'MED_SEQUENCIA'
      Origin = 'MED_SEQUENCIA'
    end
    object fdqryLISTA_MANIFESTO_DOCMED_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'MED_NUMERO'
      Origin = 'MED_NUMERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_DOCMED_TIPO_DOC: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'MED_TIPO_DOC'
      Origin = 'MED_TIPO_DOC'
      Size = 10
    end
    object fdqryLISTA_MANIFESTO_DOCMED_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave de Acesso'
      FieldName = 'MED_CHAVE_ACESSO'
      Origin = 'MED_CHAVE_ACESSO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      EditMask = '#### #### #### #### #### #### #### #### #### #### ####;0'
      Size = 44
    end
    object fdqryLISTA_MANIFESTO_DOCMED_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'MED_PESO_BRUTO'
      Origin = 'MED_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_MANIFESTO_DOCMED_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'MED_VALOR'
      Origin = 'MED_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MANIFESTO_DOCMED_CIDADE_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'MED_CIDADE_NOME'
      Origin = 'MED_CIDADE_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MANIFESTO_DOCMED_UF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'MED_UF'
      Origin = 'MED_UF'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_MANIFESTO_DOCMED_ORDEM: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ordem'
      FieldName = 'MED_ORDEM'
      Origin = 'MED_ORDEM'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_MANIFESTO_DOC: TDataSource
    DataSet = fdqryLISTA_MANIFESTO_DOC
    Left = 87
    Top = 357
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
    Left = 372
    Top = 96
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
    Left = 372
    Top = 144
  end
  object fdqryLISTA_CIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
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
    Left = 944
    Top = 96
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
    Left = 945
    Top = 144
  end
  object ACBrMDFe: TACBrMDFe
    Configuracoes.Geral.SSLLib = libCustom
    Configuracoes.Geral.SSLCryptLib = cryWinCrypt
    Configuracoes.Geral.SSLHttpLib = httpWinHttp
    Configuracoes.Geral.SSLXmlSignLib = xsNone
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'SP'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.RespTec.IdCSRT = 0
    DAMDFE = ACBrMDFeDAMDFEFast
    Left = 232
    Top = 23
  end
  object ACBrMDFeDAMDFEFast: TACBrMDFeDAMDFEFR
    Sistema = 'Projeto ACBr - www.projetoacbr.com.br'
    MargemInferior = 0.800000000000000000
    MargemSuperior = 0.800000000000000000
    MargemEsquerda = 0.600000000000000000
    MargemDireita = 0.510000000000000000
    ExpandeLogoMarcaConfig.Altura = 0
    ExpandeLogoMarcaConfig.Esquerda = 0
    ExpandeLogoMarcaConfig.Topo = 0
    ExpandeLogoMarcaConfig.Largura = 0
    ExpandeLogoMarcaConfig.Dimensionar = False
    ExpandeLogoMarcaConfig.Esticar = True
    CasasDecimais.Formato = tdetInteger
    CasasDecimais.qCom = 2
    CasasDecimais.vUnCom = 2
    CasasDecimais.MaskqCom = ',0.00'
    CasasDecimais.MaskvUnCom = ',0.00'
    CasasDecimais.Aliquota = 2
    CasasDecimais.MaskAliquota = ',0.00'
    ACBrMDFe = ACBrMDFe
    ImprimeHoraSaida = False
    TipoDAMDFe = tiSemGeracao
    TamanhoPapel = tpA4
    Cancelada = False
    Encerrado = False
    ImprimeDadosExtras = [deValorTotal, deRelacaoDFe]
    ExibirMunicipioDescarregamento = False
    SelecionaImpressora = False
    EspessuraBorda = 1
    Left = 370
    Top = 23
  end
  object ACBrMailMDFe: TACBrMail
    Host = '127.0.0.1'
    Port = '25'
    SetSSL = False
    SetTLS = False
    Attempts = 3
    DefaultCharset = UTF_8
    IDECharset = CP1252
    Left = 494
    Top = 23
  end
  object fdqryLISTA_MANIFESTO_CARREGAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_elet_carregamento.mec_empresa,'
      '    tb_manifesto_elet_carregamento.mec_manifesto,'
      '    tb_manifesto_elet_carregamento.mec_sequencia,'
      '    tb_manifesto_elet_carregamento.mec_ordem,'
      '    tb_manifesto_elet_carregamento.mec_cidade,'
      '    tb_manifesto_elet_carregamento.mec_cod_municipio,'
      '    tb_manifesto_elet_carregamento.mec_cidade_nome,'
      '    tb_manifesto_elet_carregamento.mec_uf'
      'from tb_manifesto_elet_carregamento'
      'where '
      '   ('
      
        '      (tb_manifesto_elet_carregamento.mec_empresa = :mec_empresa' +
        ')'
      '   and '
      
        '      (tb_manifesto_elet_carregamento.mec_manifesto = :mec_manif' +
        'esto)'
      '   )'
      'order by tb_manifesto_elet_carregamento.mec_ordem')
    Left = 715
    Top = 97
    ParamData = <
      item
        Name = 'MEC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MEC_MANIFESTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_EMPRESA: TIntegerField
      FieldName = 'MEC_EMPRESA'
      Origin = 'MEC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_MANIFESTO: TIntegerField
      FieldName = 'MEC_MANIFESTO'
      Origin = 'MEC_MANIFESTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'MEC_SEQUENCIA'
      Origin = 'MEC_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_ORDEM: TIntegerField
      DisplayLabel = 'Ordem'
      FieldName = 'MEC_ORDEM'
      Origin = 'MEC_ORDEM'
    end
    object fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'MEC_CIDADE'
      Origin = 'MEC_CIDADE'
    end
    object fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_COD_MUNICIPIO: TStringField
      DisplayLabel = 'Cod. Municipio'
      FieldName = 'MEC_COD_MUNICIPIO'
      Origin = 'MEC_COD_MUNICIPIO'
      Size = 10
    end
    object fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_CIDADE_NOME: TStringField
      DisplayLabel = 'Nome Cidade '
      FieldName = 'MEC_CIDADE_NOME'
      Origin = 'MEC_CIDADE_NOME'
      Size = 80
    end
    object fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'MEC_UF'
      Origin = 'MEC_UF'
      Size = 2
    end
  end
  object dsLISTA_MANIFESTO_CARREGAMENTO: TDataSource
    DataSet = fdqryLISTA_MANIFESTO_CARREGAMENTO
    Left = 715
    Top = 144
  end
  object fdqryLISTA_MANIFESTO_DESCARGA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_elet_descarga.med_empresa,'
      '    tb_manifesto_elet_descarga.med_manifesto,'
      '    tb_manifesto_elet_descarga.med_sequencia,'
      '    tb_manifesto_elet_descarga.med_ordem,'
      '    tb_manifesto_elet_descarga.med_cidade,'
      '    tb_manifesto_elet_descarga.med_cod_municipio,'
      '    tb_manifesto_elet_descarga.med_cidade_nome,'
      '    tb_manifesto_elet_descarga.med_uf'
      'from tb_manifesto_elet_descarga'
      'where '
      '   ('
      '      (tb_manifesto_elet_descarga.med_empresa = :med_empresa)'
      '   and '
      
        '      (tb_manifesto_elet_descarga.med_manifesto = :med_manifesto' +
        ')'
      '   )'
      'order by tb_manifesto_elet_descarga.med_ordem')
    Left = 93
    Top = 205
    ParamData = <
      item
        Name = 'MED_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MED_MANIFESTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MANIFESTO_DESCARGAMED_EMPRESA: TIntegerField
      FieldName = 'MED_EMPRESA'
      Origin = 'MED_EMPRESA'
      Required = True
    end
    object fdqryLISTA_MANIFESTO_DESCARGAMED_MANIFESTO: TIntegerField
      FieldName = 'MED_MANIFESTO'
      Origin = 'MED_MANIFESTO'
      Required = True
    end
    object fdqryLISTA_MANIFESTO_DESCARGAMED_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'MED_SEQUENCIA'
      Origin = 'MED_SEQUENCIA'
      Required = True
    end
    object fdqryLISTA_MANIFESTO_DESCARGAMED_ORDEM: TIntegerField
      DisplayLabel = 'Ordem'
      FieldName = 'MED_ORDEM'
      Origin = 'MED_ORDEM'
    end
    object fdqryLISTA_MANIFESTO_DESCARGAMED_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'MED_CIDADE'
      Origin = 'MED_CIDADE'
    end
    object fdqryLISTA_MANIFESTO_DESCARGAMED_COD_MUNICIPIO: TStringField
      DisplayLabel = 'C'#243'd. Municipio'
      FieldName = 'MED_COD_MUNICIPIO'
      Origin = 'MED_COD_MUNICIPIO'
      Size = 10
    end
    object fdqryLISTA_MANIFESTO_DESCARGAMED_CIDADE_NOME: TStringField
      DisplayLabel = 'Nome Cidade'
      FieldName = 'MED_CIDADE_NOME'
      Origin = 'MED_CIDADE_NOME'
      Size = 80
    end
    object fdqryLISTA_MANIFESTO_DESCARGAMED_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'MED_UF'
      Origin = 'MED_UF'
      Size = 2
    end
  end
  object dsLISTA_MANIFESTO_DESCARGA: TDataSource
    DataSet = fdqryLISTA_MANIFESTO_DESCARGA
    Left = 93
    Top = 251
  end
  object fdqryTB_MANIFESTO_ELET_DESCARGA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_elet_descarga.med_empresa,'
      '    tb_manifesto_elet_descarga.med_manifesto,'
      '    tb_manifesto_elet_descarga.med_sequencia,'
      '    tb_manifesto_elet_descarga.med_ordem,'
      '    tb_manifesto_elet_descarga.med_cidade,'
      '    tb_manifesto_elet_descarga.med_cod_municipio,'
      '    tb_manifesto_elet_descarga.med_cidade_nome,'
      '    tb_manifesto_elet_descarga.med_uf'
      'from tb_manifesto_elet_descarga'
      'where '
      '   ('
      '      (tb_manifesto_elet_descarga.med_empresa = :med_empresa)'
      '   and '
      
        '      (tb_manifesto_elet_descarga.med_manifesto = :med_manifesto' +
        ')'
      '   and '
      
        '      (tb_manifesto_elet_descarga.med_sequencia = :med_sequencia' +
        ')'
      '   )'
      '')
    Left = 301
    Top = 206
    ParamData = <
      item
        Name = 'MED_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MED_MANIFESTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MED_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MANIFESTO_ELET_DESCARGAMED_EMPRESA: TIntegerField
      FieldName = 'MED_EMPRESA'
      Origin = 'MED_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MANIFESTO_ELET_DESCARGAMED_MANIFESTO: TIntegerField
      DisplayLabel = 'Manifesto'
      FieldName = 'MED_MANIFESTO'
      Origin = 'MED_MANIFESTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MANIFESTO_ELET_DESCARGAMED_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'MED_SEQUENCIA'
      Origin = 'MED_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MANIFESTO_ELET_DESCARGAMED_ORDEM: TIntegerField
      DisplayLabel = 'Ordem'
      FieldName = 'MED_ORDEM'
      Origin = 'MED_ORDEM'
    end
    object fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'MED_CIDADE'
      Origin = 'MED_CIDADE'
    end
    object fdqryTB_MANIFESTO_ELET_DESCARGAMED_COD_MUNICIPIO: TStringField
      DisplayLabel = 'C'#243'digo Municipio'
      FieldName = 'MED_COD_MUNICIPIO'
      Origin = 'MED_COD_MUNICIPIO'
      Size = 10
    end
    object fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE_NOME: TStringField
      DisplayLabel = 'Nome Municipio'
      FieldName = 'MED_CIDADE_NOME'
      Origin = 'MED_CIDADE_NOME'
      Size = 80
    end
    object fdqryTB_MANIFESTO_ELET_DESCARGAMED_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'MED_UF'
      Origin = 'MED_UF'
      Size = 2
    end
  end
  object dsTB_MANIFESTO_ELET_DESCARGA: TDataSource
    DataSet = fdqryTB_MANIFESTO_ELET_DESCARGA
    Left = 302
    Top = 252
  end
  object fdqryLISTA_MANIFESTO_TRANSPORTADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_transportador.met_empresa,'
      '    tb_manifesto_transportador.met_manifesto,'
      '    tb_manifesto_transportador.met_sequencia,'
      '    tb_manifesto_transportador.met_transportador,'
      '    tb_manifesto_transportador.met_nome_transp,'
      '    tb_manifesto_transportador.met_cpf'
      'from tb_manifesto_transportador'
      'where '
      '   ('
      '      (tb_manifesto_transportador.met_empresa = :met_empresa)'
      '   and '
      
        '      (tb_manifesto_transportador.met_manifesto = :met_manifesto' +
        ')'
      '   )')
    Left = 536
    Top = 206
    ParamData = <
      item
        Name = 'MET_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MET_MANIFESTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MANIFESTO_TRANSPORTADORMET_EMPRESA: TIntegerField
      FieldName = 'MET_EMPRESA'
      Origin = 'MET_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_TRANSPORTADORMET_MANIFESTO: TIntegerField
      DisplayLabel = 'Manifesto'
      FieldName = 'MET_MANIFESTO'
      Origin = 'MET_MANIFESTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_TRANSPORTADORMET_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'MET_SEQUENCIA'
      Origin = 'MET_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_TRANSPORTADORMET_TRANSPORTADOR: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MET_TRANSPORTADOR'
      Origin = 'MET_TRANSPORTADOR'
    end
    object fdqryLISTA_MANIFESTO_TRANSPORTADORMET_NOME_TRANSP: TStringField
      DisplayLabel = 'Nome '
      FieldName = 'MET_NOME_TRANSP'
      Origin = 'MET_NOME_TRANSP'
      Size = 60
    end
    object fdqryLISTA_MANIFESTO_TRANSPORTADORMET_CPF: TStringField
      DisplayLabel = 'CPF '
      FieldName = 'MET_CPF'
      Origin = 'MET_CPF'
      Size = 11
    end
  end
  object dsLISTA_MANIFESTO_TRANSPORTADOR: TDataSource
    DataSet = fdqryLISTA_MANIFESTO_TRANSPORTADOR
    Left = 536
    Top = 254
  end
  object fdqryLISTA_MANIFESTO_DESC_DOC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico_doc.med_empresa,'
      '    tb_manifesto_eletronico_doc.med_manifesto,'
      '    tb_manifesto_eletronico_doc.med_descarga,'
      '    tb_manifesto_eletronico_doc.med_sequencia,'
      '    tb_manifesto_eletronico_doc.med_tipo_doc,'
      '    tb_manifesto_eletronico_doc.med_numero,'
      '    tb_manifesto_eletronico_doc.med_chave_acesso,'
      '    tb_manifesto_eletronico_doc.med_valor,'
      '    tb_manifesto_eletronico_doc.med_peso_bruto'
      'from tb_manifesto_eletronico_doc'
      'where'
      '   ('
      '      (tb_manifesto_eletronico_doc.med_empresa = :med_empresa)'
      '    and'
      
        '      (tb_manifesto_eletronico_doc.med_manifesto = :med_manifest' +
        'o)'
      '    and'
      '      (tb_manifesto_eletronico_doc.med_descarga = :med_descarga)'
      '    )')
    Left = 287
    Top = 311
    ParamData = <
      item
        Name = 'MED_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MED_MANIFESTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MED_DESCARGA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MANIFESTO_DESC_DOCMED_EMPRESA: TIntegerField
      FieldName = 'MED_EMPRESA'
      Origin = 'MED_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_DESC_DOCMED_MANIFESTO: TIntegerField
      DisplayLabel = 'Manifesto'
      FieldName = 'MED_MANIFESTO'
      Origin = 'MED_MANIFESTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_DESC_DOCMED_DESCARGA: TIntegerField
      DisplayLabel = 'Descarga'
      FieldName = 'MED_DESCARGA'
      Origin = 'MED_DESCARGA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_DESC_DOCMED_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'MED_SEQUENCIA'
      Origin = 'MED_SEQUENCIA'
    end
    object fdqryLISTA_MANIFESTO_DESC_DOCMED_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'MED_NUMERO'
      Origin = 'MED_NUMERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_DESC_DOCMED_TIPO_DOC: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'MED_TIPO_DOC'
      Origin = 'MED_TIPO_DOC'
      Size = 10
    end
    object fdqryLISTA_MANIFESTO_DESC_DOCMED_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave de Acesso'
      FieldName = 'MED_CHAVE_ACESSO'
      Origin = 'MED_CHAVE_ACESSO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      EditMask = '#### #### #### #### #### #### #### #### #### #### ####;0'
      Size = 44
    end
    object fdqryLISTA_MANIFESTO_DESC_DOCMED_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'MED_PESO_BRUTO'
      Origin = 'MED_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_MANIFESTO_DESC_DOCMED_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'MED_VALOR'
      Origin = 'MED_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_MANIFESTO_DESC_DOC: TDataSource
    DataSet = fdqryLISTA_MANIFESTO_DESC_DOC
    Left = 287
    Top = 357
  end
  object fdqrySEL_NOTA_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_selecionado,'
      '    tb_nota_fiscal.nf_empresa,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_finalidade,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_subserie,'
      '    tb_nota_fiscal.nf_carga,'
      '    tb_nota_fiscal.nf_carga_ordem,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_dt_lancamento,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal.nf_pedido_venda,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_hora_saida,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_nota_fiscal.nf_fornecedor,'
      '    tb_nota_fiscal.nf_volume,'
      '    tb_nota_fiscal.nf_especie,'
      '    tb_nota_fiscal.nf_marca,'
      '    tb_nota_fiscal.nf_numeracao,'
      '    tb_nota_fiscal.nf_peso_liquido,'
      '    tb_nota_fiscal.nf_peso_bruto,'
      '    tb_nota_fiscal.nf_transportador,'
      '    tb_nota_fiscal.nf_placa,'
      '    tb_nota_fiscal.nf_rntrc,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_nota_fiscal.nf_forma_pagto,'
      '    tb_nota_fiscal.nf_dados_adicionais,'
      '    tb_nota_fiscal.nf_valor_bc_icms_frete,'
      '    tb_nota_fiscal.nf_valor_icms_frete,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_bc_ipi,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_valor_seguro,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_nota_fiscal_nfe.nfe_xml,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal.nf_status,'
      
        '    coalesce(tb_nota_fiscal.nf_cliente, tb_nota_fiscal.nf_fornec' +
        'edor) as dest_id,'
      
        '    coalesce(tb_cliente.cli_rsocial_nome, tb_fornecedor.for_rsoc' +
        'ial_nome) as dest_nome,'
      
        '    coalesce(tb_cliente.cli_fantasia_apelido, tb_fornecedor.for_' +
        'fantasia_apelido) as dest_fantasia,'
      
        '    coalesce(tb_cliente.cli_cnpj_cpf, tb_fornecedor.for_cnpj_cpf' +
        ') as dest_cnpj_cpf,'
      
        '    coalesce(tb_cliente.cli_ie_rg, tb_fornecedor.for_ie_rg) as d' +
        'est_ie_rg,'
      
        '    coalesce(tb_cliente.cli_endereco, tb_fornecedor.for_endereco' +
        ') as dest_endereco,'
      
        '    coalesce(tb_cliente.cli_complemento, tb_fornecedor.for_compl' +
        'emento) as dest_complemento,'
      
        '    coalesce(tb_cliente.cli_numero, tb_fornecedor.for_numero) as' +
        ' dest_numero,'
      
        '    coalesce(tb_cliente.cli_bairro, tb_fornecedor.for_bairro) as' +
        ' dest_bairro,'
      
        '    coalesce(tb_cliente.cli_cidade, tb_fornecedor.for_cidade) as' +
        ' dest_cidade,'
      
        '    coalesce(tb_cidade_cli.cid_nome, tb_cidade_for.cid_nome) as ' +
        'dest_cid_nome,'
      
        '    coalesce(tb_cidade_cli.cid_codigo_municipio, tb_cidade_for.c' +
        'id_codigo_municipio) as dest_cid_cod_municipio,'
      
        '    coalesce(tb_estado_cli.est_sigla, tb_estado_for.est_sigla) a' +
        's dest_est_sigla,'
      
        '    coalesce(tb_cliente.cli_cep, tb_fornecedor.for_cep) as dest_' +
        'cep,'
      
        '    coalesce(tb_cliente.cli_telefone, tb_fornecedor.for_telefone' +
        ') as dest_telefone,'
      
        '    coalesce(tb_cliente.cli_email, tb_fornecedor.for_email) as d' +
        'est_email,'
      '    tb_natureza_operacao.nop_descricao_nf,'
      '    tb_natureza_operacao.nop_cfop,'
      '    tb_natureza_operacao.nop_gera_financeiro,'
      '    tb_empresa.emp_fantasia,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_cnpj,'
      '    tb_empresa.emp_ie,'
      '    tb_empresa.emp_endereco,'
      '    tb_empresa.emp_complemento,'
      '    tb_empresa.emp_numero,'
      '    tb_empresa.emp_bairro,'
      '    tb_empresa.emp_cidade,'
      '    tb_cidade.cid_nome,'
      '    tb_cidade.cid_codigo_municipio,'
      '    tb_estado.est_sigla,'
      '    tb_empresa.emp_cep,'
      '    tb_empresa.emp_telefone,'
      '    tb_empresa.emp_email'
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_ci' +
        'dade = tb_cidade_cli.cid_id)'
      
        '   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid' +
        '_estado = tb_estado_cli.est_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   inner join tb_empresa on (tb_nota_fiscal.nf_empresa = tb_empr' +
        'esa.emp_id)'
      
        '   inner join tb_cidade on (tb_empresa.emp_cidade = tb_cidade.ci' +
        'd_id)'
      
        '   inner join tb_estado on (tb_cidade.cid_estado = tb_estado.est' +
        '_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_status in ('#39'T'#39', '#39'E'#39'))'
      '   and '
      '      ('
      '         (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39')'
      '      or '
      '         (tb_natureza_operacao.nop_emitir_receber is null )'
      '      )'
      '   and'
      '    not(coalesce(tb_nota_fiscal_nfe.nfe_chave_acesso, '#39#39') = '#39#39')'
      '   and'
      '    (tb_nota_fiscal_nfe.nfe_chave_acesso not in'
      '      (select '
      '            tb_manifesto_eletronico_doc.med_chave_acesso'
      '        from tb_manifesto_eletronico_doc'
      '        where '
      '        '
      
        '              (tb_manifesto_eletronico_doc.med_empresa = tb_nota' +
        '_fiscal.nf_empresa)'
      '           and '
      
        '              (tb_manifesto_eletronico_doc.med_manifesto = :med_' +
        'manifesto)'
      '       )'
      '    )'
      '   )'
      
        'order by tb_nota_fiscal.nf_carga desc, tb_nota_fiscal.nf_carga_o' +
        'rdem')
    Left = 535
    Top = 328
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MED_MANIFESTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqrySEL_NOTA_FISCALNF_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_NOTA_FISCALNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_NOTA_FISCALNF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_NOTA_FISCALNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqrySEL_NOTA_FISCALNF_ENTRADA_SAIDA: TStringField
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqrySEL_NOTA_FISCALNF_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqrySEL_NOTA_FISCALNF_SUBSERIE: TStringField
      DisplayLabel = 'Sub S'#233'rie'
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqrySEL_NOTA_FISCALNF_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqrySEL_NOTA_FISCALNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqrySEL_NOTA_FISCALNF_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat. Opera'#231#227'o'
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqrySEL_NOTA_FISCALNF_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido Venda'
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqrySEL_NOTA_FISCALNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqrySEL_NOTA_FISCALNF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqrySEL_NOTA_FISCALNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqrySEL_NOTA_FISCALNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqrySEL_NOTA_FISCALNF_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqrySEL_NOTA_FISCALNF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqrySEL_NOTA_FISCALNF_MARCA: TStringField
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqrySEL_NOTA_FISCALNF_NUMERACAO: TStringField
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqrySEL_NOTA_FISCALNF_PESO_LIQUIDO: TBCDField
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqrySEL_NOTA_FISCALNF_PESO_BRUTO: TBCDField
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqrySEL_NOTA_FISCALNF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqrySEL_NOTA_FISCALNF_PLACA: TStringField
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqrySEL_NOTA_FISCALNF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqrySEL_NOTA_FISCALNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqrySEL_NOTA_FISCALNF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_BC_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqrySEL_NOTA_FISCALNOP_DESCRICAO_NF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_NOTA_FISCALNOP_CFOP: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CFOP'
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqrySEL_NOTA_FISCALNOP_GERA_FINANCEIRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqrySEL_NOTA_FISCALEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'nome Fantasia Emitente'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_NOTA_FISCALEMP_RAZAO_SOCIAL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social Emitente'
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_NOTA_FISCALEMP_CNPJ: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CNPJ Emitente'
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqrySEL_NOTA_FISCALEMP_IE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqrySEL_NOTA_FISCALEMP_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_ENDERECO'
      Origin = 'EMP_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_NOTA_FISCALEMP_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_COMPLEMENTO'
      Origin = 'EMP_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALEMP_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_NUMERO'
      Origin = 'EMP_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySEL_NOTA_FISCALEMP_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_BAIRRO'
      Origin = 'EMP_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqrySEL_NOTA_FISCALEMP_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade '
      FieldName = 'EMP_CIDADE'
      Origin = 'EMP_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade Carregamento'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_NOTA_FISCALEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF Car.'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALEMP_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_CEP'
      Origin = 'EMP_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySEL_NOTA_FISCALEMP_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_TELEFONE'
      Origin = 'EMP_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALEMP_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_EMAIL'
      Origin = 'EMP_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqrySEL_NOTA_FISCALDEST_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'DEST_NOME'
      Origin = 'DEST_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_NOTA_FISCALDEST_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_FANTASIA'
      Origin = 'DEST_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_NOTA_FISCALDEST_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqrySEL_NOTA_FISCALDEST_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_IE_RG'
      Origin = 'DEST_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqrySEL_NOTA_FISCALDEST_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_ENDERECO'
      Origin = 'DEST_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_NOTA_FISCALDEST_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_COMPLEMENTO'
      Origin = 'DEST_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALDEST_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_NUMERO'
      Origin = 'DEST_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySEL_NOTA_FISCALDEST_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_BAIRRO'
      Origin = 'DEST_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqrySEL_NOTA_FISCALDEST_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade '
      FieldName = 'DEST_CIDADE'
      Origin = 'DEST_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALDEST_CID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade Descarregamento'
      FieldName = 'DEST_CID_NOME'
      Origin = 'DEST_CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_NOTA_FISCALDEST_CID_COD_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CID_COD_MUNICIPIO'
      Origin = 'DEST_CID_COD_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySEL_NOTA_FISCALDEST_EST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'DEST_EST_SIGLA'
      Origin = 'DEST_EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALDEST_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CEP'
      Origin = 'DEST_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySEL_NOTA_FISCALDEST_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_TELEFONE'
      Origin = 'DEST_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALDEST_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_EMAIL'
      Origin = 'DEST_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqrySEL_NOTA_FISCALCID_CODIGO_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySEL_NOTA_FISCALDEST_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Destinat'#225'rio'
      FieldName = 'DEST_ID'
      Origin = 'DEST_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALNF_RNTRC: TStringField
      FieldName = 'NF_RNTRC'
      Origin = 'NF_RNTRC'
    end
    object fdqrySEL_NOTA_FISCALNFE_XML: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALNFE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqrySEL_NOTA_FISCALNF_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqrySEL_NOTA_FISCALNF_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem'
      FieldName = 'NF_CARGA_ORDEM'
      Origin = 'NF_CARGA_ORDEM'
    end
  end
  object dsSEL_NOTA_FISCAL: TDataSource
    DataSet = fdqrySEL_NOTA_FISCAL
    Left = 536
    Top = 377
  end
  object fdqrySEL_CONHECIMENTO_TRANSP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp.cte_empresa,'
      '    tb_conhecimento_transp.cte_id,'
      '    tb_conhecimento_transp.cte_status,'
      '    tb_conhecimento_transp.cte_modelo,'
      '    tb_conhecimento_transp.cte_serie,'
      '    tb_conhecimento_transp.cte_numero,'
      '    tb_conhecimento_transp.cte_natureza_operacao,'
      '    tb_conhecimento_transp.cte_desc_nat_op,'
      '    tb_conhecimento_transp.cte_cfop,'
      '    tb_conhecimento_transp.cte_dt_emissao,'
      '    tb_conhecimento_transp.cte_dt_lancamento,'
      '    tb_conhecimento_transp.cte_tipo,'
      '    tb_conhecimento_transp.cte_modalidade,'
      '    tb_conhecimento_transp.cte_remetente,'
      '    tb_conhecimento_transp.cte_destinatario,'
      '    tb_conhecimento_transp.cte_expedidor,'
      '    tb_conhecimento_transp.cte_recebedor,'
      '    tb_conhecimento_transp.cte_ind_tomador,'
      '    tb_conhecimento_transp.cte_tomardor,'
      '    tb_conhecimento_transp.cte_ind_lotacao,'
      '    tb_conhecimento_transp.cte_tipo_serv,'
      '    tb_conhecimento_transp.cte_cidade_emit,'
      '    tb_conhecimento_transp.cte_cod_mun_emit,'
      '    tb_conhecimento_transp.cte_desc_cidade_emit,'
      '    tb_conhecimento_transp.cte_uf_emit,'
      '    tb_conhecimento_transp.cte_cidade_orig,'
      '    tb_conhecimento_transp.cte_cod_mun_orig,'
      '    tb_conhecimento_transp.cte_desc_cidade_orig,'
      '    tb_conhecimento_transp.cte_uf_orig,'
      '    tb_conhecimento_transp.cte_cidade_dest,'
      '    tb_conhecimento_transp.cte_cod_mun_dest,'
      '    tb_conhecimento_transp.cte_desc_cidade_dest,'
      '    tb_conhecimento_transp.cte_uf_dest,'
      '    tb_conhecimento_transp.cte_retira,'
      '    tb_conhecimento_transp.cte_emitir_receber,'
      '    tb_conhecimento_transp.cte_veiculo,'
      '    tb_conhecimento_transp.cte_rntrc,'
      '    tb_conhecimento_transp.cte_observacao,'
      '    tb_conhecimento_transp.cte_valor_carga,'
      '    tb_conhecimento_transp.cte_valor_total,'
      '    tb_conhecimento_transp.cte_valor_receber,'
      '    tb_conhecimento_transp.cte_icms_cst,'
      '    tb_conhecimento_transp.cte_icms_bc,'
      '    tb_conhecimento_transp.cte_icms_aliq,'
      '    tb_conhecimento_transp.cte_icms_valor,'
      '    tb_conhecimento_transp.cte_icms_red_aliq,'
      '    tb_conhecimento_transp.cte_icms_cred_aliq,'
      '    tb_conhecimento_transp.cte_icms_cred_valor,'
      '    tb_conhecimento_transp.cte_icms_bc_dest,'
      '    tb_conhecimento_transp.cte_icms_aliq_dest,'
      '    tb_conhecimento_transp.cte_icms_aliq_inter,'
      '    tb_conhecimento_transp.cte_icms_partilha,'
      '    tb_conhecimento_transp.cte_icms_valor_dest,'
      '    tb_conhecimento_transp.cte_icms_valor_origem,'
      '    tb_conhecimento_transp.cte_icms_valor_difal,'
      '    tb_conhecimento_transp.cte_fcp_aliq,'
      '    tb_conhecimento_transp.cte_fcp_valor,'
      '    tb_conhecimento_transp.cte_prod_pred,'
      '    tb_conhecimento_transp.cte_out_cat,'
      '    tb_conhecimento_transp_cte.cte_xml,'
      '    tb_conhecimento_transp_cte.cte_chave_acesso,'
      '    tb_conhecimento_transp_cte.cte_cod_retorno,'
      '    tb_conhecimento_transp_cte.cte_msg_retorno,'
      '    tb_conhecimento_transp_cte.cte_forma_emissao,'
      '    tb_conhecimento_transp.cte_selecionado,'
      '    tb_conhecimento_transp.cte_carga,'
      '    tb_conhecimento_transp.cte_carga_ordem,'
      '    tb_cliente.cli_rsocial_nome,'
      '    remetente.ctp_nome as rem_nome,'
      '    destinatario.ctp_nome as dest_nome'
      'from tb_conhecimento_transp'
      
        '   left outer join tb_conhecimento_transp_cte on (tb_conheciment' +
        'o_transp.cte_empresa = tb_conhecimento_transp_cte.cte_empresa) a' +
        'nd (tb_conhecimento_transp.cte_id = tb_conhecimento_transp_cte.c' +
        'te_conhec_transp)'
      
        '   left outer join tb_cliente on (tb_conhecimento_transp.cte_emp' +
        'resa = tb_cliente.cli_empresa) and (tb_conhecimento_transp.cte_t' +
        'omardor = tb_cliente.cli_id)'
      
        '   left outer join tb_conhecimento_transp_pessoas remetente on (' +
        'tb_conhecimento_transp.cte_remetente = remetente.ctp_id)'
      
        '   left outer join tb_conhecimento_transp_pessoas destinatario o' +
        'n (tb_conhecimento_transp.cte_destinatario = destinatario.ctp_id' +
        ')'
      'where '
      '   ('
      '      (tb_conhecimento_transp.cte_empresa = :cte_empresa)'
      '    and'
      '      (tb_conhecimento_transp.cte_status = '#39'T'#39')'
      'and'
      
        '    not(coalesce(tb_conhecimento_transp_cte.cte_chave_acesso, '#39#39 +
        ') = '#39#39')'
      '   and'
      '    (tb_conhecimento_transp_cte.cte_chave_acesso not in'
      '      (select '
      '            tb_manifesto_eletronico_doc.med_chave_acesso'
      '        from tb_manifesto_eletronico_doc'
      '        where '
      '        '
      
        '              (tb_manifesto_eletronico_doc.med_empresa = tb_conh' +
        'ecimento_transp.cte_empresa)'
      '           and '
      
        '              (tb_manifesto_eletronico_doc.med_manifesto = :med_' +
        'manifesto)'
      '       )'
      '    )'
      '   )'
      
        'order by tb_conhecimento_transp.cte_carga desc, tb_conhecimento_' +
        'transp.cte_carga_ordem')
    Left = 701
    Top = 328
    ParamData = <
      item
        Name = 'CTE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MED_MANIFESTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_EMPRESA: TIntegerField
      FieldName = 'CTE_EMPRESA'
      Origin = 'CTE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTE_ID'
      Origin = 'CTE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTE_STATUS'
      Origin = 'CTE_STATUS'
      Size = 1
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'CTE_MODELO'
      Origin = 'CTE_MODELO'
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'CTE_SERIE'
      Origin = 'CTE_SERIE'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CTE_NUMERO'
      Origin = 'CTE_NUMERO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CTE_DT_EMISSAO'
      Origin = 'CTE_DT_EMISSAO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'CTE_DT_LANCAMENTO'
      Origin = 'CTE_DT_LANCAMENTO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_TIPO: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'CTE_TIPO'
      Origin = 'CTE_TIPO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_MODALIDADE: TIntegerField
      DisplayLabel = 'Modalidade'
      FieldName = 'CTE_MODALIDADE'
      Origin = 'CTE_MODALIDADE'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_REMETENTE: TIntegerField
      DisplayLabel = 'Remetente'
      FieldName = 'CTE_REMETENTE'
      Origin = 'CTE_REMETENTE'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DESTINATARIO: TIntegerField
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'CTE_DESTINATARIO'
      Origin = 'CTE_DESTINATARIO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_IND_TOMADOR: TIntegerField
      DisplayLabel = 'Ind. Tomador'
      FieldName = 'CTE_IND_TOMADOR'
      Origin = 'CTE_IND_TOMADOR'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_TOMARDOR: TIntegerField
      DisplayLabel = 'Tomador'
      FieldName = 'CTE_TOMARDOR'
      Origin = 'CTE_TOMARDOR'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_IND_LOTACAO: TIntegerField
      DisplayLabel = 'Ind. Lota'#231#227'o'
      FieldName = 'CTE_IND_LOTACAO'
      Origin = 'CTE_IND_LOTACAO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_TIPO_SERV: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'CTE_TIPO_SERV'
      Origin = 'CTE_TIPO_SERV'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CIDADE_EMIT: TIntegerField
      DisplayLabel = 'Cidade Emitente'
      FieldName = 'CTE_CIDADE_EMIT'
      Origin = 'CTE_CIDADE_EMIT'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_COD_MUN_EMIT: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Emitente'
      FieldName = 'CTE_COD_MUN_EMIT'
      Origin = 'CTE_COD_MUN_EMIT'
      Size = 10
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_EMIT: TStringField
      DisplayLabel = 'Nome Cidade Emitente'
      FieldName = 'CTE_DESC_CIDADE_EMIT'
      Origin = 'CTE_DESC_CIDADE_EMIT'
      Size = 60
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_UF_EMIT: TStringField
      DisplayLabel = 'UF Emitente'
      FieldName = 'CTE_UF_EMIT'
      Origin = 'CTE_UF_EMIT'
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CIDADE_ORIG: TIntegerField
      DisplayLabel = 'Cidade Inicio '
      FieldName = 'CTE_CIDADE_ORIG'
      Origin = 'CTE_CIDADE_ORIG'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_COD_MUN_ORIG: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Inicio'
      FieldName = 'CTE_COD_MUN_ORIG'
      Origin = 'CTE_COD_MUN_ORIG'
      Size = 10
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_ORIG: TStringField
      DisplayLabel = 'Nome Cidade Inicio '
      FieldName = 'CTE_DESC_CIDADE_ORIG'
      Origin = 'CTE_DESC_CIDADE_ORIG'
      Size = 60
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_UF_ORIG: TStringField
      DisplayLabel = 'UF Inicio '
      FieldName = 'CTE_UF_ORIG'
      Origin = 'CTE_UF_ORIG'
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CIDADE_DEST: TIntegerField
      DisplayLabel = 'Cidade Destino'
      FieldName = 'CTE_CIDADE_DEST'
      Origin = 'CTE_CIDADE_DEST'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_COD_MUN_DEST: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Destino'
      FieldName = 'CTE_COD_MUN_DEST'
      Origin = 'CTE_COD_MUN_DEST'
      Size = 10
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_DEST: TStringField
      DisplayLabel = 'Nome Cidade Destino'
      FieldName = 'CTE_DESC_CIDADE_DEST'
      Origin = 'CTE_DESC_CIDADE_DEST'
      Size = 60
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_UF_DEST: TStringField
      DisplayLabel = 'UF Destino'
      FieldName = 'CTE_UF_DEST'
      Origin = 'CTE_UF_DEST'
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_RETIRA: TIntegerField
      DisplayLabel = 'Retira'
      FieldName = 'CTE_RETIRA'
      Origin = 'CTE_RETIRA'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza de Opera'#231#227'o'
      FieldName = 'CTE_NATUREZA_OPERACAO'
      Origin = 'CTE_NATUREZA_OPERACAO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'CTE_CFOP'
      Origin = 'CTE_CFOP'
      Size = 4
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DESC_NAT_OP: TStringField
      DisplayLabel = 'Descric'#227'o Natureza Opera'#231#227'o'
      FieldName = 'CTE_DESC_NAT_OP'
      Origin = 'CTE_DESC_NAT_OP'
      Size = 100
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_EXPEDIDOR: TIntegerField
      DisplayLabel = 'Expedidor'
      FieldName = 'CTE_EXPEDIDOR'
      Origin = 'CTE_EXPEDIDOR'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_RECEBEDOR: TIntegerField
      DisplayLabel = 'Recebedor'
      FieldName = 'CTE_RECEBEDOR'
      Origin = 'CTE_RECEBEDOR'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_EMITIR_RECEBER: TStringField
      DisplayLabel = 'Emitir / Receber'
      FieldName = 'CTE_EMITIR_RECEBER'
      Origin = 'CTE_EMITIR_RECEBER'
      Size = 1
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_VEICULO: TIntegerField
      DisplayLabel = 'Ve'#237'culo'
      FieldName = 'CTE_VEICULO'
      Origin = 'CTE_VEICULO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_RNTRC: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'CTE_RNTRC'
      Origin = 'CTE_RNTRC'
      Size = 8
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CTE_OBSERVACAO'
      Origin = 'CTE_OBSERVACAO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_VALOR_CARGA: TBCDField
      DisplayLabel = 'Valor Carga'
      FieldName = 'CTE_VALOR_CARGA'
      Origin = 'CTE_VALOR_CARGA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'CTE_VALOR_TOTAL'
      Origin = 'CTE_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_VALOR_RECEBER: TBCDField
      DisplayLabel = 'Valor Receber'
      FieldName = 'CTE_VALOR_RECEBER'
      Origin = 'CTE_VALOR_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_CST: TStringField
      DisplayLabel = 'ICMS CST'
      FieldName = 'CTE_ICMS_CST'
      Origin = 'CTE_ICMS_CST'
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_BC: TBCDField
      DisplayLabel = 'BC ICMS'
      FieldName = 'CTE_ICMS_BC'
      Origin = 'CTE_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'CTE_ICMS_ALIQ'
      Origin = 'CTE_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'CTE_ICMS_VALOR'
      Origin = 'CTE_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_RED_ALIQ: TBCDField
      DisplayLabel = 'Red. ICMS'
      FieldName = 'CTE_ICMS_RED_ALIQ'
      Origin = 'CTE_ICMS_RED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'd. ICMS'
      FieldName = 'CTE_ICMS_CRED_ALIQ'
      Origin = 'CTE_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cr'#233'd. ICMS'
      FieldName = 'CTE_ICMS_CRED_VALOR'
      Origin = 'CTE_ICMS_CRED_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_BC_DEST: TBCDField
      DisplayLabel = 'BC UF Dest.'
      FieldName = 'CTE_ICMS_BC_DEST'
      Origin = 'CTE_ICMS_BC_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ_DEST: TBCDField
      DisplayLabel = 'Aliq. UF Dest.'
      FieldName = 'CTE_ICMS_ALIQ_DEST'
      Origin = 'CTE_ICMS_ALIQ_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. InterEstadual'
      FieldName = 'CTE_ICMS_ALIQ_INTER'
      Origin = 'CTE_ICMS_ALIQ_INTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Part. ICMS'
      FieldName = 'CTE_ICMS_PARTILHA'
      Origin = 'CTE_ICMS_PARTILHA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest'
      FieldName = 'CTE_ICMS_VALOR_DEST'
      Origin = 'CTE_ICMS_VALOR_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'CTE_ICMS_VALOR_ORIGEM'
      Origin = 'CTE_ICMS_VALOR_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'CTE_ICMS_VALOR_DIFAL'
      Origin = 'CTE_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_FCP_ALIQ: TBCDField
      DisplayLabel = 'Aliq. FCP'
      FieldName = 'CTE_FCP_ALIQ'
      Origin = 'CTE_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'CTE_FCP_VALOR'
      Origin = 'CTE_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_PROD_PRED: TStringField
      DisplayLabel = 'Produto Predominante'
      FieldName = 'CTE_PROD_PRED'
      Origin = 'CTE_PROD_PRED'
      Size = 60
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_OUT_CAT: TStringField
      DisplayLabel = 'Outras Caracter'#237'sticas'
      FieldName = 'CTE_OUT_CAT'
      Origin = 'CTE_OUT_CAT'
      Size = 30
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Chave de Acesso'
      FieldName = 'CTE_CHAVE_ACESSO'
      Origin = 'CTE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_COD_RETORNO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cod. Retorno'
      FieldName = 'CTE_COD_RETORNO'
      Origin = 'CTE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Msg. Retorno'
      FieldName = 'CTE_MSG_RETORNO'
      Origin = 'CTE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_FORMA_EMISSAO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Emiss'#227'o'
      FieldName = 'CTE_FORMA_EMISSAO'
      Origin = 'CTE_FORMA_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Tomador Servi'#231'o'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_CONHECIMENTO_TRANSPREM_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Remetente'
      FieldName = 'REM_NOME'
      Origin = 'CTP_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqrySEL_CONHECIMENTO_TRANSPDEST_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Destinat'#225'rio'
      FieldName = 'DEST_NOME'
      Origin = 'CTP_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'CTE_SELECIONADO'
      Origin = 'CTE_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_XML: TBlobField
      AutoGenerateValue = arDefault
      DisplayLabel = 'XML'
      FieldName = 'CTE_XML'
      Origin = 'CTE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'CTE_CARGA'
      Origin = 'CTE_CARGA'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem Carga'
      FieldName = 'CTE_CARGA_ORDEM'
      Origin = 'CTE_CARGA_ORDEM'
    end
  end
  object dsSEL_CONHECIMENTO_TRANSP: TDataSource
    DataSet = fdqrySEL_CONHECIMENTO_TRANSP
    Left = 701
    Top = 376
  end
  object fdqryLISTA_MANIFESTO_ELET_AVERB: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico_averb.mav_empresa,'
      '    tb_manifesto_eletronico_averb.mav_manifesto,'
      '    tb_manifesto_eletronico_averb.mav_sequencial,'
      '    tb_manifesto_eletronico_averb.mav_averbacao'
      'from tb_manifesto_eletronico_averb'
      'where '
      '   ('
      '      (tb_manifesto_eletronico_averb.mav_empresa = :mav_empresa)'
      '   and '
      
        '      (tb_manifesto_eletronico_averb.mav_manifesto = :mav_manife' +
        'sto)'
      '   )'
      'order by tb_manifesto_eletronico_averb.mav_sequencial desc')
    Left = 944
    Top = 232
    ParamData = <
      item
        Name = 'MAV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MAV_MANIFESTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MANIFESTO_ELET_AVERBMAV_EMPRESA: TIntegerField
      FieldName = 'MAV_EMPRESA'
      Origin = 'MAV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_ELET_AVERBMAV_MANIFESTO: TIntegerField
      FieldName = 'MAV_MANIFESTO'
      Origin = 'MAV_MANIFESTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_ELET_AVERBMAV_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'MAV_SEQUENCIAL'
      Origin = 'MAV_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_ELET_AVERBMAV_AVERBACAO: TStringField
      DisplayLabel = 'Averba'#231#227'o'
      FieldName = 'MAV_AVERBACAO'
      Origin = 'MAV_AVERBACAO'
      Size = 40
    end
  end
  object dsLISTA_MANIFESTO_ELET_AVERB: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MANIFESTO_ELET_AVERB
    Left = 944
    Top = 288
  end
  object fdqryLISTA_MANIFESTO_ELET_CONTRATANTES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifesto
    SQL.Strings = (
      'select '
      '    tb_manifesto_elet_contratantes.mac_empresa,'
      '    tb_manifesto_elet_contratantes.mac_manifesto,'
      '    tb_manifesto_elet_contratantes.mac_sequencia,'
      '    tb_manifesto_elet_contratantes.mac_cliente,'
      '    tb_manifesto_elet_contratantes.mac_cpf_cnpj,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_manifesto_elet_contratantes'
      
        '   left outer join tb_cliente on (tb_manifesto_elet_contratantes' +
        '.mac_empresa = tb_cliente.cli_empresa) and (tb_manifesto_elet_co' +
        'ntratantes.mac_cliente = tb_cliente.cli_id)'
      'where '
      '   ('
      
        '      (tb_manifesto_elet_contratantes.mac_empresa = :mac_empresa' +
        ')'
      '   and '
      
        '      (tb_manifesto_elet_contratantes.mac_manifesto = :mac_manif' +
        'esto)'
      '   )'
      'order by tb_manifesto_elet_contratantes.mac_sequencia desc')
    Left = 944
    Top = 360
    ParamData = <
      item
        Name = 'MAC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MAC_MANIFESTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MANIFESTO_ELET_CONTRATANTESMAC_EMPRESA: TIntegerField
      FieldName = 'MAC_EMPRESA'
      Origin = 'MAC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_ELET_CONTRATANTESMAC_MANIFESTO: TIntegerField
      DisplayLabel = 'Manifesto'
      FieldName = 'MAC_MANIFESTO'
      Origin = 'MAC_MANIFESTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_ELET_CONTRATANTESMAC_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'MAC_SEQUENCIA'
      Origin = 'MAC_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_ELET_CONTRATANTESMAC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'MAC_CLIENTE'
      Origin = 'MAC_CLIENTE'
    end
    object fdqryLISTA_MANIFESTO_ELET_CONTRATANTESMAC_CPF_CNPJ: TStringField
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'MAC_CPF_CNPJ'
      Origin = 'MAC_CPF_CNPJ'
      Size = 14
    end
    object fdqryLISTA_MANIFESTO_ELET_CONTRATANTESCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_MANIFESTO_ELET_CONTRATANTES: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MANIFESTO_ELET_CONTRATANTES
    Left = 944
    Top = 408
  end
  object frxReport1: TfrxReport
    Tag = 1
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 40401.475989294000000000
    ReportOptions.LastChange = 42172.425985844900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  case <Identificacao."modal"> of'
      '    1:'
      '    begin'
      '      MasterData1.Child := ChildRodo;'
      
        '      ChildRodo.Visible := True;                                ' +
        '                '
      '    end;                      '
      '    2: '
      '    begin'
      '      MasterData1.Child := ChildAereo;'
      
        '      ChildAereo.Visible := True;                               ' +
        '     '
      '    end;                      '
      '  end;'
      '  if Trim(<Parametros."Imagem">) <> '#39#39' then'
      
        '    imgLogomarca.Picture.LoadFromFile(<Parametros."Imagem">);   ' +
        '   '
      'end;'
      ''
      'procedure Overlay1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  Overlay1.Visible := (<Identificacao."tpAmb"> = 2) or (<Identif' +
        'icacao."tpEmis"> = 2);  '
      '  if Overlay1.Visible then'
      '  begin'
      
        '    Overlay1.Height        := Engine.PageHeight;                ' +
        '                                        '
      '    memWatermark.Height    := Engine.PageHeight;'
      '    memWatermark.Font.Size := 58;'
      
        '                                                                ' +
        '   '
      '  end;  '
      'end;'
      ''
      'procedure memWatermarkOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  memWatermark.Visible := (<Identificacao."tpAmb"> = 2);  '
      'end;'
      ''
      'procedure mPrevisaoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '   mPrevisao.Visible := <PREVISAO>;                             ' +
        '    '
      'end;'
      ''
      'procedure mCanceladoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  mCancelado.Visible := <CANCELADO>;                    '
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 736
    Top = 248
    Datasets = <
      item
        DataSetName = 'Documentos'
      end
      item
        DataSetName = 'Emitente'
      end
      item
        DataSetName = 'Identificacao'
      end
      item
        DataSetName = 'ModalAereo'
      end
      item
        DataSetName = 'ModalAqua'
      end
      item
        DataSetName = 'ModalFerrov'
      end
      item
        DataSetName = 'ModalFerrovVagoes'
      end
      item
        DataSetName = 'ModalRodo'
      end
      item
        DataSetName = 'Parametros'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'PREVISAO'
        Value = 'False;'
      end
      item
        Name = 'CANCELADO'
        Value = 'False'
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      VGuides.Strings = (
        '699,21305')
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 209.763781970000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSetName = 'Identificacao'
        RowCount = 0
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 633.977054090000000000
          Width = 411.968525910000000000
          Height = 26.456710000000000000
          Curve = 1
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Shape = skRoundRectangle
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Left = 633.977054090000000000
          Top = 30.236240000000000000
          Width = 411.968525910000000000
          Height = 173.858301890000000000
          Curve = 1
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Shape = skRoundRectangle
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 779.488837040000000000
          Top = 30.236240000000000000
          Width = 120.944960000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'CONTROLE DO FISCO')
          ParentFont = False
        end
        object BarCode1: TfrxBarCodeView
          AllowVectorExport = True
          Left = 701.461317044999900000
          Top = 45.354360000000000000
          Width = 277.000000000000000000
          Height = 75.590551180000000000
          BarType = bcCode128C
          Expression = '<Identificacao."Id">'
          Frame.Typ = []
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '35131086682093000105580010000000011000000019'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ColorBar = clBlack
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 633.976810000000000000
          Top = 130.283550000000000000
          Width = 411.968770000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            'CHAVE DE ACESSO')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 633.976810000000000000
          Top = 163.740260000000000000
          Width = 411.968770000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            'PROTOCOLO DE AUTORIZA'#199#195'O DE USO')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 633.976810000000000000
          Top = 143.622140000000000000
          Width = 411.968770000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Chave"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 633.976810000000000000
          Top = 175.637910000000000000
          Width = 411.968770000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Protocolo"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 637.977054090000000000
          Width = 90.708720000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -20
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'DAMDFE')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 732.244590000000000000
          Width = 313.700990000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Documento Auxiliar de Manifesto Eletr'#244'nico de Documentos Fiscais')
          ParentFont = False
          VAlign = vaCenter
        end
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Width = 630.197524090000000000
          Height = 162.519790000000000000
          Curve = 1
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Shape = skRoundRectangle
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Top = 166.299241890000000000
          Width = 630.197524090000000000
          Height = 37.795300000000000000
          Curve = 1
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Shape = skRoundRectangle
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 1.779530000000000000
          Width = 619.842920000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Emitente."xNome"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object imgLogomarca: TfrxPictureView
          AllowVectorExport = True
          Left = 4.559060000000000000
          Top = 47.574830000000000000
          Width = 204.094620000000000000
          Height = 105.826840000000000000
          Frame.Typ = []
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 215.433210000000000000
          Top = 49.133890000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CNPJ: [Emitente."CNPJ"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 368.378170000000000000
          Top = 49.133890000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'IE: [Emitente."IE"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 498.323130000000000000
          Top = 49.133890000000000000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[IIF(<ModalRodo."RNTRC"> <> '#39#39','#39'RNTRC:'#39' + <ModalRodo."RNTRC">,'#39#39 +
              ')]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 215.433210000000000000
          Top = 65.252010000000000000
          Width = 408.189240000000000000
          Height = 86.929190000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[Emitente."xLgr"] [IIF(<Emitente."Nro"> <> '#39#39', '#39', Nro '#39','#39#39')][Emi' +
              'tente."Nro"]   [Emitente."xCpl"]'
            '[Emitente."xBairro"]'
            '[Emitente."xMun"] - [Emitente."UF"]'
            '[Emitente."CEP"]'
            '[Emitente."site"]'
            '[Emitente."email"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Top = 166.299241890000000000
          Width = 71.811070000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'MODELO')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 71.811023620000000000
          Top = 166.299320000000000000
          Width = 60.472480000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'S'#201'RIE')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 132.283550000000000000
          Top = 166.299320000000000000
          Width = 113.385900000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'N'#218'MERO')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 245.669450000000000000
          Top = 166.299320000000000000
          Width = 79.370130000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'FL')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 325.039580000000000000
          Top = 166.299320000000000000
          Width = 113.385900000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'DATA E HORA DA EMISS'#195'O')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 442.205010000000000000
          Top = 166.299320000000000000
          Width = 83.149660000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'UF CARREG.')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Top = 177.637831890000000000
          Width = 71.811070000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Modelo"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 71.811023620000000000
          Top = 177.637910000000000000
          Width = 60.472480000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."serie"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 132.283550000000000000
          Top = 177.637910000000000000
          Width = 113.385900000000000000
          Height = 26.456710000000000000
          DisplayFormat.FormatStr = '000000000'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."nMDF"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 245.669450000000000000
          Top = 177.637910000000000000
          Width = 79.370130000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Page#]/[TotalPages#]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 325.039580000000000000
          Top = 177.637910000000000000
          Width = 79.370130000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."dhEmi"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 442.205010000000000000
          Top = 177.637910000000000000
          Width = 64.252010000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."UFIni"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo135: TfrxMemoView
          AllowVectorExport = True
          Left = 529.134200000000000000
          Top = 166.299320000000000000
          Width = 105.826840000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'UF DESCARREG.')
          ParentFont = False
        end
        object Memo136: TfrxMemoView
          AllowVectorExport = True
          Left = 529.134200000000000000
          Top = 177.637910000000000000
          Width = 105.826840000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."UFFim"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ChildRodo: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897615830000000000
        Top = 253.228510000000000000
        Visible = False
        Width = 1046.929810000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object SBModalRodoviario: TfrxSubreport
          AllowVectorExport = True
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Page = frxReport1.Page3
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 120.944960000000000000
        Top = 393.071120000000000000
        Width = 1046.929810000000000000
        object Shape6: TfrxShapeView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 120.944960000000000000
          Curve = 1
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Shape = skRoundRectangle
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Top = 5.220470000000000000
          Width = 1046.929810000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'OBSERVA'#199#195'O')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Top = 22.677180000000000000
          Width = 1046.929810000000000000
          Height = 105.826840000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            '[Identificacao."OBS"]')
          ParentFont = False
        end
        object mPrevisao: TfrxMemoView
          AllowVectorExport = True
          Left = 124.724490000000000000
          Top = 29.015770000000000000
          Width = 797.480830000000000000
          Height = 37.795300000000000000
          OnBeforePrint = 'mPrevisaoOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -37
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'MDF-E PREVIS'#195'O')
          ParentFont = False
          VAlign = vaCenter
        end
        object mCancelado: TfrxMemoView
          AllowVectorExport = True
          Left = 124.724490000000000000
          Top = 71.811070000000000000
          Width = 797.480830000000000000
          Height = 45.354360000000000000
          OnBeforePrint = 'mCanceladoOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -37
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'MDF-E CANCELADO')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 15.118120000000000000
        Top = 737.008350000000000000
        Width = 1046.929810000000000000
        object Memo150: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 306.141930000000000000
          Height = 9.448816460000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            
              'DATA E HORA DA IMPRESS'#195'O: [Date #ddd/mm/yyyy] [Time #dhh:mm:ss] ' +
              ' [Parametros."Usuario"]')
          ParentFont = False
        end
        object Memo151: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Left = 306.141930000000000000
          Top = 3.779530000000000000
          Width = 691.653990000000000000
          Height = 9.448816460000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."Sistema"]')
          ParentFont = False
        end
        object Memo158: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 997.795920000000000000
          Top = 3.779530000000000000
          Width = 49.133890000000000000
          Height = 9.448816460000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[Parametros."Versao"]')
          ParentFont = False
        end
      end
      object Overlay1: TfrxOverlay
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 75.590600000000000000
        Top = 294.803340000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'Overlay1OnBeforePrint'
        object memWatermark: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 75.590600000000000000
          OnBeforePrint = 'memWatermarkOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clSilver
          Font.Height = -48
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'HOMOLOGA'#199#195'O'
            'SEM VALOR FISCAL')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
      end
      object ChildAereo: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 536.693260000000000000
        Visible = False
        Width = 1046.929810000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object SBModalAereo: TfrxSubreport
          AllowVectorExport = True
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Page = frxReport1.Page2
        end
      end
      object MasterData4: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 11.338590000000000000
        Top = 631.181510000000000000
        Width = 1046.929810000000000000
        Columns = 3
        ColumnWidth = 347.716535433071000000
        ColumnGap = 1.889763779527560000
        DataSetName = 'Documentos'
        RowCount = 0
        object DocumentosTipo: TfrxMemoView
          AllowVectorExport = True
          Width = 34.015770000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            '[Documentos."Tipo"]')
          ParentFont = False
        end
        object DocumentosChave: TfrxMemoView
          AllowVectorExport = True
          Left = 34.015965280000000000
          Width = 313.700794720000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            '[Documentos."Chave"]')
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Width = 347.716760000000000000
          Height = 11.338590000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 349.496290000000000000
          Width = 342.157700000000000000
          Height = 11.338590000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 699.213050000000000000
          Width = 347.716760000000000000
          Height = 11.338590000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 30.236220472440900000
        Top = 578.268090000000000000
        Width = 1046.929810000000000000
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Top = 2.559060000000000000
          Width = 1046.929810000000000000
          Height = 26.456710000000000000
          Curve = 1
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Shape = skRoundRectangle
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Top = 18.559060000000000000
          Width = 1046.929810000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.100000000000000000
          Fill.BackColor = clWhite
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Top = 18.559060000000000000
          Width = 34.015770000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'TP.DOC')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 34.015965280000000000
          Top = 18.559060000000000000
          Width = 313.700794720000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            'CNPJ/CPF EMITENTE        S'#201'RIE/NR'#186' DOCUMENTO')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 349.496290000000000000
          Top = 18.559060000000000000
          Width = 34.015770000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            'TP.DOC')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 383.732283460000000000
          Top = 18.559060000000000000
          Width = 313.700794720000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            'CNPJ/CPF EMITENTE        S'#201'RIE/NR'#186' DOCUMENTO')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 699.213050000000000000
          Top = 18.559060000000000000
          Width = 34.015770000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            'TP.DOC')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Left = 733.228798030000000000
          Top = 18.559060000000000000
          Width = 313.700794720000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            'CNPJ/CPF EMITENTE        S'#201'RIE/NR'#186' DOCUMENTO')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo88: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 1046.929810000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Rela'#231#227'o dos Documentos Fiscais')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Footer2: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 11.338590000000000000
        Top = 665.197280000000000000
        Width = 1046.929810000000000000
        object Shape9: TfrxShapeView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 11.338590000000000000
          Curve = 1
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.100000000000000000
          Shape = skRoundRectangle
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 3.779530000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.100000000000000000
          Fill.BackColor = clWhite
          HAlign = haCenter
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Left = 349.496290000000000000
          Width = 342.157700000000000000
          Height = 11.338590000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 699.213050000000000000
          Width = 347.716760000000000000
          Height = 11.338590000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          ParentFont = False
        end
      end
    end
    object Page3: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 213.433124570000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        Child = frxReport1.Child2
        DataSetName = 'ModalRodo'
        RowCount = 0
        object Shape5: TfrxShapeView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 213.433124570000000000
          Curve = 1
          Frame.Typ = [ftBottom]
          Frame.Width = 0.100000000000000000
          Shape = skRoundRectangle
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Modal Rodovi'#225'rio de Carga')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Top = 20.677180000000000000
          Width = 132.283550000000000000
          Height = 30.236240000000000000
          GroupIndex = 4
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'QDT. CT-E')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 132.960730000000000000
          Top = 20.677180000000000000
          Width = 132.283550000000000000
          Height = 30.236240000000000000
          GroupIndex = 2
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'QDT. NF-E')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 264.567100000000000000
          Top = 20.677180000000000000
          Width = 211.653680000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'PESO TOTAL (KG)')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Top = 51.472480000000000000
          Width = 389.291590000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'VE'#205'CULO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 389.291590000000000000
          Top = 51.472480000000000000
          Width = 657.638220000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'CONDUTOR')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Top = 66.590600000000000000
          Width = 177.637910000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'PLACA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 177.637795280000000000
          Top = 66.590600000000000000
          Width = 211.653680000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'RNTRC')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 389.291590000000000000
          Top = 66.590600000000000000
          Width = 151.181200000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'CPF')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 540.472790000000000000
          Top = 66.590600000000000000
          Width = 506.457020000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'NOME')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Top = 81.708720000000000000
          Width = 177.637910000000000000
          Height = 60.472480000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            '[ModalRodo."placa"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 177.637910000000000000
          Top = 81.708720000000000000
          Width = 211.653680000000000000
          Height = 60.472480000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            '[ModalRodo."RNTRCProp"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Top = 32.015770000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          GroupIndex = 4
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."qCTe"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 132.960730000000000000
          Top = 32.015770000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          GroupIndex = 2
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."qNFe"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 264.567100000000000000
          Top = 32.015770000000000000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."qCarga"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 389.291590000000000000
          Top = 81.708720000000000000
          Width = 151.181200000000000000
          Height = 132.283464570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            '[ModalRodo."CPF"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 540.472790000000000000
          Top = 81.708720000000000000
          Width = 506.457020000000000000
          Height = 132.283464570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            '[ModalRodo."xNome"]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Top = 141.960730000000000000
          Width = 389.291590000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'VALE PED'#193'GIO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Top = 157.078850000000000000
          Width = 124.724490000000000000
          Height = 56.692915830000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'RESPONS'#193'VEL CNPJ')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 124.724490000000000000
          Top = 157.078850000000000000
          Width = 128.504020000000000000
          Height = 56.692915830000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'FORNECEDOR CNPJ')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 253.228346460000000000
          Top = 157.078850000000000000
          Width = 136.063080000000000000
          Height = 56.692915830000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'N'#186' COMPROVANTE')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Top = 168.417440000000000000
          Width = 124.724490000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[ModalRodo."CNPJPg"]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 124.724490000000000000
          Top = 168.417440000000000000
          Width = 128.504020000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[ModalRodo."CNPJForn"]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 253.228510000000000000
          Top = 168.417440000000000000
          Width = 136.063080000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[ModalRodo."nCompra"]')
          ParentFont = False
        end
      end
      object Child2: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 3.779530000000000000
        Top = 257.008040000000000000
        Width = 1046.929810000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
      end
    end
    object Page2: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData3: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 120.944960000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        Child = frxReport1.Child1
        DataSetName = 'ModalAereo'
        RowCount = 0
        object Shape7: TfrxShapeView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 120.944960000000000000
          Curve = 1
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Shape = skRoundRectangle
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Top = 1.779530000000000000
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Modal A'#233'reo de Carga')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Top = 21.456710000000000000
          Width = 170.078850000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'QDT. CT-E')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 169.637910000000000000
          Top = 21.456710000000000000
          Width = 170.078850000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'QDT. CTA')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Left = 340.275820000000000000
          Top = 21.456710000000000000
          Width = 170.078850000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'QDT. NF-E')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 509.913730000000000000
          Top = 21.456710000000000000
          Width = 170.078850000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'QDT. NF')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Left = 850.394250000000000000
          Top = 21.456710000000000000
          Width = 196.535560000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'PESO TOTAL (KG)')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          AllowVectorExport = True
          Top = 32.795300000000000000
          Width = 170.078850000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."qCTe"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo66: TfrxMemoView
          AllowVectorExport = True
          Left = 169.637910000000000000
          Top = 32.795300000000000000
          Width = 170.078850000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."qCT"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo67: TfrxMemoView
          AllowVectorExport = True
          Left = 340.275820000000000000
          Top = 32.795300000000000000
          Width = 170.078850000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."qNFe"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 509.913730000000000000
          Top = 32.795300000000000000
          Width = 170.078850000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."qNF"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 850.394250000000000000
          Top = 32.795300000000000000
          Width = 196.535560000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."qCarga"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Top = 58.960629920000000000
          Width = 449.764070000000000000
          Height = 61.606299212598400000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'MARCA DE NACIONALIDADE E MATR'#205'CULA DA AERONAVE')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 449.897960000000000000
          Top = 58.960629921259800000
          Width = 298.582870000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'N'#218'MERO DO VOO')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 748.346940000000000000
          Top = 58.960629921259800000
          Width = 298.582870000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'DATA DO VOO')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 449.677490000000000000
          Top = 89.574803150000000000
          Width = 298.582870000000000000
          Height = 31.370078740157500000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'AER'#211'DROMO DE EMBARQUE')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 748.346940000000000000
          Top = 89.574803150000000000
          Width = 298.582870000000000000
          Height = 30.992125980000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftTop]
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'AER'#211'DROMO DE DESTINO')
          ParentFont = False
        end
        object ModalAereonac: TfrxMemoView
          AllowVectorExport = True
          Top = 75.590600000000000000
          Width = 449.764070000000000000
          Height = 18.897650000000000000
          DataField = 'nac'
          DataSetName = 'ModalAereo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            '[ModalAereo."nac"]')
          ParentFont = False
        end
        object ModalAereomatr: TfrxMemoView
          AllowVectorExport = True
          Top = 98.267780000000000000
          Width = 449.764070000000000000
          Height = 18.897650000000000000
          DataField = 'matr'
          DataSetName = 'ModalAereo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            '[ModalAereo."matr"]')
          ParentFont = False
        end
        object ModalAereonVoo: TfrxMemoView
          AllowVectorExport = True
          Left = 449.897960000000000000
          Top = 70.811070000000000000
          Width = 298.582870000000000000
          Height = 18.897650000000000000
          DataField = 'nVoo'
          DataSetName = 'ModalAereo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            '[ModalAereo."nVoo"]')
          ParentFont = False
        end
        object ModalAereocAerEmb: TfrxMemoView
          AllowVectorExport = True
          Left = 449.677490000000000000
          Top = 101.826840000000000000
          Width = 298.582870000000000000
          Height = 18.897650000000000000
          DataField = 'cAerEmb'
          DataSetName = 'ModalAereo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            '[ModalAereo."cAerEmb"]')
          ParentFont = False
        end
        object ModalAereodVoo: TfrxMemoView
          AllowVectorExport = True
          Left = 748.346940000000000000
          Top = 70.811070000000000000
          Width = 298.582870000000000000
          Height = 18.897650000000000000
          DataField = 'dVoo'
          DataSetName = 'ModalAereo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            '[ModalAereo."dVoo"]')
          ParentFont = False
        end
        object ModalAereocAerDes: TfrxMemoView
          AllowVectorExport = True
          Left = 748.346940000000000000
          Top = 101.826840000000000000
          Width = 298.582870000000000000
          Height = 18.897650000000000000
          DataField = 'cAerDes'
          DataSetName = 'ModalAereo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            '[ModalAereo."cAerDes"]')
          ParentFont = False
        end
        object Memo89: TfrxMemoView
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 21.456710000000000000
          Width = 170.078850000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'QDT. MDF-E')
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 32.795300000000000000
          Width = 170.078850000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."qMDFE"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Child1: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 3.779530000000000000
        Top = 162.519790000000000000
        Width = 1046.929810000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
      end
    end
  end
end
