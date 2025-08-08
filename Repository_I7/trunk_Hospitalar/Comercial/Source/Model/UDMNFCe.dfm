object DMNFCe: TDMNFCe
  OldCreateOrder = False
  Height = 543
  Width = 1241
  object ACBrMail: TACBrMail
    Host = '127.0.0.1'
    Port = '25'
    SetSSL = False
    SetTLS = False
    Attempts = 3
    DefaultCharset = UTF_8
    IDECharset = CP1252
    Left = 53
    Top = 161
  end
  object ACBrNFeDANFEFast: TACBrNFeDANFEFR
    PathPDF = 'C:\Program Files (x86)\Embarcadero\RAD Studio\12.0\bin\'
    Sistema = 'Desenvolvido por Parmasoft LTDA (32)3532-7797'
    MargemInferior = 0.800000000000000000
    MargemSuperior = 0.800000000000000000
    MargemEsquerda = 0.600000000000000000
    MargemDireita = 0.510000000000000000
    CasasDecimais.Formato = tdetInteger
    CasasDecimais.qCom = 2
    CasasDecimais.vUnCom = 2
    CasasDecimais.MaskqCom = ',0.00'
    CasasDecimais.MaskvUnCom = ',0.00'
    ACBrNFe = ACBrNFe
    TipoDANFE = tiSemGeracao
    FormularioContinuo = True
    EspessuraBorda = 1
    ExpandirDadosAdicionaisAuto = True
    IncorporarBackgroundPdf = True
    IncorporarFontesPdf = True
    BorderIcon = [biSystemMenu, biMinimize, biMaximize]
    Left = 53
    Top = 113
  end
  object ACBrPosPrinter: TACBrPosPrinter
    Modelo = ppEscPosEpson
    Porta = 'COM9'
    EspacoEntreLinhas = 30
    ConfigBarras.MostrarCodigo = False
    ConfigBarras.LarguraLinha = 0
    ConfigBarras.Altura = 0
    ConfigBarras.Margem = 0
    ConfigQRCode.Tipo = 2
    ConfigQRCode.LarguraModulo = 4
    ConfigQRCode.ErrorLevel = 0
    LinhasEntreCupons = 5
    Left = 53
    Top = 307
  end
  object ACBrNFeDANFeESCPOS: TACBrNFeDANFeESCPOS
    Sistema = 'Projeto ACBr - www.projetoacbr.com.br'
    MargemInferior = 0.800000000000000000
    MargemSuperior = 0.800000000000000000
    MargemEsquerda = 0.600000000000000000
    MargemDireita = 0.510000000000000000
    CasasDecimais.Formato = tdetInteger
    CasasDecimais.qCom = 4
    CasasDecimais.vUnCom = 4
    CasasDecimais.MaskqCom = '###,###,###,##0.00'
    CasasDecimais.MaskvUnCom = '###,###,###,##0.00'
    TipoDANFE = tiSemGeracao
    PosPrinter = ACBrPosPrinter
    Left = 53
    Top = 209
  end
  object fdtrnsNFCe: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 53
    Top = 16
  end
  object dsLISTA_NFCE: TDataSource
    DataSet = fdqryLISTA_NFCE
    Left = 311
    Top = 65
  end
  object fdqryLISTA_NFCE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_nfce.nf_selecionado,'
      '    tb_nfce.nf_empresa,'
      '    tb_nfce.nf_id,'
      '    tb_nfce.nf_serie,'
      '    tb_nfce.nf_numero,'
      '    tb_nfce.nf_dt_emissao,'
      '    tb_nfce.nf_dt_lancamento,'
      '    tb_nfce.nf_cliente,'
      '    tb_nfce.nf_volume,'
      '    tb_nfce.nf_valor_total,'
      '    tb_nfce_nfe.nfe_caminho_pdf,'
      '    tb_nfce_nfe.nfe_caminho_xml,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_email,'
      '    tb_nfce.nf_status'
      'from tb_nfce'
      
        '   left outer join tb_cliente on (tb_nfce.nf_empresa = tb_client' +
        'e.cli_empresa) and (tb_nfce.nf_cliente = tb_cliente.cli_id)'
      
        '   left outer join tb_nfce_nfe on (tb_nfce.nf_empresa = tb_nfce_' +
        'nfe.nfe_empresa) and (tb_nfce.nf_id = tb_nfce_nfe.nfe_notafiscal' +
        ')'
      'where'
      '   ('
      '      (tb_nfce.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_nfce.nf_dt_emissao = :nf_dt_emissao)'
      '   and'
      '      (tb_nfce.nf_serie = :nf_serie)'
      '   )'
      'order by tb_nfce.nf_id desc')
    Left = 311
    Top = 16
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NF_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'NF_SERIE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NFCENF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCENF_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_NFCENF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCENF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryLISTA_NFCENF_NUMERO: TIntegerField
      DisplayLabel = 'N'#186' NFC-e'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryLISTA_NFCENF_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryLISTA_NFCENF_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryLISTA_NFCENF_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryLISTA_NFCENF_VOLUME: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryLISTA_NFCENF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor NFC-e'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCENFE_CAMINHO_PDF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caminho PDF'
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NFCENFE_CAMINHO_XML: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caminho XML'
      FieldName = 'NFE_CAMINHO_XML'
      Origin = 'NFE_CAMINHO_XML'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NFCECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NFCENF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryLISTA_NFCECLI_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 50
    end
  end
  object fdqryTB_NFCE_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_nfce_conf.empn_empresa,'
      '    tb_nfce_conf.empn_serie,'
      '    tb_nfce_conf.empn_geral_forma_emissao,'
      '    tb_nfce_conf.empn_geral_logo,'
      '    tb_nfce_conf.empn_geral_salvar_resposta,'
      '    tb_nfce_conf.empn_geral_arquivos_resposta,'
      '    tb_nfce_conf.empn_geral_arquivos_schema,'
      '    tb_nfce_conf.empn_certificado_caminho,'
      '    tb_nfce_conf.empn_id_csc,'
      '    tb_nfce_conf.empn_csc,'
      '    tb_nfce_conf.empn_ws_uf,'
      '    tb_nfce_conf.empn_ws_ambiente,'
      '    tb_nfce_conf.empn_ws_proxy_host,'
      '    tb_nfce_conf.empn_ws_proxy_porta,'
      '    tb_nfce_conf.empn_ws_proxy_usuario,'
      '    tb_nfce_conf.empn_ws_proxy_senha,'
      '    tb_nfce_conf.empn_ws_ssl_type,'
      '    tb_nfce_conf.empn_dt_hr_cont,'
      '    tb_nfce_conf.empn_motivo_cont,'
      '    tb_nfce_conf.empn_ultimo_nsu,'
      '    tb_nfce_conf.empn_caminho_xml_recebido,'
      '    tb_nfce_conf.empn_icms_partilha_uf_dest,'
      '    tb_nfce_conf.empn_nfe_nr_vias,'
      '    tb_nfce_conf.empn_nfe_preview,'
      '    tb_nfce_conf.empn_email_host,'
      '    tb_nfce_conf.empn_email_porta,'
      '    tb_nfce_conf.empn_email_usuario,'
      '    tb_nfce_conf.empn_email_senha,'
      '    tb_nfce_conf.empn_email_assunto,'
      '    tb_nfce_conf.empn_email_ssl,'
      '    tb_nfce_conf.empn_email_tsl,'
      '    tb_nfce_conf.empn_email_confirma,'
      '    tb_nfce_conf.empn_email_thread,'
      '    tb_nfce_conf.empn_campos_fat_obrig,'
      '    tb_nfce_conf.empn_descricao,'
      '    tb_nfce_conf.empn_status,'
      '    tb_nfce_conf.empn_data_cadastro,'
      '    tb_nfce_conf.empn_bal_modelo,'
      '    tb_nfce_conf.empn_bal_porta,'
      '    tb_nfce_conf.empn_bal_velocidade,'
      '    tb_nfce_conf.empn_bal_data,'
      '    tb_nfce_conf.empn_bal_parity,'
      '    tb_nfce_conf.empn_bal_stop,'
      '    tb_nfce_conf.empn_bal_handshake,'
      '    tb_nfce_conf.empn_bal_time_out,'
      '    tb_nfce_conf.empn_bal_monitorar,'
      '    tb_nfce_conf.empn_bal_codigo,'
      '    tb_nfce_conf.empn_bal_inicio,'
      '    tb_nfce_conf.empn_bal_tamanho,'
      '    tb_nfce_conf.empn_bal_truncar_balanca,'
      '    tb_nfce_conf.empn_bal_busca_peso,'
      '    tb_nfce_conf.empn_id,'
      '    tb_nfce_conf.empn_codigo_consumidor,'
      '    tb_nfce_conf.empn_qtde_max_inteiro,'
      '    tb_nfce_conf.empn_qtde_max_fracionado,'
      '    tb_nfce_conf.empn_caminho_imagens,'
      '    tb_nfce_conf.empn_nome_impressora,'
      '    tb_nfce_conf.empn_modelo_impressora,'
      '    tb_nfce_conf.empn_vender_estoque_negativo'
      'from tb_nfce_conf'
      'where '
      '   ('
      '      (tb_nfce_conf.empn_empresa = :empn_empresa)'
      '   and '
      '      (tb_nfce_conf.empn_serie = :empn_serie)'
      '   )')
    Left = 183
    Top = 113
    ParamData = <
      item
        Name = 'EMPN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EMPN_SERIE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NFCE_CONFEMPN_EMPRESA: TIntegerField
      FieldName = 'EMPN_EMPRESA'
      Origin = 'EMPN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCE_CONFEMPN_SERIE: TIntegerField
      FieldName = 'EMPN_SERIE'
      Origin = 'EMPN_SERIE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCE_CONFEMPN_GERAL_FORMA_EMISSAO: TIntegerField
      FieldName = 'EMPN_GERAL_FORMA_EMISSAO'
      Origin = 'EMPN_GERAL_FORMA_EMISSAO'
    end
    object fdqryTB_NFCE_CONFEMPN_GERAL_LOGO: TStringField
      FieldName = 'EMPN_GERAL_LOGO'
      Origin = 'EMPN_GERAL_LOGO'
      Size = 100
    end
    object fdqryTB_NFCE_CONFEMPN_GERAL_SALVAR_RESPOSTA: TStringField
      FieldName = 'EMPN_GERAL_SALVAR_RESPOSTA'
      Origin = 'EMPN_GERAL_SALVAR_RESPOSTA'
      Size = 1
    end
    object fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA: TStringField
      FieldName = 'EMPN_GERAL_ARQUIVOS_RESPOSTA'
      Origin = 'EMPN_GERAL_ARQUIVOS_RESPOSTA'
      Size = 100
    end
    object fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_SCHEMA: TStringField
      FieldName = 'EMPN_GERAL_ARQUIVOS_SCHEMA'
      Origin = 'EMPN_GERAL_ARQUIVOS_SCHEMA'
      Size = 100
    end
    object fdqryTB_NFCE_CONFEMPN_CERTIFICADO_CAMINHO: TStringField
      FieldName = 'EMPN_CERTIFICADO_CAMINHO'
      Origin = 'EMPN_CERTIFICADO_CAMINHO'
      Size = 100
    end
    object fdqryTB_NFCE_CONFEMPN_WS_UF: TStringField
      FieldName = 'EMPN_WS_UF'
      Origin = 'EMPN_WS_UF'
      Size = 2
    end
    object fdqryTB_NFCE_CONFEMPN_WS_AMBIENTE: TIntegerField
      FieldName = 'EMPN_WS_AMBIENTE'
      Origin = 'EMPN_WS_AMBIENTE'
    end
    object fdqryTB_NFCE_CONFEMPN_WS_PROXY_HOST: TStringField
      FieldName = 'EMPN_WS_PROXY_HOST'
      Origin = 'EMPN_WS_PROXY_HOST'
      Size = 40
    end
    object fdqryTB_NFCE_CONFEMPN_WS_PROXY_PORTA: TStringField
      FieldName = 'EMPN_WS_PROXY_PORTA'
      Origin = 'EMPN_WS_PROXY_PORTA'
      Size = 40
    end
    object fdqryTB_NFCE_CONFEMPN_WS_PROXY_USUARIO: TStringField
      FieldName = 'EMPN_WS_PROXY_USUARIO'
      Origin = 'EMPN_WS_PROXY_USUARIO'
      Size = 40
    end
    object fdqryTB_NFCE_CONFEMPN_WS_PROXY_SENHA: TStringField
      FieldName = 'EMPN_WS_PROXY_SENHA'
      Origin = 'EMPN_WS_PROXY_SENHA'
      Size = 40
    end
    object fdqryTB_NFCE_CONFEMPN_WS_SSL_TYPE: TStringField
      FieldName = 'EMPN_WS_SSL_TYPE'
      Origin = 'EMPN_WS_SSL_TYPE'
    end
    object fdqryTB_NFCE_CONFEMPN_DT_HR_CONT: TSQLTimeStampField
      FieldName = 'EMPN_DT_HR_CONT'
      Origin = 'EMPN_DT_HR_CONT'
    end
    object fdqryTB_NFCE_CONFEMPN_MOTIVO_CONT: TStringField
      FieldName = 'EMPN_MOTIVO_CONT'
      Origin = 'EMPN_MOTIVO_CONT'
      Size = 255
    end
    object fdqryTB_NFCE_CONFEMPN_ULTIMO_NSU: TStringField
      FieldName = 'EMPN_ULTIMO_NSU'
      Origin = 'EMPN_ULTIMO_NSU'
      Size = 40
    end
    object fdqryTB_NFCE_CONFEMPN_CAMINHO_XML_RECEBIDO: TStringField
      FieldName = 'EMPN_CAMINHO_XML_RECEBIDO'
      Origin = 'EMPN_CAMINHO_XML_RECEBIDO'
      Size = 200
    end
    object fdqryTB_NFCE_CONFEMPN_ICMS_PARTILHA_UF_DEST: TBCDField
      FieldName = 'EMPN_ICMS_PARTILHA_UF_DEST'
      Origin = 'EMPN_ICMS_PARTILHA_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_CONFEMPN_NFE_NR_VIAS: TIntegerField
      FieldName = 'EMPN_NFE_NR_VIAS'
      Origin = 'EMPN_NFE_NR_VIAS'
    end
    object fdqryTB_NFCE_CONFEMPN_NFE_PREVIEW: TStringField
      FieldName = 'EMPN_NFE_PREVIEW'
      Origin = 'EMPN_NFE_PREVIEW'
      Size = 1
    end
    object fdqryTB_NFCE_CONFEMPN_EMAIL_HOST: TStringField
      FieldName = 'EMPN_EMAIL_HOST'
      Origin = 'EMPN_EMAIL_HOST'
      Size = 100
    end
    object fdqryTB_NFCE_CONFEMPN_EMAIL_PORTA: TStringField
      FieldName = 'EMPN_EMAIL_PORTA'
      Origin = 'EMPN_EMAIL_PORTA'
      Size = 10
    end
    object fdqryTB_NFCE_CONFEMPN_EMAIL_USUARIO: TStringField
      FieldName = 'EMPN_EMAIL_USUARIO'
      Origin = 'EMPN_EMAIL_USUARIO'
      Size = 100
    end
    object fdqryTB_NFCE_CONFEMPN_EMAIL_SENHA: TStringField
      FieldName = 'EMPN_EMAIL_SENHA'
      Origin = 'EMPN_EMAIL_SENHA'
      Size = 40
    end
    object fdqryTB_NFCE_CONFEMPN_EMAIL_ASSUNTO: TStringField
      FieldName = 'EMPN_EMAIL_ASSUNTO'
      Origin = 'EMPN_EMAIL_ASSUNTO'
      Size = 200
    end
    object fdqryTB_NFCE_CONFEMPN_EMAIL_SSL: TStringField
      FieldName = 'EMPN_EMAIL_SSL'
      Origin = 'EMPN_EMAIL_SSL'
      Size = 1
    end
    object fdqryTB_NFCE_CONFEMPN_EMAIL_TSL: TStringField
      FieldName = 'EMPN_EMAIL_TSL'
      Origin = 'EMPN_EMAIL_TSL'
      Size = 1
    end
    object fdqryTB_NFCE_CONFEMPN_EMAIL_CONFIRMA: TStringField
      FieldName = 'EMPN_EMAIL_CONFIRMA'
      Origin = 'EMPN_EMAIL_CONFIRMA'
      Size = 1
    end
    object fdqryTB_NFCE_CONFEMPN_EMAIL_THREAD: TStringField
      FieldName = 'EMPN_EMAIL_THREAD'
      Origin = 'EMPN_EMAIL_THREAD'
      Size = 1
    end
    object fdqryTB_NFCE_CONFEMPN_CAMPOS_FAT_OBRIG: TStringField
      FieldName = 'EMPN_CAMPOS_FAT_OBRIG'
      Origin = 'EMPN_CAMPOS_FAT_OBRIG'
      Size = 1
    end
    object fdqryTB_NFCE_CONFEMPN_DESCRICAO: TStringField
      FieldName = 'EMPN_DESCRICAO'
      Origin = 'EMPN_DESCRICAO'
      Size = 100
    end
    object fdqryTB_NFCE_CONFEMPN_STATUS: TStringField
      FieldName = 'EMPN_STATUS'
      Origin = 'EMPN_STATUS'
      Size = 1
    end
    object fdqryTB_NFCE_CONFEMPN_DATA_CADASTRO: TDateField
      FieldName = 'EMPN_DATA_CADASTRO'
      Origin = 'EMPN_DATA_CADASTRO'
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_MODELO: TIntegerField
      FieldName = 'EMPN_BAL_MODELO'
      Origin = 'EMPN_BAL_MODELO'
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_PORTA: TStringField
      FieldName = 'EMPN_BAL_PORTA'
      Origin = 'EMPN_BAL_PORTA'
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_VELOCIDADE: TStringField
      FieldName = 'EMPN_BAL_VELOCIDADE'
      Origin = 'EMPN_BAL_VELOCIDADE'
      Size = 10
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_DATA: TStringField
      FieldName = 'EMPN_BAL_DATA'
      Origin = 'EMPN_BAL_DATA'
      Size = 10
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_PARITY: TIntegerField
      FieldName = 'EMPN_BAL_PARITY'
      Origin = 'EMPN_BAL_PARITY'
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_STOP: TIntegerField
      FieldName = 'EMPN_BAL_STOP'
      Origin = 'EMPN_BAL_STOP'
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_HANDSHAKE: TIntegerField
      FieldName = 'EMPN_BAL_HANDSHAKE'
      Origin = 'EMPN_BAL_HANDSHAKE'
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_TIME_OUT: TIntegerField
      FieldName = 'EMPN_BAL_TIME_OUT'
      Origin = 'EMPN_BAL_TIME_OUT'
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_MONITORAR: TStringField
      FieldName = 'EMPN_BAL_MONITORAR'
      Origin = 'EMPN_BAL_MONITORAR'
      Size = 1
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_CODIGO: TIntegerField
      FieldName = 'EMPN_BAL_CODIGO'
      Origin = 'EMPN_BAL_CODIGO'
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_INICIO: TIntegerField
      FieldName = 'EMPN_BAL_INICIO'
      Origin = 'EMPN_BAL_INICIO'
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_TAMANHO: TIntegerField
      FieldName = 'EMPN_BAL_TAMANHO'
      Origin = 'EMPN_BAL_TAMANHO'
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_TRUNCAR_BALANCA: TStringField
      FieldName = 'EMPN_BAL_TRUNCAR_BALANCA'
      Origin = 'EMPN_BAL_TRUNCAR_BALANCA'
      Size = 1
    end
    object fdqryTB_NFCE_CONFEMPN_BAL_BUSCA_PESO: TStringField
      FieldName = 'EMPN_BAL_BUSCA_PESO'
      Origin = 'EMPN_BAL_BUSCA_PESO'
      Size = 1
    end
    object fdqryTB_NFCE_CONFEMPN_ID: TIntegerField
      FieldName = 'EMPN_ID'
      Origin = 'EMPN_ID'
    end
    object fdqryTB_NFCE_CONFEMPN_CODIGO_CONSUMIDOR: TIntegerField
      FieldName = 'EMPN_CODIGO_CONSUMIDOR'
      Origin = 'EMPN_CODIGO_CONSUMIDOR'
    end
    object fdqryTB_NFCE_CONFEMPN_QTDE_MAX_INTEIRO: TIntegerField
      Alignment = taCenter
      FieldName = 'EMPN_QTDE_MAX_INTEIRO'
      Origin = 'EMPN_QTDE_MAX_INTEIRO'
    end
    object fdqryTB_NFCE_CONFEMPN_QTDE_MAX_FRACIONADO: TBCDField
      Alignment = taCenter
      FieldName = 'EMPN_QTDE_MAX_FRACIONADO'
      Origin = 'EMPN_QTDE_MAX_FRACIONADO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NFCE_CONFEMPN_VENDER_ESTOQUE_NEGATIVO: TStringField
      FieldName = 'EMPN_VENDER_ESTOQUE_NEGATIVO'
      Origin = 'EMPN_VENDER_ESTOQUE_NEGATIVO'
      Size = 1
    end
    object fdqryTB_NFCE_CONFEMPN_CAMINHO_IMAGENS: TStringField
      FieldName = 'EMPN_CAMINHO_IMAGENS'
      Origin = 'EMPN_CAMINHO_IMAGENS'
      Size = 2000
    end
    object fdqryTB_NFCE_CONFEMPN_NOME_IMPRESSORA: TStringField
      FieldName = 'EMPN_NOME_IMPRESSORA'
      Origin = 'EMPN_NOME_IMPRESSORA'
      Size = 255
    end
    object fdqryTB_NFCE_CONFEMPN_MODELO_IMPRESSORA: TStringField
      FieldName = 'EMPN_MODELO_IMPRESSORA'
      Origin = 'EMPN_MODELO_IMPRESSORA'
    end
    object fdqryTB_NFCE_CONFEMPN_ID_CSC: TStringField
      FieldName = 'EMPN_ID_CSC'
      Origin = 'EMPN_ID_CSC'
      Size = 80
    end
    object fdqryTB_NFCE_CONFEMPN_CSC: TStringField
      FieldName = 'EMPN_CSC'
      Origin = 'EMPN_CSC'
      Size = 80
    end
  end
  object dsTB_NFCE_CONF: TDataSource
    DataSet = fdqryTB_NFCE_CONF
    Left = 183
    Top = 161
  end
  object fdqryLISTA_NFCE_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_nfce_conf.empn_empresa,'
      '    tb_nfce_conf.empn_id,'
      '    tb_nfce_conf.empn_serie,'
      '    tb_nfce_conf.empn_descricao,'
      '    tb_nfce_conf.empn_status,'
      '    tb_nfce_conf.empn_data_cadastro'
      'from tb_nfce_conf'
      'where '
      '   ('
      '      (tb_nfce_conf.empn_empresa = :empn_empresa)'
      '   )'
      'order by tb_nfce_conf.empn_descricao')
    Left = 183
    Top = 16
    ParamData = <
      item
        Name = 'EMPN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NFCE_CONFEMPN_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'EMPN_ID'
      Origin = 'EMPN_ID'
    end
    object fdqryLISTA_NFCE_CONFEMPN_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'EMPN_STATUS'
      Origin = 'EMPN_STATUS'
      Size = 1
    end
    object fdqryLISTA_NFCE_CONFEMPN_SERIE: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'S'#233'rie'
      FieldName = 'EMPN_SERIE'
      Origin = 'EMPN_SERIE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCE_CONFEMPN_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'EMPN_DESCRICAO'
      Origin = 'EMPN_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_NFCE_CONFEMPN_DATA_CADASTRO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Data Cadastro'
      FieldName = 'EMPN_DATA_CADASTRO'
      Origin = 'EMPN_DATA_CADASTRO'
    end
  end
  object dsLISTA_NFCE_CONF: TDataSource
    DataSet = fdqryLISTA_NFCE_CONF
    Left = 183
    Top = 65
  end
  object dsTB_NFCE: TDataSource
    DataSet = fdqryTB_NFCE
    Left = 311
    Top = 161
  end
  object fdqryPESQUISA_NFCE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      
        '    case tb_natureza_operacao.nop_emitir_receber when '#39'E'#39' then '#39 +
        'EMITIDA'#39
      
        '                                                 when '#39'R'#39' then '#39 +
        'RECEBIDA'#39
      
        '                                                 end nop_emitir_' +
        'receber,'
      
        '    coalesce('#39'CLI: '#39'||tb_cliente.cli_rsocial_nome, '#39'FOR: '#39'||tb_f' +
        'ornecedor.for_rsocial_nome) as nf_destinatario,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso'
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
      ''
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   )'
      'order by tb_nota_fiscal.nf_id desc')
    Left = 183
    Top = 209
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_NFCENF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_NFCENF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      DisplayWidth = 15
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryPESQUISA_NFCENF_MODELO: TStringField
      DisplayLabel = 'Modelo'
      DisplayWidth = 10
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryPESQUISA_NFCENF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      DisplayWidth = 10
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryPESQUISA_NFCENF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCENF_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Destinat'#225'rio / Remetente'
      DisplayWidth = 80
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 105
    end
    object fdqryPESQUISA_NFCENOP_EMITIR_RECEBER: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emitida/Recebida'
      DisplayWidth = 20
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryPESQUISA_NFCENFE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Chave de Acesso'
      DisplayWidth = 50
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      EditMask = '#### #### #### #### #### #### #### #### #### #### ####;0'
      Size = 44
    end
  end
  object fdqryTB_NFCE_NFE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_nfce_nfe.nfe_empresa,'
      '    tb_nfce_nfe.nfe_notafiscal,'
      '    tb_nfce_nfe.nfe_status,'
      '    tb_nfce_nfe.nfe_chave_acesso,'
      '    tb_nfce_nfe.nfe_protocolo_aut,'
      '    tb_nfce_nfe.nfe_recibo,'
      '    tb_nfce_nfe.nfe_cod_retorno,'
      '    tb_nfce_nfe.nfe_msg_retorno,'
      '    tb_nfce_nfe.nfe_caminho_pdf,'
      '    tb_nfce_nfe.nfe_caminho_xml,'
      '    tb_nfce_nfe.nfe_caminho_xml_aut,'
      '    tb_nfce_nfe.nfe_data_hora_trans,'
      '    tb_nfce_nfe.nfe_caminho_xml_canc,'
      '    tb_nfce_nfe.nfe_data_hora_canc,'
      '    tb_nfce_nfe.nfe_protocolo_canc,'
      '    tb_nfce_nfe.nfe_motivo_cancelamento,'
      '    tb_nfce_nfe.nfe_usuario,'
      '    tb_nfce_nfe.nfe_usuario_cancel,'
      '    tb_nfce_nfe.nfe_ambiente,'
      '    tb_nfce_nfe.nfe_forma_emissao,'
      '    tb_nfce_nfe.nfe_caminho_xml_cce,'
      '    tb_nfce_nfe.nfe_data_hora_cce,'
      '    tb_nfce_nfe.nfe_protocolo_cce,'
      '    tb_nfce_nfe.nfe_sequencia_cce,'
      '    tb_nfce_nfe.nfe_xml,'
      '    tb_nfce_nfe.nfe_xml_canc,'
      '    tb_nfce_nfe.nfe_xml_cce'
      'from tb_nfce_nfe'
      'where '
      '   ('
      '      (tb_nfce_nfe.nfe_empresa = :nfe_empresa)'
      '   and '
      '      (tb_nfce_nfe.nfe_notafiscal = :nfe_nota_fiscal)'
      '   )')
    Left = 183
    Top = 257
    ParamData = <
      item
        Name = 'NFE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFE_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NFCE_NFENFE_EMPRESA: TIntegerField
      FieldName = 'NFE_EMPRESA'
      Origin = 'NFE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCE_NFENFE_NOTAFISCAL: TIntegerField
      FieldName = 'NFE_NOTAFISCAL'
      Origin = 'NFE_NOTAFISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCE_NFENFE_STATUS: TStringField
      FieldName = 'NFE_STATUS'
      Origin = 'NFE_STATUS'
      Size = 1
    end
    object fdqryTB_NFCE_NFENFE_CHAVE_ACESSO: TStringField
      DisplayWidth = 44
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      EditMask = '#### #### #### #### #### #### #### #### #### #### ####;0'
      Size = 44
    end
    object fdqryTB_NFCE_NFENFE_PROTOCOLO_AUT: TStringField
      FieldName = 'NFE_PROTOCOLO_AUT'
      Origin = 'NFE_PROTOCOLO_AUT'
      Size = 50
    end
    object fdqryTB_NFCE_NFENFE_RECIBO: TStringField
      FieldName = 'NFE_RECIBO'
      Origin = 'NFE_RECIBO'
      Size = 50
    end
    object fdqryTB_NFCE_NFENFE_COD_RETORNO: TIntegerField
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
    end
    object fdqryTB_NFCE_NFENFE_MSG_RETORNO: TStringField
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      Size = 200
    end
    object fdqryTB_NFCE_NFENFE_CAMINHO_PDF: TStringField
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      Size = 200
    end
    object fdqryTB_NFCE_NFENFE_CAMINHO_XML: TStringField
      FieldName = 'NFE_CAMINHO_XML'
      Origin = 'NFE_CAMINHO_XML'
      Size = 200
    end
    object fdqryTB_NFCE_NFENFE_CAMINHO_XML_AUT: TStringField
      FieldName = 'NFE_CAMINHO_XML_AUT'
      Origin = 'NFE_CAMINHO_XML_AUT'
      Size = 200
    end
    object fdqryTB_NFCE_NFENFE_CAMINHO_XML_CANC: TStringField
      FieldName = 'NFE_CAMINHO_XML_CANC'
      Origin = 'NFE_CAMINHO_XML_CANC'
      Size = 200
    end
    object fdqryTB_NFCE_NFENFE_DATA_HORA_CANC: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_CANC'
      Origin = 'NFE_DATA_HORA_CANC'
    end
    object fdqryTB_NFCE_NFENFE_MOTIVO_CANCELAMENTO: TStringField
      FieldName = 'NFE_MOTIVO_CANCELAMENTO'
      Origin = 'NFE_MOTIVO_CANCELAMENTO'
      Size = 200
    end
    object fdqryTB_NFCE_NFENFE_USUARIO: TIntegerField
      FieldName = 'NFE_USUARIO'
      Origin = 'NFE_USUARIO'
    end
    object fdqryTB_NFCE_NFENFE_PROTOCOLO_CANC: TStringField
      FieldName = 'NFE_PROTOCOLO_CANC'
      Origin = 'NFE_PROTOCOLO_CANC'
      Size = 50
    end
    object fdqryTB_NFCE_NFENFE_USUARIO_CANCEL: TIntegerField
      FieldName = 'NFE_USUARIO_CANCEL'
      Origin = 'NFE_USUARIO_CANCEL'
    end
    object fdqryTB_NFCE_NFENFE_AMBIENTE: TIntegerField
      FieldName = 'NFE_AMBIENTE'
      Origin = 'NFE_AMBIENTE'
    end
    object fdqryTB_NFCE_NFENFE_FORMA_EMISSAO: TIntegerField
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
    end
    object fdqryTB_NFCE_NFENFE_CAMINHO_XML_CCE: TStringField
      FieldName = 'NFE_CAMINHO_XML_CCE'
      Origin = 'NFE_CAMINHO_XML_CCE'
      Size = 200
    end
    object fdqryTB_NFCE_NFENFE_DATA_HORA_CCE: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_CCE'
      Origin = 'NFE_DATA_HORA_CCE'
    end
    object fdqryTB_NFCE_NFENFE_PROTOCOLO_CCE: TStringField
      FieldName = 'NFE_PROTOCOLO_CCE'
      Origin = 'NFE_PROTOCOLO_CCE'
      Size = 50
    end
    object fdqryTB_NFCE_NFENFE_SEQUENCIA_CCE: TIntegerField
      FieldName = 'NFE_SEQUENCIA_CCE'
      Origin = 'NFE_SEQUENCIA_CCE'
    end
    object fdqryTB_NFCE_NFENFE_DATA_HORA_TRANS: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_TRANS'
      Origin = 'NFE_DATA_HORA_TRANS'
    end
    object fdqryTB_NFCE_NFENFE_XML: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
    end
    object fdqryTB_NFCE_NFENFE_XML_CANC: TBlobField
      DisplayLabel = 'XML Cancelamento'
      FieldName = 'NFE_XML_CANC'
      Origin = 'NFE_XML_CANC'
    end
    object fdqryTB_NFCE_NFENFE_XML_CCE: TBlobField
      DisplayLabel = 'XML CCe'
      FieldName = 'NFE_XML_CCE'
      Origin = 'NFE_XML_CCE'
    end
  end
  object dsTB_NFCE_NFE: TDataSource
    DataSet = fdqryTB_NFCE_NFE
    Left = 183
    Top = 307
  end
  object fdmtbMSG_FISCAIS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 53
    Top = 355
    object fdmtbMSG_FISCAISMSG_ID: TIntegerField
      FieldName = 'MSG_ID'
    end
    object fdmtbMSG_FISCAISMSG_MENSAGEM: TStringField
      DisplayWidth = 2000
      FieldName = 'MSG_MENSAGEM'
      Size = 2000
    end
  end
  object fdqryTB_NFCE_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_nfce_item.nfi_empresa,'
      '    tb_nfce_item.nfi_nota_fiscal,'
      '    tb_nfce_item.nfi_sequencia,'
      '    tb_nfce_item.nfi_produto,'
      '    tb_nfce_item.nfi_descricao,'
      '    tb_nfce_item.nfi_quantidade,'
      '    tb_nfce_item.nfi_qtde_estoque,'
      '    tb_nfce_item.nfi_fator_conversao,'
      '    tb_nfce_item.nfi_qtde_conversao,'
      '    tb_nfce_item.nfi_unidade,'
      '    tb_nfce_item.nfi_cfop,'
      '    tb_nfce_item.nfi_cest,'
      '    tb_nfce_item.nfi_ncm,'
      '    tb_nfce_item.nfi_valor_unitario,'
      '    tb_nfce_item.nfi_valor_sub_total,'
      '    tb_nfce_item.nfi_valor_desconto,'
      '    tb_nfce_item.nfi_valor_despesas,'
      '    tb_nfce_item.nfi_valor_seguro,'
      '    tb_nfce_item.nfi_valor_frete,'
      '    tb_nfce_item.nfi_valor_total,'
      '    tb_nfce_item.nfi_icms_origem,'
      '    tb_nfce_item.nfi_icms_csosn,'
      '    tb_nfce_item.nfi_icms_cst,'
      '    tb_nfce_item.nfi_icms_bc,'
      '    tb_nfce_item.nfi_icms_red_bc,'
      '    tb_nfce_item.nfi_icms_valor,'
      '    tb_nfce_item.nfi_icms_aliq,'
      '    tb_nfce_item.nfi_icms_cred_aliq,'
      '    tb_nfce_item.nfi_icms_cred_valor,'
      '    tb_nfce_item.nfi_icms_st_bc,'
      '    tb_nfce_item.nfi_icms_st_red_bc,'
      '    tb_nfce_item.nfi_icms_st_valor,'
      '    tb_nfce_item.nfi_icms_st_aliq,'
      '    tb_nfce_item.nfi_icms_mva,'
      '    tb_nfce_item.nfi_icms_bc_uf_dest,'
      '    tb_nfce_item.nfi_icms_aliq_inter, '
      '    tb_nfce_item.nfi_icms_aliq_uf_dest,'
      '    tb_nfce_item.nfi_icms_partilha,'
      '    tb_nfce_item.nfi_icms_valor_difal,'
      '    tb_nfce_item.nfi_icms_valor_uf_dest,'
      '    tb_nfce_item.nfi_icms_valor_uf_origem,'
      '    tb_nfce_item.nfi_fcp_aliq,'
      '    tb_nfce_item.nfi_fcp_valor,'
      '    tb_nfce_item.nfi_ipi_cst,'
      '    tb_nfce_item.nfi_ipi_valor,'
      '    tb_nfce_item.nfi_ipi_aliq,'
      '    tb_nfce_item.nfi_valor_impostos,'
      '    tb_nfce_item.nfi_tipo_produto,'
      '    tb_nfce_item.nfi_pis_cst,'
      '    tb_nfce_item.nfi_pis_bc,'
      '    tb_nfce_item.nfi_pis_aliq,'
      '    tb_nfce_item.nfi_pis_valor,'
      '    tb_nfce_item.nfi_pis_nat_rec,'
      '    tb_nfce_item.nfi_confins_cst,'
      '    tb_nfce_item.nfi_confins_bc,'
      '    tb_nfce_item.nfi_confins_aliq,'
      '    tb_nfce_item.nfi_confins_valor,'
      '    tb_nfce_item.nfi_confins_nat_rec,'
      '    tb_nfce_item.nfi_calcula_imposto,'
      '    tb_nfce_item.nfi_peso_liquido,'
      '    tb_nfce_item.nfi_peso_bruto,'
      '    tb_nfce_item.nfi_metragem_cubica,'
      '    tb_nfce_item.nfi_pedido,'
      '    tb_nfce_item.nfi_pedido_item,'
      '    tb_nfce_item.nfi_fcp_bc,'
      '    tb_nfce_item.nfi_perc_st,'
      '    tb_nfce_item.nfi_fcp_st_ret_valor,'
      '    tb_nfce_item.nfi_fcp_st_ret_aliq,'
      '    tb_nfce_item.nfi_fcp_st_ret_bc,'
      '    tb_nfce_item.nfi_fcp_st_valor,'
      '    tb_nfce_item.nfi_fcp_st_aliq,'
      '    tb_nfce_item.nfi_fcp_st_bc,'
      '    tb_nfce_item.nfi_fcp_icms_valor,'
      '    tb_nfce_item.nfi_fcp_icms_aliq,'
      '    tb_nfce_item.nfi_fcp_icms_bc,'
      '    tb_nfce_item.nfi_dev_total,'
      '    tb_nfce_item.nfi_dev_perc,'
      '    tb_nfce_item.nfi_dev_valor_ipi,'
      '    tb_nfce_item.nfi_inf_adicionais,'
      '    tb_nfce_item.nfi_status,'
      '    tb_nfce_item.nfi_cod_digitado'
      'from tb_nfce_item'
      'where '
      '   ('
      '      (tb_nfce_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nfce_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   and '
      '      (tb_nfce_item.nfi_sequencia = :nfi_sequencia)'
      '   )')
    Left = 311
    Top = 307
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
      end
      item
        Name = 'NFI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NFCE_ITEMNFI_EMPRESA: TIntegerField
      FieldName = 'NFI_EMPRESA'
      Origin = 'NFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCE_ITEMNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCE_ITEMNFI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCE_ITEMNFI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryTB_NFCE_ITEMNFI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Item'
      DisplayWidth = 120
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 120
    end
    object fdqryTB_NFCE_ITEMNFI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NFCE_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NFCE_ITEMNFI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      currency = True
      Precision = 18
    end
    object fdqryTB_NFCE_ITEMNFI_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Outras Despesas'
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      currency = True
      Precision = 18
    end
    object fdqryTB_NFCE_ITEMNFI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      currency = True
      Precision = 18
    end
    object fdqryTB_NFCE_ITEMNFI_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryTB_NFCE_ITEMNFI_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'NFI_NCM'
      Origin = 'NFI_NCM'
      Size = 8
    end
    object fdqryTB_NFCE_ITEMNFI_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 3
    end
    object fdqryTB_NFCE_ITEMNFI_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total Item'
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
    end
    object fdqryTB_NFCE_ITEMNFI_VALOR_IMPOSTOS: TBCDField
      DisplayLabel = 'Total de Imposto'
      FieldName = 'NFI_VALOR_IMPOSTOS'
      Origin = 'NFI_VALOR_IMPOSTOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_CST: TStringField
      DisplayLabel = 'ICMS CST'
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_BC: TBCDField
      DisplayLabel = 'Base de C'#225'lculo ICMS'
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota ICMS'
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota Cr'#233'dito ICMS'
      FieldName = 'NFI_ICMS_CRED_ALIQ'
      Origin = 'NFI_ICMS_CRED_ALIQ'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito ICMS'
      FieldName = 'NFI_ICMS_CRED_VALOR'
      Origin = 'NFI_ICMS_CRED_VALOR'
      currency = True
      Precision = 18
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_ST_BC: TBCDField
      DisplayLabel = 'Base de C'#225'lculo ICMS ST'
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_ST_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS ST'
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota ICMS ST'
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_IPI_CST: TStringField
      DisplayLabel = 'IPI CST'
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_IPI_VALOR: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_IPI_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota IPI'
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_FCP_BC: TBCDField
      DisplayLabel = 'BC FCP'
      FieldName = 'NFI_FCP_BC'
      Origin = 'NFI_FCP_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_PERC_ST: TBCDField
      FieldName = 'NFI_PERC_ST'
      Origin = 'NFI_PERC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_FCP_ST_RET_VALOR: TBCDField
      DisplayLabel = 'FCP ST RET Valor'
      FieldName = 'NFI_FCP_ST_RET_VALOR'
      Origin = 'NFI_FCP_ST_RET_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_FCP_ST_RET_ALIQ: TBCDField
      DisplayLabel = 'FCP ST RET Aliq.'
      FieldName = 'NFI_FCP_ST_RET_ALIQ'
      Origin = 'NFI_FCP_ST_RET_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_FCP_ST_RET_BC: TBCDField
      DisplayLabel = 'FCP ST RET BC'
      FieldName = 'NFI_FCP_ST_RET_BC'
      Origin = 'NFI_FCP_ST_RET_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_FCP_ST_VALOR: TBCDField
      DisplayLabel = 'FCP ST Valor'
      FieldName = 'NFI_FCP_ST_VALOR'
      Origin = 'NFI_FCP_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'FCP ST Aliq.'
      FieldName = 'NFI_FCP_ST_ALIQ'
      Origin = 'NFI_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_FCP_ST_BC: TBCDField
      DisplayLabel = 'FCP ST BC'
      FieldName = 'NFI_FCP_ST_BC'
      Origin = 'NFI_FCP_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_FCP_ICMS_VALOR: TBCDField
      DisplayLabel = 'FCP ICMS Valor'
      FieldName = 'NFI_FCP_ICMS_VALOR'
      Origin = 'NFI_FCP_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ: TBCDField
      DisplayLabel = 'FCP ICMS Aliq.'
      FieldName = 'NFI_FCP_ICMS_ALIQ'
      Origin = 'NFI_FCP_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_FCP_ICMS_BC: TBCDField
      DisplayLabel = 'FCP ICMS BC'
      FieldName = 'NFI_FCP_ICMS_BC'
      Origin = 'NFI_FCP_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_PIS_CST: TStringField
      DisplayLabel = 'PIS CST'
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_PIS_BC: TBCDField
      DisplayLabel = 'Base C'#225'lculo PIS'
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_PIS_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota PIS'
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_PIS_VALOR: TBCDField
      DisplayLabel = 'Valor PIS'
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_CONFINS_CST: TStringField
      DisplayLabel = 'COFINS CST'
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_CONFINS_BC: TBCDField
      DisplayLabel = 'Base de C'#225'lculo COFINS'
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_CONFINS_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota COFINS'
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_CONFINS_VALOR: TBCDField
      DisplayLabel = 'Valor COFINS'
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Mov. Estoque'
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NFCE_ITEMNFI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'NFI_FATOR_CONVERSAO'
      Origin = 'NFI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryTB_NFCE_ITEMNFI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_NFCE_ITEMNFI_VALOR_SEGURO: TBCDField
      DisplayLabel = 'Seguro'
      FieldName = 'NFI_VALOR_SEGURO'
      Origin = 'NFI_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_VALOR_FRETE: TBCDField
      DisplayLabel = 'Frete'
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_MVA: TBCDField
      DisplayLabel = 'MVA'
      FieldName = 'NFI_ICMS_MVA'
      Origin = 'NFI_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_CALCULA_IMPOSTO: TStringField
      FieldName = 'NFI_CALCULA_IMPOSTO'
      Origin = 'NFI_CALCULA_IMPOSTO'
      Size = 1
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC'
      FieldName = 'NFI_ICMS_RED_BC'
      Origin = 'NFI_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'NFI_ICMS_ST_RED_BC'
      Origin = 'NFI_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'NFI_PESO_LIQUIDO'
      Origin = 'NFI_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NFCE_ITEMNFI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'NFI_PESO_BRUTO'
      Origin = 'NFI_PESO_BRUTO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NFCE_ITEMNFI_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'NFI_METRAGEM_CUBICA'
      Origin = 'NFI_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_NFCE_ITEMNFI_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'NFI_CEST'
      Origin = 'NFI_CEST'
      Size = 7
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_UF_DEST: TBCDField
      DisplayLabel = 'Aliq. ICMS UF Dest'
      FieldName = 'NFI_ICMS_ALIQ_UF_DEST'
      Origin = 'NFI_ICMS_ALIQ_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Part. ICMS Dest. (%)'
      FieldName = 'NFI_ICMS_PARTILHA'
      Origin = 'NFI_ICMS_PARTILHA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'NFI_ICMS_VALOR_DIFAL'
      Origin = 'NFI_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_UF_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest.'
      FieldName = 'NFI_ICMS_VALOR_UF_DEST'
      Origin = 'NFI_ICMS_VALOR_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_UF_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'NFI_ICMS_VALOR_UF_ORIGEM'
      Origin = 'NFI_ICMS_VALOR_UF_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_FCP_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota FCP'
      FieldName = 'NFI_FCP_ALIQ'
      Origin = 'NFI_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'NFI_FCP_VALOR'
      Origin = 'NFI_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_BC_UF_DEST: TBCDField
      DisplayLabel = 'BC ICMS UF Dest.'
      FieldName = 'NFI_ICMS_BC_UF_DEST'
      Origin = 'NFI_ICMS_BC_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. ICMS Inter'
      FieldName = 'NFI_ICMS_ALIQ_INTER'
      Origin = 'NFI_ICMS_ALIQ_INTER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_PIS_NAT_REC: TStringField
      FieldName = 'NFI_PIS_NAT_REC'
      Origin = 'NFI_PIS_NAT_REC'
      Size = 3
    end
    object fdqryTB_NFCE_ITEMNFI_CONFINS_NAT_REC: TStringField
      FieldName = 'NFI_CONFINS_NAT_REC'
      Origin = 'NFI_CONFINS_NAT_REC'
      Size = 3
    end
    object fdqryTB_NFCE_ITEMNFI_PEDIDO_ITEM: TIntegerField
      FieldName = 'NFI_PEDIDO_ITEM'
      Origin = 'NFI_PEDIDO_ITEM'
    end
    object fdqryTB_NFCE_ITEMNFI_PEDIDO: TStringField
      FieldName = 'NFI_PEDIDO'
      Origin = 'NFI_PEDIDO'
    end
    object fdqryTB_NFCE_ITEMNFI_DEV_TOTAL: TBCDField
      DisplayLabel = 'Total Produto Devolvido'
      FieldName = 'NFI_DEV_TOTAL'
      Origin = 'NFI_DEV_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_DEV_PERC: TBCDField
      DisplayLabel = 'Percentual Devolvido'
      FieldName = 'NFI_DEV_PERC'
      Origin = 'NFI_DEV_PERC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_DEV_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI Devolv.'
      FieldName = 'NFI_DEV_VALOR_IPI'
      Origin = 'NFI_DEV_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCE_ITEMNFI_INF_ADICIONAIS: TStringField
      DisplayLabel = 'Informa'#231#245'es Adicionais Item'
      FieldName = 'NFI_INF_ADICIONAIS'
      Origin = 'NFI_INF_ADICIONAIS'
      Size = 500
    end
    object fdqryTB_NFCE_ITEMNFI_STATUS: TStringField
      FieldName = 'NFI_STATUS'
      Origin = 'NFI_STATUS'
      Size = 1
    end
    object fdqryTB_NFCE_ITEMNFI_COD_DIGITADO: TStringField
      FieldName = 'NFI_COD_DIGITADO'
      Origin = 'NFI_COD_DIGITADO'
    end
  end
  object dsTB_NFCE_ITEM: TDataSource
    DataSet = fdqryTB_NFCE_ITEM
    Left = 311
    Top = 355
  end
  object fdqryLISTA_NFCE_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_nfce_item.nfi_empresa,'
      '    tb_nfce_item.nfi_nota_fiscal,'
      '    tb_nfce_item.nfi_sequencia,'
      '    tb_nfce_item.nfi_produto,'
      '    tb_nfce_item.nfi_descricao,'
      '    tb_nfce_item.nfi_quantidade,'
      '    tb_nfce_item.nfi_qtde_estoque,'
      '    tb_nfce_item.nfi_fator_conversao,'
      '    tb_nfce_item.nfi_qtde_conversao,'
      '    tb_nfce_item.nfi_unidade,'
      '    tb_nfce_item.nfi_cfop,'
      '    tb_nfce_item.nfi_cest,'
      '    tb_nfce_item.nfi_ncm,'
      '    tb_nfce_item.nfi_valor_unitario,'
      '    tb_nfce_item.nfi_valor_sub_total,'
      '    tb_nfce_item.nfi_valor_desconto,'
      '    tb_nfce_item.nfi_valor_despesas,'
      '    tb_nfce_item.nfi_valor_seguro,'
      '    tb_nfce_item.nfi_valor_frete,'
      '    tb_nfce_item.nfi_valor_total,'
      '    tb_nfce_item.nfi_icms_origem,'
      '    tb_nfce_item.nfi_icms_csosn,'
      '    tb_nfce_item.nfi_icms_cst,'
      '    tb_nfce_item.nfi_icms_bc,'
      '    tb_nfce_item.nfi_icms_red_bc,'
      '    tb_nfce_item.nfi_icms_valor,'
      '    tb_nfce_item.nfi_icms_aliq,'
      '    tb_nfce_item.nfi_icms_cred_aliq,'
      '    tb_nfce_item.nfi_icms_cred_valor,'
      '    tb_nfce_item.nfi_icms_st_bc,'
      '    tb_nfce_item.nfi_icms_st_red_bc,'
      '    tb_nfce_item.nfi_icms_st_valor,'
      '    tb_nfce_item.nfi_icms_st_aliq,'
      '    tb_nfce_item.nfi_icms_mva,'
      '    tb_nfce_item.nfi_icms_aliq_uf_dest,'
      '    tb_nfce_item.nfi_icms_partilha,'
      '    tb_nfce_item.nfi_icms_valor_difal,'
      '    tb_nfce_item.nfi_icms_valor_uf_dest,'
      '    tb_nfce_item.nfi_icms_valor_uf_origem,'
      '    tb_nfce_item.nfi_icms_bc_uf_dest,'
      '    tb_nfce_item.nfi_icms_aliq_inter, '
      '    tb_nfce_item.nfi_fcp_aliq,'
      '    tb_nfce_item.nfi_fcp_valor, '
      '    tb_nfce_item.nfi_ipi_cst,'
      '    tb_nfce_item.nfi_ipi_valor,'
      '    tb_nfce_item.nfi_ipi_aliq,'
      '    tb_nfce_item.nfi_valor_impostos,'
      '    tb_nfce_item.nfi_tipo_produto,'
      '    tb_nfce_item.nfi_pis_cst,'
      '    tb_nfce_item.nfi_pis_bc,'
      '    tb_nfce_item.nfi_pis_aliq,'
      '    tb_nfce_item.nfi_pis_valor,'
      '    tb_nfce_item.nfi_confins_cst,'
      '    tb_nfce_item.nfi_confins_bc,'
      '    tb_nfce_item.nfi_confins_aliq,'
      '    tb_nfce_item.nfi_confins_valor,'
      '    tb_nfce_item.nfi_peso_liquido,'
      '    tb_nfce_item.nfi_peso_bruto,'
      '    tb_nfce_item.nfi_metragem_cubica,'
      '    tb_nfce_item.nfi_pedido,'
      '    tb_nfce_item.nfi_pedido_item,'
      '    tb_nfce_item.nfi_fcp_bc,'
      '    tb_nfce_item.nfi_perc_st,'
      '    tb_nfce_item.nfi_fcp_st_ret_valor,'
      '    tb_nfce_item.nfi_fcp_st_ret_aliq,'
      '    tb_nfce_item.nfi_fcp_st_ret_bc,'
      '    tb_nfce_item.nfi_fcp_st_valor,'
      '    tb_nfce_item.nfi_fcp_st_aliq,'
      '    tb_nfce_item.nfi_fcp_st_bc,'
      '    tb_nfce_item.nfi_fcp_icms_valor,'
      '    tb_nfce_item.nfi_fcp_icms_aliq,'
      '    tb_nfce_item.nfi_fcp_icms_bc,'
      '    tb_produto.prd_descricao,    '
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :nfi_empresa' +
        ')'
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_nfce_ite' +
        'm.nfi_produto)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '     ) as prd_cod_barras,'
      
        '    case when (not tb_nfce_item.nfi_icms_csosn is null) then tb_' +
        'nfce_item.nfi_icms_origem ||tb_nfce_item.nfi_icms_csosn'
      
        '         when (not tb_nfce_item.nfi_icms_cst is null) then tb_nf' +
        'ce_item.nfi_icms_origem ||tb_nfce_item.nfi_icms_cst'
      '         end as CST_CSOSN,'
      '    tb_nfce_item.nfi_dev_total,'
      '    tb_nfce_item.nfi_dev_perc,'
      '    tb_nfce_item.nfi_dev_valor_ipi,'
      '    tb_nfce_item.nfi_inf_adicionais,'
      '    tb_nfce_item.nfi_status,'
      '    tb_nfce_item.nfi_cod_digitado     '
      'from tb_nfce_item'
      
        '   left outer join tb_produto on (tb_nfce_item.nfi_empresa = tb_' +
        'produto.prd_empresa) and (tb_nfce_item.nfi_produto = tb_produto.' +
        'prd_id)'
      'where '
      '   ('
      '      (tb_nfce_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nfce_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )'
      '  order by tb_nfce_item.nfi_sequencia desc')
    Left = 311
    Top = 209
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
    object fdqryLISTA_NFCE_ITEMNFI_EMPRESA: TIntegerField
      FieldName = 'NFI_EMPRESA'
      Origin = 'NFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCE_ITEMNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCE_ITEMNFI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCE_ITEMNFI_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryLISTA_NFCE_ITEMNFI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Item'
      DisplayWidth = 120
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 120
    end
    object fdqryLISTA_NFCE_ITEMNFI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NFCE_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      DisplayFormat = ',0.00000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NFCE_ITEMNFI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      DisplayWidth = 19
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NFCE_ITEMNFI_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Outras Desp.'
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NFCE_ITEMNFI_VALOR_SEGURO: TBCDField
      FieldName = 'NFI_VALOR_SEGURO'
      Origin = 'NFI_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_VALOR_FRETE: TBCDField
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NFCE_ITEMNFI_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryLISTA_NFCE_ITEMNFI_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'NFI_NCM'
      Origin = 'NFI_NCM'
      Size = 8
    end
    object fdqryLISTA_NFCE_ITEMNFI_UNIDADE: TStringField
      Alignment = taCenter
      DisplayLabel = 'UN'
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_NFCE_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      DisplayWidth = 40
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NFCE_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFCE_ITEMNFI_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_NFCE_ITEMNFI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_BC: TBCDField
      DisplayLabel = 'BC ICMS'
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq.ICMS'
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'dito ICMS'
      FieldName = 'NFI_ICMS_CRED_ALIQ'
      Origin = 'NFI_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito ICMS '
      FieldName = 'NFI_ICMS_CRED_VALOR'
      Origin = 'NFI_ICMS_CRED_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NFCE_ITEMNFI_IPI_VALOR: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_IPI_ALIQ: TBCDField
      DisplayLabel = 'Aliq. IPI'
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_BC: TBCDField
      DisplayLabel = 'BC ICMS ST'
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS ST'
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_VALOR_IMPOSTOS: TBCDField
      DisplayLabel = 'Valor Impostos'
      FieldName = 'NFI_VALOR_IMPOSTOS'
      Origin = 'NFI_VALOR_IMPOSTOS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_FCP_BC: TBCDField
      DisplayLabel = 'BC FCP'
      FieldName = 'NFI_FCP_BC'
      Origin = 'NFI_FCP_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_PERC_ST: TBCDField
      DisplayLabel = 'ST (%)'
      FieldName = 'NFI_PERC_ST'
      Origin = 'NFI_PERC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_FCP_ST_RET_VALOR: TBCDField
      DisplayLabel = 'FCP ST RET Valor'
      FieldName = 'NFI_FCP_ST_RET_VALOR'
      Origin = 'NFI_FCP_ST_RET_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_FCP_ST_RET_ALIQ: TBCDField
      DisplayLabel = 'FCP ST RET Aliq.'
      FieldName = 'NFI_FCP_ST_RET_ALIQ'
      Origin = 'NFI_FCP_ST_RET_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_FCP_ST_RET_BC: TBCDField
      DisplayLabel = 'FCP ST RET BC'
      FieldName = 'NFI_FCP_ST_RET_BC'
      Origin = 'NFI_FCP_ST_RET_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_DEV_TOTAL: TBCDField
      DisplayLabel = 'Total Produto Devolvido'
      FieldName = 'NFI_DEV_TOTAL'
      Origin = 'NFI_DEV_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_DEV_PERC: TBCDField
      DisplayLabel = 'Percentual Devolvido'
      FieldName = 'NFI_DEV_PERC'
      Origin = 'NFI_DEV_PERC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_DEV_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI Devolv.'
      FieldName = 'NFI_DEV_VALOR_IPI'
      Origin = 'NFI_DEV_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_INF_ADICIONAIS: TStringField
      DisplayLabel = 'Informa'#231#245'es Adicionais Item'
      FieldName = 'NFI_INF_ADICIONAIS'
      Origin = 'NFI_INF_ADICIONAIS'
      Size = 500
    end
    object fdqryLISTA_NFCE_ITEMNFI_FCP_ST_VALOR: TBCDField
      DisplayLabel = 'FCP ST Valor'
      FieldName = 'NFI_FCP_ST_VALOR'
      Origin = 'NFI_FCP_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'FCP ST Aliq.'
      FieldName = 'NFI_FCP_ST_ALIQ'
      Origin = 'NFI_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_FCP_ST_BC: TBCDField
      DisplayLabel = 'FCP ST BC'
      FieldName = 'NFI_FCP_ST_BC'
      Origin = 'NFI_FCP_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_FCP_ICMS_VALOR: TBCDField
      DisplayLabel = 'FCP ICMS Valor'
      FieldName = 'NFI_FCP_ICMS_VALOR'
      Origin = 'NFI_FCP_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_FCP_ICMS_ALIQ: TBCDField
      DisplayLabel = 'FCP ICMS Aliq.'
      FieldName = 'NFI_FCP_ICMS_ALIQ'
      Origin = 'NFI_FCP_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_FCP_ICMS_BC: TBCDField
      DisplayLabel = 'FCP ICMS BC'
      FieldName = 'NFI_FCP_ICMS_BC'
      Origin = 'NFI_FCP_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_IPI_CST: TStringField
      DisplayLabel = 'IPI CST'
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_PIS_CST: TStringField
      DisplayLabel = 'PIS CST'
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_PIS_BC: TBCDField
      DisplayLabel = 'PIS BC'
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_PIS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. PIS '
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_PIS_VALOR: TBCDField
      DisplayLabel = 'Valor PIS '
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_CONFINS_CST: TStringField
      DisplayLabel = 'COFINS CST'
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_CONFINS_BC: TBCDField
      DisplayLabel = 'COFINS BC'
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_CONFINS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. COFINS '
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_CONFINS_VALOR: TBCDField
      DisplayLabel = 'Valor COFINS'
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMCST_CSOSN: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CST/CSOSN'
      FieldName = 'CST_CSOSN'
      Origin = 'CST_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 5
    end
    object fdqryLISTA_NFCE_ITEMNFI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      DisplayFormat = ',0.000000'
      EditFormat = ',0.000000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NFCE_ITEMNFI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'NFI_FATOR_CONVERSAO'
      Origin = 'NFI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_NFCE_ITEMNFI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_MVA: TBCDField
      DisplayLabel = 'MVA'
      FieldName = 'NFI_ICMS_MVA'
      Origin = 'NFI_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC'
      FieldName = 'NFI_ICMS_RED_BC'
      Origin = 'NFI_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'NFI_ICMS_ST_RED_BC'
      Origin = 'NFI_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'NFI_PESO_LIQUIDO'
      Origin = 'NFI_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NFCE_ITEMNFI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'NFI_PESO_BRUTO'
      Origin = 'NFI_PESO_BRUTO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NFCE_ITEMNFI_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'NFI_METRAGEM_CUBICA'
      Origin = 'NFI_METRAGEM_CUBICA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NFCE_ITEMNFI_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'NFI_CEST'
      Origin = 'NFI_CEST'
      Size = 7
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_ALIQ_UF_DEST: TBCDField
      DisplayLabel = 'Aliq. ICMS UF Dest'
      FieldName = 'NFI_ICMS_ALIQ_UF_DEST'
      Origin = 'NFI_ICMS_ALIQ_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Part. ICMS Dest'
      FieldName = 'NFI_ICMS_PARTILHA'
      Origin = 'NFI_ICMS_PARTILHA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'NFI_ICMS_VALOR_DIFAL'
      Origin = 'NFI_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR_UF_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest.'
      FieldName = 'NFI_ICMS_VALOR_UF_DEST'
      Origin = 'NFI_ICMS_VALOR_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR_UF_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'NFI_ICMS_VALOR_UF_ORIGEM'
      Origin = 'NFI_ICMS_VALOR_UF_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_FCP_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota FCP'
      FieldName = 'NFI_FCP_ALIQ'
      Origin = 'NFI_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'NFI_FCP_VALOR'
      Origin = 'NFI_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_BC_UF_DEST: TBCDField
      DisplayLabel = 'BC ICMS UF Dest'
      FieldName = 'NFI_ICMS_BC_UF_DEST'
      Origin = 'NFI_ICMS_BC_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. ICMS Inter.'
      FieldName = 'NFI_ICMS_ALIQ_INTER'
      Origin = 'NFI_ICMS_ALIQ_INTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_ITEMNFI_PEDIDO_ITEM: TIntegerField
      DisplayLabel = 'Pedido Item'
      FieldName = 'NFI_PEDIDO_ITEM'
      Origin = 'NFI_PEDIDO_ITEM'
    end
    object fdqryLISTA_NFCE_ITEMNFI_PEDIDO: TStringField
      DisplayLabel = 'Pedido'
      FieldName = 'NFI_PEDIDO'
      Origin = 'NFI_PEDIDO'
    end
    object fdqryLISTA_NFCE_ITEMNFI_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'NFI_STATUS'
      Origin = 'NFI_STATUS'
      Size = 1
    end
    object fdqryLISTA_NFCE_ITEMNFI_COD_DIGITADO: TStringField
      Alignment = taRightJustify
      DisplayLabel = 'C'#243'd. Digitado'
      FieldName = 'NFI_COD_DIGITADO'
      Origin = 'NFI_COD_DIGITADO'
    end
  end
  object dsLISTA_NFCE_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NFCE_ITEM
    Left = 311
    Top = 257
  end
  object fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_emitente.emt_rsocial_nome'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cheque_emitente on (tb_cheque_recebido.chr' +
        '_banco = tb_cheque_emitente.emt_banco_codigo) and (tb_cheque_rec' +
        'ebido.chr_numero_agencia = tb_cheque_emitente.emt_agencia) and (' +
        'tb_cheque_recebido.chr_numero_conta = tb_cheque_emitente.emt_con' +
        'ta)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_origem = '#39'NFCE.EMIT'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_id_origem = :nota_fiscal)'
      '   )'
      'order by tb_cheque_recebido.chr_id')
    Left = 464
    Top = 16
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMT_RSOCIAL_NOME'
      Origin = 'EMT_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_CHEQUE_RECEBIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    Left = 464
    Top = 65
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 464
    Top = 161
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor,    '
      '    tb_recebimento.rec_valor_desc_cartao, '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_forma_pagto.fpg_forma_pagto_nfe'
      'from tb_recebimento'
      
        '  left outer join tb_forma_pagto on (tb_recebimento.rec_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_recebimento.rec_forma_pagt' +
        'o = tb_forma_pagto.fpg_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = :origem)'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'S'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :id_origem)'
      '   and '
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 464
    Top = 113
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
    object fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Documento'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Aberto'
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Rec.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_DESC_CARTAO: TBCDField
      DisplayLabel = 'Valor Desc. Cart'#227'o'
      FieldName = 'REC_VALOR_DESC_CARTAO'
      Origin = 'REC_VALOR_DESC_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_FORMA_PAGTO_NFE'
      Origin = 'FPG_FORMA_PAGTO_NFE'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object fdqryLISTA_NFCE_INUT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_nfce_inut.nfein_empresa,'
      '    tb_nfce_inut.nfein_modelo,'
      '    tb_nfce_inut.nfein_serie,'
      '    tb_nfce_inut.nfein_nr_inicial,'
      '    tb_nfce_inut.nfein_nr_final,'
      '    tb_nfce_inut.nfein_dt_inutilizacao,'
      '    tb_nfce_inut.nfein_dt_lancamento,'
      '    tb_nfce_inut.nfein_justificativa,'
      '    tb_nfce_inut.nfein_ano,'
      '    tb_nfce_inut.nfein_usuario,'
      '    tb_usuario.usu_nome'
      'from tb_nfce_inut'
      
        '   left outer join tb_usuario on (tb_nfce_inut.nfein_usuario = t' +
        'b_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_nfce_inut.nfein_empresa = :nfein_empresa)'
      '   )'
      'order by tb_nfce_inut.nfein_dt_lancamento desc')
    Left = 464
    Top = 209
    ParamData = <
      item
        Name = 'NFEIN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_NFCE_INUTNFEIN_EMPRESA: TIntegerField
      FieldName = 'NFEIN_EMPRESA'
      Origin = 'NFEIN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCE_INUTNFEIN_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NFEIN_MODELO'
      Origin = 'NFEIN_MODELO'
      Size = 2
    end
    object fdqryLISTA_NFCE_INUTNFEIN_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NFEIN_SERIE'
      Origin = 'NFEIN_SERIE'
    end
    object fdqryLISTA_NFCE_INUTNFEIN_NR_INICIAL: TIntegerField
      DisplayLabel = 'Inicial'
      FieldName = 'NFEIN_NR_INICIAL'
      Origin = 'NFEIN_NR_INICIAL'
    end
    object fdqryLISTA_NFCE_INUTNFEIN_NR_FINAL: TIntegerField
      DisplayLabel = 'Final'
      FieldName = 'NFEIN_NR_FINAL'
      Origin = 'NFEIN_NR_FINAL'
    end
    object fdqryLISTA_NFCE_INUTNFEIN_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'NFEIN_ANO'
      Origin = 'NFEIN_ANO'
    end
    object fdqryLISTA_NFCE_INUTNFEIN_DT_INUTILIZACAO: TDateField
      DisplayLabel = 'Data Inutiliza'#231#227'o'
      FieldName = 'NFEIN_DT_INUTILIZACAO'
      Origin = 'NFEIN_DT_INUTILIZACAO'
    end
    object fdqryLISTA_NFCE_INUTNFEIN_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Inutiliza'#231#227'o'
      FieldName = 'NFEIN_DT_LANCAMENTO'
      Origin = 'NFEIN_DT_LANCAMENTO'
    end
    object fdqryLISTA_NFCE_INUTNFEIN_JUSTIFICATIVA: TStringField
      DisplayLabel = 'Justificativa'
      FieldName = 'NFEIN_JUSTIFICATIVA'
      Origin = 'NFEIN_JUSTIFICATIVA'
      Size = 100
    end
    object fdqryLISTA_NFCE_INUTNFEIN_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'NFEIN_USUARIO'
      Origin = 'NFEIN_USUARIO'
    end
    object fdqryLISTA_NFCE_INUTUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsNFCE_INUT: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NFCE_INUT
    Left = 464
    Top = 257
  end
  object ACBrBuscaPeso: TACBrBAL
    Modelo = balToledo
    Porta = 'COM4'
    Left = 53
    Top = 257
  end
  object fdqryPESQUISA_PRODUTO: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    FetchOptions.AssignedValues = [evRowsetSize, evRecordCountMode]
    SQL.Strings = (
      'select first 1000 '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_utilizar_grade,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      
        '    (case :Tabela_preco when '#39'A'#39' then Cast(Round((tb_produto.prd' +
        '_preco_venda + (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor' +
        ' as Numeric(15,2)) / 100))), 2) as Numeric(15,2))'
      
        '                        when '#39'D'#39' then Cast(Round((tb_produto.prd' +
        '_preco_venda - (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor' +
        ' as Numeric(15,2)) / 100))), 2) as Numeric(15,2))'
      
        '                        else Cast(tb_produto.prd_preco_venda as ' +
        'Numeric(15,2))'
      '    end) as prd_preco_venda,'
      '    case tb_produto.prd_controla_estoque when '#39'N'#39' then 0    '
      
        '                                        else tb_produto.prd_esto' +
        'que                '
      '    end as estoque_produto,                          '
      '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras '
      '     from tb_prod_codigo_barras   '
      '     where '
      
        '     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)        ' +
        '          '
      '     and '
      '     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)'
      '     and '
      
        '    (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')) as prd_cod_ba' +
        'rras'
      'from tb_produto'
      'where'
      '  (tb_produto.prd_empresa = :prd_empresa)'
      ' and '
      '  (tb_produto.prd_status <> '#39'I'#39')  '
      'order by tb_produto.prd_descricao')
    Left = 464
    Top = 307
    ParamData = <
      item
        Name = 'TABELA_PRECO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'TABELA_VALOR'
        DataType = ftBCD
        Precision = 18
        NumericScale = 2
        ParamType = ptInput
      end
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PRODUTOPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_PRODUTOPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PRODUTOPRD_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryPESQUISA_PRODUTOPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_PRODUTOPRD_UN_VENDA: TStringField
      DisplayLabel = 'Und.'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryPESQUISA_PRODUTOESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PRODUTOPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
      Visible = False
    end
    object fdqryPESQUISA_PRODUTOPRD_UTILIZAR_GRADE: TStringField
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      Visible = False
      Size = 1
    end
  end
  object dsPESQUISA_PRODUTO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PRODUTO
    Left = 464
    Top = 355
  end
  object fdqryTB_NFCE: TFDQuery
    OnCalcFields = fdqryTB_NFCECalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_nfce.nf_empresa,'
      '    tb_nfce.nf_id,'
      '    tb_nfce.nf_entrada_saida,'
      '    tb_nfce.nf_modelo,'
      '    tb_nfce.nf_serie,'
      '    tb_nfce.nf_subserie,'
      '    tb_nfce.nf_numero,'
      '    tb_nfce.nf_ambiente,'
      '    tb_nfce.nf_finalidade,'
      '    tb_nfce.nf_nfe_referenciada,'
      '    tb_nfce.nf_nota_fiscal_importada,'
      '    tb_nfce.nf_dt_emissao,'
      '    tb_nfce.nf_dt_lancamento,'
      '    tb_nfce.nf_natureza_operacao,'
      '    tb_nfce.nf_pedido_venda,'
      '    tb_nfce.nf_carga,'
      '    tb_nfce.nf_data_saida,'
      '    tb_nfce.nf_hora_saida,'
      '    tb_nfce.nf_cliente,'
      '    tb_nfce.nf_fornecedor,'
      '    tb_nfce.nf_volume,'
      '    tb_nfce.nf_especie,'
      '    tb_nfce.nf_marca,'
      '    tb_nfce.nf_numeracao,'
      '    tb_nfce.nf_peso_liquido,'
      '    tb_nfce.nf_peso_bruto,'
      '    tb_nfce.nf_transportador,'
      '    tb_nfce.nf_placa,'
      '    tb_nfce.nf_uf_placa,'
      '    tb_nfce.nf_rntrc,'
      '    tb_nfce.nf_tipo_frete,'
      '    tb_nfce.nf_forma_pagto,'
      '    tb_nfce.nf_dados_adicionais,'
      '    tb_nfce.nf_dados_fiscais,'
      '    tb_nfce.nf_valor_bc_icms_frete,'
      '    tb_nfce.nf_aliq_icms_frete,'
      '    tb_nfce.nf_valor_icms_frete,'
      '    tb_nfce.nf_valor_produtos,'
      '    tb_nfce.nf_valor_bc_icms,'
      '    tb_nfce.nf_valor_icms,'
      '    tb_nfce.nf_valor_bc_st,'
      '    tb_nfce.nf_valor_st,'
      '    tb_nfce.nf_valor_bc_ipi,'
      '    tb_nfce.nf_valor_ipi,'
      '    tb_nfce.nf_valor_ipi_devolv,'
      '    tb_nfce.nf_valor_pis,'
      '    tb_nfce.nf_valor_cofins,'
      '    tb_nfce.nf_valor_despesas,'
      '    tb_nfce.nf_valor_desconto,'
      '    tb_nfce.nf_valor_frete,'
      '    tb_nfce.nf_valor_seguro,'
      '    tb_nfce.nf_valor_total,'
      '    tb_nfce.nf_valor_fcp,'
      '    tb_nfce.nf_valor_fcp_icms,'
      '    tb_nfce.nf_valor_fcp_st,'
      '    tb_nfce.nf_valor_fcp_st_ret,'
      '    tb_nfce.nf_valor_icms_uf_origem,'
      '    tb_nfce.nf_valor_icms_uf_dest,'
      '    tb_nfce.nf_valor_cred_icms,'
      '    tb_nfce.nf_aliq_cred_icms,'
      '    tb_nfce.nf_usuario,'
      '    tb_nfce.nf_status,'
      '    tb_nfce.nf_valor_receber_avista,'
      '    tb_nfce.nf_valor_receber_aprazo,'
      '    tb_nfce.nf_valor_recebido_dinheiro,'
      '    tb_nfce.nf_valor_recebido_cartao,'
      '    tb_nfce.nf_valor_recebido_cheque,'
      '    tb_nfce.nf_valor_total_receber,'
      '    tb_nfce.nf_valor_total_recebido,'
      '    tb_nfce.nf_alterar_dados_volume'
      'from tb_nfce'
      'where '
      '   ('
      '      (tb_nfce.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_nfce.nf_id = :nf_id)'
      '   )')
    Left = 311
    Top = 113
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
    object fdqryTB_NFCEFC_VALOR_FCP_ICMS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP_ICMS'
    end
    object fdqryTB_NFCEFC_VALOR_FCP_ST: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP_ST'
    end
    object fdqryTB_NFCEFC_VALOR_FCP_ST_RET: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP_ST_RET'
    end
    object fdqryTB_NFCEFC_VALOR_FRETE: TCurrencyField
      DisplayLabel = 'Valor Frete'
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_NFCEFC_VALOR_SEGURO: TCurrencyField
      DisplayLabel = 'Valor Seguro'
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_NFCEFC_TOTAL_NOTA: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_NOTA'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NFCEFC_TOTAL_ACREC: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_ACREC'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NFCEFC_TOTAL_DESC: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_DESC'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NFCEFC_VALOR_IPI: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_IPI'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NFCEFC_TOTAL_PRODUTOS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_PRODUTOS'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NFCEFC_VALOR_ST: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_ST'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NFCEFC_BC_ST: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_BC_ST'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NFCEFC_VALOR_ICMS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_ICMS'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NFCEFC_BC_ICMS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_BC_ICMS'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NFCEFC_VALOR_RECEBER_APRAZO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NFCEFC_VALOR_TOTAL_RECEBIDO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NFCEFC_VALOR_RECEBIDO_CHEQUE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NFCEFC_TOTAL_RECEBER: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_NFCEFC_TOTAL_FINANCEIRO: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_FINANCEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_NFCEFC_VALOR_PIS: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_PIS'
      Calculated = True
    end
    object fdqryTB_NFCEFC_VALOR_COFINS: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_COFINS'
      Calculated = True
    end
    object fdqryTB_NFCEFC_PESO_BRUTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_BRUTO'
    end
    object fdqryTB_NFCEFC_PESO_LIQUIDO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_LIQUIDO'
    end
    object fdqryTB_NFCEFC_METRAGEM_CUBICA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_METRAGEM_CUBICA'
    end
    object fdqryTB_NFCEFC_VALOR_FCP: TCurrencyField
      DisplayLabel = 'Valor FCP'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_NFCEFC_VALOR_CRED_ICMS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_CRED_ICMS'
    end
    object fdqryTB_NFCEFC_VALOR_ICMS_UF_ORIGEM: TCurrencyField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ICMS_UF_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_NFCEFC_VALOR_ICMS_UF_DEST: TCurrencyField
      DisplayLabel = 'Valor ICMS UF Dest'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ICMS_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_NFCEFC_TOTAL_DESPESAS: TCurrencyField
      DisplayLabel = 'Total de Despesas'
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_DESPESAS'
      DisplayFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_NFCEFC_VALOR_IPI_DEV: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_IPI_DEV'
    end
    object fdqryTB_NFCENF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCENF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCENF_ENTRADA_SAIDA: TStringField
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryTB_NFCENF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryTB_NFCENF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryTB_NFCENF_SUBSERIE: TStringField
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryTB_NFCENF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryTB_NFCENF_AMBIENTE: TIntegerField
      FieldName = 'NF_AMBIENTE'
      Origin = 'NF_AMBIENTE'
    end
    object fdqryTB_NFCENF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryTB_NFCENF_NFE_REFERENCIADA: TStringField
      FieldName = 'NF_NFE_REFERENCIADA'
      Origin = 'NF_NFE_REFERENCIADA'
      Size = 44
    end
    object fdqryTB_NFCENF_NOTA_FISCAL_IMPORTADA: TIntegerField
      FieldName = 'NF_NOTA_FISCAL_IMPORTADA'
      Origin = 'NF_NOTA_FISCAL_IMPORTADA'
    end
    object fdqryTB_NFCENF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryTB_NFCENF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryTB_NFCENF_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryTB_NFCENF_PEDIDO_VENDA: TIntegerField
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryTB_NFCENF_CARGA: TIntegerField
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqryTB_NFCENF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryTB_NFCENF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryTB_NFCENF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryTB_NFCENF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryTB_NFCENF_VOLUME: TIntegerField
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryTB_NFCENF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryTB_NFCENF_MARCA: TStringField
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqryTB_NFCENF_NUMERACAO: TStringField
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqryTB_NFCENF_PESO_LIQUIDO: TBCDField
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NFCENF_PESO_BRUTO: TBCDField
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NFCENF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryTB_NFCENF_PLACA: TStringField
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqryTB_NFCENF_UF_PLACA: TStringField
      FieldName = 'NF_UF_PLACA'
      Origin = 'NF_UF_PLACA'
      Size = 2
    end
    object fdqryTB_NFCENF_RNTRC: TStringField
      FieldName = 'NF_RNTRC'
      Origin = 'NF_RNTRC'
    end
    object fdqryTB_NFCENF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryTB_NFCENF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryTB_NFCENF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryTB_NFCENF_DADOS_FISCAIS: TBlobField
      FieldName = 'NF_DADOS_FISCAIS'
      Origin = 'NF_DADOS_FISCAIS'
    end
    object fdqryTB_NFCENF_VALOR_BC_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_ALIQ_ICMS_FRETE: TBCDField
      FieldName = 'NF_ALIQ_ICMS_FRETE'
      Origin = 'NF_ALIQ_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_IPI_DEVOLV: TBCDField
      FieldName = 'NF_VALOR_IPI_DEVOLV'
      Origin = 'NF_VALOR_IPI_DEVOLV'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_PIS: TBCDField
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_COFINS: TBCDField
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_FCP: TBCDField
      FieldName = 'NF_VALOR_FCP'
      Origin = 'NF_VALOR_FCP'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_FCP_ICMS: TBCDField
      FieldName = 'NF_VALOR_FCP_ICMS'
      Origin = 'NF_VALOR_FCP_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_FCP_ST: TBCDField
      FieldName = 'NF_VALOR_FCP_ST'
      Origin = 'NF_VALOR_FCP_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_FCP_ST_RET: TBCDField
      FieldName = 'NF_VALOR_FCP_ST_RET'
      Origin = 'NF_VALOR_FCP_ST_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_ICMS_UF_ORIGEM: TBCDField
      FieldName = 'NF_VALOR_ICMS_UF_ORIGEM'
      Origin = 'NF_VALOR_ICMS_UF_ORIGEM'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_ICMS_UF_DEST: TBCDField
      FieldName = 'NF_VALOR_ICMS_UF_DEST'
      Origin = 'NF_VALOR_ICMS_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_CRED_ICMS: TBCDField
      FieldName = 'NF_VALOR_CRED_ICMS'
      Origin = 'NF_VALOR_CRED_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_ALIQ_CRED_ICMS: TBCDField
      FieldName = 'NF_ALIQ_CRED_ICMS'
      Origin = 'NF_ALIQ_CRED_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_USUARIO: TIntegerField
      FieldName = 'NF_USUARIO'
      Origin = 'NF_USUARIO'
    end
    object fdqryTB_NFCENF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryTB_NFCENF_VALOR_RECEBER_AVISTA: TBCDField
      FieldName = 'NF_VALOR_RECEBER_AVISTA'
      Origin = 'NF_VALOR_RECEBER_AVISTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_RECEBER_APRAZO: TBCDField
      FieldName = 'NF_VALOR_RECEBER_APRAZO'
      Origin = 'NF_VALOR_RECEBER_APRAZO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'NF_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'NF_VALOR_RECEBIDO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'NF_VALOR_RECEBIDO_CARTAO'
      Origin = 'NF_VALOR_RECEBIDO_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'NF_VALOR_RECEBIDO_CHEQUE'
      Origin = 'NF_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'NF_VALOR_TOTAL_RECEBER'
      Origin = 'NF_VALOR_TOTAL_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'NF_VALOR_TOTAL_RECEBIDO'
      Origin = 'NF_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCENF_ALTERAR_DADOS_VOLUME: TStringField
      FieldName = 'NF_ALTERAR_DADOS_VOLUME'
      Origin = 'NF_ALTERAR_DADOS_VOLUME'
      Size = 1
    end
  end
  object fdqryPESQUISA_CONV_UNIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_produto_unidade.prdu_unidade,'
      '    tb_produto_unidade.prdu_preco_venda,'
      '    tb_produto_unidade.prdu_produto,'
      '    tb_produto_unidade.prdu_sequencia,'
      '    tb_produto_unidade.prdu_fator_conversao,'
      '    tb_produto_unidade.prdu_quantidade,'
      '    tb_produto_unidade.prdu_cod_barras,'
      '    tb_produto.prd_descricao'
      'from tb_produto_unidade'
      
        '   left outer join tb_produto on (tb_produto_unidade.prdu_empres' +
        'a = tb_produto.prd_empresa) and (tb_produto_unidade.prdu_produto' +
        ' = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_produto_unidade.prdu_empresa = :prdu_empresa)'
      '   and '
      '      (tb_produto_unidade.prdu_produto = :prdu_produto)'
      '   )')
    Left = 634
    Top = 16
    ParamData = <
      item
        Name = 'PRDU_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDU_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_CONV_UNIDADEPRDU_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PRDU_SEQUENCIA'
      Origin = 'PRDU_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CONV_UNIDADEPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'PRDU_UNIDADE'
      Origin = 'PRDU_UNIDADE'
      Size = 3
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRDU_PRECO_VENDA'
      Origin = 'PRDU_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRDU_PRODUTO'
      Origin = 'PRDU_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'PRDU_FATOR_CONVERSAO'
      Origin = 'PRDU_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDU_QUANTIDADE'
      Origin = 'PRDU_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'PRDU_COD_BARRAS'
      Origin = 'PRDU_COD_BARRAS'
    end
  end
  object dsPESQUISA_CONV_UNIDADE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CONV_UNIDADE
    Left = 634
    Top = 65
  end
  object ACBrNFe: TACBrNFe
    MAIL = ACBrMail
    Configuracoes.Geral.SSLLib = libCustom
    Configuracoes.Geral.SSLCryptLib = cryWinCrypt
    Configuracoes.Geral.SSLHttpLib = httpWinHttp
    Configuracoes.Geral.SSLXmlSignLib = xsMsXml
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.ModeloDF = moNFCe
    Configuracoes.Geral.AtualizarXMLCancelado = True
    Configuracoes.Geral.VersaoQRCode = veqr200
    Configuracoes.Geral.CamposFatObrigatorios = False
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'MG'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.AjustaAguardaConsultaRet = True
    Configuracoes.WebServices.Salvar = True
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.RespTec.IdCSRT = 0
    DANFE = ACBrNFeDANFEFast
    Left = 53
    Top = 65
  end
end
