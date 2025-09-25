object DMSpedPisCofins: TDMSpedPisCofins
  OldCreateOrder = False
  Height = 651
  Width = 1130
  object fdqryLISTA_SPED_PIS_COFINS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    tb_sped_pis_cofins.sppc_empresa,'
      '    tb_sped_pis_cofins.sppc_id,'
      '    tb_sped_pis_cofins.sppc_mes,'
      '    tb_sped_pis_cofins.sppc_ano,'
      '    tb_sped_pis_cofins.sppc_dt_geracao,'
      '    tb_sped_pis_cofins.sppc_dt_lancamento,'
      '    tb_sped_pis_cofins.sppc_dt_inicio,'
      '    tb_sped_pis_cofins.sppc_dt_fim,'
      '    tb_sped_pis_cofins.sppc_caminho_arquivo,'
      '    tb_sped_pis_cofins.sppc_usuario,'
      '    tb_usuario.usu_nome'
      'from tb_sped_pis_cofins'
      
        '   left outer join tb_usuario on (tb_sped_pis_cofins.sppc_usuari' +
        'o = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_sped_pis_cofins.sppc_empresa = :sppc_empresa)'
      '   )'
      'order by tb_sped_pis_cofins.sppc_id desc')
    Left = 68
    Top = 88
    ParamData = <
      item
        Name = 'SPPC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_SPED_PIS_COFINSSPPC_EMPRESA: TIntegerField
      FieldName = 'SPPC_EMPRESA'
      Origin = 'SPPC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SPED_PIS_COFINSSPPC_ID: TIntegerField
      FieldName = 'SPPC_ID'
      Origin = 'SPPC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SPED_PIS_COFINSSPPC_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'SPPC_MES'
      Origin = 'SPPC_MES'
    end
    object fdqryLISTA_SPED_PIS_COFINSSPPC_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'SPPC_ANO'
      Origin = 'SPPC_ANO'
    end
    object fdqryLISTA_SPED_PIS_COFINSSPPC_DT_GERACAO: TDateField
      DisplayLabel = 'Dt. Gera'#231#227'o'
      FieldName = 'SPPC_DT_GERACAO'
      Origin = 'SPPC_DT_GERACAO'
    end
    object fdqryLISTA_SPED_PIS_COFINSSPPC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'SPPC_DT_LANCAMENTO'
      Origin = 'SPPC_DT_LANCAMENTO'
    end
    object fdqryLISTA_SPED_PIS_COFINSSPPC_DT_INICIO: TDateField
      DisplayLabel = 'Dt. Inicio'
      FieldName = 'SPPC_DT_INICIO'
      Origin = 'SPPC_DT_INICIO'
    end
    object fdqryLISTA_SPED_PIS_COFINSSPPC_DT_FIM: TDateField
      DisplayLabel = 'Dt. Final'
      FieldName = 'SPPC_DT_FIM'
      Origin = 'SPPC_DT_FIM'
    end
    object fdqryLISTA_SPED_PIS_COFINSSPPC_CAMINHO_ARQUIVO: TStringField
      FieldName = 'SPPC_CAMINHO_ARQUIVO'
      Origin = 'SPPC_CAMINHO_ARQUIVO'
      Size = 200
    end
    object fdqryLISTA_SPED_PIS_COFINSSPPC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'SPPC_USUARIO'
      Origin = 'SPPC_USUARIO'
    end
    object fdqryLISTA_SPED_PIS_COFINSUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdtrnsSpedPisCofins: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 68
    Top = 16
  end
  object fdqryTB_SPED_PIS_COFINS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    tb_sped_pis_cofins.sppc_empresa,'
      '    tb_sped_pis_cofins.sppc_id,'
      '    tb_sped_pis_cofins.sppc_mes,'
      '    tb_sped_pis_cofins.sppc_ano,'
      '    tb_sped_pis_cofins.sppc_dt_geracao,'
      '    tb_sped_pis_cofins.sppc_dt_lancamento,'
      '    tb_sped_pis_cofins.sppc_dt_inicio,'
      '    tb_sped_pis_cofins.sppc_dt_fim,'
      '    tb_sped_pis_cofins.sppc_caminho_arquivo,'
      '    tb_sped_pis_cofins.sppc_usuario,'
      '    tb_sped_pis_cofins.sppc_tipo,'
      '    tb_sped_pis_cofins.sppc_indicador,'
      '    tb_sped_pis_cofins.sppc_atividade,'
      '    tb_sped_pis_cofins.sppc_natureza,'
      '    tb_sped_pis_cofins.sppc_cod_incidencia,'
      '    tb_sped_pis_cofins.sppc_cod_apropriacao,'
      '    tb_sped_pis_cofins.sppc_cod_contribuicao'
      'from tb_sped_pis_cofins'
      'where '
      '   ('
      '      (tb_sped_pis_cofins.sppc_empresa = :sppc_empresa)'
      '   and '
      '      (tb_sped_pis_cofins.sppc_id =  :sppc_id )'
      '   )')
    Left = 224
    Top = 88
    ParamData = <
      item
        Name = 'SPPC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SPPC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_SPED_PIS_COFINSSPPC_EMPRESA: TIntegerField
      FieldName = 'SPPC_EMPRESA'
      Origin = 'SPPC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_ID: TIntegerField
      FieldName = 'SPPC_ID'
      Origin = 'SPPC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_MES: TIntegerField
      FieldName = 'SPPC_MES'
      Origin = 'SPPC_MES'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_ANO: TIntegerField
      FieldName = 'SPPC_ANO'
      Origin = 'SPPC_ANO'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_DT_GERACAO: TDateField
      FieldName = 'SPPC_DT_GERACAO'
      Origin = 'SPPC_DT_GERACAO'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'SPPC_DT_LANCAMENTO'
      Origin = 'SPPC_DT_LANCAMENTO'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_DT_INICIO: TDateField
      FieldName = 'SPPC_DT_INICIO'
      Origin = 'SPPC_DT_INICIO'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_DT_FIM: TDateField
      FieldName = 'SPPC_DT_FIM'
      Origin = 'SPPC_DT_FIM'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_CAMINHO_ARQUIVO: TStringField
      FieldName = 'SPPC_CAMINHO_ARQUIVO'
      Origin = 'SPPC_CAMINHO_ARQUIVO'
      Size = 200
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_USUARIO: TIntegerField
      FieldName = 'SPPC_USUARIO'
      Origin = 'SPPC_USUARIO'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_TIPO: TIntegerField
      FieldName = 'SPPC_TIPO'
      Origin = 'SPPC_TIPO'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_INDICADOR: TIntegerField
      FieldName = 'SPPC_INDICADOR'
      Origin = 'SPPC_INDICADOR'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_ATIVIDADE: TIntegerField
      FieldName = 'SPPC_ATIVIDADE'
      Origin = 'SPPC_ATIVIDADE'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_NATUREZA: TIntegerField
      FieldName = 'SPPC_NATUREZA'
      Origin = 'SPPC_NATUREZA'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_COD_INCIDENCIA: TIntegerField
      FieldName = 'SPPC_COD_INCIDENCIA'
      Origin = 'SPPC_COD_INCIDENCIA'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_COD_APROPRIACAO: TIntegerField
      FieldName = 'SPPC_COD_APROPRIACAO'
      Origin = 'SPPC_COD_APROPRIACAO'
    end
    object fdqryTB_SPED_PIS_COFINSSPPC_COD_CONTRIBUICAO: TIntegerField
      FieldName = 'SPPC_COD_CONTRIBUICAO'
      Origin = 'SPPC_COD_CONTRIBUICAO'
    end
  end
  object dsLISTA_SPED_PIS_COFINS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SPED_PIS_COFINS
    Left = 68
    Top = 137
  end
  object dsTB_SPED_PIS_COFINS: TDataSource
    DataSet = fdqryTB_SPED_PIS_COFINS
    Left = 224
    Top = 137
  end
  object fdqryBloco0_Reg0100: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    tb_emp_contador.econ_empresa,'
      '    tb_emp_contador.econ_nome,'
      '    tb_emp_contador.econ_cpf,'
      '    tb_emp_contador.econ_cnpj,'
      '    tb_emp_contador.econ_crc,'
      '    tb_emp_contador.econ_endereco,'
      '    tb_emp_contador.econ_numero,'
      '    tb_emp_contador.econ_complemento,'
      '    tb_emp_contador.econ_bairro,'
      '    tb_emp_contador.econ_cidade,'
      '    tb_emp_contador.econ_cep,'
      '    tb_emp_contador.econ_telefone,'
      '    tb_emp_contador.econ_fax,'
      '    tb_emp_contador.econ_email,'
      '    tb_cidade.cid_codigo_municipio'
      'from tb_emp_contador'
      
        '   left outer join tb_cidade on (tb_emp_contador.econ_cidade = t' +
        'b_cidade.cid_id)'
      'where '
      '   ('
      '      (tb_emp_contador.econ_empresa = :econ_empresa)'
      '   )')
    Left = 376
    Top = 88
    ParamData = <
      item
        Name = 'ECON_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryBloco0_Reg0100ECON_EMPRESA: TIntegerField
      FieldName = 'ECON_EMPRESA'
      Origin = 'ECON_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBloco0_Reg0100ECON_NOME: TStringField
      FieldName = 'ECON_NOME'
      Origin = 'ECON_NOME'
      Size = 100
    end
    object fdqryBloco0_Reg0100ECON_CPF: TStringField
      FieldName = 'ECON_CPF'
      Origin = 'ECON_CPF'
      Size = 11
    end
    object fdqryBloco0_Reg0100ECON_CNPJ: TStringField
      FieldName = 'ECON_CNPJ'
      Origin = 'ECON_CNPJ'
      Size = 14
    end
    object fdqryBloco0_Reg0100ECON_CRC: TStringField
      FieldName = 'ECON_CRC'
      Origin = 'ECON_CRC'
      Size = 15
    end
    object fdqryBloco0_Reg0100ECON_ENDERECO: TStringField
      FieldName = 'ECON_ENDERECO'
      Origin = 'ECON_ENDERECO'
      Size = 100
    end
    object fdqryBloco0_Reg0100ECON_NUMERO: TStringField
      FieldName = 'ECON_NUMERO'
      Origin = 'ECON_NUMERO'
      Size = 10
    end
    object fdqryBloco0_Reg0100ECON_COMPLEMENTO: TStringField
      FieldName = 'ECON_COMPLEMENTO'
      Origin = 'ECON_COMPLEMENTO'
    end
    object fdqryBloco0_Reg0100ECON_BAIRRO: TStringField
      FieldName = 'ECON_BAIRRO'
      Origin = 'ECON_BAIRRO'
      Size = 50
    end
    object fdqryBloco0_Reg0100ECON_CIDADE: TIntegerField
      FieldName = 'ECON_CIDADE'
      Origin = 'ECON_CIDADE'
    end
    object fdqryBloco0_Reg0100ECON_CEP: TStringField
      FieldName = 'ECON_CEP'
      Origin = 'ECON_CEP'
      Size = 10
    end
    object fdqryBloco0_Reg0100ECON_TELEFONE: TStringField
      FieldName = 'ECON_TELEFONE'
      Origin = 'ECON_TELEFONE'
    end
    object fdqryBloco0_Reg0100ECON_FAX: TStringField
      FieldName = 'ECON_FAX'
      Origin = 'ECON_FAX'
    end
    object fdqryBloco0_Reg0100ECON_EMAIL: TStringField
      FieldName = 'ECON_EMAIL'
      Origin = 'ECON_EMAIL'
      Size = 50
    end
    object fdqryBloco0_Reg0100CID_CODIGO_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
  end
  object fdqryBloco0_Reg0140: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    tb_empresa.emp_id,'
      '    tb_empresa.emp_cnpj,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_ie,'
      '    tb_cidade.cid_codigo_municipio,'
      '    tb_estado.est_sigla'
      'from tb_empresa'
      
        '   left outer join tb_cidade on (tb_empresa.emp_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      
        '      (tb_empresa.emp_id = :emp_id) or (tb_empresa.emp_empresa_m' +
        'atriz = :emp_id)'
      '   )')
    Left = 376
    Top = 137
    ParamData = <
      item
        Name = 'EMP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryBloco0_Reg0140EMP_CNPJ: TStringField
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object fdqryBloco0_Reg0140EMP_RAZAO_SOCIAL: TStringField
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object fdqryBloco0_Reg0140EMP_IE: TStringField
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      Size = 18
    end
    object fdqryBloco0_Reg0140CID_CODIGO_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryBloco0_Reg0140EST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBloco0_Reg0140EMP_ID: TIntegerField
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object fdqryBloco0_Reg0150: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select'
      '    distinct'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_rsocial_nome'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_rsocial_nome'
      
        '                                                         end as ' +
        'Dest_Nome,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_tipo_pessoa'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_tipo_pessoa'
      
        '                                                         end as ' +
        'Dest_Tipo_Pessoa,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then coalesce(tb_cliente.cli_cnpj_cpf, tb_empresa.emp_cnpj)'
      
        '                                                         when '#39'F' +
        #39' then coalesce(tb_fornecedor.for_cnpj_cpf, tb_empresa.emp_cnpj)'
      
        '                                                         end as ' +
        'Dest_Cnpj_Cpf,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_ie_rg'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_ie_rg'
      
        '                                                         end as ' +
        'Dest_IE_RG,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_endereco'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_endereco'
      
        '                                                         end as ' +
        'Dest_Endereco,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_complemento'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_complemento'
      
        '                                                         end as ' +
        'Dest_Complemento,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_numero'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_numero'
      
        '                                                         end as ' +
        'Dest_Numero,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_bairro'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_bairro'
      
        '                                                         end as ' +
        'Dest_Bairro,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cidade.cid_codigo_municipio'
      
        '                                                         when '#39'F' +
        #39' then tb_cidade_for.cid_codigo_municipio'
      
        '                                                         end as ' +
        'Dest_Cod_Municipio'
      '    '
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_empresa on (tb_nota_fiscal.nf_empresa = tb' +
        '_empresa.emp_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      '      ( '
      
        '        (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39') and ((tb' +
        '_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39 +
        ') or (tb_nota_fiscal.nf_status = '#39'C'#39')) '
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '    and'
      '      ((tb_cliente.cli_tipo_pessoa <> '#39'C'#39')'
      '    or'
      '      (tb_fornecedor.for_tipo_pessoa <> '#39'C'#39'))'
      '   )'
      '   order by tb_nota_fiscal.nf_id')
    Left = 376
    Top = 187
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryBloco0_Reg0150DEST_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_NOME'
      Origin = 'DEST_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryBloco0_Reg0150DEST_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_TIPO_PESSOA'
      Origin = 'DEST_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryBloco0_Reg0150DEST_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryBloco0_Reg0150DEST_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_IE_RG'
      Origin = 'DEST_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryBloco0_Reg0150DEST_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_ENDERECO'
      Origin = 'DEST_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryBloco0_Reg0150DEST_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_COMPLEMENTO'
      Origin = 'DEST_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryBloco0_Reg0150DEST_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_NUMERO'
      Origin = 'DEST_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryBloco0_Reg0150DEST_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_BAIRRO'
      Origin = 'DEST_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryBloco0_Reg0150DEST_COD_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_COD_MUNICIPIO'
      Origin = 'DEST_COD_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryBloco0_Reg0150NOP_DESTINATARIO_REMETENTE: TStringField
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
  end
  object fdqryBloco0_Reg0190: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select distinct '
      '    tb_unidade_medida.un_sigla,'
      '    tb_unidade_medida.un_descricao'
      'from tb_produto'
      
        '    left outer join tb_unidade_medida on (tb_produto.prd_un_vend' +
        'a = tb_unidade_medida.un_sigla)'
      'where'
      '   (tb_produto.prd_empresa = :prd_empresa)'
      '   and'
      
        '   ( tb_produto.prd_id in ( select tb_nota_fiscal_item.nfi_produ' +
        'to from tb_nota_fiscal_item'
      
        '                            left outer join tb_nota_fiscal on (t' +
        'b_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and ' +
        '(tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '                            left outer join tb_natureza_operacao' +
        ' on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empres' +
        'a) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operac' +
        'ao.nop_id)'
      '                            where'
      
        '                              (tb_nota_fiscal_item.nfi_empresa =' +
        ' :prd_empresa)'
      '                            and'
      
        '                              (tb_nota_fiscal.nf_dt_emissao betw' +
        'een :data_inicial and :data_final)'
      '                            and'
      
        '                              ((tb_natureza_operacao.nop_emitir_' +
        'receber = '#39'E'#39') and ((tb_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota' +
        '_fiscal.nf_status = '#39'E'#39') or (tb_nota_fiscal.nf_status = '#39'C'#39')) '
      '                            or'
      
        '                              (tb_natureza_operacao.nop_emitir_r' +
        'eceber = '#39'R'#39'))'
      '                            and'
      
        '                              (tb_nota_fiscal.nf_modelo in ('#39'55'#39 +
        ', '#39'01'#39', '#39'1B'#39', '#39'04'#39', '#39'65'#39'))'
      '                          )'
      '   or'
      
        '   ( tb_produto.prd_id in ( select tb_cupom_fiscal_item.cfii_pro' +
        'duto from tb_cupom_fiscal_item'
      
        '                            left outer join tb_cupom_fiscal on (' +
        'tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa)' +
        ' and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.c' +
        'fi_id)'
      '                            where'
      
        '                              (tb_cupom_fiscal_item.cfii_empresa' +
        ' = :prd_empresa)'
      '                            and'
      
        '                              (tb_cupom_fiscal.cfi_dt_emissao be' +
        'tween :data_inicial and :data_final)'
      '                            and'
      
        '                              (tb_cupom_fiscal.cfi_situacao <> '#39 +
        'C'#39')'
      '                            and'
      
        '                              (tb_cupom_fiscal_item.cfii_situaca' +
        'o <> '#39'C'#39')'
      '                          )'
      '   )'
      '   or'
      
        '   ( tb_produto.prd_id in ( select tb_nota_fiscal_consumidor_ite' +
        'm.nfci_produto from tb_nota_fiscal_consumidor_item'
      
        '                            left outer join tb_nota_fiscal_consu' +
        'midor on (tb_nota_fiscal_consumidor_item.nfci_empresa = tb_nota_' +
        'fiscal_consumidor.nfc_empresa) and (tb_nota_fiscal_consumidor_it' +
        'em.nfci_numero_nota = tb_nota_fiscal_consumidor.nfc_id)'
      '                            where'
      
        '                              (tb_nota_fiscal_consumidor_item.nf' +
        'ci_empresa = :prd_empresa)'
      '                            and'
      
        '                              (tb_nota_fiscal_consumidor.nfc_dt_' +
        'venda between :data_inicial and :data_final)'
      '                            and'
      
        '                              (tb_nota_fiscal_consumidor.nfc_sit' +
        'uacao <> '#39'C'#39')'
      '                            and'
      
        '                              (tb_nota_fiscal_consumidor_item.nf' +
        'ci_situacao <> '#39'C'#39')'
      '                          )'
      '   )'
      ')')
    Left = 376
    Top = 235
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryBloco0_Reg0190UN_SIGLA: TStringField
      FieldName = 'UN_SIGLA'
      Origin = 'UN_SIGLA'
      Size = 3
    end
    object fdqryBloco0_Reg0190UN_DESCRICAO: TStringField
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      Size = 80
    end
  end
  object fdqryBloco0_Reg0200: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select distinct '
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_cod_barras,'
      '    tb_produto_tributo.prdt_tipo_produto,'
      '    tb_ncm.ncm_codigo,'
      '    tb_ncm.ncm_genero,'
      '    tb_unidade_medida.un_sigla,'
      '    tb_produto_tributo.prdt_icms_aliq'
      'from tb_produto'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      
        '   left outer join tb_ncm on (tb_produto.prd_ncm = tb_ncm.ncm_co' +
        'digo)'
      
        'left outer join tb_unidade_medida on (tb_produto.prd_un_venda = ' +
        'tb_unidade_medida.un_sigla)'
      'where'
      '   (tb_produto.prd_empresa = :prd_empresa)'
      '   and'
      
        '   ( tb_produto.prd_id in ( select tb_nota_fiscal_item.nfi_produ' +
        'to from tb_nota_fiscal_item'
      
        '                            left outer join tb_nota_fiscal on (t' +
        'b_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and ' +
        '(tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '                            left outer join tb_natureza_operacao' +
        ' on (tb_nota_fiscal_item.nfi_empresa = tb_natureza_operacao.nop_' +
        'empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_' +
        'operacao.nop_id)'
      '                            where'
      
        '                              (tb_nota_fiscal_item.nfi_empresa =' +
        ' :prd_empresa)'
      '                            and'
      
        '                              (tb_nota_fiscal.nf_dt_emissao betw' +
        'een :data_inicial and :data_final)'
      '                            and'
      
        '                              ((tb_natureza_operacao.nop_emitir_' +
        'receber = '#39'E'#39') and ((tb_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota' +
        '_fiscal.nf_status = '#39'E'#39') or (tb_nota_fiscal.nf_status = '#39'C'#39')) '
      '                            or'
      
        '                              (tb_natureza_operacao.nop_emitir_r' +
        'eceber = '#39'R'#39'))'
      '                            and'
      
        '                              (tb_nota_fiscal.nf_modelo in ('#39'55'#39 +
        ', '#39'01'#39', '#39'1B'#39', '#39'04'#39', '#39'65'#39'))'
      '                          )'
      '   or'
      
        '   ( tb_produto.prd_id in ( select tb_cupom_fiscal_item.cfii_pro' +
        'duto from tb_cupom_fiscal_item'
      
        '                            left outer join tb_cupom_fiscal on (' +
        'tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa)' +
        ' and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.c' +
        'fi_id)'
      '                            where'
      
        '                              (tb_cupom_fiscal_item.cfii_empresa' +
        ' = :prd_empresa)'
      '                            and'
      
        '                              (tb_cupom_fiscal.cfi_dt_emissao be' +
        'tween :data_inicial and :data_final)'
      '                            and'
      
        '                              (tb_cupom_fiscal.cfi_situacao <> '#39 +
        'C'#39')'
      '                            and'
      
        '                              (tb_cupom_fiscal_item.cfii_situaca' +
        'o <> '#39'C'#39')'
      '                          )'
      '   )'
      '   or'
      
        '   ( tb_produto.prd_id in ( select tb_nota_fiscal_consumidor_ite' +
        'm.nfci_produto from tb_nota_fiscal_consumidor_item'
      
        '                            left outer join tb_nota_fiscal_consu' +
        'midor on (tb_nota_fiscal_consumidor_item.nfci_empresa = tb_nota_' +
        'fiscal_consumidor.nfc_empresa) and (tb_nota_fiscal_consumidor_it' +
        'em.nfci_numero_nota = tb_nota_fiscal_consumidor.nfc_id)'
      '                            where'
      
        '                              (tb_nota_fiscal_consumidor_item.nf' +
        'ci_empresa = :prd_empresa)'
      '                            and'
      
        '                              (tb_nota_fiscal_consumidor.nfc_dt_' +
        'venda between :data_inicial and :data_final)'
      '                            and'
      
        '                              (tb_nota_fiscal_consumidor.nfc_sit' +
        'uacao <> '#39'C'#39')'
      '                            and'
      
        '                              (tb_nota_fiscal_consumidor_item.nf' +
        'ci_situacao <> '#39'C'#39')'
      '                          )'
      '   )'
      ')')
    Left = 376
    Top = 282
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryBloco0_Reg0200PRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBloco0_Reg0200PRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryBloco0_Reg0200PRD_COD_BARRAS: TStringField
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryBloco0_Reg0200PRDT_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBloco0_Reg0200NCM_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NCM_CODIGO'
      Origin = 'NCM_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryBloco0_Reg0200NCM_GENERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NCM_GENERO'
      Origin = 'NCM_GENERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBloco0_Reg0200UN_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'UN_SIGLA'
      Origin = 'UN_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryBloco0_Reg0200PRDT_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoC_RegC100: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    tb_natureza_operacao.nop_tipo,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'Dest_Cnpj_Cpf,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_estado.est_sigla'
      
        '                                                       when '#39'F'#39' ' +
        'then tb_estado_for.est_sigla'
      
        '                                                       end as De' +
        'st_UF,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_regime'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_regime'
      
        '                                                         end as ' +
        'Dest_Regime,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_tipo_pessoa'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_tipo_pessoa'
      
        '                                                         end as ' +
        'Dest_Pessoa,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_natureza_operacao.nop_gera_financeiro,'
      '    tb_forma_pagto.fpg_entrada,'
      '    tb_forma_pagto.fpg_nr_parcelas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_valor_seguro,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      '    tb_nota_fiscal.nf_valor_pis,'
      '    tb_nota_fiscal.nf_valor_cofins'
      'from tb_nota_fiscal'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   left outer join tb_forma_pagto on (tb_nota_fiscal.nf_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_nota_fiscal.nf_forma_pagto' +
        ' = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      
        '      (tb_nota_fiscal.nf_modelo in ('#39'55'#39', '#39'01'#39', '#39'1B'#39', '#39'04'#39', '#39'65'#39 +
        '))'
      '    and'
      '      ( '
      
        '        (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39') and ((tb' +
        '_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39 +
        ') or (tb_nota_fiscal.nf_status = '#39'C'#39')) '
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '    and'
      '      (select'
      '            Count(tb_nota_fiscal_item.nfi_nota_fiscal)'
      '        from tb_nota_fiscal_item'
      '        where'
      '           (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '           and'
      
        '           (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal' +
        '.nf_id)'
      ''
      '      ) > 0'
      '   )'
      '   order by tb_nota_fiscal.nf_id')
    Left = 504
    Top = 88
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC100NOP_TIPO: TStringField
      FieldName = 'NOP_TIPO'
      Origin = 'NOP_TIPO'
      Size = 1
    end
    object fdqryBlocoC_RegC100NOP_EMITIR_RECEBER: TStringField
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryBlocoC_RegC100NOP_DESTINATARIO_REMETENTE: TStringField
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
    object fdqryBlocoC_RegC100DEST_CNPJ_CPF: TStringField
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      Size = 14
    end
    object fdqryBlocoC_RegC100DEST_UF: TStringField
      FieldName = 'DEST_UF'
      Origin = 'DEST_UF'
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_ENTRADA_SAIDA: TStringField
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryBlocoC_RegC100NF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryBlocoC_RegC100NF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryBlocoC_RegC100NF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC100NF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryBlocoC_RegC100NFE_CHAVE_ACESSO: TStringField
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryBlocoC_RegC100NF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryBlocoC_RegC100NF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryBlocoC_RegC100NF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NOP_GERA_FINANCEIRO: TStringField
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryBlocoC_RegC100FPG_ENTRADA: TStringField
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      Size = 1
    end
    object fdqryBlocoC_RegC100FPG_NR_PARCELAS: TIntegerField
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
    end
    object fdqryBlocoC_RegC100NF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryBlocoC_RegC100NF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_PIS: TBCDField
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_COFINS: TBCDField
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100DEST_REGIME: TStringField
      FieldName = 'DEST_REGIME'
      Origin = 'DEST_REGIME'
      Size = 1
    end
    object fdqryBlocoC_RegC100DEST_PESSOA: TStringField
      FieldName = 'DEST_PESSOA'
      Origin = 'DEST_PESSOA'
      Size = 1
    end
  end
  object fdqryBlocoC_RegC170: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.nfi_sequencia,'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_tipo_produto,'
      '    tb_nota_fiscal_item.nfi_descricao,'
      '    tb_nota_fiscal_item.nfi_quantidade,    '
      '    tb_nota_fiscal_item.nfi_valor_total,'
      '    tb_nota_fiscal_item.nfi_valor_desconto,'
      '    tb_nota_fiscal_item.nfi_icms_cst,'
      '    tb_nota_fiscal_item.nfi_icms_csosn,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal_item.nfi_icms_origem,'
      '    tb_nota_fiscal_item.nfi_icms_bc,'
      '    tb_nota_fiscal_item.nfi_icms_aliq,'
      '    tb_nota_fiscal_item.nfi_icms_valor,'
      '    tb_nota_fiscal_item.nfi_icms_st_bc,'
      '    tb_nota_fiscal_item.nfi_icms_st_aliq,'
      '    tb_nota_fiscal_item.nfi_icms_st_valor,'
      '    tb_nota_fiscal_item.nfi_ipi_cst,'
      '    tb_nota_fiscal_item.nfi_ipi_valor,'
      '    tb_nota_fiscal_item.nfi_ipi_aliq,'
      '    tb_nota_fiscal_item.nfi_valor_sub_total,'
      '    tb_nota_fiscal_item.nfi_pis_cst,'
      '    tb_nota_fiscal_item.nfi_pis_bc,'
      '    tb_nota_fiscal_item.nfi_pis_aliq,'
      '    tb_nota_fiscal_item.nfi_pis_valor,'
      '    tb_nota_fiscal_item.nfi_confins_cst,'
      '    tb_nota_fiscal_item.nfi_confins_bc,'
      '    tb_nota_fiscal_item.nfi_confins_aliq,'
      '    tb_nota_fiscal_item.nfi_confins_valor,'
      '    tb_nota_fiscal_item_veic.nfiv_tipo_operacao,'
      '    tb_nota_fiscal_item_veic.nfiv_chassi,'
      '    tb_produto_tributo.prdt_pis_cst_sai,'
      '    tb_produto_tributo.prdt_pis_aliq_sai,'
      '    tb_produto_tributo.prdt_pis_cst_ent,'
      '    tb_produto_tributo.prdt_pis_aliq_ent,'
      '    tb_produto_tributo.prdt_confins_cst_sai,'
      '    tb_produto_tributo.prdt_confins_aliq_sai,'
      '    tb_produto_tributo.prdt_confins_cst_ent,'
      '    tb_produto_tributo.prdt_confins_aliq_ent,'
      '    tb_unidade_medida.un_sigla'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_i' +
        'tem.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa) and (tb' +
        '_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfi' +
        'v_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_' +
        'fiscal_item_veic.nfiv_sequencia)'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empres' +
        'a = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_nota_fiscal_item.nf' +
        'i_empresa = tb_produto_tributo.prdt_empresa) and (tb_nota_fiscal' +
        '_item.nfi_produto = tb_produto_tributo.prdt_produto)'
      
        '   left outer join tb_unidade_medida on (tb_produto.prd_un_venda' +
        ' = tb_unidade_medida.un_sigla)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )'
      'order by tb_nota_fiscal_item.nfi_sequencia')
    Left = 504
    Top = 137
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC170NFI_SEQUENCIA: TIntegerField
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC170NFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryBlocoC_RegC170NFI_TIPO_PRODUTO: TStringField
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryBlocoC_RegC170NFI_DESCRICAO: TStringField
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 100
    end
    object fdqryBlocoC_RegC170NFI_QUANTIDADE: TFMTBCDField
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryBlocoC_RegC170NFI_VALOR_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryBlocoC_RegC170NFI_VALOR_DESCONTO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryBlocoC_RegC170NFI_ICMS_CST: TStringField
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryBlocoC_RegC170NFI_ICMS_CSOSN: TStringField
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryBlocoC_RegC170NFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryBlocoC_RegC170NF_NATUREZA_OPERACAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryBlocoC_RegC170NFI_ICMS_ORIGEM: TStringField
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryBlocoC_RegC170NFI_ICMS_BC: TBCDField
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_ICMS_VALOR: TBCDField
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_ICMS_ST_BC: TBCDField
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_ICMS_ST_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR: TBCDField
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_IPI_CST: TStringField
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_IPI_VALOR: TBCDField
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_IPI_ALIQ: TBCDField
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      Precision = 18
    end
    object fdqryBlocoC_RegC170NFI_PIS_CST: TStringField
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_PIS_BC: TBCDField
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_PIS_ALIQ: TBCDField
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_PIS_VALOR: TBCDField
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_CONFINS_CST: TStringField
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_CONFINS_BC: TBCDField
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_CONFINS_ALIQ: TBCDField
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_CONFINS_VALOR: TBCDField
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFIV_TIPO_OPERACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_TIPO_OPERACAO'
      Origin = 'NFIV_TIPO_OPERACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryBlocoC_RegC170NFIV_CHASSI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_CHASSI'
      Origin = 'NFIV_CHASSI'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryBlocoC_RegC170PRDT_PIS_CST_SAI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBlocoC_RegC170PRDT_PIS_ALIQ_SAI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170PRDT_PIS_CST_ENT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBlocoC_RegC170PRDT_PIS_ALIQ_ENT: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170PRDT_CONFINS_CST_SAI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBlocoC_RegC170PRDT_CONFINS_ALIQ_SAI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170PRDT_CONFINS_CST_ENT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Origin = 'PRDT_CONFINS_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBlocoC_RegC170PRDT_CONFINS_ALIQ_ENT: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170UN_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'UN_SIGLA'
      Origin = 'UN_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
  end
  object fdqryBlocoC_RegC190: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      
        '    case when (not tb_nota_fiscal_item.nfi_icms_csosn is null) t' +
        'hen tb_nota_fiscal_item.nfi_icms_csosn'
      '         when (not tb_nota_fiscal_item.nfi_icms_cst is null)'
      
        '          and (char_length(tb_nota_fiscal_item.nfi_icms_cst) = 2' +
        ')'
      
        '         then coalesce(tb_nota_fiscal_item.nfi_icms_origem,0) ||' +
        ' tb_nota_fiscal_item.nfi_icms_cst'
      '         when (not tb_nota_fiscal_item.nfi_icms_cst is null)'
      
        '          and (char_length(tb_nota_fiscal_item.nfi_icms_cst) = 3' +
        ')'
      '         then  tb_nota_fiscal_item.nfi_icms_cst'
      '    end as cst,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    tb_nota_fiscal_item.nfi_icms_aliq,'
      '    sum (tb_nota_fiscal_item.nfi_valor_total) as Vlr_Op,'
      '    sum (tb_nota_fiscal_item.nfi_icms_bc) as Vlr_BC_ICMS,'
      '    sum (tb_nota_fiscal_item.nfi_icms_valor) as Vlr_ICMS,'
      '    sum (tb_nota_fiscal_item.nfi_icms_st_bc) as Vlr_BC_ICMS_ST,'
      '    sum (tb_nota_fiscal_item.nfi_icms_st_valor) as Vlr_ICMS_ST,'
      '    sum (tb_nota_fiscal_item.nfi_ipi_valor) as Vlr_IPI'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      'where'
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and'
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   '
      
        '   group by cst, tb_nota_fiscal_item.nfi_cfop, tb_nota_fiscal_it' +
        'em.nfi_icms_aliq')
    Left = 504
    Top = 235
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC190CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CST'
      Origin = 'CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryBlocoC_RegC190NFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryBlocoC_RegC190NFI_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_OP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_OP'
      Origin = 'VLR_OP'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_BC_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_BC_ICMS'
      Origin = 'VLR_BC_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_ICMS'
      Origin = 'VLR_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_BC_ICMS_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_BC_ICMS_ST'
      Origin = 'VLR_BC_ICMS_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_ICMS_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_ICMS_ST'
      Origin = 'VLR_ICMS_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_IPI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_IPI'
      Origin = 'VLR_IPI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryBloco0_Reg0400: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    distinct'
      '    tb_natureza_operacao.nop_id,'
      '    tb_natureza_operacao.nop_descricao_nf'
      'from tb_nota_fiscal'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      'where'
      '  ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      '    ( '
      
        '        (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39') and ((tb' +
        '_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39 +
        ') or (tb_nota_fiscal.nf_status = '#39'C'#39')) '
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '   )'
      '   order by tb_nota_fiscal.nf_id')
    Left = 376
    Top = 329
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryBloco0_Reg0400NOP_ID: TIntegerField
      FieldName = 'NOP_ID'
      Origin = 'NOP_ID'
    end
    object fdqryBloco0_Reg0400NOP_DESCRICAO_NF: TStringField
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      Size = 100
    end
  end
  object fdqryBlocoC_RegC405: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    tb_ecf_reducao_z.rdz_id,'
      '    tb_ecf_reducao_z.rdz_empresa,'
      '    tb_ecf_reducao_z.rdz_data_movimento,'
      '    tb_ecf_reducao_z.rdz_coo,'
      '    tb_ecf_reducao_z.rdz_crz,'
      '    tb_ecf_reducao_z.rdz_cro,'
      '    tb_ecf_reducao_z.rdz_grande_total,'
      '    tb_ecf_reducao_z.rdz_venda_bruta,'
      '    tb_ecf_reducao_z.rdz_icms_cancelamento,'
      '    tb_ecf_reducao_z.rdz_icms_desconto,'
      '    tb_ecf_reducao_z.rdz_icms_acrescimo,'
      '    tb_ecf_reducao_z.rdz_ecf'
      'from tb_ecf_reducao_z'
      'where '
      '   ('
      '      (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)'
      '   and '
      '      (tb_ecf_reducao_z.rdz_ecf = :rdz_ecf)'
      '   and '
      
        '      (tb_ecf_reducao_z.rdz_data_movimento between :data_inicial' +
        ' and :data_final)'
      '   )')
    Left = 643
    Top = 137
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RDZ_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC405RDZ_ID: TIntegerField
      FieldName = 'RDZ_ID'
      Origin = 'RDZ_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC405RDZ_EMPRESA: TIntegerField
      FieldName = 'RDZ_EMPRESA'
      Origin = 'RDZ_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO: TDateField
      FieldName = 'RDZ_DATA_MOVIMENTO'
      Origin = 'RDZ_DATA_MOVIMENTO'
      Required = True
    end
    object fdqryBlocoC_RegC405RDZ_COO: TStringField
      FieldName = 'RDZ_COO'
      Origin = 'RDZ_COO'
      Size = 6
    end
    object fdqryBlocoC_RegC405RDZ_CRZ: TStringField
      FieldName = 'RDZ_CRZ'
      Origin = 'RDZ_CRZ'
      Size = 6
    end
    object fdqryBlocoC_RegC405RDZ_CRO: TStringField
      FieldName = 'RDZ_CRO'
      Origin = 'RDZ_CRO'
      Size = 6
    end
    object fdqryBlocoC_RegC405RDZ_GRANDE_TOTAL: TBCDField
      FieldName = 'RDZ_GRANDE_TOTAL'
      Origin = 'RDZ_GRANDE_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC405RDZ_VENDA_BRUTA: TBCDField
      FieldName = 'RDZ_VENDA_BRUTA'
      Origin = 'RDZ_VENDA_BRUTA'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC405RDZ_ICMS_CANCELAMENTO: TBCDField
      FieldName = 'RDZ_ICMS_CANCELAMENTO'
      Origin = 'RDZ_ICMS_CANCELAMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC405RDZ_ICMS_DESCONTO: TBCDField
      FieldName = 'RDZ_ICMS_DESCONTO'
      Origin = 'RDZ_ICMS_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC405RDZ_ICMS_ACRESCIMO: TBCDField
      FieldName = 'RDZ_ICMS_ACRESCIMO'
      Origin = 'RDZ_ICMS_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC405RDZ_ECF: TIntegerField
      FieldName = 'RDZ_ECF'
      Origin = 'RDZ_ECF'
      Required = True
    end
  end
  object fdqryBlocoC_RegC400: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    tb_ecf_reducao_z.rdz_ecf,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_modelo,'
      '    tb_ecf.ecf_numero_cx'
      'from tb_ecf_reducao_z'
      
        '   left outer join tb_ecf on (tb_ecf_reducao_z.rdz_empresa = tb_' +
        'ecf.ecf_empresa) and (tb_ecf_reducao_z.rdz_ecf = tb_ecf.ecf_id)'
      'where'
      '   ('
      '      (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)'
      '   and'
      
        '      (tb_ecf_reducao_z.rdz_data_movimento between :data_inicial' +
        ' and :data_final)'
      '   and '
      '      tb_ecf.ecf_status <> '#39'I'#39
      '   )'
      'group by tb_ecf_reducao_z.rdz_ecf,'
      '         tb_ecf.ecf_numero_serie,'
      '         tb_ecf.ecf_modelo,'
      '         tb_ecf.ecf_numero_cx ')
    Left = 643
    Top = 88
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC400RDZ_ECF: TIntegerField
      FieldName = 'RDZ_ECF'
      Origin = 'RDZ_ECF'
    end
    object fdqryBlocoC_RegC400ECF_NUMERO_SERIE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryBlocoC_RegC400ECF_MODELO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryBlocoC_RegC400ECF_NUMERO_CX: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
  end
  object fdqryBlocoC_RegC481: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_produto_tributo.prdt_pis_cst_sai,'
      '    tb_produto_tributo.prdt_pis_aliq_sai,'
      
        '    sum((tb_cupom_fiscal_item.cfii_valor_total - coalesce(tb_cup' +
        'om_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb_cupom_fi' +
        'scal_item.cfii_acrescimo_rateado, 0)) as total_item,'
      
        '    Sum(Round(((((tb_cupom_fiscal_item.cfii_valor_total - coales' +
        'ce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb' +
        '_cupom_fiscal_item.cfii_acrescimo_rateado, 0)) * coalesce(tb_pro' +
        'duto_tributo.prdt_pis_aliq_sai, 1.65))) /100, 2)) as total_pis'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii' +
        '_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_ite' +
        'm.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      
        '   left outer join tb_produto_tributo on (tb_cupom_fiscal_item.c' +
        'fii_empresa = tb_produto_tributo.prdt_empresa) and (tb_cupom_fis' +
        'cal_item.cfii_produto = tb_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '     (tb_cupom_fiscal_item.cfii_empresa = :rdz_empresa)'
      '   and'
      '     (tb_cupom_fiscal.cfi_ecf = :rdz_ecf)'
      '   and '
      '     (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   and'
      '     (tb_cupom_fiscal.cfi_dt_emissao = :cfi_dt_emissao)'
      '   and'
      '     (tb_cupom_fiscal_item.cfii_situacao <> '#39'C'#39')'
      '   and'
      '     (tb_cupom_fiscal_item.cfii_situacao <> '#39'N'#39')'
      '   )'
      
        ' group by tb_cupom_fiscal_item.cfii_produto, tb_produto_tributo.' +
        'prdt_pis_cst_sai, tb_produto_tributo.prdt_pis_aliq_sai'
      ''
      ''
      '')
    Left = 643
    Top = 187
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RDZ_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFI_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC481CFII_PRODUTO: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryBlocoC_RegC481PRDT_PIS_CST_SAI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBlocoC_RegC481PRDT_PIS_ALIQ_SAI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC481TOTAL_ITEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_ITEM'
      Origin = 'TOTAL_ITEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC481TOTAL_PIS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_PIS'
      Origin = 'TOTAL_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object fdqryBlocoC_RegC485: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_produto_tributo.prdt_confins_cst_sai,'
      '    tb_produto_tributo.prdt_confins_aliq_sai,'
      
        '    sum((tb_cupom_fiscal_item.cfii_valor_total - coalesce(tb_cup' +
        'om_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb_cupom_fi' +
        'scal_item.cfii_acrescimo_rateado, 0)) as total_item,'
      
        '    Sum(Round(((((tb_cupom_fiscal_item.cfii_valor_total - coales' +
        'ce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb' +
        '_cupom_fiscal_item.cfii_acrescimo_rateado, 0)) * coalesce(tb_pro' +
        'duto_tributo.prdt_confins_aliq_sai, 7.6))) /100, 2)) as total_co' +
        'fins'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii' +
        '_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_ite' +
        'm.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      
        '   left outer join tb_produto_tributo on (tb_cupom_fiscal_item.c' +
        'fii_empresa = tb_produto_tributo.prdt_empresa) and (tb_cupom_fis' +
        'cal_item.cfii_produto = tb_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '     (tb_cupom_fiscal_item.cfii_empresa = :rdz_empresa)'
      '   and'
      '     (tb_cupom_fiscal.cfi_ecf = :rdz_ecf)'
      '   and '
      '     (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   and'
      '     (tb_cupom_fiscal.cfi_dt_emissao = :cfi_dt_emissao)'
      '   and'
      '     (tb_cupom_fiscal_item.cfii_situacao <> '#39'C'#39')'
      '   and'
      '     (tb_cupom_fiscal_item.cfii_situacao <> '#39'N'#39')'
      '   )'
      
        ' group by tb_cupom_fiscal_item.cfii_produto, tb_produto_tributo.' +
        'prdt_confins_cst_sai, tb_produto_tributo.prdt_confins_aliq_sai'
      ''
      ''
      '')
    Left = 643
    Top = 235
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RDZ_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFI_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC485CFII_PRODUTO: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryBlocoC_RegC485PRDT_CONFINS_CST_SAI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBlocoC_RegC485PRDT_CONFINS_ALIQ_SAI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC485TOTAL_ITEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_ITEM'
      Origin = 'TOTAL_ITEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC485TOTAL_COFINS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_COFINS'
      Origin = 'TOTAL_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object fdqryBlocoC_RegC500: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    tb_natureza_operacao.nop_tipo,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'Dest_Cnpj_Cpf,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_estado.est_sigla'
      
        '                                                       when '#39'F'#39' ' +
        'then tb_estado_for.est_sigla'
      
        '                                                       end as De' +
        'st_UF,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_natureza_operacao.nop_gera_financeiro,'
      '    tb_forma_pagto.fpg_entrada,'
      '    tb_forma_pagto.fpg_nr_parcelas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_valor_seguro,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      '    tb_nota_fiscal.nf_valor_pis,'
      '    tb_nota_fiscal.nf_valor_cofins'
      'from tb_nota_fiscal'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   left outer join tb_forma_pagto on (tb_nota_fiscal.nf_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_nota_fiscal.nf_forma_pagto' +
        ' = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      '      (tb_nota_fiscal.nf_modelo in ('#39'06'#39', '#39'28'#39', '#39'29'#39'))'
      '    and      '
      '      (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')      '
      '    and'
      '      (select'
      '           Count(tb_nota_fiscal_item.nfi_nota_fiscal)'
      '       from tb_nota_fiscal_item'
      '       where'
      '          (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '       and'
      
        '          (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.' +
        'nf_id)) > 0'
      '   )'
      '   order by tb_nota_fiscal.nf_id')
    Left = 772
    Top = 88
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqry2: TStringField
      FieldName = 'NOP_TIPO'
      Origin = 'NOP_TIPO'
      Size = 1
    end
    object fdqry3: TStringField
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      Size = 1
    end
    object fdqry4: TStringField
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
    object fdqry5: TStringField
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      Size = 14
    end
    object fdqry6: TStringField
      FieldName = 'DEST_UF'
      Origin = 'DEST_UF'
      Size = 2
    end
    object fdqry7: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqry8: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqry9: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryBlocoC_RegC5000: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC5001: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryBlocoC_RegC5002: TStringField
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryBlocoC_RegC5003: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryBlocoC_RegC5004: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryBlocoC_RegC5005: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC5006: TStringField
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryBlocoC_RegC5007: TStringField
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      Size = 1
    end
    object fdqryBlocoC_RegC5008: TIntegerField
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
    end
    object fdqryBlocoC_RegC5009: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqry20: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqry21: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqry22: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqry23: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqry24: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqry25: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqry26: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqry27: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqry28: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqry29: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqry30: TBCDField
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      Precision = 18
      Size = 2
    end
    object fdqry31: TBCDField
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoC_RegC501: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    Sum(tb_nota_fiscal_item.nfi_valor_total) as nfi_valor_total,'
      
        '    Sum(tb_nota_fiscal_item.nfi_valor_desconto) as nfi_valor_des' +
        'conto,'
      '    tb_nota_fiscal_item.nfi_pis_cst,'
      '    tb_nota_fiscal_item.nfi_pis_bc,'
      '    tb_nota_fiscal_item.nfi_pis_aliq,'
      '    tb_nota_fiscal_item.nfi_pis_valor,'
      '    tb_produto_tributo.prdt_pis_cst_ent,'
      '    tb_produto_tributo.prdt_pis_aliq_ent,'
      '    tb_produto_tributo.prdt_pis_nat'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_i' +
        'tem.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa) and (tb' +
        '_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfi' +
        'v_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_' +
        'fiscal_item_veic.nfiv_sequencia)'
      
        '   left outer join tb_produto_tributo on (tb_nota_fiscal_item.nf' +
        'i_empresa = tb_produto_tributo.prdt_empresa) and (tb_nota_fiscal' +
        '_item.nfi_produto = tb_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )'
      
        'group by tb_produto_tributo.prdt_pis_cst_ent, tb_nota_fiscal_ite' +
        'm.nfi_pis_cst,'
      
        '         tb_nota_fiscal_item.nfi_pis_bc, tb_nota_fiscal_item.nfi' +
        '_pis_aliq,'
      
        '         tb_nota_fiscal_item.nfi_pis_valor, tb_produto_tributo.p' +
        'rdt_pis_cst_ent,'
      
        '         tb_produto_tributo.prdt_pis_aliq_ent, tb_produto_tribut' +
        'o.prdt_pis_nat'
      '')
    Left = 772
    Top = 137
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC501NFI_SEQUENCIA: TIntegerField
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC501NFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryBlocoC_RegC501NFI_TIPO_PRODUTO: TStringField
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryBlocoC_RegC501NFI_DESCRICAO: TStringField
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 100
    end
    object fdqryBlocoC_RegC501NFI_QUANTIDADE: TFMTBCDField
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryBlocoC_RegC501NFI_UNIDADE: TStringField
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 3
    end
    object fdqryBlocoC_RegC501NFI_VALOR_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryBlocoC_RegC501NFI_VALOR_DESCONTO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryBlocoC_RegC501NFI_ICMS_CST: TStringField
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryBlocoC_RegC501NFI_ICMS_CSOSN: TStringField
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryBlocoC_RegC501NFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryBlocoC_RegC501NF_NATUREZA_OPERACAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryBlocoC_RegC501NFI_ICMS_ORIGEM: TStringField
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryBlocoC_RegC501NFI_ICMS_BC: TBCDField
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_ICMS_VALOR: TBCDField
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_ICMS_ST_BC: TBCDField
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_ICMS_ST_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_ICMS_ST_VALOR: TBCDField
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_IPI_CST: TStringField
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_IPI_VALOR: TBCDField
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_IPI_ALIQ: TBCDField
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      Precision = 18
    end
    object fdqryBlocoC_RegC501NFI_PIS_CST: TStringField
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_PIS_BC: TBCDField
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_PIS_ALIQ: TBCDField
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_PIS_VALOR: TBCDField
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_CONFINS_CST: TStringField
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_CONFINS_BC: TBCDField
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_CONFINS_ALIQ: TBCDField
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFI_CONFINS_VALOR: TBCDField
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501NFIV_TIPO_OPERACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_TIPO_OPERACAO'
      Origin = 'NFIV_TIPO_OPERACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryBlocoC_RegC501NFIV_CHASSI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_CHASSI'
      Origin = 'NFIV_CHASSI'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryBlocoC_RegC501PRDT_PIS_CST_SAI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBlocoC_RegC501PRDT_PIS_ALIQ_SAI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501PRDT_PIS_CST_ENT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBlocoC_RegC501PRDT_PIS_ALIQ_ENT: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501PRDT_CONFINS_CST_SAI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBlocoC_RegC501PRDT_CONFINS_ALIQ_SAI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC501PRDT_CONFINS_CST_ENT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Origin = 'PRDT_CONFINS_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBlocoC_RegC501PRDT_CONFINS_ALIQ_ENT: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoC_RegC505: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    Sum(tb_nota_fiscal_item.nfi_valor_total) as nfi_valor_total,'
      
        '    Sum(tb_nota_fiscal_item.nfi_valor_desconto) as nfi_valor_des' +
        'conto,'
      '    tb_nota_fiscal_item.nfi_confins_cst,'
      '    tb_nota_fiscal_item.nfi_confins_bc,'
      '    tb_nota_fiscal_item.nfi_confins_aliq,'
      '    tb_nota_fiscal_item.nfi_confins_valor,'
      '    tb_produto_tributo.prdt_confins_cst_ent,'
      '    tb_produto_tributo.prdt_confins_aliq_ent,'
      '    tb_produto_tributo.prdt_confins_nat'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_i' +
        'tem.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa) and (tb' +
        '_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfi' +
        'v_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_' +
        'fiscal_item_veic.nfiv_sequencia)'
      
        '   left outer join tb_produto_tributo on (tb_nota_fiscal_item.nf' +
        'i_empresa = tb_produto_tributo.prdt_empresa) and (tb_nota_fiscal' +
        '_item.nfi_produto = tb_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )'
      
        'group by tb_produto_tributo.prdt_confins_cst_ent, tb_nota_fiscal' +
        '_item.nfi_confins_cst,'
      
        '         tb_nota_fiscal_item.nfi_confins_bc, tb_nota_fiscal_item' +
        '.nfi_confins_aliq,'
      
        '         tb_nota_fiscal_item.nfi_confins_valor, tb_produto_tribu' +
        'to.prdt_confins_cst_ent,'
      
        '         tb_produto_tributo.prdt_confins_aliq_ent, tb_produto_tr' +
        'ibuto.prdt_confins_nat'
      '')
    Left = 772
    Top = 187
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        ParamType = ptInput
      end>
    object IntegerField2: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object StringField2: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object BCDField4: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object BCDField5: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_ITEM'
      Origin = 'TOTAL_ITEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object BCDField6: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_COFINS'
      Origin = 'TOTAL_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object ACBrSPEDPisCofins: TACBrSPEDPisCofins
    Path = 'C:\Program Files (x86)\Embarcadero\RAD Studio\12.0\bin\'
    Delimitador = '|'
    ReplaceDelimitador = False
    TrimString = True
    CurMascara = '#0.00'
    Left = 224
    Top = 24
  end
  object fdqryBlocoD_RegD100: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    tb_natureza_operacao.nop_tipo,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'Dest_Cnpj_Cpf,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_estado.est_sigla'
      
        '                                                       when '#39'F'#39' ' +
        'then tb_estado_for.est_sigla'
      
        '                                                       end as De' +
        'st_UF,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_natureza_operacao.nop_gera_financeiro,'
      '    tb_forma_pagto.fpg_entrada,'
      '    tb_forma_pagto.fpg_nr_parcelas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_valor_seguro,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      '    tb_nota_fiscal.nf_valor_pis,'
      '    tb_nota_fiscal.nf_valor_cofins'
      'from tb_nota_fiscal'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   left outer join tb_forma_pagto on (tb_nota_fiscal.nf_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_nota_fiscal.nf_forma_pagto' +
        ' = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      '      (tb_nota_fiscal.nf_modelo in ('#39'06'#39', '#39'28'#39', '#39'29'#39'))'
      '    and      '
      '      (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')      '
      '    and'
      '      (select'
      '           Count(tb_nota_fiscal_item.nfi_nota_fiscal)'
      '       from tb_nota_fiscal_item'
      '       where'
      '          (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '       and'
      
        '          (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.' +
        'nf_id)) > 0'
      '   )'
      '   order by tb_nota_fiscal.nf_id')
    Left = 900
    Top = 88
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object StringField3: TStringField
      FieldName = 'NOP_TIPO'
      Origin = 'NOP_TIPO'
      Size = 1
    end
    object StringField4: TStringField
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      Size = 1
    end
    object StringField5: TStringField
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
    object StringField6: TStringField
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      Size = 14
    end
    object StringField7: TStringField
      FieldName = 'DEST_UF'
      Origin = 'DEST_UF'
      Size = 2
    end
    object StringField8: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object StringField9: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object IntegerField3: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object IntegerField4: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField5: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object StringField10: TStringField
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      Size = 44
    end
    object DateField1: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object DateField2: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object BCDField7: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object StringField11: TStringField
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      Size = 1
    end
    object StringField12: TStringField
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      Size = 1
    end
    object IntegerField6: TIntegerField
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
    end
    object BCDField8: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object BCDField9: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object IntegerField7: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object BCDField10: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object BCDField11: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object BCDField12: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object BCDField13: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object BCDField14: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object BCDField15: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object BCDField16: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object BCDField17: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object BCDField18: TBCDField
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      Precision = 18
      Size = 2
    end
    object BCDField19: TBCDField
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoD_RegD101: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_produto_tributo.prdt_pis_cst_sai,'
      '    tb_produto_tributo.prdt_pis_aliq_sai,'
      
        '    sum((tb_cupom_fiscal_item.cfii_valor_total - coalesce(tb_cup' +
        'om_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb_cupom_fi' +
        'scal_item.cfii_acrescimo_rateado, 0)) as total_item,'
      
        '    Sum(Round(((((tb_cupom_fiscal_item.cfii_valor_total - coales' +
        'ce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb' +
        '_cupom_fiscal_item.cfii_acrescimo_rateado, 0)) * coalesce(tb_pro' +
        'duto_tributo.prdt_pis_aliq_sai, 1.65))) /100, 2)) as total_pis'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii' +
        '_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_ite' +
        'm.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      
        '   left outer join tb_produto_tributo on (tb_cupom_fiscal_item.c' +
        'fii_empresa = tb_produto_tributo.prdt_empresa) and (tb_cupom_fis' +
        'cal_item.cfii_produto = tb_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '     (tb_cupom_fiscal_item.cfii_empresa = :rdz_empresa)'
      '   and'
      '     (tb_cupom_fiscal.cfi_ecf = :rdz_ecf)'
      '   and '
      '     (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   and'
      '     (tb_cupom_fiscal.cfi_dt_emissao = :cfi_dt_emissao)'
      '   and'
      '     (tb_cupom_fiscal_item.cfii_situacao <> '#39'C'#39')'
      '   and'
      '     (tb_cupom_fiscal_item.cfii_situacao <> '#39'N'#39')'
      '   )'
      
        ' group by tb_cupom_fiscal_item.cfii_produto, tb_produto_tributo.' +
        'prdt_pis_cst_sai, tb_produto_tributo.prdt_pis_aliq_sai'
      ''
      ''
      '')
    Left = 900
    Top = 137
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RDZ_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFI_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object IntegerField8: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object StringField13: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object BCDField20: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object BCDField21: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_ITEM'
      Origin = 'TOTAL_ITEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object BCDField22: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_PIS'
      Origin = 'TOTAL_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object fdqryBlocoD_RegD105: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_produto_tributo.prdt_confins_cst_sai,'
      '    tb_produto_tributo.prdt_confins_aliq_sai,'
      
        '    sum((tb_cupom_fiscal_item.cfii_valor_total - coalesce(tb_cup' +
        'om_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb_cupom_fi' +
        'scal_item.cfii_acrescimo_rateado, 0)) as total_item,'
      
        '    Sum(Round(((((tb_cupom_fiscal_item.cfii_valor_total - coales' +
        'ce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb' +
        '_cupom_fiscal_item.cfii_acrescimo_rateado, 0)) * coalesce(tb_pro' +
        'duto_tributo.prdt_confins_aliq_sai, 7.6))) /100, 2)) as total_co' +
        'fins'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii' +
        '_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_ite' +
        'm.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      
        '   left outer join tb_produto_tributo on (tb_cupom_fiscal_item.c' +
        'fii_empresa = tb_produto_tributo.prdt_empresa) and (tb_cupom_fis' +
        'cal_item.cfii_produto = tb_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '     (tb_cupom_fiscal_item.cfii_empresa = :rdz_empresa)'
      '   and'
      '     (tb_cupom_fiscal.cfi_ecf = :rdz_ecf)'
      '   and '
      '     (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   and'
      '     (tb_cupom_fiscal.cfi_dt_emissao = :cfi_dt_emissao)'
      '   and'
      '     (tb_cupom_fiscal_item.cfii_situacao <> '#39'C'#39')'
      '   and'
      '     (tb_cupom_fiscal_item.cfii_situacao <> '#39'N'#39')'
      '   )'
      
        ' group by tb_cupom_fiscal_item.cfii_produto, tb_produto_tributo.' +
        'prdt_confins_cst_sai, tb_produto_tributo.prdt_confins_aliq_sai'
      ''
      ''
      '')
    Left = 900
    Top = 187
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RDZ_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFI_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object IntegerField9: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object StringField14: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object BCDField23: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object BCDField24: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_ITEM'
      Origin = 'TOTAL_ITEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object BCDField25: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_COFINS'
      Origin = 'TOTAL_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object fdmF550: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 476
    Top = 378
    object fdqryF550VL_REC_COMP: TCurrencyField
      FieldName = 'VL_REC_COMP'
    end
    object fdqryF550CST_PIS: TStringField
      FieldName = 'CST_PIS'
      Size = 2
    end
    object fdqryF550VL_DESC_PIS: TCurrencyField
      FieldName = 'VL_DESC_PIS'
    end
    object fdqryF550VL_BC_PIS: TCurrencyField
      FieldName = 'VL_BC_PIS'
    end
    object fdqryF550ALIQ_PIS: TCurrencyField
      FieldName = 'ALIQ_PIS'
    end
    object fdqryF550VL_PIS: TCurrencyField
      FieldName = 'VL_PIS'
    end
    object fdqryF550CST_COFINS: TStringField
      FieldName = 'CST_COFINS'
      Size = 2
    end
    object fdqryF550VL_DESC_COFINS: TCurrencyField
      FieldName = 'VL_DESC_COFINS'
    end
    object fdqryF550VL_BC_COFINS: TCurrencyField
      FieldName = 'VL_BC_COFINS'
    end
    object fdqryF550ALIQ_COFINS: TCurrencyField
      FieldName = 'ALIQ_COFINS'
    end
    object fdqryF550VL_COFINS: TCurrencyField
      FieldName = 'VL_COFINS'
    end
    object fdqryF550COD_MOD: TStringField
      FieldName = 'COD_MOD'
      Size = 2
    end
    object fdqryF550CFOP: TStringField
      FieldName = 'CFOP'
      Size = 4
    end
    object fdqryF550COD_CTA: TStringField
      FieldName = 'COD_CTA'
      Size = 60
    end
    object fdqryF550INFO_COMPL: TStringField
      FieldName = 'INFO_COMPL'
      Size = 100
    end
  end
  object fdmM200: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 531
    Top = 378
    object fdqryM200VL_TOT_CONT_NC_1: TCurrencyField
      FieldName = 'VL_TOT_CONT_NC_'
    end
    object fdqryM200VL_TOT_CRED_DESC: TCurrencyField
      FieldName = 'VL_TOT_CRED_DESC'
    end
    object fdqryM200VL_TOT_CRED_DESC_ANT: TCurrencyField
      FieldName = 'VL_TOT_CRED_DESC_ANT'
    end
    object fdqryM200VL_TOT_CONT_NC_DEV: TCurrencyField
      FieldName = 'VL_TOT_CONT_NC_DEV'
    end
    object fdqryM200VL_RET_NC: TCurrencyField
      FieldName = 'VL_RET_NC'
    end
    object fdqryM200VL_OUT_DED_NC: TCurrencyField
      FieldName = 'VL_OUT_DED_NC'
    end
    object fdqryM200VL_CONT_NC_REC: TCurrencyField
      FieldName = 'VL_CONT_NC_REC'
    end
    object fdqryM200VL_TOT_CONT_CUM_PER: TCurrencyField
      FieldName = 'VL_TOT_CONT_CUM_PER'
    end
    object fdqryM200VL_RET_CUM: TCurrencyField
      FieldName = 'VL_RET_CUM'
    end
    object fdqryM200VL_OUT_DED_CUM: TCurrencyField
      FieldName = 'VL_OUT_DED_CUM'
    end
    object fdqryM200VL_CONT_CUM_REC: TCurrencyField
      FieldName = 'VL_CONT_CUM_REC'
    end
    object fdqryM200VL_TOT_CONT_REC: TCurrencyField
      FieldName = 'VL_TOT_CONT_REC'
    end
  end
  object fdmM400: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 691
    Top = 378
    object fdqryM400CST_PIS: TStringField
      FieldName = 'CST_PIS'
      Size = 2
    end
    object fdqryM400VL_TOT_REC: TCurrencyField
      FieldName = 'VL_TOT_REC'
    end
    object fdqryM400COD_CTA: TStringField
      DisplayWidth = 60
      FieldName = 'COD_CTA'
      Size = 60
    end
    object fdqryM400DESC_COMPL: TStringField
      DisplayWidth = 255
      FieldName = 'DESC_COMPL'
      Size = 255
    end
  end
  object fdmM600: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 796
    Top = 378
    object fdqryM600VL_TOT_CONT_NC_PER: TCurrencyField
      FieldName = 'VL_TOT_CONT_NC_PER'
    end
    object fdqryM600VL_TOT_CRED_DESC: TCurrencyField
      FieldName = 'VL_TOT_CRED_DESC'
    end
    object fdqryM600VL_TOT_CRED_DESC_ANT: TCurrencyField
      FieldName = 'VL_TOT_CRED_DESC_ANT'
    end
    object fdqryM600VL_TOT_CONT_NC_DEV: TCurrencyField
      FieldName = 'VL_TOT_CONT_NC_DEV'
    end
    object fdqryM600VL_RET_NC: TCurrencyField
      FieldName = 'VL_RET_NC'
    end
    object fdqryM600VL_OUT_DED_NC: TCurrencyField
      FieldName = 'VL_OUT_DED_NC'
    end
    object fdqryM600VL_CONT_NC_REC: TCurrencyField
      FieldName = 'VL_CONT_NC_REC'
    end
    object fdqryM600VL_TOT_CONT_CUM_PER: TCurrencyField
      FieldName = 'VL_TOT_CONT_CUM_PER'
    end
    object fdqryM600VL_RET_CUM: TCurrencyField
      FieldName = 'VL_RET_CUM'
    end
    object fdqryM600VL_OUT_DED_CUM: TCurrencyField
      FieldName = 'VL_OUT_DED_CUM'
    end
    object fdqryM600VL_CONT_CUM_REC: TCurrencyField
      FieldName = 'VL_CONT_CUM_REC'
    end
    object fdqryM600VL_TOT_CONT_REC: TCurrencyField
      FieldName = 'VL_TOT_CONT_REC'
    end
  end
  object fdmM800: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 948
    Top = 378
    object fdqryM800CST_COFINS: TStringField
      FieldName = 'CST_COFINS'
      Size = 2
    end
    object fdqryM800VL_TOT_REC: TCurrencyField
      FieldName = 'VL_TOT_REC'
    end
    object fdqryM800COD_CTA: TStringField
      FieldName = 'COD_CTA'
      Size = 60
    end
    object fdqryM800DESC_COMPL: TStringField
      FieldName = 'DESC_COMPL'
      Size = 255
    end
  end
  object fdmM205: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 585
    Top = 378
    object fdqryM205NUM_CAMPO: TStringField
      FieldName = 'NUM_CAMPO'
      Size = 2
    end
    object fdqryM205COD_REC: TStringField
      FieldName = 'COD_REC'
      Size = 6
    end
    object fdqryM205VL_DEBITO: TCurrencyField
      FieldName = 'VL_DEBITO'
    end
  end
  object fdmM210: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 638
    Top = 378
    object fdqryM210COD_CONT: TStringField
      FieldName = 'COD_CONT'
      Size = 2
    end
    object fdqryM210VL_REC_BRT: TCurrencyField
      FieldName = 'VL_REC_BRT'
    end
    object fdqryM210VL_BC_CONT: TCurrencyField
      FieldName = 'VL_BC_CONT'
    end
    object fdqryM210ALIQ_PIS: TCurrencyField
      FieldName = 'ALIQ_PIS'
    end
    object fdqryM210QUANT_BC_PIS: TCurrencyField
      FieldName = 'QUANT_BC_PIS'
    end
    object fdqryM210ALIQ_PIS_QUANT: TCurrencyField
      FieldName = 'ALIQ_PIS_QUANT'
    end
    object fdqryM210VL_CONT_APUR: TCurrencyField
      FieldName = 'VL_CONT_APUR'
    end
    object fdqryM210VL_AJUS_ACRES: TCurrencyField
      FieldName = 'VL_AJUS_ACRES'
    end
    object fdqryM210VL_AJUS_REDUC: TCurrencyField
      FieldName = 'VL_AJUS_REDUC'
    end
    object fdqryM210VL_CONT_DIFER: TCurrencyField
      FieldName = 'VL_CONT_DIFER'
    end
    object fdqryM210VL_CONT_DIFER_ANT: TCurrencyField
      FieldName = 'VL_CONT_DIFER_ANT'
    end
    object fdqryM210VL_CONT_PER: TCurrencyField
      FieldName = 'VL_CONT_PER'
    end
  end
  object fdmM605: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 847
    Top = 378
    object fdqryM605NUM_CAMPO: TStringField
      DisplayWidth = 2
      FieldName = 'NUM_CAMPO'
      Size = 2
    end
    object fdqryM605COD_REC: TStringField
      FieldName = 'COD_REC'
      Size = 6
    end
    object fdqryM605VL_DEBITO: TCurrencyField
      FieldName = 'VL_DEBITO'
    end
  end
  object fdmM610: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 897
    Top = 378
    object fdqryM610COD_CONT: TStringField
      FieldName = 'COD_CONT'
      Size = 2
    end
    object fdqryM610VL_REC_BRT: TCurrencyField
      FieldName = 'VL_REC_BRT'
    end
    object fdqryM610VL_BC_CONT: TCurrencyField
      FieldName = 'VL_BC_CONT'
    end
    object fdqryM610ALIQ_COFINS: TCurrencyField
      FieldName = 'ALIQ_COFINS'
    end
    object fdqryM610QUANT_BC_COFINS: TCurrencyField
      FieldName = 'QUANT_BC_COFINS'
    end
    object fdqryM610ALIQ_COFINS_QUANT: TCurrencyField
      FieldName = 'ALIQ_COFINS_QUANT'
    end
    object fdqryM610VL_CONT_APUR: TCurrencyField
      FieldName = 'VL_CONT_APUR'
    end
    object fdqryM610VL_AJUS_ACRES: TCurrencyField
      FieldName = 'VL_AJUS_ACRES'
    end
    object fdqryM610VL_AJUS_REDUC: TCurrencyField
      FieldName = 'VL_AJUS_REDUC'
    end
    object fdqryM610VL_CONT_DIFER: TCurrencyField
      FieldName = 'VL_CONT_DIFER'
    end
    object fdqryM610VL_CONT_DIFER_ANT: TCurrencyField
      FieldName = 'VL_CONT_DIFER_ANT'
    end
    object fdqryM610VL_CONT_PER: TCurrencyField
      FieldName = 'VL_CONT_PER'
    end
  end
  object fdmM410: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 745
    Top = 378
    object fdqryM410NAT_REC: TStringField
      FieldName = 'NAT_REC'
      Size = 3
    end
    object fdqryM410VL_REC: TCurrencyField
      FieldName = 'VL_REC'
    end
    object fdqryM410COD_CTA: TStringField
      FieldName = 'COD_CTA'
      Size = 60
    end
    object fdqryM410DESC_COMPL: TStringField
      FieldName = 'DESC_COMPL'
      Size = 100
    end
  end
  object fdmM810: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 998
    Top = 378
    object fdqryM810NAT_REC: TStringField
      FieldName = 'NAT_REC'
      Size = 3
    end
    object fdqryM810VL_REC: TCurrencyField
      FieldName = 'VL_REC'
    end
    object fdqryM810COD_CTA: TStringField
      FieldName = 'COD_CTA'
      Size = 60
    end
    object fdqryM810DESC_COMPL: TStringField
      FieldName = 'DESC_COMPL'
      Size = 100
    end
  end
  object fdqryF550: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select'
      
        '     coalesce(pis_cst, 0) as nfi_pis_cst,                       ' +
        '                                                                ' +
        ' '
      
        '     coalesce(pis_aliq, 0) as nfi_pis_aliq,                     ' +
        '                                                                ' +
        '      '
      
        '     coalesce(cofins_cst, 0) as nfi_confins_cst,                ' +
        '                                                                ' +
        ' '
      
        '     coalesce(cofins_aliq, 0) as nfi_confins_aliq,              ' +
        '                                                                ' +
        '      '
      
        '     sum(coalesce(valor_total, 0)) as nfi_valor_total,          ' +
        '                                                                ' +
        ' '
      
        '     sum(coalesce(icms_bc, 0)) as nfi_icms_bc,                  ' +
        '                                                                ' +
        ' '
      
        '     sum(coalesce(icms_valor, 0)) as nfi_icms_valor,            ' +
        '                                                                ' +
        ' '
      
        '     sum(coalesce(icms_st_bc, 0)) as nfi_icms_st_bc,            ' +
        '                                                                ' +
        ' '
      
        '     sum(coalesce(icms_st_valor, 0)) as nfi_icms_st_valor       ' +
        '                                                                ' +
        ' '
      
        ' from sp_sped_pis_cofins_cumulativo(:pEmpresa, :DataInicial, :Da' +
        'taFinal, '#39'F550'#39')                                                ' +
        '         '
      
        ' group by nfi_pis_cst,                                          ' +
        '                                                                ' +
        ' '
      '          nfi_pis_aliq,              '
      
        '          nfi_confins_cst,                                      ' +
        '                                                                ' +
        ' '
      '          nfi_confins_aliq          '
      
        ' order by nfi_pis_cst                                           ' +
        '                                                                ' +
        ' ')
    Left = 995
    Top = 88
    ParamData = <
      item
        Name = 'PEMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryF550NFI_PIS_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryF550NFI_PIS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryF550NFI_CONFINS_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryF550NFI_CONFINS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryF550NFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryF550NFI_ICMS_BC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryF550NFI_ICMS_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryF550NFI_ICMS_ST_BC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryF550NFI_ICMS_ST_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryM410: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select'
      '     coalesce(pis_cst, 0) as nfi_pis_cst,'
      '     coalesce(pis_nat_rec, 0) as nfi_pis_nat,'
      '     sum(coalesce(valor_total, 0)) as nfi_valor_total'
      
        ' from sp_sped_pis_cofins_cumulativo(:pEmpresa, :DataInicial, :Da' +
        'taFinal, '#39'M410'#39')                                                ' +
        '         '
      ' group by nfi_pis_cst, nfi_pis_nat'
      ' order by nfi_pis_nat')
    Left = 995
    Top = 137
    ParamData = <
      item
        Name = 'PEMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryM410NFI_PIS_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryM410NFI_PIS_NAT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_PIS_NAT'
      Origin = 'NFI_PIS_NAT'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryM410NFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryM810: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select'
      '     coalesce(cofins_cst, 0) as nfi_cofins_cst,'
      '     coalesce(cofins_nat_rec, 0) as nfi_cofins_nat,'
      '     sum(coalesce(valor_total, 0)) as nfi_valor_total'
      
        ' from sp_sped_pis_cofins_cumulativo(:pEmpresa, :DataInicial, :Da' +
        'taFinal, '#39'M810'#39')                                                ' +
        '         '
      ' group by nfi_cofins_cst, nfi_cofins_nat'
      ' order by nfi_cofins_nat')
    Left = 995
    Top = 187
    ParamData = <
      item
        Name = 'PEMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryM810NFI_COFINS_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_COFINS_CST'
      Origin = 'NFI_COFINS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryM810NFI_COFINS_NAT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_COFINS_NAT'
      Origin = 'NFI_COFINS_NAT'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryM810NFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqry1900: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select'
      '     coalesce(tipo_dcto, 0) as nfi_tipo,'
      '     coalesce(cfop, 0) as nfi_cfop,'
      
        '     coalesce(pis_cst, 0) as nfi_pis_cst,                       ' +
        '                                                                ' +
        '      '
      
        '     coalesce(cofins_cst, 0) as nfi_confins_cst,                ' +
        '                                                                ' +
        '      '
      
        '     sum(coalesce(valor_total, 0)) as nfi_valor_total           ' +
        '                                                                '
      
        ' from sp_sped_pis_cofins_cumulativo(:pEmpresa, :DataInicial, :Da' +
        'taFinal, '#39'1900'#39')'
      ' group by nfi_tipo,'
      '          nfi_cfop,'
      '          nfi_pis_cst,                     '
      '          nfi_confins_cst'
      ' order by nfi_pis_cst')
    Left = 995
    Top = 235
    ParamData = <
      item
        Name = 'PEMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqry1900NFI_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_TIPO'
      Origin = 'NFI_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqry1900NFI_CFOP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqry1900NFI_PIS_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqry1900NFI_CONFINS_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqry1900NFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdm1900: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 1045
    Top = 378
    object fdqry1900CNPJ: TStringField
      FieldName = 'CNPJ'
      Size = 14
    end
    object fdqry1900COD_MOD: TStringField
      FieldName = 'COD_MOD'
      Size = 10
    end
    object fdqry1900SER: TStringField
      FieldName = 'SER'
      Size = 4
    end
    object fdqry1900SUB_SER: TStringField
      FieldName = 'SUB_SER'
    end
    object fdqry1900COD_SIT: TStringField
      FieldName = 'COD_SIT'
      Size = 2
    end
    object fdqry1900VL_TOT_REC: TCurrencyField
      FieldName = 'VL_TOT_REC'
    end
    object fdqry1900QUANT_DOC: TIntegerField
      FieldName = 'QUANT_DOC'
    end
    object fdqry1900CST_PIS: TStringField
      FieldName = 'CST_PIS'
      Size = 2
    end
    object fdqry1900CST_COFINS: TStringField
      FieldName = 'CST_COFINS'
      Size = 2
    end
    object fdqry1900CFOP: TStringField
      FieldName = 'CFOP'
      Size = 10
    end
    object fdqry1900INF_COMPL: TStringField
      FieldName = 'INF_COMPL'
      Size = 255
    end
    object fdqry1900COD_CTA: TStringField
      FieldName = 'COD_CTA'
      Size = 60
    end
  end
  object fdqrySPED_PIS_COFINS_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select'
      '    tb_sped_pis_cofins_config.spcc_empresa,'
      '    tb_sped_pis_cofins_config.spcc_codigo_nfe_emitida,'
      '    tb_sped_pis_cofins_config.spcc_codigo_nfe_recebida,'
      '    tb_sped_pis_cofins_config.spcc_codigo_pis_venda,'
      '    tb_sped_pis_cofins_config.spcc_codigo_cofins_venda,'
      '    tb_sped_pis_cofins_config.spcc_cta_nfe_emitida,'
      '    tb_sped_pis_cofins_config.spcc_cta_nfe_recebida,'
      '    tb_sped_pis_cofins_config.spcc_cta_pis_venda,'
      '    tb_sped_pis_cofins_config.spcc_cta_cofins_venda'
      'from tb_sped_pis_cofins_config'
      'where '
      '   ('
      '      (tb_sped_pis_cofins_config.spcc_empresa = :spcc_empresa)'
      '   )'
      '')
    Left = 224
    Top = 187
    ParamData = <
      item
        Name = 'SPCC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqrySPED_PIS_COFINS_CONFIGSPCC_EMPRESA: TIntegerField
      FieldName = 'SPCC_EMPRESA'
      Origin = 'SPCC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_NFE_EMITIDA: TIntegerField
      FieldName = 'SPCC_CODIGO_NFE_EMITIDA'
      Origin = 'SPCC_CODIGO_NFE_EMITIDA'
    end
    object fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_NFE_RECEBIDA: TIntegerField
      FieldName = 'SPCC_CODIGO_NFE_RECEBIDA'
      Origin = 'SPCC_CODIGO_NFE_RECEBIDA'
    end
    object fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_PIS_VENDA: TIntegerField
      FieldName = 'SPCC_CODIGO_PIS_VENDA'
      Origin = 'SPCC_CODIGO_PIS_VENDA'
    end
    object fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_COFINS_VENDA: TIntegerField
      FieldName = 'SPCC_CODIGO_COFINS_VENDA'
      Origin = 'SPCC_CODIGO_COFINS_VENDA'
    end
    object fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_EMITIDA: TStringField
      FieldName = 'SPCC_CTA_NFE_EMITIDA'
      Origin = 'SPCC_CTA_NFE_EMITIDA'
      Size = 60
    end
    object fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_RECEBIDA: TStringField
      FieldName = 'SPCC_CTA_NFE_RECEBIDA'
      Origin = 'SPCC_CTA_NFE_RECEBIDA'
      Size = 60
    end
    object fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_PIS_VENDA: TStringField
      FieldName = 'SPCC_CTA_PIS_VENDA'
      Origin = 'SPCC_CTA_PIS_VENDA'
      Size = 60
    end
    object fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_COFINS_VENDA: TStringField
      FieldName = 'SPCC_CTA_COFINS_VENDA'
      Origin = 'SPCC_CTA_COFINS_VENDA'
      Size = 60
    end
  end
  object dsSPED_PIS_COFINS_CONFIG: TDataSource
    AutoEdit = False
    DataSet = fdqrySPED_PIS_COFINS_CONFIG
    Left = 224
    Top = 235
  end
  object fdqryBloco0_Reg0500: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select'
      '    tb_sped_pis_cofins_plano_contas.spcp_empresa,'
      '    tb_sped_pis_cofins_plano_contas.spcp_id,'
      '    tb_sped_pis_cofins_plano_contas.spcp_status,'
      '    tb_sped_pis_cofins_plano_contas.spcp_dt_alt,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cod_nat_cc,'
      '    tb_sped_pis_cofins_plano_contas.spcp_ind_cta,'
      '    tb_sped_pis_cofins_plano_contas.spcp_nivel,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cod_cta,'
      '    tb_sped_pis_cofins_plano_contas.spcp_nome_cta,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cod_cta_ref,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cnpj_est'
      'from tb_sped_pis_cofins_plano_contas'
      'where '
      '   ('
      
        '      (tb_sped_pis_cofins_plano_contas.spcp_empresa = :spcp_empr' +
        'esa)'
      '   and'
      '      ((tb_sped_pis_cofins_plano_contas.spcp_status <> '#39'I'#39')'
      '   or'
      '      (tb_sped_pis_cofins_plano_contas.spcp_status is null))'
      '   )'
      'order by tb_sped_pis_cofins_plano_contas.spcp_nome_cta')
    Left = 376
    Top = 378
    ParamData = <
      item
        Name = 'SPCP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBloco0_Reg0500SPCP_EMPRESA: TIntegerField
      FieldName = 'SPCP_EMPRESA'
      Origin = 'SPCP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBloco0_Reg0500SPCP_ID: TIntegerField
      FieldName = 'SPCP_ID'
      Origin = 'SPCP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBloco0_Reg0500SPCP_STATUS: TStringField
      FieldName = 'SPCP_STATUS'
      Origin = 'SPCP_STATUS'
      Size = 1
    end
    object fdqryBloco0_Reg0500SPCP_DT_ALT: TDateField
      FieldName = 'SPCP_DT_ALT'
      Origin = 'SPCP_DT_ALT'
    end
    object fdqryBloco0_Reg0500SPCP_COD_NAT_CC: TStringField
      FieldName = 'SPCP_COD_NAT_CC'
      Origin = 'SPCP_COD_NAT_CC'
      Size = 2
    end
    object fdqryBloco0_Reg0500SPCP_IND_CTA: TStringField
      FieldName = 'SPCP_IND_CTA'
      Origin = 'SPCP_IND_CTA'
      Size = 1
    end
    object fdqryBloco0_Reg0500SPCP_NIVEL: TStringField
      FieldName = 'SPCP_NIVEL'
      Origin = 'SPCP_NIVEL'
      Size = 5
    end
    object fdqryBloco0_Reg0500SPCP_COD_CTA: TStringField
      FieldName = 'SPCP_COD_CTA'
      Origin = 'SPCP_COD_CTA'
      Size = 255
    end
    object fdqryBloco0_Reg0500SPCP_NOME_CTA: TStringField
      FieldName = 'SPCP_NOME_CTA'
      Origin = 'SPCP_NOME_CTA'
      Size = 60
    end
    object fdqryBloco0_Reg0500SPCP_COD_CTA_REF: TStringField
      FieldName = 'SPCP_COD_CTA_REF'
      Origin = 'SPCP_COD_CTA_REF'
      Size = 60
    end
    object fdqryBloco0_Reg0500SPCP_CNPJ_EST: TStringField
      FieldName = 'SPCP_CNPJ_EST'
      Origin = 'SPCP_CNPJ_EST'
      Size = 14
    end
  end
  object fdqryBlocoC_RegC175: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedPisCofins
    SQL.Strings = (
      'select '
      '    (tb_nota_fiscal_item.nfi_cfop) as CFOP,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_total, 0)) as VL' +
        '_OPR,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_desconto, 0)) as' +
        ' VL_DESC,'
      '    (tb_nota_fiscal_item.nfi_pis_cst) AS CST_PIS,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_pis_bc, 0)) as VL_BC_PI' +
        'S,'
      '    (tb_nota_fiscal_item.nfi_pis_aliq) as ALIQ_PIS,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_pis_valor, 0)) as VL_PI' +
        'S,'
      ''
      '    (tb_nota_fiscal_item.nfi_confins_cst) AS CST_COFINS,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_confins_bc, 0)) as VL_B' +
        'C_COFINS,'
      '    (tb_nota_fiscal_item.nfi_confins_aliq) as ALIQ_COFINS,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_confins_valor, 0)) as V' +
        'L_COFINS'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      'where'
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and'
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   '
      'group by CFOP, CST_PIS, ALIQ_PIS, CST_COFINS, ALIQ_COFINS'
      'order by CFOP, CST_PIS, ALIQ_PIS, CST_COFINS, ALIQ_COFINS')
    Left = 504
    Top = 187
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC175CFOP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CFOP'
      Origin = 'CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryBlocoC_RegC175VL_OPR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VL_OPR'
      Origin = 'VL_OPR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryBlocoC_RegC175VL_DESC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VL_DESC'
      Origin = 'VL_DESC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryBlocoC_RegC175CST_PIS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CST_PIS'
      Origin = 'CST_PIS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBlocoC_RegC175VL_BC_PIS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VL_BC_PIS'
      Origin = 'VL_BC_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC175ALIQ_PIS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ALIQ_PIS'
      Origin = 'ALIQ_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC175VL_PIS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VL_PIS'
      Origin = 'VL_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC175CST_COFINS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CST_COFINS'
      Origin = 'CST_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryBlocoC_RegC175VL_BC_COFINS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VL_BC_COFINS'
      Origin = 'VL_BC_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC175ALIQ_COFINS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ALIQ_COFINS'
      Origin = 'ALIQ_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC175VL_COFINS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VL_COFINS'
      Origin = 'VL_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
end
