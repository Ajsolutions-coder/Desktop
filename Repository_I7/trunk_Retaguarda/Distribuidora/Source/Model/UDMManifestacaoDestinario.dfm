object DMManifestacaoDestinatario: TDMManifestacaoDestinatario
  OldCreateOrder = False
  Height = 496
  Width = 780
  object fdtrnsManifestacaoDestinatario: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 40
  end
  object ACBrNFeNota: TACBrNFe
    Configuracoes.Geral.SSLLib = libCapicom
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.VersaoDF = ve200
    Configuracoes.Geral.IncluirQRCodeXMLNFCe = False
    Configuracoes.WebServices.UF = 'MG'
    Configuracoes.WebServices.AguardarConsultaRet = 15000
    Configuracoes.WebServices.AjustaAguardaConsultaRet = True
    Configuracoes.WebServices.QuebradeLinha = '|'
    DANFE = ACBrNFeDANFEFast
    Left = 264
    Top = 56
  end
  object ACBrNFeDANFEFast: TACBrNFeDANFEFR
    ACBrNFe = ACBrNFeNota
    PathPDF = 'C:\Program Files (x86)\Embarcadero\RAD Studio\12.0\bin\'
    MostrarPreview = True
    MostrarStatus = True
    TipoDANFE = tiRetrato
    NumCopias = 1
    ImprimeNomeFantasia = False
    ImprimirDescPorc = False
    ImprimirTotalLiquido = False
    MargemInferior = 0.800000000000000000
    MargemSuperior = 0.800000000000000000
    MargemEsquerda = 0.600000000000000000
    MargemDireita = 0.510000000000000000
    CasasDecimais.Formato = tdetInteger
    CasasDecimais._qCom = 2
    CasasDecimais._vUnCom = 2
    CasasDecimais._Mask_qCom = '###,###,###,##0.00'
    CasasDecimais._Mask_vUnCom = '###,###,###,##0.00'
    ExibirResumoCanhoto = False
    FormularioContinuo = False
    ExpandirLogoMarca = True
    TamanhoFonte_DemaisCampos = 10
    ProdutosPorPagina = 0
    ImprimirDetalhamentoEspecifico = True
    NFeCancelada = False
    ImprimirItens = True
    ViaConsumidor = True
    TamanhoLogoHeight = 0
    TamanhoLogoWidth = 0
    RecuoEndereco = 0
    RecuoEmpresa = 0
    LogoemCima = False
    TamanhoFonteEndereco = 0
    RecuoLogo = 0
    TributosSeparadamente = False
    EspessuraBorda = 1
    ShowDialog = True
    ExibirTotalTributosItem = True
    ExibeCampoFatura = True
    TributosPercentual = ptValorProdutos
    ImprimirUnQtVlComercial = iuComercial
    Detalhado = False
    DescricaoViaEstabelec = 'Via do Consumidor'
    ExpandirDadosAdicionaisAuto = False
    ImprimirDadosArma = True
    QuebraLinhaEmDetalhamentoEspecifico = True
    IncorporarBackgroundPdf = True
    IncorporarFontesPdf = True
    Left = 424
    Top = 40
  end
  object fdqryLISTA_NOTA_DESTINADA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifestacaoDestinatario
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_destinada.nfd_id,'
      '    tb_nota_fiscal_destinada.nfd_empresa,'
      '    tb_nota_fiscal_destinada.nfd_chave_acesso,'
      '    tb_nota_fiscal_destinada.nfd_cnpj_cpf,'
      '    tb_nota_fiscal_destinada.nfd_ie,'
      '    tb_nota_fiscal_destinada.nfd_rsocial_nome,'
      '    tb_nota_fiscal_destinada.nfd_dt_emissao,'
      '    tb_nota_fiscal_destinada.nfd_tipo_nf,'
      '    tb_nota_fiscal_destinada.nfd_valor,'
      '    tb_nota_fiscal_destinada.nfd_dig_val,'
      '    tb_nota_fiscal_destinada.nfd_dh_recebimento,'
      '    tb_nota_fiscal_destinada.nfd_situacao_nf,'
      '    tb_nota_fiscal_destinada.nfd_confirmacao,'
      '    tb_nota_fiscal_destinada.nfd_ultimo_nsu,'
      '    tb_nota_fiscal_destinada.nfd_nsu,'
      '    tb_nota_fiscal_destinada.nfd_dh_resposta,'
      '    tb_nota_fiscal_destinada.nfd_protocolo_confirmacao,'
      '    tb_nota_fiscal_destinada.nfd_cod_retorno,'
      '    tb_nota_fiscal_destinada.nfd_msg_retorno,'
      '    tb_nota_fiscal_destinada.nfd_dh_confirmacao,'
      '    tb_nota_fiscal_destinada.nfd_justificativa'
      'from tb_nota_fiscal_destinada'
      'where '
      '   ('
      '      (tb_nota_fiscal_destinada.nfd_empresa = :nfd_empresa)'
      '   )'
      'order by tb_nota_fiscal_destinada.nfd_id desc')
    Left = 96
    Top = 104
    ParamData = <
      item
        Name = 'NFD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_NOTA_DESTINADANFD_EMPRESA: TIntegerField
      FieldName = 'NFD_EMPRESA'
      Origin = 'NFD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_DESTINADANFD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NFD_ID'
      Origin = 'NFD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_DESTINADANFD_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave Acesso'
      FieldName = 'NFD_CHAVE_ACESSO'
      Origin = 'NFD_CHAVE_ACESSO'
      EditMask = '#### #### #### #### #### #### #### #### #### #### ####;0'
      Size = 44
    end
    object fdqryLISTA_NOTA_DESTINADANFD_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'NFD_CNPJ_CPF'
      Origin = 'NFD_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_NOTA_DESTINADANFD_IE: TStringField
      DisplayLabel = 'Insc. Estadual'
      FieldName = 'NFD_IE'
      Origin = 'NFD_IE'
      Size = 18
    end
    object fdqryLISTA_NOTA_DESTINADANFD_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'NFD_RSOCIAL_NOME'
      Origin = 'NFD_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_NOTA_DESTINADANFD_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'NFD_DT_EMISSAO'
      Origin = 'NFD_DT_EMISSAO'
    end
    object fdqryLISTA_NOTA_DESTINADANFD_TIPO_NF: TStringField
      DisplayLabel = 'Tipo Nota Fiscal'
      FieldName = 'NFD_TIPO_NF'
      Origin = 'NFD_TIPO_NF'
      Size = 1
    end
    object fdqryLISTA_NOTA_DESTINADANFD_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'NFD_VALOR'
      Origin = 'NFD_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_DESTINADANFD_DIG_VAL: TStringField
      DisplayLabel = 'Dig. Val'
      FieldName = 'NFD_DIG_VAL'
      Origin = 'NFD_DIG_VAL'
      Size = 50
    end
    object fdqryLISTA_NOTA_DESTINADANFD_DH_RECEBIMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Recebimento'
      FieldName = 'NFD_DH_RECEBIMENTO'
      Origin = 'NFD_DH_RECEBIMENTO'
    end
    object fdqryLISTA_NOTA_DESTINADANFD_SITUACAO_NF: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'NFD_SITUACAO_NF'
      Origin = 'NFD_SITUACAO_NF'
      Size = 1
    end
    object fdqryLISTA_NOTA_DESTINADANFD_CONFIRMACAO: TStringField
      DisplayLabel = 'Manifesta'#231#227'o'
      FieldName = 'NFD_CONFIRMACAO'
      Origin = 'NFD_CONFIRMACAO'
      Size = 1
    end
    object fdqryLISTA_NOTA_DESTINADANFD_ULTIMO_NSU: TStringField
      DisplayLabel = 'Ultimo NSU'
      FieldName = 'NFD_ULTIMO_NSU'
      Origin = 'NFD_ULTIMO_NSU'
      Size = 40
    end
    object fdqryLISTA_NOTA_DESTINADANFD_DH_RESPOSTA: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Resposta'
      FieldName = 'NFD_DH_RESPOSTA'
      Origin = 'NFD_DH_RESPOSTA'
    end
    object fdqryLISTA_NOTA_DESTINADANFD_PROTOCOLO_CONFIRMACAO: TStringField
      DisplayLabel = 'Protocolo Confirma'#231#227'o'
      FieldName = 'NFD_PROTOCOLO_CONFIRMACAO'
      Origin = 'NFD_PROTOCOLO_CONFIRMACAO'
      Size = 50
    end
    object fdqryLISTA_NOTA_DESTINADANFD_COD_RETORNO: TIntegerField
      DisplayLabel = 'C'#243'd. Retorno'
      FieldName = 'NFD_COD_RETORNO'
      Origin = 'NFD_COD_RETORNO'
    end
    object fdqryLISTA_NOTA_DESTINADANFD_MSG_RETORNO: TStringField
      DisplayLabel = 'Mensagem Retorno'
      FieldName = 'NFD_MSG_RETORNO'
      Origin = 'NFD_MSG_RETORNO'
      Size = 200
    end
    object fdqryLISTA_NOTA_DESTINADANFD_DH_CONFIRMACAO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Confirma'#231#227'o'
      FieldName = 'NFD_DH_CONFIRMACAO'
      Origin = 'NFD_DH_CONFIRMACAO'
    end
    object fdqryLISTA_NOTA_DESTINADANFD_NSU: TStringField
      DisplayLabel = 'NSU'
      FieldName = 'NFD_NSU'
      Origin = 'NFD_NSU'
      Size = 40
    end
    object fdqryLISTA_NOTA_DESTINADANFD_JUSTIFICATIVA: TStringField
      DisplayLabel = 'Justificativa'
      FieldName = 'NFD_JUSTIFICATIVA'
      Origin = 'NFD_JUSTIFICATIVA'
      Size = 255
    end
  end
  object dsLISTA_NOTA_DESTINADA: TDataSource
    DataSet = fdqryLISTA_NOTA_DESTINADA
    Left = 96
    Top = 160
  end
end
