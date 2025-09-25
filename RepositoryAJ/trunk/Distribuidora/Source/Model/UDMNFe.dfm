object DMNFe: TDMNFe
  Height = 559
  Width = 1097
  object ACBrNFeDANFEFast: TACBrNFeDANFEFR
    PathPDF = 'C:\Program Files (x86)\Embarcadero\RAD Studio\12.0\bin\'
    Sistema = 'C'#243'digo UP!'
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
    CasasDecimais.qCom = 3
    CasasDecimais.vUnCom = 2
    CasasDecimais.MaskqCom = ',0.00##'
    CasasDecimais.MaskvUnCom = ',0.00##'
    CasasDecimais.Aliquota = 2
    CasasDecimais.MaskAliquota = ',0.00'
    ExibeTotalTributosItem = True
    ExpandirDadosAdicionaisAuto = True
    ExibeCampoDePagamento = eipQuadro
    FormularioContinuo = True
    EspessuraBorda = 1
    BorderIcon = [biSystemMenu, biMinimize, biMaximize]
    ThreadSafe = False
    Left = 304
    Top = 40
  end
  object ACBrNFeNota: TACBrNFe
    MAIL = ACBrMail
    Configuracoes.Geral.SSLLib = libCustom
    Configuracoes.Geral.SSLCryptLib = cryWinCrypt
    Configuracoes.Geral.SSLHttpLib = httpWinHttp
    Configuracoes.Geral.SSLXmlSignLib = xsNone
    Configuracoes.Geral.ExibirErroSchema = False
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.ValidarDigest = False
    Configuracoes.Geral.AtualizarXMLCancelado = True
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'MG'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.AjustaAguardaConsultaRet = True
    Configuracoes.WebServices.Salvar = True
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.RespTec.IdCSRT = 0
    DANFE = ACBrNFeDANFCEFR
    Left = 136
    Top = 40
  end
  object ACBrMail: TACBrMail
    Host = '127.0.0.1'
    Port = '25'
    SetSSL = False
    SetTLS = False
    Attempts = 3
    DefaultCharset = UTF_8
    IDECharset = CP1252
    Left = 480
    Top = 40
  end
  object fdqryTB_NOTA_FISCAL: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_emp_conf_nfe.empn_ws_ambiente,'
      '    tb_nota_fiscal_nfe.nfe_versao,'
      '    tb_emp_conf_nfe.empn_dt_hr_cont,'
      '    tb_emp_conf_nfe.empn_motivo_cont,'
      '    tb_emp_conf_nfe.empn_ws_uf,'
      '    tb_cidade.cid_codigo_municipio,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_fantasia,'
      '    tb_empresa.emp_cnpj,'
      '    tb_empresa.emp_ie,'
      '    tb_empresa.emp_insc_municipal,'
      '    tb_empresa.emp_crt,'
      '    tb_empresa.emp_endereco,'
      '    tb_empresa.emp_complemento,'
      '    tb_empresa.emp_numero,'
      '    tb_empresa.emp_bairro,'
      '    tb_empresa.emp_cidade,'
      '    tb_empresa.emp_cep,'
      '    tb_empresa.emp_telefone,'
      '    tb_empresa.emp_fax,'
      '    tb_empresa.emp_celular,'
      '    tb_empresa.emp_email,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_estado.est_pais,'
      '    tb_pais.pai_nome,'
      '    tb_pais.pai_codigo,'
      '    tb_natureza_operacao.nop_descricao_nf,'
      '    tb_natureza_operacao.nop_cfop,'
      '    tb_natureza_operacao.NOP_CFOP_INTERESTADUAL,'
      '    tb_nota_fiscal.*,'
      '    tb_nota_fiscal_nfe.nfe_forma_emissao,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal_nfe.nfe_ambiente,'
      '    tb_nota_fiscal_nfe.nfe_cnf,'
      '    tb_forma_pagto.fpg_nota_fiscal'
      'from tb_nota_fiscal'
      
        '   inner join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa =' +
        ' tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_' +
        'nota_fiscal_nfe.nfe_notafiscal)'
      
        '   inner join tb_empresa on (tb_nota_fiscal.nf_empresa = tb_empr' +
        'esa.emp_id)'
      
        '   inner join tb_emp_conf_nfe on (tb_empresa.emp_id = tb_emp_con' +
        'f_nfe.empn_empresa)'
      
        '   left outer join tb_cidade on (tb_empresa.emp_cidade = tb_cida' +
        'de.cid_id)'
      
        '   inner join tb_estado on (tb_cidade.cid_estado = tb_estado.est' +
        '_id)'
      '   inner join tb_pais on (tb_estado.est_pais = tb_pais.pai_id)'
      
        '   inner join tb_natureza_operacao on (tb_nota_fiscal.nf_naturez' +
        'a_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_forma_pagto on (tb_nota_fiscal.nf_forma_pa' +
        'gto = tb_forma_pagto.fpg_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_id = :nf_id)'
      '   )')
    Left = 144
    Top = 128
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
    object fdqryTB_NOTA_FISCALEMPN_WS_AMBIENTE: TIntegerField
      FieldName = 'EMPN_WS_AMBIENTE'
      Origin = 'EMPN_WS_AMBIENTE'
    end
    object fdqryTB_NOTA_FISCALNFE_VERSAO: TStringField
      FieldName = 'NFE_VERSAO'
      Origin = 'NFE_VERSAO'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALEMPN_MOTIVO_CONT: TStringField
      FieldName = 'EMPN_MOTIVO_CONT'
      Origin = 'EMPN_MOTIVO_CONT'
      Size = 255
    end
    object fdqryTB_NOTA_FISCALEMPN_WS_UF: TStringField
      FieldName = 'EMPN_WS_UF'
      Origin = 'EMPN_WS_UF'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALCID_CODIGO_MUNICIPIO: TStringField
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALEMP_RAZAO_SOCIAL: TStringField
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object fdqryTB_NOTA_FISCALEMP_CNPJ: TStringField
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object fdqryTB_NOTA_FISCALEMP_IE: TStringField
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      Size = 18
    end
    object fdqryTB_NOTA_FISCALEMP_CRT: TIntegerField
      FieldName = 'EMP_CRT'
      Origin = 'EMP_CRT'
    end
    object fdqryTB_NOTA_FISCALEMP_ENDERECO: TStringField
      FieldName = 'EMP_ENDERECO'
      Origin = 'EMP_ENDERECO'
      Size = 80
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEV: TBCDField
      DisplayLabel = 'Valor IPI Devolvido'
      FieldName = 'NF_VALOR_IPI_DEV'
      Origin = 'NF_VALOR_IPI_DEV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST: TBCDField
      DisplayLabel = 'Valor FCP ST'
      FieldName = 'NF_VALOR_FCP_ST'
      Origin = 'NF_VALOR_FCP_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP_UF_DEST: TBCDField
      DisplayLabel = 'Valor FCP UF Destino'
      FieldName = 'NF_VALOR_FCP_UF_DEST'
      Origin = 'NF_VALOR_FCP_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST_RET: TBCDField
      DisplayLabel = 'Valor FCP ST Retido'
      FieldName = 'NF_VALOR_FCP_ST_RET'
      Origin = 'NF_VALOR_FCP_ST_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALEMP_COMPLEMENTO: TStringField
      FieldName = 'EMP_COMPLEMENTO'
      Origin = 'EMP_COMPLEMENTO'
    end
    object fdqryTB_NOTA_FISCALEMP_NUMERO: TStringField
      FieldName = 'EMP_NUMERO'
      Origin = 'EMP_NUMERO'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALEMP_BAIRRO: TStringField
      FieldName = 'EMP_BAIRRO'
      Origin = 'EMP_BAIRRO'
      Size = 50
    end
    object fdqryTB_NOTA_FISCALEMP_CEP: TStringField
      FieldName = 'EMP_CEP'
      Origin = 'EMP_CEP'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALEMP_TELEFONE: TStringField
      FieldName = 'EMP_TELEFONE'
      Origin = 'EMP_TELEFONE'
    end
    object fdqryTB_NOTA_FISCALEMP_FAX: TStringField
      FieldName = 'EMP_FAX'
      Origin = 'EMP_FAX'
    end
    object fdqryTB_NOTA_FISCALEMP_CELULAR: TStringField
      FieldName = 'EMP_CELULAR'
      Origin = 'EMP_CELULAR'
    end
    object fdqryTB_NOTA_FISCALEMP_EMAIL: TStringField
      FieldName = 'EMP_EMAIL'
      Origin = 'EMP_EMAIL'
      Size = 50
    end
    object fdqryTB_NOTA_FISCALCID_NOME: TStringField
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryTB_NOTA_FISCALEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALEST_PAIS: TIntegerField
      FieldName = 'EST_PAIS'
      Origin = 'EST_PAIS'
    end
    object fdqryTB_NOTA_FISCALEMPN_DT_HR_CONT: TSQLTimeStampField
      FieldName = 'EMPN_DT_HR_CONT'
      Origin = 'EMPN_DT_HR_CONT'
    end
    object fdqryTB_NOTA_FISCALPAI_NOME: TStringField
      FieldName = 'PAI_NOME'
      Origin = 'PAI_NOME'
      Required = True
      Size = 50
    end
    object fdqryTB_NOTA_FISCALPAI_CODIGO: TStringField
      FieldName = 'PAI_CODIGO'
      Origin = 'PAI_CODIGO'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TRIB_MUNICIPAIS: TBCDField
      DisplayLabel = 'Valor Trib. Municipais'
      FieldName = 'NF_VALOR_TRIB_MUNICIPAIS'
      Origin = 'NF_VALOR_TRIB_MUNICIPAIS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TRIB_ESTADUAIS: TBCDField
      DisplayLabel = 'Valor Trb. Estaduais'
      FieldName = 'NF_VALOR_TRIB_ESTADUAIS'
      Origin = 'NF_VALOR_TRIB_ESTADUAIS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TRIB_FEDERAIS: TBCDField
      DisplayLabel = 'Valor Trib. Federais'
      FieldName = 'NF_VALOR_TRIB_FEDERAIS'
      Origin = 'NF_VALOR_TRIB_FEDERAIS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_TRIB: TBCDField
      DisplayLabel = 'Valor Total Trib.'
      FieldName = 'NF_VALOR_TOTAL_TRIB'
      Origin = 'NF_VALOR_TOTAL_TRIB'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNOP_DESCRICAO_NF: TStringField
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      Size = 100
    end
    object fdqryTB_NOTA_FISCALNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCALNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCALNF_EMITIR_RECEBER: TStringField
      FieldName = 'NF_EMITIR_RECEBER'
      Origin = 'NF_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA: TStringField
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryTB_NOTA_FISCALNF_DEST_PAIS: TStringField
      DisplayLabel = 'Pa'#237's'
      FieldName = 'NF_DEST_PAIS'
      Origin = 'NF_DEST_PAIS'
      Size = 50
    end
    object fdqryTB_NOTA_FISCALNF_DEST_COD_PAIS: TIntegerField
      DisplayLabel = 'C'#243'd. Pa'#237's'
      FieldName = 'NF_DEST_COD_PAIS'
      Origin = 'NF_DEST_COD_PAIS'
    end
    object fdqryTB_NOTA_FISCALNF_SUBSERIE: TStringField
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_DOC_EXTERIOR: TStringField
      DisplayLabel = 'Doc. Exterior'
      FieldName = 'NF_DOC_EXTERIOR'
      Origin = 'NF_DOC_EXTERIOR'
    end
    object fdqryTB_NOTA_FISCALNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryTB_NOTA_FISCALNF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryTB_NOTA_FISCALNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA: TIntegerField
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryTB_NOTA_FISCALNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON: TBCDField
      DisplayLabel = 'Valor ICMS Desonerado'
      FieldName = 'NF_VALOR_ICMS_DESON'
      Origin = 'NF_VALOR_ICMS_DESON'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryTB_NOTA_FISCALNF_PESSOA: TIntegerField
      FieldName = 'NF_PESSOA'
      Origin = 'NF_PESSOA'
    end
    object fdqryTB_NOTA_FISCALNF_DEST_CNPJ_CPF: TStringField
      FieldName = 'NF_DEST_CNPJ_CPF'
      Origin = 'NF_DEST_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_NOTA_FISCALNF_DEST_IND_IE: TStringField
      FieldName = 'NF_DEST_IND_IE'
      Origin = 'NF_DEST_IND_IE'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_DEST_CONS_FINAL: TStringField
      FieldName = 'NF_DEST_CONS_FINAL'
      Origin = 'NF_DEST_CONS_FINAL'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_DEST_NOME: TStringField
      FieldName = 'NF_DEST_NOME'
      Origin = 'NF_DEST_NOME'
      Size = 100
    end
    object fdqryTB_NOTA_FISCALNF_DEST_LOGRADOURO: TStringField
      FieldName = 'NF_DEST_LOGRADOURO'
      Origin = 'NF_DEST_LOGRADOURO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCALNF_DEST_NUMERO: TStringField
      FieldName = 'NF_DEST_NUMERO'
      Origin = 'NF_DEST_NUMERO'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALNF_DEST_COMPLEMENTO: TStringField
      FieldName = 'NF_DEST_COMPLEMENTO'
      Origin = 'NF_DEST_COMPLEMENTO'
    end
    object fdqryTB_NOTA_FISCALNF_DEST_BAIRRO: TStringField
      FieldName = 'NF_DEST_BAIRRO'
      Origin = 'NF_DEST_BAIRRO'
      Size = 50
    end
    object fdqryTB_NOTA_FISCALNF_DEST_COD_MUNICIPIO: TIntegerField
      FieldName = 'NF_DEST_COD_MUNICIPIO'
      Origin = 'NF_DEST_COD_MUNICIPIO'
    end
    object fdqryTB_NOTA_FISCALNF_DEST_UF: TStringField
      FieldName = 'NF_DEST_UF'
      Origin = 'NF_DEST_UF'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_DEST_CEP: TStringField
      FieldName = 'NF_DEST_CEP'
      Origin = 'NF_DEST_CEP'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALNF_DEST_FONE: TStringField
      FieldName = 'NF_DEST_FONE'
      Origin = 'NF_DEST_FONE'
    end
    object fdqryTB_NOTA_FISCALNF_VOLUME: TIntegerField
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryTB_NOTA_FISCALNF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_MARCA: TStringField
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_NUMERACAO: TStringField
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO: TBCDField
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCALNF_PESO_BRUTO: TBCDField
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCALNF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryTB_NOTA_FISCALNF_PLACA: TStringField
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqryTB_NOTA_FISCALNF_UF_PLACA: TStringField
      FieldName = 'NF_UF_PLACA'
      Origin = 'NF_UF_PLACA'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryTB_NOTA_FISCALNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryTB_NOTA_FISCALNF_IND_PAGTO: TStringField
      FieldName = 'NF_IND_PAGTO'
      Origin = 'NF_IND_PAGTO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_ICMS_FRETE: TBCDField
      FieldName = 'NF_ALIQ_ICMS_FRETE'
      Origin = 'NF_ALIQ_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_USUARIO: TIntegerField
      FieldName = 'NF_USUARIO'
      Origin = 'NF_USUARIO'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_AVISTA: TBCDField
      FieldName = 'NF_VALOR_RECEBER_AVISTA'
      Origin = 'NF_VALOR_RECEBER_AVISTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO: TBCDField
      FieldName = 'NF_VALOR_RECEBER_APRAZO'
      Origin = 'NF_VALOR_RECEBER_APRAZO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'NF_VALOR_RECEBIDO_CHEQUE'
      Origin = 'NF_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'NF_VALOR_TOTAL_RECEBIDO'
      Origin = 'NF_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'NF_VALOR_TOTAL_RECEBER'
      Origin = 'NF_VALOR_TOTAL_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_PARCELADO: TBCDField
      FieldName = 'NF_VALOR_TOTAL_PARCELADO'
      Origin = 'NF_VALOR_TOTAL_PARCELADO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_DIFERENCA: TBCDField
      FieldName = 'NF_VALOR_DIFERENCA'
      Origin = 'NF_VALOR_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_PIS: TBCDField
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_COFINS: TBCDField
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA: TStringField
      FieldName = 'NF_NFE_REFERENCIADA'
      Origin = 'NF_NFE_REFERENCIADA'
      Size = 44
    end
    object fdqryTB_NOTA_FISCALNF_NOTA_FISCAL_IMPORTADA: TIntegerField
      FieldName = 'NF_NOTA_FISCAL_IMPORTADA'
      Origin = 'NF_NOTA_FISCAL_IMPORTADA'
    end
    object fdqryTB_NOTA_FISCALNF_CUSTO_ADICIONAL: TBCDField
      FieldName = 'NF_CUSTO_ADICIONAL'
      Origin = 'NF_CUSTO_ADICIONAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_TOTAL_CUSTO: TBCDField
      FieldName = 'NF_TOTAL_CUSTO'
      Origin = 'NF_TOTAL_CUSTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_CARGA: TIntegerField
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqryTB_NOTA_FISCALNF_SELECIONADO: TStringField
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_DADOS_FISCAIS: TBlobField
      FieldName = 'NF_DADOS_FISCAIS'
      Origin = 'NF_DADOS_FISCAIS'
    end
    object fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA: TIntegerField
      FieldName = 'NF_PEDIDO_COMPRA'
      Origin = 'NF_PEDIDO_COMPRA'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP: TBCDField
      FieldName = 'NF_VALOR_FCP'
      Origin = 'NF_VALOR_FCP'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_ORIGEM: TBCDField
      FieldName = 'NF_VALOR_ICMS_UF_ORIGEM'
      Origin = 'NF_VALOR_ICMS_UF_ORIGEM'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST: TBCDField
      FieldName = 'NF_VALOR_ICMS_UF_DEST'
      Origin = 'NF_VALOR_ICMS_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_CONTA_DEBITO: TIntegerField
      FieldName = 'NF_CONTA_DEBITO'
      Origin = 'NF_CONTA_DEBITO'
    end
    object fdqryTB_NOTA_FISCALNF_CONTA_CREDITO: TIntegerField
      FieldName = 'NF_CONTA_CREDITO'
      Origin = 'NF_CONTA_CREDITO'
    end
    object fdqryTB_NOTA_FISCALNF_VEICULO: TIntegerField
      FieldName = 'NF_VEICULO'
      Origin = 'NF_VEICULO'
    end
    object fdqryTB_NOTA_FISCALNF_GERA_FINANCEIRO: TStringField
      FieldName = 'NF_GERA_FINANCEIRO'
      Origin = 'NF_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_VERSAO_EXE: TStringField
      FieldName = 'NF_VERSAO_EXE'
      Origin = 'NF_VERSAO_EXE'
    end
    object fdqryTB_NOTA_FISCALNFE_FORMA_EMISSAO: TIntegerField
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
    end
    object fdqryTB_NOTA_FISCALNFE_CHAVE_ACESSO: TStringField
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryTB_NOTA_FISCALNFE_AMBIENTE: TIntegerField
      FieldName = 'NFE_AMBIENTE'
      Origin = 'NFE_AMBIENTE'
    end
    object fdqryTB_NOTA_FISCALFPG_NOTA_FISCAL: TStringField
      FieldName = 'FPG_NOTA_FISCAL'
      Origin = 'FPG_NOTA_FISCAL'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_DEST_IE: TStringField
      FieldName = 'NF_DEST_IE'
      Origin = 'NF_DEST_IE'
      Size = 18
    end
    object fdqryTB_NOTA_FISCALNF_TRANSP_CNPJ_CPF: TStringField
      FieldName = 'NF_TRANSP_CNPJ_CPF'
      Origin = 'NF_TRANSP_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_NOTA_FISCALNF_TRANSP_IE: TStringField
      FieldName = 'NF_TRANSP_IE'
      Origin = 'NF_TRANSP_IE'
      Size = 18
    end
    object fdqryTB_NOTA_FISCALNF_TRANSP_NOME: TStringField
      FieldName = 'NF_TRANSP_NOME'
      Origin = 'NF_TRANSP_NOME'
      Size = 100
    end
    object fdqryTB_NOTA_FISCALNF_TRANSP_ENDERECO: TStringField
      FieldName = 'NF_TRANSP_ENDERECO'
      Origin = 'NF_TRANSP_ENDERECO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCALNF_TRANSP_CIDADE: TStringField
      FieldName = 'NF_TRANSP_CIDADE'
      Origin = 'NF_TRANSP_CIDADE'
      Size = 80
    end
    object fdqryTB_NOTA_FISCALNF_TRANSP_UF: TStringField
      FieldName = 'NF_TRANSP_UF'
      Origin = 'NF_TRANSP_UF'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALEMP_FANTASIA: TStringField
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object fdqryTB_NOTA_FISCALEMP_CIDADE: TIntegerField
      FieldName = 'EMP_CIDADE'
      Origin = 'EMP_CIDADE'
    end
    object fdqryTB_NOTA_FISCALNF_DEST_CIDADE_NOME: TStringField
      FieldName = 'NF_DEST_CIDADE_NOME'
      Origin = 'NF_DEST_CIDADE_NOME'
      Size = 80
    end
    object fdqryTB_NOTA_FISCALNF_DEST_CIDADE: TIntegerField
      FieldName = 'NF_DEST_CIDADE'
      Origin = 'NF_DEST_CIDADE'
    end
    object fdqryTB_NOTA_FISCALNF_IND_PRES: TIntegerField
      FieldName = 'NF_IND_PRES'
      Origin = 'NF_IND_PRES'
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS: TBCDField
      FieldName = 'NF_ALIQ_CRED_ICMS'
      Origin = 'NF_ALIQ_CRED_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_CRED_ICMS: TBCDField
      FieldName = 'NF_VALOR_CRED_ICMS'
      Origin = 'NF_VALOR_CRED_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_GRUPO_FATURA: TStringField
      FieldName = 'NF_GRUPO_FATURA'
      Origin = 'NF_GRUPO_FATURA'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_GRUPO_FORMA_PAGTO: TStringField
      FieldName = 'NF_GRUPO_FORMA_PAGTO'
      Origin = 'NF_GRUPO_FORMA_PAGTO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_FORMA_PAGTO_OBS: TStringField
      FieldName = 'NF_FORMA_PAGTO_OBS'
      Origin = 'NF_FORMA_PAGTO_OBS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_METRAGEM_CUBICA: TBCDField
      FieldName = 'NF_METRAGEM_CUBICA'
      Origin = 'NF_METRAGEM_CUBICA'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_COFERENCIA: TBCDField
      FieldName = 'NF_VALOR_COFERENCIA'
      Origin = 'NF_VALOR_COFERENCIA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_CARGA_ORDEM: TIntegerField
      FieldName = 'NF_CARGA_ORDEM'
      Origin = 'NF_CARGA_ORDEM'
    end
    object fdqryTB_NOTA_FISCALNF_RNTRC: TStringField
      FieldName = 'NF_RNTRC'
      Origin = 'NF_RNTRC'
    end
    object fdqryTB_NOTA_FISCALNF_TABELA_PRECO: TIntegerField
      FieldName = 'NF_TABELA_PRECO'
      Origin = 'NF_TABELA_PRECO'
    end
    object fdqryTB_NOTA_FISCALNF_TAB_TIPO: TStringField
      FieldName = 'NF_TAB_TIPO'
      Origin = 'NF_TAB_TIPO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_TAB_VALOR: TBCDField
      FieldName = 'NF_TAB_VALOR'
      Origin = 'NF_TAB_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_PRECO_UTILIZAR: TStringField
      FieldName = 'NF_PRECO_UTILIZAR'
      Origin = 'NF_PRECO_UTILIZAR'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_EMAIL_ENVIADO: TStringField
      FieldName = 'NF_EMAIL_ENVIADO'
      Origin = 'NF_EMAIL_ENVIADO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_EMAIL_DEST: TStringField
      FieldName = 'NF_EMAIL_DEST'
      Origin = 'NF_EMAIL_DEST'
      Size = 100
    end
    object fdqryTB_NOTA_FISCALNF_MOV_EST_GERENCIAL: TStringField
      FieldName = 'NF_MOV_EST_GERENCIAL'
      Origin = 'NF_MOV_EST_GERENCIAL'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_ATUALIZAR_CUSTO: TStringField
      FieldName = 'NF_ATUALIZAR_CUSTO'
      Origin = 'NF_ATUALIZAR_CUSTO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_CUSTO_TOTAL: TBCDField
      FieldName = 'NF_CUSTO_TOTAL'
      Origin = 'NF_CUSTO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ORDEM_SERVICO: TIntegerField
      FieldName = 'NF_ORDEM_SERVICO'
      Origin = 'NF_ORDEM_SERVICO'
    end
    object fdqryTB_NOTA_FISCALNF_SUBSTITUIDA: TStringField
      FieldName = 'NF_SUBSTITUIDA'
      Origin = 'NF_SUBSTITUIDA'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_SUBSTITUTA: TIntegerField
      FieldName = 'NF_SUBSTITUTA'
      Origin = 'NF_SUBSTITUTA'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_II: TBCDField
      FieldName = 'NF_VALOR_BC_II'
      Origin = 'NF_VALOR_BC_II'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_II: TBCDField
      FieldName = 'NF_VALOR_II'
      Origin = 'NF_VALOR_II'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_IMPORTACAO: TStringField
      FieldName = 'NF_IMPORTACAO'
      Origin = 'NF_IMPORTACAO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_CANCELA_PEDIDO: TStringField
      FieldName = 'NF_CANCELA_PEDIDO'
      Origin = 'NF_CANCELA_PEDIDO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_ALTERAR_VOLUME: TStringField
      FieldName = 'NF_ALTERAR_VOLUME'
      Origin = 'NF_ALTERAR_VOLUME'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_GRUPO_REPASSE_ICMS: TStringField
      FieldName = 'NF_GRUPO_REPASSE_ICMS'
      Origin = 'NF_GRUPO_REPASSE_ICMS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_GRUPO_ICMS_EFETIVO: TStringField
      FieldName = 'NF_GRUPO_ICMS_EFETIVO'
      Origin = 'NF_GRUPO_ICMS_EFETIVO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_MOV_ESTOQUE: TStringField
      FieldName = 'NF_MOV_ESTOQUE'
      Origin = 'NF_MOV_ESTOQUE'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNFE_CNF: TIntegerField
      FieldName = 'NFE_CNF'
      Origin = 'NFE_CNF'
    end
    object fdqryTB_NOTA_FISCALNF_DEST_NAO_REG: TStringField
      FieldName = 'NF_DEST_NAO_REG'
      Origin = 'NF_DEST_NAO_REG'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_TIPO_DESCONTO: TStringField
      FieldName = 'NF_TIPO_DESCONTO'
      Origin = 'NF_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_DESCONTO: TBCDField
      FieldName = 'NF_DESCONTO'
      Origin = 'NF_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_TIPO_ACRESCIMO: TStringField
      FieldName = 'NF_TIPO_ACRESCIMO'
      Origin = 'NF_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_ACRESCIMO: TBCDField
      FieldName = 'NF_ACRESCIMO'
      Origin = 'NF_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ORIGEM: TStringField
      FieldName = 'NF_ORIGEM'
      Origin = 'NF_ORIGEM'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALNF_REMETENTE: TIntegerField
      FieldName = 'NF_REMETENTE'
      Origin = 'NF_REMETENTE'
    end
    object fdqryTB_NOTA_FISCALNF_DESTINATARIO: TIntegerField
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
    end
    object fdqryTB_NOTA_FISCALNF_EXPEDIDOR: TIntegerField
      FieldName = 'NF_EXPEDIDOR'
      Origin = 'NF_EXPEDIDOR'
    end
    object fdqryTB_NOTA_FISCALNF_RECEBEDOR: TIntegerField
      FieldName = 'NF_RECEBEDOR'
      Origin = 'NF_RECEBEDOR'
    end
    object fdqryTB_NOTA_FISCALNF_VENDEDOR: TIntegerField
      FieldName = 'NF_VENDEDOR'
      Origin = 'NF_VENDEDOR'
    end
    object fdqryTB_NOTA_FISCALNF_VENDEDOR_OBS: TStringField
      FieldName = 'NF_VENDEDOR_OBS'
      Origin = 'NF_VENDEDOR_OBS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_LOTE_PRODUCAO: TIntegerField
      FieldName = 'NF_LOTE_PRODUCAO'
      Origin = 'NF_LOTE_PRODUCAO'
    end
    object fdqryTB_NOTA_FISCALNF_DESMEMBRAR: TStringField
      FieldName = 'NF_DESMEMBRAR'
      Origin = 'NF_DESMEMBRAR'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_NOTA_IMP: TIntegerField
      FieldName = 'NF_NOTA_IMP'
      Origin = 'NF_NOTA_IMP'
    end
    object fdqryTB_NOTA_FISCALNF_PEDIDO_OBS: TStringField
      FieldName = 'NF_PEDIDO_OBS'
      Origin = 'NF_PEDIDO_OBS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_ZERAR_BC: TStringField
      FieldName = 'NF_ZERAR_BC'
      Origin = 'NF_ZERAR_BC'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_SISCOMEX: TBCDField
      FieldName = 'NF_VALOR_SISCOMEX'
      Origin = 'NF_VALOR_SISCOMEX'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_AFRMM: TBCDField
      FieldName = 'NF_VALOR_AFRMM'
      Origin = 'NF_VALOR_AFRMM'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_DESP_ADUANEIRAS: TBCDField
      FieldName = 'NF_DESP_ADUANEIRAS'
      Origin = 'NF_DESP_ADUANEIRAS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_COD_REF_INF: TStringField
      FieldName = 'NF_COD_REF_INF'
      Origin = 'NF_COD_REF_INF'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_LOCAL_ESTOQUE: TIntegerField
      FieldName = 'NF_LOCAL_ESTOQUE'
      Origin = 'NF_LOCAL_ESTOQUE'
    end
    object fdqryTB_NOTA_FISCALNF_PEDIDO_CLIENTE: TStringField
      FieldName = 'NF_PEDIDO_CLIENTE'
      Origin = 'NF_PEDIDO_CLIENTE'
      Size = 15
    end
    object fdqryTB_NOTA_FISCALNF_AVULSA: TStringField
      FieldName = 'NF_AVULSA'
      Origin = 'NF_AVULSA'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_EXPORTACAO: TStringField
      FieldName = 'NF_EXPORTACAO'
      Origin = 'NF_EXPORTACAO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_EXP_UF_SAIDA: TStringField
      FieldName = 'NF_EXP_UF_SAIDA'
      Origin = 'NF_EXP_UF_SAIDA'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_EXP_LOC_EXP: TStringField
      FieldName = 'NF_EXP_LOC_EXP'
      Origin = 'NF_EXP_LOC_EXP'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_EXP_LOC_DESPACHO: TStringField
      FieldName = 'NF_EXP_LOC_DESPACHO'
      Origin = 'NF_EXP_LOC_DESPACHO'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_ENTREGA_FUTURA: TStringField
      FieldName = 'NF_ENTREGA_FUTURA'
      Origin = 'NF_ENTREGA_FUTURA'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_TIPO_DIFAL: TStringField
      FieldName = 'NF_TIPO_DIFAL'
      Origin = 'NF_TIPO_DIFAL'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_ICMS_DESON_TOTAL: TStringField
      FieldName = 'NF_ICMS_DESON_TOTAL'
      Origin = 'NF_ICMS_DESON_TOTAL'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_LOCAL: TIntegerField
      FieldName = 'NF_LOCAL'
      Origin = 'NF_LOCAL'
    end
    object fdqryTB_NOTA_FISCALNF_TIPO_LOCAL: TStringField
      FieldName = 'NF_TIPO_LOCAL'
      Origin = 'NF_TIPO_LOCAL'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_GNRE: TIntegerField
      FieldName = 'NF_GNRE'
      Origin = 'NF_GNRE'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_SERVICOS: TBCDField
      FieldName = 'NF_VALOR_SERVICOS'
      Origin = 'NF_VALOR_SERVICOS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ISS_BC: TBCDField
      FieldName = 'NF_VALOR_ISS_BC'
      Origin = 'NF_VALOR_ISS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ISS: TBCDField
      FieldName = 'NF_VALOR_ISS'
      Origin = 'NF_VALOR_ISS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_PIS_SERVICO: TBCDField
      FieldName = 'NF_VALOR_PIS_SERVICO'
      Origin = 'NF_VALOR_PIS_SERVICO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_COFINS_SERVICO: TBCDField
      FieldName = 'NF_VALOR_COFINS_SERVICO'
      Origin = 'NF_VALOR_COFINS_SERVICO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RETENCAO_ISS: TBCDField
      DisplayLabel = 'Valor Outras Reten'#231#245'es ISS'
      FieldName = 'NF_VALOR_RETENCAO_ISS'
      Origin = 'NF_VALOR_RETENCAO_ISS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_DEDUCAO_ISS: TBCDField
      FieldName = 'NF_VALOR_DEDUCAO_ISS'
      Origin = 'NF_VALOR_DEDUCAO_ISS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_DESC_COND_ISS: TBCDField
      FieldName = 'NF_VALOR_DESC_COND_ISS'
      Origin = 'NF_VALOR_DESC_COND_ISS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_DESC_INCOND_ISS: TBCDField
      FieldName = 'NF_VALOR_DESC_INCOND_ISS'
      Origin = 'NF_VALOR_DESC_INCOND_ISS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ISS_RETIDO: TBCDField
      FieldName = 'NF_VALOR_ISS_RETIDO'
      Origin = 'NF_VALOR_ISS_RETIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ISS_REGIME_TRIBUTACAO: TIntegerField
      FieldName = 'NF_ISS_REGIME_TRIBUTACAO'
      Origin = 'NF_ISS_REGIME_TRIBUTACAO'
    end
    object fdqryTB_NOTA_FISCALNF_DT_PRESTACAO_SERVICO: TDateField
      FieldName = 'NF_DT_PRESTACAO_SERVICO'
      Origin = 'NF_DT_PRESTACAO_SERVICO'
    end
    object fdqryTB_NOTA_FISCALEMP_INSC_MUNICIPAL: TStringField
      FieldName = 'EMP_INSC_MUNICIPAL'
      Origin = 'EMP_INSC_MUNICIPAL'
    end
    object fdqryTB_NOTA_FISCALNF_IND_INTERMEDIADOR: TIntegerField
      FieldName = 'NF_IND_INTERMEDIADOR'
      Origin = 'NF_IND_INTERMEDIADOR'
    end
    object fdqryTB_NOTA_FISCALNF_INTERMEDIADOR: TIntegerField
      FieldName = 'NF_INTERMEDIADOR'
      Origin = 'NF_INTERMEDIADOR'
    end
    object fdqryTB_NOTA_FISCALNF_INTERM_CNPJ: TStringField
      FieldName = 'NF_INTERM_CNPJ'
      Origin = 'NF_INTERM_CNPJ'
      Size = 14
    end
    object fdqryTB_NOTA_FISCALNF_INTERM_IDENT_USUARIO: TStringField
      FieldName = 'NF_INTERM_IDENT_USUARIO'
      Origin = 'NF_INTERM_IDENT_USUARIO'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_NAO_IMPRIMIR_LOTE_DETALHADO: TStringField
      FieldName = 'NF_NAO_IMPRIMIR_LOTE_DETALHADO'
      Origin = 'NF_NAO_IMPRIMIR_LOTE_DETALHADO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_NUMERO_DAV: TIntegerField
      FieldName = 'NF_NUMERO_DAV'
      Origin = 'NF_NUMERO_DAV'
    end
    object fdqryTB_NOTA_FISCALNF_NUMERO_RE: TIntegerField
      FieldName = 'NF_NUMERO_RE'
      Origin = 'NF_NUMERO_RE'
    end
    object fdqryTB_NOTA_FISCALNF_COD_INDENTIFICACAO_RE: TStringField
      FieldName = 'NF_COD_INDENTIFICACAO_RE'
      Origin = 'NF_COD_INDENTIFICACAO_RE'
      Size = 100
    end
    object fdqryTB_NOTA_FISCALNF_DEST_SUFRAMA: TStringField
      FieldName = 'NF_DEST_SUFRAMA'
      Origin = 'NF_DEST_SUFRAMA'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALNF_CONSIGNADO: TIntegerField
      FieldName = 'NF_CONSIGNADO'
      Origin = 'NF_CONSIGNADO'
    end
    object fdqryTB_NOTA_FISCALNF_ORDEM_PRODUCAO: TIntegerField
      FieldName = 'NF_ORDEM_PRODUCAO'
      Origin = 'NF_ORDEM_PRODUCAO'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS_MONO: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_MONO'
      Origin = 'NF_VALOR_BC_ICMS_MONO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_MONO: TBCDField
      FieldName = 'NF_VALOR_ICMS_MONO'
      Origin = 'NF_VALOR_ICMS_MONO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS_MONO_RETEN: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_MONO_RETEN'
      Origin = 'NF_VALOR_BC_ICMS_MONO_RETEN'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_MONO_RETEN: TBCDField
      FieldName = 'NF_VALOR_ICMS_MONO_RETEN'
      Origin = 'NF_VALOR_ICMS_MONO_RETEN'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS_MONO_RET: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_MONO_RET'
      Origin = 'NF_VALOR_BC_ICMS_MONO_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_MONO_RET: TBCDField
      FieldName = 'NF_VALOR_ICMS_MONO_RET'
      Origin = 'NF_VALOR_ICMS_MONO_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_DESCONTAR_RETENCAO_TRIBUTOS: TStringField
      FieldName = 'NF_DESCONTAR_RETENCAO_TRIBUTOS'
      Origin = 'NF_DESCONTAR_RETENCAO_TRIBUTOS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_PIS_RET: TBCDField
      FieldName = 'NF_ALIQ_PIS_RET'
      Origin = 'NF_ALIQ_PIS_RET'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_PIS_RET: TBCDField
      FieldName = 'NF_VALOR_PIS_RET'
      Origin = 'NF_VALOR_PIS_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_COFINS_RET: TBCDField
      FieldName = 'NF_ALIQ_COFINS_RET'
      Origin = 'NF_ALIQ_COFINS_RET'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_COFINS_RET: TBCDField
      FieldName = 'NF_VALOR_COFINS_RET'
      Origin = 'NF_VALOR_COFINS_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_BC_IR_RET: TBCDField
      FieldName = 'NF_BC_IR_RET'
      Origin = 'NF_BC_IR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_IR_RET: TBCDField
      FieldName = 'NF_ALIQ_IR_RET'
      Origin = 'NF_ALIQ_IR_RET'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_IR_RET: TBCDField
      FieldName = 'NF_VALOR_IR_RET'
      Origin = 'NF_VALOR_IR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_BC_PREV_RET: TBCDField
      FieldName = 'NF_BC_PREV_RET'
      Origin = 'NF_BC_PREV_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_PREV_RET: TBCDField
      FieldName = 'NF_ALIQ_PREV_RET'
      Origin = 'NF_ALIQ_PREV_RET'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_PREV_RET: TBCDField
      FieldName = 'NF_VALOR_PREV_RET'
      Origin = 'NF_VALOR_PREV_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_CSLL_RET: TBCDField
      FieldName = 'NF_ALIQ_CSLL_RET'
      Origin = 'NF_ALIQ_CSLL_RET'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_CSLL_RET: TBCDField
      FieldName = 'NF_VALOR_CSLL_RET'
      Origin = 'NF_VALOR_CSLL_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNOP_CFOP: TStringField
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      Size = 4
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_DESC_RETIDO: TBCDField
      FieldName = 'NF_VALOR_DESC_RETIDO'
      Origin = 'NF_VALOR_DESC_RETIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_IPI_INTEGRA_BC_ICMS: TStringField
      FieldName = 'NF_IPI_INTEGRA_BC_ICMS'
      Origin = 'NF_IPI_INTEGRA_BC_ICMS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_GUID: TStringField
      FieldName = 'NF_GUID'
      Origin = 'NF_GUID'
      Size = 50
    end
    object fdqryTB_NOTA_FISCALNF_ID_SERVIDOR: TIntegerField
      FieldName = 'NF_ID_SERVIDOR'
      Origin = 'NF_ID_SERVIDOR'
    end
    object fdqryTB_NOTA_FISCALNF_ID_LOCAL: TIntegerField
      FieldName = 'NF_ID_LOCAL'
      Origin = 'NF_ID_LOCAL'
    end
    object fdqryTB_NOTA_FISCALNF_BORDERO_REC: TIntegerField
      FieldName = 'NF_BORDERO_REC'
      Origin = 'NF_BORDERO_REC'
    end
    object fdqryTB_NOTA_FISCALNF_PAG_ELETRONICO: TStringField
      FieldName = 'NF_PAG_ELETRONICO'
      Origin = 'NF_PAG_ELETRONICO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNOP_CFOP_INTERESTADUAL: TStringField
      FieldName = 'NOP_CFOP_INTERESTADUAL'
      Origin = 'NOP_CFOP_INTERESTADUAL'
      Size = 4
    end
  end
  object fdqryLISTA_NOTA_FISCAL_ITEM: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.*,'
      '    tb_nota_fiscal_item_comb.*,'
      '    tb_nota_fiscal_item_med.*,'
      '    tb_nota_fiscal_item_arma.*,'
      '    tb_nota_fiscal_item_veic.*,'
      '    tb_produto.prd_codigo_fiscal,    '
      '    tb_produto.prd_descricao,'
      '    (SELECT FIRST 1'
      '      CASE '
      '        WHEN COALESCE(pv.prv_mostrar_barras_nfe, '#39'N'#39') = '#39'S'#39' '
      '          THEN pv.prv_cod_barras'
      '        ELSE ('
      '          SELECT FIRST 1 pcb.prdc_cod_barras'
      '          FROM tb_prod_codigo_barras pcb'
      
        '          WHERE pcb.prdc_produto = tb_nota_fiscal_item.nfi_produ' +
        'to'
      '            AND pcb.prdc_empresa = :nfi_empresa'
      '            AND pcb.prdc_principal = '#39'S'#39
      '        )'
      
        '      END                                                       ' +
        '                                                         aa'
      '    FROM tb_produto ppp'
      
        '    left join tb_produto_variacao pv on pv.prv_id = tb_nota_fisc' +
        'al_item.nfi_variacao'
      '    where ppp.prd_id = tb_nota_fiscal_item.nfi_produto'
      '   ) AS prd_cod_barras,'
      ''
      '/*    (select first 1'
      
        '        case  when tb_produto_variacao.prv_mostrar_barras_nfe = ' +
        #39'S'#39' then tb_produto_variacao.prv_cod_barras'
      
        '                                                                ' +
        '    else tb_prod_codigo_barras.prdc_cod_barras'
      '        end'
      '     from tb_prod_codigo_barras  '
      
        '        left join tb_produto_variacao on (tb_produto_variacao.pr' +
        'v_produto = tb_prod_codigo_barras.prdc_produto) and'
      
        '                                         ( tb_produto_variacao.p' +
        'rv_cod_barras = tb_prod_codigo_barras.prdc_cod_barras)'
      '     where (tb_prod_codigo_barras.prdc_empresa = :nfi_empresa)'
      
        '        and (tb_prod_codigo_barras.prdc_produto = tb_nota_fiscal' +
        '_item.nfi_produto)'
      '        and (tb_prod_codigo_barras.prdc_principal = '#39'S'#39')'
      '    ) as prd_cod_barras, */'
      ''
      
        '    case when (not tb_nota_fiscal_item.nfi_icms_csosn is null) t' +
        'hen tb_nota_fiscal_item.nfi_icms_origem ||tb_nota_fiscal_item.nf' +
        'i_icms_csosn'
      
        '         when (not tb_nota_fiscal_item.nfi_icms_cst is null) the' +
        'n tb_nota_fiscal_item.nfi_icms_origem ||tb_nota_fiscal_item.nfi_' +
        'icms_cst'
      '         end as CST_CSOSN       '
      '    '
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_produt' +
        'o = tb_produto.prd_id)'
      ''
      
        '   left outer join tb_nota_fiscal_item_comb on (tb_nota_fiscal_i' +
        'tem.nfi_empresa = tb_nota_fiscal_item_comb.nfic_empresa) '
      
        '                                           and (tb_nota_fiscal_i' +
        'tem.nfi_nota_fiscal = tb_nota_fiscal_item_comb.nfic_nota_fiscal)' +
        ' '
      
        '                                           and (tb_nota_fiscal_i' +
        'tem.nfi_sequencia = tb_nota_fiscal_item_comb.nfic_sequencia)'
      
        '   left outer join tb_nota_fiscal_item_med on (tb_nota_fiscal_it' +
        'em.nfi_empresa = tb_nota_fiscal_item_med.nmed_empresa) '
      
        '                                           and (tb_nota_fiscal_i' +
        'tem.nfi_nota_fiscal = tb_nota_fiscal_item_med.nmed_nota_fiscal) '
      
        '                                           and (tb_nota_fiscal_i' +
        'tem.nfi_sequencia = tb_nota_fiscal_item_med.nmed_sequencia)'
      
        '   left outer join tb_nota_fiscal_item_arma on (tb_nota_fiscal_i' +
        'tem.nfi_empresa = tb_nota_fiscal_item_arma.narm_empresa) '
      
        '                                           and (tb_nota_fiscal_i' +
        'tem.nfi_nota_fiscal = tb_nota_fiscal_item_arma.narm_nota_fiscal)' +
        ' '
      
        '                                           and (tb_nota_fiscal_i' +
        'tem.nfi_sequencia = tb_nota_fiscal_item_arma.narm_sequencia)'
      
        '   left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_i' +
        'tem.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa)'
      
        '                                           and (tb_nota_fiscal_i' +
        'tem.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfiv_nota_fiscal)'
      
        '                                           and (tb_nota_fiscal_i' +
        'tem.nfi_sequencia = tb_nota_fiscal_item_veic.nfiv_sequencia)'
      ''
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )'
      '  order by tb_nota_fiscal_item.nfi_sequencia')
    Left = 304
    Top = 128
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_EMPRESA: TIntegerField
      FieldName = 'NFI_EMPRESA'
      Origin = 'NFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Item'
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      DisplayWidth = 19
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Outras Desp.'
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO: TBCDField
      FieldName = 'NFI_VALOR_SEGURO'
      Origin = 'NFI_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE: TBCDField
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_MOT_DESON: TIntegerField
      DisplayLabel = 'Motivo Desonera'#231#227'o ICMS'
      FieldName = 'NFI_MOT_DESON'
      Origin = 'NFI_MOT_DESON'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS Desonerado'
      FieldName = 'NFI_ICMS_DESON_VALOR'
      Origin = 'NFI_ICMS_DESON_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_BENEF: TStringField
      DisplayLabel = 'C'#243'digo Beneficio Fiscal'
      FieldName = 'NFI_COD_BENEF'
      Origin = 'NFI_COD_BENEF'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'NFI_NCM'
      Origin = 'NFI_NCM'
      Size = 8
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 6
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      DisplayWidth = 40
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO: TStringField
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC: TBCDField
      DisplayLabel = 'BC ICMS'
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq.ICMS'
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'dito ICMS'
      FieldName = 'NFI_ICMS_CRED_ALIQ'
      Origin = 'NFI_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR: TBCDField
      FieldName = 'NFI_ICMS_CRED_VALOR'
      Origin = 'NFI_ICMS_CRED_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ALIQ: TBCDField
      DisplayLabel = 'Aliq. IPI'
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_SIT_TRIB: TStringField
      DisplayLabel = 'Situa'#231#227'o Tribut'#225'ria ISS'
      FieldName = 'NFI_ISS_COD_SIT_TRIB'
      Origin = 'NFI_ISS_COD_SIT_TRIB'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ENQ: TStringField
      DisplayLabel = 'Enquadramento IPI'
      FieldName = 'NFI_IPI_ENQ'
      Origin = 'NFI_IPI_ENQ'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC: TBCDField
      DisplayLabel = 'BC ICMS ST'
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS ST'
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_IMPOSTOS: TBCDField
      DisplayLabel = 'Valor Impostos'
      FieldName = 'NFI_VALOR_IMPOSTOS'
      Origin = 'NFI_VALOR_IMPOSTOS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST: TStringField
      DisplayLabel = 'IPI CST'
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_CST: TStringField
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_BC: TBCDField
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_ALIQ: TBCDField
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR: TBCDField
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_CST: TStringField
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_BC: TBCDField
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ: TBCDField
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR: TBCDField
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMCST_CSOSN: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CST/CSOSN'
      FieldName = 'CST_CSOSN'
      Origin = 'CST_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 5
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      DisplayFormat = ',0.000000'
      EditFormat = ',0.000000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO: TStringField
      FieldName = 'NFI_FATOR_CONVERSAO'
      Origin = 'NFI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO: TBCDField
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_MVA: TBCDField
      DisplayLabel = 'MVA'
      FieldName = 'NFI_ICMS_MVA'
      Origin = 'NFI_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC'
      FieldName = 'NFI_ICMS_RED_BC'
      Origin = 'NFI_ICMS_RED_BC'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC: TIntegerField
      DisplayLabel = 'Modalidade BC ICMS ST'
      FieldName = 'NFI_ICMS_ST_MOD_BC'
      Origin = 'NFI_ICMS_ST_MOD_BC'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_BC: TBCDField
      DisplayLabel = 'BC IPI'
      FieldName = 'NFI_IPI_BC'
      Origin = 'NFI_IPI_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_MOD_BC: TIntegerField
      DisplayLabel = 'Modalidade BC ICMS'
      FieldName = 'NFI_ICMS_MOD_BC'
      Origin = 'NFI_ICMS_MOD_BC'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'NFI_ICMS_ST_RED_BC'
      Origin = 'NFI_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO: TBCDField
      FieldName = 'NFI_PESO_LIQUIDO'
      Origin = 'NFI_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_BRUTO: TBCDField
      FieldName = 'NFI_PESO_BRUTO'
      Origin = 'NFI_PESO_BRUTO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA: TBCDField
      FieldName = 'NFI_METRAGEM_CUBICA'
      Origin = 'NFI_METRAGEM_CUBICA'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'NFI_CEST'
      Origin = 'NFI_CEST'
      Size = 7
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST: TBCDField
      DisplayLabel = 'Aliq. ICMS UF Dest'
      FieldName = 'NFI_ICMS_ALIQ_UF_DEST'
      Origin = 'NFI_ICMS_ALIQ_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_BC_UF_DEST: TBCDField
      DisplayLabel = 'Base C'#225'lculo FCP UF Destino'
      FieldName = 'NFI_FCP_BC_UF_DEST'
      Origin = 'NFI_FCP_BC_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ALIQ_UF_DEST: TBCDField
      DisplayLabel = 'Al'#237'quota FCP UF Destino'
      FieldName = 'NFI_FCP_ALIQ_UF_DEST'
      Origin = 'NFI_FCP_ALIQ_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR_UF_DEST: TBCDField
      DisplayLabel = 'Valor FCP UF Destino'
      FieldName = 'NFI_FCP_VALOR_UF_DEST'
      Origin = 'NFI_FCP_VALOR_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_BC: TBCDField
      DisplayLabel = 'Base de C'#225'lculo FCP '
      FieldName = 'NFI_FCP_BC'
      Origin = 'NFI_FCP_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota FCP'
      FieldName = 'NFI_FCP_ALIQ'
      Origin = 'NFI_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'NFI_FCP_VALOR'
      Origin = 'NFI_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_BC: TBCDField
      DisplayLabel = 'Base de C'#225'lculo FCP ST '
      FieldName = 'NFI_FCP_ST_BC'
      Origin = 'NFI_FCP_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota FCP ST'
      FieldName = 'NFI_FCP_ST_ALIQ'
      Origin = 'NFI_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR: TBCDField
      DisplayLabel = 'Valor FCP ST'
      FieldName = 'NFI_FCP_ST_VALOR'
      Origin = 'NFI_FCP_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC: TBCDField
      DisplayLabel = 'Base de c'#225'lculo FCP ST Retido'
      FieldName = 'NFI_FCP_ST_RET_BC'
      Origin = 'NFI_FCP_ST_RET_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota FCP ST Retido'
      FieldName = 'NFI_FCP_ST_RET_ALIQ'
      Origin = 'NFI_FCP_ST_RET_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR: TBCDField
      DisplayLabel = 'Valor FCP ST Retido'
      FieldName = 'NFI_FCP_ST_RET_VALOR'
      Origin = 'NFI_FCP_ST_RET_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Part. ICMS Dest'
      FieldName = 'NFI_ICMS_PARTILHA'
      Origin = 'NFI_ICMS_PARTILHA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'NFI_ICMS_VALOR_DIFAL'
      Origin = 'NFI_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest.'
      FieldName = 'NFI_ICMS_VALOR_UF_DEST'
      Origin = 'NFI_ICMS_VALOR_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'NFI_ICMS_VALOR_UF_ORIGEM'
      Origin = 'NFI_ICMS_VALOR_UF_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST: TBCDField
      DisplayLabel = 'BC ICMS UF Dest'
      FieldName = 'NFI_ICMS_BC_UF_DEST'
      Origin = 'NFI_ICMS_BC_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. ICMS Inter.'
      FieldName = 'NFI_ICMS_ALIQ_INTER'
      Origin = 'NFI_ICMS_ALIQ_INTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PERC_ST: TBCDField
      DisplayLabel = 'Percentual ST suportado '
      FieldName = 'NFI_PERC_ST'
      Origin = 'NFI_PERC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIC_PGLP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFIC_PGLP'
      Origin = 'NFIC_PGLP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIC_PGNN: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFIC_PGNN'
      Origin = 'NFIC_PGNN'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIC_PGNI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFIC_PGNI'
      Origin = 'NFIC_PGNI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIC_ANP: TIntegerField
      DisplayLabel = 'C'#243'digo ANP'
      FieldName = 'NFIC_ANP'
      Origin = 'NFIC_ANP'
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIC_VALOR_PARTIDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFIC_VALOR_PARTIDA'
      Origin = 'NFIC_VALOR_PARTIDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_TRIB: TFMTBCDField
      FieldName = 'NFI_QTDE_TRIB'
      Origin = 'NFI_QTDE_TRIB'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE_TRIB: TStringField
      FieldName = 'NFI_UNIDADE_TRIB'
      Origin = 'NFI_UNIDADE_TRIB'
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNIT_TRIB: TFMTBCDField
      FieldName = 'NFI_VALOR_UNIT_TRIB'
      Origin = 'NFI_VALOR_UNIT_TRIB'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIC_DESC_ANP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIC_DESC_ANP'
      Origin = 'NFIC_DESC_ANP'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_SELECIONADO: TStringField
      FieldName = 'NFI_SELECIONADO'
      Origin = 'NFI_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO: TStringField
      FieldName = 'NFI_CALCULA_IMPOSTO'
      Origin = 'NFI_CALCULA_IMPOSTO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_TOTAL: TBCDField
      FieldName = 'NFI_DEV_TOTAL'
      Origin = 'NFI_DEV_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_PERC: TBCDField
      FieldName = 'NFI_DEV_PERC'
      Origin = 'NFI_DEV_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI: TBCDField
      FieldName = 'NFI_DEV_VALOR_IPI'
      Origin = 'NFI_DEV_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_INF_ADICIONAIS: TStringField
      FieldName = 'NFI_INF_ADICIONAIS'
      Origin = 'NFI_INF_ADICIONAIS'
      Size = 500
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_COMPRA: TStringField
      FieldName = 'NFI_PEDIDO_COMPRA'
      Origin = 'NFI_PEDIDO_COMPRA'
      Size = 15
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_COMPRA_ITEM: TIntegerField
      FieldName = 'NFI_PEDIDO_COMPRA_ITEM'
      Origin = 'NFI_PEDIDO_COMPRA_ITEM'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CODIGO_FCI: TStringField
      FieldName = 'NFI_CODIGO_FCI'
      Origin = 'NFI_CODIGO_FCI'
      Size = 50
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONTEUDO_IMPORTACAO: TBCDField
      FieldName = 'NFI_CONTEUDO_IMPORTACAO'
      Origin = 'NFI_CONTEUDO_IMPORTACAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_BC_II: TBCDField
      FieldName = 'NFI_BC_II'
      Origin = 'NFI_BC_II'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ALIQ_II: TBCDField
      FieldName = 'NFI_ALIQ_II'
      Origin = 'NFI_ALIQ_II'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_II: TBCDField
      FieldName = 'NFI_VALOR_II'
      Origin = 'NFI_VALOR_II'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS: TBCDField
      FieldName = 'NFI_DESP_ADUANEIRAS'
      Origin = 'NFI_DESP_ADUANEIRAS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_IOF: TBCDField
      FieldName = 'NFI_VALOR_IOF'
      Origin = 'NFI_VALOR_IOF'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIC_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIC_EMPRESA'
      Origin = 'NFIC_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIC_NOTA_FISCAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIC_NOTA_FISCAL'
      Origin = 'NFIC_NOTA_FISCAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIC_SEQUENCIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIC_SEQUENCIA'
      Origin = 'NFIC_SEQUENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FATOR_VOLUME: TStringField
      FieldName = 'NFI_FATOR_VOLUME'
      Origin = 'NFI_FATOR_VOLUME'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VOLUME: TIntegerField
      FieldName = 'NFI_VOLUME'
      Origin = 'NFI_VOLUME'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VOLUME_ITEM: TIntegerField
      FieldName = 'NFI_VOLUME_ITEM'
      Origin = 'NFI_VOLUME_ITEM'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO: TBCDField
      FieldName = 'NFI_ICMS_SUBSTITUO'
      Origin = 'NFI_ICMS_SUBSTITUO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET: TBCDField
      FieldName = 'NFI_ICMS_ST_BC_RET'
      Origin = 'NFI_ICMS_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET: TBCDField
      FieldName = 'NFI_ICMS_ST_VALOR_RET'
      Origin = 'NFI_ICMS_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_EFET_BC: TBCDField
      FieldName = 'NFI_ICMS_EFET_BC'
      Origin = 'NFI_ICMS_EFET_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_EFET_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_EFET_ALIQ'
      Origin = 'NFI_ICMS_EFET_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_EFET_VALOR: TBCDField
      FieldName = 'NFI_ICMS_EFET_VALOR'
      Origin = 'NFI_ICMS_EFET_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_EFET_RED_BC: TBCDField
      FieldName = 'NFI_ICMS_EFET_RED_BC'
      Origin = 'NFI_ICMS_EFET_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_FIXO: TBCDField
      FieldName = 'NFI_ICMS_BC_FIXO'
      Origin = 'NFI_ICMS_BC_FIXO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_FIXO: TBCDField
      FieldName = 'NFI_ICMS_ST_BC_FIXO'
      Origin = 'NFI_ICMS_ST_BC_FIXO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_DIF_ALIQ'
      Origin = 'NFI_ICMS_DIF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP: TBCDField
      FieldName = 'NFI_ICMS_VALOR_OP'
      Origin = 'NFI_ICMS_VALOR_OP'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR: TBCDField
      FieldName = 'NFI_ICMS_DIF_VALOR'
      Origin = 'NFI_ICMS_DIF_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_TRIB_UN: TFMTBCDField
      FieldName = 'NFI_QTDE_TRIB_UN'
      Origin = 'NFI_QTDE_TRIB_UN'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_VENDA: TIntegerField
      FieldName = 'NFI_PEDIDO_VENDA'
      Origin = 'NFI_PEDIDO_VENDA'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_ITEM: TIntegerField
      FieldName = 'NFI_PEDIDO_ITEM'
      Origin = 'NFI_PEDIDO_ITEM'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_STATUS_PROD: TStringField
      FieldName = 'NFI_STATUS_PROD'
      Origin = 'NFI_STATUS_PROD'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_TX_SISCOMEX: TBCDField
      FieldName = 'NFI_TX_SISCOMEX'
      Origin = 'NFI_TX_SISCOMEX'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_ORGI: TBCDField
      FieldName = 'NFI_ICMS_BC_ORGI'
      Origin = 'NFI_ICMS_BC_ORGI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_ORIG: TBCDField
      FieldName = 'NFI_ICMS_ALIQ_ORIG'
      Origin = 'NFI_ICMS_ALIQ_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_ORIG: TBCDField
      FieldName = 'NFI_ICMS_VALOR_ORIG'
      Origin = 'NFI_ICMS_VALOR_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_BC_ORIG: TBCDField
      FieldName = 'NFI_FCP_BC_ORIG'
      Origin = 'NFI_FCP_BC_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ALIQ_ORIG: TBCDField
      FieldName = 'NFI_FCP_ALIQ_ORIG'
      Origin = 'NFI_FCP_ALIQ_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR_ORIG: TBCDField
      FieldName = 'NFI_FCP_VALOR_ORIG'
      Origin = 'NFI_FCP_VALOR_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ST_BC_ORIG: TBCDField
      FieldName = 'NFI_ST_BC_ORIG'
      Origin = 'NFI_ST_BC_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ST_ALIQ_ORIG: TBCDField
      FieldName = 'NFI_ST_ALIQ_ORIG'
      Origin = 'NFI_ST_ALIQ_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ST_VALOR_ORIG: TBCDField
      FieldName = 'NFI_ST_VALOR_ORIG'
      Origin = 'NFI_ST_VALOR_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_MVA_ORIG: TBCDField
      FieldName = 'NFI_MVA_ORIG'
      Origin = 'NFI_MVA_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_BC_ORIG: TBCDField
      FieldName = 'NFI_FCP_ST_BC_ORIG'
      Origin = 'NFI_FCP_ST_BC_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ_ORIG: TBCDField
      FieldName = 'NFI_FCP_ST_ALIQ_ORIG'
      Origin = 'NFI_FCP_ST_ALIQ_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR_ORIG: TBCDField
      FieldName = 'NFI_FCP_ST_VALOR_ORIG'
      Origin = 'NFI_FCP_ST_VALOR_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_BC_ORIG: TBCDField
      FieldName = 'NFI_IPI_BC_ORIG'
      Origin = 'NFI_IPI_BC_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR_ORIG: TBCDField
      FieldName = 'NFI_IPI_VALOR_ORIG'
      Origin = 'NFI_IPI_VALOR_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ALIQ_ORIG: TBCDField
      FieldName = 'NFI_IPI_ALIQ_ORIG'
      Origin = 'NFI_IPI_ALIQ_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_BC_ORIG: TBCDField
      FieldName = 'NFI_PIS_BC_ORIG'
      Origin = 'NFI_PIS_BC_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_ALIQ_ORIG: TBCDField
      FieldName = 'NFI_PIS_ALIQ_ORIG'
      Origin = 'NFI_PIS_ALIQ_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR_ORIG: TBCDField
      FieldName = 'NFI_PIS_VALOR_ORIG'
      Origin = 'NFI_PIS_VALOR_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_COFINS_BC_ORIG: TBCDField
      FieldName = 'NFI_COFINS_BC_ORIG'
      Origin = 'NFI_COFINS_BC_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_COFINS_ALIQ_ORIG: TBCDField
      FieldName = 'NFI_COFINS_ALIQ_ORIG'
      Origin = 'NFI_COFINS_ALIQ_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_COFINS_VALOR_ORIG: TBCDField
      FieldName = 'NFI_COFINS_VALOR_ORIG'
      Origin = 'NFI_COFINS_VALOR_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_OUTRAS_DESP_ORIG: TBCDField
      FieldName = 'NFI_OUTRAS_DESP_ORIG'
      Origin = 'NFI_OUTRAS_DESP_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEGURO_ORIG: TBCDField
      FieldName = 'NFI_SEGURO_ORIG'
      Origin = 'NFI_SEGURO_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FRETE_ORIG: TBCDField
      FieldName = 'NFI_FRETE_ORIG'
      Origin = 'NFI_FRETE_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESCONTO_ORIG: TBCDField
      FieldName = 'NFI_DESCONTO_ORIG'
      Origin = 'NFI_DESCONTO_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CST_ORIG: TStringField
      FieldName = 'NFI_CST_ORIG'
      Origin = 'NFI_CST_ORIG'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CSOSN_ORIG: TStringField
      FieldName = 'NFI_CSOSN_ORIG'
      Origin = 'NFI_CSOSN_ORIG'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_ORIG: TBCDField
      FieldName = 'NFI_ICMS_DESON_ORIG'
      Origin = 'NFI_ICMS_DESON_ORIG'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_RED_ORIG: TBCDField
      FieldName = 'NFI_ICMS_RED_ORIG'
      Origin = 'NFI_ICMS_RED_ORIG'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ST_RED_ORIG: TBCDField
      FieldName = 'NFI_ST_RED_ORIG'
      Origin = 'NFI_ST_RED_ORIG'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_BC: TBCDField
      FieldName = 'NFI_ISS_BC'
      Origin = 'NFI_ISS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_ALIQ: TBCDField
      FieldName = 'NFI_ISS_ALIQ'
      Origin = 'NFI_ISS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_VALOR: TBCDField
      FieldName = 'NFI_ISS_VALOR'
      Origin = 'NFI_ISS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_VALOR_RETENCAO: TBCDField
      FieldName = 'NFI_ISS_VALOR_RETENCAO'
      Origin = 'NFI_ISS_VALOR_RETENCAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_VALOR_DEDUCAO: TBCDField
      FieldName = 'NFI_ISS_VALOR_DEDUCAO'
      Origin = 'NFI_ISS_VALOR_DEDUCAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_VALOR_OUTRAS_RET: TBCDField
      FieldName = 'NFI_ISS_VALOR_OUTRAS_RET'
      Origin = 'NFI_ISS_VALOR_OUTRAS_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_VALOR_DESC_INCOND: TBCDField
      FieldName = 'NFI_ISS_VALOR_DESC_INCOND'
      Origin = 'NFI_ISS_VALOR_DESC_INCOND'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_MUNICIPIO: TStringField
      FieldName = 'NFI_ISS_COD_MUNICIPIO'
      Origin = 'NFI_ISS_COD_MUNICIPIO'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_SERV_NACIONAL: TStringField
      FieldName = 'NFI_ISS_COD_SERV_NACIONAL'
      Origin = 'NFI_ISS_COD_SERV_NACIONAL'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_SERV_MUNICIPAL: TStringField
      FieldName = 'NFI_ISS_COD_SERV_MUNICIPAL'
      Origin = 'NFI_ISS_COD_SERV_MUNICIPAL'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_MUN_FG: TStringField
      FieldName = 'NFI_ISS_COD_MUN_FG'
      Origin = 'NFI_ISS_COD_MUN_FG'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_PAIS: TIntegerField
      FieldName = 'NFI_ISS_COD_PAIS'
      Origin = 'NFI_ISS_COD_PAIS'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_VALOR_DESC_CONDIC: TBCDField
      FieldName = 'NFI_ISS_VALOR_DESC_CONDIC'
      Origin = 'NFI_ISS_VALOR_DESC_CONDIC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_IND_EXIGIBILIDADE: TStringField
      FieldName = 'NFI_ISS_IND_EXIGIBILIDADE'
      Origin = 'NFI_ISS_IND_EXIGIBILIDADE'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_NR_PROCESSO: TStringField
      FieldName = 'NFI_ISS_NR_PROCESSO'
      Origin = 'NFI_ISS_NR_PROCESSO'
      Size = 30
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_IND_INCENTIVO: TStringField
      FieldName = 'NFI_ISS_IND_INCENTIVO'
      Origin = 'NFI_ISS_IND_INCENTIVO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CIDADE_INCIDENCIA: TIntegerField
      FieldName = 'NFI_CIDADE_INCIDENCIA'
      Origin = 'NFI_CIDADE_INCIDENCIA'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CIDADE_FG: TIntegerField
      FieldName = 'NFI_CIDADE_FG'
      Origin = 'NFI_CIDADE_FG'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_RETIDO: TStringField
      FieldName = 'NFI_ISS_RETIDO'
      Origin = 'NFI_ISS_RETIDO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_OS: TIntegerField
      FieldName = 'NFI_OS'
      Origin = 'NFI_OS'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_OS_ITEM: TIntegerField
      FieldName = 'NFI_OS_ITEM'
      Origin = 'NFI_OS_ITEM'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNMED_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NMED_EMPRESA'
      Origin = 'NMED_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNMED_NOTA_FISCAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NMED_NOTA_FISCAL'
      Origin = 'NMED_NOTA_FISCAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNMED_SEQUENCIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NMED_SEQUENCIA'
      Origin = 'NMED_SEQUENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNMED_COD_ANVISA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NMED_COD_ANVISA'
      Origin = 'NMED_COD_ANVISA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNMED_MOTIVO_ANVISA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NMED_MOTIVO_ANVISA'
      Origin = 'NMED_MOTIVO_ANVISA'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNMED_PRECO_MAX_CONSUMIDOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NMED_PRECO_MAX_CONSUMIDOR'
      Origin = 'NMED_PRECO_MAX_CONSUMIDOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_CODIGO_FISCAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CODIGO_FISCAL'
      Origin = 'PRD_CODIGO_FISCAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_NORMAL: TBCDField
      FieldName = 'NFI_ICMS_ALIQ_NORMAL'
      Origin = 'NFI_ICMS_ALIQ_NORMAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_OP: TIntegerField
      FieldName = 'NFI_OP'
      Origin = 'NFI_OP'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_OP_ITEM: TIntegerField
      FieldName = 'NFI_OP_ITEM'
      Origin = 'NFI_OP_ITEM'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_MONO: TBCDField
      FieldName = 'NFI_ICMS_BC_MONO'
      Origin = 'NFI_ICMS_BC_MONO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_MONO: TBCDField
      FieldName = 'NFI_ICMS_ALIQ_MONO'
      Origin = 'NFI_ICMS_ALIQ_MONO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_MONO: TBCDField
      FieldName = 'NFI_ICMS_VALOR_MONO'
      Origin = 'NFI_ICMS_VALOR_MONO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_MONO_RETEN: TBCDField
      FieldName = 'NFI_ICMS_BC_MONO_RETEN'
      Origin = 'NFI_ICMS_BC_MONO_RETEN'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_MONO_RETEN: TBCDField
      FieldName = 'NFI_ICMS_ALIQ_MONO_RETEN'
      Origin = 'NFI_ICMS_ALIQ_MONO_RETEN'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_MONO_RETEN: TBCDField
      FieldName = 'NFI_ICMS_VALOR_MONO_RETEN'
      Origin = 'NFI_ICMS_VALOR_MONO_RETEN'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_RED_MONO: TBCDField
      FieldName = 'NFI_ICMS_RED_MONO'
      Origin = 'NFI_ICMS_RED_MONO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_MOT_RED_MONO: TStringField
      FieldName = 'NFI_MOT_RED_MONO'
      Origin = 'NFI_MOT_RED_MONO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_MONO_OP: TBCDField
      FieldName = 'NFI_ICMS_VALOR_MONO_OP'
      Origin = 'NFI_ICMS_VALOR_MONO_OP'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_MONO: TBCDField
      FieldName = 'NFI_ICMS_DIF_MONO'
      Origin = 'NFI_ICMS_DIF_MONO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIF_MONO: TBCDField
      FieldName = 'NFI_ICMS_VALOR_DIF_MONO'
      Origin = 'NFI_ICMS_VALOR_DIF_MONO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_MONO_RET: TBCDField
      FieldName = 'NFI_ICMS_BC_MONO_RET'
      Origin = 'NFI_ICMS_BC_MONO_RET'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_MONO_RET: TBCDField
      FieldName = 'NFI_ICMS_ALIQ_MONO_RET'
      Origin = 'NFI_ICMS_ALIQ_MONO_RET'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_MONO_RET: TBCDField
      FieldName = 'NFI_ICMS_VALOR_MONO_RET'
      Origin = 'NFI_ICMS_VALOR_MONO_RET'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESC_RETIDO: TBCDField
      FieldName = 'NFI_VALOR_DESC_RETIDO'
      Origin = 'NFI_VALOR_DESC_RETIDO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIC_PERC_BIODISEL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFIC_PERC_BIODISEL'
      Origin = 'NFIC_PERC_BIODISEL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_SABORES: TStringField
      FieldName = 'NFI_COD_SABORES'
      Origin = 'NFI_COD_SABORES'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNARM_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NARM_EMPRESA'
      Origin = 'NARM_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNARM_NOTA_FISCAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NARM_NOTA_FISCAL'
      Origin = 'NARM_NOTA_FISCAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNARM_SEQUENCIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NARM_SEQUENCIA'
      Origin = 'NARM_SEQUENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNARM_TIPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NARM_TIPO'
      Origin = 'NARM_TIPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNARM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NARM_DESCRICAO'
      Origin = 'NARM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 256
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CFOP_XML: TStringField
      FieldName = 'NFI_CFOP_XML'
      Origin = 'NFI_CFOP_XML'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_EMPRESA'
      Origin = 'NFIV_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_NOTA_FISCAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_NOTA_FISCAL'
      Origin = 'NFIV_NOTA_FISCAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_SEQUENCIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_SEQUENCIA'
      Origin = 'NFIV_SEQUENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_TIPO_OPERACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_TIPO_OPERACAO'
      Origin = 'NFIV_TIPO_OPERACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_CHASSI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_CHASSI'
      Origin = 'NFIV_CHASSI'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_CONDICAO_CHASSI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_CONDICAO_CHASSI'
      Origin = 'NFIV_CONDICAO_CHASSI'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_COR_MONTADORA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_COR_MONTADORA'
      Origin = 'NFIV_COR_MONTADORA'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_COR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_COR_DESCRICAO'
      Origin = 'NFIV_COR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 40
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_POTENCIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_POTENCIA'
      Origin = 'NFIV_POTENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_CILINDRADAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_CILINDRADAS'
      Origin = 'NFIV_CILINDRADAS'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_PESO_LIQUIDO: TCurrencyField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_PESO_LIQUIDO'
      Origin = 'NFIV_PESO_LIQUIDO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_PESO_BRUTO: TCurrencyField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_PESO_BRUTO'
      Origin = 'NFIV_PESO_BRUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_SERIE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_SERIE'
      Origin = 'NFIV_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 9
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_TIPO_COMBUSTIVEL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_TIPO_COMBUSTIVEL'
      Origin = 'NFIV_TIPO_COMBUSTIVEL'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_NUMERO_MOTOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_NUMERO_MOTOR'
      Origin = 'NFIV_NUMERO_MOTOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 21
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_CMT: TCurrencyField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_CMT'
      Origin = 'NFIV_CMT'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_DIST_ENTRE_EIXOS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_DIST_ENTRE_EIXOS'
      Origin = 'NFIV_DIST_ENTRE_EIXOS'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_ANO_MODELO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_ANO_MODELO'
      Origin = 'NFIV_ANO_MODELO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_ANO_FABRICACAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_ANO_FABRICACAO'
      Origin = 'NFIV_ANO_FABRICACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_TIPO_PINTURA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_TIPO_PINTURA'
      Origin = 'NFIV_TIPO_PINTURA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_TIPO_VEICULO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_TIPO_VEICULO'
      Origin = 'NFIV_TIPO_VEICULO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_ESPECIE_VEICULO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_ESPECIE_VEICULO'
      Origin = 'NFIV_ESPECIE_VEICULO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_CONDICAO_VEICULO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_CONDICAO_VEICULO'
      Origin = 'NFIV_CONDICAO_VEICULO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_MARCA_MODELO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_MARCA_MODELO'
      Origin = 'NFIV_MARCA_MODELO'
      ProviderFlags = []
      ReadOnly = True
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_COR_DENATRAN: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_COR_DENATRAN'
      Origin = 'NFIV_COR_DENATRAN'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_LOTACAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_LOTACAO'
      Origin = 'NFIV_LOTACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_RESTRICAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_RESTRICAO'
      Origin = 'NFIV_RESTRICAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_PROD_COR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_PROD_COR'
      Origin = 'NFIV_PROD_COR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VARIACAO: TIntegerField
      FieldName = 'NFI_VARIACAO'
      Origin = 'NFI_VARIACAO'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_CRED_PRESUMIDO: TStringField
      FieldName = 'NFI_COD_CRED_PRESUMIDO'
      Origin = 'NFI_COD_CRED_PRESUMIDO'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CRED_PRESUMIDO_ALIQ: TBCDField
      FieldName = 'NFI_CRED_PRESUMIDO_ALIQ'
      Origin = 'NFI_CRED_PRESUMIDO_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CRED_PRESUMIDO_VALOR: TBCDField
      FieldName = 'NFI_CRED_PRESUMIDO_VALOR'
      Origin = 'NFI_CRED_PRESUMIDO_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_NOTA_FISCAL_REF: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_ref.nfr_empresa,'
      '    tb_nota_fiscal_ref.nfr_nota_fiscal,'
      '    tb_nota_fiscal_ref.nfr_sequencia,'
      '    tb_nota_fiscal_ref.nfr_nota_fiscal_ref,'
      '    tb_nota_fiscal_ref.nfr_tipo,'
      '    tb_nota_fiscal_ref.nfr_chave_acesso,'
      '    tb_nota_fiscal_ref.nfr_uf,'
      '    tb_nota_fiscal_ref.nfr_aamm,'
      '    tb_nota_fiscal_ref.nfr_cnpj_cpf,'
      '    tb_nota_fiscal_ref.nfr_ie,'
      '    tb_nota_fiscal_ref.nfr_modelo,'
      '    tb_nota_fiscal_ref.nfr_serie,'
      '    tb_nota_fiscal_ref.nfr_numero,'
      '    tb_nota_fiscal_ref.nfr_ecf_modelo,'
      '    tb_nota_fiscal_ref.nfr_ecf_numero,'
      '    tb_nota_fiscal_ref.nfr_coo'
      'from tb_nota_fiscal_ref'
      'where '
      '   ('
      '      (tb_nota_fiscal_ref.nfr_empresa = :nfr_empresa)'
      '   and '
      '      (tb_nota_fiscal_ref.nfr_nota_fiscal = :nfr_nota_fiscal)'
      '   )')
    Left = 488
    Top = 129
    ParamData = <
      item
        Name = 'NFR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFR_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_FISCAL_REFNFR_EMPRESA: TIntegerField
      FieldName = 'NFR_EMPRESA'
      Origin = 'NFR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_NOTA_FISCAL: TIntegerField
      FieldName = 'NFR_NOTA_FISCAL'
      Origin = 'NFR_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'NFR_SEQUENCIA'
      Origin = 'NFR_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_NOTA_FISCAL_REF: TIntegerField
      DisplayLabel = 'Nota Referenciada'
      FieldName = 'NFR_NOTA_FISCAL_REF'
      Origin = 'NFR_NOTA_FISCAL_REF'
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'NFR_TIPO'
      Origin = 'NFR_TIPO'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_AAMM: TStringField
      DisplayLabel = 'AAMM'
      FieldName = 'NFR_AAMM'
      Origin = 'NFR_AAMM'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'NFR_CNPJ_CPF'
      Origin = 'NFR_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_IE: TStringField
      DisplayLabel = 'IE'
      FieldName = 'NFR_IE'
      Origin = 'NFR_IE'
      Size = 18
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NFR_MODELO'
      Origin = 'NFR_MODELO'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NFR_SERIE'
      Origin = 'NFR_SERIE'
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NFR_NUMERO'
      Origin = 'NFR_NUMERO'
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_ECF_NUMERO: TStringField
      DisplayLabel = 'ECF N'#250'mero'
      FieldName = 'NFR_ECF_NUMERO'
      Origin = 'NFR_ECF_NUMERO'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_COO: TStringField
      DisplayLabel = 'COO'
      FieldName = 'NFR_COO'
      Origin = 'NFR_COO'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave de Acesso'
      FieldName = 'NFR_CHAVE_ACESSO'
      Origin = 'NFR_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'NFR_UF'
      Origin = 'NFR_UF'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_ECF_MODELO: TStringField
      DisplayLabel = 'Modelo ECF'
      FieldName = 'NFR_ECF_MODELO'
      Origin = 'NFR_ECF_MODELO'
      Size = 2
    end
  end
  object frxReport1: TfrxReport
    Tag = 1
    Version = '2022.1.3'
    DotMatrixReport = False
    EngineOptions.DoublePass = True
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 40401.475989294000000000
    ReportOptions.LastChange = 45692.714142650500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      
        'procedure DadosProdutosHeaderOnBeforePrint(Sender: TfrxComponent' +
        ');'
      'begin'
      '  if Engine.FinalPass then'
      '    set('#39'LinhasImpressas'#39',0);'
      'end;'
      ''
      'procedure EmitenteOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Engine.FinalPass then'
      '  begin'
      '    if Trim(VarToStr(<Parametros."Imagem">)) <> '#39#39' then'
      '    begin'
      '      if Trim(VarToStr(<Parametros."LogoExpandido">)) = '#39'1'#39' then'
      '      begin'
      '        MemEmitente.Font.Color := clWhite;'
      '        MemDadosEmitente.Visible := False;'
      '        imgLogo.Top := 5;'
      
        '        imgLogo.Height := memDadosEmitente.Height + (memDadosEmi' +
        'tente.Top - imgLogo.Top);'
      
        '        imgLogo.Width := memDadosEmitente.Width + (memDadosEmite' +
        'nte.Left - imgLogo.Left);'
      '      end;'
      '    end'
      '    else'
      '    begin'
      '      MemDadosEmitente.Left := MemEmitente.Left;'
      '      MemDadosEmitente.Width := MemEmitente.Width;'
      '      imgLogo.Visible := False;'
      '    end;'
      ''
      
        '    BarCodeContigencia.Visible := Trim(VarToStr(<Parametros."Con' +
        'tingencia_ID">)) <> '#39#39';'
      '  end;'
      'end;'
      ''
      ''
      'procedure ImpostoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Engine.FinalPass then'
      '  begin'
      
        '    if (StrToFloat(VarToStr(<CalculoImposto."VTotTrib">)) = 0) t' +
        'hen'
      '    begin'
      '     QuadroVTOTTRIB.Visible:=False;'
      '     memVTOTTRIB.Visible:=False;'
      ''
      '     QuadroVST.Left := QuadroVST.Left+QuadroVTOTTRIB.Width;'
      '     memVST.Left := QuadroVST.Left;'
      ''
      '     QuadroVBCST.Left := QuadroVBCST.Left+QuadroVTOTTRIB.Width;'
      '     memVBCST.Left := QuadroVBCST.Left;'
      ''
      
        '     QuadroVBC.Width := QuadroVBC.Width+(QuadroVTOTTRIB.Width/2)' +
        ';'
      '     memVBC.Width := QuadroVBC.Width;'
      '     QuadroVICMS.Left := QuadroVBC.Width;'
      ''
      '     memVICMS.Left := QuadroVICMS.Left;'
      
        '     QuadroVICMS.Width := QuadroVICMS.Width+(QuadroVTOTTRIB.Widt' +
        'h/2);'
      '     memVICMS.Width := QuadroVICMS.Width;'
      '   end;'
      '  end;'
      'end;'
      ''
      ''
      'procedure FaturaOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  Fatura.Visible     := ( VarToStr(<Fatura."iForma">) <> '#39'2'#39');'
      
        '  MemoFatura.Visible := ( Trim( VarToStr(<Fatura."nfat">)) <> '#39#39 +
        ');'
      'end;'
      ''
      'procedure Page1OnBeforePrint(Sender: TfrxComponent);'
      'var'
      '  wTamRodapeMinimo : Double;'
      'begin'
      '  InicializaPosicaoCanhoto();'
      ''
      '  MarcaDagua.Height := 1122.52;'
      '  if ( DadosAdicionais.Visible ) then'
      '    wTamRodapeMinimo := DadosAdicionais.Height;'
      ''
      '  if   ('
      '                ( Trim(VarToStr(<ISSQN."vBC">)) = '#39#39' ) or'
      '                ( Trim(VarToStr(<ISSQN."vBC">)) ='#39'0'#39') and'
      '                ( Trim(VarToStr(<ISSQN."vISS">)) = '#39#39' ) or'
      '                ( Trim(VarToStr(<ISSQN."vISS">)) ='#39'0'#39') and'
      '                ( Trim(VarToStr(<ISSQN."vServ">)) = '#39#39' ) or'
      '                ( Trim(VarToStr(<ISSQN."vServ">)) ='#39'0'#39')'
      '       )  then'
      '  begin'
      '    ISSQN.visible := False;'
      '  end'
      '  else'
      '  begin'
      '    ISSQN.visible := True;'
      '    wTamRodapeMinimo := wTamRodapeMinimo + ISSQN.Height;'
      '  end;'
      ''
      '  if CanhotoRodape.Visible then'
      '    wTamRodapeMinimo := wTamRodapeMinimo + CanhotoRodape.Height;'
      ''
      '  if CanhotoRodapeBarra.Visible then'
      
        '    wTamRodapeMinimo := wTamRodapeMinimo + CanhotoRodapeBarra.He' +
        'ight;'
      ''
      '  set('#39'TamRodapeMinimo'#39', wTamRodapeMinimo );'
      ''
      
        '  //se propriedade ImprimeDescAcrescItem configurado para [nunca' +
        ' {= 1}] mostrar campo de desconto no item,'
      
        '  //  ou mostrar [apenas quando valor > 0 {= 2}] e n'#227'o houver de' +
        'sconto, desabilita coluna de desconto no item'
      '  if not Engine.FinalPass then'
      '  begin'
      '    if ('
      
        '         (Trim(VarToStr(<Parametros."ImprimeDescAcrescItem">)) =' +
        ' '#39'1'#39') or'
      '         ('
      
        '            (Trim(VarToStr(<Parametros."ImprimeDescAcrescItem">)' +
        ') = '#39'2'#39') and'
      '            (StrToFloat(VarToStr(<CalculoImposto."VDesc">)) = 0)'
      '         )'
      '       ) and'
      '      memTitItDesconto.Visible'
      '    then'
      '    begin'
      '      memTitItDesconto.Visible := False;'
      '      memItDesconto.Visible := False;'
      '      memCdItDesconto.Visible := False;'
      ''
      
        '      memTitvUnCom.Left := memTitvUnCom.Left + memTitItDesconto.' +
        'Width;'
      '      memvUnCom.Left := memvUnCom.Left + memItDesconto.Width;'
      
        '      memCdvUnCom.Left := memCdvUnCom.Left + memCdItDesconto.Wid' +
        'th;'
      ''
      
        '      memTitqCom.Left := memTitqCom.Left + memTitItDesconto.Widt' +
        'h;'
      '      memqCom.Left := memqCom.Left + memItDesconto.Width;'
      '      memCdqCom.Left := memCdqCom.Left + memCdItDesconto.Width;'
      ''
      
        '      memTitItUnd.Left := memTitItUnd.Left + memTitItDesconto.Wi' +
        'dth;'
      '      memItUnd.Left := memItUnd.Left + memItDesconto.Width;'
      
        '      memCdItUnd.Left := memCdItUnd.Left + memCdItDesconto.Width' +
        ';'
      ''
      
        '      memTitItCFOP.Left := memTitItCFOP.Left + memTitItDesconto.' +
        'Width;'
      '      memItCFOP.Left := memItCFOP.Left + memItDesconto.Width;'
      
        '      memCdItCFOP.Left := memCdItCFOP.Left + memCdItDesconto.Wid' +
        'th;'
      ''
      
        '      memTitItCST.Left := memTitItCST.Left + memTitItDesconto.Wi' +
        'dth;'
      '      memItCST.Left := memItCST.Left + memItDesconto.Width;'
      
        '      memCdItCST.Left := memCdItCST.Left + memCdItDesconto.Width' +
        ';'
      ''
      
        '      memTitItNCM.Left := memTitItNCM.Left + memTitItDesconto.Wi' +
        'dth;'
      '      memItNCM.Left := memItNCM.Left + memItDesconto.Width;'
      
        '      memCdItNCM.Left := memCdItNCM.Left + memCdItDesconto.Width' +
        ';'
      ''
      
        '      memTitItDesc.Width := memTitItDesc.Width + memTitItDescont' +
        'o.Width;'
      '      memItDesc.Width := memItDesc.Width + memItDesconto.Width;'
      
        '      memCdItDesc.Width := memCdItDesc.Width + memCdItDesconto.W' +
        'idth;'
      '    end'
      '    else if not memTitItDesconto.Visible then'
      '    begin'
      '      memTitItDesconto.Visible := True;'
      '      memItDesconto.Visible := True;'
      '      memCdItDesconto.Visible := True;'
      ''
      
        '      memTitvUnCom.Left := memTitvUnCom.Left - memTitItDesconto.' +
        'Width;'
      '      memvUnCom.Left := memvUnCom.Left - memItDesconto.Width;'
      
        '      memCdvUnCom.Left := memCdvUnCom.Left - memCdItDesconto.Wid' +
        'th;'
      ''
      
        '      memTitqCom.Left := memTitqCom.Left - memTitItDesconto.Widt' +
        'h;'
      '      memqCom.Left := memqCom.Left - memItDesconto.Width;'
      '      memCdqCom.Left := memCdqCom.Left - memCdItDesconto.Width;'
      ''
      
        '      memTitItUnd.Left := memTitItUnd.Left - memTitItDesconto.Wi' +
        'dth;'
      '      memItUnd.Left := memItUnd.Left - memItDesconto.Width;'
      
        '      memCdItUnd.Left := memCdItUnd.Left - memCdItDesconto.Width' +
        ';'
      ''
      
        '      memTitItCFOP.Left := memTitItCFOP.Left - memTitItDesconto.' +
        'Width;'
      '      memItCFOP.Left := memItCFOP.Left - memItDesconto.Width;'
      
        '      memCdItCFOP.Left := memCdItCFOP.Left - memCdItDesconto.Wid' +
        'th;'
      ''
      
        '      memTitItCST.Left := memTitItCST.Left - memTitItDesconto.Wi' +
        'dth;'
      '      memItCST.Left := memItCST.Left - memItDesconto.Width;'
      
        '      memCdItCST.Left := memCdItCST.Left - memCdItDesconto.Width' +
        ';'
      ''
      
        '      memTitItNCM.Left := memTitItNCM.Left - memTitItDesconto.Wi' +
        'dth;'
      '      memItNCM.Left := memItNCM.Left - memItDesconto.Width;'
      
        '      memCdItNCM.Left := memCdItNCM.Left - memCdItDesconto.Width' +
        ';'
      ''
      
        '      memTitItDesc.Width := memTitItDesc.Width - memTitItDescont' +
        'o.Width;'
      '      memItDesc.Width := memItDesc.Width - memItDesconto.Width;'
      
        '      memCdItDesc.Width := memCdItDesc.Width - memCdItDesconto.W' +
        'idth;'
      '    end;'
      '  end;'
      'end;'
      ''
      
        'procedure DadosProdutosFooterOnBeforePrint(Sender: TfrxComponent' +
        ');'
      'var'
      '  wTamRodapeMinimo, n, nBands, nInfAdicionais : double;'
      'begin'
      '  wTamRodapeMinimo := get('#39'TamRodapeMinimo'#39');'
      
        '  nBands := ChildCorpoBottom.Height + DadosProdutosFooter.Height' +
        ';'
      '  n := wTamRodapeMinimo + nBands;'
      ''
      
        '  // Se h?ontinua? dos dados adicionais e j?erminou de imprimir ' +
        'os produtos'
      
        '  // Verifica se a continua? dos dados adicionais cabe na mesma ' +
        'p?na'
      '  if (<PAGE> > 1) then'
      '  begin'
      
        '    if ( ContDadosAdicionais.Visible ) and ( DadosProdutos.DataS' +
        'et.Eof ) then'
      '    begin'
      
        '      if ( Engine.FreeSpace >= ( n + memContInfAdicionais.CalcHe' +
        'ight ) ) then'
      '        n := n + memContInfAdicionais.CalcHeight;'
      '    end;'
      '  end;'
      ''
      '  while ((Engine.FreeSpace - ChildCorpo.Height ) >= n ) do'
      '    Engine.ShowBand(ChildCorpo);'
      ''
      '  Engine.ShowBand(ChildCorpoBottom);'
      ''
      '  if (<PAGE> = 1) then'
      '  begin'
      '    if ISSQN.visible then'
      '    begin'
      '      Engine.ShowBand(ISSQN);'
      '      wTamRodapeMinimo := wTamRodapeMinimo - ISSQN.Height;'
      '    end;'
      ''
      '    if DadosAdicionais.Visible then'
      '    begin'
      '      Engine.ShowBand(DadosAdicionais);'
      
        '      wTamRodapeMinimo := wTamRodapeMinimo - DadosAdicionais.Hei' +
        'ght;'
      '    end;'
      ''
      '    if CanhotoRodape.Visible then'
      '    begin'
      '      Engine.ShowBand(CanhotoRodape);'
      
        '      wTamRodapeMinimo := wTamRodapeMinimo - CanhotoRodape.Heigh' +
        't;'
      '    end;'
      '    if CanhotoRodapeBarra.Visible then'
      '    begin'
      '      Engine.ShowBand(CanhotoRodapeBarra);'
      
        '      wTamRodapeMinimo := wTamRodapeMinimo - CanhotoRodapeBarra.' +
        'Height;'
      '    end;'
      '  end;'
      '  set('#39'TamRodapeMinimo'#39', wTamRodapeMinimo);'
      'end;'
      ''
      ''
      'procedure DadosProdutosOnAfterPrint(Sender: TfrxComponent);'
      'begin'
      '  if Engine.FinalPass then'
      '    set('#39'LinhasImpressas'#39',StrToInt(get('#39'LinhasImpressas'#39'))+1);'
      'end;'
      ''
      ''
      'procedure DadosProdutosOnAfterCalcHeight(Sender: TfrxComponent);'
      'var'
      '  wTamRodapeMinimo : Double;'
      'begin'
      
        '  wTamRodapeMinimo := get('#39'TamRodapeMinimo'#39') + DadosProdutos.Hei' +
        'ght + ChildCorpoBottom.Height;'
      ''
      '  if ( Engine.FreeSpace < wTamRodapeMinimo ) then'
      '    Engine.ShowBand( DadosProdutosFooter )'
      
        '  else if (StrToInt(VarToStr(<Parametros."LinhasPorPagina">)) > ' +
        '0) then'
      '  begin'
      
        '    if (StrToInt(get('#39'LinhasImpressas'#39')) = StrToInt(VarToStr(<Pa' +
        'rametros."LinhasPorPagina">))) then'
      '      Engine.ShowBand(DadosProdutosFooter);'
      '  end;'
      'end;'
      ''
      'procedure DadosAdicionaisOnAfterPrint(Sender: TfrxComponent);'
      'begin'
      
        '  ContDadosAdicionais.Visible := ( Trim(memContInfAdicionais.Lin' +
        'es.Text) <> '#39#39' );'
      'end;'
      ''
      'procedure InicializaPosicaoCanhoto();'
      'begin'
      
        '  if Trim(VarToStr( <Parametros."poscanhotolayout"> )) = '#39'0'#39' the' +
        'n'
      '  begin'
      '    if Trim(VarToStr( <Parametros."poscanhoto"> )) = '#39'2'#39' then'
      '       CanhotoCabecalho.Visible := true'
      '    else'
      
        '       CanhotoCabecalho.Visible := <Parametros."poscanhoto"> = '#39 +
        '0'#39';'
      ''
      '    CanhotoCabecalho.Child       := CanhotoCabecalhoPadrao;'
      '    CanhtoCabecalhoBarra.visible := false;'
      
        '    CanhotoRodape.Visible        := <Parametros."poscanhoto"> = ' +
        #39'1'#39';'
      '    CanhotoRodapeBarra.Visible   := false;'
      '  end'
      '  else'
      '  begin'
      '    if Trim(VarToStr( <Parametros."poscanhoto"> )) = '#39'2'#39' then'
      '       CanhotoCabecalho.Visible := true'
      '    else'
      
        '       CanhotoCabecalho.Visible := <Parametros."poscanhoto"> = '#39 +
        '0'#39';'
      ''
      '    CanhotoCabecalho.Child         := CanhtoCabecalhoBarra;'
      '    CanhotoCabecalhoPadrao.visible := false;'
      '    CanhotoRodape.Visible          := false;'
      
        '    CanhotoRodapeBarra.Visible     := <Parametros."poscanhoto"> ' +
        '= '#39'1'#39';'
      '  end;'
      'end;'
      ''
      'begin'
      ''
      ''
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 168
    Top = 392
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
        DataSetName = 'DadosProdutos'
      end
      item
        DataSetName = 'Parametros'
      end
      item
        DataSetName = 'Duplicatas'
      end
      item
        DataSetName = 'CalculoImposto'
      end
      item
        DataSetName = 'Transportador'
      end
      item
        DataSetName = 'Veiculo'
      end
      item
        DataSetName = 'Volumes'
      end
      item
        DataSetName = 'Eventos'
      end
      item
        DataSetName = 'ISSQN'
      end
      item
        DataSetName = 'Fatura'
      end
      item
        DataSetName = 'LocalRetirada'
      end
      item
        DataSetName = 'LocalEntrega'
      end
      item
        DataSetName = 'InformacoesAdicionais'
      end
      item
        DataSetName = 'Pagamento'
      end
      item
        DataSetName = 'Inutilizacao'
      end>
    Variables = <
      item
        Name = ' User'
        Value = Null
      end
      item
        Name = 'LinhasImpressas'
        Value = Null
      end
      item
        Name = 'NumeroPagina'
        Value = Null
      end
      item
        Name = 'TamRodapeMinimo'
        Value = Null
      end
      item
        Name = 'TamObsPrevisto'
        Value = Null
      end
      item
        Name = 'TamObsNormal'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 6.000000000000000000
      RightMargin = 7.000000000000000000
      TopMargin = 7.000000000000000000
      BottomMargin = 7.000000000000000000
      BackPictureVisible = False
      Frame.Typ = []
      LargeDesignHeight = True
      MirrorMode = []
      OnBeforePrint = 'Page1OnBeforePrint'
      object DadosProdutos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 11.338582680000000000
        Top = 1557.166360000000000000
        Width = 744.567410000000000000
        OnAfterCalcHeight = 'DadosProdutosOnAfterCalcHeight'
        OnAfterPrint = 'DadosProdutosOnAfterPrint'
        OnBeforePrint = 'DadosProdutosOnBeforePrint'
        DataSetName = 'DadosProdutos'
        RowCount = 0
        Stretched = True
        object Memo131: TfrxMemoView
          AllowVectorExport = True
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."CProd"]')
          ParentFont = False
        end
        object memItDesc: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Width = 221.480314960000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haBlock
          Memo.UTF8W = (
            '[DadosProdutos."DescricaoProduto"]')
          ParentFont = False
        end
        object memItNCM: TfrxMemoView
          AllowVectorExport = True
          Left = 281.905477640000000000
          Width = 37.795300000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."NCM"]')
          ParentFont = False
          WordWrap = False
        end
        object memItCST: TfrxMemoView
          AllowVectorExport = True
          Left = 319.700753230000000000
          Width = 26.456695350000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."ORIGEM"][DadosProdutos."CST"]')
          ParentFont = False
          WordWrap = False
        end
        object memItCFOP: TfrxMemoView
          AllowVectorExport = True
          Left = 346.157446140000000000
          Width = 24.566929130000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."CFOP"]')
          ParentFont = False
          WordWrap = False
        end
        object memItUnd: TfrxMemoView
          AllowVectorExport = True
          Left = 370.724433860000000000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."Unidade"]')
          ParentFont = False
        end
        object memqCom: TfrxMemoView
          AllowVectorExport = True
          Left = 393.401599210000000000
          Width = 51.023634250000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."Quantidade"]')
          ParentFont = False
        end
        object memvUnCom: TfrxMemoView
          AllowVectorExport = True
          Left = 444.425480000000000000
          Width = 45.354360000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."ValorUnitario"]')
          ParentFont = False
        end
        object memItDesconto: TfrxMemoView
          AllowVectorExport = True
          Left = 489.960629920000000000
          Width = 39.307086610000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."vDesc"]')
          ParentFont = False
        end
        object Memo140: TfrxMemoView
          AllowVectorExport = True
          Left = 529.134200000000000000
          Width = 45.354360000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VProd"]')
          ParentFont = False
        end
        object Memo141: TfrxMemoView
          AllowVectorExport = True
          Left = 574.488560000000000000
          Width = 45.354360000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VBC"]')
          ParentFont = False
        end
        object Memo142: TfrxMemoView
          AllowVectorExport = True
          Left = 619.842920000000000000
          Width = 41.574803150000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VICMS"]')
          ParentFont = False
        end
        object Memo143: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417322830000000000
          Width = 41.574830000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VIPI"]')
          ParentFont = False
        end
        object Memo144: TfrxMemoView
          AllowVectorExport = True
          Left = 702.992125980000000000
          Width = 20.787401570000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."PICMS"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo145: TfrxMemoView
          AllowVectorExport = True
          Left = 723.779527560000000000
          Width = 20.787401570000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."PIPI"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object CanhotoCabecalho: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 3.779527559055120000
        Top = 18.897650000000000000
        Width = 744.567410000000000000
        Child = frxReport1.CanhotoCabecalhoPadrao
        KeepChild = True
      end
      object Emitente: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 173.858362910000000000
        Top = 268.346630000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'EmitenteOnBeforePrint'
        object BarCodeContigencia: TfrxBarCodeView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 469.764070000000000000
          Top = 84.370130000000000000
          Width = 235.000000000000000000
          Height = 34.015745590000000000
          BarType = bcCode128C
          DataField = 'Contingencia_ID'
          DataSetName = 'Parametros'
          Frame.Typ = []
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '123456789012345678901234567890123456'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ColorBar = clBlack
        end
        object memConsultaAutenticidade: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Top = 79.370130000000000000
          Width = 321.260050000000000000
          Height = 41.574805590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."ConsultaAutenticidade"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Width = 321.259842520000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
        object BarCodeChave: TfrxBarCodeView
          AllowVectorExport = True
          Left = 445.677177560000000000
          Top = 5.559060000000000000
          Width = 279.000000000000000000
          Height = 37.795275590000000000
          BarType = bcCode128C
          DataField = 'Id'
          DataSetName = 'Identificacao'
          Frame.Typ = []
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '12345678901234567890123456789012345678901234'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ColorBar = clBlack
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Top = 49.133890000000000000
          Width = 321.260050000000000000
          Height = 30.236240000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CHAVE DE ACESSO')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Top = 56.692913390000000000
          Width = 321.260050000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Chave"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 309.921460000000000000
          Width = 113.385826770000000000
          Height = 120.944960000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'DANFE')
          ParentFont = False
        end
        object memEmitente: TfrxMemoView
          AllowVectorExport = True
          Width = 309.921460000000000000
          Height = 120.944960000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 1.000000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Emitente."XNome"]')
          ParentFont = False
        end
        object memDadosEmitente: TfrxMemoView
          AllowVectorExport = True
          Left = 100.826840000000000000
          Top = 37.795275590000000000
          Width = 207.874020630000000000
          Height = 81.259842520000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 1.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Emitente."DADOS_ENDERECO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 313.157700000000000000
          Top = 16.897650000000000000
          Width = 105.826840000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Documento Auxiliar da '
            'Nota Fiscal Eletr'#244'nica')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 316.716760000000000000
          Top = 70.811070000000000000
          Width = 98.267780000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'N'#186' [Identificacao."NNF"]'
            'S'#233'rie [Identificacao."Serie" #n#000]'
            'Folha [Page]/[TotalPages]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 313.716760000000000000
          Top = 45.354360000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '0 - ENTRADA'
            '1 - SA'#205'DA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 389.748300000000000000
          Top = 45.354330710000000000
          Width = 22.677165350000000000
          Height = 22.677165350000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."TpNF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Top = 120.944960000000000000
          Width = 423.307360000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NATUREZA DA OPERA'#199#195'O')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Top = 129.259842520000000000
          Width = 423.307360000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Identificacao."NatOp"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Top = 120.944960000000000000
          Width = 321.260050000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            '[Parametros."Contingencia_Descricao"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Top = 129.259842520000000000
          Width = 321.260050000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."Contingencia_Valor"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Top = 147.401670000000000000
          Width = 253.228510000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Top = 156.850410790000000000
          Width = 253.228510000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Emitente."IE"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 253.228510000000000000
          Top = 147.401670000000000000
          Width = 253.228510000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL DO SUBSTITUTO TRIBUT'#193'RIO')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 253.228510000000000000
          Top = 156.850410790000000000
          Width = 253.228510000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Emitente."IEST"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 506.457020000000000000
          Top = 147.401670000000000000
          Width = 238.110390000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CNPJ / CPF')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 506.457020000000000000
          Top = 156.850410790000000000
          Width = 238.110390000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Emitente."CNPJ"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object imgLogo: TfrxPictureView
          AllowVectorExport = True
          Left = 1.889763780000000000
          Top = 37.795275590000000000
          Width = 98.267711650000000000
          Height = 81.259842520000000000
          Center = True
          DataField = 'LogoCarregado'
          DataSetName = 'Parametros'
          Frame.Typ = []
          HightQuality = True
          Transparent = False
          TransparentColor = clWhite
        end
      end
      object Rodape: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.897518190000000000
        Top = 2229.922700000000000000
        Width = 744.567410000000000000
        object memDataHora: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Width = 461.102660000000000000
          Height = 13.228346460000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            
              'DATA E HORA DA IMPRESS'#195'O: [Date #ddd/mm/yyyy] [Time #dhh:mm:ss] ' +
              '[Parametros."Usuario"]')
          ParentFont = False
        end
        object memSistema: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 453.543600000000000000
          Width = 291.023810000000000000
          Height = 13.228346460000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[Parametros."Sistema"]')
          ParentFont = False
        end
      end
      object Destinatario: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 96.267762910000000000
        Top = 502.677490000000000000
        Width = 744.567410000000000000
        DataSetName = 'Identificacao'
        RowCount = 1
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Top = 16.897650000000000000
          Width = 468.661720000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Top = 26.346390790000000000
          Width = 464.882190000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."XNome"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 631.181510000000000000
          Top = 16.897650000000000000
          Width = 113.385900000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DA EMISS'#195'O')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 631.181510000000000000
          Top = 26.346390790000000000
          Width = 113.385900000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."DEmi"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 631.181510000000000000
          Top = 43.354360000000000000
          Width = 113.385900000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DA SA'#205'DA')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 631.181510000000000000
          Top = 52.803100790000000000
          Width = 113.385900000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."DSaiEnt"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 631.181510000000000000
          Top = 69.811070000000000000
          Width = 113.385900000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'HORA DA SA'#205'DA')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 631.181510000000000000
          Top = 79.259810790000000000
          Width = 113.385900000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."HoraSaida"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 468.661720000000000000
          Top = 16.897650000000000000
          Width = 162.519790000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CNPJ / CPF')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 468.661720000000000000
          Top = 26.346390790000000000
          Width = 162.519790000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."CNPJCPF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 555.590910000000000000
          Top = 43.354360000000000000
          Width = 75.590600000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CEP')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 555.590910000000000000
          Top = 52.803100790000000000
          Width = 75.590600000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."CEP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 385.512060000000000000
          Top = 43.354360000000000000
          Width = 170.078850000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BAIRRO / DISTRITO')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 385.512060000000000000
          Top = 52.803100790000000000
          Width = 170.078850000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."XBairro"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Top = 43.354360000000000000
          Width = 385.512060000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ENDERE'#199'O')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Top = 52.803100790000000000
          Width = 381.732530000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            
              '[Destinatario."XLgr"], [Destinatario."Nro"]  [Destinatario."XCpl' +
              '"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Top = 69.811070000000000000
          Width = 355.275820000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Top = 79.259810790000000000
          Width = 351.496290000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."XMun"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275820000000000000
          Top = 69.811070000000000000
          Width = 30.236240000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275820000000000000
          Top = 79.259810790000000000
          Width = 30.236240000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Destinatario."UF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 385.512060000000000000
          Top = 69.811070000000000000
          Width = 113.385900000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TELEFONE / FAX')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 385.512060000000000000
          Top = 79.259810790000000000
          Width = 113.385900000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."Fone"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 69.811070000000000000
          Width = 132.283550000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 79.259810790000000000
          Width = 132.283550000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."IE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DESTINAT'#193'RIO / REMETENTE')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object Fatura: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795278040000000000
        Top = 861.732840000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'FaturaOnBeforePrint'
        DataSetName = 'Fatura'
        RowCount = 0
        object Memo190: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779527560000000000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'FATURA')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo7: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 17.007874020000000000
          Width = 744.566929130000000000
          Height = 20.787404020000000000
          OnBeforePrint = 'Memo191OnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Fatura."Pagamento"]  ')
          ParentFont = False
          WordWrap = False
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
            end>
        end
        object MemoFatura: TfrxMemoView
          AllowVectorExport = True
          Left = 128.503937010000000000
          Top = 17.007874020000000000
          Width = 616.062901810000000000
          Height = 20.787404020000000000
          OnBeforePrint = 'Memo191OnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            
              '  N'#250'mero:   [Fatura."nFat"]     -   Valor Original: R$ [Fatura."' +
              'vOrig" #n%2,2n]    -   Valor Desconto:  R$ [Fatura."vDesc" #n%2,' +
              '2n]    -   Valor L'#237'quido: R$ [Fatura."vLiq" #n%2,2n]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
      end
      object DadosProdutosHeader: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 41.196850390000000000
        Top = 1492.914350000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'DadosProdutosHeaderOnBeforePrint'
        Condition = 'DadosProdutos."ChaveNFe"'
        ReprintOnNewPage = True
        ResetPageNumbers = True
        StartNewPage = True
        object Memo115: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DADOS DOS PRODUTOS / SERVI'#199'OS')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo116: TfrxMemoView
          AllowVectorExport = True
          Top = 18.338592440000000000
          Width = 60.472480000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#211'DIGO'
            'PRODUTO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memTitItDesc: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Top = 18.338592440000000000
          Width = 221.480314960000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO / SERVI'#199'O')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memTitItNCM: TfrxMemoView
          AllowVectorExport = True
          Left = 281.905477640000000000
          Top = 18.338592440000000000
          Width = 37.795300000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'NCM/SH')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memTitItCST: TfrxMemoView
          AllowVectorExport = True
          Left = 319.700753230000000000
          Top = 18.338592440000000000
          Width = 26.456695350000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Emitente."DESCR_CST"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object memTitItCFOP: TfrxMemoView
          AllowVectorExport = True
          Left = 346.157446140000000000
          Top = 18.338592440000000000
          Width = 24.566929130000000000
          Height = 22.677167800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'CFOP')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memTitItUnd: TfrxMemoView
          AllowVectorExport = True
          Left = 370.724433860000000000
          Top = 18.338592440000000000
          Width = 22.677180000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'UNID.')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memTitQCom: TfrxMemoView
          AllowVectorExport = True
          Left = 393.401599210000000000
          Top = 18.338592440000000000
          Width = 51.023634250000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'QTDE.')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memTitvUnCom: TfrxMemoView
          AllowVectorExport = True
          Left = 444.425480000000000000
          Top = 18.338592440000000000
          Width = 45.354360000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR'
            'UNIT'#193'RIO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memTitItDesconto: TfrxMemoView
          AllowVectorExport = True
          Left = 489.960629920000000000
          Top = 18.338592440000000000
          Width = 39.307086610000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."Desconto"]'
            'DESCONTO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo125: TfrxMemoView
          AllowVectorExport = True
          Left = 529.134200000000000000
          Top = 18.338592440000000000
          Width = 45.354360000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR'
            '[Parametros."TotalLiquido"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo126: TfrxMemoView
          AllowVectorExport = True
          Left = 574.488560000000000000
          Top = 18.338592440000000000
          Width = 45.354360000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'BASE DE '
            'C'#193'LC. ICMS')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo127: TfrxMemoView
          AllowVectorExport = True
          Left = 619.842920000000000000
          Top = 18.338592440000000000
          Width = 41.574803150000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR'
            'ICMS')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo128: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417322834646000000
          Top = 18.338592440000000000
          Width = 41.574803150000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR'
            'IPI')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo129: TfrxMemoView
          AllowVectorExport = True
          Left = 702.992125980000000000
          Top = 29.677182440000000000
          Width = 20.787401574803100000
          Height = 11.338572910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'ICMS')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo130: TfrxMemoView
          AllowVectorExport = True
          Left = 723.779527559055000000
          Top = 29.677182440000000000
          Width = 20.787401574803100000
          Height = 11.338572910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'IPI')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo189: TfrxMemoView
          AllowVectorExport = True
          Left = 702.992123540000000000
          Top = 18.338592440000000000
          Width = 41.574830000000000000
          Height = 11.338572910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'AL'#205'Q. %')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Imposto: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 70.031525350000000000
        Top = 1114.961350000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'ImpostoOnBeforePrint'
        DataSetName = 'CalculoImposto'
        RowCount = 1
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'C'#193'LCULO DO IMPOSTO')
          ParentFont = False
          VAlign = vaBottom
        end
        object QuadroVBC: TfrxMemoView
          AllowVectorExport = True
          Top = 17.118122440000000000
          Width = 114.897637800000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BASE DE C'#193'LCULO DO ICMS')
          ParentFont = False
        end
        object memVBC: TfrxMemoView
          AllowVectorExport = True
          Top = 26.566863230000000000
          Width = 114.897637800000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VBC"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object QuadroVICMS: TfrxMemoView
          AllowVectorExport = True
          Left = 114.897637800000000000
          Top = 17.118122440000000000
          Width = 114.897637800000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR DO ICMS')
          ParentFont = False
        end
        object memVICMS: TfrxMemoView
          AllowVectorExport = True
          Left = 114.897637800000000000
          Top = 26.566863230000000000
          Width = 114.897637800000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VICMS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object QuadroVBCST: TfrxMemoView
          AllowVectorExport = True
          Left = 229.795275590000000000
          Top = 17.118122440000000000
          Width = 128.504020000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BASE DE C'#193'LCULO DO ICMS SUBST.')
          ParentFont = False
        end
        object memVBCST: TfrxMemoView
          AllowVectorExport = True
          Left = 229.795275590000000000
          Top = 26.566863230000000000
          Width = 128.504020000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VBCST"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object QuadrovST: TfrxMemoView
          AllowVectorExport = True
          Left = 358.299212600000000000
          Top = 17.118122440000000000
          Width = 113.385900000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR DO ICMS SUBST.')
          ParentFont = False
        end
        object memVST: TfrxMemoView
          AllowVectorExport = True
          Left = 358.299212600000000000
          Top = 26.566863230000000000
          Width = 113.385900000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VST"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo67: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 17.118122440000000000
          Width = 147.401670000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR TOTAL DOS PRODUTOS')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 25.566863230000000000
          Width = 147.401670000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VProd"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 459.590848000000000000
          Top = 43.574832440000000000
          Width = 137.574892000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR DO IPI')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 459.590848000000000000
          Top = 53.023573230000000000
          Width = 137.574892000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VIPI"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 329.575016000000000000
          Top = 43.574832440000000000
          Width = 130.015832000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'OUTRAS DESPESAS ACESS'#211'RIAS')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 329.575016000000000000
          Top = 53.023573230000000000
          Width = 130.015832000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VOutro"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 229.795424000000000000
          Top = 43.574832440000000000
          Width = 99.779592000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DESCONTO')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Left = 229.795424000000000000
          Top = 53.023573230000000000
          Width = 99.779592000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VDesc"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 114.897712000000000000
          Top = 43.574832440000000000
          Width = 114.897712000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR DO SEGURO')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 114.897712000000000000
          Top = 53.023573230000000000
          Width = 114.897712000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VSeg"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Top = 43.574832440000000000
          Width = 114.897712000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR DO FRETE')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Top = 53.023573230000000000
          Width = 114.897712000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VFrete"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 43.574832440000000000
          Width = 147.401670000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR TOTAL DA NOTA')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 52.023573230000000000
          Width = 147.401670000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VNF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object QuadroVTOTTRIB: TfrxMemoView
          AllowVectorExport = True
          Left = 471.685029610000000000
          Top = 17.196850390000000000
          Width = 125.480339370000000000
          Height = 26.267716540000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'V.APROX. TRIBUTOS [CalculoImposto."VTribFonte"]')
          ParentFont = False
        end
        object memVTOTTRIB: TfrxMemoView
          AllowVectorExport = True
          Left = 472.441250000000000000
          Top = 26.645669290000000000
          Width = 124.724490000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VTotTrib"] ([CalculoImposto."VTribPerc"] %)')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
      end
      object TransportadorVolumes: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 69.921335510000000000
        Top = 1209.449600000000000000
        Width = 744.567410000000000000
        DataSetName = 'Transportador'
        RowCount = 1
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'TRANSPORTADOR / VOLUMES TRANSPORTADOS')
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Left = 636.094512600000000000
          Top = 17.007932600000000000
          Width = 108.472433620000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CNPJ / CPF')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 636.094512600000000000
          Top = 26.456673390000000000
          Width = 108.472433620000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."CNPJCPF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 608.504330000000000000
          Top = 17.007932600000000000
          Width = 27.590548740000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Left = 608.504330000000000000
          Top = 26.456673390000000000
          Width = 27.590548740000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Veiculo."UF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 529.133858270000000000
          Top = 17.007932600000000000
          Width = 79.370078740157500000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'PLACA DO VE'#205'CULO')
          ParentFont = False
        end
        object Memo88: TfrxMemoView
          AllowVectorExport = True
          Left = 529.133858270000000000
          Top = 26.456673390000000000
          Width = 79.370078740157500000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Veiculo."PLACA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo89: TfrxMemoView
          AllowVectorExport = True
          Left = 449.763779530000000000
          Top = 17.007932600000000000
          Width = 79.370130000000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'C'#211'DIGO ANTT')
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          AllowVectorExport = True
          Left = 449.763779530000000000
          Top = 26.456673390000000000
          Width = 75.590600000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Veiculo."RNTC"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo91: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716535433071000000
          Top = 17.007932600000000000
          Width = 102.047244094488000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'FRETE POR CONTA')
          ParentFont = False
        end
        object Memo92: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716535433071000000
          Top = 26.456673390000000000
          Width = 102.047244094488000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."ModFrete"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo93: TfrxMemoView
          AllowVectorExport = True
          Top = 17.007932600000000000
          Width = 347.716535433071000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object Memo94: TfrxMemoView
          AllowVectorExport = True
          Top = 26.456673390000000000
          Width = 347.716535433071000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."XNome"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo95: TfrxMemoView
          AllowVectorExport = True
          Left = 608.504330000000000000
          Top = 43.464642600000000000
          Width = 27.590548740000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object Memo96: TfrxMemoView
          AllowVectorExport = True
          Left = 608.504330000000000000
          Top = 52.913383390000000000
          Width = 27.590548740000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Transportador."UF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo97: TfrxMemoView
          AllowVectorExport = True
          Left = 636.094512600000000000
          Top = 43.464642600000000000
          Width = 108.472433620000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object Memo98: TfrxMemoView
          AllowVectorExport = True
          Left = 636.094512600000000000
          Top = 52.913383390000000000
          Width = 108.472433620000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."IE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo99: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275590551181000000
          Top = 43.464642600000000000
          Width = 253.228346456693000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object Memo100: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275590551181000000
          Top = 52.913383390000000000
          Width = 253.228346456693000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."XMun"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo101: TfrxMemoView
          AllowVectorExport = True
          Top = 43.464642600000000000
          Width = 355.275590550000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ENDERE'#199'O')
          ParentFont = False
        end
        object Memo102: TfrxMemoView
          AllowVectorExport = True
          Top = 52.913383390000000000
          Width = 355.275590550000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."XEnder"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
      end
      object MarcaDagua: TfrxOverlay
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 117.170000000000000000
        Top = 1353.071740000000000000
        Width = 744.567410000000000000
        object memWatermark: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 117.170000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 14211288
          Font.Height = -67
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."Mensagem0"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ChildCorpo: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 3.779527560000000000
        Top = 1613.859310000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo161: TfrxMemoView
          AllowVectorExport = True
          Width = 60.472480000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object memCdItDesc: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Width = 221.480314960000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
        object memCdITNCM: TfrxMemoView
          AllowVectorExport = True
          Left = 281.905690000000000000
          Width = 37.795300000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object memCdItCST: TfrxMemoView
          AllowVectorExport = True
          Left = 319.700990000000000000
          Width = 26.456695350000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object memCdItCFOP: TfrxMemoView
          AllowVectorExport = True
          Left = 346.157504720000000000
          Width = 24.566929130000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object memCdItUnd: TfrxMemoView
          AllowVectorExport = True
          Left = 370.724433860000000000
          Width = 22.677180000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          HideZeros = True
          ParentFont = False
        end
        object memCdqCom: TfrxMemoView
          AllowVectorExport = True
          Left = 393.401599210000000000
          Width = 51.023634250000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object memCdvUnCom: TfrxMemoView
          AllowVectorExport = True
          Left = 444.425480000000000000
          Width = 45.354360000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object memCdItDesconto: TfrxMemoView
          AllowVectorExport = True
          Left = 489.826771650000000000
          Width = 39.307086610000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          HideZeros = True
          ParentFont = False
        end
        object Memo170: TfrxMemoView
          AllowVectorExport = True
          Left = 529.134200000000000000
          Width = 45.354360000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object Memo171: TfrxMemoView
          AllowVectorExport = True
          Left = 574.488560000000000000
          Width = 45.354360000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object Memo172: TfrxMemoView
          AllowVectorExport = True
          Left = 619.842920000000000000
          Width = 41.574803149606300000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object Memo173: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417322834646000000
          Width = 41.574803150000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object Memo174: TfrxMemoView
          AllowVectorExport = True
          Left = 702.992125980000000000
          Width = 20.787401574803100000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object Memo175: TfrxMemoView
          AllowVectorExport = True
          Left = 723.779527559055000000
          Width = 20.787401574803100000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
      end
      object DadosProdutosFooter: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Top = 1591.182130000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'DadosProdutosFooterOnBeforePrint'
      end
      object ChildCorpoBottom: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 3.779530000000000000
        Top = 1640.316020000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo103: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 3.779530000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
      end
      object CanhotoRodape: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 79.031515590000000000
        Top = 1908.662650000000000000
        Visible = False
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Top = 11.000000000000000000
          Width = 642.520100000000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            
              'Recebemos de [Emitente."XNome"] os produtos e/ou servi'#231'os consta' +
              'ntes da Nota Fiscal Eletr'#244'nica indicada ao lado. '
            '[Parametros."ResumoCanhoto"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 143.622140000000000000
          Top = 48.795275590000000000
          Width = 498.897960000000000000
          Height = 30.236240000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'IDENTIFICA'#199#195'O E ASSINATURA DO RECEBEDOR')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Top = 48.795275590000100000
          Width = 143.622140000000000000
          Height = 30.236240000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DO RECEBIMENTO')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 642.520100000000000000
          Top = 11.000000000000000000
          Width = 102.047212360000000000
          Height = 68.031496060000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'NF-e'
            'N'#186' [Identificacao."NNF"]'
            'S'#233'rie [Identificacao."Serie" #n#000]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Line3: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 4.929190000000000000
          Width = 744.567410000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
        end
      end
      object ISSQN: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 43.354342910000000000
        Top = 1666.772730000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo147: TfrxMemoView
          AllowVectorExport = True
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'C'#193'LCULO DO ISSQN')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo148: TfrxMemoView
          AllowVectorExport = True
          Top = 16.897650000000100000
          Width = 217.322859060000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O MUNICIPAL')
          ParentFont = False
        end
        object Memo149: TfrxMemoView
          AllowVectorExport = True
          Top = 26.346390790000000000
          Width = 217.322859060000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Emitente."IM"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo150: TfrxMemoView
          AllowVectorExport = True
          Left = 217.322859060000000000
          Top = 16.897650000000100000
          Width = 179.527559060000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR TOTAL DOS SERVI'#199'OS')
          ParentFont = False
        end
        object Memo151: TfrxMemoView
          AllowVectorExport = True
          Left = 217.322859060000000000
          Top = 26.346390790000000000
          Width = 179.527559060000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[ISSQN."VServ"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo152: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850418110000000000
          Top = 16.897650000000100000
          Width = 179.527559060000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BASE DE C'#193'LCULO DO ISSQN')
          ParentFont = False
        end
        object Memo153: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850418110000000000
          Top = 26.346390790000000000
          Width = 179.527559060000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[ISSQN."VBC"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo154: TfrxMemoView
          AllowVectorExport = True
          Left = 576.377977170000000000
          Top = 16.897650000000100000
          Width = 168.188969060000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR TOTAL DO ISSQN')
          ParentFont = False
        end
        object Memo155: TfrxMemoView
          AllowVectorExport = True
          Left = 576.377977170000000000
          Top = 26.346390790000000000
          Width = 164.409439060000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[ISSQN."VISS"]')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object DadosAdicionais: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 150.850415670000000000
        Top = 1734.804270000000000000
        Width = 744.567410000000000000
        OnAfterPrint = 'DadosAdicionaisOnAfterPrint'
        AllowSplit = True
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo66: TfrxMemoView
          AllowVectorExport = True
          Left = 487.559055120000000000
          Top = 18.566946220000000000
          Width = 257.007852050000000000
          Height = 124.724409450000000000
          StretchMode = smMaxHeight
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'RESERVADO AO FISCO')
          ParentFont = False
        end
        object Memo137: TfrxMemoView
          AllowVectorExport = True
          Top = 18.566946220000000000
          Width = 487.559055120000000000
          Height = 124.724402130000000000
          StretchMode = smMaxHeight
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INFORMA'#199#213'ES COMPLEMENTARES')
          ParentFont = False
        end
        object memObs: TfrxMemoView
          AllowVectorExport = True
          Top = 25.771629130000000000
          Width = 485.669288900000000000
          Height = 117.165354330000000000
          AllowHTMLTags = True
          FlowTo = frxReport1.memContInfAdicionais
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            '[Trim(<InformacoesAdicionais."OBS">)]')
          ParentFont = False
          WordBreak = True
        end
        object Memo146: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DADOS ADICIONAIS')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo180: TfrxMemoView
          AllowVectorExport = True
          Left = 487.559370000000000000
          Top = 25.700787400000000000
          Width = 255.118110240000000000
          Height = 117.165354330000000000
          AllowHTMLTags = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            '[Trim(<InformacoesAdicionais."MensagemSEFAZ">)]')
          ParentFont = False
          WordBreak = True
        end
      end
      object Duplicatas: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795300000000000000
        Top = 963.780150000000000000
        Width = 744.567410000000000000
        Columns = 5
        ColumnWidth = 148.913385826772000000
        DataSetName = 'Duplicatas'
        RowCount = 0
        object Shape1: TfrxShapeView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 37.795300000000000000
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Width = 148.913385830000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            'N'#250'mero'
            'Vencimento'
            'Valor')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo138: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Width = 3.779530000000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          LineSpacing = 3.000000000000000000
          Memo.UTF8W = (
            ':'
            ':'
            ':')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Width = 86.929190000000000000
          Height = 12.472440940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Duplicatas."NDup"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo65: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Top = 12.472440940000000000
          Width = 86.929190000000000000
          Height = 12.472440940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Duplicatas."DVenc"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo156: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Top = 24.944881890000000000
          Width = 86.929190000000000000
          Height = 12.472440940000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Duplicatas."VDup"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object DuplicatasHeader: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.007874020000000000
        Top = 922.205320000000000000
        Width = 744.567410000000000000
        Condition = 'Duplicatas."ChaveNFe"'
        ReprintOnNewPage = True
        object Memo205: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'PARCELAS')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object Volumes: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456692910000000000
        Top = 1303.937850000000000000
        Width = 744.567410000000000000
        DataSetName = 'Volumes'
        RowCount = 0
        object Memo182: TfrxMemoView
          AllowVectorExport = True
          Top = 7.559023389999990000
          Width = 59.212636670000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          HideZeros = True
          Memo.UTF8W = (
            '[Volumes."QVol"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo184: TfrxMemoView
          AllowVectorExport = True
          Left = 59.212636670000000000
          Top = 7.559023389999990000
          Width = 153.700886670000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Volumes."Esp"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo187: TfrxMemoView
          AllowVectorExport = True
          Left = 212.913523330000000000
          Top = 7.559023389999990000
          Width = 142.362296670000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Volumes."Marca"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo157: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275820000000000000
          Top = 7.559023389999990000
          Width = 161.259946670000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Volumes."NVol"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo194: TfrxMemoView
          AllowVectorExport = True
          Left = 516.535766670000000000
          Top = 7.559023389999990000
          Width = 119.685116670000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          HideZeros = True
          Memo.UTF8W = (
            '[Volumes."PesoB"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo158: TfrxMemoView
          AllowVectorExport = True
          Left = 636.220883330000000000
          Top = 7.559023389999990000
          Width = 108.346526670000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          HideZeros = True
          Memo.UTF8W = (
            '[Volumes."PesoL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo159: TfrxMemoView
          AllowVectorExport = True
          Top = 0.110282600000005000
          Width = 59.212636670000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HideZeros = True
          Memo.UTF8W = (
            'QUANTIDADE')
          ParentFont = False
        end
        object Memo160: TfrxMemoView
          AllowVectorExport = True
          Left = 59.212636670000000000
          Top = 0.110282600000005000
          Width = 153.700886670000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ESP'#201'CIE')
          ParentFont = False
        end
        object Memo176: TfrxMemoView
          AllowVectorExport = True
          Left = 212.913523330000000000
          Top = 0.110282600000005000
          Width = 142.362296670000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MARCA')
          ParentFont = False
        end
        object Memo177: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275820000000000000
          Top = 0.110282600000005000
          Width = 161.259946670000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NUMERA'#199#195'O')
          ParentFont = False
        end
        object Memo178: TfrxMemoView
          AllowVectorExport = True
          Left = 516.535766670000000000
          Top = 0.110282600000000000
          Width = 119.685116670000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'PESO BRUTO (KG)')
          ParentFont = False
        end
        object Memo179: TfrxMemoView
          AllowVectorExport = True
          Left = 636.094488190000000000
          Top = 0.110282600000000000
          Width = 108.472433620000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'PESO L'#205'QUIDO (KG)')
          ParentFont = False
        end
      end
      object ContDadosAdicionais: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 30.207317350000000000
        Top = 2139.213980000000000000
        Visible = False
        Width = 744.567410000000000000
        RowCount = 1
        Stretched = True
        object memoContDadosAdicionais: TfrxMemoView
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 30.207317350000000000
          StretchMode = smMaxHeight
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CONTINUACAO DAS INFORMA'#199#213'ES COMPLEMENTARES')
          ParentFont = False
        end
        object memContInfAdicionais: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779527560000000000
          Width = 744.567410000000000000
          Height = 30.207317350000000000
          StretchMode = smMaxHeight
          AllowHTMLTags = True
          ExpressionDelimiters = '[%,%]'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          GapY = 10.000000000000000000
          ParentFont = False
        end
      end
      object LocalRetirada: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 96.377952760000000000
        Top = 623.622450000000000000
        Width = 744.567410000000000000
        DataSetName = 'LocalRetirada'
        RowCount = 0
        object quadroRetiradaNomeRazao: TfrxMemoView
          AllowVectorExport = True
          Top = 16.251968500000000000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object quadroRetiradaDocumento: TfrxMemoView
          AllowVectorExport = True
          Left = 549.921259842520000000
          Top = 16.251968500000000000
          Width = 98.267780000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CNPJ / CPF')
          ParentFont = False
        end
        object nemLocalRetirada: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'INFORMA'#199#213'ES DO LOCAL DE RETIRADA')
          ParentFont = False
          VAlign = vaBottom
        end
        object quadroRetiradaMemo01: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 17.007874020000000000
          Width = 548.031496060000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."XNome"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroRetiradainscricao: TfrxMemoView
          AllowVectorExport = True
          Left = 663.307086614173000000
          Top = 16.251968500000000000
          Width = 98.267780000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object quadroRetiradaMemo02: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 548.031496060000000000
          Top = 17.007874020000000000
          Width = 113.385826770000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."CNPJ"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroRetiradaMemo03: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 661.417322830000000000
          Top = 17.007874020000000000
          Width = 83.149606300000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."IE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroRetiradaMemo04: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 43.464566929133900000
          Width = 453.543307086614000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            
              '[LocalRetirada."XLgr"] [LocalRetirada."Nro"] [LocalRetirada."XCp' +
              'l"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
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
        object quadroRetiradaMemo07: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 69.921259842519700000
          Width = 744.566929130000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."XMun"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroRetiradaEndereco: TfrxMemoView
          AllowVectorExport = True
          Top = 42.708661420000000000
          Width = 377.952755910000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ENDERE'#199'O')
          ParentFont = False
        end
        object quadroRetiradaMunicipio: TfrxMemoView
          AllowVectorExport = True
          Top = 69.165354330708700000
          Width = 543.496062990000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object quadroRetiradaBairro: TfrxMemoView
          AllowVectorExport = True
          Left = 455.433070866142000000
          Top = 42.708661417322800000
          Width = 294.803340000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BAIRRO / DISTRITO')
          ParentFont = False
        end
        object quadroRetiradaCep: TfrxMemoView
          AllowVectorExport = True
          Left = 663.307086614173000000
          Top = 42.708661417322800000
          Width = 79.370027480000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CEP')
          ParentFont = False
        end
        object quadroRetiradaMemo05: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 453.543307090000000000
          Top = 43.464566929133900000
          Width = 200.314980160000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."XBairro"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object quadroRetiradaMemo09: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 661.417322834646000000
          Top = 69.921259842519700000
          Width = 83.149606299212600000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."Fone"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroRetiradaMemo08: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 631.181102360000000000
          Top = 69.921259842519700000
          Width = 24.566929133858300000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."UF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroRetiradaUf: TfrxMemoView
          AllowVectorExport = True
          Left = 633.070866140000000000
          Top = 69.165354330000000000
          Width = 22.677165350000000000
          Height = 24.188976380000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object quadroRetiradaMemo06: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 661.417322834646000000
          Top = 43.464566929133900000
          Width = 83.149606300000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."CEP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object quadroRetiradaTelefone: TfrxMemoView
          AllowVectorExport = True
          Left = 663.307086610000000000
          Top = 69.165354330000000000
          Width = 79.370027480000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TELEFONE / FAX')
          ParentFont = False
        end
      end
      object LocalEntrega: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 94.488188970000000000
        Top = 744.567410000000000000
        Width = 744.567410000000000000
        DataSetName = 'LocalEntrega'
        RowCount = 0
        object quadroEntregaMemo06: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417322830000000000
          Top = 43.464566930000000000
          Width = 83.149606300000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."CEP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object MenlocalDeEnrega: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'INFORMA'#199#213'ES DO LOCAL DE ENTREGA')
          ParentFont = False
          VAlign = vaBottom
        end
        object quadroEntregaNomeRazao: TfrxMemoView
          AllowVectorExport = True
          Top = 16.251968500000000000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object quadroEntregaMemo01: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 17.007874020000000000
          Width = 548.031496060000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."XNome"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroEntregaMemo02: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 548.031496062992000000
          Top = 17.007874020000000000
          Width = 113.385826771654000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."CNPJ"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroEntregaDocumento: TfrxMemoView
          AllowVectorExport = True
          Left = 549.921259842520000000
          Top = 16.251968500000000000
          Width = 94.488188976378000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CNPJ / CPF')
          ParentFont = False
        end
        object quadroEntregaMemo09: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 661.417322834646000000
          Top = 69.921259842519700000
          Width = 83.149606299212600000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."Fone"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroEntregaMemo05: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 453.543307090000000000
          Top = 43.464566930000000000
          Width = 207.874040160000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."XBairro"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroEntregaUf: TfrxMemoView
          AllowVectorExport = True
          Left = 633.070866141732000000
          Top = 69.165354330708700000
          Width = 22.677165354330700000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object quadroEntregaTelefone: TfrxMemoView
          AllowVectorExport = True
          Left = 663.307086610000000000
          Top = 69.165354330708700000
          Width = 75.590551180000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TELEFONE / FAX')
          ParentFont = False
        end
        object quadroEntregaInscricao: TfrxMemoView
          AllowVectorExport = True
          Left = 663.307086614173000000
          Top = 16.251968500000000000
          Width = 98.267780000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object quadroEntregaEndereco: TfrxMemoView
          AllowVectorExport = True
          Top = 42.708661417322800000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ENDERE'#199'O')
          ParentFont = False
        end
        object quadroEntregaBairro: TfrxMemoView
          AllowVectorExport = True
          Left = 455.433070870000000000
          Top = 42.708661420000000000
          Width = 188.976377950000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BAIRRO / DISTRITO')
          ParentFont = False
        end
        object quadroEntregaCep: TfrxMemoView
          AllowVectorExport = True
          Left = 663.307086610000000000
          Top = 42.708661420000000000
          Width = 75.590551180000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CEP')
          ParentFont = False
        end
        object quadroEntregaMunicipio: TfrxMemoView
          AllowVectorExport = True
          Top = 69.165354330708700000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object quadroEntregaMemo03: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 661.417322834646000000
          Top = 17.007874020000000000
          Width = 83.149606300000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."IE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroEntregaMemo04: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 43.464566930000000000
          Width = 453.543307090000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."XLgr"] [LocalEntrega."Nro"] [LocalEntrega."XCpl"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object quadroEntregaMemo07: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 69.921259840000000000
          Width = 631.181029130000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."XMun"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroEntregaMemo08: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 631.181102360000000000
          Top = 69.921259840000000000
          Width = 28.346459130000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."UF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
      end
      object CanhtoCabecalhoBarra: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 98.267716540000000000
        Top = 147.401670000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 147.401670000000000000
          Top = 37.795275590000000000
          Width = 307.937230000000000000
          Height = 49.133890000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'IDENTIFICA'#199#195'O E ASSINATURA DO RECEBEDOR')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 453.543307090000000000
          Width = 291.023810000000000000
          Height = 37.795256060000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            
              'NF-e N'#186' [Identificacao."NNF"]  S'#233'rie [Identificacao."Serie" #n#0' +
              '00]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Top = 37.795275590000000000
          Width = 145.511811020000000000
          Height = 49.133890000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DO RECEBIMENTO')
          ParentFont = False
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 3.779527560000000000
          Top = 92.708720000000000000
          Width = 744.567410000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
        end
        object Memo104: TfrxMemoView
          AllowVectorExport = True
          Left = 453.543307090000000000
          Top = 37.795275590000000000
          Width = 291.023622050000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
        object BarCode1: TfrxBarCodeView
          AllowVectorExport = True
          Left = 459.212598430000000000
          Top = 43.574830000000000000
          Width = 279.000000000000000000
          Height = 37.795275590000000000
          BarType = bcCode128C
          DataField = 'Id'
          DataSetName = 'Identificacao'
          Frame.Typ = []
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '12345678901234567890123456789012345678901234'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ColorBar = clBlack
        end
        object Memo105: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 453.543307090000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            
              'Recebemos de [Emitente."XNome"] os produtos e/ou servi'#231'os consta' +
              'ntes da Nota '
            'Fiscal Eletr'#244'nica indicada ao lado. '
            '[Parametros."ResumoCanhoto"]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object CanhotoCabecalhoPadrao: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 79.370078740000000000
        Top = 45.354360000000000000
        Width = 744.567410000000000000
        Child = frxReport1.CanhtoCabecalhoBarra
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Width = 641.299630000000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            
              'Recebemos de [Emitente."XNome"] os produtos e/ou servi'#231'os consta' +
              'ntes da Nota Fiscal Eletr'#244'nica indicada ao lado. '
            '[Parametros."ResumoCanhoto"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 145.511811020000000000
          Top = 37.795275590000000000
          Width = 495.118110240000000000
          Height = 30.236240000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'IDENTIFICA'#199#195'O E ASSINATURA DO RECEBEDOR')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 37.795275590000000000
          Width = 145.511811020000000000
          Height = 30.236240000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DO RECEBIMENTO')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 73.811070000000000000
          Width = 744.567410000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 640.629921260000000000
          Width = 102.047212360000000000
          Height = 68.031496060000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'NF-e'
            'N'#186' [Identificacao."NNF"]'
            'S'#233'rie [Identificacao."Serie" #n#000]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object CanhotoRodapeBarra: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826771650000000000
        Top = 2010.709960000000000000
        Visible = False
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Line4: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 4.929190000000060000
          Width = 744.567410000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Top = 13.629870000000000000
          Width = 453.543600000000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            
              'Recebemos de [Emitente."XNome"] os produtos e/ou servi'#231'os consta' +
              'ntes da Nota '
            'Fiscal Eletr'#244'nica indicada ao lado. '
            '[Parametros."ResumoCanhoto"]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 143.622047244094000000
          Top = 51.425145590000000000
          Width = 309.921460000000000000
          Height = 49.133890000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'IDENTIFICA'#199#195'O E ASSINATURA DO RECEBEDOR')
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Top = 51.425145590000000000
          Width = 143.622140000000000000
          Height = 49.133890000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DO RECEBIMENTO')
          ParentFont = False
        end
        object Memo106: TfrxMemoView
          AllowVectorExport = True
          Left = 453.543307086614000000
          Top = 13.968460000000000000
          Width = 291.023810000000000000
          Height = 37.795256060000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            
              'NF-e N'#186' [Identificacao."NNF"]  S'#233'rie [Identificacao."Serie" #n#0' +
              '00]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo107: TfrxMemoView
          AllowVectorExport = True
          Left = 453.543307086614000000
          Top = 51.322820000000000000
          Width = 291.023602520000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
        object BarCode2: TfrxBarCodeView
          AllowVectorExport = True
          Left = 461.102362204724000000
          Top = 55.543290000000000000
          Width = 279.000000000000000000
          Height = 37.795275590000000000
          BarType = bcCode128C
          DataField = 'Id'
          DataSetName = 'Identificacao'
          Frame.Typ = []
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '12345678901234567890123456789012345678901234'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ColorBar = clBlack
        end
      end
      object Pagamentos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456692910000000000
        Top = 1065.827460000000000000
        Width = 744.567410000000000000
        Columns = 5
        ColumnWidth = 148.913385826772000000
        DataSetName = 'Pagamento'
        RowCount = 0
        object Shape2: TfrxShapeView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 26.456692910000000000
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
        end
        object Memo181: TfrxMemoView
          AllowVectorExport = True
          Width = 148.913385830000000000
          Height = 26.456685590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            'Descri'#231#227'o'
            'Valor')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo183: TfrxMemoView
          AllowVectorExport = True
          Left = 49.133890000000000000
          Width = 3.779530000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          LineSpacing = 3.000000000000000000
          Memo.UTF8W = (
            ':'
            ':')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo185: TfrxMemoView
          AllowVectorExport = True
          Left = 52.913420000000000000
          Width = 94.488250000000000000
          Height = 12.472440940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Pagamento."tPag"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo188: TfrxMemoView
          AllowVectorExport = True
          Left = 52.913420000000000000
          Top = 13.606291890000000000
          Width = 94.488250000000000000
          Height = 12.472440940000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Pagamento."vPag"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PagamentosHeader: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.007874020000000000
        Top = 1024.252630000000000000
        Width = 744.567410000000000000
        Condition = 'Length(<Pagamento."tPag">) > 0'
        ReprintOnNewPage = True
        object Memo191: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'PAGAMENTOS')
          ParentFont = False
          VAlign = vaBottom
        end
      end
    end
  end
  object fdmtbMSG_FISCAIS: TFDMemTable
    FieldOptions.UpdatePersistent = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 608
    Top = 41
    object fdmtbMSG_FISCAISMSG_ID: TIntegerField
      FieldName = 'MSG_ID'
    end
    object fdmtbMSG_FISCAISMSG_MENSAGEM: TStringField
      DisplayWidth = 2000
      FieldName = 'MSG_MENSAGEM'
      Size = 2000
    end
  end
  object fdqryRECEBIMENTO_ESPECIE: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_especie_moeda,'
      '    tb_especie_moeda.esp_sequencia,'
      '    tb_especie_moeda.esp_descricao, '
      
        '    sum((coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_rec' +
        'ebimento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_' +
        'valor_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo' +
        ', 0))) as VALOR_DOCUMENTO'
      'from tb_recebimento'
      
        '   left outer join tb_especie_moeda on (tb_recebimento.rec_espec' +
        'ie_moeda = tb_especie_moeda.esp_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_nota_fiscal = :rec_nota_fiscal)'
      '   and '
      '      (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   )'
      'group by tb_recebimento.rec_especie_moeda,'
      '         tb_especie_moeda.esp_sequencia,'
      '         tb_especie_moeda.esp_descricao'
      ''
      
        'order by tb_especie_moeda.esp_sequencia, tb_especie_moeda.esp_de' +
        'scricao')
    Left = 860
    Top = 42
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
      end>
    object fdqryRECEBIMENTO_ESPECIEREC_ESPECIE_MOEDA: TIntegerField
      FieldName = 'REC_ESPECIE_MOEDA'
      Origin = 'REC_ESPECIE_MOEDA'
    end
    object fdqryRECEBIMENTO_ESPECIEESP_SEQUENCIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'ESP_SEQUENCIA'
      Origin = 'ESP_SEQUENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRECEBIMENTO_ESPECIEESP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ESP_DESCRICAO'
      Origin = 'ESP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryRECEBIMENTO_ESPECIEVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object ACBrNFeDANFCEFR: TACBrNFeDANFCEFR
    Sistema = 'C'#243'digo UP'
    MargemInferior = 8.000000000000000000
    MargemSuperior = 8.000000000000000000
    MargemEsquerda = 6.000000000000000000
    MargemDireita = 5.099999999999999000
    ExpandeLogoMarcaConfig.Altura = 0
    ExpandeLogoMarcaConfig.Esquerda = 0
    ExpandeLogoMarcaConfig.Topo = 0
    ExpandeLogoMarcaConfig.Largura = 0
    ExpandeLogoMarcaConfig.Dimensionar = False
    ExpandeLogoMarcaConfig.Esticar = True
    CasasDecimais.Formato = tdetInteger
    CasasDecimais.qCom = 3
    CasasDecimais.vUnCom = 2
    CasasDecimais.MaskqCom = ',0.00##'
    CasasDecimais.MaskvUnCom = ',0.00'
    CasasDecimais.Aliquota = 2
    CasasDecimais.MaskAliquota = ',0.00'
    ACBrNFe = ACBrNFeNota
    TipoDANFE = tiNFCe
    ImprimeQRCodeLateral = True
    FormularioContinuo = True
    BorderIcon = [biSystemMenu, biMinimize, biMaximize]
    ThreadSafe = False
    Left = 168
    Top = 312
  end
  object fdqryTB_NOTA_FISCAL_ITEM_DI: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item_di.nfdi_empresa,'
      '    tb_nota_fiscal_item_di.nfdi_nota_fiscal,'
      '    tb_nota_fiscal_item_di.nfdi_item,'
      '    tb_nota_fiscal_item_di.nfdi_numero,'
      '    tb_nota_fiscal_item_di.nfdi_dt_di,'
      '    tb_nota_fiscal_item_di.nfdi_local_desemb,'
      '    tb_nota_fiscal_item_di.nfdi_uf_desemb,'
      '    tb_nota_fiscal_item_di.nfdi_dt_desemb,'
      '    tb_nota_fiscal_item_di.nfdi_via_transp,'
      '    tb_nota_fiscal_item_di.nfdi_valor_afrmm,'
      '    tb_nota_fiscal_item_di.nfdi_intermedio,'
      '    tb_nota_fiscal_item_di.nfdi_cnpj_adq,'
      '    tb_nota_fiscal_item_di.nfdi_uf_adq,'
      '    tb_nota_fiscal_item_di.nfdi_exportador,'
      '    tb_nota_fiscal_item_di.nfdi_adicao,'
      '    tb_nota_fiscal_item_di.nfdi_cod_fabricante,'
      '    tb_nota_fiscal_item_di.nfdi_valor_desc,'
      '    tb_nota_fiscal_item_di.nfdi_drawback'
      'from tb_nota_fiscal_item_di'
      'where '
      '   ('
      '      (tb_nota_fiscal_item_di.nfdi_empresa = :nfdi_empresa)'
      '   and '
      
        '      (tb_nota_fiscal_item_di.nfdi_nota_fiscal = :nfdi_nota_fisc' +
        'al)'
      '   and '
      '      (tb_nota_fiscal_item_di.nfdi_item = :nfdi_item)'
      '   )')
    Left = 304
    Top = 214
    ParamData = <
      item
        Name = 'NFDI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'NFDI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end
      item
        Name = 'NFDI_ITEM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EMPRESA: TIntegerField
      FieldName = 'NFDI_EMPRESA'
      Origin = 'NFDI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'NFDI_NOTA_FISCAL'
      Origin = 'NFDI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ITEM: TIntegerField
      DisplayLabel = 'Item'
      FieldName = 'NFDI_ITEM'
      Origin = 'NFDI_ITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NUMERO: TStringField
      DisplayLabel = 'N'#250'meroDI'
      FieldName = 'NFDI_NUMERO'
      Origin = 'NFDI_NUMERO'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DT_DI: TDateField
      DisplayLabel = 'Data DI'
      FieldName = 'NFDI_DT_DI'
      Origin = 'NFDI_DT_DI'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_LOCAL_DESEMB: TStringField
      DisplayLabel = 'Local Desembarque'
      FieldName = 'NFDI_LOCAL_DESEMB'
      Origin = 'NFDI_LOCAL_DESEMB'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DT_DESEMB: TDateField
      DisplayLabel = 'Data Desembarque'
      FieldName = 'NFDI_DT_DESEMB'
      Origin = 'NFDI_DT_DESEMB'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VIA_TRANSP: TIntegerField
      DisplayLabel = 'Via de Transporte'
      FieldName = 'NFDI_VIA_TRANSP'
      Origin = 'NFDI_VIA_TRANSP'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VALOR_AFRMM: TBCDField
      DisplayLabel = 'Valor AFRMM'
      FieldName = 'NFDI_VALOR_AFRMM'
      Origin = 'NFDI_VALOR_AFRMM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_INTERMEDIO: TIntegerField
      DisplayLabel = 'Interm'#233'dio'
      FieldName = 'NFDI_INTERMEDIO'
      Origin = 'NFDI_INTERMEDIO'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_CNPJ_ADQ: TStringField
      DisplayLabel = 'CNPJ Adquirente'
      FieldName = 'NFDI_CNPJ_ADQ'
      Origin = 'NFDI_CNPJ_ADQ'
      Size = 14
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_UF_ADQ: TStringField
      DisplayLabel = 'UF Adquirente'
      FieldName = 'NFDI_UF_ADQ'
      Origin = 'NFDI_UF_ADQ'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EXPORTADOR: TStringField
      DisplayLabel = 'C'#243'digo Exportador'
      FieldName = 'NFDI_EXPORTADOR'
      Origin = 'NFDI_EXPORTADOR'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ADICAO: TIntegerField
      DisplayLabel = 'Adi'#231#227'o'
      FieldName = 'NFDI_ADICAO'
      Origin = 'NFDI_ADICAO'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_COD_FABRICANTE: TStringField
      DisplayLabel = 'C'#243'digo Fabricante'
      FieldName = 'NFDI_COD_FABRICANTE'
      Origin = 'NFDI_COD_FABRICANTE'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VALOR_DESC: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'NFDI_VALOR_DESC'
      Origin = 'NFDI_VALOR_DESC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DRAWBACK: TStringField
      DisplayLabel = 'Drawback'
      FieldName = 'NFDI_DRAWBACK'
      Origin = 'NFDI_DRAWBACK'
      Size = 11
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_UF_DESEMB: TStringField
      DisplayLabel = 'UF Desembarque'
      FieldName = 'NFDI_UF_DESEMB'
      Origin = 'NFDI_UF_DESEMB'
      Size = 2
    end
  end
  object fdmtbLOTES: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 728
    Top = 41
    object fdmtbLOTESITEM: TIntegerField
      FieldName = 'ITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdmtbLOTESQUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbLOTESLOTE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Lote'
      FieldName = 'LOTE'
      Origin = 'LOTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 50
    end
    object fdmtbLOTESLOT_VALIDADE: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Validade'
      FieldName = 'VALIDADE'
      Origin = 'LOT_VALIDADE'
      ProviderFlags = []
    end
    object fdmtbLOTESFABRICACAO: TDateField
      FieldName = 'FABRICACAO'
    end
    object fdmtbLOTESSERIE_CANO: TStringField
      FieldName = 'SERIE_CANO'
      Size = 15
    end
  end
  object fdqryLISTA_LOTES: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_lote_prod_mov.*,'
      '    tb_lote_produto.*,'
      '    fornecedor.pes_rsocial_nome as for_nome,'
      '    tb_pessoa.pes_rsocial_nome'
      'from tb_lote_prod_mov'
      
        '   left outer join tb_lote_produto on (tb_lote_prod_mov.lmov_lot' +
        'e = tb_lote_produto.lot_id)'
      
        '   left outer join tb_pessoa fornecedor on (tb_lote_produto.lot_' +
        'fornecedor = fornecedor.pes_id)'
      
        '   left outer join tb_pessoa on (tb_lote_prod_mov.lmov_pessoa = ' +
        'tb_pessoa.pes_id)'
      'where '
      '   ('
      '      (tb_lote_prod_mov.lmov_empresa = :lmov_empresa)'
      '      and'
      '      (tb_lote_prod_mov.lmov_origem = :lmov_Origem)'
      '      and'
      '      (tb_lote_prod_mov.lmov_id_origem = :lmov_id_origem)'
      '   )'
      'order by tb_lote_produto.lot_produto, '
      '              tb_lote_prod_mov.lmov_un,'
      '              tb_lote_prod_mov.lmov_sequencia')
    Left = 632
    Top = 128
    ParamData = <
      item
        Name = 'LMOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LMOV_ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'LMOV_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_LOTESLMOV_LOTE: TIntegerField
      DisplayLabel = 'Lote'
      FieldName = 'LMOV_LOTE'
      Origin = 'LMOV_LOTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LOTESLMOV_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequencia'
      FieldName = 'LMOV_SEQUENCIA'
      Origin = 'LMOV_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LOTESLMOV_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'LMOV_EMPRESA'
      Origin = 'LMOV_EMPRESA'
    end
    object fdqryLISTA_LOTESLMOV_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'LMOV_TIPO'
      Origin = 'LMOV_TIPO'
      Size = 3
    end
    object fdqryLISTA_LOTESLMOV_DT_MOVIMENTO: TDateField
      DisplayLabel = 'Dt. Movimento'
      FieldName = 'LMOV_DT_MOVIMENTO'
      Origin = 'LMOV_DT_MOVIMENTO'
    end
    object fdqryLISTA_LOTESLMOV_UN: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'LMOV_UN'
      Origin = 'LMOV_UN'
      Size = 6
    end
    object fdqryLISTA_LOTESLMOV_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'LMOV_FATOR_CONVERSAO'
      Origin = 'LMOV_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_LOTESLMOV_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'LMOV_QTDE_CONVERSAO'
      Origin = 'LMOV_QTDE_CONVERSAO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_LOTESLMOV_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'LMOV_QTDE_ESTOQUE'
      Origin = 'LMOV_QTDE_ESTOQUE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_LOTESLMOV_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'LMOV_QUANTIDADE'
      Origin = 'LMOV_QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_LOTESLMOV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'LMOV_ORIGEM'
      Origin = 'LMOV_ORIGEM'
      Size = 10
    end
    object fdqryLISTA_LOTESLMOV_ID_ORIGEM: TIntegerField
      DisplayLabel = 'Id. Origem'
      FieldName = 'LMOV_ID_ORIGEM'
      Origin = 'LMOV_ID_ORIGEM'
    end
    object fdqryLISTA_LOTESLMOV_ORIGEM_ITEM: TIntegerField
      DisplayLabel = 'Origem Item'
      FieldName = 'LMOV_ORIGEM_ITEM'
      Origin = 'LMOV_ORIGEM_ITEM'
    end
    object fdqryLISTA_LOTESLMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'LMOV_USUARIO'
      Origin = 'LMOV_USUARIO'
    end
    object fdqryLISTA_LOTESLMOV_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'LMOV_HISTORICO'
      Origin = 'LMOV_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_LOTESLMOV_PESSOA: TIntegerField
      DisplayLabel = 'Pessoa'
      FieldName = 'LMOV_PESSOA'
      Origin = 'LMOV_PESSOA'
    end
    object fdqryLISTA_LOTESLOT_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'ID. Lote'
      FieldName = 'LOT_ID'
      Origin = 'LOT_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'LOT_EMPRESA'
      Origin = 'LOT_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'ID. Produto'
      FieldName = 'LOT_PRODUTO'
      Origin = 'LOT_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fornecedor'
      FieldName = 'LOT_FORNECEDOR'
      Origin = 'LOT_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Origem'
      FieldName = 'LOT_ORIGEM'
      Origin = 'LOT_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_LOTESLOT_ID_ORIGEM: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Id. Origem'
      FieldName = 'LOT_ID_ORIGEM'
      Origin = 'LOT_ID_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_USUARIO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'LOT_USUARIO'
      Origin = 'LOT_USUARIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_DT_LANCAMENTO: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'LOT_DT_LANCAMENTO'
      Origin = 'LOT_DT_LANCAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status '
      FieldName = 'LOT_STATUS'
      Origin = 'LOT_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_LOTESLOT_QTDE_ESTOQUE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'LOT_QTDE_ESTOQUE'
      Origin = 'LOT_QTDE_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_LOTESLOT_LOTE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Lote'
      FieldName = 'LOT_LOTE'
      Origin = 'LOT_LOTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_LOTESLOT_VALIDADE: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Validade'
      FieldName = 'LOT_VALIDADE'
      Origin = 'LOT_VALIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESFOR_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'FOR_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_LOTESPES_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Pessoa'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_LOTESLMOV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'LMOV_DT_LANCAMENTO'
      Origin = 'LMOV_DT_LANCAMENTO'
    end
    object fdqryLISTA_LOTESLOT_QUARENTENA_ATE: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'LOT_QUARENTENA_ATE'
      Origin = 'LOT_QUARENTENA_ATE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_QUARENTENA_LIBERADA: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'LOT_QUARENTENA_LIBERADA'
      Origin = 'LOT_QUARENTENA_LIBERADA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_QUARENTENA_LIBERADA_USU: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'LOT_QUARENTENA_LIBERADA_USU'
      Origin = 'LOT_QUARENTENA_LIBERADA_USU'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_SERIE_CANO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'LOT_SERIE_CANO'
      Origin = 'LOT_SERIE_CANO'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
  end
  object fdqryLISTA_NOTA_FISCAL_FIN: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_especie_moeda.esp_sigla,'
      '    tb_especie_moeda.esp_descricao,'
      '   tb_especie_moeda.esp_forma_pag_nf,'
      '   tb_especie_moeda.ESP_IND_PAG,'
      ''
      '    tb_nota_fiscal_fin.*'
      'from tb_nota_fiscal_fin'
      
        '   left outer join tb_especie_moeda on (tb_nota_fiscal_fin.nff_e' +
        'specie_moeda = tb_especie_moeda.esp_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_fin.nff_empresa = :nff_empresa)'
      '   and '
      '      (tb_nota_fiscal_fin.nff_nota_fiscal = :nff_nota_fiscal)'
      '   )'
      
        '   order by tb_nota_fiscal_fin.NFF_DT_VECTO, tb_nota_fiscal_fin.' +
        'nff_sequencia'
      '')
    Left = 664
    Top = 214
    ParamData = <
      item
        Name = 'NFF_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFF_NOTA_FISCAL'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_FISCAL_FINESP_SIGLA: TStringField
      FieldName = 'ESP_SIGLA'
      Origin = 'ESP_SIGLA'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_FINESP_DESCRICAO: TStringField
      DisplayLabel = 'Tipo Documento'
      FieldName = 'ESP_DESCRICAO'
      Origin = 'ESP_DESCRICAO'
      Size = 50
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_EMPRESA: TIntegerField
      FieldName = 'NFF_EMPRESA'
      Origin = 'NFF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_NOTA_FISCAL: TIntegerField
      FieldName = 'NFF_NOTA_FISCAL'
      Origin = 'NFF_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'NFF_SEQUENCIA'
      Origin = 'NFF_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_ESPECIE_MOEDA: TIntegerField
      FieldName = 'NFF_ESPECIE_MOEDA'
      Origin = 'NFF_ESPECIE_MOEDA'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR: TBCDField
      Alignment = taLeftJustify
      DisplayLabel = 'Valor'
      FieldName = 'NFF_VALOR'
      Origin = 'NFF_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_TROCO: TBCDField
      DisplayLabel = 'Troco'
      FieldName = 'NFF_TROCO'
      Origin = 'NFF_TROCO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR_VENDA: TBCDField
      DisplayLabel = 'Valor Venda'
      FieldName = 'NFF_VALOR_VENDA'
      Origin = 'NFF_VALOR_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'NFF_DT_EMISSAO'
      Origin = 'NFF_DT_EMISSAO'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_DT_VECTO: TDateField
      DisplayLabel = 'Dt. Vecto'
      FieldName = 'NFF_DT_VECTO'
      Origin = 'NFF_DT_VECTO'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_USUARIO: TIntegerField
      FieldName = 'NFF_USUARIO'
      Origin = 'NFF_USUARIO'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NFF_DT_LANCAMENTO'
      Origin = 'NFF_DT_LANCAMENTO'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_MOVIMENTAR: TStringField
      FieldName = 'NFF_MOVIMENTAR'
      Origin = 'NFF_MOVIMENTAR'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_CAIXA: TIntegerField
      FieldName = 'NFF_CAIXA'
      Origin = 'NFF_CAIXA'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_INTEGRACAO: TIntegerField
      FieldName = 'NFF_INTEGRACAO'
      Origin = 'NFF_INTEGRACAO'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_CNPJ_CREDENCIADORA: TStringField
      FieldName = 'NFF_CNPJ_CREDENCIADORA'
      Origin = 'NFF_CNPJ_CREDENCIADORA'
      Size = 14
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_BANDEIRA: TStringField
      FieldName = 'NFF_BANDEIRA'
      Origin = 'NFF_BANDEIRA'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_CREDENCIADORA: TStringField
      FieldName = 'NFF_CREDENCIADORA'
      Origin = 'NFF_CREDENCIADORA'
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'NFF_DOCUMENTO'
      Origin = 'NFF_DOCUMENTO'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_PARCELA: TStringField
      DisplayLabel = 'Parcela'
      FieldName = 'NFF_PARCELA'
      Origin = 'NFF_PARCELA'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_NR_PARCELAS: TIntegerField
      DisplayLabel = 'Nr. Parcelas'
      FieldName = 'NFF_NR_PARCELAS'
      Origin = 'NFF_NR_PARCELAS'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_TEF: TStringField
      FieldName = 'NFF_TEF'
      Origin = 'NFF_TEF'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_ID_MOVIMENTO: TIntegerField
      FieldName = 'NFF_ID_MOVIMENTO'
      Origin = 'NFF_ID_MOVIMENTO'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_ADM_CARTAO: TIntegerField
      FieldName = 'NFF_ADM_CARTAO'
      Origin = 'NFF_ADM_CARTAO'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'NFF_TIPO'
      Origin = 'NFF_TIPO'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_SEM_BX_ADM: TStringField
      FieldName = 'NFF_SEM_BX_ADM'
      Origin = 'NFF_SEM_BX_ADM'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_CONTA: TIntegerField
      FieldName = 'NFF_CONTA'
      Origin = 'NFF_CONTA'
    end
    object fdqryLISTA_NOTA_FISCAL_FINESP_FORMA_PAG_NF: TIntegerField
      FieldName = 'ESP_FORMA_PAG_NF'
      Origin = 'ESP_FORMA_PAG_NF'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_TEF_NSU: TStringField
      FieldName = 'NFF_TEF_NSU'
      Origin = 'NFF_TEF_NSU'
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_FINESP_IND_PAG: TIntegerField
      FieldName = 'ESP_IND_PAG'
      Origin = 'ESP_IND_PAG'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_PIX: TIntegerField
      FieldName = 'NFF_PIX'
      Origin = 'NFF_PIX'
    end
    object fdqryLISTA_NOTA_FISCAL_FINNFF_CODIGO_AUT: TStringField
      FieldName = 'NFF_CODIGO_AUT'
      Origin = 'NFF_CODIGO_AUT'
      Size = 200
    end
  end
  object fdqryTB_NOTA_FISCAL_LOCAL: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_local.*'
      'from tb_nota_fiscal_local'
      'where '
      '   ('
      '      (tb_nota_fiscal_local.nfl_empresa = :nfl_empresa)'
      '   and '
      '      (tb_nota_fiscal_local.nfl_id = :nfl_id)'
      '   )')
    Left = 488
    Top = 214
    ParamData = <
      item
        Name = 'NFL_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFL_ID'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_FISCAL_LOCALNFL_EMPRESA: TIntegerField
      FieldName = 'NFL_EMPRESA'
      Origin = 'NFL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_ID: TIntegerField
      FieldName = 'NFL_ID'
      Origin = 'NFL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_NOME: TStringField
      DisplayLabel = 'Nome Recebedor / Expedidor'
      FieldName = 'NFL_NOME'
      Origin = 'NFL_NOME'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'NFL_CNPJ_CPF'
      Origin = 'NFL_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_LOGRADOURO: TStringField
      DisplayLabel = 'Logradouro'
      FieldName = 'NFL_LOGRADOURO'
      Origin = 'NFL_LOGRADOURO'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NFL_NUMERO'
      Origin = 'NFL_NUMERO'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'NFL_COMPLEMENTO'
      Origin = 'NFL_COMPLEMENTO'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'NFL_BAIRRO'
      Origin = 'NFL_BAIRRO'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_COD_MUNICIPIO: TIntegerField
      DisplayLabel = 'C'#243'digo Munic'#237'pio'
      FieldName = 'NFL_COD_MUNICIPIO'
      Origin = 'NFL_COD_MUNICIPIO'
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'NFL_CIDADE'
      Origin = 'NFL_CIDADE'
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_CIDADE_NOME: TStringField
      DisplayLabel = 'Nome Cidade'
      FieldName = 'NFL_CIDADE_NOME'
      Origin = 'NFL_CIDADE_NOME'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'NFL_UF'
      Origin = 'NFL_UF'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_CEP: TStringField
      DisplayLabel = 'Cep'
      FieldName = 'NFL_CEP'
      Origin = 'NFL_CEP'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_PAIS: TIntegerField
      DisplayLabel = 'Pa'#237's'
      FieldName = 'NFL_PAIS'
      Origin = 'NFL_PAIS'
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_PAIS_NOME: TStringField
      DisplayLabel = 'Nome Pa'#237's'
      FieldName = 'NFL_PAIS_NOME'
      Origin = 'NFL_PAIS_NOME'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'NFL_TELEFONE'
      Origin = 'NFL_TELEFONE'
      Size = 14
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_EMAIL: TStringField
      DisplayLabel = 'E-mail'
      FieldName = 'NFL_EMAIL'
      Origin = 'NFL_EMAIL'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_LOCALNFL_IE: TStringField
      DisplayLabel = 'Insc. Estadual'
      FieldName = 'NFL_IE'
      Origin = 'NFL_IE'
      Size = 14
    end
  end
  object fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item_comb_origem.*,'
      '    tb_estado.est_sigla'
      'from tb_nota_fiscal_item_comb_origem'
      
        'left outer join tb_estado on (tb_estado.est_id = tb_nota_fiscal_' +
        'item_comb_origem.nfco_cod_uf)'
      'where '
      '   ('
      
        '      (tb_nota_fiscal_item_comb_origem.nfco_empresa = :nfco_empr' +
        'esa)'
      '   and '
      
        '      (tb_nota_fiscal_item_comb_origem.nfco_nota_fiscal = :nfco_' +
        'nota_fiscal)'
      '   and '
      '      (tb_nota_fiscal_item_comb_origem.nfco_item = :nfco_item)'
      '   )'
      'order by  tb_estado.est_sigla')
    Left = 664
    Top = 272
    ParamData = <
      item
        Name = 'NFCO_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFCO_NOTA_FISCAL'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'NFCO_ITEM'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEMNFCO_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'NFCO_EMPRESA'
      Origin = 'NFCO_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEMNFCO_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'NFCO_NOTA_FISCAL'
      Origin = 'NFCO_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEMNFCO_ITEM: TIntegerField
      DisplayLabel = 'Item'
      FieldName = 'NFCO_ITEM'
      Origin = 'NFCO_ITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEMNFCO_COD_UF: TIntegerField
      DisplayLabel = 'Estado'
      FieldName = 'NFCO_COD_UF'
      Origin = 'NFCO_COD_UF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEMNFCO_ORIGEM: TIntegerField
      DisplayLabel = 'Origem'
      FieldName = 'NFCO_ORIGEM'
      Origin = 'NFCO_ORIGEM'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEMNFCO_PERC_ORIGEM: TFMTBCDField
      FieldName = 'NFCO_PERC_ORIGEM'
      Origin = 'NFCO_PERC_ORIGEM'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEMEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object fdtransNFE: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 760
    Top = 440
  end
end
