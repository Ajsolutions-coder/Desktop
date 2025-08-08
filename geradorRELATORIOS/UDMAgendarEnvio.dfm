object DMAgendarEnvio: TDMAgendarEnvio
  Height = 451
  Width = 873
  object fdtrnsAgendarEnvio: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 88
    Top = 16
  end
  object fdqryTB_AGENDAR_ENVIO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendarEnvio
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_agendar_envio.agd_id,'
      '    tb_agendar_envio.agd_empresa,'
      '    tb_agendar_envio.agd_status,'
      '    tb_agendar_envio.agd_dt_lancamento,'
      '    tb_agendar_envio.agd_usuario,'
      '    tb_agendar_envio.agd_descricao,'
      '    tb_agendar_envio.agd_destinatarios,'
      '    tb_agendar_envio.agd_destinatarios_whatsapp,'
      '    tb_agendar_envio.agd_assunto,'
      '    tb_agendar_envio.agd_mensagem,'
      '    tb_agendar_envio.agd_tipo_envio,'
      '    tb_agendar_envio.agd_dia,'
      '    tb_agendar_envio.agd_hora,'
      '    tb_agendar_envio.agd_data,'
      '    tb_agendar_envio.agd_mes, '
      '    tb_agendar_envio.agd_xml_mes_anterior,'
      '    tb_agendar_envio.agd_enviar_sped, '
      '    tb_agendar_envio.agd_enviar_sped_piscofins, '
      '    tb_agendar_envio.agd_enviar_sintegra ,'
      '    tb_agendar_envio.AGD_TODAS_EMPRESAS,'
      '    tb_agendar_envio.AGD_SALVAR_XMLS'
      ''
      ''
      'from tb_agendar_envio'
      'where '
      '   ('
      '      (tb_agendar_envio.agd_id = :agd_id)'
      '   )')
    Left = 264
    Top = 80
    ParamData = <
      item
        Name = 'AGD_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_AGENDAR_ENVIOAGD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'AGD_ID'
      Origin = 'AGD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_AGENDAR_ENVIOAGD_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'AGD_EMPRESA'
      Origin = 'AGD_EMPRESA'
    end
    object fdqryTB_AGENDAR_ENVIOAGD_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'AGD_DT_LANCAMENTO'
      Origin = 'AGD_DT_LANCAMENTO'
    end
    object fdqryTB_AGENDAR_ENVIOAGD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'AGD_STATUS'
      Origin = 'AGD_STATUS'
      Size = 1
    end
    object fdqryTB_AGENDAR_ENVIOAGD_DATA: TDateField
      DisplayLabel = 'Data'
      FieldName = 'AGD_DATA'
      Origin = 'AGD_DATA'
    end
    object fdqryTB_AGENDAR_ENVIOAGD_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'AGD_USUARIO'
      Origin = 'AGD_USUARIO'
    end
    object fdqryTB_AGENDAR_ENVIOAGD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'AGD_DESCRICAO'
      Origin = 'AGD_DESCRICAO'
      Size = 100
    end
    object fdqryTB_AGENDAR_ENVIOAGD_DESTINATARIOS: TBlobField
      DisplayLabel = 'Destinat'#225'rios'
      FieldName = 'AGD_DESTINATARIOS'
      Origin = 'AGD_DESTINATARIOS'
    end
    object fdqryTB_AGENDAR_ENVIOAGD_ASSUNTO: TStringField
      DisplayLabel = 'Assunto'
      FieldName = 'AGD_ASSUNTO'
      Origin = 'AGD_ASSUNTO'
      Size = 200
    end
    object fdqryTB_AGENDAR_ENVIOAGD_MENSAGEM: TBlobField
      DisplayLabel = 'Mensagem'
      FieldName = 'AGD_MENSAGEM'
      Origin = 'AGD_MENSAGEM'
    end
    object fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO: TStringField
      DisplayLabel = 'Tipo Envio'
      FieldName = 'AGD_TIPO_ENVIO'
      Origin = 'AGD_TIPO_ENVIO'
      Size = 1
    end
    object fdqryTB_AGENDAR_ENVIOAGD_DIA: TIntegerField
      DisplayLabel = 'Dia'
      FieldName = 'AGD_DIA'
      Origin = 'AGD_DIA'
    end
    object fdqryTB_AGENDAR_ENVIOAGD_HORA: TTimeField
      DisplayLabel = 'Hora'
      FieldName = 'AGD_HORA'
      Origin = 'AGD_HORA'
    end
    object fdqryTB_AGENDAR_ENVIOAGD_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'AGD_MES'
      Origin = 'AGD_MES'
    end
    object fdqryTB_AGENDAR_ENVIOAGD_XML_MES_ANTERIOR: TStringField
      DisplayLabel = 'Enviar Xml M'#234's Anterior'
      FieldName = 'AGD_XML_MES_ANTERIOR'
      Origin = 'AGD_XML_MES_ANTERIOR'
      Size = 1
    end
    object fdqryTB_AGENDAR_ENVIOAGD_ENVIAR_SPED: TStringField
      DisplayLabel = 'Enviar Sped Fiscal'
      FieldName = 'AGD_ENVIAR_SPED'
      Origin = 'AGD_ENVIAR_SPED'
      Size = 1
    end
    object fdqryTB_AGENDAR_ENVIOAGD_ENVIAR_SPED_PISCOFINS: TStringField
      DisplayLabel = 'Enviar Sped PIS COFINS'
      FieldName = 'AGD_ENVIAR_SPED_PISCOFINS'
      Origin = 'AGD_ENVIAR_SPED_PISCOFINS'
      Size = 1
    end
    object fdqryTB_AGENDAR_ENVIOAGD_ENVIAR_SINTEGRA: TStringField
      DisplayLabel = 'Enviar Sintegra'
      FieldName = 'AGD_ENVIAR_SINTEGRA'
      Origin = 'AGD_ENVIAR_SINTEGRA'
      Size = 1
    end
    object fdqryTB_AGENDAR_ENVIOAGD_TODAS_EMPRESAS: TStringField
      FieldName = 'AGD_TODAS_EMPRESAS'
      Origin = 'AGD_TODAS_EMPRESAS'
      Size = 1
    end
    object fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS: TStringField
      FieldName = 'AGD_SALVAR_XMLS'
      Origin = 'AGD_SALVAR_XMLS'
      Size = 300
    end
    object fdqryTB_AGENDAR_ENVIOAGD_DESTINATARIOS_WHATSAPP: TBlobField
      FieldName = 'AGD_DESTINATARIOS_WHATSAPP'
      Origin = 'AGD_DESTINATARIOS_WHATSAPP'
    end
  end
  object fdqryLISTA_AGENDAR_ENVIO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendarEnvio
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_agendar_envio.agd_id,'
      '    tb_agendar_envio.agd_status,'
      '    tb_agendar_envio.agd_empresa,'
      '    tb_agendar_envio.agd_dt_lancamento,'
      '    tb_agendar_envio.agd_usuario,'
      '    tb_agendar_envio.agd_descricao,'
      '    tb_agendar_envio.agd_destinatarios,'
      '    tb_agendar_envio.agd_assunto,'
      '    tb_agendar_envio.agd_mensagem,'
      '    tb_agendar_envio.agd_tipo_envio,'
      '    tb_agendar_envio.agd_dia,'
      '    tb_agendar_envio.agd_hora,'
      '    tb_agendar_envio.agd_data,'
      '    tb_agendar_envio.agd_mes,'
      '    tb_agendar_envio.AGD_TODAS_EMPRESAS,'
      '    tb_agendar_envio.AGD_SALVAR_XMLS,'
      ''
      
        '    case tb_agendar_envio.agd_tipo_envio when '#39'D'#39' then '#39'HORA: '#39' ' +
        '|| extract(hour from tb_agendar_envio.agd_hora) || '#39':'#39' || extrac' +
        't(minute from tb_agendar_envio.agd_hora)'
      
        '                                         when '#39'M'#39' then '#39'DIA: '#39' |' +
        '| tb_agendar_envio.agd_dia'
      
        '                                         when '#39'A'#39' then '#39'DIA: '#39' |' +
        '| tb_agendar_envio.agd_dia || '#39' DE '#39' || (case tb_agendar_envio.a' +
        'gd_mes when 1 then '#39'JANEIRO'#39
      
        '                                                                ' +
        '                                 when 2 then '#39'FEVEREIRO'#39
      
        '                                                                ' +
        '                                 when 3 then '#39'MAR'#199'O'#39
      
        '                                                                ' +
        '                                 when 4 then '#39'ABRIL'#39
      
        '                                                                ' +
        '                                 when 5 then '#39'MAIO'#39
      
        '                                                                ' +
        '                                 when 6 then '#39'JUNHO'#39
      
        '                                                                ' +
        '                                 when 7 then '#39'JULHO'#39
      
        '                                                                ' +
        '                                 when 8 then '#39'AGOSTO'#39
      
        '                                                                ' +
        '                                 when 9 then '#39'SETEMBRO'#39
      
        '                                                                ' +
        '                                 when 10 then '#39'OUTUBRO'#39
      
        '                                                                ' +
        '                                 when 11 then '#39'NOVEMBRO'#39
      
        '                                                                ' +
        '                                 when 12 then '#39'DEZEMBRO'#39
      
        '                                                                ' +
        '                               end)'
      
        '                                         when '#39'S'#39' then '#39'DIA: '#39' |' +
        '| (case tb_agendar_envio.agd_dia when 1 then '#39'DOMINGO'#39
      
        '                                                                ' +
        '                                 when 2 then '#39'SEGUNDA-FEIRA'#39
      
        '                                                                ' +
        '                                 when 3 then '#39'TER'#199'A-FEIRA'#39
      
        '                                                                ' +
        '                                 when 4 then '#39'QUARTA-FEIRA'#39
      
        '                                                                ' +
        '                                 when 5 then '#39'QUINTA-FEIRA'#39
      
        '                                                                ' +
        '                                 when 6 then '#39'SEXTA-FEIRA'#39
      
        '                                                                ' +
        '                                 when 7 then '#39'S'#193'BADO'#39
      
        '                                                                ' +
        '    end)'
      '    end as QUANDO_ENVIAR'
      'from tb_agendar_envio'
      'order by tb_agendar_envio.agd_descricao')
    Left = 88
    Top = 80
    object fdqryLISTA_AGENDAR_ENVIOAGD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'AGD_ID'
      Origin = 'AGD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'AGD_STATUS'
      Origin = 'AGD_STATUS'
      Size = 1
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'AGD_EMPRESA'
      Origin = 'AGD_EMPRESA'
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'AGD_DT_LANCAMENTO'
      Origin = 'AGD_DT_LANCAMENTO'
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'AGD_USUARIO'
      Origin = 'AGD_USUARIO'
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'AGD_DESCRICAO'
      Origin = 'AGD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_DESTINATARIOS: TBlobField
      DisplayLabel = 'Destinat'#225'rios'
      FieldName = 'AGD_DESTINATARIOS'
      Origin = 'AGD_DESTINATARIOS'
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_ASSUNTO: TStringField
      DisplayLabel = 'Assunto'
      FieldName = 'AGD_ASSUNTO'
      Origin = 'AGD_ASSUNTO'
      Size = 200
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_MENSAGEM: TBlobField
      DisplayLabel = 'Mensagem'
      FieldName = 'AGD_MENSAGEM'
      Origin = 'AGD_MENSAGEM'
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_TIPO_ENVIO: TStringField
      DisplayLabel = 'Tipo Envio'
      FieldName = 'AGD_TIPO_ENVIO'
      Origin = 'AGD_TIPO_ENVIO'
      Size = 1
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_DIA: TIntegerField
      DisplayLabel = 'Dia'
      FieldName = 'AGD_DIA'
      Origin = 'AGD_DIA'
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_HORA: TTimeField
      DisplayLabel = 'Hora'
      FieldName = 'AGD_HORA'
      Origin = 'AGD_HORA'
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_DATA: TDateField
      DisplayLabel = 'Data'
      FieldName = 'AGD_DATA'
      Origin = 'AGD_DATA'
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'AGD_MES'
      Origin = 'AGD_MES'
    end
    object fdqryLISTA_AGENDAR_ENVIOQUANDO_ENVIAR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Quando enviar'
      FieldName = 'QUANDO_ENVIAR'
      Origin = 'QUANDO_ENVIAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 29
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_TODAS_EMPRESAS: TStringField
      FieldName = 'AGD_TODAS_EMPRESAS'
      Origin = 'AGD_TODAS_EMPRESAS'
      Size = 1
    end
    object fdqryLISTA_AGENDAR_ENVIOAGD_SALVAR_XMLS: TStringField
      FieldName = 'AGD_SALVAR_XMLS'
      Origin = 'AGD_SALVAR_XMLS'
      Size = 300
    end
  end
  object fdqryLISTA_AGENDAR_RELATORIOS: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendarEnvio
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_agendar_relatorios.agdr_agendar_envio,'
      '    tb_agendar_relatorios.agdr_sequencia,'
      '    tb_agendar_relatorios.agdr_empresa,'
      '    tb_agendar_relatorios.agdr_relatorioarquivo,'
      '    relatorioarquivo.nome,'
      '    relatorioarquivo.descricao,'
      '    relatorioarquivo.cdpastamae,'
      '    relatoriopasta.nome as nome_pasta'
      'from tb_agendar_relatorios'
      
        '   left outer join relatorioarquivo on (tb_agendar_relatorios.ag' +
        'dr_relatorioarquivo = relatorioarquivo.cdarquivo)'
      
        '   left outer join relatoriopasta on (relatorioarquivo.cdpastama' +
        'e = relatoriopasta.cdpasta)'
      'where '
      '   ('
      
        '      (tb_agendar_relatorios.agdr_agendar_envio = :agdr_agendar_' +
        'envio)'
      '   )'
      'order by relatorioarquivo.nome')
    Left = 456
    Top = 81
    ParamData = <
      item
        Name = 'AGDR_AGENDAR_ENVIO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_AGENDAR_RELATORIOSAGDR_AGENDAR_ENVIO: TIntegerField
      FieldName = 'AGDR_AGENDAR_ENVIO'
      Origin = 'AGDR_AGENDAR_ENVIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_AGENDAR_RELATORIOSAGDR_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'AGDR_SEQUENCIA'
      Origin = 'AGDR_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_AGENDAR_RELATORIOSAGDR_EMPRESA: TIntegerField
      FieldName = 'AGDR_EMPRESA'
      Origin = 'AGDR_EMPRESA'
    end
    object fdqryLISTA_AGENDAR_RELATORIOSAGDR_RELATORIOARQUIVO: TStringField
      DisplayLabel = 'C'#243'digo Relat'#243'rio'
      FieldName = 'AGDR_RELATORIOARQUIVO'
      Origin = 'AGDR_RELATORIOARQUIVO'
    end
    object fdqryLISTA_AGENDAR_RELATORIOSNOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Relat'#243'rio'
      FieldName = 'NOME'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryLISTA_AGENDAR_RELATORIOSCDPASTAMAE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pasta'
      FieldName = 'CDPASTAMAE'
      Origin = 'CDPASTAMAE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_AGENDAR_RELATORIOSDESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Relat'#243'rio'
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryLISTA_AGENDAR_RELATORIOSNOME_PASTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pasta'
      FieldName = 'NOME_PASTA'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object dsLISTA_AGENDAR_ENVIO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_AGENDAR_ENVIO
    Left = 88
    Top = 136
  end
  object dsTB_AGENDAR_ENVIO: TDataSource
    DataSet = fdqryTB_AGENDAR_ENVIO
    Left = 264
    Top = 136
  end
  object dsLISTA_AGENDAR_RELATORIOS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_AGENDAR_RELATORIOS
    Left = 456
    Top = 133
  end
  object fdqryLISTA_ENVIO_RELATORIO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendarEnvio
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_envio_relatorio.env_id,'
      '    tb_envio_relatorio.env_agendar_envio,'
      '    tb_envio_relatorio.env_empresa,'
      '    tb_envio_relatorio.env_dt_lancamento,'
      '    tb_envio_relatorio.env_usuario,'
      '    tb_envio_relatorio.env_destinatarios,'
      '    tb_envio_relatorio.env_relatorios,'
      '    tb_usuario.usu_nome'
      'from tb_envio_relatorio'
      
        '   left outer join tb_usuario on (tb_envio_relatorio.env_usuario' +
        ' = tb_usuario.usu_id)'
      'where '
      '   ('
      
        '      (tb_envio_relatorio.env_agendar_envio = :env_agendar_envio' +
        ')'
      '   )'
      'order by tb_envio_relatorio.env_dt_lancamento desc')
    Left = 88
    Top = 208
    ParamData = <
      item
        Name = 'ENV_AGENDAR_ENVIO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_ENVIO_RELATORIOENV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ENV_ID'
      Origin = 'ENV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ENVIO_RELATORIOENV_AGENDAR_ENVIO: TIntegerField
      DisplayLabel = 'Agendar Envio'
      FieldName = 'ENV_AGENDAR_ENVIO'
      Origin = 'ENV_AGENDAR_ENVIO'
    end
    object fdqryLISTA_ENVIO_RELATORIOENV_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'ENV_EMPRESA'
      Origin = 'ENV_EMPRESA'
    end
    object fdqryLISTA_ENVIO_RELATORIOENV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'ENV_DT_LANCAMENTO'
      Origin = 'ENV_DT_LANCAMENTO'
    end
    object fdqryLISTA_ENVIO_RELATORIOENV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'ENV_USUARIO'
      Origin = 'ENV_USUARIO'
    end
    object fdqryLISTA_ENVIO_RELATORIOENV_DESTINATARIOS: TBlobField
      DisplayLabel = 'Destinat'#225'rios'
      FieldName = 'ENV_DESTINATARIOS'
      Origin = 'ENV_DESTINATARIOS'
    end
    object fdqryLISTA_ENVIO_RELATORIOENV_RELATORIOS: TBlobField
      DisplayLabel = 'Relat'#243'rios'
      FieldName = 'ENV_RELATORIOS'
      Origin = 'ENV_RELATORIOS'
    end
    object fdqryLISTA_ENVIO_RELATORIOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_ENVIO_RELATORIO: TDataSource
    DataSet = fdqryLISTA_ENVIO_RELATORIO
    Left = 88
    Top = 256
  end
  object fdqryLISTA_NOTA_FISCAL: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendarEnvio
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_emitir_receber,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal_nfe.nfe_xml,'
      '    tb_nota_fiscal_nfe.nfe_xml_canc'
      'from tb_nota_fiscal_nfe'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_nfe.nfe_emp' +
        'resa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_nfe.nfe_no' +
        'tafiscal = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_nfe.nfe_empresa = :nfe_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_status = :nf_status)'
      '   and '
      '      (tb_nota_fiscal.nf_modelo = :nf_modelo) '
      '   and '
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   and '
      '      not(tb_nota_fiscal_nfe.nfe_xml is null)'
      '   )')
    Left = 264
    Top = 208
    ParamData = <
      item
        Name = 'NFE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NF_STATUS'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'NF_MODELO'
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
    object fdqryLISTA_NOTA_FISCALNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
    end
    object fdqryLISTA_NOTA_FISCALNF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNFE_XML: TBlobField
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
    end
    object fdqryLISTA_NOTA_FISCALNFE_XML_CANC: TBlobField
      FieldName = 'NFE_XML_CANC'
      Origin = 'NFE_XML_CANC'
    end
    object fdqryLISTA_NOTA_FISCALNFE_CHAVE_ACESSO: TStringField
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryLISTA_NOTA_FISCALNF_EMITIR_RECEBER: TStringField
      DisplayLabel = 'Emitir / Receber'
      FieldName = 'NF_EMITIR_RECEBER'
      Origin = 'NF_EMITIR_RECEBER'
      Size = 1
    end
  end
  object fdqryLISTA_NOTA_FISCAL_NFE_INUT: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendarEnvio
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_nfe_inut.nfein_empresa,'
      '    tb_nota_fiscal_nfe_inut.nfein_modelo,'
      '    tb_nota_fiscal_nfe_inut.nfein_serie,'
      '    tb_nota_fiscal_nfe_inut.nfein_nr_inicial,'
      '    tb_nota_fiscal_nfe_inut.nfein_nr_final,'
      '    tb_nota_fiscal_nfe_inut.nfein_status,'
      '    tb_nota_fiscal_nfe_inut.nfein_cod_retorno,'
      '    tb_nota_fiscal_nfe_inut.nfein_msg_retorno,'
      '    tb_nota_fiscal_nfe_inut.nfein_dt_inutilizacao,'
      '    tb_nota_fiscal_nfe_inut.nfein_dt_lancamento,'
      '    tb_nota_fiscal_nfe_inut.nfein_justificativa,'
      '    tb_nota_fiscal_nfe_inut.nfein_usuario,'
      '    tb_nota_fiscal_nfe_inut.nfein_ano,'
      '    tb_nota_fiscal_nfe_inut.nfein_ambiente,'
      '    tb_nota_fiscal_nfe_inut.nfein_protocolo,'
      '    tb_nota_fiscal_nfe_inut.nfein_xml,'
      '    tb_nota_fiscal_nfe_inut.nfein_data_hora_inut,'
      '    tb_usuario.usu_nome'
      'from tb_nota_fiscal_nfe_inut'
      
        '   left outer join tb_usuario on (tb_nota_fiscal_nfe_inut.nfein_' +
        'usuario = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_nfe_inut.nfein_empresa = :nfein_empresa)'
      '    and '
      '      (tb_nota_fiscal_nfe_inut.nfein_modelo = :nfein_modelo)'
      '    and'
      
        '      (tb_nota_fiscal_nfe_inut.nfein_dt_inutilizacao between :da' +
        'ta_inicial and :data_final)'
      '    and '
      '      not(tb_nota_fiscal_nfe_inut.nfein_xml is null)'
      '   )'
      'order by tb_nota_fiscal_nfe_inut.nfein_dt_lancamento desc')
    Left = 261
    Top = 256
    ParamData = <
      item
        Name = 'NFEIN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFEIN_MODELO'
        DataType = ftString
        ParamType = ptInput
        Size = 2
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
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_EMPRESA: TIntegerField
      FieldName = 'NFEIN_EMPRESA'
      Origin = 'NFEIN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NFEIN_MODELO'
      Origin = 'NFEIN_MODELO'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NFEIN_SERIE'
      Origin = 'NFEIN_SERIE'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_NR_INICIAL: TIntegerField
      DisplayLabel = 'Inicial'
      FieldName = 'NFEIN_NR_INICIAL'
      Origin = 'NFEIN_NR_INICIAL'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_NR_FINAL: TIntegerField
      DisplayLabel = 'Final'
      FieldName = 'NFEIN_NR_FINAL'
      Origin = 'NFEIN_NR_FINAL'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'NFEIN_ANO'
      Origin = 'NFEIN_ANO'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_DT_INUTILIZACAO: TDateField
      DisplayLabel = 'Data Inutiliza'#231#227'o'
      FieldName = 'NFEIN_DT_INUTILIZACAO'
      Origin = 'NFEIN_DT_INUTILIZACAO'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Inutiliza'#231#227'o'
      FieldName = 'NFEIN_DT_LANCAMENTO'
      Origin = 'NFEIN_DT_LANCAMENTO'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_JUSTIFICATIVA: TStringField
      DisplayLabel = 'Justificativa'
      FieldName = 'NFEIN_JUSTIFICATIVA'
      Origin = 'NFEIN_JUSTIFICATIVA'
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'NFEIN_USUARIO'
      Origin = 'NFEIN_USUARIO'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_AMBIENTE: TIntegerField
      DisplayLabel = 'Ambiente'
      FieldName = 'NFEIN_AMBIENTE'
      Origin = 'NFEIN_AMBIENTE'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_PROTOCOLO: TStringField
      DisplayLabel = 'Protocolo'
      FieldName = 'NFEIN_PROTOCOLO'
      Origin = 'NFEIN_PROTOCOLO'
      Size = 50
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_XML: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'NFEIN_XML'
      Origin = 'NFEIN_XML'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_DATA_HORA_INUT: TSQLTimeStampField
      DisplayLabel = 'Data e hora Inutiliza'#231#227'o'
      FieldName = 'NFEIN_DATA_HORA_INUT'
      Origin = 'NFEIN_DATA_HORA_INUT'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NFEIN_STATUS'
      Origin = 'NFEIN_STATUS'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_COD_RETORNO: TIntegerField
      DisplayLabel = 'C'#243'd. Retorno'
      FieldName = 'NFEIN_COD_RETORNO'
      Origin = 'NFEIN_COD_RETORNO'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_MSG_RETORNO: TStringField
      DisplayLabel = 'Mensagem Retorno'
      FieldName = 'NFEIN_MSG_RETORNO'
      Origin = 'NFEIN_MSG_RETORNO'
      Size = 200
    end
  end
  object fdqryLISTA_NOTA_FISCAL_REC: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendarEnvio
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_emitir_receber,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal_nfe.nfe_xml,'
      '    tb_nota_fiscal_nfe.nfe_xml_canc'
      'from tb_nota_fiscal_nfe'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_nfe.nfe_emp' +
        'resa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_nfe.nfe_no' +
        'tafiscal = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_nfe.nfe_empresa = :nfe_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_emitir_receber = '#39'R'#39') '
      '   and '
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   and '
      '      not(tb_nota_fiscal_nfe.nfe_xml is null)'
      '   )')
    Left = 704
    Top = 304
    ParamData = <
      item
        Name = 'NFE_EMPRESA'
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
    object fdqryLISTA_NOTA_FISCAL_RECNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
    end
    object fdqryLISTA_NOTA_FISCAL_RECNF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_RECNFE_XML: TBlobField
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
    end
    object fdqryLISTA_NOTA_FISCAL_RECNFE_XML_CANC: TBlobField
      FieldName = 'NFE_XML_CANC'
      Origin = 'NFE_XML_CANC'
    end
    object fdqryLISTA_NOTA_FISCAL_RECNFE_CHAVE_ACESSO: TStringField
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryLISTA_NOTA_FISCAL_RECNF_EMITIR_RECEBER: TStringField
      DisplayLabel = 'Emitir / Receber'
      FieldName = 'NF_EMITIR_RECEBER'
      Origin = 'NF_EMITIR_RECEBER'
      Size = 1
    end
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendarEnvio
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp.cte_empresa,'
      '    tb_conhecimento_transp.cte_id,'
      '    tb_conhecimento_transp.cte_status,'
      '    tb_conhecimento_transp.cte_modelo,'
      '    tb_conhecimento_transp.cte_serie,'
      '    tb_conhecimento_transp.cte_numero,'
      '    tb_conhecimento_transp_cte.cte_chave_acesso,'
      '    tb_conhecimento_transp_cte.cte_xml,'
      '    tb_conhecimento_transp_cte.cte_xml_canc'
      'from tb_conhecimento_transp'
      
        '   left outer join tb_conhecimento_transp_cte on (tb_conheciment' +
        'o_transp.cte_empresa = tb_conhecimento_transp_cte.cte_empresa) a' +
        'nd (tb_conhecimento_transp.cte_id = tb_conhecimento_transp_cte.c' +
        'te_conhec_transp)'
      'where'
      '   ('
      '      (tb_conhecimento_transp.cte_empresa = :cte_empresa)'
      '   and '
      '      (tb_conhecimento_transp.cte_status = :cte_status)'
      '   and '
      
        '      (tb_conhecimento_transp.cte_dt_emissao between :data_inici' +
        'al and :data_final)'
      '   and '
      '      not(tb_conhecimento_transp_cte.cte_xml is null)'
      '   )')
    Left = 493
    Top = 304
    ParamData = <
      item
        Name = 'CTE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTE_STATUS'
        DataType = ftString
        ParamType = ptInput
        Size = 1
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
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_EMPRESA: TIntegerField
      FieldName = 'CTE_EMPRESA'
      Origin = 'CTE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ID: TIntegerField
      FieldName = 'CTE_ID'
      Origin = 'CTE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_STATUS: TStringField
      FieldName = 'CTE_STATUS'
      Origin = 'CTE_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_MODELO: TStringField
      FieldName = 'CTE_MODELO'
      Origin = 'CTE_MODELO'
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_SERIE: TIntegerField
      FieldName = 'CTE_SERIE'
      Origin = 'CTE_SERIE'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_NUMERO: TIntegerField
      FieldName = 'CTE_NUMERO'
      Origin = 'CTE_NUMERO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_CHAVE_ACESSO'
      Origin = 'CTE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_XML: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_XML'
      Origin = 'CTE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_XML_CANC: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_XML_CANC'
      Origin = 'CTE_XML_CANC'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP_INUT: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendarEnvio
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_inut.ctin_nr_inicial,'
      '    tb_conhecimento_transp_inut.ctin_nr_final,'
      '    tb_conhecimento_transp_inut.ctin_xml'
      'from tb_conhecimento_transp_inut'
      'where  '
      '   ('
      '      (tb_conhecimento_transp_inut.ctin_empresa = :ctin_empresa)'
      '    and'
      
        '      (tb_conhecimento_transp_inut.ctin_dt_inutilizacao between ' +
        ':data_inicial and :data_final)'
      '    and '
      '      not(tb_conhecimento_transp_inut.ctin_xml is null)'
      '   )'
      'order by tb_conhecimento_transp_inut.ctin_dt_lancamento desc')
    Left = 496
    Top = 351
    ParamData = <
      item
        Name = 'CTIN_EMPRESA'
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
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_NR_INICIAL: TIntegerField
      DisplayLabel = 'Nr. Inicial'
      FieldName = 'CTIN_NR_INICIAL'
      Origin = 'CTIN_NR_INICIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_NR_FINAL: TIntegerField
      DisplayLabel = 'Nr. Final'
      FieldName = 'CTIN_NR_FINAL'
      Origin = 'CTIN_NR_FINAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_XML: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'CTIN_XML'
      Origin = 'CTIN_XML'
    end
  end
  object fdqryLISTA_NOTA_FISCAL_SERVICO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendarEnvio
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_nota_servico.ns_id,'
      '    tb_nota_servico.ns_numero,'
      '    tb_nota_servico.ns_status_nfse,'
      '    tb_nota_servico_nfse.nfse_xml,'
      '    tb_nota_servico_nfse.nfse_xml_canc'
      'from tb_nota_servico_nfse'
      
        '   left outer join tb_nota_servico on (tb_nota_servico_nfse.nfse' +
        '_empresa = tb_nota_servico.ns_empresa) and (tb_nota_servico_nfse' +
        '.nfse_notafiscal = tb_nota_servico.ns_id)'
      'where '
      '   ('
      '      (tb_nota_servico_nfse.nfse_empresa = :nfse_empresa)'
      '   and '
      '      (tb_nota_servico.ns_status_nfse = :ns_status)'
      '   and '
      
        '      (tb_nota_servico.ns_dt_emissao between :data_inicial and :' +
        'data_final)'
      '   and '
      '      not(tb_nota_servico_nfse.nfse_xml is null)'
      '   )')
    Left = 712
    Top = 352
    ParamData = <
      item
        Name = 'NFSE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NS_STATUS'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftTimeStamp
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_ID: TIntegerField
      FieldName = 'NS_ID'
      Origin = 'NS_ID'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_STATUS_NFSE: TStringField
      FieldName = 'NS_STATUS_NFSE'
      Origin = 'NS_STATUS_NFSE'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONFSE_XML: TBlobField
      FieldName = 'NFSE_XML'
      Origin = 'NFSE_XML'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONFSE_XML_CANC: TBlobField
      FieldName = 'NFSE_XML_CANC'
      Origin = 'NFSE_XML_CANC'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_NUMERO: TStringField
      FieldName = 'NS_NUMERO'
      Origin = 'NS_NUMERO'
    end
  end
  object fdqryLISTA_MANIFESTO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendarEnvio
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico.man_status,'
      '    tb_manifesto_eletronico.man_id,'
      '    tb_manifesto_eletronico.man_numero,'
      '    tb_manifesto_eletronico_mdf.mem_chave_acesso,'
      '    tb_manifesto_eletronico_mdf.mem_xml,'
      '    tb_manifesto_eletronico_mdf.mem_xml_canc'
      'from tb_manifesto_eletronico'
      
        '   left outer join tb_manifesto_eletronico_mdf on (tb_manifesto_' +
        'eletronico.man_empresa = tb_manifesto_eletronico_mdf.mem_empresa' +
        ') and (tb_manifesto_eletronico.man_id = tb_manifesto_eletronico_' +
        'mdf.mem_manifesto)'
      'where '
      '   ('
      '      (tb_manifesto_eletronico.man_empresa = :man_empresa)'
      '   and '
      '      (tb_manifesto_eletronico.man_status = :man_status)'
      '   and '
      
        '      (tb_manifesto_eletronico.man_dt_emissao between :data_inic' +
        'ial and :data_final)'
      '   and '
      '      not(tb_manifesto_eletronico_mdf.mem_xml is null)'
      '   )'
      'order by tb_manifesto_eletronico.man_id desc')
    Left = 87
    Top = 304
    ParamData = <
      item
        Name = 'MAN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MAN_STATUS'
        DataType = ftString
        ParamType = ptInput
        Size = 1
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
    object fdqryLISTA_MANIFESTOMAN_STATUS: TStringField
      FieldName = 'MAN_STATUS'
      Origin = 'MAN_STATUS'
      Size = 1
    end
    object fdqryLISTA_MANIFESTOMAN_ID: TIntegerField
      FieldName = 'MAN_ID'
      Origin = 'MAN_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTOMAN_NUMERO: TIntegerField
      FieldName = 'MAN_NUMERO'
      Origin = 'MAN_NUMERO'
    end
    object fdqryLISTA_MANIFESTOMEM_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MEM_CHAVE_ACESSO'
      Origin = 'MEM_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqryLISTA_MANIFESTOMEM_XML: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'MEM_XML'
      Origin = 'MEM_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MANIFESTOMEM_XML_CANC: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'MEM_XML_CANC'
      Origin = 'MEM_XML_CANC'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryLISTA_EMPRESAS: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendarEnvio
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'SELECT EMP_ID FROM TB_EMPRESA WHERE EMP_STATUS = '#39'A'#39)
    Left = 640
    Top = 73
    object fdqryLISTA_EMPRESASEMP_ID: TIntegerField
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
end
