object DMCTe: TDMCTe
  Height = 417
  Width = 721
  object ACBrCTe: TACBrCTe
    MAIL = ACBrMailCTe
    Configuracoes.Geral.SSLLib = libCustom
    Configuracoes.Geral.SSLCryptLib = cryWinCrypt
    Configuracoes.Geral.SSLHttpLib = httpWinHttp
    Configuracoes.Geral.SSLXmlSignLib = xsNone
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.ValidarDigest = False
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'SP'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.RespTec.IdCSRT = 0
    DACTE = ACBrCTeDACTEFR
    Left = 72
    Top = 32
  end
  object ACBrCTeDACTEFR: TACBrCTeDACTEFR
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
    ACBrCTE = ACBrCTe
    ImprimirHoraSaida = False
    TipoDACTE = tiSemGeracao
    TamanhoPapel = tpA4
    Cancelada = False
    ExibeResumoCanhoto = False
    EPECEnviado = False
    ImprimeDescPorc = False
    EspessuraBorda = 1
    Left = 168
    Top = 32
  end
  object fdqryTB_CTE: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    tb_conhecimento_transp.cte_empresa,'
      '    tb_conhecimento_transp.cte_id,'
      '    tb_conhecimento_transp.cte_status,'
      '    tb_conhecimento_transp.cte_emitir_receber,'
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
      '    tb_conhecimento_transp.cte_observacao,'
      '    tb_conhecimento_transp.cte_valor_total,'
      '    tb_conhecimento_transp.cte_valor_carga,'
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
      '    tb_conhecimento_transp.cte_fcp_valor,  '
      '    tb_conhecimento_transp.cte_rntrc,  '
      '    tb_conhecimento_transp.cte_prod_pred,  '
      '    tb_conhecimento_transp.cte_out_cat,  '
      '    tb_conhecimento_transp.cte_veiculo,  '
      '    tb_conhecimento_transp.cte_seguradora,'
      '    tb_conhecimento_transp.cte_seg_nome,'
      '    tb_conhecimento_transp.cte_seg_cnpj,'
      '    tb_conhecimento_transp.cte_seg_apolice,'
      '    tb_conhecimento_transp.cte_seg_averbacao,'
      '    tb_conhecimento_transp.cte_seg_resp,'
      '    tb_empresa.emp_id,'
      '    tb_empresa.emp_fantasia,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_cnpj,'
      '    tb_empresa.emp_ie,'
      '    tb_empresa.emp_endereco,'
      '    tb_empresa.emp_complemento,'
      '    tb_empresa.emp_numero,'
      '    tb_empresa.emp_bairro,'
      '    tb_empresa.emp_cidade,'
      '    tb_empresa.emp_cep,'
      '    tb_empresa.emp_telefone,'
      '    tb_empresa.emp_crt,'
      '    tb_empresa.emp_tipo,'
      '    tb_empresa.emp_versao_ibpt,'
      '    tb_empresa.emp_tipo_empresa,'
      '    tb_cidade.cid_nome,'
      '    tb_cidade.cid_codigo_municipio,'
      '    tb_estado.est_sigla,'
      '    tb_conhecimento_transp_cte.cte_conhec_transp,'
      '    tb_conhecimento_transp_cte.cte_chave_acesso,'
      '    tb_conhecimento_transp_cte.cte_protocolo_aut,'
      '    tb_conhecimento_transp_cte.cte_recibo,'
      '    tb_conhecimento_transp_cte.cte_data_hora_trans,'
      '    tb_conhecimento_transp_cte.cte_cod_retorno,'
      '    tb_conhecimento_transp_cte.cte_msg_retorno,'
      '    tb_conhecimento_transp_cte.cte_caminho_pdf,'
      '    tb_conhecimento_transp_cte.cte_caminho_xml,'
      '    tb_conhecimento_transp_cte.cte_caminho_xml_canc,'
      '    tb_conhecimento_transp_cte.cte_caminho_xml_aut,'
      '    tb_conhecimento_transp_cte.cte_data_hora_canc,'
      '    tb_conhecimento_transp_cte.cte_protocolo_canc,'
      '    tb_conhecimento_transp_cte.cte_motivo_cancelamento,'
      '    tb_conhecimento_transp_cte.cte_usuario,'
      '    tb_conhecimento_transp_cte.cte_usuario_cancel,'
      '    tb_conhecimento_transp_cte.cte_ambiente,'
      '    tb_conhecimento_transp_cte.cte_forma_emissao,'
      '    tb_conhecimento_transp_cte.cte_caminho_xml_cce,'
      '    tb_conhecimento_transp_cte.cte_data_hora_cce,'
      '    tb_conhecimento_transp_cte.cte_protocolo_cce,'
      '    tb_conhecimento_transp_cte.cte_sequencia_cce,'
      '    tb_conhecimento_transp_cte.cte_xml,'
      '    tb_conhecimento_transp_cte.cte_lote,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_email,'
      '    tb_cidade_cli.cid_nome as cli_cidade_nome,'
      '    tb_cidade_cli.cid_codigo_municipio as cli_cod_municipio,'
      '    tb_estado_cli.est_sigla as cli_uf'
      'from tb_conhecimento_transp'
      
        '   inner join tb_empresa on (tb_conhecimento_transp.cte_empresa ' +
        '= tb_empresa.emp_id)'
      
        '   inner join tb_cidade on (tb_empresa.emp_cidade = tb_cidade.ci' +
        'd_id)'
      
        '   inner join tb_estado on (tb_cidade.cid_estado = tb_estado.est' +
        '_id)'
      
        '   left outer join tb_conhecimento_transp_cte on (tb_conheciment' +
        'o_transp.cte_empresa = tb_conhecimento_transp_cte.cte_empresa) a' +
        'nd (tb_conhecimento_transp.cte_id = tb_conhecimento_transp_cte.c' +
        'te_conhec_transp)'
      
        '   left outer join tb_cliente on (tb_conhecimento_transp.cte_emp' +
        'resa = tb_cliente.cli_empresa) and (tb_conhecimento_transp.cte_t' +
        'omardor = tb_cliente.cli_id)'
      
        '   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_ci' +
        'dade = tb_cidade_cli.cid_id)'
      
        '   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid' +
        '_estado = tb_estado_cli.est_id)'
      'where '
      '   ('
      '      (tb_conhecimento_transp.cte_empresa = :cte_empresa)'
      '   and '
      '      (tb_conhecimento_transp.cte_id = :cte_id)'
      '   )')
    Left = 72
    Top = 128
    ParamData = <
      item
        Name = 'CTE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTE_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CTECTE_EMPRESA: TIntegerField
      FieldName = 'CTE_EMPRESA'
      Origin = 'CTE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CTECTE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTE_ID'
      Origin = 'CTE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CTECTE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTE_STATUS'
      Origin = 'CTE_STATUS'
      Size = 1
    end
    object fdqryTB_CTECTE_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'CTE_MODELO'
      Origin = 'CTE_MODELO'
      Size = 2
    end
    object fdqryTB_CTECTE_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'CTE_SERIE'
      Origin = 'CTE_SERIE'
    end
    object fdqryTB_CTECTE_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CTE_NUMERO'
      Origin = 'CTE_NUMERO'
    end
    object fdqryTB_CTECTE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CTE_DT_EMISSAO'
      Origin = 'CTE_DT_EMISSAO'
    end
    object fdqryTB_CTECTE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'CTE_DT_LANCAMENTO'
      Origin = 'CTE_DT_LANCAMENTO'
    end
    object fdqryTB_CTECTE_TIPO: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'CTE_TIPO'
      Origin = 'CTE_TIPO'
    end
    object fdqryTB_CTECTE_MODALIDADE: TIntegerField
      DisplayLabel = 'Modalidade'
      FieldName = 'CTE_MODALIDADE'
      Origin = 'CTE_MODALIDADE'
    end
    object fdqryTB_CTECTE_REMETENTE: TIntegerField
      DisplayLabel = 'Remetente'
      FieldName = 'CTE_REMETENTE'
      Origin = 'CTE_REMETENTE'
    end
    object fdqryTB_CTECTE_DESTINATARIO: TIntegerField
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'CTE_DESTINATARIO'
      Origin = 'CTE_DESTINATARIO'
    end
    object fdqryTB_CTECTE_IND_TOMADOR: TIntegerField
      DisplayLabel = 'Ind. Tomador'
      FieldName = 'CTE_IND_TOMADOR'
      Origin = 'CTE_IND_TOMADOR'
    end
    object fdqryTB_CTECTE_TOMARDOR: TIntegerField
      DisplayLabel = 'Tomador'
      FieldName = 'CTE_TOMARDOR'
      Origin = 'CTE_TOMARDOR'
    end
    object fdqryTB_CTECTE_IND_LOTACAO: TIntegerField
      DisplayLabel = 'Ind. Lota'#231#227'o'
      FieldName = 'CTE_IND_LOTACAO'
      Origin = 'CTE_IND_LOTACAO'
    end
    object fdqryTB_CTECTE_TIPO_SERV: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'CTE_TIPO_SERV'
      Origin = 'CTE_TIPO_SERV'
    end
    object fdqryTB_CTECTE_CIDADE_EMIT: TIntegerField
      DisplayLabel = 'Cidade Emitente'
      FieldName = 'CTE_CIDADE_EMIT'
      Origin = 'CTE_CIDADE_EMIT'
    end
    object fdqryTB_CTECTE_COD_MUN_EMIT: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Emitente'
      FieldName = 'CTE_COD_MUN_EMIT'
      Origin = 'CTE_COD_MUN_EMIT'
      Size = 10
    end
    object fdqryTB_CTECTE_DESC_CIDADE_EMIT: TStringField
      DisplayLabel = 'Nome Cidade Emitente'
      FieldName = 'CTE_DESC_CIDADE_EMIT'
      Origin = 'CTE_DESC_CIDADE_EMIT'
      Size = 60
    end
    object fdqryTB_CTECTE_UF_EMIT: TStringField
      DisplayLabel = 'UF Emitente'
      FieldName = 'CTE_UF_EMIT'
      Origin = 'CTE_UF_EMIT'
      Size = 2
    end
    object fdqryTB_CTECTE_CIDADE_ORIG: TIntegerField
      DisplayLabel = 'Cidade Inicio '
      FieldName = 'CTE_CIDADE_ORIG'
      Origin = 'CTE_CIDADE_ORIG'
    end
    object fdqryTB_CTECTE_COD_MUN_ORIG: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Inicio'
      FieldName = 'CTE_COD_MUN_ORIG'
      Origin = 'CTE_COD_MUN_ORIG'
      Size = 10
    end
    object fdqryTB_CTECTE_DESC_CIDADE_ORIG: TStringField
      DisplayLabel = 'Nome Cidade Inicio '
      FieldName = 'CTE_DESC_CIDADE_ORIG'
      Origin = 'CTE_DESC_CIDADE_ORIG'
      Size = 60
    end
    object fdqryTB_CTECTE_UF_ORIG: TStringField
      DisplayLabel = 'UF Inicio '
      FieldName = 'CTE_UF_ORIG'
      Origin = 'CTE_UF_ORIG'
      Size = 2
    end
    object fdqryTB_CTECTE_CIDADE_DEST: TIntegerField
      DisplayLabel = 'Cidade Destino'
      FieldName = 'CTE_CIDADE_DEST'
      Origin = 'CTE_CIDADE_DEST'
    end
    object fdqryTB_CTECTE_COD_MUN_DEST: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Destino'
      FieldName = 'CTE_COD_MUN_DEST'
      Origin = 'CTE_COD_MUN_DEST'
      Size = 10
    end
    object fdqryTB_CTECTE_DESC_CIDADE_DEST: TStringField
      DisplayLabel = 'Nome Cidade Destino'
      FieldName = 'CTE_DESC_CIDADE_DEST'
      Origin = 'CTE_DESC_CIDADE_DEST'
      Size = 60
    end
    object fdqryTB_CTECTE_UF_DEST: TStringField
      DisplayLabel = 'UF Destino'
      FieldName = 'CTE_UF_DEST'
      Origin = 'CTE_UF_DEST'
      Size = 2
    end
    object fdqryTB_CTECTE_RETIRA: TIntegerField
      DisplayLabel = 'Retira'
      FieldName = 'CTE_RETIRA'
      Origin = 'CTE_RETIRA'
    end
    object fdqryTB_CTECTE_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza de Opera'#231#227'o'
      FieldName = 'CTE_NATUREZA_OPERACAO'
      Origin = 'CTE_NATUREZA_OPERACAO'
    end
    object fdqryTB_CTECTE_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'CTE_CFOP'
      Origin = 'CTE_CFOP'
      Size = 4
    end
    object fdqryTB_CTECTE_DESC_NAT_OP: TStringField
      DisplayLabel = 'Descric'#227'o Natureza Opera'#231#227'o'
      FieldName = 'CTE_DESC_NAT_OP'
      Origin = 'CTE_DESC_NAT_OP'
      Size = 100
    end
    object fdqryTB_CTEEMP_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTEEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryTB_CTEEMP_RAZAO_SOCIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryTB_CTEEMP_CNPJ: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryTB_CTEEMP_IE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryTB_CTEEMP_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_ENDERECO'
      Origin = 'EMP_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryTB_CTEEMP_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_COMPLEMENTO'
      Origin = 'EMP_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTEEMP_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_NUMERO'
      Origin = 'EMP_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryTB_CTEEMP_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_BAIRRO'
      Origin = 'EMP_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_CTEEMP_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_CIDADE'
      Origin = 'EMP_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTEEMP_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_CEP'
      Origin = 'EMP_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryTB_CTEEMP_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_TELEFONE'
      Origin = 'EMP_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTEEMP_CRT: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_CRT'
      Origin = 'EMP_CRT'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTEEMP_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_TIPO'
      Origin = 'EMP_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryTB_CTEEMP_VERSAO_IBPT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_VERSAO_IBPT'
      Origin = 'EMP_VERSAO_IBPT'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_CTEEMP_TIPO_EMPRESA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_TIPO_EMPRESA'
      Origin = 'EMP_TIPO_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryTB_CTECID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryTB_CTECID_CODIGO_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryTB_CTEEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryTB_CTECTE_EXPEDIDOR: TIntegerField
      DisplayLabel = 'Expedidor'
      FieldName = 'CTE_EXPEDIDOR'
      Origin = 'CTE_EXPEDIDOR'
    end
    object fdqryTB_CTECTE_RECEBEDOR: TIntegerField
      DisplayLabel = 'Recebedor'
      FieldName = 'CTE_RECEBEDOR'
      Origin = 'CTE_RECEBEDOR'
    end
    object fdqryTB_CTECTE_CONHEC_TRANSP: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_CONHEC_TRANSP'
      Origin = 'CTE_CONHEC_TRANSP'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECTE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_CHAVE_ACESSO'
      Origin = 'CTE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqryTB_CTECTE_PROTOCOLO_AUT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_PROTOCOLO_AUT'
      Origin = 'CTE_PROTOCOLO_AUT'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_CTECTE_RECIBO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_RECIBO'
      Origin = 'CTE_RECIBO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_CTECTE_DATA_HORA_TRANS: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_DATA_HORA_TRANS'
      Origin = 'CTE_DATA_HORA_TRANS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECTE_COD_RETORNO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_COD_RETORNO'
      Origin = 'CTE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECTE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_MSG_RETORNO'
      Origin = 'CTE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryTB_CTECTE_CAMINHO_PDF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_CAMINHO_PDF'
      Origin = 'CTE_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryTB_CTECTE_CAMINHO_XML: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_CAMINHO_XML'
      Origin = 'CTE_CAMINHO_XML'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryTB_CTECTE_CAMINHO_XML_CANC: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_CAMINHO_XML_CANC'
      Origin = 'CTE_CAMINHO_XML_CANC'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryTB_CTECTE_CAMINHO_XML_AUT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_CAMINHO_XML_AUT'
      Origin = 'CTE_CAMINHO_XML_AUT'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryTB_CTECTE_DATA_HORA_CANC: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_DATA_HORA_CANC'
      Origin = 'CTE_DATA_HORA_CANC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECTE_PROTOCOLO_CANC: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_PROTOCOLO_CANC'
      Origin = 'CTE_PROTOCOLO_CANC'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_CTECTE_MOTIVO_CANCELAMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_MOTIVO_CANCELAMENTO'
      Origin = 'CTE_MOTIVO_CANCELAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryTB_CTECTE_USUARIO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_USUARIO'
      Origin = 'CTE_USUARIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECTE_USUARIO_CANCEL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_USUARIO_CANCEL'
      Origin = 'CTE_USUARIO_CANCEL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECTE_AMBIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_AMBIENTE'
      Origin = 'CTE_AMBIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECTE_FORMA_EMISSAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_FORMA_EMISSAO'
      Origin = 'CTE_FORMA_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECTE_CAMINHO_XML_CCE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_CAMINHO_XML_CCE'
      Origin = 'CTE_CAMINHO_XML_CCE'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryTB_CTECTE_DATA_HORA_CCE: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_DATA_HORA_CCE'
      Origin = 'CTE_DATA_HORA_CCE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECTE_PROTOCOLO_CCE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_PROTOCOLO_CCE'
      Origin = 'CTE_PROTOCOLO_CCE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_CTECTE_SEQUENCIA_CCE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_SEQUENCIA_CCE'
      Origin = 'CTE_SEQUENCIA_CCE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECTE_XML: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_XML'
      Origin = 'CTE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECTE_LOTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_LOTE'
      Origin = 'CTE_LOTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECTE_EMITIR_RECEBER: TStringField
      FieldName = 'CTE_EMITIR_RECEBER'
      Origin = 'CTE_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryTB_CTECTE_OBSERVACAO: TBlobField
      FieldName = 'CTE_OBSERVACAO'
      Origin = 'CTE_OBSERVACAO'
    end
    object fdqryTB_CTECTE_VALOR_TOTAL: TBCDField
      FieldName = 'CTE_VALOR_TOTAL'
      Origin = 'CTE_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_VALOR_RECEBER: TBCDField
      FieldName = 'CTE_VALOR_RECEBER'
      Origin = 'CTE_VALOR_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_CST: TStringField
      FieldName = 'CTE_ICMS_CST'
      Origin = 'CTE_ICMS_CST'
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_BC: TBCDField
      FieldName = 'CTE_ICMS_BC'
      Origin = 'CTE_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_ALIQ: TBCDField
      FieldName = 'CTE_ICMS_ALIQ'
      Origin = 'CTE_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_VALOR: TBCDField
      FieldName = 'CTE_ICMS_VALOR'
      Origin = 'CTE_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_RED_ALIQ: TBCDField
      FieldName = 'CTE_ICMS_RED_ALIQ'
      Origin = 'CTE_ICMS_RED_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_CRED_ALIQ: TBCDField
      FieldName = 'CTE_ICMS_CRED_ALIQ'
      Origin = 'CTE_ICMS_CRED_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_CRED_VALOR: TBCDField
      FieldName = 'CTE_ICMS_CRED_VALOR'
      Origin = 'CTE_ICMS_CRED_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_BC_DEST: TBCDField
      FieldName = 'CTE_ICMS_BC_DEST'
      Origin = 'CTE_ICMS_BC_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_ALIQ_DEST: TBCDField
      FieldName = 'CTE_ICMS_ALIQ_DEST'
      Origin = 'CTE_ICMS_ALIQ_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_ALIQ_INTER: TBCDField
      FieldName = 'CTE_ICMS_ALIQ_INTER'
      Origin = 'CTE_ICMS_ALIQ_INTER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_PARTILHA: TBCDField
      FieldName = 'CTE_ICMS_PARTILHA'
      Origin = 'CTE_ICMS_PARTILHA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_VALOR_DEST: TBCDField
      FieldName = 'CTE_ICMS_VALOR_DEST'
      Origin = 'CTE_ICMS_VALOR_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_VALOR_ORIGEM: TBCDField
      FieldName = 'CTE_ICMS_VALOR_ORIGEM'
      Origin = 'CTE_ICMS_VALOR_ORIGEM'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_FCP_ALIQ: TBCDField
      FieldName = 'CTE_FCP_ALIQ'
      Origin = 'CTE_FCP_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_FCP_VALOR: TBCDField
      FieldName = 'CTE_FCP_VALOR'
      Origin = 'CTE_FCP_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECLI_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECLI_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryTB_CTECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryTB_CTECLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryTB_CTECLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryTB_CTECLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryTB_CTECLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryTB_CTECLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryTB_CTECLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_CTECLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_CTECLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryTB_CTECLI_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_CTECLI_CIDADE_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CIDADE_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryTB_CTECLI_COD_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COD_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryTB_CTECLI_UF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_UF'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryTB_CTECTE_ICMS_VALOR_DIFAL: TBCDField
      FieldName = 'CTE_ICMS_VALOR_DIFAL'
      Origin = 'CTE_ICMS_VALOR_DIFAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_RNTRC: TStringField
      FieldName = 'CTE_RNTRC'
      Origin = 'CTE_RNTRC'
      Size = 8
    end
    object fdqryTB_CTECTE_VEICULO: TIntegerField
      FieldName = 'CTE_VEICULO'
      Origin = 'CTE_VEICULO'
    end
    object fdqryTB_CTECTE_PROD_PRED: TStringField
      DisplayLabel = 'Produto Predominante'
      FieldName = 'CTE_PROD_PRED'
      Origin = 'CTE_PROD_PRED'
      Size = 60
    end
    object fdqryTB_CTECTE_OUT_CAT: TStringField
      DisplayLabel = 'Outras Caract'#233'risticas'
      FieldName = 'CTE_OUT_CAT'
      Origin = 'CTE_OUT_CAT'
      Size = 30
    end
    object fdqryTB_CTECTE_VALOR_CARGA: TBCDField
      DisplayLabel = 'Valor Carga'
      FieldName = 'CTE_VALOR_CARGA'
      Origin = 'CTE_VALOR_CARGA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CTECTE_SEGURADORA: TIntegerField
      FieldName = 'CTE_SEGURADORA'
      Origin = 'CTE_SEGURADORA'
    end
    object fdqryTB_CTECTE_SEG_NOME: TStringField
      FieldName = 'CTE_SEG_NOME'
      Origin = 'CTE_SEG_NOME'
      Size = 100
    end
    object fdqryTB_CTECTE_SEG_CNPJ: TStringField
      FieldName = 'CTE_SEG_CNPJ'
      Origin = 'CTE_SEG_CNPJ'
      Size = 14
    end
    object fdqryTB_CTECTE_SEG_APOLICE: TStringField
      FieldName = 'CTE_SEG_APOLICE'
      Origin = 'CTE_SEG_APOLICE'
    end
    object fdqryTB_CTECTE_SEG_AVERBACAO: TStringField
      FieldName = 'CTE_SEG_AVERBACAO'
      Origin = 'CTE_SEG_AVERBACAO'
      Size = 10
    end
    object fdqryTB_CTECTE_SEG_RESP: TIntegerField
      FieldName = 'CTE_SEG_RESP'
      Origin = 'CTE_SEG_RESP'
    end
  end
  object fdqryTB_CTE_PESSOA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_pessoas.ctp_id,'
      '    tb_conhecimento_transp_pessoas.ctp_cnpj_cpf,'
      '    tb_conhecimento_transp_pessoas.ctp_nome,'
      '    tb_conhecimento_transp_pessoas.ctp_fantasia,'
      '    tb_conhecimento_transp_pessoas.ctp_ie,'
      '    tb_conhecimento_transp_pessoas.ctp_telefone,'
      '    tb_conhecimento_transp_pessoas.ctp_isuf,'
      '    tb_conhecimento_transp_pessoas.ctp_endereco,'
      '    tb_conhecimento_transp_pessoas.ctp_numero,'
      '    tb_conhecimento_transp_pessoas.ctp_complemento,'
      '    tb_conhecimento_transp_pessoas.ctp_bairro,'
      '    tb_conhecimento_transp_pessoas.ctp_cod_municipio,'
      '    tb_conhecimento_transp_pessoas.ctp_cidade,'
      '    tb_conhecimento_transp_pessoas.ctp_cidade_nome,'
      '    tb_conhecimento_transp_pessoas.ctp_cep,'
      '    tb_conhecimento_transp_pessoas.ctp_uf,'
      '    tb_conhecimento_transp_pessoas.ctp_cod_pais,'
      '    tb_conhecimento_transp_pessoas.ctp_nome_pais,'
      '    tb_conhecimento_transp_pessoas.ctp_email'
      'from tb_conhecimento_transp_pessoas'
      'where '
      '   ('
      '      (tb_conhecimento_transp_pessoas.ctp_id = :ctp_id)'
      '   )')
    Left = 200
    Top = 128
    ParamData = <
      item
        Name = 'CTP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CTE_PESSOACTP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTP_ID'
      Origin = 'CTP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CTE_PESSOACTP_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'CTP_CNPJ_CPF'
      Origin = 'CTP_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_CTE_PESSOACTP_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'CTP_NOME'
      Origin = 'CTP_NOME'
      Size = 60
    end
    object fdqryTB_CTE_PESSOACTP_FANTASIA: TStringField
      FieldName = 'CTP_FANTASIA'
      Origin = 'CTP_FANTASIA'
      Size = 60
    end
    object fdqryTB_CTE_PESSOACTP_IE: TStringField
      DisplayLabel = 'IE'
      FieldName = 'CTP_IE'
      Origin = 'CTP_IE'
      Size = 18
    end
    object fdqryTB_CTE_PESSOACTP_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'CTP_TELEFONE'
      Origin = 'CTP_TELEFONE'
      Size = 14
    end
    object fdqryTB_CTE_PESSOACTP_ISUF: TStringField
      DisplayLabel = 'ISUF'
      FieldName = 'CTP_ISUF'
      Origin = 'CTP_ISUF'
      Size = 10
    end
    object fdqryTB_CTE_PESSOACTP_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'CTP_ENDERECO'
      Origin = 'CTP_ENDERECO'
      Size = 100
    end
    object fdqryTB_CTE_PESSOACTP_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CTP_NUMERO'
      Origin = 'CTP_NUMERO'
      Size = 10
    end
    object fdqryTB_CTE_PESSOACTP_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'CTP_COMPLEMENTO'
      Origin = 'CTP_COMPLEMENTO'
      Size = 60
    end
    object fdqryTB_CTE_PESSOACTP_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'CTP_BAIRRO'
      Origin = 'CTP_BAIRRO'
      Size = 60
    end
    object fdqryTB_CTE_PESSOACTP_COD_MUNICIPIO: TIntegerField
      DisplayLabel = 'C'#243'digo Munic'#237'pio'
      FieldName = 'CTP_COD_MUNICIPIO'
      Origin = 'CTP_COD_MUNICIPIO'
    end
    object fdqryTB_CTE_PESSOACTP_CEP: TStringField
      DisplayLabel = 'Cep'
      FieldName = 'CTP_CEP'
      Origin = 'CTP_CEP'
      Size = 10
    end
    object fdqryTB_CTE_PESSOACTP_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'CTP_UF'
      Origin = 'CTP_UF'
      Size = 2
    end
    object fdqryTB_CTE_PESSOACTP_COD_PAIS: TIntegerField
      DisplayLabel = 'C'#243'd Pa'#237's'
      FieldName = 'CTP_COD_PAIS'
      Origin = 'CTP_COD_PAIS'
    end
    object fdqryTB_CTE_PESSOACTP_NOME_PAIS: TStringField
      DisplayLabel = 'Pa'#237's'
      FieldName = 'CTP_NOME_PAIS'
      Origin = 'CTP_NOME_PAIS'
      Size = 60
    end
    object fdqryTB_CTE_PESSOACTP_EMAIL: TStringField
      DisplayLabel = 'Email'
      FieldName = 'CTP_EMAIL'
      Origin = 'CTP_EMAIL'
      Size = 60
    end
    object fdqryTB_CTE_PESSOACTP_CIDADE: TIntegerField
      FieldName = 'CTP_CIDADE'
      Origin = 'CTP_CIDADE'
    end
    object fdqryTB_CTE_PESSOACTP_CIDADE_NOME: TStringField
      FieldName = 'CTP_CIDADE_NOME'
      Origin = 'CTP_CIDADE_NOME'
      Size = 60
    end
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP_DOCS: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_docs.ctd_empresa,'
      '    tb_conhecimento_transp_docs.ctd_conhec_transp,'
      '    tb_conhecimento_transp_docs.ctd_sequencia,'
      '    tb_conhecimento_transp_docs.ctd_tipo,'
      '    tb_conhecimento_transp_docs.ctd_nota_fiscal,'
      '    tb_conhecimento_transp_docs.ctd_chave_acesso,'
      '    tb_conhecimento_transp_docs.ctd_valor_total,'
      '    tb_conhecimento_transp_docs.ctd_peso,'
      '    tb_conhecimento_transp_docs.ctd_numero,'
      '    tb_conhecimento_transp_docs.ctd_modelo,'
      '    tb_conhecimento_transp_docs.ctd_serie,'
      '    tb_conhecimento_transp_docs.ctd_pin'
      'from tb_conhecimento_transp_docs'
      'where '
      '   ('
      '      (tb_conhecimento_transp_docs.ctd_empresa = :ctd_empresa)'
      '   and '
      
        '      (tb_conhecimento_transp_docs.ctd_conhec_transp = :ctd_conh' +
        'ec_transp)'
      '   )'
      'order by tb_conhecimento_transp_docs.ctd_sequencia')
    Left = 384
    Top = 128
    ParamData = <
      item
        Name = 'CTD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTD_CONHEC_TRANSP'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_EMPRESA: TIntegerField
      FieldName = 'CTD_EMPRESA'
      Origin = 'CTD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_CONHEC_TRANSP: TIntegerField
      FieldName = 'CTD_CONHEC_TRANSP'
      Origin = 'CTD_CONHEC_TRANSP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CTD_SEQUENCIA'
      Origin = 'CTD_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CTD_TIPO'
      Origin = 'CTD_TIPO'
      Size = 3
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'CTD_NOTA_FISCAL'
      Origin = 'CTD_NOTA_FISCAL'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave Acesso'
      FieldName = 'CTD_CHAVE_ACESSO'
      Origin = 'CTD_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'CTD_VALOR_TOTAL'
      Origin = 'CTD_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_PESO: TBCDField
      DisplayLabel = 'Peso'
      FieldName = 'CTD_PESO'
      Origin = 'CTD_PESO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_PIN: TStringField
      DisplayLabel = 'PIN'
      FieldName = 'CTD_PIN'
      Origin = 'CTD_PIN'
      Size = 10
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CTD_NUMERO'
      Origin = 'CTD_NUMERO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_MODELO: TIntegerField
      DisplayLabel = 'Modelo'
      FieldName = 'CTD_MODELO'
      Origin = 'CTD_MODELO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'CTD_SERIE'
      Origin = 'CTD_SERIE'
    end
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP_SERV: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_serv.cts_empresa,'
      '    tb_conhecimento_transp_serv.cts_conhec_transp,'
      '    tb_conhecimento_transp_serv.cts_sequencia,'
      '    tb_conhecimento_transp_serv.cts_descricao,'
      '    tb_conhecimento_transp_serv.cts_valor'
      'from tb_conhecimento_transp_serv'
      'where '
      '   ('
      '      (tb_conhecimento_transp_serv.cts_empresa = :cts_empresa)'
      '   and '
      
        '      (tb_conhecimento_transp_serv.cts_conhec_transp = :cts_conh' +
        'ec_transp)'
      '   )')
    Left = 120
    Top = 208
    ParamData = <
      item
        Name = 'CTS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTS_CONHEC_TRANSP'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_EMPRESA: TIntegerField
      FieldName = 'CTS_EMPRESA'
      Origin = 'CTS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_CONHEC_TRANSP: TIntegerField
      FieldName = 'CTS_CONHEC_TRANSP'
      Origin = 'CTS_CONHEC_TRANSP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CTS_SEQUENCIA'
      Origin = 'CTS_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CTS_DESCRICAO'
      Origin = 'CTS_DESCRICAO'
      Size = 15
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CTS_VALOR'
      Origin = 'CTS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP_QTDES: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_qtdes.ctq_empresa,'
      '    tb_conhecimento_transp_qtdes.ctq_conhec_transp,'
      '    tb_conhecimento_transp_qtdes.ctq_sequencia,'
      '    tb_conhecimento_transp_qtdes.ctq_unidade,'
      '    tb_conhecimento_transp_qtdes.ctq_desc_medida,'
      '    tb_conhecimento_transp_qtdes.ctq_quantidade'
      'from tb_conhecimento_transp_qtdes'
      'where '
      '   ('
      '      (tb_conhecimento_transp_qtdes.ctq_empresa = :ctq_empresa)'
      '   and '
      
        '      (tb_conhecimento_transp_qtdes.ctq_conhec_transp = :ctq_con' +
        'hec_transp)'
      '   )')
    Left = 385
    Top = 208
    ParamData = <
      item
        Name = 'CTQ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTQ_CONHEC_TRANSP'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_EMPRESA: TIntegerField
      FieldName = 'CTQ_EMPRESA'
      Origin = 'CTQ_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_CONHEC_TRANSP: TIntegerField
      FieldName = 'CTQ_CONHEC_TRANSP'
      Origin = 'CTQ_CONHEC_TRANSP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CTQ_SEQUENCIA'
      Origin = 'CTQ_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_UNIDADE: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'CTQ_UNIDADE'
      Origin = 'CTQ_UNIDADE'
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_DESC_MEDIDA: TStringField
      DisplayLabel = 'Descri'#231#227'o de Medidas'
      FieldName = 'CTQ_DESC_MEDIDA'
      Origin = 'CTQ_DESC_MEDIDA'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'CTQ_QUANTIDADE'
      Origin = 'CTQ_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object ACBrMailCTe: TACBrMail
    Host = '127.0.0.1'
    Port = '25'
    SetSSL = False
    SetTLS = False
    Attempts = 3
    DefaultCharset = UTF_8
    IDECharset = CP1252
    Left = 272
    Top = 32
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
    ReportOptions.LastChange = 42341.708184143500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      '  DADOS_ENDERECO: String;'
      '  DESCR_CST: String;'
      '  intTotalPaginas : Integer;'
      '  ContNF: integer;'
      '  NumMaxNF: integer;'
      '  ChildDocAnterior_:boolean;'
      ''
      'procedure Footer1OnBeforePrint(Sender: TfrxComponent);'
      'var Tam: currency;'
      'begin'
      '  tam := PageFooter1.Height;'
      '  if <Page> = 1 then'
      '  begin'
      
        '    tam := Tam + ChildObs.Height + ChildRodo.Height + ChildFisco' +
        '.Height ;'
      '    if <ModalRodoviario."LOTACAO"> = '#39'Sim'#39' then'
      '       Tam := Tam + ChildRodoviarioLotacao.Height;'
      '    if <DocAnterior."CNPJCPF"><>'#39#39' then'
      
        '       Tam := Tam + mcabDocAnterior.Height + GHDocAnterior.Heigh' +
        't + (MDDocAnterior.Height * MDDocAnterior.DataSet.RecordCount) ;'
      ''
      
        '    if (<Identificacao."TpCT">='#39'Anula'#231#227'o'#39')or(<Identificacao."TpC' +
        'T">='#39'Complemento'#39') then'
      '       Tam := Tam + ChildAnuladoComple.Height;'
      '  end;'
      ''
      ''
      '  while Engine.FreeSpace > tam do'
      '  begin'
      '     Engine.ShowBand(Child1);'
      '  end;'
      'end;'
      ''
      ''
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'var'
      '  intNr_Nota : string;'
      'begin'
      '  if IntNr_Nota <> <Identificacao."NCT"> then'
      '  Begin'
      '     intTotalPaginas := 1;'
      '     Set('#39'varTotalPaginas'#39','#39#39#39#39'+InTToStr(intTotalPaginas)+'#39#39#39#39');'
      '     IntNr_Nota :=  <Identificacao."NCT">;'
      '  end'
      '  else'
      '  begin'
      '    Inc(intTotalPaginas);'
      '     Set('#39'varTotalPaginas'#39','#39#39#39#39'+InTToStr(intTotalPaginas)+'#39#39#39#39');'
      '  end;'
      '  //'
      '  if (<page> > 1) and (ChildDocAnterior_) then'
      '     PageHeader1.Child := ChildDocAnterior'
      '  else if <Page> > 1 then'
      '     PageHeader1.Child := ChildNF;'
      '  if Trim(<Parametros."Imagem">) <> '#39#39' then'
      '    imgLogomarca.Picture.LoadFromFile(<Parametros."Imagem">);'
      'end;'
      ''
      'procedure Overlay1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  Overlay1.Visible := <Identificacao."TpAmb"> = '#39'2'#39';'
      '  if Overlay1.Visible then'
      '  begin'
      '    Overlay1.Height        := Engine.PageHeight;'
      '    memWatermark.Width     := Overlay1.Width;'
      '    memWatermark.Height    := Engine.PageHeight;'
      '    memWatermark.Font.Size := 40;'
      '  end;'
      'end;'
      ''
      'procedure Memo11OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '   DADOS_ENDERECO := Trim('
      '    <Emitente."XLgr"> + '#39', '#39' + <Emitente."Nro"> + #13 +'
      
        '    <Emitente."XBairro"> + '#39' - '#39' + <Emitente."XMun"> + '#39' - '#39' + <' +
        'Emitente."UF"> + #13 +'
      
        '    '#39'Fone: '#39' + <Emitente."Fone"> + '#39' CEP: '#39' + <Emitente."CEP"> +' +
        ' #13 +'
      '    <Parametros."Site"> + '#39'  '#39' +<Parametros."Email">+ #13 +'
      '    '#39'CNPJ: '#39'+<Emitente."CNPJ">+'#39'      IE:'#39'+<Emitente."IE">'
      '  );'
      'end;'
      ''
      'procedure ChildRodoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <ModalRodoviario."LOTACAO"> = '#39'Sim'#39' then'
      '  begin'
      '    ChildRodo.Child :=  ChildRodoviarioLotacao;'
      '    ChildRodoviarioLotacao.Visible := True;'
      '    ChildRodoviarioLotacao.Child := ChildFisco;'
      '  end;'
      'end;'
      ''
      'procedure MasterData3OnAfterPrint(Sender: TfrxComponent);'
      'begin'
      '  Inc(ContNF);'
      '  if (ContNF >= NumMaxNF) and (<Page> = 1) then'
      '  begin'
      '     Child3.Visible := false;'
      '     Engine.ShowBand(ChildObs);'
      '     Footer1.Child := nil;'
      '     ChildObs.Visible := False;'
      '  end;'
      'end;'
      ''
      'procedure Footer1OnAfterPrint(Sender: TfrxComponent);'
      'begin'
      '  if <DocAnterior."CNPJCPF"><>'#39#39' then'
      '  begin'
      '    Footer1.Child:=ChildDocAnterior;'
      '    ChildDocAnterior.Child:=ChildObs;'
      '  end else'
      '    Footer1.Child:=ChildObs;'
      'end;'
      ''
      ''
      'procedure ChildImpostoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<Identificacao."TpCT">='#39'Anula'#231#227'o'#39')or(<Identificacao."TpCT"' +
        '>='#39'Complemento'#39') then'
      '  begin'
      '    if <Parametros."Versao">='#39'2.00'#39' then'
      '      ChildImposto.Child:=ChildObs;'
      ''
      '    ChildObs.Child:=ChildAnuladoComple;'
      '    ChildAnuladoComple.Child:=ChildFisco;'
      '    if <Identificacao."TpCT">='#39'Complemento'#39' then'
      '      Memo181.Text:='#39'CHAVE DO CT-E COMPLEMENTADO'#39
      '    else if <Identificacao."TpCT">='#39'Anula'#231#227'o'#39' then'
      '      Memo181.Text:='#39'CHAVE DO CT-E ANULADO'#39';'
      '  end;'
      'end;'
      ''
      ''
      'begin'
      ' ContNF := 0;'
      ' if  <ModalRodoviario."LOTACAO"> = '#39'Sim'#39' then'
      '    NumMaxNF := 8'
      
        ' else if (<Identificacao."TpCT">='#39'Anula'#231#227'o'#39')or(<Identificacao."T' +
        'pCT">='#39'Complemento'#39') then'
      '    NumMaxNF := 8'
      ' else NumMaxNF := 12;'
      ''
      '// if <DocAnterior."CNPJCPF"><>'#39#39' then'
      '//    NumMaxNF := NumMaxNF-2;'
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 520
    Top = 48
    Datasets = <
      item
        DataSetName = 'Identificacao'
      end
      item
        DataSetName = 'Emitente'
      end
      item
        DataSetName = 'Destinatario'
      end
      item
        DataSetName = 'DadosNotasFiscais'
      end
      item
        DataSetName = 'Parametros'
      end
      item
        DataSetName = 'Volumes'
      end
      item
        DataSetName = 'InformacoesAdicionais'
      end
      item
        DataSetName = 'Tomador'
      end
      item
        DataSetName = 'Expedidor'
      end
      item
        DataSetName = 'Recebedor'
      end
      item
        DataSetName = 'Remetente'
      end
      item
        DataSetName = 'CalculoImposto'
      end
      item
        DataSetName = 'ComponentesPrestacao'
      end
      item
        DataSetName = 'Seguro'
      end
      item
        DataSetName = 'ModalRodoviario'
      end
      item
        DataSetName = 'ModalAquaviario'
      end
      item
        DataSetName = 'ModalAereo'
      end
      item
        DataSetName = 'MultiModal'
      end
      item
        DataSetName = 'Veiculos'
      end
      item
        DataSetName = 'ValePedagio'
      end
      item
        DataSetName = 'Motorista'
      end
      item
        DataSetName = 'DocAnterior'
      end
      item
        DataSetName = 'AnuladoComple'
      end
      item
        DataSetName = 'Eventos'
      end
      item
        DataSetName = 'ProdutosPerigosos'
      end>
    Variables = <
      item
        Name = ' Acbr'
        Value = Null
      end
      item
        Name = 'varTotalPaginas'
        Value = Null
      end>
    Style = <
      item
        Name = 'Style1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.ShadowWidth = 2.000000000000000000
        Frame.Typ = []
        Frame.LeftLine.Width = 0.100000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 7.000000000000000000
      RightMargin = 6.000000000000000000
      TopMargin = 7.000000000000000000
      BottomMargin = 7.000000000000000000
      BackPictureVisible = False
      Frame.Typ = []
      LargeDesignHeight = True
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        Height = 174.086614170000000000
        ParentFont = False
        Top = 139.842610000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        Child = frxReport1.Child3
        object Memo107: TfrxMemoView
          AllowVectorExport = True
          Width = 347.716760000000000000
          Height = 100.724409450000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Frame.Width = 0.500000000000000000
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716535430000000000
          Top = 52.913385830000010000
          Width = 396.850650000000000000
          Height = 59.383202100000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'C'#211'DIGO BARRA  DA CHAVE ACESSO')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 638.740157480000000000
          Width = 105.826840000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'MODAL')
          ParentFont = False
        end
        object BarCode1: TfrxBarCodeView
          AllowVectorExport = True
          Left = 506.641860430000000000
          Top = 70.918676670000000000
          Width = 79.000000000000000000
          Height = 28.574800710000000000
          BarType = bcCode128C
          Expression = '<Identificacao."ID">'
          Frame.Typ = []
          HAlign = haCenter
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '12345678'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          ColorBar = clBlack
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716535430000000000
          Top = 112.496062990000000000
          Width = 396.850650000000000000
          Height = 37.372703410000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            
              'Consulta de autenticidade no portal nacional do CT-e, no site da' +
              ' Sefaz Autorizadora, ou tem http://www.cte.fazenda.gov.br/portal')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 349.057753760000000000
          Top = 133.385900000000000000
          Width = 394.168213340000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Chave"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716535430000000000
          Width = 291.023724570000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'DACTE')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 2.338590000000011000
          Width = 343.937230000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Emitente."XNome"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 108.622140000000000000
          Top = 29.456709999999990000
          Width = 237.535560000000000000
          Height = 68.318931810000000000
          OnBeforePrint = 'Memo11OnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          LineSpacing = 4.000000000000000000
          Memo.UTF8W = (
            
              '[Emitente."XLgr"], [Emitente."Nro"][IIF(<Emitente."XCpl"> <> '#39#39',' +
              #39' - '#39'+<Emitente."XCpl">,'#39#39')] - [Emitente."XBairro"]'
            'CEP : [Emitente."CEP"] - [Emitente."XMun"] - [Emitente."UF"]'
            'CNPJ : [Emitente."CNPJ"] IE : [Emitente."IE"]')
          ParentFont = False
          VAlign = vaCenter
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
            end
            item
            end>
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 357.165317720000000000
          Top = 17.338590000000010000
          Width = 272.126160000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Documento Auxiliar do Conhecimento de Transporte Eletr'#244'nico')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = -0.166666670000000000
          Top = 149.791338580000000000
          Width = 347.716760000000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CFOP - NATUREZA DA OPERA'#199#195'O')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 5.171923330000000000
          Top = 158.689000790000000000
          Width = 340.157700000000000000
          Height = 13.228344020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Identificacao."CFOP"] - [Identificacao."NatOp"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716535430000000000
          Top = 149.791338580000000000
          Width = 396.850650000000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            '[Parametros."Contingencia_Descricao"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 349.391087100000000000
          Top = 159.189000790000000000
          Width = 393.834880000000000000
          Height = 13.228344020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."Contingencia_Valor"]')
          ParentFont = False
        end
        object imgLogomarca: TfrxPictureView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 29.241496670000010000
          Width = 105.068336670000000000
          Height = 68.595856670000000000
          Center = True
          Frame.Typ = []
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716535430000000000
          Top = 30.236220470000010000
          Width = 37.795300000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MODELO')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 385.512060000000000000
          Top = 30.236220470000010000
          Width = 30.236240000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'S'#201'RIE')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 415.764070000000000000
          Top = 30.236220470000010000
          Width = 86.929190000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'N'#218'MERO')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 502.677150710000000000
          Top = 30.236220470000010000
          Width = 30.236240000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'FL')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 532.913368740000000000
          Top = 30.236220470000010000
          Width = 105.826840000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA E HORA EMISS'#195'O')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 638.740157480000000000
          Top = 30.236220470000010000
          Width = 105.826840000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSC. SUFRAMA DESTINAT'#193'RIO')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 172.954068240000000000
          Top = 125.272965870000000000
          Width = 174.762523330000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'FORMA DE PAGAMENTO')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Top = 100.772965870000000000
          Width = 172.929190000000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TOMADOR DO SERVI'#199'O')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 172.929133860000000000
          Top = 100.772965870000000000
          Width = 174.769028870000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TIPO DO SERVI'#199'O')
          ParentFont = False
        end
        object Memo192: TfrxMemoView
          AllowVectorExport = True
          Top = 125.272965870000000000
          Width = 173.102362200000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TIPO DO CT-E')
          ParentFont = False
        end
        object IdentificacaoMod_: TfrxMemoView
          AllowVectorExport = True
          Left = 352.071120000000000000
          Top = 39.795300000000000000
          Width = 30.236240000000000000
          Height = 11.338590000000000000
          DataField = 'Mod_'
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Mod_"]')
          ParentFont = False
          WordWrap = False
        end
        object IdentificacaoSerie: TfrxMemoView
          AllowVectorExport = True
          Left = 389.071120000000000000
          Top = 39.795300000000000000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          DataField = 'Serie'
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Serie"]')
          ParentFont = False
          WordWrap = False
        end
        object IdentificacaoNCT: TfrxMemoView
          AllowVectorExport = True
          Left = 417.882190000000000000
          Top = 39.795300000000000000
          Width = 83.149660000000000000
          Height = 11.338582680000000000
          DataField = 'NCT'
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."NCT"]')
          ParentFont = False
          WordWrap = False
        end
        object IdentificacaoTpCT: TfrxMemoView
          AllowVectorExport = True
          Left = 5.171923330000000000
          Top = 111.284776900000000000
          Width = 79.370130000000000000
          Height = 13.228346460000000000
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Identificacao."TpCT"]')
          ParentFont = False
        end
        object IdentificacaotpServ: TfrxMemoView
          AllowVectorExport = True
          Left = 175.292826670000000000
          Top = 111.284776900000000000
          Width = 79.370130000000000000
          Height = 13.228346460000000000
          DataField = 'tpServ'
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Identificacao."tpServ"]')
          ParentFont = False
          WordWrap = False
        end
        object Identificacaotoma: TfrxMemoView
          AllowVectorExport = True
          Left = 5.171923330000000000
          Top = 135.784776900000000000
          Width = 79.370130000000000000
          Height = 13.228346460000000000
          DataField = 'toma'
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Identificacao."toma"]')
          ParentFont = False
          WordWrap = False
        end
        object IdentificacaoforPag: TfrxMemoView
          AllowVectorExport = True
          Left = 175.292826670000000000
          Top = 135.784776900000000000
          Width = 83.149660000000000000
          Height = 13.228346460000000000
          DataField = 'forPag'
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Identificacao."forPag"]')
          ParentFont = False
        end
        object TotalPaginas: TfrxMemoView
          AllowVectorExport = True
          Left = 504.354670000000000000
          Top = 39.795300000000000000
          Width = 26.456710000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Page]/[TotalPages#]')
          ParentFont = False
          WordWrap = False
        end
        object Memo108: TfrxMemoView
          AllowVectorExport = True
          Left = 650.078747480000000000
          Top = 9.448828660000004000
          Width = 83.149660000000000000
          Height = 11.338582680000000000
          DataSetName = 'Identificacao'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'RODOVI'#193'RIO')
          ParentFont = False
          WordWrap = False
        end
        object IdentificacaodhEmi1: TfrxMemoView
          AllowVectorExport = True
          Left = 536.693260000000000000
          Top = 39.795300000000000000
          Width = 98.267780000000000000
          Height = 11.338590000000000000
          DataField = 'dhEmi'
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[Identificacao."dhEmi"]')
          ParentFont = False
        end
        object Memo170: TfrxMemoView
          AllowVectorExport = True
          Left = 641.000000000000000000
          Top = 39.795300000000000000
          Width = 102.047310000000000000
          Height = 11.338590000000000000
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[Destinatario."ISUF"]')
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
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        Height = 77.034431100000000000
        ParentFont = False
        Top = 2108.977740000000000000
        Width = 744.567410000000000000
        object Memo150: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 66.588467699999910000
          Width = 309.921460000000000000
          Height = 9.448816460000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            
              'DATA E HORA DA IMPRESS'#195'O: [Date #ddd/mm/yyyy] [Time #dhh:mm:ss] ' +
              '[Parametros."Usuario"]')
          ParentFont = False
        end
        object Memo151: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Left = 309.921460000000000000
          Top = 66.588467699999910000
          Width = 434.645950000000000000
          Height = 9.448816460000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[Parametros."Sistema"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo129: TfrxMemoView
          AllowVectorExport = True
          Top = 0.776112110000212900
          Width = 449.764070000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'USO EXCLUSIVO DO EMISSOR DO CT-e')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo130: TfrxMemoView
          AllowVectorExport = True
          Left = 449.764070000000000000
          Top = 0.776112110000212900
          Width = 294.803340000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'RESERVADO AO FISCO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo131: TfrxMemoView
          AllowVectorExport = True
          Top = 15.894222349999840000
          Width = 449.764070000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object Memo132: TfrxMemoView
          AllowVectorExport = True
          Left = 449.764070000000000000
          Top = 15.894222349999840000
          Width = 294.803340000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          ParentFont = False
        end
      end
      object ColumnFooter1: TfrxColumnFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        ParentFont = False
        Top = 2086.300560000000000000
        Width = 744.567410000000000000
        object Line3: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Width = 744.567410000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
        end
      end
      object Overlay1: TfrxOverlay
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        Height = 452.364144710000000000
        ParentFont = False
        Top = 646.299630000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'Overlay1OnBeforePrint'
        object memWatermark: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 452.364144710000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clSilver
          Font.Height = -73
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          LineSpacing = 15.000000000000000000
          Memo.UTF8W = (
            '[Parametros."Mensagem0"]')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        ParentFont = False
        Top = 1481.575760000000000000
        Width = 744.567410000000000000
        OnAfterPrint = 'Footer1OnAfterPrint'
        OnBeforePrint = 'Footer1OnBeforePrint'
        Child = frxReport1.ChildObs
      end
      object Child1: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        Height = 12.057509670000000000
        ParentFont = False
        Top = 1912.442180000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo100: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Width = 372.283464570000000000
          Height = 9.448814020000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
        object Memo101: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 372.283945430000000000
          Width = 372.283464570000000000
          Height = 9.448814020000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
      end
      object ChildComponentes: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        Height = 73.322834650000000000
        ParentFont = False
        Top = 1235.906310000000000000
        Width = 744.567410000000000000
        Child = frxReport1.ChildImposto
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo102: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 73.322834650000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.100000000000000000
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Top = 45.354330710000120000
          Width = 177.637787950000000000
          Height = 27.968503940000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR A RECEBER')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Top = 15.118110240000080000
          Width = 177.637787950000000000
          Height = 30.236220470000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR TOTAL DO SERVI'#199'O')
          ParentFont = False
        end
        object ComponentesPrestacaoTotalServico: TfrxMemoView
          AllowVectorExport = True
          Left = 622.283860000000000000
          Top = 27.456709999999930000
          Width = 120.944960000000000000
          Height = 11.338590000000000000
          DataField = 'TotalServico'
          DataSetName = 'ComponentesPrestacao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ComponentesPrestacao."TotalServico"]')
          ParentFont = False
          WordWrap = False
        end
        object ComponentesPrestacaoTotalReceber: TfrxMemoView
          AllowVectorExport = True
          Left = 622.283860000000000000
          Top = 57.692950000000120000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          DataField = 'TotalReceber'
          DataSetName = 'ComponentesPrestacao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ComponentesPrestacao."TotalReceber"]')
          ParentFont = False
          WordWrap = False
        end
        object Subreport1: TfrxSubreport
          AllowVectorExport = True
          Top = 15.897650000000110000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Page = frxReport1.Page3
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'COMPONENTES DO VALOR DA PRESTA'#199#195'O DE SERVI'#199'O')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo154: TfrxMemoView
          AllowVectorExport = True
          Top = 15.118110240000080000
          Width = 187.086611730000000000
          Height = 58.204714650000000000
          DataSetName = 'ComponentesPrestacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.500000000000000000
          ParentFont = False
        end
        object Memo155: TfrxMemoView
          AllowVectorExport = True
          Left = 191.866141730000000000
          Top = 15.118110240000080000
          Width = 184.062987240000000000
          Height = 58.204714650000000000
          DataSetName = 'ComponentesPrestacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.500000000000000000
          ParentFont = False
        end
        object Memo156: TfrxMemoView
          AllowVectorExport = True
          Left = 380.488188980000000000
          Top = 15.118110240000080000
          Width = 184.062987240000000000
          Height = 58.204714650000000000
          DataSetName = 'ComponentesPrestacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.500000000000000000
          ParentFont = False
        end
      end
      object ChildImposto: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        Height = 35.905511810000000000
        ParentFont = False
        Top = 1330.394560000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'ChildImpostoOnBeforePrint'
        Child = frxReport1.ChildNF
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 13.228346460000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'INFORMA'#199#213'ES RELATIVAS AO IMPOSTO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Top = 13.228346456692860000
          Width = 372.283464570000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'SITUA'#199#195'O TRIBUT'#193'RIA')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 372.283464570000000000
          Top = 13.228346456692860000
          Width = 103.937007870000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BASE DE C'#193'LCULO')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 476.220472440000000000
          Top = 13.228346456692860000
          Width = 41.574781180000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'AL ICMS (%)')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 517.795273150000000000
          Top = 13.228346456692860000
          Width = 90.708720000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR ICMS')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 608.503937010000000000
          Top = 13.228346456692860000
          Width = 56.692950000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            '% RED.BC.CALC')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 665.197280000000000000
          Top = 13.228346456692860000
          Width = 79.370130000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ICMS ST')
          ParentFont = False
        end
        object CalculoImpostoTXTSITTRIB: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559055120000000000
          Top = 23.188578499999950000
          Width = 355.275820000000000000
          Height = 11.338590000000000000
          DataField = 'TXTSITTRIB'
          DataSetName = 'CalculoImposto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[CalculoImposto."TXTSITTRIB"]')
          ParentFont = False
          WordWrap = False
        end
        object CalculoImpostoVBC: TfrxMemoView
          AllowVectorExport = True
          Left = 389.905690000000000000
          Top = 23.188578499999950000
          Width = 83.149660000000000000
          Height = 11.338590000000000000
          DataField = 'VBC'
          DataSetName = 'CalculoImposto'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VBC"]')
          ParentFont = False
          WordWrap = False
        end
        object CalculoImpostoPICMS: TfrxMemoView
          AllowVectorExport = True
          Left = 484.512060000000000000
          Top = 23.188578499999950000
          Width = 30.236240000000000000
          Height = 11.338590000000000000
          DataField = 'PICMS'
          DataSetName = 'CalculoImposto'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[CalculoImposto."PICMS"]')
          ParentFont = False
          WordWrap = False
        end
        object CalculoImpostoVICMS: TfrxMemoView
          AllowVectorExport = True
          Left = 534.220780000000000000
          Top = 23.188578499999950000
          Width = 71.811070000000000000
          Height = 11.338590000000000000
          DataField = 'VICMS'
          DataSetName = 'CalculoImposto'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VICMS"]')
          ParentFont = False
          WordWrap = False
        end
        object CalculoImpostopRedBC: TfrxMemoView
          AllowVectorExport = True
          Left = 617.268090000000000000
          Top = 23.188578499999950000
          Width = 41.574830000000000000
          Height = 11.338590000000000000
          DataField = 'pRedBC'
          DataSetName = 'CalculoImposto'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."pRedBC"]')
          ParentFont = False
          WordWrap = False
        end
        object CalculoImpostoVICMSST: TfrxMemoView
          AllowVectorExport = True
          Left = 667.976810000000000000
          Top = 23.188578499999950000
          Width = 71.811070000000000000
          Height = 11.338590000000000000
          DataField = 'VICMSST'
          DataSetName = 'CalculoImposto'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VICMSST"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        ParentFont = False
        Top = 18.897650000000000000
        Width = 744.567410000000000000
        Child = frxReport1.ChildCabecalho
      end
      object ChildCabecalho: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        Height = 75.590551180000000000
        ParentFont = False
        Top = 41.574830000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo89: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 13.228346460000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            
              'DECLARO QUE RECEBI OS VOLUMES DESTE CONHECIMENTO EM PERFEITO EST' +
              'ADO PELO QUE DOU POR CUMPRIDO O PRESENTE CONTRATO DE TRANSPORTE')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo90: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 13.228346460000000000
          Width = 215.433087950000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME:')
          ParentFont = False
        end
        object Memo91: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 39.685039370000010000
          Width = 215.433087950000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'RG:')
          ParentFont = False
        end
        object Memo92: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 215.433087950000000000
          Top = 13.228346460000000000
          Width = 268.346507950000000000
          Height = 53.124671910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'ASSINATURA / CARIMBO')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo93: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 483.779595900000000000
          Top = 13.228346460000000000
          Width = 173.858257950000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CHEGADA DATA / HORA')
          ParentFont = False
        end
        object Memo94: TfrxMemoView
          AllowVectorExport = True
          Left = 657.638276140000000000
          Top = 13.228346460000000000
          Width = 86.929133860000000000
          Height = 52.958005250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
        object Memo95: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 483.779595900000000000
          Top = 39.685039370078710000
          Width = 173.858257950000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'SAIDA DATA / HORA')
          ParentFont = False
        end
        object Memo96: TfrxMemoView
          AllowVectorExport = True
          Left = 674.315400000000000000
          Top = 19.005256670000000000
          Width = 49.133890000000000000
          Height = 15.010513330000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Color = clNone
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          FillType = ftGlass
          Fill.Color = clNone
          Fill.Blend = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'CT-e')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo97: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 34.682436669999990000
          Width = 79.370130000000000000
          Height = 11.338582680000000000
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'N'#186' [Identificacao."NCT"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo98: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 46.021026670000010000
          Width = 56.692950000000000000
          Height = 11.338582680000000000
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'S'#233'rie: [Identificacao."Serie"]')
          ParentFont = False
          WordWrap = False
        end
        object Line1: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 70.811070000000000000
          Width = 744.567410000000000000
          Color = clBlack
          Frame.Color = clSilver
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
          Frame.Width = 0.100000000000000000
        end
      end
      object ChildRodo: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 38.683289590000000000
        Top = 1644.095550000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'ChildRodoOnBeforePrint'
        Child = frxReport1.ChildRodoviarioLotacao
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo133: TfrxMemoView
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 13.228346460000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'DADOS ESPEC'#205'FICOS DO MODAL RODOVI'#193'RIO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Top = 13.228346460000010000
          Width = 120.944960000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'RNTRC DA EMPRESA')
          ParentFont = False
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Left = 181.417322830000000000
          Top = 13.228346460000010000
          Width = 39.685039370000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'LOTA'#199#195'O')
          ParentFont = False
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 221.102362200000000000
          Top = 13.228346460000010000
          Width = 151.181200000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'DATA PREVISTA DE ENTREGA')
          ParentFont = False
        end
        object Memo88: TfrxMemoView
          AllowVectorExport = True
          Left = 372.283464570000000000
          Top = 13.228346460000010000
          Width = 372.283464570000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            
              '    ESTE CONHECIMENTO DE TRANSPORTE ATENDE '#192' LEGISLA'#199#195'O DE TRANS' +
              'PORTE RODOVI'#193'RIO EM VIGOR')
          ParentFont = False
          VAlign = vaCenter
        end
        object ModalRodoviarioRNTRC: TfrxMemoView
          AllowVectorExport = True
          Left = 4.559060000000000000
          Top = 22.228346460000010000
          Width = 113.385900000000000000
          Height = 13.228346460000000000
          DataField = 'RNTRC'
          DataSetName = 'ModalRodoviario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[ModalRodoviario."RNTRC"]')
          ParentFont = False
          WordWrap = False
        end
        object ModalRodoviarioLOTACAO: TfrxMemoView
          AllowVectorExport = True
          Left = 184.251957520000000000
          Top = 22.228346460000010000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataField = 'LOTACAO'
          DataSetName = 'ModalRodoviario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[ModalRodoviario."LOTACAO"]')
          ParentFont = False
          WordWrap = False
        end
        object ModalRodoviarioDATAPREVISTA: TfrxMemoView
          AllowVectorExport = True
          Left = 230.220478540000000000
          Top = 22.228346460000010000
          Width = 132.283550000000000000
          Height = 13.228346460000000000
          DataField = 'DATAPREVISTA'
          DataSetName = 'ModalRodoviario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[ModalRodoviario."DATAPREVISTA"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo127: TfrxMemoView
          AllowVectorExport = True
          Left = 120.944881890000000000
          Top = 13.228346460000010000
          Width = 60.472480000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CIOT')
          ParentFont = False
        end
        object Memo128: TfrxMemoView
          AllowVectorExport = True
          Left = 124.165430000000000000
          Top = 22.228346460000010000
          Width = 49.133890000000000000
          Height = 13.228346460000000000
          DataSetName = 'ModalRodoviario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[ModalRodoviario."CIOT"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object ChildObs: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 59.323617750000000000
        Top = 1504.252940000000000000
        Width = 744.567410000000000000
        Child = frxReport1.ChildProdutosPerigosos
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Top = 14.740157480000110000
          Width = 744.567287950000000000
          Height = 44.583460270000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'OBSERVA'#199#213'ES')
          ParentFont = False
          VAlign = vaCenter
        end
        object InformacoesAdicionaisOBS: TfrxMemoView
          AllowVectorExport = True
          Left = 5.559059999999999000
          Top = 15.519697239999910000
          Width = 733.228820000000000000
          Height = 42.366571860000000000
          DataSetName = 'InformacoesAdicionais'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[InformacoesAdicionais."infAdFisco"]'
            '[InformacoesAdicionais."OBS"]'
            '[InformacoesAdicionais."ObsCont"]')
          ParentFont = False
        end
      end
      object ChildRodoviarioLotacao: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 113.385851180000000000
        Top = 1704.568030000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Subreport2: TfrxSubreport
          AllowVectorExport = True
          Top = 18.897650000000110000
          Width = 94.488250000000000000
          Page = frxReport1.Page2
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 226.771653540000000000
          Width = 517.795610000000000000
          Height = 18.897637795275600000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'INFORMA'#199#213'ES REFERENTES AO VALE PED'#193'GIO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo134: TfrxMemoView
          AllowVectorExport = True
          Left = 226.771800000000000000
          Top = 18.897637795275610000
          Width = 517.795610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            '  CNPJ FORNECEDOR')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo135: TfrxMemoView
          AllowVectorExport = True
          Left = 226.771800000000000000
          Top = 37.795275590551230000
          Width = 517.795610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            '  N'#218'MERO COMPROVANTE')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo136: TfrxMemoView
          AllowVectorExport = True
          Left = 226.771800000000000000
          Top = 56.692913385826840000
          Width = 517.795610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            '  CNPJ RESPONS'#193'VEL')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo137: TfrxMemoView
          AllowVectorExport = True
          Left = 325.039580000000000000
          Top = 18.897637795275610000
          Width = 419.527830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            '[ValePedagio."CNPJForn"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo138: TfrxMemoView
          AllowVectorExport = True
          Left = 325.039580000000000000
          Top = 37.795275590551230000
          Width = 419.527830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            '[ValePedagio."NCOMPRA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo139: TfrxMemoView
          AllowVectorExport = True
          Left = 325.039580000000000000
          Top = 56.692913385826840000
          Width = 419.527830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            '[ValePedagio."CNPJPG"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo140: TfrxMemoView
          AllowVectorExport = True
          Top = 75.590551179999920000
          Width = 249.448980000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            ' NOME DO MOTORISTA')
          ParentFont = False
        end
        object Memo141: TfrxMemoView
          AllowVectorExport = True
          Left = 249.448980000000000000
          Top = 75.590551179999920000
          Width = 173.858380000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            ' CPF DO MOTORISTA')
          ParentFont = False
        end
        object Memo142: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Top = 75.590551179999920000
          Width = 321.260050000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            ' IDENTIFICA'#199#195'O DOS LACRES EM TR'#194'NSITO')
          ParentFont = False
        end
        object Memo143: TfrxMemoView
          AllowVectorExport = True
          Width = 226.771800000000000000
          Height = 9.448818900000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'IDENTIFICA'#199#195'O DO CONJUNTO TRANSPORTADOR')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo144: TfrxMemoView
          AllowVectorExport = True
          Top = 9.448818900000106000
          Width = 60.472480000000000000
          Height = 9.448818900000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'TIPO')
          ParentFont = False
        end
        object Memo145: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Top = 9.448818900000106000
          Width = 68.031540000000000000
          Height = 9.448818900000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'PLACA')
          ParentFont = False
        end
        object Memo146: TfrxMemoView
          AllowVectorExport = True
          Left = 147.401670000000000000
          Top = 9.448818900000106000
          Width = 79.370130000000000000
          Height = 9.448818900000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'RNTRC')
          ParentFont = False
        end
        object Memo147: TfrxMemoView
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 9.448818900000106000
          Width = 18.897650000000000000
          Height = 9.448818900000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object Memo159: TfrxMemoView
          AllowVectorExport = True
          Top = 18.897637799999980000
          Width = 60.472480000000000000
          Height = 56.692940240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object Memo160: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Top = 18.897637799999980000
          Width = 68.031540000000000000
          Height = 56.692940240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object Memo161: TfrxMemoView
          AllowVectorExport = True
          Left = 147.401670000000000000
          Top = 18.897637799999980000
          Width = 79.370130000000000000
          Height = 56.692940240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object Memo162: TfrxMemoView
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 18.897637799999980000
          Width = 18.897650000000000000
          Height = 56.692940240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object Memo163: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 83.149660000000040000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          DataSetName = 'ModalRodoviario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ModalRodoviario."LACRES"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Subreport3: TfrxSubreport
          AllowVectorExport = True
          Top = 86.929190000000060000
          Width = 94.488250000000000000
          Height = 15.333333330000000000
          Page = frxReport1.Page4
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Top = 1213.229130000000000000
        Width = 744.567410000000000000
        Child = frxReport1.ChildComponentes
        DataSetName = 'ComponentesPrestacao'
        RowCount = 0
      end
      object Child3: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 247.559055120000000000
        Top = 336.378170000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'Child3OnBeforePrint'
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Width = 372.283464570000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ORIGEM DA PRESTA'#199#195'O')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 372.283945430000000000
          Width = 372.283464570000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DESTINO DA PRESTA'#199#195'O')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Top = 24.566929130000010000
          Width = 372.283464570000000000
          Height = 75.590582910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 5.000000000000000000
          LineSpacing = 5.000000000000000000
          Memo.UTF8W = (
            'REMETENTE:'
            'ENDERE'#199'O:'
            'BAIRRO:'
            
              'MUNICIPIO:                                                      ' +
              '                                                                ' +
              '         CEP:'
            
              'CNPJ/CPF:                                                       ' +
              '                                 INSCR. EST.:'
            
              'UF:                                               PAIS:         ' +
              '                                                                ' +
              '            FONE:')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 372.283945430000000000
          Top = 24.566929130000010000
          Width = 372.283464570000000000
          Height = 75.590582910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 5.000000000000000000
          LineSpacing = 5.000000000000000000
          Memo.UTF8W = (
            'DESTINATARIO:'
            'ENDERE'#199'O:'
            'BAIRRO:'
            
              'MUNICIPIO:                                                      ' +
              '                                                                ' +
              '         CEP:'
            
              'CNPJ/CPF:                                                       ' +
              '                                 INSCR. EST.:'
            
              'UF:                                               PAIS:         ' +
              '                                                                ' +
              '            FONE:')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Top = 100.157480310000000000
          Width = 372.283464570000000000
          Height = 75.212600870000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 5.000000000000000000
          LineSpacing = 5.000000000000000000
          Memo.UTF8W = (
            'EXPEDIDOR:'
            'ENDERE'#199'O:'
            'BAIRRO:'
            
              'MUNICIPIO:                                                      ' +
              '                                                                ' +
              '         CEP:'
            
              'CNPJ/CPF:                                                       ' +
              '                                 INSCR. EST.:'
            
              'UF:                                               PAIS:         ' +
              '                                                                ' +
              '            FONE:')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 372.283945430000000000
          Top = 100.157480314961000000
          Width = 372.283464570000000000
          Height = 75.212600870000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 5.000000000000000000
          LineSpacing = 5.000000000000000000
          Memo.UTF8W = (
            'RECEBEDOR:'
            'ENDERE'#199'O:'
            'BAIRRO:'
            
              'MUNICIPIO:                                                      ' +
              '                                                                ' +
              '         CEP:'
            
              'CNPJ/CPF:                                                       ' +
              '                                 INSCR. EST.:'
            
              'UF:                                               PAIS:         ' +
              '                                                                ' +
              '            FONE:')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Top = 175.414698170000000000
          Width = 744.566929130000000000
          Height = 45.687664040000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 6.000000000000000000
          LineSpacing = 6.000000000000000000
          Memo.UTF8W = (
            
              'TOMADOR DO SERVI'#199'O:                                             ' +
              '                                                                ' +
              '                                                            MUNI' +
              'C'#205'PIO:                                                          ' +
              '                                                         UF:    ' +
              '             CEP:'
            
              'ENDERE'#199'O:                                                       ' +
              '                                                                ' +
              '                                                                ' +
              '                                                                ' +
              '                              PA'#205'S:'
            
              'CNPJ/CPF:                                                       ' +
              '                                              INSC.EST.:        ' +
              '                                                                ' +
              '  FONE:')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Top = 221.102362200000000000
          Width = 362.834880000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'PRODUTO PREDOMINANTE')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 362.834645670000000000
          Top = 221.102362200000000000
          Width = 234.330860000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'OUTRAS  CARACTERISTICAS DA CARGA')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 221.102362204724000000
          Width = 147.401670000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR TOTAL DA MERCADORIA')
          ParentFont = False
        end
        object IdentificacaoxMunIni: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559055120000000000
          Top = 10.637600000000020000
          Width = 359.055350000000000000
          Height = 11.338590000000000000
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Identificacao."xMunIni"] - [Identificacao."UFIni"]')
          ParentFont = False
          WordWrap = False
        end
        object IdentificacaoxMunFim: TfrxMemoView
          AllowVectorExport = True
          Left = 379.842519690000000000
          Top = 10.637600000000020000
          Width = 363.614410000000000000
          Height = 11.338590000000000000
          DataSetName = 'Identificacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Identificacao."xMunFim"] - [Identificacao."UFFim"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 46.252010000000000000
          Top = 26.535250000000020000
          Width = 321.260050000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Remetente."XNome"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 46.252010000000000000
          Top = 38.873839999999970000
          Width = 321.260050000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[Remetente."XLgr"] [IIF(<Remetente."Nro"> <> '#39#39','#39', N'#186#39','#39#39')] [Rem' +
              'etente."Nro"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 46.252010000000000000
          Top = 50.212429999999980000
          Width = 207.874150000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Remetente."XBairro"]')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 46.252010000000000000
          Top = 62.330550000000010000
          Width = 192.756030000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Remetente."XMun"]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 46.252010000000000000
          Top = 74.889610000000000000
          Width = 139.842610000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Remetente."CNPJ"]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 112.252010000000000000
          Top = 86.448669999999990000
          Width = 143.622140000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Remetente."XPais"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Left = 228.771800000000000000
          Top = 74.889610000000000000
          Width = 136.063080000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Remetente."IE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 279.905690000000000000
          Top = 86.448669999999990000
          Width = 86.929190000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Remetente."Fone"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Left = 279.905690000000000000
          Top = 62.330550000000010000
          Width = 86.929190000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Remetente."CEP"]')
          ParentFont = False
          WordWrap = False
        end
        object TomadorXNome: TfrxMemoView
          AllowVectorExport = True
          Left = 78.826840000000000000
          Top = 179.495980000000000000
          Width = 294.803340000000000000
          Height = 11.338590000000000000
          DataSetName = 'Tomador'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Tomador."XNome"]')
          ParentFont = False
        end
        object TomadorXLgr: TfrxMemoView
          AllowVectorExport = True
          Left = 44.811070000000000000
          Top = 193.055040000000000000
          Width = 480.000310000000000000
          Height = 11.338590000000000000
          DataSetName = 'Tomador'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            
              '[Tomador."XLgr"] [IIF(<Tomador."Nro"> <> '#39#39','#39', N'#186#39','#39#39')] [Tomador' +
              '."Nro"] [Tomador."XCpl"] - [Tomador."XBairro"]      ')
          ParentFont = False
        end
        object TomadorCNPJ: TfrxMemoView
          AllowVectorExport = True
          Left = 44.811070000000000000
          Top = 205.393630000000000000
          Width = 158.740260000000000000
          Height = 11.338590000000000000
          DataSetName = 'Tomador'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."CNPJ"] ')
          ParentFont = False
        end
        object TomadorXMun: TfrxMemoView
          AllowVectorExport = True
          Left = 413.527830000000000000
          Top = 179.495980000000000000
          Width = 196.535560000000000000
          Height = 11.338590000000000000
          DataSetName = 'Tomador'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."XMun"]')
          ParentFont = False
          WordWrap = False
        end
        object TomadorCEP: TfrxMemoView
          AllowVectorExport = True
          Left = 671.756340000000000000
          Top = 179.495980000000000000
          Width = 71.811070000000000000
          Height = 11.338590000000000000
          DataSetName = 'Tomador'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."CEP"]')
          ParentFont = False
          WordWrap = False
        end
        object TomadorXPais: TfrxMemoView
          AllowVectorExport = True
          Left = 543.929500000000000000
          Top = 193.055040000000000000
          Width = 393.071120000000000000
          Height = 11.338590000000000000
          DataSetName = 'Tomador'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."XPais"]')
          ParentFont = False
        end
        object VolumesProduto: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559055120000000000
          Top = 233.070810000000000000
          Width = 351.496290000000000000
          Height = 11.338590000000000000
          DataField = 'Produto'
          DataSetName = 'Volumes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Volumes."Produto"]')
          ParentFont = False
          WordWrap = False
        end
        object VolumesCaracteristicaCarga: TfrxMemoView
          AllowVectorExport = True
          Left = 370.393700787402000000
          Top = 233.070810000000000000
          Width = 219.212740000000000000
          Height = 11.338590000000000000
          DataField = 'CaracteristicaCarga'
          DataSetName = 'Volumes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Volumes."CaracteristicaCarga"]')
          ParentFont = False
          WordWrap = False
        end
        object VolumesValorServico: TfrxMemoView
          AllowVectorExport = True
          Left = 631.740570000000000000
          Top = 233.070810000000000000
          Width = 105.826840000000000000
          Height = 11.338590000000000000
          DataField = 'ValorServico'
          DataSetName = 'Volumes'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Volumes."ValorServico"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo109: TfrxMemoView
          AllowVectorExport = True
          Left = 46.252010000000000000
          Top = 86.448669999999990000
          Width = 34.015770000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Remetente."UF"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 45.354360000000000000
          Top = 102.346320000000000000
          Width = 321.260050000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Expedidor."XNome"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo65: TfrxMemoView
          AllowVectorExport = True
          Left = 45.354360000000000000
          Top = 114.684910000000000000
          Width = 321.260050000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[Expedidor."XLgr"] [IIF(<Expedidor."Nro"> <> '#39#39','#39', N'#186#39','#39#39')] [Exp' +
              'edidor."Nro"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo66: TfrxMemoView
          AllowVectorExport = True
          Left = 45.354360000000000000
          Top = 126.023500000000000000
          Width = 207.874150000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Expedidor."XBairro"]')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          AllowVectorExport = True
          Left = 45.354360000000000000
          Top = 138.141620000000000000
          Width = 192.756030000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Expedidor."XMun"]')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 45.354360000000000000
          Top = 150.700680000000000000
          Width = 139.842610000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Expedidor."CNPJ"]')
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 111.354360000000000000
          Top = 162.259740000000000000
          Width = 143.622140000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Expedidor."XPais"]')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 227.874150000000000000
          Top = 150.700680000000000000
          Width = 136.063080000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Expedidor."IE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 279.008040000000000000
          Top = 162.259740000000000000
          Width = 86.929190000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Expedidor."Fone"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 279.008040000000000000
          Top = 138.141620000000000000
          Width = 86.929190000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Expedidor."CEP"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 45.354360000000000000
          Top = 162.259740000000000000
          Width = 34.015770000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Expedidor."UF"]')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 26.755720000000000000
          Width = 313.700990000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Destinatario."XNome"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 39.094310000000010000
          Width = 321.260050000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[Destinatario."XLgr"] [IIF(<Destinatario."Nro"> <> '#39#39','#39', N'#186#39','#39#39')' +
              '] [Destinatario."Nro"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 50.432900000000020000
          Width = 207.874150000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Destinatario."XBairro"]')
          ParentFont = False
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 62.551020000000000000
          Width = 192.756030000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Destinatario."XMun"]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 75.110079999999990000
          Width = 128.504020000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Destinatario."CNPJCPF"]')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 487.086890000000000000
          Top = 86.669140000000030000
          Width = 143.622140000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Destinatario."XPais"]')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 600.606680000000000000
          Top = 75.110079999999990000
          Width = 136.063080000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Destinatario."IE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Left = 654.740570000000000000
          Top = 86.669140000000030000
          Width = 86.929190000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Destinatario."Fone"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo110: TfrxMemoView
          AllowVectorExport = True
          Left = 654.740570000000000000
          Top = 62.551020000000000000
          Width = 86.929190000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Destinatario."CEP"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo111: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 86.669140000000030000
          Width = 34.015770000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Destinatario."UF"]')
          ParentFont = False
        end
        object Memo112: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 102.346320000000000000
          Width = 313.700990000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Recebedor."XNome"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo113: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 114.684910000000000000
          Width = 321.260050000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[Recebedor."XLgr"] [IIF(<Recebedor."Nro"> <> '#39#39','#39', N'#186#39','#39#39')] [Rec' +
              'ebedor."Nro"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo114: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 126.023500000000000000
          Width = 207.874150000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Recebedor."XBairro"]')
          ParentFont = False
        end
        object Memo115: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 138.141620000000000000
          Width = 192.756030000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Recebedor."XMun"]')
          ParentFont = False
        end
        object Memo116: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 150.700680000000000000
          Width = 128.504020000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Recebedor."CNPJ"]')
          ParentFont = False
        end
        object Memo117: TfrxMemoView
          AllowVectorExport = True
          Left = 487.086890000000000000
          Top = 162.259740000000000000
          Width = 143.622140000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Recebedor."XPais"]')
          ParentFont = False
        end
        object Memo118: TfrxMemoView
          AllowVectorExport = True
          Left = 600.606680000000000000
          Top = 150.700680000000000000
          Width = 136.063080000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Recebedor."IE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo119: TfrxMemoView
          AllowVectorExport = True
          Left = 654.740570000000000000
          Top = 162.259740000000000000
          Width = 86.929190000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Recebedor."Fone"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo120: TfrxMemoView
          AllowVectorExport = True
          Left = 654.740570000000000000
          Top = 138.141620000000000000
          Width = 86.929190000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Recebedor."CEP"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo121: TfrxMemoView
          AllowVectorExport = True
          Left = 427.086890000000000000
          Top = 162.259740000000000000
          Width = 34.015770000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Recebedor."UF"]')
          ParentFont = False
        end
        object Memo122: TfrxMemoView
          AllowVectorExport = True
          Left = 627.181510000000000000
          Top = 179.495980000000000000
          Width = 26.456710000000000000
          Height = 11.338590000000000000
          DataSetName = 'Tomador'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."UF"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo123: TfrxMemoView
          AllowVectorExport = True
          Left = 245.669450000000000000
          Top = 204.393630000000000000
          Width = 120.944960000000000000
          Height = 11.338590000000000000
          DataSetName = 'Tomador'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."IE"]')
          ParentFont = False
        end
        object Memo124: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850650000000000000
          Top = 204.393630000000000000
          Width = 128.504020000000000000
          Height = 11.338590000000000000
          DataSetName = 'Tomador'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."Fone"]')
          ParentFont = False
        end
      end
      object ChildNF: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 28.346456690000000000
        Top = 1390.867040000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Top = 17.007874019999920000
          Width = 372.283464570000000000
          Height = 11.338572910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            
              'TP DOC.                 CNPJ/CPF EMITENTE                       ' +
              '                                  S'#201'RIE / NUMERO DOCUMENTO'
            '  ')
          ParentFont = False
          WordWrap = False
        end
        object Memo53: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'DOCUMENTOS ORIGIN'#193'RIOS')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 372.283464570000000000
          Top = 17.007874019999920000
          Width = 372.283464570000000000
          Height = 11.338572910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            
              'TP DOC.                 CNPJ/CPF EMITENTE                       ' +
              '                                  S'#201'RIE / NUMERO DOCUMENTO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object MasterData3: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        Height = 13.118102910000000000
        ParentFont = False
        Top = 1443.780460000000000000
        Width = 744.567410000000000000
        OnAfterPrint = 'MasterData3OnAfterPrint'
        AllowSplit = True
        Columns = 2
        ColumnWidth = 372.283464566929000000
        DataSetName = 'DadosNotasFiscais'
        KeepHeader = True
        PrintIfDetailEmpty = True
        RowCount = 0
        object DadosNotasFiscaisTextoImpressao: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 13.118102910000000000
          DataSetName = 'DadosNotasFiscais'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            
              '[DadosNotasFiscais."tpDoc"] [IIF(<DadosNotasFiscais."ChaveAcesso' +
              '"><>'#39#39','#39'Chave : '#39'+<DadosNotasFiscais."ChaveAcesso">,<DadosNotasF' +
              'iscais."TextoImpressao">)]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo157: TfrxMemoView
          AllowVectorExport = True
          Left = 372.283464570000000000
          Width = 744.567410000000000000
          Height = 13.118102910000000000
          DataSetName = 'DadosNotasFiscais'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.100000000000000000
          ParentFont = False
        end
      end
      object MasterData7: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Top = 1122.520410000000000000
        Width = 744.567410000000000000
        Child = frxReport1.ChildQtdCarga
        DataSetName = 'Volumes'
        RowCount = 0
      end
      object ChildQtdCarga: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 43.464566930000000000
        Top = 1145.197590000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Top = 0.110075119999919500
          Width = 106.960629920000000000
          Height = 43.464566930000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TIPO MEDIDA   QTD/UN.MEDIDA')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 370.015748030000000000
          Top = 0.110075119999919500
          Width = 45.725620840000000000
          Height = 43.464566930000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'QTD. VOL')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 415.914966670000000000
          Top = 0.110075119999919500
          Width = 328.652443330000000000
          Height = 11.287401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME DA SEGURADORA')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 415.834880000000000000
          Top = 11.397476690000080000
          Width = 117.165430000000000000
          Height = 32.177165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'RESPONS'#193'VEL')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 533.118430000000000000
          Top = 11.397476690000080000
          Width = 109.606370000000000000
          Height = 32.177165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'N'#218'MERO DA APOLICE')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 642.519685040000000000
          Top = 11.397476690000080000
          Width = 102.047310000000000000
          Height = 32.177165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NUMERO DA AVERBA'#199#195'O')
          ParentFont = False
        end
        object Memo99: TfrxMemoView
          AllowVectorExport = True
          Left = 320.881889760000000000
          Top = 0.110075119999919500
          Width = 49.133858270000000000
          Height = 43.464566930000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'CUBAGEM(M'#179')')
          ParentFont = False
        end
        object SeguroRESPONSAVEL: TfrxMemoView
          AllowVectorExport = True
          Left = 419.614410000000000000
          Top = 21.816764364999930000
          Width = 109.606370000000000000
          Height = 11.338590000000000000
          DataField = 'RESPONSAVEL'
          DataSetName = 'Seguro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Seguro."RESPONSAVEL"]')
          ParentFont = False
        end
        object SeguroNOMESEGURADORA: TfrxMemoView
          AllowVectorExport = True
          Left = 498.323130000000000000
          Top = 0.078539999999975410
          Width = 245.669450000000000000
          Height = 11.338590000000000000
          DataField = 'NOMESEGURADORA'
          DataSetName = 'Seguro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Seguro."NOMESEGURADORA"]')
          ParentFont = False
        end
        object SeguroNUMEROAPOLICE: TfrxMemoView
          AllowVectorExport = True
          Left = 535.008195000000000000
          Top = 21.816764364999930000
          Width = 105.826840000000000000
          Height = 11.338590000000000000
          DataSetName = 'Seguro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Seguro."NUMEROAPOLICE"]')
          ParentFont = False
        end
        object SeguroNUMEROAVERBACAO: TfrxMemoView
          AllowVectorExport = True
          Left = 646.299215040000000000
          Top = 21.816764359999980000
          Width = 94.488250000000000000
          Height = 11.338590000000000000
          DataField = 'NUMEROAVERBACAO'
          DataSetName = 'Seguro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Seguro."NUMEROAVERBACAO"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 106.960629920000000000
          Top = 0.110075119999919500
          Width = 106.960629920000000000
          Height = 43.464566930000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TIPO MEDIDA   QTD/UN.MEDIDA')
          ParentFont = False
        end
        object Memo125: TfrxMemoView
          AllowVectorExport = True
          Left = 213.921259840000000000
          Top = 0.110075119999919500
          Width = 106.960629920000000000
          Height = 43.464566930000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TIPO MEDIDA   QTD/UN.MEDIDA')
          ParentFont = False
        end
        object Memo126: TfrxMemoView
          AllowVectorExport = True
          Left = 322.771638895000000000
          Top = 12.393533584999890000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataSetName = 'Seguro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Volumes."MCub"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo166: TfrxMemoView
          AllowVectorExport = True
          Left = 372.283451140000000000
          Top = 12.393533584999890000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DataSetName = 'Seguro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Volumes."QVol"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Subreport4: TfrxSubreport
          AllowVectorExport = True
          Top = 11.338590000000070000
          Width = 97.988250000000000000
          Height = 17.397650000000000000
          Page = frxReport1.Page5
        end
      end
      object ChildDocAnterior: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 33.795300000000000000
        Top = 1991.812310000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object MCabDocAnterior: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 13.228344020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'DOCUMENTOS DE TRANSPORTE ANTERIOR')
          ParentFont = False
          VAlign = vaCenter
        end
        object Subreport5: TfrxSubreport
          AllowVectorExport = True
          Top = 13.228346456692860000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Page = frxReport1.Page6
        end
      end
      object ChildAnuladoComple: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 49.133880240000000000
        Top = 1840.631110000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo181: TfrxMemoView
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'CHAVE DO CT-E ANULADO/COMPLEMENTADO')
          ParentFont = False
        end
        object Memo182: TfrxMemoView
          AllowVectorExport = True
          Top = 15.118120000000090000
          Width = 744.567410000000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object Memo183: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 26.456709999999930000
          Width = 514.016080000000000000
          Height = 15.118120000000000000
          DataSetName = 'CalculoImposto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[AnuladoComple."Chave"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object ChildFisco: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 0.322501190000000000
        Top = 1946.457950000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
      end
      object ChildProdutosPerigosos: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 35.638479970000000000
        Top = 1587.402600000000000000
        Width = 744.567410000000000000
        Child = frxReport1.ChildRodo
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo186: TfrxMemoView
          AllowVectorExport = True
          Left = 651.619960550000000000
          Top = 14.553839359999980000
          Width = 92.976377950000000000
          Height = 21.074289630000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'QTD. TOT. PRODUTO')
          ParentFont = False
        end
        object Memo185: TfrxMemoView
          AllowVectorExport = True
          Left = 612.319536560000000000
          Top = 14.553839359999980000
          Width = 39.300423990000000000
          Height = 21.074289630000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'G. EMBAL.')
          ParentFont = False
        end
        object Memo187: TfrxMemoView
          AllowVectorExport = True
          Left = 465.231884060000000000
          Top = 14.553839359999980000
          Width = 146.895485710000000000
          Height = 21.074289630000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CLASSE / SUBCLASSE E RISCO SUBSIDI'#193'RIO')
          ParentFont = False
        end
        object Memo191: TfrxMemoView
          AllowVectorExport = True
          Left = 59.791051660000000000
          Top = 14.553839359999980000
          Width = 405.358194290000000000
          Height = 21.074289630000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME APROPRIADO')
          ParentFont = False
        end
        object Memo103: TfrxMemoView
          AllowVectorExport = True
          Top = 0.254064319999997700
          Width = 744.567410000000000000
          Height = 14.299775040000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'INFORMA'#199#213'ES SOBRE OS PRODUTOS PERIGOSOS')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo184: TfrxMemoView
          AllowVectorExport = True
          Top = 14.553839359999980000
          Width = 61.255519000000000000
          Height = 21.074289630000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NRO ONU')
          ParentFont = False
        end
        object Subreport6: TfrxSubreport
          AllowVectorExport = True
          Top = 24.566929130000060000
          Width = 94.488250000000000000
          Height = 7.158519570000000000
          Page = frxReport1.Page7
        end
      end
      object MasterData8: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 0.503266960000000000
        Top = 1969.135130000000000000
        Width = 744.567410000000000000
        Child = frxReport1.ChildDocAnterior
        DataSetName = 'DocAnterior'
        RowCount = 0
      end
    end
    object Page3: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 7.000000000000000000
      RightMargin = 6.000000000000000000
      TopMargin = 7.000000000000000000
      BottomMargin = 7.000000000000000000
      Frame.Typ = []
      LargeDesignHeight = True
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 15.118120000000000000
        Top = 49.133890000000000000
        Width = 744.567410000000000000
        Columns = 3
        ColumnWidth = 181.417322834646000000
        ColumnGap = 9.448818897637800000
        DataSetName = 'ComponentesPrestacao'
        RowCount = 0
        Stretched = True
        object ComponentesPrestacaoNome: TfrxMemoView
          AllowVectorExport = True
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'Nome'
          DataSetName = 'ComponentesPrestacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            '[ComponentesPrestacao."Nome"]')
          ParentFont = False
        end
        object ComponentesPrestacaoValor: TfrxMemoView
          AllowVectorExport = True
          Left = 111.047310000000000000
          Width = 69.811070000000000000
          Height = 15.118120000000000000
          DataField = 'Valor'
          DataSetName = 'ComponentesPrestacao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          HideZeros = True
          Memo.UTF8W = (
            '[ComponentesPrestacao."Valor"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object Header2: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 11.338590000000000000
        Top = 18.897650000000000000
        Width = 744.567410000000000000
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Top = 0.338590000000000000
          Width = 94.488250000000000000
          Height = 10.582674720000000000
          DataSetName = 'ComponentesPrestacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'NOME')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 111.047310000000000000
          Top = 0.338590000000000000
          Width = 69.811070000000000000
          Height = 10.582674720000000000
          DataSetName = 'ComponentesPrestacao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR')
          ParentFont = False
          WordWrap = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 191.535560000000000000
          Top = 0.338590000000000000
          Width = 94.488250000000000000
          Height = 10.582674720000000000
          DataSetName = 'ComponentesPrestacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'NOME')
          ParentFont = False
        end
        object Memo104: TfrxMemoView
          AllowVectorExport = True
          Left = 302.464750000000000000
          Top = 0.338590000000000000
          Width = 69.811070000000000000
          Height = 10.582674720000000000
          DataSetName = 'ComponentesPrestacao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR')
          ParentFont = False
          WordWrap = False
        end
        object Memo105: TfrxMemoView
          AllowVectorExport = True
          Left = 382.055350000000000000
          Top = 0.338590000000000000
          Width = 94.488250000000000000
          Height = 10.582674720000000000
          DataSetName = 'ComponentesPrestacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          GapX = 4.000000000000000000
          Memo.UTF8W = (
            'NOME')
          ParentFont = False
        end
        object Memo106: TfrxMemoView
          AllowVectorExport = True
          Left = 494.102660000000000000
          Top = 0.338590000000000000
          Width = 69.811070000000000000
          Height = 10.582674720000000000
          DataSetName = 'ComponentesPrestacao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR')
          ParentFont = False
          WordWrap = False
        end
      end
    end
    object Page2: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 7.000000000000000000
      RightMargin = 6.000000000000000000
      TopMargin = 7.000000000000000000
      BottomMargin = 7.000000000000000000
      Frame.Typ = []
      LargeDesignHeight = True
      MirrorMode = []
      object MasterData5: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 11.338582680000000000
        Top = 18.897650000000000000
        Width = 226.771800000000000000
        DataSetName = 'Veiculos'
        RowCount = 4
        Stretched = True
        object Memo148: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Veiculos."tpVeic"]')
          ParentFont = False
        end
        object Memo149: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 60.472480000000000000
          Width = 68.031540000000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Veiculos."PLACA"]')
          ParentFont = False
        end
        object Memo152: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 147.401670000000000000
          Width = 79.370130000000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Veiculos."RNTRC"]')
          ParentFont = False
        end
        object Memo153: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 128.504020000000000000
          Width = 18.897650000000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.100000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Veiculos."UF"]')
          ParentFont = False
        end
      end
    end
    object Page4: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 7.000000000000000000
      RightMargin = 6.000000000000000000
      TopMargin = 7.000000000000000000
      BottomMargin = 7.000000000000000000
      Frame.Typ = []
      LargeDesignHeight = True
      MirrorMode = []
      object MasterData4: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 11.338590000000000000
        Top = 16.000000000000000000
        Width = 423.307360000000000000
        DataSetName = 'Motorista'
        RowCount = 0
        object Memo164: TfrxMemoView
          AllowVectorExport = True
          Width = 238.110390000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Motorista."xNome"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo165: TfrxMemoView
          AllowVectorExport = True
          Left = 249.448980000000000000
          Width = 162.519790000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Motorista."CPF"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
    object Page5: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 7.000000000000000000
      RightMargin = 6.000000000000000000
      TopMargin = 7.000000000000000000
      BottomMargin = 7.000000000000000000
      Frame.Typ = []
      LargeDesignHeight = True
      MirrorMode = []
      object MasterData6: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 11.338590000000000000
        Top = 18.897650000000000000
        Width = 321.260050000000000000
        Columns = 3
        ColumnWidth = 106.960629921260000000
        DataSetName = 'Volumes'
        RowCount = 0
        object Memo168: TfrxMemoView
          AllowVectorExport = True
          Width = 60.472480000000000000
          Height = 11.338590000000000000
          DataSetName = 'Seguro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Volumes."DescTipo"]')
          ParentFont = False
        end
        object Memo169: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Width = 45.354360000000000000
          Height = 11.338590000000000000
          DataSetName = 'Seguro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Volumes."QMedida"]/[Volumes."UnMedida"]')
          ParentFont = False
        end
      end
    end
    object Page6: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 7.000000000000000000
      RightMargin = 6.000000000000000000
      TopMargin = 7.000000000000000000
      BottomMargin = 7.000000000000000000
      Frame.Typ = []
      LargeDesignHeight = True
      MirrorMode = []
      object GHDocAnterior: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 11.338590000000000000
        Top = 18.897650000000000000
        Width = 744.567410000000000000
        Condition = 'DocAnterior."CNPJCPF"'
        object Memo167: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            
              'NOME:                                                           ' +
              '                                          CNPJ:                 ' +
              '                                        IE:                     ' +
              '                               UF:')
          ParentFont = False
        end
        object Memo171: TfrxMemoView
          AllowVectorExport = True
          Left = 34.015770000000000000
          Width = 196.535560000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[DocAnterior."xNome"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo172: TfrxMemoView
          AllowVectorExport = True
          Left = 260.787570000000000000
          Width = 109.606370000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[DocAnterior."CNPJCPF"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo173: TfrxMemoView
          AllowVectorExport = True
          Left = 389.291590000000000000
          Width = 98.267780000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[DocAnterior."IE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo174: TfrxMemoView
          AllowVectorExport = True
          Left = 510.236550000000000000
          Width = 98.267780000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[DocAnterior."UF"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object MDDocAnterior: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 11.338590000000000000
        Top = 49.133890000000000000
        Width = 744.567410000000000000
        DataSetName = 'DocAnterior'
        RowCount = 0
        object Memo175: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.100000000000000000
          Memo.UTF8W = (
            
              'TIPO:                         S'#201'RIE:                     N'#218'MERO:' +
              '                                        EMISS'#195'O:                ' +
              '                        CHAVE:')
          ParentFont = False
        end
        object Memo176: TfrxMemoView
          AllowVectorExport = True
          Left = 26.456710000000000000
          Width = 41.574830000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[DocAnterior."Tipo"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo177: TfrxMemoView
          AllowVectorExport = True
          Left = 102.047310000000000000
          Width = 34.015770000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[DocAnterior."Serie"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo178: TfrxMemoView
          AllowVectorExport = True
          Left = 181.417440000000000000
          Width = 75.590600000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[DocAnterior."nDoc"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo179: TfrxMemoView
          AllowVectorExport = True
          Left = 302.362400000000000000
          Width = 71.811070000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[DocAnterior."dEmi"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo180: TfrxMemoView
          AllowVectorExport = True
          Left = 415.748300000000000000
          Width = 230.551330000000000000
          Height = 11.338590000000000000
          DataSetName = 'Destinatario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[DocAnterior."Chave"]')
          ParentFont = False
          WordWrap = False
        end
      end
    end
    object Page7: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 7.000000000000000000
      RightMargin = 6.000000000000000000
      TopMargin = 7.000000000000000000
      BottomMargin = 7.000000000000000000
      Frame.Typ = []
      LargeDesignHeight = True
      MirrorMode = []
      object MasterDataProdutosPerigosos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Height = 10.050784240000000000
        ParentFont = False
        Top = 18.897650000000000000
        Width = 744.567410000000000000
        DataSetName = 'ProdutosPerigosos'
        KeepHeader = True
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo188: TfrxMemoView
          AllowVectorExport = True
          Top = 0.224015030000000000
          Width = 54.457328570000000000
          Height = 9.826769210000000000
          DataSetName = 'ModalRodoviario'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[ProdutosPerigosos."nONU"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object ProdutosPerigososxNomeAE: TfrxMemoView
          AllowVectorExport = True
          Left = 59.791051660000000000
          Top = 0.224015030000000000
          Width = 399.201608570000000000
          Height = 9.826769210000000000
          DataField = 'xNomeAE'
          DataSetName = 'ProdutosPerigosos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.500000000000000000
          HAlign = haBlock
          Memo.UTF8W = (
            '[ProdutosPerigosos."xNomeAE"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object ProdutosPerigososxClaRisco: TfrxMemoView
          AllowVectorExport = True
          Left = 465.231884060000000000
          Top = 0.224015030000000000
          Width = 143.474335720000000000
          Height = 9.826769210000000000
          DataField = 'xClaRisco'
          DataSetName = 'ProdutosPerigosos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.500000000000000000
          HAlign = haBlock
          Memo.UTF8W = (
            '[ProdutosPerigosos."xClaRisco"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo189: TfrxMemoView
          AllowVectorExport = True
          Left = 612.319536560000000000
          Top = 0.224015030000000000
          Width = 38.331478580000000000
          Height = 9.826769210000000000
          DataSetName = 'ProdutosPerigosos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[ProdutosPerigosos."grEmb"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo190: TfrxMemoView
          AllowVectorExport = True
          Left = 651.589686980000000000
          Top = 0.224015030000000000
          Width = 93.354330710000000000
          Height = 9.826769210000000000
          DataSetName = 'ProdutosPerigosos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[ProdutosPerigosos."qTotProd"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
end
