object DMCTe: TDMCTe
  OldCreateOrder = False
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
      
        '   left outer join tb_cliente on (tb_conhecimento_transp.cte_tom' +
        'ardor = tb_cliente.cli_id)'
      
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
end
