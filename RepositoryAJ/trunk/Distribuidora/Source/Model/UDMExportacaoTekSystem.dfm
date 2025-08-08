object DMExportacaoTekSystem: TDMExportacaoTekSystem
  OldCreateOrder = False
  Height = 499
  Width = 786
  object fdtrnsExportacaoTK: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 32
  end
  object fdqryLISTA_EXPORTACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select '
      '    tb_exportacao_tek_system.ets_empresa,'
      '    tb_exportacao_tek_system.ets_id,'
      '    tb_exportacao_tek_system.ets_data_inicial,'
      '    tb_exportacao_tek_system.ets_data_final,'
      '    tb_exportacao_tek_system.ets_data_geracao,'
      '    tb_exportacao_tek_system.ets_usuario,'
      '    tb_exportacao_tek_system.ets_caminho,    '
      '    tb_exportacao_tek_system.ets_situacao,'
      '    tb_usuario.usu_nome'
      'from tb_exportacao_tek_system'
      
        '   left outer join tb_usuario on (tb_exportacao_tek_system.ets_u' +
        'suario = tb_usuario.usu_id)'
      'where'
      '  ('
      '     (tb_exportacao_tek_system.ets_empresa = :pets_empresa)'
      '   and'
      '     (tb_exportacao_tek_system.ets_arquivo = '#39'N'#39')'
      '  )'
      'Order by tb_exportacao_tek_system.ets_id desc')
    Left = 72
    Top = 112
    ParamData = <
      item
        Name = 'PETS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_EXPORTACAOETS_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'ETS_EMPRESA'
      Origin = 'ETS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EXPORTACAOETS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ETS_ID'
      Origin = 'ETS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EXPORTACAOETS_DATA_INICIAL: TDateField
      DisplayLabel = 'Data Inicial'
      FieldName = 'ETS_DATA_INICIAL'
      Origin = 'ETS_DATA_INICIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EXPORTACAOETS_DATA_FINAL: TDateField
      DisplayLabel = 'Data Final'
      FieldName = 'ETS_DATA_FINAL'
      Origin = 'ETS_DATA_FINAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EXPORTACAOETS_DATA_GERACAO: TSQLTimeStampField
      DisplayLabel = 'Dt. Gera'#231#227'o'
      FieldName = 'ETS_DATA_GERACAO'
      Origin = 'ETS_DATA_GERACAO'
    end
    object fdqryLISTA_EXPORTACAOETS_USUARIO: TIntegerField
      DisplayLabel = 'C'#243'd. Usu'#225'rio'
      FieldName = 'ETS_USUARIO'
      Origin = 'ETS_USUARIO'
    end
    object fdqryLISTA_EXPORTACAOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_EXPORTACAOETS_CAMINHO: TStringField
      DisplayLabel = 'Caminho do Arquivo'
      FieldName = 'ETS_CAMINHO'
      Origin = 'ETS_CAMINHO'
      Size = 255
    end
    object fdqryLISTA_EXPORTACAOETS_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'ETS_SITUACAO'
      Origin = 'ETS_SITUACAO'
      Size = 1
    end
  end
  object dsLISTA_EXPORTACAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_EXPORTACAO
    Left = 72
    Top = 161
  end
  object fdqryTB_EXPORTACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select '
      '    tb_exportacao_tek_system.ets_empresa,'
      '    tb_exportacao_tek_system.ets_id,'
      '    tb_exportacao_tek_system.ets_data_inicial,'
      '    tb_exportacao_tek_system.ets_data_final,'
      '    tb_exportacao_tek_system.ets_data_geracao,'
      '    tb_exportacao_tek_system.ets_usuario,'
      '    tb_exportacao_tek_system.ets_caminho,    '
      '    tb_exportacao_tek_system.ets_tipo,'
      '    tb_exportacao_tek_system.ets_arquivo,'
      '    tb_exportacao_tek_system.ets_situacao'
      'from tb_exportacao_tek_system   '
      'where'
      '  ('
      '     (tb_exportacao_tek_system.ets_empresa = :pets_empresa)'
      '   and'
      '     (tb_exportacao_tek_system.ets_id = :pets_id)'
      '  )')
    Left = 224
    Top = 112
    ParamData = <
      item
        Name = 'PETS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PETS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_EXPORTACAOETS_EMPRESA: TIntegerField
      FieldName = 'ETS_EMPRESA'
      Origin = 'ETS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EXPORTACAOETS_ID: TIntegerField
      FieldName = 'ETS_ID'
      Origin = 'ETS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EXPORTACAOETS_DATA_INICIAL: TDateField
      FieldName = 'ETS_DATA_INICIAL'
      Origin = 'ETS_DATA_INICIAL'
      Required = True
    end
    object fdqryTB_EXPORTACAOETS_DATA_FINAL: TDateField
      FieldName = 'ETS_DATA_FINAL'
      Origin = 'ETS_DATA_FINAL'
      Required = True
    end
    object fdqryTB_EXPORTACAOETS_DATA_GERACAO: TSQLTimeStampField
      FieldName = 'ETS_DATA_GERACAO'
      Origin = 'ETS_DATA_GERACAO'
    end
    object fdqryTB_EXPORTACAOETS_USUARIO: TIntegerField
      FieldName = 'ETS_USUARIO'
      Origin = 'ETS_USUARIO'
    end
    object fdqryTB_EXPORTACAOETS_CAMINHO: TStringField
      FieldName = 'ETS_CAMINHO'
      Origin = 'ETS_CAMINHO'
      Size = 255
    end
    object fdqryTB_EXPORTACAOETS_TIPO: TStringField
      FieldName = 'ETS_TIPO'
      Origin = 'ETS_TIPO'
      Size = 1
    end
    object fdqryTB_EXPORTACAOETS_ARQUIVO: TStringField
      FieldName = 'ETS_ARQUIVO'
      Origin = 'ETS_ARQUIVO'
      Size = 1
    end
    object fdqryTB_EXPORTACAOETS_SITUACAO: TStringField
      FieldName = 'ETS_SITUACAO'
      Origin = 'ETS_SITUACAO'
      Size = 1
    end
  end
  object dsTB_EXPORTACAO: TDataSource
    DataSet = fdqryTB_EXPORTACAO
    Left = 224
    Top = 161
  end
  object fdqryLISTA_PRODUTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select distinct '
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_cod_barras,'
      '    tb_produto_tributo.prdt_tipo_produto,'
      '    tb_ncm.ncm_codigo,'
      '    tb_ncm.ncm_genero,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto_tributo.prdt_icms_aliq,'
      '    tb_produto_tributo.prdt_ipi_aliq,'
      '    tb_produto_tributo.prdt_icms_cst,'
      '    tb_produto_tributo.prdt_icms_origem,'
      '    tb_produto_tributo.prdt_pis_cst_ent,'
      '    tb_produto_tributo.prdt_confins_cst_ent'
      'from tb_produto'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      
        '   left outer join tb_ncm on (tb_produto.prd_ncm = tb_ncm.ncm_co' +
        'digo)'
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
      
        '                            left outer join tb_nota_fiscal_nfe o' +
        'n (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) a' +
        'nd (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal)'
      '                            where'
      
        '                              (tb_nota_fiscal_item.nfi_empresa =' +
        ' :prd_empresa)'
      '                            and'
      
        '                              (tb_nota_fiscal.nf_dt_emissao betw' +
        'een :data_inicial and :data_final)'
      '                            and'
      
        '                              ((tb_nota_fiscal_nfe.nfe_cod_retor' +
        'no <> 101)'
      '                            or'
      
        '                              (tb_nota_fiscal_nfe.nfe_cod_retorn' +
        'o is null))'
      '                          )'
      '   )'
      '  '
      '')
    Left = 72
    Top = 256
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
    object fdqryLISTA_PRODUTOSPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
    end
    object fdqryLISTA_PRODUTOSPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTOSPRD_COD_BARRAS: TStringField
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryLISTA_PRODUTOSPRDT_TIPO_PRODUTO: TStringField
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      Size = 2
    end
    object fdqryLISTA_PRODUTOSNCM_GENERO: TStringField
      FieldName = 'NCM_GENERO'
      Origin = 'NCM_GENERO'
      Size = 2
    end
    object fdqryLISTA_PRODUTOSPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_PRODUTOSPRDT_ICMS_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOSNCM_CODIGO: TStringField
      FieldName = 'NCM_CODIGO'
      Origin = 'NCM_CODIGO'
      Size = 8
    end
    object fdqryLISTA_PRODUTOSPRDT_IPI_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_IPI_ALIQ'
      Origin = 'PRDT_IPI_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOSPRDT_ICMS_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOSPRDT_PIS_CST_ENT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOSPRDT_CONFINS_CST_ENT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Origin = 'PRDT_CONFINS_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOSPRDT_ICMS_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_ORIGEM'
      Origin = 'PRDT_ICMS_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object fdqryLISTA_PARTICIPANTES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select'
      '    distinct'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_id'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_id'
      
        '                                                         end as ' +
        'Dest_Id,'
      ''
      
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
        #39' then tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_cnpj_cpf'
      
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
        'Dest_Cod_Municipio,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_cep'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_cep'
      
        '                                                         end as ' +
        'Dest_CEP,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_telefone'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_telefone'
      
        '                                                         end as ' +
        'Dest_Telefone,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cidade.cid_nome'
      
        '                                                         when '#39'F' +
        #39' then tb_cidade_for.cid_nome'
      
        '                                                         end as ' +
        'cid_nome,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_estado.est_sigla'
      
        '                                                         when '#39'F' +
        #39' then tb_estado_for.est_sigla'
      
        '                                                         end as ' +
        'est_sigla'
      'from tb_nota_fiscal'
      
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
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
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
      'order by tb_nota_fiscal.nf_id')
    Left = 72
    Top = 208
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
    object fdqryLISTA_PARTICIPANTESDEST_ID: TIntegerField
      FieldName = 'DEST_ID'
      Origin = 'DEST_ID'
    end
    object fdqryLISTA_PARTICIPANTESDEST_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_NOME'
      Origin = 'DEST_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PARTICIPANTESDEST_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_TIPO_PESSOA'
      Origin = 'DEST_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PARTICIPANTESDEST_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_PARTICIPANTESDEST_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_IE_RG'
      Origin = 'DEST_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_PARTICIPANTESDEST_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_ENDERECO'
      Origin = 'DEST_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PARTICIPANTESDEST_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_COMPLEMENTO'
      Origin = 'DEST_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PARTICIPANTESDEST_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_NUMERO'
      Origin = 'DEST_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_PARTICIPANTESDEST_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_BAIRRO'
      Origin = 'DEST_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_PARTICIPANTESDEST_COD_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_COD_MUNICIPIO'
      Origin = 'DEST_COD_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_PARTICIPANTESNOP_DESTINATARIO_REMETENTE: TStringField
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
    object fdqryLISTA_PARTICIPANTESDEST_CEP: TStringField
      FieldName = 'DEST_CEP'
      Origin = 'DEST_CEP'
      Size = 10
    end
    object fdqryLISTA_PARTICIPANTESDEST_TELEFONE: TStringField
      FieldName = 'DEST_TELEFONE'
      Origin = 'DEST_TELEFONE'
    end
    object fdqryLISTA_PARTICIPANTESCID_NOME: TStringField
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryLISTA_PARTICIPANTESEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
  end
  object fdqryLISTA_NF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_empresa,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_subserie,'
      '    tb_nota_fiscal.nf_finalidade,'
      '    tb_nota_fiscal.nf_numero,'
      
        '    case tb_nota_fiscal.nf_entrada_saida when '#39'E'#39' then tb_nota_f' +
        'iscal.nf_dt_emissao'
      
        '                                         when '#39'S'#39' then tb_nota_f' +
        'iscal.nf_data_saida'
      '    end as nf_data_entrada_saida,'
      
        '    case tb_nota_fiscal.nf_entrada_saida when '#39'E'#39' then tb_nota_f' +
        'iscal.nf_data_saida'
      
        '                                         when '#39'S'#39' then tb_nota_f' +
        'iscal.nf_dt_emissao'
      '    end as nf_dt_emissao,'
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
      '    tb_nota_fiscal_nfe.nfe_caminho_pdf,'
      '    tb_nota_fiscal_nfe.nfe_cod_retorno,'
      '    case tb_cliente.cli_regime when '#39'1'#39' then '#39'ME'#39
      '                               when '#39'2'#39' then '#39'EPP'#39
      '    end as nf_regime_destinatario,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_rsocial_nome'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_rsocial_nome'
      
        '                                                         end as ' +
        'nf_nome_destinatario,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'nf_cnpj_cpf_destinatario,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_ie_rg'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_ie_rg'
      
        '                                                         end as ' +
        'nf_ie_rg_destinatario,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_tipo_pessoa'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_tipo_pessoa'
      
        '                                                         end as ' +
        'nf_tipo_destinatario, '
      ''
      '    '
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_endereco'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_endereco'
      
        '                                                         end as ' +
        'nf_endereco_destinatario,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_bairro'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_bairro'
      
        '                                                         end as ' +
        'nf_bairro_destinatario,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cidade_cli.cid_nome'
      
        '                                                         when '#39'F' +
        #39' then tb_cidade_for.cid_nome'
      
        '                                                         end as ' +
        'nf_cidade_destinatario,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_estado_cli.est_sigla'
      
        '                                                         when '#39'F' +
        #39' then tb_estado_for.est_sigla'
      
        '                                                         end as ' +
        'nf_uf_estado_destinatario,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cidade_cli.cid_codigo_municipio'
      
        '                                                         when '#39'F' +
        #39' then tb_cidade_for.cid_codigo_municipio'
      
        '                                                         end as ' +
        'nf_cod_cidade_destinatario,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_cep'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_cep'
      
        '                                                         end as ' +
        'nf_cep_destinatario,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_telefone'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_telefone'
      
        '                                                         end as ' +
        'nf_telefone_destinatario,'
      ''
      '    case tb_nota_fiscal.nf_entrada_saida when '#39'E'#39' then '#39'N'#39
      '                                         when '#39'S'#39' then '#39#39
      '    end as nf_classificacao_destinatario,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_natureza_operacao.nop_descricao_nf,'
      '    (select first 1'
      '        tb_nota_fiscal_item.nfi_cfop'
      '    from tb_nota_fiscal_item'
      '    where '
      
        '          (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_e' +
        'mpresa)'
      '       and '
      
        '          (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.' +
        'nf_id)'
      '      ) as nop_cfop,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_transportador.transp_rsocial_nome,'
      '    tb_transportador.transp_cpf_cnpj,'
      '    tb_transportador.transp_placa,'
      '    tb_transportador.transp_placa_uf,'
      '    tb_transportador.transp_tipo_pessoa,'
      '    tb_transportador.transp_ie_rg,'
      '    tb_transportador.transp_endereco,'
      '    tb_transportador.transp_bairro,'
      '    (tb_cidade_tra.cid_nome) as transp_cid_nome,'
      '    (tb_cidade_tra.cid_codigo_municipio) as transp_cid_codigo,'
      '    (tb_estado_tra.est_sigla) as transp_est_sigla,'
      '    tb_transportador.transp_cep,'
      '    tb_transportador.transp_telefone,'
      '    tb_forma_pagto.fpg_nota_fiscal'
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   left outer join tb_forma_pagto on (tb_nota_fiscal.nf_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_nota_fiscal.nf_forma_pagto' +
        ' = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_transportador on (tb_nota_fiscal.nf_transp' +
        'ortador = tb_transportador.transp_id)'
      
        '   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_ci' +
        'dade = tb_cidade_cli.cid_id)'
      
        '   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid' +
        '_estado = tb_estado_cli.est_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_cliente.cli_ci' +
        'dade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      
        '   left outer join tb_cidade tb_cidade_tra on (tb_transportador.' +
        'transp_cidade = tb_cidade_tra.cid_id)'
      
        '   left outer join tb_estado tb_estado_tra on (tb_cidade_tra.cid' +
        '_estado = tb_estado_tra.est_id)'
      'where'
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   )'
      
        'order by tb_nota_fiscal.nf_entrada_saida desc, nf_dt_emissao, tb' +
        '_nota_fiscal.nf_id  ')
    Left = 424
    Top = 64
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
    object fdqryLISTA_NFNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFNF_ENTRADA_SAIDA: TStringField
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryLISTA_NFNF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryLISTA_NFNF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryLISTA_NFNF_SUBSERIE: TStringField
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryLISTA_NFNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryLISTA_NFNF_DATA_ENTRADA_SAIDA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DATA_ENTRADA_SAIDA'
      Origin = 'NF_DATA_ENTRADA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFNF_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryLISTA_NFNF_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_NFNF_PEDIDO_VENDA: TIntegerField
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryLISTA_NFNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryLISTA_NFNF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryLISTA_NFNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryLISTA_NFNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryLISTA_NFNF_VOLUME: TIntegerField
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryLISTA_NFNF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryLISTA_NFNF_MARCA: TStringField
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqryLISTA_NFNF_NUMERACAO: TStringField
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqryLISTA_NFNF_PESO_LIQUIDO: TBCDField
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NFNF_PESO_BRUTO: TBCDField
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NFNF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryLISTA_NFNF_PLACA: TStringField
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqryLISTA_NFNF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryLISTA_NFNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryLISTA_NFNF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryLISTA_NFNF_VALOR_BC_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFNFE_CAMINHO_PDF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NFNF_NOME_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NOME_DESTINATARIO'
      Origin = 'NF_NOME_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NFNF_CNPJ_CPF_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_CNPJ_CPF_DESTINATARIO'
      Origin = 'NF_CNPJ_CPF_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_NFNF_IE_RG_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_IE_RG_DESTINATARIO'
      Origin = 'NF_IE_RG_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_NFNF_TIPO_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_TIPO_DESTINATARIO'
      Origin = 'NF_TIPO_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NFNF_REGIME_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_REGIME_DESTINATARIO'
      Origin = 'NF_REGIME_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryLISTA_NFNF_ENDERECO_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_ENDERECO_DESTINATARIO'
      Origin = 'NF_ENDERECO_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NFNF_BAIRRO_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_BAIRRO_DESTINATARIO'
      Origin = 'NF_BAIRRO_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_NFNF_CIDADE_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_CIDADE_DESTINATARIO'
      Origin = 'NF_CIDADE_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_NFNF_UF_ESTADO_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_UF_ESTADO_DESTINATARIO'
      Origin = 'NF_UF_ESTADO_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NFNF_COD_CIDADE_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_COD_CIDADE_DESTINATARIO'
      Origin = 'NF_COD_CIDADE_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_NFNF_CEP_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_CEP_DESTINATARIO'
      Origin = 'NF_CEP_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_NFNF_TELEFONE_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_TELEFONE_DESTINATARIO'
      Origin = 'NF_TELEFONE_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFNF_CLASSIFICACAO_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_CLASSIFICACAO_DESTINATARIO'
      Origin = 'NF_CLASSIFICACAO_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_NFNF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryLISTA_NFNOP_DESCRICAO_NF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NFNOP_CFOP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NFTRANSP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryLISTA_NFTRANSP_CPF_CNPJ: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_CPF_CNPJ'
      Origin = 'TRANSP_CPF_CNPJ'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_NFTRANSP_PLACA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_PLACA'
      Origin = 'TRANSP_PLACA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryLISTA_NFTRANSP_PLACA_UF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_PLACA_UF'
      Origin = 'TRANSP_PLACA_UF'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NFTRANSP_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_TIPO_PESSOA'
      Origin = 'TRANSP_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_NFTRANSP_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_IE_RG'
      Origin = 'TRANSP_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_NFTRANSP_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_ENDERECO'
      Origin = 'TRANSP_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NFTRANSP_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_BAIRRO'
      Origin = 'TRANSP_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 40
    end
    object fdqryLISTA_NFTRANSP_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_CEP'
      Origin = 'TRANSP_CEP'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryLISTA_NFTRANSP_CID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_NFTRANSP_CID_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_CID_CODIGO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_NFTRANSP_EST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NFTRANSP_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_TELEFONE'
      Origin = 'TRANSP_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFNOP_EMITIR_RECEBER: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NFNFE_COD_RETORNO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd Retorno'
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryLISTA_NFFPG_NOTA_FISCAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_NOTA_FISCAL'
      Origin = 'FPG_NOTA_FISCAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object fdqryLISTA_NF_INF_COMPL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select'
      
        '    case tb_nota_fiscal.nf_entrada_saida when '#39'E'#39' then tb_nota_f' +
        'iscal.nf_data_saida'
      
        '                                         when '#39'S'#39' then tb_nota_f' +
        'iscal.nf_dt_emissao'
      '    end as nf_dt_emissao,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_dados_adicionais,'
      '    tb_nota_fiscal.nf_dados_fiscais,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'nf_cnpj_cpf_destinatario,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_especie,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_subserie,'
      '    coalesce(tb_nota_fiscal.nf_valor_fcp, 0) as nf_valor_fcp,'
      
        '    coalesce(tb_nota_fiscal.nf_valor_icms_uf_origem, 0) as nf_va' +
        'lor_icms_uf_origem,'
      
        '    coalesce(tb_nota_fiscal.nf_valor_icms_uf_dest, 0) as nf_valo' +
        'r_icms_uf_dest,'
      '    tb_natureza_operacao.nop_cfop'
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      'where'
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_id = :nf_id)'
      '   )')
    Left = 424
    Top = 112
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NF_INF_COMPLNF_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NF_INF_COMPLNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryLISTA_NF_INF_COMPLNF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryLISTA_NF_INF_COMPLNFE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqryLISTA_NF_INF_COMPLNF_CNPJ_CPF_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_CNPJ_CPF_DESTINATARIO'
      Origin = 'NF_CNPJ_CPF_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_NF_INF_COMPLNF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_INF_COMPLNF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryLISTA_NF_INF_COMPLNF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryLISTA_NF_INF_COMPLNF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryLISTA_NF_INF_COMPLNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NF_INF_COMPLNF_SUBSERIE: TStringField
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryLISTA_NF_INF_COMPLNOP_CFOP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NF_INF_COMPLNF_DADOS_FISCAIS: TBlobField
      DisplayLabel = 'Dados Fiscais'
      FieldName = 'NF_DADOS_FISCAIS'
      Origin = 'NF_DADOS_FISCAIS'
    end
    object fdqryLISTA_NF_INF_COMPLNF_VALOR_FCP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NF_VALOR_FCP'
      Origin = 'NF_VALOR_FCP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_INF_COMPLNF_VALOR_ICMS_UF_ORIGEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NF_VALOR_ICMS_UF_ORIGEM'
      Origin = 'NF_VALOR_ICMS_UF_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_INF_COMPLNF_VALOR_ICMS_UF_DEST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NF_VALOR_ICMS_UF_DEST'
      Origin = 'NF_VALOR_ICMS_UF_DEST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_NF_DETALHES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    tb_nota_fiscal_item.nfi_icms_cst,'
      '    tb_nota_fiscal_item.nfi_icms_aliq,'
      '    tb_nota_fiscal_item.nfi_ipi_aliq,'
      '    Sum(tb_nota_fiscal_item.nfi_valor_total) as valor_contabil,'
      '    tb_nota_fiscal_item.nfi_icms_red_bc,'
      '    Sum(tb_nota_fiscal_item.nfi_icms_bc) as base_calculo_icms,'
      '    Sum(tb_nota_fiscal_item.nfi_icms_valor) as valor_icms,'
      
        '    Sum(tb_nota_fiscal_item.nfi_icms_st_bc) as base_substituicao' +
        ','
      '    Sum(tb_nota_fiscal_item.nfi_icms_st_valor) as valor_icms_st,'
      '    Sum(tb_nota_fiscal_item.nfi_ipi_valor) as valor_ipi,'
      '    Sum(tb_nota_fiscal_item.nfi_pis_bc) as base_pis,'
      '    Sum(tb_nota_fiscal_item.nfi_pis_valor) as valor_pis,'
      '    Sum(tb_nota_fiscal_item.nfi_confins_bc) as base_cofins,'
      '    Sum(tb_nota_fiscal_item.nfi_confins_valor) as valor_cofins'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      'where'
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nf_id)'
      '   )'
      'group by tb_nota_fiscal_item.nfi_cfop,'
      '         tb_nota_fiscal_item.nfi_icms_cst,'
      '         tb_nota_fiscal_item.nfi_icms_aliq,'
      '         tb_nota_fiscal_item.nfi_icms_red_bc,'
      '         tb_nota_fiscal_item.nfi_ipi_aliq')
    Left = 424
    Top = 161
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NF_DETALHESNFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryLISTA_NF_DETALHESNFI_ICMS_CST: TStringField
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryLISTA_NF_DETALHESNFI_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_DETALHESVALOR_CONTABIL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_CONTABIL'
      Origin = 'VALOR_CONTABIL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NF_DETALHESNFI_ICMS_RED_BC: TBCDField
      FieldName = 'NFI_ICMS_RED_BC'
      Origin = 'NFI_ICMS_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_DETALHESBASE_CALCULO_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'BASE_CALCULO_ICMS'
      Origin = 'BASE_CALCULO_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_DETALHESVALOR_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ICMS'
      Origin = 'VALOR_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_DETALHESBASE_SUBSTITUICAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'BASE_SUBSTITUICAO'
      Origin = 'BASE_SUBSTITUICAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_DETALHESVALOR_ICMS_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ICMS_ST'
      Origin = 'VALOR_ICMS_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_DETALHESVALOR_IPI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_IPI'
      Origin = 'VALOR_IPI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_DETALHESBASE_PIS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'BASE_PIS'
      Origin = 'BASE_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_DETALHESVALOR_PIS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_PIS'
      Origin = 'VALOR_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_DETALHESBASE_COFINS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'BASE_COFINS'
      Origin = 'BASE_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_DETALHESVALOR_COFINS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_COFINS'
      Origin = 'VALOR_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_DETALHESNFI_IPI_ALIQ: TBCDField
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_NF_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select'
      
        '    case tb_nota_fiscal.nf_entrada_saida when '#39'E'#39' then tb_nota_f' +
        'iscal.nf_data_saida'
      
        '                                         when '#39'S'#39' then tb_nota_f' +
        'iscal.nf_dt_emissao'
      '    end as nf_dt_emissao,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_especie,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_subserie,'
      '    tb_nota_fiscal.nf_numero,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'nf_cnpj_cpf_destinatario,'
      '    tb_nota_fiscal_item.nfi_cfop,    '
      
        '    case tb_natureza_operacao.nop_movimenta_estoque when '#39'S'#39' the' +
        'n '#39'0'#39
      
        '                                                    when '#39'N'#39' the' +
        'n '#39'1'#39
      
        '                                                    end as nfi_m' +
        'ovimenta_estoque,'
      '    tb_nota_fiscal_item.nfi_sequencia,'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_descricao,'
      '    tb_nota_fiscal_item.nfi_icms_cst,'
      '    tb_nota_fiscal_item.nfi_ncm,'
      '    tb_nota_fiscal_item.nfi_unidade,'
      '    tb_nota_fiscal_item.nfi_quantidade,'
      '    tb_nota_fiscal_item.nfi_valor_unitario,'
      '    tb_nota_fiscal_item.nfi_valor_sub_total,'
      '    tb_nota_fiscal_item.nfi_valor_desconto,'
      '    tb_nota_fiscal_item.nfi_valor_total,'
      '    tb_nota_fiscal_item.nfi_icms_red_bc,'
      '    tb_nota_fiscal_item.nfi_icms_bc,'
      '    tb_nota_fiscal_item.nfi_icms_aliq,'
      '    tb_nota_fiscal_item.nfi_icms_valor,'
      '    tb_nota_fiscal_item.nfi_valor_despesas,'
      '    tb_nota_fiscal_item.nfi_ipi_aliq,'
      '    tb_nota_fiscal_item.nfi_ipi_valor,'
      '    tb_nota_fiscal_item.nfi_icms_st_bc,'
      '    tb_nota_fiscal_item.nfi_icms_st_aliq,'
      '    tb_nota_fiscal_item.nfi_icms_st_valor,'
      '    tb_nota_fiscal_item.nfi_ipi_cst,'
      '    tb_nota_fiscal_item.nfi_pis_cst,'
      '    tb_nota_fiscal_item.nfi_pis_bc,'
      '    tb_nota_fiscal_item.nfi_pis_aliq,'
      '    tb_nota_fiscal_item.nfi_pis_valor,'
      '    tb_nota_fiscal_item.nfi_confins_cst,'
      '    tb_nota_fiscal_item.nfi_confins_bc,'
      '    tb_nota_fiscal_item.nfi_confins_aliq,'
      '    tb_nota_fiscal_item.nfi_confins_valor,'
      '    tb_nota_fiscal_item.nfi_icms_valor_uf_dest, '
      '    tb_produto_tributo.prdt_tipo_produto,'
      '    tb_produto_tributo.prdt_icms_csosn    '
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empres' +
        'a = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_nota_fiscal_item.nf' +
        'i_empresa = tb_produto_tributo.prdt_empresa) and (tb_nota_fiscal' +
        '_item.nfi_produto = tb_produto_tributo.prdt_produto)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      'where'
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nf_id)'
      '   )')
    Left = 424
    Top = 208
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NF_ITENSNF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryLISTA_NF_ITENSNF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryLISTA_NF_ITENSNF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryLISTA_NF_ITENSNF_SUBSERIE: TStringField
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryLISTA_NF_ITENSNF_CNPJ_CPF_DESTINATARIO: TStringField
      FieldName = 'NF_CNPJ_CPF_DESTINATARIO'
      Origin = 'NF_CNPJ_CPF_DESTINATARIO'
      Size = 14
    end
    object fdqryLISTA_NF_ITENSNFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryLISTA_NF_ITENSNFI_SEQUENCIA: TIntegerField
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NF_ITENSNFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryLISTA_NF_ITENSNFI_DESCRICAO: TStringField
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_NF_ITENSNFI_ICMS_CST: TStringField
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryLISTA_NF_ITENSNFI_NCM: TStringField
      FieldName = 'NFI_NCM'
      Origin = 'NFI_NCM'
      Size = 8
    end
    object fdqryLISTA_NF_ITENSNFI_UNIDADE: TStringField
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_NF_ITENSNFI_QUANTIDADE: TFMTBCDField
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NF_ITENSNFI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_NF_ITENSNFI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_NF_ITENSNFI_VALOR_DESCONTO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryLISTA_NF_ITENSNFI_VALOR_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_NF_ITENSNFI_ICMS_RED_BC: TBCDField
      FieldName = 'NFI_ICMS_RED_BC'
      Origin = 'NFI_ICMS_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_ICMS_BC: TBCDField
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_ICMS_VALOR: TBCDField
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_VALOR_DESPESAS: TBCDField
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      Precision = 18
    end
    object fdqryLISTA_NF_ITENSNFI_IPI_ALIQ: TBCDField
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_IPI_VALOR: TBCDField
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_ICMS_ST_BC: TBCDField
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_ICMS_ST_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_ICMS_ST_VALOR: TBCDField
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_IPI_CST: TStringField
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_PIS_CST: TStringField
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_PIS_BC: TBCDField
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_PIS_ALIQ: TBCDField
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_PIS_VALOR: TBCDField
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_CONFINS_CST: TStringField
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_CONFINS_BC: TBCDField
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_CONFINS_ALIQ: TBCDField
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_CONFINS_VALOR: TBCDField
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITENSPRDT_ICMS_CSOSN: TStringField
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_NF_ITENSNFI_MOVIMENTA_ESTOQUE: TStringField
      FieldName = 'NFI_MOVIMENTA_ESTOQUE'
      Origin = 'NFI_MOVIMENTA_ESTOQUE'
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_NF_ITENSPRDT_TIPO_PRODUTO: TStringField
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      Size = 2
    end
    object fdqryLISTA_NF_ITENSNFI_ICMS_VALOR_UF_DEST: TBCDField
      FieldName = 'NFI_ICMS_VALOR_UF_DEST'
      Origin = 'NFI_ICMS_VALOR_UF_DEST'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_NF_PAGTO_ENT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_documento,'
      
        '    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento' +
        '.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acresc' +
        'imo, 0)) as VALOR_DOCUMENTO'
      'from tb_nota_fiscal'
      
        '   left outer join tb_pagamento on (tb_nota_fiscal.nf_empresa = ' +
        'tb_pagamento.pag_empresa) and (tb_nota_fiscal.nf_id = tb_pagamen' +
        'to.pag_id_origem)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_pagamento.pag_origem = '#39'NF.REC'#39')'
      '   and '
      '      (tb_nota_fiscal.nf_id = :nf_id)'
      '   )'
      'order by tb_pagamento.pag_dt_vencimento')
    Left = 424
    Top = 256
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NF_PAGTO_ENTPAG_DT_EMISSAO: TDateField
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqryLISTA_NF_PAGTO_ENTPAG_DT_VENCIMENTO: TDateField
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryLISTA_NF_PAGTO_ENTPAG_DOCUMENTO: TStringField
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryLISTA_NF_PAGTO_ENTVALOR_DOCUMENTO: TBCDField
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_TRANSP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select'
      '    distinct'
      '    tb_transportador.transp_cpf_cnpj,'
      '    tb_transportador.transp_ie_rg,'
      '    tb_transportador.transp_rsocial_nome,'
      '    tb_transportador.transp_endereco,'
      '    tb_transportador.transp_bairro,'
      '    tb_cidade_trans.cid_nome as trans_cid_nome,'
      '    tb_estado_trans.est_sigla as trans_est_sigla,'
      
        '    tb_cidade_trans.cid_codigo_municipio as trans_cid_cod_munici' +
        'pio,'
      '    tb_transportador.transp_cep,'
      '    tb_transportador.transp_telefone,'
      '    tb_transportador.transp_numero,'
      '    tb_transportador.transp_complemento'
      'from tb_nota_fiscal'
      
        '   left outer join tb_transportador on (tb_nota_fiscal.nf_empres' +
        'a = tb_transportador.transp_empresa) and (tb_nota_fiscal.nf_tran' +
        'sportador = tb_transportador.transp_id)'
      
        '   left outer join tb_cidade tb_cidade_trans on (tb_transportado' +
        'r.transp_cidade = tb_cidade_trans.cid_id)'
      
        '   left outer join tb_estado tb_estado_trans on (tb_cidade_trans' +
        '.cid_estado = tb_estado_trans.est_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      '      (select'
      '            Count(tb_nota_fiscal_item.nfi_nota_fiscal)'
      '        from tb_nota_fiscal_item'
      '        where'
      '           (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '           and'
      
        '           (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal' +
        '.nf_id)'
      '      ) > 0'
      '   )'
      'order by tb_nota_fiscal.nf_id')
    Left = 72
    Top = 312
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
    object fdqryLISTA_TRANSPTRANSP_CPF_CNPJ: TStringField
      FieldName = 'TRANSP_CPF_CNPJ'
      Origin = 'TRANSP_CPF_CNPJ'
      Size = 14
    end
    object fdqryLISTA_TRANSPTRANSP_IE_RG: TStringField
      FieldName = 'TRANSP_IE_RG'
      Origin = 'TRANSP_IE_RG'
      Size = 18
    end
    object fdqryLISTA_TRANSPTRANSP_RSOCIAL_NOME: TStringField
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      Size = 150
    end
    object fdqryLISTA_TRANSPTRANSP_ENDERECO: TStringField
      FieldName = 'TRANSP_ENDERECO'
      Origin = 'TRANSP_ENDERECO'
      Size = 200
    end
    object fdqryLISTA_TRANSPTRANSP_BAIRRO: TStringField
      FieldName = 'TRANSP_BAIRRO'
      Origin = 'TRANSP_BAIRRO'
      Size = 40
    end
    object fdqryLISTA_TRANSPTRANS_CID_NOME: TStringField
      FieldName = 'TRANS_CID_NOME'
      Origin = 'TRANS_CID_NOME'
      Size = 80
    end
    object fdqryLISTA_TRANSPTRANS_EST_SIGLA: TStringField
      FieldName = 'TRANS_EST_SIGLA'
      Origin = 'TRANS_EST_SIGLA'
      Size = 2
    end
    object fdqryLISTA_TRANSPTRANS_CID_COD_MUNICIPIO: TStringField
      FieldName = 'TRANS_CID_COD_MUNICIPIO'
      Origin = 'TRANS_CID_COD_MUNICIPIO'
      Size = 10
    end
    object fdqryLISTA_TRANSPTRANSP_CEP: TStringField
      FieldName = 'TRANSP_CEP'
      Origin = 'TRANSP_CEP'
      FixedChar = True
      Size = 8
    end
    object fdqryLISTA_TRANSPTRANSP_TELEFONE: TStringField
      FieldName = 'TRANSP_TELEFONE'
      Origin = 'TRANSP_TELEFONE'
    end
    object fdqryLISTA_TRANSPTRANSP_NUMERO: TStringField
      FieldName = 'TRANSP_NUMERO'
      Origin = 'TRANSP_NUMERO'
      Size = 10
    end
    object fdqryLISTA_TRANSPTRANSP_COMPLEMENTO: TStringField
      FieldName = 'TRANSP_COMPLEMENTO'
      Origin = 'TRANSP_COMPLEMENTO'
      Size = 40
    end
  end
  object fdqryLISTA_INUTILIZADA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_nfe_inut.nfein_empresa,'
      '    tb_nota_fiscal_nfe_inut.nfein_nr_inicial,'
      '    tb_nota_fiscal_nfe_inut.nfein_nr_final,'
      '    tb_nota_fiscal_nfe_inut.nfein_dt_inutilizacao,'
      '    tb_nota_fiscal_nfe_inut.nfein_dt_lancamento,'
      '    tb_nota_fiscal_nfe_inut.nfein_justificativa'
      'from tb_nota_fiscal_nfe_inut'
      'where '
      '   ('
      '      (tb_nota_fiscal_nfe_inut.nfein_empresa = :nf_empresa)'
      '   and '
      
        '      (tb_nota_fiscal_nfe_inut.nfein_dt_inutilizacao between :da' +
        'ta_inicial and :data_final)'
      '   )')
    Left = 424
    Top = 352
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
    object fdqryLISTA_INUTILIZADANFEIN_EMPRESA: TIntegerField
      FieldName = 'NFEIN_EMPRESA'
      Origin = 'NFEIN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INUTILIZADANFEIN_NR_INICIAL: TIntegerField
      FieldName = 'NFEIN_NR_INICIAL'
      Origin = 'NFEIN_NR_INICIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INUTILIZADANFEIN_NR_FINAL: TIntegerField
      FieldName = 'NFEIN_NR_FINAL'
      Origin = 'NFEIN_NR_FINAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INUTILIZADANFEIN_DT_INUTILIZACAO: TDateField
      FieldName = 'NFEIN_DT_INUTILIZACAO'
      Origin = 'NFEIN_DT_INUTILIZACAO'
    end
    object fdqryLISTA_INUTILIZADANFEIN_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NFEIN_DT_LANCAMENTO'
      Origin = 'NFEIN_DT_LANCAMENTO'
    end
    object fdqryLISTA_INUTILIZADANFEIN_JUSTIFICATIVA: TStringField
      FieldName = 'NFEIN_JUSTIFICATIVA'
      Origin = 'NFEIN_JUSTIFICATIVA'
      Size = 100
    end
  end
  object fdqryLISTA_NF_PAGTO_SAI: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_documento,'
      
        '    (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebim' +
        'ento.rec_valor_desconto, 0) + coalesce(tb_recebimento.rec_valor_' +
        'acrescimo, 0)) as VALOR_DOCUMENTO'
      'from tb_recebimento'
      'where'
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      ('
      '          ((tb_recebimento.rec_nota_fiscal = :rec_nota_fiscal)'
      '          and '
      '          (tb_recebimento.rec_status <> '#39'CN'#39'))'
      '        or'
      '          ('
      '            (tb_recebimento.rec_nota_fiscal is null)'
      '          and'
      '            (tb_recebimento.rec_origem = :origem)'
      '          and'
      '            (tb_recebimento.rec_id_origem = :id_origem)'
      '          and'
      '            (tb_recebimento.rec_status <> '#39'CN'#39')'
      '           )'
      '       )'
      '   )'
      'order by tb_recebimento.rec_dt_vencimento')
    Left = 424
    Top = 302
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 30
      end
      item
        Name = 'ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NF_PAGTO_SAIREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_NF_PAGTO_SAIREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_NF_PAGTO_SAIREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_NF_PAGTO_SAIVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
end
