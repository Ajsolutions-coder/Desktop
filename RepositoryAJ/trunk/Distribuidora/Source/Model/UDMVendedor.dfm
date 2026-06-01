object DMVendedor: TDMVendedor
  Height = 687
  Width = 1174
  object fdqryLISTA_VENDEDOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select '
      '    tb_vendedor.vdr_empresa,'
      '    tb_vendedor.vdr_id,'
      '    tb_vendedor.vdr_tipo_pessoa,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_vendedor.vdr_cnpj_cpf,'
      '    tb_vendedor.vdr_ie_rg,'
      '    tb_vendedor.vdr_endereco,'
      '    tb_vendedor.vdr_complemento,'
      '    tb_vendedor.vdr_numero,'
      '    tb_vendedor.vdr_bairro,'
      '    tb_vendedor.vdr_cidade,'
      '    tb_vendedor.vdr_cep,'
      '    tb_vendedor.vdr_telefone,'
      '    tb_vendedor.vdr_fax,'
      '    tb_vendedor.vdr_celular,'
      '    tb_vendedor.vdr_email,'
      '    tb_vendedor.vdr_contato,'
      '    tb_vendedor.vdr_observacao,'
      '    tb_vendedor.vdr_dt_cadastro,'
      '    tb_vendedor.vdr_dt_nascimento,'
      '    tb_vendedor.vdr_status,'
      '    tb_vendedor.vdr_comissao,'
      '    tb_vendedor.vdr_objetivo_venda,'
      '    tb_vendedor.vdr_premio_obj_venda,'
      '    tb_vendedor.vdr_adimplencia,'
      '    tb_vendedor.vdr_premio_adimplencia'
      'from tb_vendedor'
      'where '
      '   ('
      '      (tb_vendedor.vdr_empresa = :vdr_empresa)'
      '   )'
      'order by tb_vendedor.vdr_rsocial_nome')
    Left = 96
    Top = 64
    ParamData = <
      item
        Name = 'VDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_VENDEDORVDR_EMPRESA: TIntegerField
      FieldName = 'VDR_EMPRESA'
      Origin = 'VDR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_VENDEDORVDR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VDR_ID'
      Origin = 'VDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_VENDEDORVDR_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'VDR_TIPO_PESSOA'
      Origin = 'VDR_TIPO_PESSOA'
      Size = 1
    end
    object fdqryLISTA_VENDEDORVDR_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_VENDEDORVDR_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTA_VENDEDORVDR_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'VDR_CNPJ_CPF'
      Origin = 'VDR_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_VENDEDORVDR_IE_RG: TStringField
      DisplayLabel = 'Insc. Estadual / RG'
      FieldName = 'VDR_IE_RG'
      Origin = 'VDR_IE_RG'
      Size = 18
    end
    object fdqryLISTA_VENDEDORVDR_ENDERECO: TStringField
      FieldName = 'VDR_ENDERECO'
      Origin = 'VDR_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_VENDEDORVDR_COMPLEMENTO: TStringField
      FieldName = 'VDR_COMPLEMENTO'
      Origin = 'VDR_COMPLEMENTO'
    end
    object fdqryLISTA_VENDEDORVDR_NUMERO: TStringField
      FieldName = 'VDR_NUMERO'
      Origin = 'VDR_NUMERO'
      Size = 10
    end
    object fdqryLISTA_VENDEDORVDR_BAIRRO: TStringField
      FieldName = 'VDR_BAIRRO'
      Origin = 'VDR_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_VENDEDORVDR_CIDADE: TIntegerField
      FieldName = 'VDR_CIDADE'
      Origin = 'VDR_CIDADE'
    end
    object fdqryLISTA_VENDEDORVDR_CEP: TStringField
      FieldName = 'VDR_CEP'
      Origin = 'VDR_CEP'
      Size = 10
    end
    object fdqryLISTA_VENDEDORVDR_TELEFONE: TStringField
      FieldName = 'VDR_TELEFONE'
      Origin = 'VDR_TELEFONE'
    end
    object fdqryLISTA_VENDEDORVDR_FAX: TStringField
      FieldName = 'VDR_FAX'
      Origin = 'VDR_FAX'
    end
    object fdqryLISTA_VENDEDORVDR_CELULAR: TStringField
      FieldName = 'VDR_CELULAR'
      Origin = 'VDR_CELULAR'
    end
    object fdqryLISTA_VENDEDORVDR_EMAIL: TStringField
      FieldName = 'VDR_EMAIL'
      Origin = 'VDR_EMAIL'
      Size = 50
    end
    object fdqryLISTA_VENDEDORVDR_CONTATO: TStringField
      FieldName = 'VDR_CONTATO'
      Origin = 'VDR_CONTATO'
      Size = 50
    end
    object fdqryLISTA_VENDEDORVDR_OBSERVACAO: TStringField
      FieldName = 'VDR_OBSERVACAO'
      Origin = 'VDR_OBSERVACAO'
      Size = 100
    end
    object fdqryLISTA_VENDEDORVDR_DT_CADASTRO: TDateField
      FieldName = 'VDR_DT_CADASTRO'
      Origin = 'VDR_DT_CADASTRO'
    end
    object fdqryLISTA_VENDEDORVDR_DT_NASCIMENTO: TDateField
      FieldName = 'VDR_DT_NASCIMENTO'
      Origin = 'VDR_DT_NASCIMENTO'
    end
    object fdqryLISTA_VENDEDORVDR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'VDR_STATUS'
      Origin = 'VDR_STATUS'
      Size = 1
    end
    object fdqryLISTA_VENDEDORVDR_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o'
      FieldName = 'VDR_COMISSAO'
      Origin = 'VDR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_VENDEDORVDR_OBJETIVO_VENDA: TBCDField
      DisplayLabel = 'Objetivo de Venda'
      FieldName = 'VDR_OBJETIVO_VENDA'
      Origin = 'VDR_OBJETIVO_VENDA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_VENDEDORVDR_PREMIO_OBJ_VENDA: TBCDField
      DisplayLabel = 'Pr'#234'mio Objetivo de Venda'
      FieldName = 'VDR_PREMIO_OBJ_VENDA'
      Origin = 'VDR_PREMIO_OBJ_VENDA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_VENDEDORVDR_ADIMPLENCIA: TBCDField
      DisplayLabel = 'Adimpl'#234'ncia'
      FieldName = 'VDR_ADIMPLENCIA'
      Origin = 'VDR_ADIMPLENCIA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_VENDEDORVDR_PREMIO_ADIMPLENCIA: TBCDField
      DisplayLabel = 'Pr'#234'mio Adimpl'#234'ncia'
      FieldName = 'VDR_PREMIO_ADIMPLENCIA'
      Origin = 'VDR_PREMIO_ADIMPLENCIA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_VENDEDOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select '
      '    tb_vendedor.vdr_empresa,'
      '    tb_vendedor.vdr_id,'
      '    tb_vendedor.vdr_supervisor,'
      '    tb_vendedor.vdr_tipo_pessoa,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_vendedor.vdr_cnpj_cpf,'
      '    tb_vendedor.vdr_ie_rg,'
      '    tb_vendedor.vdr_endereco,'
      '    tb_vendedor.vdr_complemento,'
      '    tb_vendedor.vdr_numero,'
      '    tb_vendedor.vdr_bairro,'
      '    tb_vendedor.vdr_cidade,'
      '    tb_vendedor.vdr_cep,'
      '    tb_vendedor.vdr_telefone,'
      '    tb_vendedor.vdr_fax,'
      '    tb_vendedor.vdr_celular,'
      '    tb_vendedor.vdr_email,'
      '    tb_vendedor.vdr_contato,'
      '    tb_vendedor.vdr_observacao,'
      '    tb_vendedor.vdr_dt_cadastro,'
      '    tb_vendedor.vdr_dt_nascimento,'
      '    tb_vendedor.vdr_status,'
      '    tb_vendedor.vdr_login,'
      '    tb_vendedor.vdr_senha,'
      '    tb_vendedor.vdr_comissao,'
      '    tb_vendedor.vdr_objetivo_venda,'
      '    tb_vendedor.vdr_premio_obj_venda,'
      '    tb_vendedor.vdr_adimplencia,'
      '    tb_vendedor.vdr_premio_adimplencia,'
      '    tb_vendedor.vdr_fornecedor,'
      '    tb_vendedor.vdr_cod_supervisor'
      'from tb_vendedor'
      'where '
      '   ('
      '      (tb_vendedor.vdr_empresa = :vdr_empresa)'
      '   and '
      '      (tb_vendedor.vdr_id = :vdr_id)'
      '   )')
    Left = 282
    Top = 64
    ParamData = <
      item
        Name = 'VDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VDR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_VENDEDORVDR_EMPRESA: TIntegerField
      FieldName = 'VDR_EMPRESA'
      Origin = 'VDR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_VENDEDORVDR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VDR_ID'
      Origin = 'VDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_VENDEDORVDR_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'VDR_TIPO_PESSOA'
      Origin = 'VDR_TIPO_PESSOA'
      Size = 1
    end
    object fdqryTB_VENDEDORVDR_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryTB_VENDEDORVDR_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryTB_VENDEDORVDR_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'VDR_CNPJ_CPF'
      Origin = 'VDR_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_VENDEDORVDR_IE_RG: TStringField
      DisplayLabel = 'IE / RG'
      FieldName = 'VDR_IE_RG'
      Origin = 'VDR_IE_RG'
      Size = 18
    end
    object fdqryTB_VENDEDORVDR_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'VDR_ENDERECO'
      Origin = 'VDR_ENDERECO'
      Size = 100
    end
    object fdqryTB_VENDEDORVDR_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'VDR_COMPLEMENTO'
      Origin = 'VDR_COMPLEMENTO'
    end
    object fdqryTB_VENDEDORVDR_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'VDR_NUMERO'
      Origin = 'VDR_NUMERO'
      Size = 10
    end
    object fdqryTB_VENDEDORVDR_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'VDR_BAIRRO'
      Origin = 'VDR_BAIRRO'
      Size = 50
    end
    object fdqryTB_VENDEDORVDR_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'VDR_CIDADE'
      Origin = 'VDR_CIDADE'
    end
    object fdqryTB_VENDEDORVDR_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'VDR_CEP'
      Origin = 'VDR_CEP'
      Size = 10
    end
    object fdqryTB_VENDEDORVDR_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'VDR_TELEFONE'
      Origin = 'VDR_TELEFONE'
    end
    object fdqryTB_VENDEDORVDR_FAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'VDR_FAX'
      Origin = 'VDR_FAX'
    end
    object fdqryTB_VENDEDORVDR_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'VDR_CELULAR'
      Origin = 'VDR_CELULAR'
    end
    object fdqryTB_VENDEDORVDR_EMAIL: TStringField
      DisplayLabel = 'E-Mail'
      FieldName = 'VDR_EMAIL'
      Origin = 'VDR_EMAIL'
      Size = 50
    end
    object fdqryTB_VENDEDORVDR_CONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'VDR_CONTATO'
      Origin = 'VDR_CONTATO'
      Size = 50
    end
    object fdqryTB_VENDEDORVDR_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'VDR_OBSERVACAO'
      Origin = 'VDR_OBSERVACAO'
      Size = 100
    end
    object fdqryTB_VENDEDORVDR_DT_CADASTRO: TDateField
      DisplayLabel = 'Data Cadastro'
      FieldName = 'VDR_DT_CADASTRO'
      Origin = 'VDR_DT_CADASTRO'
    end
    object fdqryTB_VENDEDORVDR_DT_NASCIMENTO: TDateField
      DisplayLabel = 'Data Nascimento'
      FieldName = 'VDR_DT_NASCIMENTO'
      Origin = 'VDR_DT_NASCIMENTO'
    end
    object fdqryTB_VENDEDORVDR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'VDR_STATUS'
      Origin = 'VDR_STATUS'
      Size = 1
    end
    object fdqryTB_VENDEDORVDR_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o (%)'
      FieldName = 'VDR_COMISSAO'
      Origin = 'VDR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VENDEDORVDR_LOGIN: TStringField
      DisplayLabel = 'Login'
      FieldName = 'VDR_LOGIN'
      Origin = 'VDR_LOGIN'
      Size = 50
    end
    object fdqryTB_VENDEDORVDR_SENHA: TStringField
      DisplayLabel = 'Senha'
      FieldName = 'VDR_SENHA'
      Origin = 'VDR_SENHA'
    end
    object fdqryTB_VENDEDORVDR_OBJETIVO_VENDA: TBCDField
      DisplayLabel = 'Objetivo de Venda'
      FieldName = 'VDR_OBJETIVO_VENDA'
      Origin = 'VDR_OBJETIVO_VENDA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VENDEDORVDR_PREMIO_OBJ_VENDA: TBCDField
      DisplayLabel = 'Pr'#234'mio Objetivo Venda'
      FieldName = 'VDR_PREMIO_OBJ_VENDA'
      Origin = 'VDR_PREMIO_OBJ_VENDA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VENDEDORVDR_ADIMPLENCIA: TBCDField
      DisplayLabel = 'Adimpl'#234'ncia'
      FieldName = 'VDR_ADIMPLENCIA'
      Origin = 'VDR_ADIMPLENCIA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VENDEDORVDR_PREMIO_ADIMPLENCIA: TBCDField
      DisplayLabel = 'Pr'#234'mio Adimpl'#234'ncia'
      FieldName = 'VDR_PREMIO_ADIMPLENCIA'
      Origin = 'VDR_PREMIO_ADIMPLENCIA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VENDEDORVDR_SUPERVISOR: TStringField
      DisplayLabel = 'Supervisor'
      FieldName = 'VDR_SUPERVISOR'
      Origin = 'VDR_SUPERVISOR'
      Size = 1
    end
    object fdqryTB_VENDEDORVDR_FORNECEDOR: TIntegerField
      FieldName = 'VDR_FORNECEDOR'
      Origin = 'VDR_FORNECEDOR'
    end
    object fdqryTB_VENDEDORVDR_COD_SUPERVISOR: TIntegerField
      FieldName = 'VDR_COD_SUPERVISOR'
      Origin = 'VDR_COD_SUPERVISOR'
    end
  end
  object fdqryPESQUISA_VENDEDOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select '
      '    tb_vendedor.vdr_id,'
      '    tb_vendedor.vdr_rsocial_nome,'
      
        '    coalesce (tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_' +
        'rsocial_nome) as vdr_fantasia_apelido, '
      '    tb_vendedor.vdr_cnpj_cpf,'
      '    tb_vendedor.vdr_ie_rg,'
      '    tb_vendedor.vdr_cod_supervisor    '
      'from tb_vendedor'
      'where '
      '   ('
      '      (tb_vendedor.vdr_empresa = :vdr_empresa)'
      '   and'
      '      (tb_vendedor.vdr_status = '#39'A'#39' )      '
      '   )'
      'order by tb_vendedor.vdr_rsocial_nome')
    Left = 96
    Top = 270
    ParamData = <
      item
        Name = 'VDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_VENDEDORVDR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VDR_ID'
      Origin = 'VDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_VENDEDORVDR_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      DisplayWidth = 40
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_VENDEDORVDR_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      DisplayWidth = 40
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryPESQUISA_VENDEDORVDR_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'VDR_CNPJ_CPF'
      Origin = 'VDR_CNPJ_CPF'
      Size = 14
    end
    object fdqryPESQUISA_VENDEDORVDR_IE_RG: TStringField
      DisplayLabel = 'Insc. Est. / RG'
      DisplayWidth = 20
      FieldName = 'VDR_IE_RG'
      Origin = 'VDR_IE_RG'
      Size = 18
    end
    object fdqryPESQUISA_VENDEDORVDR_COD_SUPERVISOR: TIntegerField
      FieldName = 'VDR_COD_SUPERVISOR'
      Origin = 'VDR_COD_SUPERVISOR'
      Visible = False
    end
  end
  object dsLISTA_VENDEDOR: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_VENDEDOR
    Left = 96
    Top = 115
  end
  object dsTB_VENDEDOR: TDataSource
    DataSet = fdqryTB_VENDEDOR
    Left = 282
    Top = 115
  end
  object dsPESQUISA_VENDEDOR: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_VENDEDOR
    Left = 96
    Top = 321
  end
  object fdqryREL_COMISSAO_SINTETICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select'
      '  tb_vendedor.vdr_id,'
      '  tb_vendedor.vdr_fantasia_apelido,'
      '  tb_vendedor.vdr_comissao,'
      '  (select'
      
        '      coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_to' +
        'tal'
      '    from tb_recebimento_item'
      
        '      left outer join tb_recebimento on (tb_recebimento_item.rit' +
        '_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.r' +
        'it_empresa = tb_recebimento.rec_empresa) '
      
        '      left outer join tb_pdv on (tb_recebimento.rec_empresa = tb' +
        '_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv' +
        '_id) and (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '    where'
      '      ('
      '        (tb_recebimento_item.rit_empresa = :empresa)'
      '        and'
      
        '        (cast(tb_recebimento_item.rit_dt_lancamento as date) bet' +
        'ween :data_inicial and :data_final)'
      '        and'
      '         (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '        and'
      '          (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)'
      '        and '
      
        '        ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_it' +
        'em.rit_acao = '#39'RC'#39'))'
      '        and'
      
        '         ((tb_recebimento_item.rit_especie_moeda <> '#39'CR'#39') and (t' +
        'b_recebimento_item.rit_especie_moeda <> '#39'RS'#39'))'
      '      )'
      '    ) as valor_total,'
      
        '    cast(((select coalesce(sum(tb_recebimento_item.rit_valor), 0' +
        ') from tb_recebimento_item'
      
        '      left outer join tb_recebimento on (tb_recebimento_item.rit' +
        '_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.r' +
        'it_empresa = tb_recebimento.rec_empresa) '
      
        '      left outer join tb_pdv on (tb_recebimento.rec_empresa = tb' +
        '_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv' +
        '_id) and (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '    where'
      '      ('
      '        (tb_recebimento_item.rit_empresa = :empresa)'
      '        and'
      
        '        (cast(tb_recebimento_item.rit_dt_lancamento as date) bet' +
        'ween :data_inicial and :data_final)'
      '        and'
      '         (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '        and'
      '          (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)'
      '        and '
      
        '        ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_it' +
        'em.rit_acao = '#39'RC'#39'))'
      '        and'
      
        '         ((tb_recebimento_item.rit_especie_moeda <> '#39'CR'#39') and (t' +
        'b_recebimento_item.rit_especie_moeda <> '#39'RS'#39'))'
      '      )'
      '    )'
      
        '    ) * tb_vendedor.vdr_comissao / 100 as numeric(15, 2)) as VAL' +
        'OR_COMISSAO'
      '   from tb_vendedor'
      ' '
      '   where'
      '     (tb_vendedor.vdr_empresa = :empresa)'
      '     and'
      '     (tb_vendedor.vdr_comissao > 0)'
      '     and'
      '     ((select'
      
        '       coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_t' +
        'otal'
      '     from tb_recebimento_item'
      
        '       left outer join tb_recebimento on (tb_recebimento_item.ri' +
        't_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.' +
        'rit_empresa = tb_recebimento.rec_empresa)'
      
        '       left outer join tb_pdv on (tb_recebimento.rec_empresa = t' +
        'b_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pd' +
        'v_id) and (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '     where'
      '       ('
      '         (tb_recebimento_item.rit_empresa = :empresa)'
      '         and'
      
        '         (cast(tb_recebimento_item.rit_dt_lancamento as date) be' +
        'tween :data_inicial and :data_final)'
      '         and'
      '          (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '         and'
      '           (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)'
      '         and'
      
        '         ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_i' +
        'tem.rit_acao = '#39'RC'#39'))'
      '         and'
      
        '         ((tb_recebimento_item.rit_especie_moeda <> '#39'CR'#39') and (t' +
        'b_recebimento_item.rit_especie_moeda <> '#39'RS'#39'))'
      '       )'
      '     ) > 0)'
      
        '  Order by  VALOR_COMISSAO desc, tb_vendedor.vdr_fantasia_apelid' +
        'o')
    Left = 462
    Top = 64
    ParamData = <
      item
        Name = 'EMPRESA'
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
    object fdqryREL_COMISSAO_SINTETICOVDR_ID: TIntegerField
      FieldName = 'VDR_ID'
      Origin = 'VDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_COMISSAO_SINTETICOVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryREL_COMISSAO_SINTETICOVDR_COMISSAO: TBCDField
      FieldName = 'VDR_COMISSAO'
      Origin = 'VDR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_COMISSAO_SINTETICOVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_COMISSAO_SINTETICOVALOR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstCOMISSAO_SINTETICO: TfrxDBDataset
    UserName = 'frxDBDatasetComissaoSintetico'
    CloseDataSource = False
    FieldAliases.Strings = (
      'VDR_ID=VDR_ID'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'VDR_COMISSAO=VDR_COMISSAO'
      'VALOR_TOTAL=VALOR_TOTAL'
      'VALOR_COMISSAO=VALOR_COMISSAO')
    DataSet = fdqryREL_COMISSAO_SINTETICO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 462
    Top = 115
  end
  object frxrprtCOMISSAO_SINTETICO: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44796.419708831010000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 462
    Top = 168
    Datasets = <
      item
        DataSet = frxdbdtstCOMISSAO_SINTETICO
        DataSetName = 'frxDBDatasetComissaoSintetico'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelatorioVendedorComissaoSintetico: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftBottom]
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149660000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Top = 34.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 151.960730000000000000
          Top = 64.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          AllowVectorExport = True
          Left = 65.031540000000000000
          Top = 64.252053940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 393.512060000000000000
          Top = 4.338590000000000000
          Width = 359.055350000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 84.929190000000010000
          Width = 52.913388270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Top = 84.929190000000010000
          Width = 309.921460000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Vendedor')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 501.913730000000000000
          Top = 83.149660000000000000
          Width = 60.472440940000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '(%)')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 566.386210000000000000
          Top = 83.149660000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 660.858690000000000000
          Top = 83.149660000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.566943780000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstCOMISSAO_SINTETICO
        DataSetName = 'frxDBDatasetComissaoSintetico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 24.566943780000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDataset1PDV_VENDEDOR: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 3.889763780000010000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetComissao'
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSintetico."VDR_ID"]')
        end
        object frxDBDataset1VDR_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Top = 3.889763780000010000
          Width = 421.205010000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetComissao'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSintetico."VDR_FANTASIA_APELIDO"]')
        end
        object frxDBDataset1VDR_COMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 501.913730000000000000
          Top = 3.889763780000010000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetComissao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSintetico."VDR_COMISSAO"]')
        end
        object frxDBDataset1VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 566.386210000000000000
          Top = 3.889763780000010000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetComissao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSintetico."VALOR_TOTAL"]')
        end
        object frxDBDataset1VALOR_COMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 660.858690000000000000
          Top = 3.889763780000010000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetComissao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSintetico."VALOR_COMISSAO"]')
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 328.819110000000000000
        Width = 755.906000000000000000
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.015770000000000000
        Top = 234.330860000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 562.606680000000000000
          Top = 3.779529999999994000
          Width = 94.488249999999990000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoSintetico."VALOR_TOTAL">,MasterData1)]')
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 660.858690000000000000
          Top = 3.779529999999994000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoSintetico."VALOR_COMISSAO">,MasterData' +
              '1)]')
        end
      end
      object Memo4: TfrxMemoView
        AllowVectorExport = True
        Top = 328.716760000000000000
        Height = 18.897650000000000000
        AutoWidth = True
        Frame.Typ = []
        Memo.UTF8W = (
          '[Date] [Time]')
      end
      object Memo5: TfrxMemoView
        Align = baRight
        AllowVectorExport = True
        Left = 680.315400000000000000
        Top = 328.716760000000000000
        Width = 75.590600000000000000
        Height = 18.897650000000000000
        Frame.Typ = []
        HAlign = haRight
        Memo.UTF8W = (
          'P'#225'gina [Page#]')
      end
    end
  end
  object fdqryREL_COMISSAO_ANALITICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select'
      '  tb_recebimento_item.rit_dt_acao,'
      '  tb_pdv.pdv_id,'
      
        '  case when coalesce(tb_cliente.cli_fantasia_apelido, '#39#39') = '#39#39' t' +
        'hen tb_cliente.cli_rsocial_nome'
      
        '                                                               e' +
        'lse tb_cliente.cli_fantasia_apelido'
      '  end as cli_rsocial_nome,'
      '  tb_pdv.pdv_vendedor,'
      '  tb_vendedor.vdr_fantasia_apelido,'
      '  sum(tb_recebimento_item.rit_valor) as valor_total,'
      
        '  sum(tb_recebimento_item.rit_valor * (tb_vendedor.vdr_comissao ' +
        '/ 100)) as valor_comissao'
      'from tb_recebimento_item'
      
        '  left outer join tb_recebimento on (tb_recebimento_item.rit_rec' +
        'ebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_e' +
        'mpresa = tb_recebimento.rec_empresa) '
      
        '  left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv' +
        '.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id)' +
        ' and (tb_recebimento.rec_origem = '#39'PDV'#39')'
      
        '  left outer join tb_vendedor on (tb_pdv.pdv_empresa = tb_vended' +
        'or.vdr_empresa) and (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)'
      
        '  left outer join tb_cliente on (tb_recebimento.rec_empresa = tb' +
        '_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clien' +
        'te.cli_id)'
      'where'
      '  ('
      '    (tb_recebimento_item.rit_empresa = :rit_empresa)'
      '    and'
      
        '    (cast(tb_recebimento_item.rit_dt_lancamento as date) between' +
        ' :data_inicial and :data_final)'
      '    and'
      '     (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '    and '
      
        '    ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_item.r' +
        'it_acao = '#39'RC'#39'))'
      '    and'
      
        '    ((tb_recebimento_item.rit_especie_moeda <> '#39'CR'#39') and (tb_rec' +
        'ebimento_item.rit_especie_moeda <> '#39'RS'#39'))'
      '    and'
      '    (tb_pdv.pdv_vendedor > 0)'
      '  )'
      '  group by'
      '  tb_recebimento_item.rit_dt_acao,'
      '  tb_pdv.pdv_id,'
      '  cli_rsocial_nome,'
      '  tb_pdv.pdv_vendedor,'
      '  tb_vendedor.vdr_fantasia_apelido'
      
        '  Order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item' +
        '.rit_dt_acao, tb_pdv.pdv_id')
    Left = 662
    Top = 64
    ParamData = <
      item
        Name = 'RIT_EMPRESA'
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
    object fdqryREL_COMISSAO_ANALITICORIT_DT_ACAO: TDateField
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryREL_COMISSAO_ANALITICOPDV_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PDV_ID'
      Origin = 'PDV_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_COMISSAO_ANALITICOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_COMISSAO_ANALITICOPDV_VENDEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PDV_VENDEDOR'
      Origin = 'PDV_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_COMISSAO_ANALITICOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_COMISSAO_ANALITICOVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryREL_COMISSAO_ANALITICOVALOR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object frxdbdtstCOMISSAO_ANALITICO: TfrxDBDataset
    UserName = 'frxDBDatasetComissaoAnalitico'
    CloseDataSource = False
    FieldAliases.Strings = (
      'RIT_DT_ACAO=RIT_DT_ACAO'
      'PDV_ID=PDV_ID'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'PDV_VENDEDOR=PDV_VENDEDOR'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'VALOR_TOTAL=VALOR_TOTAL'
      'VALOR_COMISSAO=VALOR_COMISSAO')
    DataSet = fdqryREL_COMISSAO_ANALITICO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 662
    Top = 115
  end
  object frxrprtCOMISSAO_ANALITICO: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44796.418717256900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 662
    Top = 168
    Datasets = <
      item
        DataSet = frxdbdtstCOMISSAO_ANALITICO
        DataSetName = 'frxDBDatasetComissaoAnalitico'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelatorioVendedorComissaoAnalitico: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftBottom]
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149660000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Top = 34.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 151.960730000000000000
          Top = 64.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          AllowVectorExport = True
          Left = 65.031540000000000000
          Top = 64.252053940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 393.512060000000000000
          Top = 4.338590000000000000
          Width = 359.055350000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 87.929190000000000000
          Width = 68.031508270000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Venda')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 135.692950000000000000
          Top = 87.929190000000000000
          Width = 359.055350000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 86.149660000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 86.149660000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 68.692950000000000000
          Top = 87.929190000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Faturado')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.566943780000000000
        Top = 230.551330000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstCOMISSAO_ANALITICO
        DataSetName = 'frxDBDatasetComissaoAnalitico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 24.566943780000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object frxDBDataset1PDV_VENDEDOR: TfrxMemoView
          AllowVectorExport = True
          Top = 3.889763780000010000
          Width = 68.031496060000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnalitico."PDV_ID"]')
          ParentFont = False
        end
        object frxDBDataset1VDR_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 135.692950000000000000
          Top = 3.889763780000010000
          Width = 359.055169370000000000
          Height = 15.118120000000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnalitico."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object frxDBDataset1VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 3.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_TOTAL'
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnalitico."VALOR_TOTAL"]')
          ParentFont = False
        end
        object frxDBDataset1VALOR_COMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 3.889763780000010000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_COMISSAO'
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnalitico."VALOR_COMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetComissaoAnaliticoPDV_DT_FATURAMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 68.692950000000000000
          Top = 3.889763780000010000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataField = 'RIT_DT_ACAO'
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnalitico."RIT_DT_ACAO"]')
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
        Height = 35.015770000000000000
        Top = 408.189240000000000000
        Width = 755.906000000000000000
        object Memo3: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 4.897650000000000000
          Width = 755.906000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Frame.Width = 0.100000000000000000
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 12.897650000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 12.897650000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetComissaoAnalitico."VDR_FANTASIA_APELIDO"'
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 4.779529999999990000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Vendedor:')
          ParentFont = False
        end
        object frxDBDatasetComissaoAnaliticoVDR_FANTASIA_APELIDO: TfrxMemoView
          AllowVectorExport = True
          Left = 96.677180000000000000
          Top = 3.779529999999990000
          Width = 177.637910000000000000
          Height = 15.118110240000000000
          DataField = 'VDR_FANTASIA_APELIDO'
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnalitico."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 279.685220000000000000
        Width = 755.906000000000000000
        object Memo19: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoAnalitico."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoAnalitico."VALOR_COMISSAO">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 499.559370000000000000
          Top = 2.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Vendedor:')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 362.834880000000000000
        Width = 755.906000000000000000
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 3.779530000000020000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoAnalitico."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 3.779530000000020000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoAnalitico."VALOR_COMISSAO">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 499.653543307087000000
          Top = 3.779530000000020000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
      end
    end
  end
  object fdqryREL_COMISSAO_DETALHADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select'
      '  tb_recebimento_item.rit_dt_acao,'
      '  tb_recebimento.rec_id,'
      '  tb_recebimento.rec_documento,'
      '  tb_cliente.cli_rsocial_nome,'
      '  tb_pdv.pdv_vendedor,'
      '  tb_vendedor.vdr_fantasia_apelido,'
      '  Sum(tb_recebimento_item.rit_valor) as valor_total,'
      
        '  Sum(tb_recebimento_item.rit_valor * (tb_vendedor.vdr_comissao ' +
        '/ 100)) as valor_comissao,'
      
        '  case tb_recebimento_item.rit_especie_moeda when '#39'DN'#39' then '#39'DIN' +
        'HEIRO'#39
      
        '                                             when '#39'CH'#39' then '#39'CHE' +
        'QUE'#39
      
        '                                             when '#39'CC'#39' then '#39'CAR' +
        'TAO'#39
      
        '                                             when '#39'BL'#39' then '#39'BOL' +
        'ETO'#39
      '  end as tipo_pagamento'
      'from tb_recebimento_item'
      
        '  left outer join tb_recebimento on (tb_recebimento_item.rit_rec' +
        'ebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_e' +
        'mpresa = tb_recebimento.rec_empresa) '
      
        '  left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv' +
        '.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id)' +
        ' and (tb_recebimento.rec_origem = '#39'PDV'#39')'
      
        '  left outer join tb_vendedor on (tb_pdv.pdv_empresa = tb_vended' +
        'or.vdr_empresa) and (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)'
      
        '  left outer join tb_cliente on (tb_recebimento.rec_empresa = tb' +
        '_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clien' +
        'te.cli_id)'
      'where'
      '  ('
      '    (tb_recebimento_item.rit_empresa = :rit_empresa)'
      '    and'
      
        '    (cast(tb_recebimento_item.rit_dt_lancamento as date) between' +
        ' :data_inicial and :data_final)'
      '    and'
      '     (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '    and '
      
        '    ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_item.r' +
        'it_acao = '#39'RC'#39'))'
      '    and'
      
        '    ((tb_recebimento_item.rit_especie_moeda <> '#39'CR'#39') and (tb_rec' +
        'ebimento_item.rit_especie_moeda <> '#39'RS'#39'))'
      '    and'
      '    (tb_pdv.pdv_vendedor > 0)'
      '  )'
      '  group by'
      '  tb_recebimento_item.rit_dt_acao,'
      '  tb_recebimento.rec_id,'
      '  tb_recebimento.rec_documento,'
      '  tb_cliente.cli_rsocial_nome,'
      '  tb_pdv.pdv_vendedor,'
      '  tb_vendedor.vdr_fantasia_apelido,'
      '  tb_recebimento_item.rit_especie_moeda'
      
        '  Order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item' +
        '.rit_dt_acao, tb_recebimento.rec_id')
    Left = 846
    Top = 64
    ParamData = <
      item
        Name = 'RIT_EMPRESA'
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
    object fdqryREL_COMISSAO_DETALHADORIT_DT_ACAO: TDateField
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryREL_COMISSAO_DETALHADOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_COMISSAO_DETALHADOPDV_VENDEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PDV_VENDEDOR'
      Origin = 'PDV_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_COMISSAO_DETALHADOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_COMISSAO_DETALHADOVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_COMISSAO_DETALHADOVALOR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_COMISSAO_DETALHADOTIPO_PAGAMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TIPO_PAGAMENTO'
      Origin = 'TIPO_PAGAMENTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryREL_COMISSAO_DETALHADOREC_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_COMISSAO_DETALHADOREC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object frxdbdtstCOMISSAO_DETALHADO: TfrxDBDataset
    UserName = 'frxDBDatasetComissaoDetalhado'
    CloseDataSource = False
    FieldAliases.Strings = (
      'RIT_DT_ACAO=RIT_DT_ACAO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'PDV_VENDEDOR=PDV_VENDEDOR'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'VALOR_TOTAL=VALOR_TOTAL'
      'VALOR_COMISSAO=VALOR_COMISSAO'
      'TIPO_PAGAMENTO=TIPO_PAGAMENTO'
      'REC_ID=REC_ID'
      'REC_DOCUMENTO=REC_DOCUMENTO')
    DataSet = fdqryREL_COMISSAO_DETALHADO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 846
    Top = 115
  end
  object frxrprtCOMISSAO_DETALHADO: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44796.419243912040000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 846
    Top = 168
    Datasets = <
      item
        DataSet = frxdbdtstCOMISSAO_DETALHADO
        DataSetName = 'frxDBDatasetComissaoDetalhado'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelatorioVendedorComissaoDetalhado: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftBottom]
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 755.905999999999900000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149660000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Top = 34.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 151.960730000000000000
          Top = 64.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          AllowVectorExport = True
          Left = 65.031540000000000000
          Top = 64.252053940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 393.512060000000000000
          Top = 4.338590000000000000
          Width = 359.055350000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 84.929190000000010000
          Width = 68.031508270000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Documento')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 135.692950000000000000
          Top = 84.929190000000010000
          Width = 359.055350000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 84.929190000000010000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 84.929190000000010000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 68.692950000000000000
          Top = 84.929190000000010000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Faturado')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 496.897960000000000000
          Top = 84.929190000000010000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_DETALHADO
          DataSetName = 'frxDBDatasetComissaoDetalhado'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Forma Pgto')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.566943780000000000
        Top = 226.771800000000000000
        Width = 755.905999999999900000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstCOMISSAO_DETALHADO
        DataSetName = 'frxDBDatasetComissaoDetalhado'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
          Height = 24.566943780000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object frxDBDataset1PDV_VENDEDOR: TfrxMemoView
          AllowVectorExport = True
          Top = 3.889763780000010000
          Width = 68.031496060000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDataset1VDR_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 135.692950000000000000
          Top = 3.889763780000010000
          Width = 356.055169370000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object frxDBDataset1VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 3.889763780000010000
          Width = 75.590599999999990000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."VALOR_TOTAL"]')
          ParentFont = False
        end
        object frxDBDataset1VALOR_COMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 3.889763780000010000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."VALOR_COMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetComissaoAnaliticoPDV_DT_FATURAMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 68.692950000000000000
          Top = 3.889763780000010000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."RIT_DT_ACAO"]')
          ParentFont = False
        end
        object frxDBDatasetComissaoAnaliticoTIPO_PAGAMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 496.897960000000000000
          Top = 3.889763780000010000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_DETALHADO
          DataSetName = 'frxDBDatasetComissaoDetalhado'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."TIPO_PAGAMENTO"]')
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
        Height = 18.897637800000000000
        Top = 400.630180000000000000
        Width = 755.905999999999900000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 0.897649999999998700
          Width = 430.866420000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 0.897649999999998700
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 755.905999999999900000
        Condition = 'frxDBDatasetComissaoDetalhado."VDR_FANTASIA_APELIDO"'
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 4.779529999999994000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Vendedor:')
          ParentFont = False
        end
        object frxDBDatasetComissaoAnaliticoVDR_FANTASIA_APELIDO: TfrxMemoView
          AllowVectorExport = True
          Left = 96.677180000000000000
          Top = 4.779529999999994000
          Width = 177.637910000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 275.905690000000000000
        Width = 755.905999999999900000
        object Memo19: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoDetalhado."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 2.000000000000000000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoDetalhado."VALOR_COMISSAO">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 499.559370000000000000
          Top = 2.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Vendedor:')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 355.275820000000000000
        Width = 755.905999999999900000
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoDetalhado."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 3.779530000000022000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoDetalhado."VALOR_COMISSAO">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 499.653543307087000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
      end
    end
  end
  object fdqryREL_COMISSAO_NAYNA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select '
      '    sum(tb_pedido_venda.pev_valor_total) as pev_valor_total,'
      '    (select'
      '        sum(tb_pedido_venda.pev_valor_total) as pev_valor_troca'
      '    from tb_pedido_venda'
      
        '       left outer join tb_natureza_operacao on (tb_pedido_venda.' +
        'pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_v' +
        'enda.pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      '    where'
      '      ('
      '        (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '      and'
      '        (tb_pedido_venda.pev_vendedor = :pev_vendedor)'
      '      and'
      
        '        ((tb_natureza_operacao.nop_cfop = '#39'5949'#39') or (tb_naturez' +
        'a_operacao.nop_cfop = '#39'6949'#39'))'
      '      and'
      
        '        (tb_pedido_venda.pev_dt_faturamento between :DataInicial' +
        ' and :DataFinal)'
      '       )),'
      '    (select'
      
        '        sum(tb_pedido_venda.pev_valor_total) as pev_valor_bonifi' +
        'cacao'
      '      from tb_pedido_venda'
      
        '       left outer join tb_natureza_operacao on (tb_pedido_venda.' +
        'pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_v' +
        'enda.pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      '    where'
      '      ('
      '        (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '      and'
      '        (tb_pedido_venda.pev_vendedor = :pev_vendedor)'
      '      and'
      
        '        ((tb_natureza_operacao.nop_cfop = '#39'5910'#39') or (tb_naturez' +
        'a_operacao.nop_cfop = '#39'6910'#39'))'
      '      and'
      
        '        (tb_pedido_venda.pev_dt_faturamento between :DataInicial' +
        ' and :DataFinal)'
      '       )),'
      '    (select'
      
        '        Sum(tb_devolucao.dev_total_devolucao) as pev_valor_devol' +
        'ucao'
      '    from tb_pedido_venda'
      
        '       left outer join tb_devolucao on (tb_pedido_venda.pev_empr' +
        'esa = tb_devolucao.dev_empresa) and (tb_pedido_venda.pev_id = tb' +
        '_devolucao.dev_pedido) and (tb_pedido_venda.pev_vendedor = tb_de' +
        'volucao.dev_vendedor)'
      '    where'
      '      ('
      '        (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '      and'
      '        (tb_pedido_venda.pev_vendedor = :pev_vendedor)'
      '      and'
      
        '        (tb_pedido_venda.pev_dt_faturamento between :DataInicial' +
        ' and :DataFinal)'
      '       ))'
      'from tb_pedido_venda'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda' +
        '.pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      'where'
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_vendedor = :pev_vendedor)'
      '   and'
      '      (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')'
      '   and'
      
        '      (tb_pedido_venda.pev_dt_faturamento between :DataInicial a' +
        'nd :DataFinal)'
      '   )')
    Left = 846
    Top = 321
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_COMISSAO_NAYNAPEV_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_COMISSAO_NAYNAPEV_VALOR_TROCA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_TROCA'
      Origin = 'PEV_VALOR_TROCA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_COMISSAO_NAYNAPEV_VALOR_BONIFICACAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_BONIFICACAO'
      Origin = 'PEV_VALOR_BONIFICACAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_COMISSAO_NAYNAPEV_VALOR_DEVOLUCAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_DEVOLUCAO'
      Origin = 'PEV_VALOR_DEVOLUCAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryREL_VENDEDOR_NAYNA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select '
      '    tb_vendedor.vdr_empresa,'
      '    tb_vendedor.vdr_id,'
      '    tb_vendedor.vdr_tipo_pessoa,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_vendedor.vdr_cnpj_cpf,'
      '    tb_vendedor.vdr_ie_rg,'
      '    tb_vendedor.vdr_endereco,'
      '    tb_vendedor.vdr_complemento,'
      '    tb_vendedor.vdr_numero,'
      '    tb_vendedor.vdr_bairro,'
      '    tb_vendedor.vdr_cidade,'
      '    tb_vendedor.vdr_cep,'
      '    tb_vendedor.vdr_telefone,'
      '    tb_vendedor.vdr_fax,'
      '    tb_vendedor.vdr_celular,'
      '    tb_vendedor.vdr_email,'
      '    tb_vendedor.vdr_contato,'
      '    tb_vendedor.vdr_observacao,'
      '    tb_vendedor.vdr_dt_cadastro,'
      '    tb_vendedor.vdr_dt_nascimento,'
      '    tb_vendedor.vdr_status,'
      '    tb_vendedor.vdr_comissao,'
      '    tb_empresa.emp_fantasia'
      'from tb_vendedor'
      
        '   left outer join tb_empresa on (tb_vendedor.vdr_empresa = tb_e' +
        'mpresa.emp_id)    '
      'where'
      '    ('
      '      (tb_vendedor.vdr_status = '#39'A'#39' )'
      '    and'
      '      (tb_vendedor.vdr_empresa = :vdr_empresa)'
      '    and'
      '      (tb_vendedor.vdr_id = :vdr_id)'
      '    and'
      '      ((select'
      '          sum(tb_pedido_venda.pev_valor_total)'
      '      from tb_pedido_venda'
      '          where'
      '        ('
      
        '          (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa' +
        ')'
      '        and'
      '          (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)'
      '        and'
      
        '          (tb_pedido_venda.pev_dt_faturamento between :DataInici' +
        'al and :DataFinal)'
      '         )) > 0)'
      '      or'
      '      ((select'
      '        Sum(tb_devolucao.dev_total_devolucao)'
      '      from tb_pedido_venda'
      
        '         left outer join tb_devolucao on (tb_pedido_venda.pev_em' +
        'presa = tb_devolucao.dev_empresa) and (tb_pedido_venda.pev_id = ' +
        'tb_devolucao.dev_pedido) and (tb_pedido_venda.pev_vendedor = tb_' +
        'devolucao.dev_vendedor)'
      '      where'
      '        ('
      
        '          (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa' +
        ')'
      '        and'
      '          (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)'
      '        and'
      
        '          (tb_pedido_venda.pev_dt_faturamento between :DataInici' +
        'al and :DataFinal)'
      '        )) > 0)'
      '   )'
      
        'order by tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_empre' +
        'sa')
    Left = 846
    Top = 270
    ParamData = <
      item
        Name = 'VDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VDR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_VENDEDOR_NAYNAVDR_EMPRESA: TIntegerField
      FieldName = 'VDR_EMPRESA'
      Origin = 'VDR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_ID: TIntegerField
      FieldName = 'VDR_ID'
      Origin = 'VDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_TIPO_PESSOA: TStringField
      FieldName = 'VDR_TIPO_PESSOA'
      Origin = 'VDR_TIPO_PESSOA'
      Size = 1
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_RSOCIAL_NOME: TStringField
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_CNPJ_CPF: TStringField
      FieldName = 'VDR_CNPJ_CPF'
      Origin = 'VDR_CNPJ_CPF'
      Size = 14
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_IE_RG: TStringField
      FieldName = 'VDR_IE_RG'
      Origin = 'VDR_IE_RG'
      Size = 18
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_ENDERECO: TStringField
      FieldName = 'VDR_ENDERECO'
      Origin = 'VDR_ENDERECO'
      Size = 100
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_COMPLEMENTO: TStringField
      FieldName = 'VDR_COMPLEMENTO'
      Origin = 'VDR_COMPLEMENTO'
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_NUMERO: TStringField
      FieldName = 'VDR_NUMERO'
      Origin = 'VDR_NUMERO'
      Size = 10
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_BAIRRO: TStringField
      FieldName = 'VDR_BAIRRO'
      Origin = 'VDR_BAIRRO'
      Size = 50
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_CIDADE: TIntegerField
      FieldName = 'VDR_CIDADE'
      Origin = 'VDR_CIDADE'
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_CEP: TStringField
      FieldName = 'VDR_CEP'
      Origin = 'VDR_CEP'
      Size = 10
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_TELEFONE: TStringField
      FieldName = 'VDR_TELEFONE'
      Origin = 'VDR_TELEFONE'
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_FAX: TStringField
      FieldName = 'VDR_FAX'
      Origin = 'VDR_FAX'
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_CELULAR: TStringField
      FieldName = 'VDR_CELULAR'
      Origin = 'VDR_CELULAR'
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_EMAIL: TStringField
      FieldName = 'VDR_EMAIL'
      Origin = 'VDR_EMAIL'
      Size = 50
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_CONTATO: TStringField
      FieldName = 'VDR_CONTATO'
      Origin = 'VDR_CONTATO'
      Size = 50
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_OBSERVACAO: TStringField
      FieldName = 'VDR_OBSERVACAO'
      Origin = 'VDR_OBSERVACAO'
      Size = 100
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_DT_CADASTRO: TDateField
      FieldName = 'VDR_DT_CADASTRO'
      Origin = 'VDR_DT_CADASTRO'
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_DT_NASCIMENTO: TDateField
      FieldName = 'VDR_DT_NASCIMENTO'
      Origin = 'VDR_DT_NASCIMENTO'
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_STATUS: TStringField
      FieldName = 'VDR_STATUS'
      Origin = 'VDR_STATUS'
      Size = 1
    end
    object fdqryREL_VENDEDOR_NAYNAVDR_COMISSAO: TBCDField
      FieldName = 'VDR_COMISSAO'
      Origin = 'VDR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_VENDEDOR_NAYNAEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryREL_EMPRESA_NAYNA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select '
      '    Count(tb_vendedor.vdr_empresa) as vrd_Qtde_Empresa'
      'from tb_vendedor'
      'where '
      '   ('
      '     (tb_vendedor.vdr_id = :vdr_id)'
      '   )')
    Left = 846
    Top = 218
    ParamData = <
      item
        Name = 'VDR_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_EMPRESA_NAYNAVRD_QTDE_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'VRD_QTDE_EMPRESA'
      Origin = 'VRD_QTDE_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryRelComissaoSintetico: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      
        'select                                                          ' +
        '                            '
      
        '    tb_pedido_venda.pev_vendedor,                               ' +
        '                            '
      
        '    tb_vendedor.vdr_fantasia_apelido,                           ' +
        '                            '
      
        '    tb_vendedor.vdr_comissao,                                   ' +
        '                            '
      
        '    (sum(coalesce(tb_pedido_venda.pev_valor_total,0)) - sum(coal' +
        'esce(tb_pedido_venda.pev_desp_acessoria,0))) as valor_pedido,   ' +
        '                    '
      
        '    sum(coalesce(tb_pedido_venda.pev_valor_comissao,0)) as valor' +
        '_comissao,                  '
      
        '    sum(coalesce(tb_pedido_venda.pev_saldo_flex,0)) as valor_sal' +
        'do_flex,                    '
      
        '    count(distinct(tb_pedido_venda.pev_cliente)) as nr_clientes,' +
        '                            '
      
        '    count(distinct(tb_pedido_venda.pev_id)) as nr_pedidos,      ' +
        '                            '
      
        '    (select                                                     ' +
        '                                                                ' +
        '                                            '
      
        '           coalesce(sum(coalesce(tb_devolucao.dev_total_devoluca' +
        'o,0)),0) as valor_devolvido                                     ' +
        '                                                  '
      
        '         from tb_devolucao                                      ' +
        '                                                                ' +
        '                                            '
      
        '           left outer join tb_pedido_venda pedido on (tb_devoluc' +
        'ao.dev_empresa = pedido.pev_empresa) and (tb_devolucao.dev_pedid' +
        'o = pedido.pev_id)                          '
      
        '           left outer join tb_natureza_operacao on (pedido.pev_e' +
        'mpresa = tb_natureza_operacao.nop_empresa) and (pedido.pev_natur' +
        'eza_operacao = tb_natureza_operacao.nop_id) '
      
        '         where                                                  ' +
        '                            '
      
        '          (                                                     ' +
        '                            '
      
        '            (tb_devolucao.dev_empresa = :pev_empresa)           ' +
        '                            '
      
        '           and                                                  ' +
        '                            '
      
        '            (tb_devolucao.dev_status = '#39'N'#39')                     ' +
        '                          '
      
        '           and                                                  ' +
        '                            '
      
        '            (tb_devolucao.dev_origem = '#39'P'#39')                     ' +
        '                          '
      
        '           and                                                  ' +
        '                            '
      
        '            (tb_devolucao.dev_vendedor = tb_pedido_venda.pev_ven' +
        'dedor)                      '
      
        '           and                                                  ' +
        '                            '
      
        '            (tb_devolucao.dev_dt_emissao between :data_inicial a' +
        'nd :data_final)             '
      
        '           and                                                  ' +
        '                            '
      
        '            (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')    ' +
        '                          '
      
        '          )                                                     ' +
        '                            '
      
        '         ) as valor_devolvido,                                  ' +
        '                            '
      
        '    (select                                                     ' +
        '                            '
      
        '       coalesce(sum(coalesce(tb_devolucao.dev_valor_comissao,0))' +
        ',0) as valor_dev_comissao   '
      
        '     from tb_devolucao                                          ' +
        '                            '
      
        '       left outer join tb_pedido_venda pedido on (tb_devolucao.d' +
        'ev_empresa = pedido.pev_empresa) and (tb_devolucao.dev_pedido = ' +
        'pedido.pev_id) '
      
        '       left outer join tb_natureza_operacao on (pedido.pev_empre' +
        'sa = tb_natureza_operacao.nop_empresa) and (pedido.pev_natureza_' +
        'operacao = tb_natureza_operacao.nop_id) '
      
        '     where                                                      ' +
        '                            '
      
        '      (                                                         ' +
        '                            '
      
        '        (tb_devolucao.dev_empresa = :pev_empresa)               ' +
        '                            '
      
        '       and                                                      ' +
        '                            '
      
        '        (tb_devolucao.dev_status = '#39'N'#39')                         ' +
        '                          '
      
        '       and                                                      ' +
        '                            '
      
        '        (tb_devolucao.dev_vendedor = tb_pedido_venda.pev_vendedo' +
        'r)                          '
      
        '       and                                                      ' +
        '                            '
      
        '        (tb_devolucao.dev_dt_emissao between :data_inicial and :' +
        'data_final)                 '
      
        '       and                                                      ' +
        '                            '
      
        '        (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')        ' +
        '                          '
      
        '      )                                                         ' +
        '                            '
      
        '     ) as valor_dev_comissao,                                   ' +
        '                                      '
      
        '     (select                                                    ' +
        '                                      '
      
        '       coalesce(sum(coalesce(tb_devolucao.dev_saldo_flex,0)),0) ' +
        'as valor_dev                          '
      
        '     from tb_devolucao                                          ' +
        '                                      '
      
        '       left outer join tb_pedido_venda pedido on (tb_devolucao.d' +
        'ev_empresa = pedido.pev_empresa) and (tb_devolucao.dev_pedido = ' +
        'pedido.pev_id) '
      
        '       left outer join tb_natureza_operacao on (pedido.pev_empre' +
        'sa = tb_natureza_operacao.nop_empresa) and (pedido.pev_natureza_' +
        'operacao = tb_natureza_operacao.nop_id) '
      
        '     where                                                      ' +
        '                                      '
      
        '      (                                                         ' +
        '                                      '
      
        '        (tb_devolucao.dev_empresa = :pev_empresa)               ' +
        '                                      '
      
        '       and                                                      ' +
        '                                      '
      
        '        (tb_devolucao.dev_status = '#39'N'#39')                         ' +
        '                                    '
      
        '       and                                                      ' +
        '                                      '
      
        '        (tb_devolucao.dev_origem = '#39'P'#39')                         ' +
        '                                    '
      
        '       and                                                      ' +
        '                                      '
      
        '        (tb_devolucao.dev_vendedor = tb_pedido_venda.pev_vendedo' +
        'r)                                    '
      
        '       and                                                      ' +
        '                                      '
      
        '        (tb_devolucao.dev_dt_emissao between :data_inicial and :' +
        'data_final)                           '
      
        '       and                                                      ' +
        '                                      '
      
        '        (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')        ' +
        '                                    '
      
        '      )                                                         ' +
        '                                      '
      '     ) as saldo_flex_dev,'
      
        '    (sum(coalesce(tb_pedido_venda.pev_valor_total,0)) - sum(coal' +
        'esce(tb_pedido_venda.pev_valor_total,0))) as deduzir_valor,'
      
        '    (sum(coalesce(tb_pedido_venda.pev_valor_total,0)) - sum(coal' +
        'esce(tb_pedido_venda.pev_valor_total,0))) as deduzir_comissao'
      
        'from tb_pedido_venda                                            ' +
        '                                      '
      
        '  left outer join tb_vendedor on (tb_pedido_venda.pev_empresa = ' +
        'tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb_' +
        'vendedor.vdr_id) '
      
        '  left outer join tb_natureza_operacao on (tb_pedido_venda.pev_e' +
        'mpresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.' +
        'pev_natureza_operacao = tb_natureza_operacao.nop_id) '
      
        ' where                                                          ' +
        '                                   '
      
        '    (                                                           ' +
        '                                   '
      
        '      (tb_pedido_venda.pev_empresa = :pev_empresa)              ' +
        '                                   '
      
        '     and                                                        ' +
        '                                   '
      
        '      (tb_pedido_venda.pev_status <> '#39'C'#39')                       ' +
        '                                 '
      
        '     and                                                        ' +
        '                                   '
      
        '      (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')          ' +
        '                                 '
      
        '     and                                                        ' +
        '                                   '
      
        '      (tb_pedido_venda.pev_dt_faturamento between :data_inicial ' +
        'and :data_final)                   '
      
        '    )                                                           ' +
        '                                   '
      
        ' group by tb_pedido_venda.pev_vendedor, tb_vendedor.vdr_fantasia' +
        '_apelido, tb_vendedor.vdr_comissao '
      ' order by valor_comissao desc  ')
    Left = 662
    Top = 218
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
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
    object fdqryRelComissaoSinteticoPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryRelComissaoSinteticoVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRelComissaoSinteticoVDR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_COMISSAO'
      Origin = 'VDR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoSinteticoVALOR_PEDIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_PEDIDO'
      Origin = 'VALOR_PEDIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoSinteticoVALOR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoSinteticoNR_CLIENTES: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NR_CLIENTES'
      Origin = 'NR_CLIENTES'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelComissaoSinteticoNR_PEDIDOS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NR_PEDIDOS'
      Origin = 'NR_PEDIDOS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelComissaoSinteticoVALOR_DEVOLVIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DEVOLVIDO'
      Origin = 'VALOR_DEVOLVIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoSinteticoVALOR_DEV_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DEV_COMISSAO'
      Origin = 'VALOR_DEV_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoSinteticoVALOR_SALDO_FLEX: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_SALDO_FLEX'
      Origin = 'VALOR_SALDO_FLEX'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoSinteticoSALDO_FLEX_DEV: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'SALDO_FLEX_DEV'
      Origin = 'SALDO_FLEX_DEV'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoSinteticoDEDUZIR_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'DEDUZIR_VALOR'
      Origin = 'DEDUZIR_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoSinteticoDEDUZIR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'DEDUZIR_COMISSAO'
      Origin = 'DEDUZIR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryRelComissaoAnalitico: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      
        '    coalesce(tb_pedido_venda.pev_saldo_flex, 0) as pev_saldo_fle' +
        'x,'
      
        '    (coalesce(tb_pedido_venda.pev_valor_total, 0) - coalesce(tb_' +
        'pedido_venda.pev_desp_acessoria,0)) as pev_valor_total,'
      '    tb_pedido_venda.pev_comissao,'
      '    tb_pedido_venda.pev_valor_comissao'
      'from tb_pedido_venda'
      
        '  left outer join tb_natureza_operacao on (tb_pedido_venda.pev_e' +
        'mpresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.' +
        'pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '  left outer join tb_cliente on (tb_pedido_venda.pev_empresa = t' +
        'b_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cli' +
        'ente.cli_id)'
      'where '
      '   ('
      '     (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '    and'
      '     (tb_pedido_venda.pev_status = '#39'F'#39')'
      '   and'
      '      (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')'
      '   and'
      
        '     (tb_pedido_venda.pev_dt_faturamento between :data_inicial a' +
        'nd :data_final)'
      '   and'
      '     (tb_pedido_venda.pev_vendedor = :pev_vendedor)'
      '   )'
      
        'order by tb_pedido_venda.pev_dt_faturamento, tb_pedido_venda.pev' +
        '_id'
      '  '
      '')
    Left = 662
    Top = 270
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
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
      end
      item
        Name = 'PEV_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRelComissaoAnaliticoPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRelComissaoAnaliticoPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryRelComissaoAnaliticoCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRelComissaoAnaliticoPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoAnaliticoPEV_VALOR_COMISSAO: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoAnaliticoPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
      DisplayFormat = 'dd/mm/yy'
    end
    object fdqryRelComissaoAnaliticoPEV_COMISSAO: TBCDField
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoAnaliticoPEV_SALDO_FLEX: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object frxrprtGRAFICO_VENDEDOR: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 0.970000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42073.451113553200000000
    ReportOptions.LastChange = 42076.434426169000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 462
    Top = 218
    Datasets = <
      item
        DataSet = frxdbdtstCOMISSAO_SINTETICO
        DataSetName = 'frxDBDatasetComissaoSintetico'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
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
      object Memo1: TfrxMemoView
        Align = baWidth
        AllowVectorExport = True
        Width = 1046.929810000000000000
        Height = 60.472480000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -32
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        HAlign = haCenter
        Memo.UTF8W = (
          '[vTituloRelatorio]')
        ParentFont = False
        VAlign = vaCenter
      end
    end
  end
  object fdqryLISTA_VEND_TABELA_SERV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select '
      '    tb_vendedor_tabela_serv.vts_empresa,'
      '    tb_vendedor_tabela_serv.vts_id,'
      '    tb_vendedor_tabela_serv.vts_vendedor,'
      '    tb_vendedor_tabela_serv.vts_sequencia,'
      '    tb_vendedor_tabela_serv.vts_tipo_servico,'
      '    tb_vendedor_tabela_serv.vts_valor,'
      '    tb_tipo_servico.tps_descricao'
      'from tb_vendedor_tabela_serv'
      
        '   left outer join tb_tipo_servico on (tb_vendedor_tabela_serv.v' +
        'ts_empresa = tb_tipo_servico.tps_empresa) and (tb_vendedor_tabel' +
        'a_serv.vts_tipo_servico = tb_tipo_servico.tps_id)'
      'where '
      '   ('
      '      (tb_vendedor_tabela_serv.vts_empresa = :vts_empresa)'
      '    and'
      '      (tb_vendedor_tabela_serv.vts_vendedor = :vts_vendedor)'
      '   )'
      'order by tb_vendedor_tabela_serv.vts_sequencia')
    Left = 96
    Top = 168
    ParamData = <
      item
        Name = 'VTS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VTS_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_VEND_TABELA_SERVVTS_EMPRESA: TIntegerField
      FieldName = 'VTS_EMPRESA'
      Origin = 'VTS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_VEND_TABELA_SERVVTS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VTS_ID'
      Origin = 'VTS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_VEND_TABELA_SERVVTS_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'VTS_VENDEDOR'
      Origin = 'VTS_VENDEDOR'
    end
    object fdqryLISTA_VEND_TABELA_SERVVTS_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'VTS_SEQUENCIA'
      Origin = 'VTS_SEQUENCIA'
    end
    object fdqryLISTA_VEND_TABELA_SERVVTS_TIPO_SERVICO: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'VTS_TIPO_SERVICO'
      Origin = 'VTS_TIPO_SERVICO'
    end
    object fdqryLISTA_VEND_TABELA_SERVVTS_VALOR: TBCDField
      DisplayLabel = 'Pre'#231'o Servi'#231'o'
      FieldName = 'VTS_VALOR'
      Origin = 'VTS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_VEND_TABELA_SERVTPS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Tipo Servi'#231'o'
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_VEND_TABELA_SERV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select '
      '    tb_vendedor_tabela_serv.vts_empresa,'
      '    tb_vendedor_tabela_serv.vts_id,'
      '    tb_vendedor_tabela_serv.vts_vendedor,'
      '    tb_vendedor_tabela_serv.vts_sequencia,'
      '    tb_vendedor_tabela_serv.vts_tipo_servico,'
      '    tb_vendedor_tabela_serv.vts_valor'
      'from tb_vendedor_tabela_serv'
      'where '
      '   ('
      '      (tb_vendedor_tabela_serv.vts_empresa = :vts_empresa)'
      '   and '
      '      (tb_vendedor_tabela_serv.vts_id = :vts_id)'
      '   )')
    Left = 282
    Top = 168
    ParamData = <
      item
        Name = 'VTS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VTS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_VEND_TABELA_SERVVTS_EMPRESA: TIntegerField
      FieldName = 'VTS_EMPRESA'
      Origin = 'VTS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_VEND_TABELA_SERVVTS_ID: TIntegerField
      FieldName = 'VTS_ID'
      Origin = 'VTS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_VEND_TABELA_SERVVTS_VENDEDOR: TIntegerField
      FieldName = 'VTS_VENDEDOR'
      Origin = 'VTS_VENDEDOR'
    end
    object fdqryTB_VEND_TABELA_SERVVTS_SEQUENCIA: TIntegerField
      FieldName = 'VTS_SEQUENCIA'
      Origin = 'VTS_SEQUENCIA'
    end
    object fdqryTB_VEND_TABELA_SERVVTS_TIPO_SERVICO: TIntegerField
      FieldName = 'VTS_TIPO_SERVICO'
      Origin = 'VTS_TIPO_SERVICO'
    end
    object fdqryTB_VEND_TABELA_SERVVTS_VALOR: TBCDField
      FieldName = 'VTS_VALOR'
      Origin = 'VTS_VALOR'
      Precision = 18
    end
  end
  object dsTB_VEND_TABELA_SERV: TDataSource
    DataSet = fdqryTB_VEND_TABELA_SERV
    Left = 282
    Top = 218
  end
  object dsLISTA_VEND_TABELA_SERV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_VEND_TABELA_SERV
    Left = 96
    Top = 218
  end
  object fdmComissaoRec: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'CR_VENDEDOR'
        DataType = ftInteger
      end
      item
        Name = 'CR_NOME_VENDEDOR'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'CR_COMISSAO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'CR_VLR_RECEBIDO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'CR_VLR_COMISSAO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'CR_VLR_DEVOLVIDO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'CR_VLR_COMISSAO_DEVOLVIDO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'CR_VLR_JUROS'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'CR_VLR_COMISSAO_JUROS'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'CR_VLR_MULTA'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'CR_VLR_COMISSAO_MULTA'
        DataType = ftCurrency
        Precision = 19
      end>
    IndexDefs = <
      item
        Name = 'OrdenarPorRepresentante'
        Fields = 'cr_nome_vendedor;cr_vlr_comissao'
        Options = [ixCaseInsensitive]
      end
      item
        Name = 'OrdenarPorComissao'
        Fields = 'cr_vlr_comissao;cr_nome_vendedor'
        Options = [ixDescending, ixCaseInsensitive]
      end
      item
        Name = 'OrdenarPorDevolvido'
        Fields = 'cr_vlr_devolvido;cr_nome_vendedor'
        Options = [ixDescending, ixCaseInsensitive]
      end
      item
        Name = 'OrdenarPorJuros'
        Fields = 'cr_vlr_juros;cr_nome_vendedor'
        Options = [ixDescending, ixCaseInsensitive]
      end
      item
        Name = 'OrdenarPorMulta'
        Fields = 'cr_vlr_multa;cr_nome_vendedor'
        Options = [ixDescending, ixCaseInsensitive]
      end
      item
        Name = 'OrdenarPorTotal'
        Fields = 'cr_vlr_recebido;cr_nome_vendedor'
        Options = [ixDescending, ixCaseInsensitive]
      end>
    Indexes = <
      item
        Active = True
        Name = 'OrdenarPorRepresentante'
        Fields = 'cr_nome_vendedor;cr_vlr_comissao'
        Options = [soNoCase]
      end
      item
        Active = True
        Name = 'OrdenarPorComissao'
        Fields = 'cr_vlr_comissao;cr_nome_vendedor'
        Options = [soNoCase, soDescending]
      end
      item
        Active = True
        Name = 'OrdenarPorDevolvido'
        Fields = 'cr_vlr_devolvido;cr_nome_vendedor'
        Options = [soNoCase, soDescending]
      end
      item
        Active = True
        Name = 'OrdenarPorJuros'
        Fields = 'cr_vlr_juros;cr_nome_vendedor'
        Options = [soNoCase, soDescending]
      end
      item
        Active = True
        Name = 'OrdenarPorMulta'
        Fields = 'cr_vlr_multa;cr_nome_vendedor'
        Options = [soNoCase, soDescending]
      end
      item
        Active = True
        Name = 'OrdenarPorTotal'
        Fields = 'cr_vlr_recebido;cr_nome_vendedor'
        Options = [soNoCase, soDescending]
      end>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 96
    Top = 371
    object fdqryComissaoRecCR_VENDEDOR: TIntegerField
      FieldName = 'CR_VENDEDOR'
    end
    object fdqryComissaoRecCR_NOME_VENDEDOR: TStringField
      FieldName = 'CR_NOME_VENDEDOR'
      Size = 255
    end
    object fdqryComissaoRecCR_COMISSAO: TCurrencyField
      FieldName = 'CR_COMISSAO'
    end
    object fdqryComissaoRecCR_VLR_RECEBIDO: TCurrencyField
      FieldName = 'CR_VLR_RECEBIDO'
    end
    object fdqryComissaoRecCR_VLR_COMISSAO: TCurrencyField
      FieldName = 'CR_VLR_COMISSAO'
    end
    object fdqryComissaoRecCR_VLR_DEVOLVIDO: TCurrencyField
      FieldName = 'CR_VLR_DEVOLVIDO'
    end
    object fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO: TCurrencyField
      FieldName = 'CR_VLR_COMISSAO_DEVOLVIDO'
    end
    object fdqryComissaoRecCR_VLR_JUROS: TCurrencyField
      FieldName = 'CR_VLR_JUROS'
    end
    object fdqryComissaoRecCR_VLR_COMISSAO_JUROS: TCurrencyField
      FieldName = 'CR_VLR_COMISSAO_JUROS'
    end
    object fdqryComissaoRecCR_VLR_MULTA: TCurrencyField
      FieldName = 'CR_VLR_MULTA'
    end
    object fdqryComissaoRecCR_VLR_COMISSAO_MULTA: TCurrencyField
      FieldName = 'CR_VLR_COMISSAO_MULTA'
    end
  end
  object frxdbdtstCOMISSAO_REC: TfrxDBDataset
    UserName = 'frxDBDatasetComissaoRec'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CR_VENDEDOR=CR_VENDEDOR'
      'CR_NOME_VENDEDOR=CR_NOME_VENDEDOR'
      'CR_COMISSAO=CR_COMISSAO'
      'CR_VLR_RECEBIDO=CR_VLR_RECEBIDO'
      'CR_VLR_COMISSAO=CR_VLR_COMISSAO'
      'CR_VLR_DEVOLVIDO=CR_VLR_DEVOLVIDO'
      'CR_VLR_COMISSAO_DEVOLVIDO=CR_VLR_COMISSAO_DEVOLVIDO'
      'CR_VLR_JUROS=CR_VLR_JUROS'
      'CR_VLR_COMISSAO_JUROS=CR_VLR_COMISSAO_JUROS'
      'CR_VLR_MULTA=CR_VLR_MULTA'
      'CR_VLR_COMISSAO_MULTA=CR_VLR_COMISSAO_MULTA')
    DataSet = fdmComissaoRec
    BCDToCurrency = False
    DataSetOptions = []
    Left = 96
    Top = 421
  end
  object frxComissaoRec: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45169.627221990740000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure SinteticoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <vTipo> <> '#39'A'#39' then'
      '  begin              '
      '    if Frac(<Line> / 2) = 0.5 then'
      '      mmoLinha.Color := $00EBEBEB'
      '    else'
      '      mmoLinha.Color := clWhite;'
      '  end;'
      ''
      '  if <vTipo> = '#39'A'#39' then'
      '  begin'
      '    mmNomeVendedor.Font.Style := fsBold;'
      ''
      '    //Vendedor                          '
      '    if <vTipoVendedor> = '#39'V'#39' Then'
      '    begin                '
      '      mmNomeVendedor.Text       := '#39'Representante: '#39' +'
      
        '                                   IntToStr(<frxDBDatasetComissa' +
        'oRec."CR_VENDEDOR">) + '#39' - '#39' +'
      
        '                                   <frxDBDatasetComissaoRec."CR_' +
        'NOME_VENDEDOR">;'
      '    end;'
      '    //Supervisor                        '
      '    if <vTipoVendedor> = '#39'S'#39' Then'
      '    begin                '
      '      mmNomeVendedor.Text       := '#39'Supervisor: '#39' +'
      
        '                                   IntToStr(<frxDBDatasetComissa' +
        'oRec."CR_VENDEDOR">) + '#39' - '#39' +'
      
        '                                   <frxDBDatasetComissaoRec."CR_' +
        'NOME_VENDEDOR">;'
      '    end;'
      '    //Tecnico                  '
      '    if <vTipoVendedor> = '#39'T'#39' Then'
      '    begin                '
      '      mmNomeVendedor.Text       := '#39'T'#233'cnico: '#39' +'
      
        '                                   IntToStr(<frxDBDatasetComissa' +
        'oRec."CR_VENDEDOR">) + '#39' - '#39' +'
      
        '                                   <frxDBDatasetComissaoRec."CR_' +
        'NOME_VENDEDOR">;'
      '    end;       '
      '  end;            '
      'end;'
      ''
      'procedure RecRecebimentosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinhaRec.Color := $00EBEBEB'
      '  else'
      '   mmoLinhaRec.Color := clWhite;  '
      'end;'
      ''
      'procedure RecDevolvidosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinhaDev.Color := $00EBEBEB'
      '  else'
      '   mmoLinhaDev.Color := clWhite;  '
      'end;'
      ''
      'procedure RecJurosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinhaJur.Color := $00EBEBEB'
      '  else'
      '   mmoLinhaJur.Color := clWhite;  '
      'end;'
      ''
      'procedure RecMultasOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinhaMul.Color := $00EBEBEB'
      '  else'
      '   mmoLinhaMul.Color := clWhite;  '
      'end;'
      ''
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  //Limpos os filtros pois por algum motivo fica acumolado na me' +
        'moria do fasst                                                  ' +
        '                                                                ' +
        '                                                            '
      '  if <vTipo> = '#39'S'#39' then'
      '  begin'
      
        '    RecRecebimentos.Filter := '#39'<frxDBDatasetComissaoRecLista."RE' +
        'C_VENDEDOR"> < 0'#39';                     '
      
        '    RecDevolvidos.Filter   := '#39'<frxDBDatasetComissaoRecDev."REC_' +
        'VENDEDOR"> < 0'#39';      '
      
        '    RecJuros.Filter        := '#39'<frxDBDatasetComissaoRecJuros."RE' +
        'C_VENDEDOR"> < 0'#39';      '
      
        '    RecMultas.Filter       := '#39'<frxDBDatasetComissaoRecMulta."RE' +
        'C_VENDEDOR"> < 0'#39';      '
      '  end;'
      ' '
      '  if <vTipo> = '#39'A'#39' then'
      '  begin'
      '    PageHeader1.Height     := 60;'
      '    ReportSummary1.Visible := False;        '
      '    Sintetico.StartNewPage := True;'
      '    mmTitCabecalho.Visible := False;          '
      
        '    mmTitVendedor.Visible  := False;                            ' +
        '                 '
      
        '    mmTitPorcento.Visible  := False;                            ' +
        '          '
      '    mmTitTotal.Visible     := False;  '
      '    mmTitDevolvido.Visible := False;  '
      '    mmTitJuros.Visible     := False;  '
      '    mmTitMulta.Visible     := False;  '
      '    mmTitComissao.Visible  := False;  '
      '    mmPorcento.Visible     := False;'
      '    mmTotal.Visible        := False;  '
      '    mmDevolvido.Visible    := False;  '
      '    mmJuros.Visible        := False;  '
      '    mmMulta.Visible        := False;  '
      '    mmComissao.Visible     := False;'
      '  end;'
      '  '
      '  //Vendedor                          '
      '  if <vTipoVendedor> = '#39'V'#39' Then'
      '    mmTitVendedor.Text := '#39'Nome Representante'#39';  '
      ''
      '  //Supervisor'
      '  if <vTipoVendedor> = '#39'S'#39' Then'
      '    mmTitVendedor.Text := '#39'Nome Supervisor'#39';      '
      ''
      '  //Tecnico'
      '  if <vTipoVendedor> = '#39'T'#39' Then'
      '    mmTitVendedor.Text := '#39'Nome T'#233'cnico'#39';      '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 96
    Top = 471
    Datasets = <
      item
        DataSet = frxdbdtstCOMISSAO_REC
        DataSetName = 'frxDBDatasetComissaoRec'
      end
      item
        DataSet = frxdbdtstComissaoRecDev
        DataSetName = 'frxDBDatasetComissaoRecDev'
      end
      item
        DataSet = frxdbdtstComissaoRecJuros
        DataSetName = 'frxDBDatasetComissaoRecJuros'
      end
      item
        DataSet = frxdbdtstComissaoRecLista
        DataSetName = 'frxDBDatasetComissaoRecLista'
      end
      item
        DataSet = frxdbdtstComissaoRecMulta
        DataSetName = 'frxDBDatasetComissaoRecMulta'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vTipo'
        Value = Null
      end
      item
        Name = 'vTipoVendedor'
        Value = ''
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelComissaoPorRecebimento: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      PrintIfEmpty = False
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 907.087200000000000000
        Width = 755.906000000000000000
        object Memo28: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779999953000
          Width = 446.179344760000000000
          Height = 17.007874015748000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.889763779999953000
          Width = 75.590600000000000000
          Height = 17.007874015748000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 79.370081180000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object mmTitCabecalho: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 58.582677160000000000
          Width = 755.906000000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779999999000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Relat'#243'rio Comiss'#227'o por Recebimento')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Top = 28.724409450000000000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 393.512060000000000000
          Top = 1.889763779999999000
          Width = 359.055350000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTitVendedor: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 58.582679610000000000
          Width = 281.574793390000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Representante')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTitPorcento: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 299.485158570000000000
          Top = 58.582679610000000000
          Width = 54.803149610000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'M'#233'dia(%)')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTitJuros: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 531.386210000000000000
          Top = 58.582679605196800000
          Width = 73.700787400000000000
          Height = 20.787401574803200000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Juros')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTitComissao: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 58.582679605196800000
          Width = 73.700787400000000000
          Height = 20.787401574803200000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTitTotal: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 356.095238100000000000
          Top = 58.582679605196800000
          Width = 98.462692160000000000
          Height = 20.787401574803200000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTitDevolvido: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 456.190476190000000000
          Top = 58.582679605196800000
          Width = 73.700787400000000000
          Height = 20.787401574803200000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Devolvido')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTitMulta: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 606.761904760000000000
          Top = 58.582679605196800000
          Width = 73.700787400000000000
          Height = 20.787401574803200000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Multa')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Sintetico: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677165350000000000
        Top = 158.740260000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'SinteticoOnBeforePrint'
        DataSet = frxdbdtstCOMISSAO_REC
        DataSetName = 'frxDBDatasetComissaoRec'
        PrintIfDetailEmpty = True
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmNomeVendedor: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000010000
          Width = 296.692913390000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstCOMISSAO_REC
          DataSetName = 'frxDBDatasetComissaoRec'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetComissaoRec."CR_VENDEDOR"] - [frxDBDatasetComissaoR' +
              'ec."CR_NOME_VENDEDOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmPorcento: TfrxMemoView
          AllowVectorExport = True
          Left = 299.485158570000000000
          Top = 1.889763780000010000
          Width = 54.803149610000000000
          Height = 18.897637800000000000
          DataField = 'CR_COMISSAO'
          DataSet = frxdbdtstCOMISSAO_REC
          DataSetName = 'frxDBDatasetComissaoRec'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRec."CR_COMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmJuros: TfrxMemoView
          AllowVectorExport = True
          Left = 531.386210000000000000
          Top = 1.889763780000010000
          Width = 73.700787400000000000
          Height = 18.897637800000000000
          DataField = 'CR_VLR_JUROS'
          DataSet = frxdbdtstCOMISSAO_REC
          DataSetName = 'frxDBDatasetComissaoRec'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRec."CR_VLR_JUROS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmComissao: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 1.889763780000010000
          Width = 73.700787400000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[<frxDBDatasetComissaoRec."CR_VLR_COMISSAO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 356.095238100000000000
          Top = 1.889763780000010000
          Width = 98.462692160000000000
          Height = 18.897637800000000000
          DataField = 'CR_VLR_RECEBIDO'
          DataSet = frxdbdtstCOMISSAO_REC
          DataSetName = 'frxDBDatasetComissaoRec'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRec."CR_VLR_RECEBIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmDevolvido: TfrxMemoView
          AllowVectorExport = True
          Left = 456.190476190000000000
          Top = 1.889763780000010000
          Width = 73.700787400000000000
          Height = 18.897637800000000000
          DataField = 'CR_VLR_DEVOLVIDO'
          DataSet = frxdbdtstCOMISSAO_REC
          DataSetName = 'frxDBDatasetComissaoRec'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRec."CR_VLR_DEVOLVIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmMulta: TfrxMemoView
          AllowVectorExport = True
          Left = 606.761904760000000000
          Top = 1.889763780000010000
          Width = 73.700787400000000000
          Height = 18.897637800000000000
          DataField = 'CR_VLR_MULTA'
          DataSet = frxdbdtstCOMISSAO_REC
          DataSetName = 'frxDBDatasetComissaoRec'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRec."CR_VLR_MULTA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object RecRecebimentos: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 268.346630000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'RecRecebimentosOnBeforePrint'
        DataSet = frxdbdtstComissaoRecLista
        DataSetName = 'frxDBDatasetComissaoRecLista'
        Filter = 
          '<frxDBDatasetComissaoRec."CR_VENDEDOR"> = <frxDBDatasetComissaoR' +
          'ecLista."REC_VENDEDOR">'
        RowCount = 0
        object mmoLinhaRec: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889775980000024000
          Width = 75.590568270000000000
          Height = 17.007874020000000000
          DataField = 'REC_ORIGEM'
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecLista."REC_ORIGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 77.502473810000000000
          Top = 1.889775980000024000
          Width = 52.913385826771600000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecLista."REC_ID_ORIGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 310.811023620000000000
          Top = 1.889778429999979000
          Width = 255.118120000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetComissaoRecLista."REC_CLIENTE">] - [<frxDBDatasetC' +
              'omissaoRecLista."CLI_RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 1.889778429999979000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecLista."VALOR_COMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 568.283847790000000000
          Top = 1.889778429999979000
          Width = 39.685029610000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '[((<frxDBDatasetComissaoRecLista."VALOR_COMISSAO">/<frxDBDataset' +
              'ComissaoRecLista."VALOR_RECEBIDO">) * 100)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 609.761904760000000000
          Top = 1.889778429999979000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecLista."VALOR_RECEBIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 131.761904760000000000
          Top = 1.889775980000024000
          Width = 52.913420000000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecLista."REC_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 248.857142860000000000
          Top = 2.099566670000002000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DataField = 'RIT_DT_ACAO'
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecLista."RIT_DT_ACAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 187.000000000000000000
          Top = 1.889775980000024000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DataField = 'REC_DT_EMISSAO'
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecLista."REC_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Cabecalho_Recebimento: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 41.574803150000000000
        Top = 204.094620000000000000
        Width = 755.906000000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 41.574803150000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clMoneyGreen
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            'Listagem de Recebimentos')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 20.787399130000010000
          Width = 755.906000000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 20.787399130000010000
          Width = 75.590568270000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Origem')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 77.502473810000000000
          Top = 20.787399130000010000
          Width = 52.913385826771600000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 310.811023620000000000
          Top = 20.787401579999990000
          Width = 255.118120000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 20.787401579999990000
          Width = 73.700787400000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 568.283847790000000000
          Top = 20.787401579999990000
          Width = 39.685029610000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 609.761904760000000000
          Top = 20.787401579999990000
          Width = 73.700787400000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Recebido')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 131.761904760000000000
          Top = 20.787399130000010000
          Width = 52.913420000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Rec.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 248.857142860000000000
          Top = 20.787399130000010000
          Width = 60.472480000000000000
          Height = 20.787404020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Rcbto')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 187.000000000000000000
          Top = 20.787399130000010000
          Width = 60.472480000000000000
          Height = 20.787404020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Rodape_Recebimentos: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 313.700990000000000000
        Width = 755.906000000000000000
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000010000
          Width = 75.590568270000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde: [COUNT(RecRecebimentos)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 1.889763780000010000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoRecLista."VALOR_COMISSAO">,RecRecebime' +
              'ntos)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 609.761904760000000000
          Top = 1.889763780000010000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoRecLista."VALOR_RECEBIDO">,RecRecebime' +
              'ntos)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 534.386210000000000000
          Top = 1.889763780000010000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 861.732840000000000000
        Width = 755.906000000000000000
        object Memo95: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 531.386210000000000000
          Top = 1.889763779999953000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstCOMISSAO_REC
          DataSetName = 'frxDBDatasetComissaoRec'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoRec."CR_VLR_JUROS">,Sintetico)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 1.889763779999953000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoRec."CR_VLR_COMISSAO">,Sintetico)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 356.190476190000000000
          Top = 1.889763779999953000
          Width = 98.462692160000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstCOMISSAO_REC
          DataSetName = 'frxDBDatasetComissaoRec'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoRec."CR_VLR_RECEBIDO">,Sintetico)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 456.285714280000000000
          Top = 1.889763779999953000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstCOMISSAO_REC
          DataSetName = 'frxDBDatasetComissaoRec'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoRec."CR_VLR_DEVOLVIDO">,Sintetico)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 606.761904760000000000
          Top = 1.889763779999953000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstCOMISSAO_REC
          DataSetName = 'frxDBDatasetComissaoRec'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoRec."CR_VLR_MULTA">,Sintetico)]')
          ParentFont = False
        end
        object Memo96: TfrxMemoView
          AllowVectorExport = True
          Left = 281.000000000000000000
          Top = 1.889763779999953000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object RecDevolvidos: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 423.307360000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'RecDevolvidosOnBeforePrint'
        DataSet = frxdbdtstComissaoRecDev
        DataSetName = 'frxDBDatasetComissaoRecDev'
        Filter = 
          '<frxDBDatasetComissaoRec."CR_VENDEDOR"> = <frxDBDatasetComissaoR' +
          'ecDev."REC_VENDEDOR">'
        RowCount = 0
        object mmoLinhaDev: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889775980000024000
          Width = 75.590568270000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecDev."REC_ORIGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 77.502473810000000000
          Top = 1.889775980000024000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DataField = 'REC_ID_ORIGEM'
          DataSet = frxdbdtstComissaoRecDev
          DataSetName = 'frxDBDatasetComissaoRecDev'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecDev."REC_ID_ORIGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 202.294682380000000000
          Top = 1.889778429999979000
          Width = 348.850393700787000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetComissaoRecDev."REC_CLIENTE">] - [<frxDBDatasetCom' +
              'issaoRecDev."CLI_RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 1.889778429999979000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataField = 'VALOR_COMISSAO_DEVOLVIDO'
          DataSet = frxdbdtstComissaoRecDev
          DataSetName = 'frxDBDatasetComissaoRecDev'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecDev."VALOR_COMISSAO_DEVOLVIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 553.283847790000000000
          Top = 1.889778429999979000
          Width = 54.803149610000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '[((<frxDBDatasetComissaoRecDev."VALOR_COMISSAO_DEVOLVIDO">/<frxD' +
              'BDatasetComissaoRecDev."VALOR_DEVOLVIDO">) * 100)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 609.761904760000000000
          Top = 1.889778429999979000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataField = 'VALOR_DEVOLVIDO'
          DataSet = frxdbdtstComissaoRecDev
          DataSetName = 'frxDBDatasetComissaoRecDev'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecDev."VALOR_DEVOLVIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 139.761904760000000000
          Top = 1.889775980000024000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DataField = 'REC_ID'
          DataSet = frxdbdtstComissaoRecDev
          DataSetName = 'frxDBDatasetComissaoRecDev'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecDev."REC_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Cabecalho_Devolvidos: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 41.574803150000000000
        Top = 359.055350000000000000
        Width = 755.906000000000000000
        object Memo40: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 41.574803150000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clMoneyGreen
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            'Listagem de Devolu'#231#245'es')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 20.787399129999980000
          Width = 755.906000000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 20.787399129999980000
          Width = 75.590568270000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Origem')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo43: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 77.502473810000000000
          Top = 20.787399129999980000
          Width = 60.472480000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 203.247063330000000000
          Top = 20.787401579999990000
          Width = 348.850393700000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 20.787401579999990000
          Width = 73.700787400000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 553.283847790000000000
          Top = 20.787401579999990000
          Width = 54.803149610000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 609.761904760000000000
          Top = 20.787401579999990000
          Width = 73.700787400000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Recebido')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 139.761904760000000000
          Top = 20.787399129999980000
          Width = 60.472480000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Rec.')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Rodape_Devolucao: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 468.661720000000000000
        Width = 755.906000000000000000
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000010000
          Width = 75.590568270000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde: [COUNT(RecDevolvidos)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 1.889763780000010000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoRecDev."VALOR_COMISSAO_DEVOLVIDO">,Rec' +
              'Devolvidos)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 609.761904760000000000
          Top = 1.889763780000010000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoRecDev."VALOR_DEVOLVIDO">,RecDevolvido' +
              's)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 534.386210000000000000
          Top = 1.889763780000010000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object RecJuros: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 578.268090000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'RecJurosOnBeforePrint'
        DataSet = frxdbdtstComissaoRecJuros
        DataSetName = 'frxDBDatasetComissaoRecJuros'
        Filter = 
          '<frxDBDatasetComissaoRec."CR_VENDEDOR"> = <frxDBDatasetComissaoR' +
          'ecJuros."REC_VENDEDOR">'
        RowCount = 0
        object mmoLinhaJur: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889775979999968000
          Width = 75.590568270000000000
          Height = 17.007874020000000000
          DataField = 'REC_ORIGEM'
          DataSet = frxdbdtstComissaoRecJuros
          DataSetName = 'frxDBDatasetComissaoRecJuros'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecJuros."REC_ORIGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 77.502473810000000000
          Top = 1.889775979999968000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DataField = 'REC_ORIGEM'
          DataSet = frxdbdtstComissaoRecJuros
          DataSetName = 'frxDBDatasetComissaoRecJuros'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecJuros."REC_ORIGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 202.294682380000000000
          Top = 1.889778429999979000
          Width = 348.850393700787000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetComissaoRecJuros."REC_CLIENTE">] - [<frxDBDatasetC' +
              'omissaoRecJuros."CLI_RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 1.889778429999979000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataField = 'VALOR_COMISSAO_JUROS'
          DataSet = frxdbdtstComissaoRecJuros
          DataSetName = 'frxDBDatasetComissaoRecJuros'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecJuros."VALOR_COMISSAO_JUROS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 553.283847790000000000
          Top = 1.889778429999979000
          Width = 54.803149610000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '[((<frxDBDatasetComissaoRecJuros."VALOR_COMISSAO_JUROS">/<frxDBD' +
              'atasetComissaoRecJuros."VALOR_JUROS">) * 100)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 609.761904760000000000
          Top = 1.889778429999979000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataField = 'VALOR_JUROS'
          DataSet = frxdbdtstComissaoRecJuros
          DataSetName = 'frxDBDatasetComissaoRecJuros'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecJuros."VALOR_JUROS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 139.761904760000000000
          Top = 1.889775979999968000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DataField = 'REC_ID'
          DataSet = frxdbdtstComissaoRecJuros
          DataSetName = 'frxDBDatasetComissaoRecJuros'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecJuros."REC_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Cabecalho_Juros: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 41.574803150000000000
        Top = 514.016080000000000000
        Width = 755.906000000000000000
        object Memo61: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 41.574803150000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clMoneyGreen
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            'Listagem de Juros')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 20.787399130000040000
          Width = 755.906000000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 20.787399130000040000
          Width = 75.590568270000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Origem')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 77.502473810000000000
          Top = 20.787399130000040000
          Width = 60.472480000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo65: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 202.294682380000000000
          Top = 20.787401580000050000
          Width = 348.850393700000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo66: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 20.787401580000050000
          Width = 73.700787400000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo67: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 553.283847790000000000
          Top = 20.787401580000050000
          Width = 54.803149610000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo68: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 609.761904760000000000
          Top = 20.787401580000050000
          Width = 73.700787400000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Recebido')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo69: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 139.761904760000000000
          Top = 20.787399130000040000
          Width = 60.472480000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Rec.')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Rodape_Juros: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 623.622450000000000000
        Width = 755.906000000000000000
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779999953000
          Width = 75.590568270000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde: [COUNT(RecJuros)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 1.889763779999953000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoRecJuros."VALOR_COMISSAO_JUROS">,RecJu' +
              'ros)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 609.761904760000000000
          Top = 1.889763779999953000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoRecJuros."VALOR_JUROS">,RecJuros)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 534.386210000000000000
          Top = 1.889763779999953000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object RecMultas: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 733.228820000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'RecMultasOnBeforePrint'
        DataSet = frxdbdtstComissaoRecMulta
        DataSetName = 'frxDBDatasetComissaoRecMulta'
        Filter = 
          '<frxDBDatasetComissaoRec."CR_VENDEDOR"> = <frxDBDatasetComissaoR' +
          'ecJuros."REC_VENDEDOR">'
        RowCount = 0
        object mmoLinhaMul: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889775979999968000
          Width = 75.590568270000000000
          Height = 17.007874020000000000
          DataField = 'REC_ORIGEM'
          DataSet = frxdbdtstComissaoRecMulta
          DataSetName = 'frxDBDatasetComissaoRecMulta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecMulta."REC_ORIGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 77.502473810000000000
          Top = 1.889775979999968000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DataField = 'REC_ID_ORIGEM'
          DataSet = frxdbdtstComissaoRecMulta
          DataSetName = 'frxDBDatasetComissaoRecMulta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecMulta."REC_ID_ORIGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 202.294682380000000000
          Top = 1.889778429999979000
          Width = 348.850393700787000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetComissaoRecMulta."REC_CLIENTE">] - [<frxDBDatasetC' +
              'omissaoRecMulta."CLI_RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 1.889778429999979000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataField = 'VALOR_COMISSAO_MULTA'
          DataSet = frxdbdtstComissaoRecMulta
          DataSetName = 'frxDBDatasetComissaoRecMulta'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecMulta."VALOR_COMISSAO_MULTA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 553.283847790000000000
          Top = 1.889778429999979000
          Width = 54.803149610000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '[((<frxDBDatasetComissaoRecMulta."VALOR_COMISSAO_MULTA">/<frxDBD' +
              'atasetComissaoRecMulta."VALOR_MULTA">) * 100)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 609.761904760000000000
          Top = 1.889778429999979000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataField = 'VALOR_MULTA'
          DataSet = frxdbdtstComissaoRecMulta
          DataSetName = 'frxDBDatasetComissaoRecMulta'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecMulta."VALOR_MULTA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Left = 139.761904760000000000
          Top = 1.889775979999968000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DataField = 'REC_ID'
          DataSet = frxdbdtstComissaoRecMulta
          DataSetName = 'frxDBDatasetComissaoRecMulta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoRecMulta."REC_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Cabecalho_Multa: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 41.574803149606300000
        Top = 668.976810000000000000
        Width = 755.906000000000000000
        object Memo82: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 41.574803149606300000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clMoneyGreen
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            'Listagem de Multas')
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 20.787399129606340000
          Width = 755.906000000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo84: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 20.787399129606340000
          Width = 75.590568270000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Origem')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo85: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 77.502473810000000000
          Top = 20.787399129606340000
          Width = 60.472480000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo86: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 202.294682380000000000
          Top = 20.787401579606350000
          Width = 348.850393700000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo87: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 20.787401579606350000
          Width = 73.700787400000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo88: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 553.283847790000000000
          Top = 20.787401579606350000
          Width = 54.803149610000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo89: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 609.761904760000000000
          Top = 20.787401579606350000
          Width = 73.700787400000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Recebido')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo90: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 139.761904760000000000
          Top = 20.787399129606340000
          Width = 60.472480000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Rec.')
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
        Height = 20.787401570000000000
        Top = 778.583180000000000000
        Width = 755.906000000000000000
        object Memo91: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779999953000
          Width = 75.590568270000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde: [COUNT(RecMultas)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo92: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 1.889763779999953000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoRecMulta."VALOR_COMISSAO_MULTA">,RecMu' +
              'ltas)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo93: TfrxMemoView
          AllowVectorExport = True
          Left = 609.761904760000000000
          Top = 1.889763779999953000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoRecMulta."VALOR_MULTA">,RecMultas)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo94: TfrxMemoView
          AllowVectorExport = True
          Left = 534.386210000000000000
          Top = 1.889763779999953000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryComissaoRecLista: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      ' select'
      '     tb_recebimento.rec_id,'
      '     tb_recebimento.rec_dt_emissao,'
      '     tb_recebimento_item.rit_dt_acao,'
      '     tb_recebimento.rec_vendedor,'
      '     tb_vendedor.vdr_fantasia_apelido,'
      
        '     tb_recebimento.rec_perc_comissao,                          ' +
        '                                                                ' +
        '                                       '
      '     tb_recebimento.rec_cliente,'
      '     tb_cliente.cli_rsocial_nome,'
      '     tb_recebimento.rec_origem,'
      '     tb_recebimento.rec_id_origem,'
      
        '     coalesce(tb_recebimento_item.rit_valor, 0) as valor_recebid' +
        'o,'
      
        '     coalesce((tb_recebimento_item.rit_valor * cast(tb_recebimen' +
        'to.rec_perc_comissao as numeric(15,2)) / 100), 0) as valor_comis' +
        'sao'
      
        ' from tb_recebimento_item                                       ' +
        '                                                                ' +
        '                                       '
      
        '    left outer join tb_recebimento on (tb_recebimento.rec_id = t' +
        'b_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empr' +
        'esa = tb_recebimento_item.rit_empresa) '
      
        '    left outer join tb_cliente on (tb_cliente.cli_id = tb_recebi' +
        'mento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.' +
        'rec_empresa)'
      
        '    left outer join tb_vendedor on (tb_recebimento.rec_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_' +
        'vendedor.vdr_id)                       '
      
        ' where                                                          ' +
        '                                                                ' +
        '                                       '
      
        '    (                                                           ' +
        '                                                                ' +
        '                                       '
      '       (tb_recebimento_item.rit_empresa = :empresa)'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                       '
      
        '       (tb_recebimento_item.rit_dt_acao between :DataInicial and' +
        ' :DataFinal)'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                       '
      '       (tb_recebimento_item.rit_acao = '#39'RC'#39')'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                       '
      '       (tb_recebimento_item.rit_especie_moeda <> '#39'RS'#39')'
      '    and'
      '       (tb_recebimento.rec_vendedor > 0)'
      '    )'
      'order by tb_vendedor.vdr_fantasia_apelido')
    Left = 282
    Top = 270
    ParamData = <
      item
        Name = 'EMPRESA'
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
    object fdqryComissaoRecListaREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
    end
    object fdqryComissaoRecListaREC_VENDEDOR: TIntegerField
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
    end
    object fdqryComissaoRecListaVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryComissaoRecListaREC_PERC_COMISSAO: TBCDField
      FieldName = 'REC_PERC_COMISSAO'
      Origin = 'REC_PERC_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryComissaoRecListaREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryComissaoRecListaCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryComissaoRecListaREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Size = 30
    end
    object fdqryComissaoRecListaREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryComissaoRecListaVALOR_RECEBIDO: TBCDField
      FieldName = 'VALOR_RECEBIDO'
      Origin = 'VALOR_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryComissaoRecListaVALOR_COMISSAO: TBCDField
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      Precision = 18
    end
    object fdqryComissaoRecListaRIT_DT_ACAO: TDateField
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryComissaoRecListaREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
  end
  object fdqryComissaoRecDev: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      
        ' select                                                         ' +
        '                                                                ' +
        '                                       '
      '     tb_recebimento.rec_id,'
      '     tb_recebimento.rec_vendedor,'
      '     tb_vendedor.vdr_fantasia_apelido,'
      
        '     tb_recebimento.rec_perc_comissao,                          ' +
        '                                                                ' +
        '                                       '
      '     tb_recebimento.rec_cliente,'
      '     tb_cliente.cli_rsocial_nome,'
      '     tb_recebimento.rec_origem,'
      '     tb_recebimento.rec_id_origem,'
      
        '     coalesce(tb_recebimento_item.rit_valor, 0) as valor_devolvi' +
        'do,'
      
        '     coalesce((tb_recebimento_item.rit_valor) * (tb_recebimento.' +
        'rec_perc_comissao / 100), 0) as valor_comissao_devolvido'
      
        ' from tb_recebimento_item                                       ' +
        '                                                                ' +
        '                                       '
      
        '    left outer join tb_recebimento on (tb_recebimento.rec_id = t' +
        'b_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empr' +
        'esa = tb_recebimento_item.rit_empresa) '
      
        '    left outer join tb_cliente on (tb_cliente.cli_id = tb_recebi' +
        'mento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.' +
        'rec_empresa)'
      
        '    left outer join tb_vendedor on (tb_recebimento.rec_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_' +
        'vendedor.vdr_id)                       '
      
        ' where                                                          ' +
        '                                                                ' +
        '                                       '
      
        '    (                                                           ' +
        '                                                                ' +
        '                                       '
      '       (tb_recebimento_item.rit_empresa = :empresa)'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                       '
      
        '       (tb_recebimento_item.rit_dt_acao between :DataInicial and' +
        ' :DataFinal)'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                       '
      '       (tb_recebimento_item.rit_acao = '#39'RC'#39')'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                       '
      '       (tb_recebimento_item.rit_especie_moeda <> '#39'RS'#39')'
      '    and'
      '       (tb_recebimento.rec_vendedor > 0)'
      '    )'
      'order by tb_vendedor.vdr_fantasia_apelido')
    Left = 282
    Top = 371
    ParamData = <
      item
        Name = 'EMPRESA'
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
    object fdqryComissaoRecDevREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
    end
    object fdqryComissaoRecDevREC_VENDEDOR: TIntegerField
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
    end
    object fdqryComissaoRecDevVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryComissaoRecDevREC_PERC_COMISSAO: TBCDField
      FieldName = 'REC_PERC_COMISSAO'
      Origin = 'REC_PERC_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryComissaoRecDevREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryComissaoRecDevCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryComissaoRecDevREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Size = 30
    end
    object fdqryComissaoRecDevREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryComissaoRecDevVALOR_DEVOLVIDO: TBCDField
      FieldName = 'VALOR_DEVOLVIDO'
      Origin = 'VALOR_DEVOLVIDO'
      Precision = 18
      Size = 2
    end
    object fdqryComissaoRecDevVALOR_COMISSAO_DEVOLVIDO: TBCDField
      FieldName = 'VALOR_COMISSAO_DEVOLVIDO'
      Origin = 'VALOR_COMISSAO_DEVOLVIDO'
      Precision = 18
    end
  end
  object frxdbdtstComissaoRecLista: TfrxDBDataset
    UserName = 'frxDBDatasetComissaoRecLista'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'REC_VENDEDOR=REC_VENDEDOR'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'REC_PERC_COMISSAO=REC_PERC_COMISSAO'
      'REC_CLIENTE=REC_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'REC_ORIGEM=REC_ORIGEM'
      'REC_ID_ORIGEM=REC_ID_ORIGEM'
      'VALOR_RECEBIDO=VALOR_RECEBIDO'
      'VALOR_COMISSAO=VALOR_COMISSAO'
      'RIT_DT_ACAO=RIT_DT_ACAO'
      'REC_DT_EMISSAO=REC_DT_EMISSAO')
    DataSet = fdqryComissaoRecLista
    BCDToCurrency = False
    DataSetOptions = []
    Left = 282
    Top = 321
  end
  object frxdbdtstComissaoRecDev: TfrxDBDataset
    UserName = 'frxDBDatasetComissaoRecDev'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'REC_VENDEDOR=REC_VENDEDOR'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'REC_PERC_COMISSAO=REC_PERC_COMISSAO'
      'REC_CLIENTE=REC_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'REC_ORIGEM=REC_ORIGEM'
      'REC_ID_ORIGEM=REC_ID_ORIGEM'
      'VALOR_DEVOLVIDO=VALOR_DEVOLVIDO'
      'VALOR_COMISSAO_DEVOLVIDO=VALOR_COMISSAO_DEVOLVIDO')
    DataSet = fdqryComissaoRecDev
    BCDToCurrency = False
    DataSetOptions = []
    Left = 282
    Top = 421
  end
  object fdqryComissaoRecJuros: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      
        ' select                                                         ' +
        '                                                                ' +
        '                                       '
      '     tb_recebimento.rec_id,'
      '     tb_recebimento.rec_vendedor,'
      '     tb_vendedor.vdr_fantasia_apelido,'
      
        '     tb_recebimento.rec_perc_comissao,                          ' +
        '                                                                ' +
        '                                       '
      '     tb_recebimento.rec_cliente,'
      '     tb_cliente.cli_rsocial_nome,'
      '     tb_recebimento.rec_origem,'
      '     tb_recebimento.rec_id_origem,'
      '     coalesce(tb_recebimento.rec_valor_juros, 0) as valor_juros,'
      
        '     coalesce(tb_recebimento.rec_valor_juros, 0) * (tb_recebimen' +
        'to.rec_perc_comissao / 100) as valor_comissao_juros'
      
        ' from tb_recebimento_item                                       ' +
        '                                                                ' +
        '                                       '
      
        '    left outer join tb_recebimento on (tb_recebimento.rec_id = t' +
        'b_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empr' +
        'esa = tb_recebimento_item.rit_empresa) '
      
        '    left outer join tb_cliente on (tb_cliente.cli_id = tb_recebi' +
        'mento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.' +
        'rec_empresa)'
      
        '    left outer join tb_vendedor on (tb_recebimento.rec_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_' +
        'vendedor.vdr_id)                       '
      
        ' where                                                          ' +
        '                                                                ' +
        '                                       '
      
        '    (                                                           ' +
        '                                                                ' +
        '                                       '
      '       (tb_recebimento_item.rit_empresa = :empresa)'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                       '
      
        '       (tb_recebimento_item.rit_dt_acao between :DataInicial and' +
        ' :DataFinal)'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                       '
      '       (tb_recebimento_item.rit_acao = '#39'RC'#39')'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                       '
      '       (tb_recebimento_item.rit_especie_moeda <> '#39'RS'#39')'
      '    and'
      '       (tb_recebimento.rec_vendedor > 0)'
      '    )'
      'order by tb_vendedor.vdr_fantasia_apelido')
    Left = 462
    Top = 270
    ParamData = <
      item
        Name = 'EMPRESA'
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
    object fdqryComissaoRecJurosREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
    end
    object fdqryComissaoRecJurosREC_VENDEDOR: TIntegerField
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
    end
    object fdqryComissaoRecJurosVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryComissaoRecJurosREC_PERC_COMISSAO: TBCDField
      FieldName = 'REC_PERC_COMISSAO'
      Origin = 'REC_PERC_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryComissaoRecJurosREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryComissaoRecJurosCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryComissaoRecJurosREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Size = 30
    end
    object fdqryComissaoRecJurosREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryComissaoRecJurosVALOR_JUROS: TBCDField
      FieldName = 'VALOR_JUROS'
      Origin = 'VALOR_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryComissaoRecJurosVALOR_COMISSAO_JUROS: TBCDField
      FieldName = 'VALOR_COMISSAO_JUROS'
      Origin = 'VALOR_COMISSAO_JUROS'
      Precision = 18
    end
  end
  object frxdbdtstComissaoRecJuros: TfrxDBDataset
    UserName = 'frxDBDatasetComissaoRecJuros'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'REC_VENDEDOR=REC_VENDEDOR'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'REC_PERC_COMISSAO=REC_PERC_COMISSAO'
      'REC_CLIENTE=REC_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'REC_ORIGEM=REC_ORIGEM'
      'REC_ID_ORIGEM=REC_ID_ORIGEM'
      'VALOR_JUROS=VALOR_JUROS'
      'VALOR_COMISSAO_JUROS=VALOR_COMISSAO_JUROS')
    DataSet = fdqryComissaoRecJuros
    BCDToCurrency = False
    DataSetOptions = []
    Left = 462
    Top = 321
  end
  object fdqryComissaoRecMulta: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      
        ' select                                                         ' +
        '                                                                ' +
        '                                       '
      '     tb_recebimento.rec_id,'
      '     tb_recebimento.rec_vendedor,'
      '     tb_vendedor.vdr_fantasia_apelido,'
      
        '     tb_recebimento.rec_perc_comissao,                          ' +
        '                                                                ' +
        '                                       '
      '     tb_recebimento.rec_cliente,'
      '     tb_cliente.cli_rsocial_nome,'
      '     tb_recebimento.rec_origem,'
      '     tb_recebimento.rec_id_origem,'
      '     coalesce(tb_recebimento.rec_valor_multa, 0) as valor_multa,'
      
        '     coalesce(tb_recebimento.rec_valor_multa, 0) * (tb_recebimen' +
        'to.rec_perc_comissao / 100) as valor_comissao_multa'
      
        ' from tb_recebimento_item                                       ' +
        '                                                                ' +
        '                                       '
      
        '    left outer join tb_recebimento on (tb_recebimento.rec_id = t' +
        'b_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empr' +
        'esa = tb_recebimento_item.rit_empresa) '
      
        '    left outer join tb_cliente on (tb_cliente.cli_id = tb_recebi' +
        'mento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.' +
        'rec_empresa)'
      
        '    left outer join tb_vendedor on (tb_recebimento.rec_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_' +
        'vendedor.vdr_id)                       '
      
        ' where                                                          ' +
        '                                                                ' +
        '                                       '
      
        '    (                                                           ' +
        '                                                                ' +
        '                                       '
      '       (tb_recebimento_item.rit_empresa = :empresa)'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                       '
      
        '       (tb_recebimento_item.rit_dt_acao between :DataInicial and' +
        ' :DataFinal)'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                       '
      '       (tb_recebimento_item.rit_acao = '#39'RC'#39')'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                       '
      '       (tb_recebimento_item.rit_especie_moeda <> '#39'RS'#39')'
      '    and'
      '       (tb_recebimento.rec_vendedor > 0)'
      '    )'
      'order by tb_vendedor.vdr_fantasia_apelido')
    Left = 462
    Top = 371
    ParamData = <
      item
        Name = 'EMPRESA'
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
    object fdqryComissaoRecMultaREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
    end
    object fdqryComissaoRecMultaREC_VENDEDOR: TIntegerField
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
    end
    object fdqryComissaoRecMultaVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryComissaoRecMultaREC_PERC_COMISSAO: TBCDField
      FieldName = 'REC_PERC_COMISSAO'
      Origin = 'REC_PERC_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryComissaoRecMultaREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryComissaoRecMultaCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryComissaoRecMultaREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Size = 30
    end
    object fdqryComissaoRecMultaREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryComissaoRecMultaVALOR_MULTA: TBCDField
      FieldName = 'VALOR_MULTA'
      Origin = 'VALOR_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryComissaoRecMultaVALOR_COMISSAO_MULTA: TBCDField
      FieldName = 'VALOR_COMISSAO_MULTA'
      Origin = 'VALOR_COMISSAO_MULTA'
      Precision = 18
    end
  end
  object frxdbdtstComissaoRecMulta: TfrxDBDataset
    UserName = 'frxDBDatasetComissaoRecMulta'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'REC_VENDEDOR=REC_VENDEDOR'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'REC_PERC_COMISSAO=REC_PERC_COMISSAO'
      'REC_CLIENTE=REC_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'REC_ORIGEM=REC_ORIGEM'
      'REC_ID_ORIGEM=REC_ID_ORIGEM'
      'VALOR_MULTA=VALOR_MULTA'
      'VALOR_COMISSAO_MULTA=VALOR_COMISSAO_MULTA')
    DataSet = fdqryComissaoRecMulta
    BCDToCurrency = False
    DataSetOptions = []
    Left = 462
    Top = 421
  end
  object fdqryRelComissaoDevolucao: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select '
      '    tb_devolucao.dev_valor_comissao,'
      '    tb_devolucao.dev_total_devolucao,'
      '    tb_devolucao.dev_saldo_flex,'
      '    tb_devolucao.dev_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_devolucao.dev_dt_emissao,'
      '    tb_devolucao.dev_pedido'
      'from tb_devolucao'
      
        '   left outer join tb_pedido_venda pedido on (tb_devolucao.dev_e' +
        'mpresa = pedido.pev_empresa) and (tb_devolucao.dev_pedido = pedi' +
        'do.pev_id)'
      
        '   left outer join tb_natureza_operacao on (pedido.pev_empresa =' +
        ' tb_natureza_operacao.nop_empresa) and (pedido.pev_natureza_oper' +
        'acao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_cliente on (tb_devolucao.dev_empresa = tb_' +
        'cliente.cli_empresa) and (tb_devolucao.dev_cliente = tb_cliente.' +
        'cli_id)'
      'where '
      '   ('
      '      (tb_devolucao.dev_empresa = :dev_empresa)'
      '   and '
      '      (tb_devolucao.dev_status = '#39'N'#39')'
      '   and '
      '      (tb_devolucao.dev_origem = '#39'P'#39')'
      '   and '
      '      (tb_devolucao.dev_vendedor = :dev_vendedor)'
      '   and '
      
        '      (tb_devolucao.dev_dt_emissao between :data_inicial and :da' +
        'ta_final)'
      '   and '
      '      (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')'
      '   )')
    Left = 278
    Top = 471
    ParamData = <
      item
        Name = 'DEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEV_VENDEDOR'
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
    object fdqryRelComissaoDevolucaoDEV_PEDIDO: TIntegerField
      FieldName = 'DEV_PEDIDO'
      Origin = 'DEV_PEDIDO'
    end
    object fdqryRelComissaoDevolucaoDEV_DT_EMISSAO: TDateField
      FieldName = 'DEV_DT_EMISSAO'
      Origin = 'DEV_DT_EMISSAO'
    end
    object fdqryRelComissaoDevolucaoDEV_CLIENTE: TIntegerField
      FieldName = 'DEV_CLIENTE'
      Origin = 'DEV_CLIENTE'
    end
    object fdqryRelComissaoDevolucaoCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRelComissaoDevolucaoDEV_VALOR_COMISSAO: TBCDField
      FieldName = 'DEV_VALOR_COMISSAO'
      Origin = 'DEV_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoDevolucaoDEV_TOTAL_DEVOLUCAO: TBCDField
      FieldName = 'DEV_TOTAL_DEVOLUCAO'
      Origin = 'DEV_TOTAL_DEVOLUCAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoDevolucaoDEV_SALDO_FLEX: TBCDField
      FieldName = 'DEV_SALDO_FLEX'
      Origin = 'DEV_SALDO_FLEX'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_CFOP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select'
      '    tb_natureza_operacao.nop_id,'
      '    tb_natureza_operacao.nop_cfop,'
      '    tb_natureza_operacao.nop_descricao'
      'from tb_comissao_cfop_deduzir   '
      
        '   left outer join tb_natureza_operacao on (tb_comissao_cfop_ded' +
        'uzir.ccd_empresa = tb_natureza_operacao.nop_empresa) and (tb_com' +
        'issao_cfop_deduzir.ccd_cfop = tb_natureza_operacao.nop_id)'
      'where '
      '   ('
      '      (tb_comissao_cfop_deduzir.ccd_empresa = :ccd_empresa)'
      '   )'
      'order by tb_comissao_cfop_deduzir.ccd_cfop')
    Left = 662
    Top = 321
    ParamData = <
      item
        Name = 'CCD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CFOPNOP_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      Size = 4
    end
    object fdqryLISTA_CFOPNOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_CFOPNOP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NOP_ID'
      Origin = 'NOP_ID'
    end
  end
  object dsLISTA_CFOP: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CFOP
    Left = 662
    Top = 371
  end
  object dsTB_CFOP: TDataSource
    DataSet = fdqryTB_CFOP
    Left = 662
    Top = 471
  end
  object fdqryTB_CFOP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select '
      '    tb_comissao_cfop_deduzir.ccd_empresa,'
      '    tb_comissao_cfop_deduzir.ccd_cfop'
      'from tb_comissao_cfop_deduzir'
      'where '
      '   ('
      '      (tb_comissao_cfop_deduzir.ccd_empresa = :ccd_empresa)'
      '    and'
      '      (tb_comissao_cfop_deduzir.ccd_cfop = :ccd_cfop)'
      '   )')
    Left = 662
    Top = 421
    ParamData = <
      item
        Name = 'CCD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CCD_CFOP'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CFOPCCD_EMPRESA: TIntegerField
      FieldName = 'CCD_EMPRESA'
      Origin = 'CCD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CFOPCCD_CFOP: TIntegerField
      FieldName = 'CCD_CFOP'
      Origin = 'CCD_CFOP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object fdqryRelComissaoDeduzir: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      
        '    coalesce(tb_pedido_venda.pev_saldo_flex, 0) as pev_saldo_fle' +
        'x,'
      
        '    (coalesce(tb_pedido_venda.pev_valor_total, 0) - coalesce(tb_' +
        'pedido_venda.pev_desp_acessoria,0)) as pev_valor_total,'
      '    tb_pedido_venda.pev_comissao,'
      '    tb_pedido_venda.pev_valor_comissao'
      'from tb_pedido_venda  '
      
        '  left outer join tb_natureza_operacao tb_nat_deduzir on (tb_ped' +
        'ido_venda.pev_empresa = tb_nat_deduzir.nop_empresa) and (tb_pedi' +
        'do_venda.pev_natureza_operacao = tb_nat_deduzir.nop_id)'
      
        '  left outer join tb_cliente on (tb_pedido_venda.pev_empresa = t' +
        'b_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cli' +
        'ente.cli_id)'
      'where '
      '   ('
      '     (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '    and'
      '     (tb_pedido_venda.pev_status = '#39'F'#39')'
      '   and'
      
        '     (tb_pedido_venda.pev_dt_faturamento between :data_inicial a' +
        'nd :data_final)'
      '   and'
      '     (tb_pedido_venda.pev_vendedor = :pev_vendedor)'
      '   )'
      
        'order by tb_pedido_venda.pev_dt_faturamento, tb_pedido_venda.pev' +
        '_id'
      '  '
      '')
    Left = 462
    Top = 471
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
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
      end
      item
        Name = 'PEV_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRelComissaoDeduzirPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRelComissaoDeduzirPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryRelComissaoDeduzirPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryRelComissaoDeduzirCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRelComissaoDeduzirPEV_SALDO_FLEX: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoDeduzirPEV_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoDeduzirPEV_COMISSAO: TBCDField
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoDeduzirPEV_VALOR_COMISSAO: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_SUPERVISOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select '
      '    tb_vendedor.vdr_id,'
      '    tb_vendedor.vdr_fantasia_apelido'
      'from tb_vendedor'
      'where '
      '   ('
      '      (tb_vendedor.vdr_empresa = :vdr_empresa)'
      '    and'
      '      (tb_vendedor.vdr_supervisor = '#39'S'#39')'
      '   )'
      'order by tb_vendedor.vdr_rsocial_nome')
    Left = 848
    Top = 371
    ParamData = <
      item
        Name = 'VDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_SUPERVISORVDR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VDR_ID'
      Origin = 'VDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SUPERVISORVDR_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Supervisor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 60
    end
  end
  object dsLISTA_SUPERVISOR: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SUPERVISOR
    Left = 848
    Top = 421
  end
  object fdqryCOMISSAO_VEND_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select *'
      'from tb_comissao_vend_config'
      'where '
      '   ('
      '      (tb_comissao_vend_config.cvc_empresa = :cvc_empresa)'
      '   )')
    Left = 851
    Top = 472
    ParamData = <
      item
        Name = 'CVC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCOMISSAO_VEND_CONFIGCVC_EMPRESA: TIntegerField
      FieldName = 'CVC_EMPRESA'
      Origin = 'CVC_EMPRESA'
    end
    object fdqryCOMISSAO_VEND_CONFIGCVC_PEDIDO_VENDA: TStringField
      FieldName = 'CVC_PEDIDO_VENDA'
      Origin = 'CVC_PEDIDO_VENDA'
      Size = 1
    end
    object fdqryCOMISSAO_VEND_CONFIGCVC_PRE_VENDA: TStringField
      FieldName = 'CVC_PRE_VENDA'
      Origin = 'CVC_PRE_VENDA'
      Size = 1
    end
    object fdqryCOMISSAO_VEND_CONFIGCVC_CUPOM_FISCAL: TStringField
      FieldName = 'CVC_CUPOM_FISCAL'
      Origin = 'CVC_CUPOM_FISCAL'
      Size = 1
    end
    object fdqryCOMISSAO_VEND_CONFIGCVC_NFC_E: TStringField
      FieldName = 'CVC_NFC_E'
      Origin = 'CVC_NFC_E'
      Size = 1
    end
    object fdqryCOMISSAO_VEND_CONFIGCVC_NF_E: TStringField
      FieldName = 'CVC_NF_E'
      Origin = 'CVC_NF_E'
      Size = 1
    end
  end
  object dsCOMISSAO_VEND_CONFIG: TDataSource
    DataSet = fdqryCOMISSAO_VEND_CONFIG
    Left = 851
    Top = 521
  end
  object fdqryREL_RESUMO_VENDAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select'
      
        '    coalesce(sp_relatorio_resumo_vendas.tabela_descricao, '#39'NAO I' +
        'NFORMADO'#39') as tabela_descricao,'
      '    sp_relatorio_resumo_vendas.tabela_comissao,'
      '    sp_relatorio_resumo_vendas.pev_vendedor,'
      
        '    coalesce(sp_relatorio_resumo_vendas.nome_vendedor, '#39'NAO INFO' +
        'RMADO'#39') as nome_vendedor,'
      '    sum(sp_relatorio_resumo_vendas.valor_total) as valor_total,'
      
        '    sum(sp_relatorio_resumo_vendas.valor_comissao) as valor_comi' +
        'ssao'
      'from sp_relatorio_resumo_vendas(:empresa,'
      '                                :data_inicial,'
      '                                :data_final,'
      '                                :vendedor,'
      '                                :cliente,'
      '                                :tipo)'
      ''
      'group by sp_relatorio_resumo_vendas.tabela_descricao,'
      '         sp_relatorio_resumo_vendas.tabela_comissao,'
      '         sp_relatorio_resumo_vendas.pev_vendedor,'
      '         sp_relatorio_resumo_vendas.nome_vendedor'
      ''
      'order by sp_relatorio_resumo_vendas.nome_vendedor, '
      '         sp_relatorio_resumo_vendas.tabela_descricao ')
    Left = 1027
    Top = 65
    ParamData = <
      item
        Name = 'EMPRESA'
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
      end
      item
        Name = 'VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIPO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 5
        Value = Null
      end>
    object fdqryREL_RESUMO_VENDASTABELA_DESCRICAO: TStringField
      FieldName = 'TABELA_DESCRICAO'
      Origin = 'TABELA_DESCRICAO'
      Size = 100
    end
    object fdqryREL_RESUMO_VENDASTABELA_COMISSAO: TBCDField
      FieldName = 'TABELA_COMISSAO'
      Origin = 'TABELA_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_VENDASPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryREL_RESUMO_VENDASNOME_VENDEDOR: TStringField
      FieldName = 'NOME_VENDEDOR'
      Origin = 'NOME_VENDEDOR'
      Size = 100
    end
    object fdqryREL_RESUMO_VENDASVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_VENDASVALOR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbREL_RESUMO_VENDAS: TfrxDBDataset
    UserName = 'frxDBDatasetResumoVendas'
    CloseDataSource = False
    FieldAliases.Strings = (
      'TABELA_DESCRICAO=TABELA_DESCRICAO'
      'TABELA_COMISSAO=TABELA_COMISSAO'
      'PEV_VENDEDOR=PEV_VENDEDOR'
      'NOME_VENDEDOR=NOME_VENDEDOR'
      'VALOR_TOTAL=VALOR_TOTAL'
      'VALOR_COMISSAO=VALOR_COMISSAO')
    DataSet = fdqryREL_RESUMO_VENDAS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1027
    Top = 115
  end
  object frxREL_RESUMO_VENDAS: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44460.614868611110000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      'end;'
      '         '
      ''
      'begin'
      ''
      'end.')
    Left = 1027
    Top = 167
    Datasets = <
      item
        DataSet = frxdbREL_RESUMO_VENDAS
        DataSetName = 'frxDBDatasetResumoVendas'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end
      item
        Name = 'vDevolucao'
        Value = Null
      end
      item
        Name = 'vComissao'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelatorioResumoVendas: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftBottom]
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 92.598425196850390000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 73.149660000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Width = 525.354670000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Top = 30.236240000000000000
          Width = 525.354670000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 57.252010000000000000
          Width = 253.228510000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date] Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 525.795610000000000000
          Top = 4.338590000000000000
          Width = 226.771800000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 74.929190000000000000
          Width = 514.016080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Tabela de Pre'#231'o')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 74.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 74.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 519.614410000000000000
          Top = 74.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Comiss'#227'o')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.566943780000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_RESUMO_VENDAS
        DataSetName = 'frxDBDatasetResumoVendas'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 24.566943780000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object frxDBDataset1VDR_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 1.692950000000000000
          Top = 3.889763780000010000
          Width = 514.016080000001000000
          Height = 15.118120000000000000
          DataField = 'TABELA_DESCRICAO'
          DataSet = frxdbREL_RESUMO_VENDAS
          DataSetName = 'frxDBDatasetResumoVendas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetResumoVendas."TABELA_DESCRICAO"]')
          ParentFont = False
        end
        object frxDBDataset1VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 3.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_TOTAL'
          DataSet = frxdbREL_RESUMO_VENDAS
          DataSetName = 'frxDBDatasetResumoVendas'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoVendas."VALOR_TOTAL"]')
          ParentFont = False
        end
        object frxDBDataset1VALOR_COMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 3.889763780000010000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_COMISSAO'
          DataSet = frxdbREL_RESUMO_VENDAS
          DataSetName = 'frxDBDatasetResumoVendas'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoVendas."VALOR_COMISSAO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 519.614410000000000000
          Top = 3.779529999999994000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataSet = frxdbREL_RESUMO_VENDAS
          DataSetName = 'frxDBDatasetResumoVendas'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoVendas."TABELA_COMISSAO"]%')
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
        Height = 18.897637800000000000
        Top = 408.189240000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 0.897649999999998700
          Width = 430.866420000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 0.897649999999998700
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 173.858380000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetResumoVendas."PEV_VENDEDOR"'
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 12320699
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 3.779529999999994000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Vendedor:')
          ParentFont = False
        end
        object frxDBDatasetComissaoAnaliticoVDR_FANTASIA_APELIDO: TfrxMemoView
          AllowVectorExport = True
          Left = 93.677180000000000000
          Top = 3.779529999999994000
          Width = 366.614410000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetResumoVendas."PEV_VENDEDOR"] - [frxDBDatasetResumoV' +
              'endas."NOME_VENDEDOR"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 268.346630000000000000
        Width = 755.906000000000000000
        object Memo19: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetResumoVendas."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetResumoVendas."VALOR_COMISSAO">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 499.559370000000000000
          Top = 2.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Vendedor:')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795270710000000000
        Top = 347.716760000000000000
        Width = 755.906000000000000000
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 18.779530000000020000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetResumoVendas."VALOR_COMISSAO">,MasterData1) - ' +
              ' <vComissao>]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 499.559370000000000000
          Top = 18.779530000000020000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object memDevolvido: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 2.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vDevolucao]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 2.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vComissao]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 499.559370000000000000
          Top = 2.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Devolvido:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 18.779530000000020000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetResumoVendas."VALOR_TOTAL">,MasterData1) -  <v' +
              'Devolucao>]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryREL_RESUMO_ANALITICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select'
      '    sp_relatorio_resumo_analitico.pev_vendedor,'
      
        '    coalesce(sp_relatorio_resumo_analitico.nome_vendedor, '#39'NAO I' +
        'NFORMADO'#39') as nome_vendedor,'
      
        '    coalesce(sp_relatorio_resumo_analitico.tabela_descricao, '#39'NA' +
        'O INFORMADO'#39') as tabela_descricao,'
      '    sp_relatorio_resumo_analitico.tabela_comissao,'
      '    sp_relatorio_resumo_analitico.venda_id,'
      '    sp_relatorio_resumo_analitico.cliente_id,'
      '    sp_relatorio_resumo_analitico.cliente_nome,'
      '    sp_relatorio_resumo_analitico.data_venda,'
      
        '    sum(sp_relatorio_resumo_analitico.valor_total) as valor_tota' +
        'l,'
      
        '    sum(sp_relatorio_resumo_analitico.valor_comissao) as valor_c' +
        'omissao,'
      '    sp_relatorio_resumo_analitico.local_venda'
      'from sp_relatorio_resumo_analitico(:empresa,'
      '                                :data_inicial,'
      '                                :data_final,'
      '                                :vendedor,'
      '                                :cliente, '
      '                                :tipo)'
      ''
      'group by sp_relatorio_resumo_analitico.tabela_descricao,'
      '         sp_relatorio_resumo_analitico.tabela_comissao,'
      '         sp_relatorio_resumo_analitico.pev_vendedor,'
      '         sp_relatorio_resumo_analitico.nome_vendedor,'
      '         sp_relatorio_resumo_analitico.venda_id,'
      '         sp_relatorio_resumo_analitico.cliente_id,'
      '         sp_relatorio_resumo_analitico.cliente_nome,'
      '         sp_relatorio_resumo_analitico.data_venda,'
      '         sp_relatorio_resumo_analitico.local_venda'
      ''
      'order by sp_relatorio_resumo_analitico.nome_vendedor,'
      '         sp_relatorio_resumo_analitico.tabela_descricao,'
      '         sp_relatorio_resumo_analitico.data_venda,'
      '         sp_relatorio_resumo_analitico.cliente_nome')
    Left = 1027
    Top = 218
    ParamData = <
      item
        Name = 'EMPRESA'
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
      end
      item
        Name = 'VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIPO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 5
        Value = Null
      end>
    object fdqryREL_RESUMO_ANALITICOPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryREL_RESUMO_ANALITICONOME_VENDEDOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOME_VENDEDOR'
      Origin = 'NOME_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_RESUMO_ANALITICOTABELA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TABELA_DESCRICAO'
      Origin = 'TABELA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_RESUMO_ANALITICOTABELA_COMISSAO: TBCDField
      FieldName = 'TABELA_COMISSAO'
      Origin = 'TABELA_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_ANALITICOVENDA_ID: TIntegerField
      FieldName = 'VENDA_ID'
      Origin = 'VENDA_ID'
    end
    object fdqryREL_RESUMO_ANALITICOCLIENTE_ID: TIntegerField
      FieldName = 'CLIENTE_ID'
      Origin = 'CLIENTE_ID'
    end
    object fdqryREL_RESUMO_ANALITICOCLIENTE_NOME: TStringField
      FieldName = 'CLIENTE_NOME'
      Origin = 'CLIENTE_NOME'
      Size = 255
    end
    object fdqryREL_RESUMO_ANALITICODATA_VENDA: TDateField
      FieldName = 'DATA_VENDA'
      Origin = 'DATA_VENDA'
    end
    object fdqryREL_RESUMO_ANALITICOVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_ANALITICOVALOR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_ANALITICOLOCAL_VENDA: TStringField
      FieldName = 'LOCAL_VENDA'
      Origin = 'LOCAL_VENDA'
      Size = 10
    end
  end
  object frxdbRE_RESUMO_ANALITICO: TfrxDBDataset
    UserName = 'frxDBDatasetResumoAnalitico'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_VENDEDOR=PEV_VENDEDOR'
      'NOME_VENDEDOR=NOME_VENDEDOR'
      'TABELA_DESCRICAO=TABELA_DESCRICAO'
      'TABELA_COMISSAO=TABELA_COMISSAO'
      'VENDA_ID=VENDA_ID'
      'CLIENTE_ID=CLIENTE_ID'
      'CLIENTE_NOME=CLIENTE_NOME'
      'DATA_VENDA=DATA_VENDA'
      'VALOR_TOTAL=VALOR_TOTAL'
      'VALOR_COMISSAO=VALOR_COMISSAO'
      'LOCAL_VENDA=LOCAL_VENDA')
    DataSet = fdqryREL_RESUMO_ANALITICO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1027
    Top = 268
  end
  object frxREL_RESUMO_ANALITICO: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44460.623563784720000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 1027
    Top = 318
    Datasets = <
      item
        DataSet = frxdbRE_RESUMO_ANALITICO
        DataSetName = 'frxDBDatasetResumoAnalitico'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end
      item
        Name = 'vDevolucao'
        Value = ''
      end
      item
        Name = 'New Variable1'
        Value = ''
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelatorioResumoVendasAnalitico: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftBottom]
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 92.598425200000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 73.149660000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Width = 525.354670000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Top = 30.236239999999990000
          Width = 525.354670000000100000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 57.252010000000000000
          Width = 272.126160000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date] Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 525.795610000000000000
          Top = 4.338590000000000000
          Width = 226.771800000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 236.023810000000000000
          Top = 74.929190000000000000
          Width = 359.055350000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 74.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 74.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 74.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Local Venda')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 79.370130000000000000
          Top = 74.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 157.519790000000000000
          Top = 74.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'd. Venda')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.566943780000000000
        Top = 264.567100000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbRE_RESUMO_ANALITICO
        DataSetName = 'frxDBDatasetResumoAnalitico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 24.566943780000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object frxDBDataset1VDR_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 236.023810000000000000
          Top = 3.889763780000010000
          Width = 359.055350000000000000
          Height = 15.118120000000000000
          DataSet = frxdbRE_RESUMO_ANALITICO
          DataSetName = 'frxDBDatasetResumoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetResumoAnalitico."CLIENTE_ID"] - [frxDBDatasetResumo' +
              'Analitico."CLIENTE_NOME"]')
          ParentFont = False
        end
        object frxDBDataset1VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 3.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_TOTAL'
          DataSet = frxdbRE_RESUMO_ANALITICO
          DataSetName = 'frxDBDatasetResumoAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoAnalitico."VALOR_TOTAL"]')
          ParentFont = False
        end
        object frxDBDataset1VALOR_COMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 3.889763780000010000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_COMISSAO'
          DataSet = frxdbRE_RESUMO_ANALITICO
          DataSetName = 'frxDBDatasetResumoAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoAnalitico."VALOR_COMISSAO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 3.889763780000010000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataField = 'LOCAL_VENDA'
          DataSet = frxdbRE_RESUMO_ANALITICO
          DataSetName = 'frxDBDatasetResumoAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoAnalitico."LOCAL_VENDA"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 79.370130000000000000
          Top = 3.889763780000010000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataField = 'DATA_VENDA'
          DataSet = frxdbRE_RESUMO_ANALITICO
          DataSetName = 'frxDBDatasetResumoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoAnalitico."DATA_VENDA"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 157.519790000000000000
          Top = 3.889763780000010000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataField = 'VENDA_ID'
          DataSet = frxdbRE_RESUMO_ANALITICO
          DataSetName = 'frxDBDatasetResumoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoAnalitico."VENDA_ID"]')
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
        Height = 18.897637800000000000
        Top = 495.118430000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 0.897649999999998700
          Width = 430.866420000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 0.897649999999998700
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 173.858380000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetResumoAnalitico."NOME_VENDEDOR"'
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677165354330710000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 12320699
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 3.779529999999994000
          Width = 529.134200000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Nome Vendedor: [frxDBDatasetResumoAnalitico."PEV_VENDEDOR"] - [f' +
              'rxDBDatasetResumoAnalitico."NOME_VENDEDOR"]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 313.700990000000000000
        Width = 755.906000000000000000
        object Memo19: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetResumoAnalitico."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetResumoAnalitico."VALOR_COMISSAO">,MasterData1)' +
              ']')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 484.441250000000000000
          Top = 2.000000000000000000
          Width = 109.606370000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Tabela Pre'#231'o:')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795275590000000000
        Top = 434.645950000000000000
        Width = 755.906000000000000000
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 17.779530000000020000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetResumoAnalitico."VALOR_COMISSAO">,MasterData1)' +
              ' -  <vComissao>]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 499.559370000000100000
          Top = 17.779530000000020000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object memDevolvido: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 1.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vDevolucao]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 1.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vComissao]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 499.559370000000100000
          Top = 1.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Devolvido:')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 17.779530000000020000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetResumoAnalitico."VALOR_TOTAL">,MasterData1) - ' +
              ' <vDevolucao>]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 355.275820000000000000
        Width = 755.906000000000000000
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 1.889763780000010000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetResumoAnalitico."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 1.889763780000010000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetResumoAnalitico."VALOR_COMISSAO">,MasterData1)' +
              ']')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 484.441250000000000000
          Top = 1.889763780000010000
          Width = 109.606370000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Vendedor:')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetResumoAnalitico."TABELA_DESCRICAO"'
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 10944511
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 3.779529999999994000
          Width = 529.134199999999900000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Tabela de Pre'#231'o:  [frxDBDatasetResumoAnalitico."TABELA_DESCRICAO' +
              '"] / Comiss'#227'o: [FormatFloat('#39'##0.00'#39', <frxDBDatasetResumoAnaliti' +
              'co."TABELA_COMISSAO">)]%')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
    end
  end
  object fdqryREL_RESUMO_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select'
      '    sp_relatorio_resumo_itens.pev_vendedor,'
      
        '    coalesce(sp_relatorio_resumo_itens.nome_vendedor, '#39'NAO INFOR' +
        'MADO'#39') as nome_vendedor,'
      
        '    coalesce(sp_relatorio_resumo_itens.tabela_descricao, '#39'NAO IN' +
        'FORMADO'#39') as tabela_descricao,'
      '    sp_relatorio_resumo_itens.tabela_comissao,'
      '    sp_relatorio_resumo_itens.venda_id,'
      '    sp_relatorio_resumo_itens.cliente_id,'
      '    sp_relatorio_resumo_itens.cliente_nome,'
      '    sp_relatorio_resumo_itens.data_venda,'
      '    sp_relatorio_resumo_itens.valor_total,'
      '    sp_relatorio_resumo_itens.valor_comissao,'
      '    sp_relatorio_resumo_itens.valor_desconto,'
      '    sp_relatorio_resumo_itens.valor_acrescimo,'
      '    sp_relatorio_resumo_itens.local_venda,'
      '    sp_relatorio_resumo_itens.produto_seq,'
      '    sp_relatorio_resumo_itens.produto_id,'
      '    sp_relatorio_resumo_itens.produto_descricao,'
      '    sp_relatorio_resumo_itens.produto_unidade,'
      '    sp_relatorio_resumo_itens.produto_qtd,'
      '    sp_relatorio_resumo_itens.produto_unit,'
      '    sp_relatorio_resumo_itens.produto_total'
      'from sp_relatorio_resumo_itens(:empresa,'
      '                                :data_inicial,'
      '                                :data_final,'
      '                                :vendedor,'
      '                                :cliente, '
      '                                :tipo)'
      'order by sp_relatorio_resumo_itens.nome_vendedor,'
      '         sp_relatorio_resumo_itens.tabela_descricao,'
      '         sp_relatorio_resumo_itens.data_venda,'
      '         sp_relatorio_resumo_itens.cliente_nome,'
      '         sp_relatorio_resumo_itens.venda_id,'
      '         sp_relatorio_resumo_itens.data_venda,'
      '         sp_relatorio_resumo_itens.produto_seq')
    Left = 1027
    Top = 371
    ParamData = <
      item
        Name = 'EMPRESA'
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
      end
      item
        Name = 'VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIPO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 5
        Value = Null
      end>
    object fdqryREL_RESUMO_ITENSPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryREL_RESUMO_ITENSNOME_VENDEDOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOME_VENDEDOR'
      Origin = 'NOME_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_RESUMO_ITENSTABELA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TABELA_DESCRICAO'
      Origin = 'TABELA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_RESUMO_ITENSTABELA_COMISSAO: TBCDField
      FieldName = 'TABELA_COMISSAO'
      Origin = 'TABELA_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_ITENSVENDA_ID: TIntegerField
      FieldName = 'VENDA_ID'
      Origin = 'VENDA_ID'
    end
    object fdqryREL_RESUMO_ITENSCLIENTE_ID: TIntegerField
      FieldName = 'CLIENTE_ID'
      Origin = 'CLIENTE_ID'
    end
    object fdqryREL_RESUMO_ITENSCLIENTE_NOME: TStringField
      FieldName = 'CLIENTE_NOME'
      Origin = 'CLIENTE_NOME'
      Size = 255
    end
    object fdqryREL_RESUMO_ITENSDATA_VENDA: TDateField
      FieldName = 'DATA_VENDA'
      Origin = 'DATA_VENDA'
    end
    object fdqryREL_RESUMO_ITENSVALOR_TOTAL: TBCDField
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_ITENSVALOR_COMISSAO: TBCDField
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_ITENSPRODUTO_SEQ: TIntegerField
      FieldName = 'PRODUTO_SEQ'
      Origin = 'PRODUTO_SEQ'
    end
    object fdqryREL_RESUMO_ITENSPRODUTO_ID: TIntegerField
      FieldName = 'PRODUTO_ID'
      Origin = 'PRODUTO_ID'
    end
    object fdqryREL_RESUMO_ITENSPRODUTO_DESCRICAO: TStringField
      FieldName = 'PRODUTO_DESCRICAO'
      Origin = 'PRODUTO_DESCRICAO'
      Size = 244
    end
    object fdqryREL_RESUMO_ITENSPRODUTO_UNIDADE: TStringField
      FieldName = 'PRODUTO_UNIDADE'
      Origin = 'PRODUTO_UNIDADE'
      Size = 10
    end
    object fdqryREL_RESUMO_ITENSPRODUTO_QTD: TBCDField
      FieldName = 'PRODUTO_QTD'
      Origin = 'PRODUTO_QTD'
      Precision = 18
    end
    object fdqryREL_RESUMO_ITENSPRODUTO_UNIT: TBCDField
      FieldName = 'PRODUTO_UNIT'
      Origin = 'PRODUTO_UNIT'
      Precision = 18
    end
    object fdqryREL_RESUMO_ITENSPRODUTO_TOTAL: TBCDField
      FieldName = 'PRODUTO_TOTAL'
      Origin = 'PRODUTO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_ITENSLOCAL_VENDA: TStringField
      FieldName = 'LOCAL_VENDA'
      Origin = 'LOCAL_VENDA'
      Size = 10
    end
    object fdqryREL_RESUMO_ITENSVALOR_DESCONTO: TBCDField
      FieldName = 'VALOR_DESCONTO'
      Origin = 'VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_ITENSVALOR_ACRESCIMO: TBCDField
      FieldName = 'VALOR_ACRESCIMO'
      Origin = 'VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
  end
  object frxdbREL_RESUMO_ITENS: TfrxDBDataset
    UserName = 'frxDBDatasetResumoItens'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_VENDEDOR=PEV_VENDEDOR'
      'NOME_VENDEDOR=NOME_VENDEDOR'
      'TABELA_DESCRICAO=TABELA_DESCRICAO'
      'TABELA_COMISSAO=TABELA_COMISSAO'
      'VENDA_ID=VENDA_ID'
      'CLIENTE_ID=CLIENTE_ID'
      'CLIENTE_NOME=CLIENTE_NOME'
      'DATA_VENDA=DATA_VENDA'
      'VALOR_TOTAL=VALOR_TOTAL'
      'VALOR_COMISSAO=VALOR_COMISSAO'
      'PRODUTO_SEQ=PRODUTO_SEQ'
      'PRODUTO_ID=PRODUTO_ID'
      'PRODUTO_DESCRICAO=PRODUTO_DESCRICAO'
      'PRODUTO_UNIDADE=PRODUTO_UNIDADE'
      'PRODUTO_QTD=PRODUTO_QTD'
      'PRODUTO_UNIT=PRODUTO_UNIT'
      'PRODUTO_TOTAL=PRODUTO_TOTAL'
      'LOCAL_VENDA=LOCAL_VENDA'
      'VALOR_DESCONTO=VALOR_DESCONTO'
      'VALOR_ACRESCIMO=VALOR_ACRESCIMO')
    DataSet = fdqryREL_RESUMO_ITENS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1027
    Top = 421
  end
  object frxREL_RESUMO_ITENS: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44414.402121018500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '//  if Frac(<Line> / 2) = 0.5 then'
      '//   mmoLinha.Color := $00EBEBEB'
      '//  else'
      '//   mmoLinha.Color := clWhite;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 1027
    Top = 472
    Datasets = <
      item
        DataSet = frxdbREL_RESUMO_ITENS
        DataSetName = 'frxDBDatasetResumoItens'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelatorioResumoVendasAnaliticoItens: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftBottom]
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 92.598425200000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 73.149660000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Width = 525.354670000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Top = 30.236240000000000000
          Width = 525.354670000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 57.252010000000000000
          Width = 272.126160000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date] Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 525.795610000000000000
          Top = 4.338590000000000000
          Width = 226.771800000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 236.023810000000000000
          Top = 74.929190000000000000
          Width = 359.055350000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 74.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 74.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Local Venda')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 79.370130000000000000
          Top = 74.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 157.519790000000000000
          Top = 74.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'd. Venda')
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
        Height = 18.897637800000000000
        Top = 570.709030000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 0.897649999999998700
          Width = 430.866420000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 0.897649999999998700
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 173.858380000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetResumoItens."NOME_VENDEDOR">'
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677165354330700000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 12320699
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 3.779529999999994000
          Width = 529.134200000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Nome Vendedor: [frxDBDatasetResumoItens."PEV_VENDEDOR"] - [frxDB' +
              'DatasetResumoItens."NOME_VENDEDOR"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetResumoItens."TABELA_DESCRICAO"'
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 10944511
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 3.779529999999994000
          Width = 529.134200000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Tabela de Pre'#231'o:  [frxDBDatasetResumoItens."TABELA_DESCRICAO"] /' +
              ' Comiss'#227'o: [FormatFloat('#39'##0.00'#39', <frxDBDatasetResumoItens."TABE' +
              'LA_COMISSAO">)]%')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 321.260050000000000000
        Width = 755.906000000000000000
        DataSet = frxdbREL_RESUMO_ITENS
        DataSetName = 'frxDBDatasetResumoItens'
        RowCount = 0
        object frxDBDatasetResumoItensPRODUTO_ID: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000022000
          Width = 75.590541420000000000
          Height = 15.118110240000000000
          DataField = 'PRODUTO_ID'
          DataSet = frxdbREL_RESUMO_ITENS
          DataSetName = 'frxDBDatasetResumoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoItens."PRODUTO_ID"]')
          ParentFont = False
        end
        object frxDBDatasetResumoItensPRODUTO_DESCRICAO: TfrxMemoView
          AllowVectorExport = True
          Left = 78.370130000000000000
          Top = 3.779530000000022000
          Width = 408.189240000000000000
          Height = 15.118110240000000000
          DataField = 'PRODUTO_DESCRICAO'
          DataSet = frxdbREL_RESUMO_ITENS
          DataSetName = 'frxDBDatasetResumoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetResumoItens."PRODUTO_DESCRICAO"]')
          ParentFont = False
        end
        object frxDBDatasetResumoItensPRODUTO_UNIDADE: TfrxMemoView
          AllowVectorExport = True
          Left = 489.543600000000000000
          Top = 3.779530000000022000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataField = 'PRODUTO_UNIDADE'
          DataSet = frxdbREL_RESUMO_ITENS
          DataSetName = 'frxDBDatasetResumoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetResumoItens."PRODUTO_UNIDADE"]')
          ParentFont = False
        end
        object frxDBDatasetResumoItensPRODUTO_QTD: TfrxMemoView
          AllowVectorExport = True
          Left = 526.236550000000000000
          Top = 3.779530000000022000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'PRODUTO_QTD'
          DataSet = frxdbREL_RESUMO_ITENS
          DataSetName = 'frxDBDatasetResumoItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoItens."PRODUTO_QTD"]')
          ParentFont = False
        end
        object frxDBDatasetResumoItensPRODUTO_UNIT: TfrxMemoView
          AllowVectorExport = True
          Left = 600.488560000000000000
          Top = 3.779530000000022000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'PRODUTO_UNIT'
          DataSet = frxdbREL_RESUMO_ITENS
          DataSetName = 'frxDBDatasetResumoItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoItens."PRODUTO_UNIT"]')
          ParentFont = False
        end
        object frxDBDatasetResumoItensPRODUTO_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 677.858690000000000000
          Top = 3.779530000000022000
          Width = 75.590541420000000000
          Height = 15.118110240000000000
          DataField = 'PRODUTO_TOTAL'
          DataSet = frxdbREL_RESUMO_ITENS
          DataSetName = 'frxDBDatasetResumoItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoItens."PRODUTO_TOTAL"]')
          ParentFont = False
        end
      end
      object GroupHeader3: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.015770000000000000
        Top = 264.567100000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetResumoItens."VENDA_ID">'
        object Memo1: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 16768443
          ParentFont = False
        end
        object frxDBDataset1VDR_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 237.023810000000000000
          Top = 3.779530000000022000
          Width = 328.819110000000000000
          Height = 15.118120000000000000
          DataSet = frxdbRE_RESUMO_ANALITICO
          DataSetName = 'frxDBDatasetResumoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetResumoItens."CLIENTE_ID"] - [frxDBDatasetResumoIten' +
              's."CLIENTE_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 3.779530000000022000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataSet = frxdbRE_RESUMO_ANALITICO
          DataSetName = 'frxDBDatasetResumoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoItens."LOCAL_VENDA"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 80.370130000000000000
          Top = 3.779530000000022000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataSet = frxdbRE_RESUMO_ANALITICO
          DataSetName = 'frxDBDatasetResumoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoItens."DATA_VENDA"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 158.519790000000000000
          Top = 3.779530000000022000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataSet = frxdbRE_RESUMO_ANALITICO
          DataSetName = 'frxDBDatasetResumoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoItens."VENDA_ID"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Top = 18.456709999999990000
          Width = 75.590541420000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_RESUMO_ITENS
          DataSetName = 'frxDBDatasetResumoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 78.370130000000000000
          Top = 18.456709999999990000
          Width = 408.189240000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_RESUMO_ITENS
          DataSetName = 'frxDBDatasetResumoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 489.543600000000000000
          Top = 18.456709999999990000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_RESUMO_ITENS
          DataSetName = 'frxDBDatasetResumoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Unid.')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 526.236550000000000000
          Top = 18.456709999999990000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_RESUMO_ITENS
          DataSetName = 'frxDBDatasetResumoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 600.488560000000000000
          Top = 18.456709999999990000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_RESUMO_ITENS
          DataSetName = 'frxDBDatasetResumoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 677.858690000000000000
          Top = 18.456709999999990000
          Width = 75.590541420000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_RESUMO_ITENS
          DataSetName = 'frxDBDatasetResumoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Item')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 366.614410000000000000
        Width = 755.906000000000000000
        object Memo18: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 602.047620000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total: [frxDBDatasetResumoItens."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 446.464750000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Acr'#233's.:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 286.944960000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Desconto:')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 362.874150000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoItens."VALOR_DESCONTO"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 521.614410000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoItens."VALOR_ACRESCIMO"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 677.858680240000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetResumoItens."VALOR_TOTAL"]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 408.189240000000000000
        Width = 755.906000000000000000
        object Memo21: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 602.047620000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total Tab: [frxDBDatasetResumoItens."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 435.685220000000000000
          Top = 2.000000000000000000
          Width = 79.370081180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Com Tab:')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 514.614410000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(((<frxDBDatasetResumoItens."PRODUTO_TOTAL"> * <frxDBDataset' +
              'ResumoItens."TABELA_COMISSAO">) / 100),MasterData2)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 677.858680240000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetResumoItens."PRODUTO_TOTAL">,MasterData2)]')
          ParentFont = False
        end
      end
      object GroupFooter3: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 449.764070000000000000
        Width = 755.906000000000000000
        object Memo33: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 602.047620000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Tot Vend: [frxDBDatasetResumoItens."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 435.685220000000000000
          Top = 2.000000000000000000
          Width = 79.370081180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Com Vend:')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 514.614410000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(((<frxDBDatasetResumoItens."PRODUTO_TOTAL"> * <frxDBDataset' +
              'ResumoItens."TABELA_COMISSAO">) / 100),MasterData2)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 677.858680240000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetResumoItens."PRODUTO_TOTAL">,MasterData2)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 529.134199999999900000
        Width = 755.906000000000000000
        object Memo40: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 598.268090000000000000
          Top = 1.889763779999953000
          Width = 79.370081180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Vendido: [frxDBDatasetResumoItens."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 428.126160000000000000
          Top = 1.889763779999953000
          Width = 86.929141180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Comiss'#227'o:')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 514.614410000000000000
          Top = 1.889763779999953000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(((<frxDBDatasetResumoItens."PRODUTO_TOTAL"> * <frxDBDataset' +
              'ResumoItens."TABELA_COMISSAO">) / 100),MasterData2)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 677.858680240000000000
          Top = 1.889763779999953000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetResumoItens."PRODUTO_TOTAL">,MasterData2)]')
          ParentFont = False
        end
      end
    end
  end
  object frxCOMISSAO_ANALITICO_MR: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44810.500365682870000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 278
    Top = 623
    Datasets = <
      item
        DataSet = frxdbdtstCOMISSAO_ANALITICO
        DataSetName = 'frxDBDatasetComissaoAnalitico'
      end
      item
        DataSet = frxdbrprtCOMISSAO_ANA_MR
        DataSetName = 'frxDBDatasetComissaoAnaliticoMR'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelatorioVendedorComissaoAnaliticoMinasRio: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftBottom]
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149660000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Top = 34.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 151.960730000000000000
          Top = 64.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          AllowVectorExport = True
          Left = 65.031540000000000000
          Top = 64.252053940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 393.512060000000000000
          Top = 4.338590000000000000
          Width = 359.055350000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 87.929190000000000000
          Width = 68.031508270000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Venda')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 135.692950000000000000
          Top = 87.929190000000000000
          Width = 359.055350000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 86.149660000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 86.149660000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 68.692950000000000000
          Top = 87.929190000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Faturado')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637795275590000
        Top = 291.023810000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstCOMISSAO_ANALITICO
        DataSetName = 'frxDBDatasetComissaoAnalitico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637795275590000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDataset1PDV_VENDEDOR: TfrxMemoView
          AllowVectorExport = True
          Top = 1.511811023622047000
          Width = 68.031496060000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnalitico."PDV_ID"]')
          ParentFont = False
        end
        object frxDBDataset1VDR_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 135.692950000000000000
          Top = 1.511811023622047000
          Width = 359.055169370000000000
          Height = 15.118120000000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnalitico."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object frxDBDataset1VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 1.511811023622047000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_TOTAL'
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnalitico."VALOR_TOTAL"]')
          ParentFont = False
        end
        object frxDBDataset1VALOR_COMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 1.511811023622047000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_COMISSAO'
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnalitico."VALOR_COMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetComissaoAnaliticoPDV_DT_FATURAMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 68.692950000000000000
          Top = 1.511811023622047000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataField = 'RIT_DT_ACAO'
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnalitico."RIT_DT_ACAO"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 245.669450000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetComissaoAnalitico."VDR_FANTASIA_APELIDO"'
        object Memo16: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 16769217
          Memo.UTF8W = (
            
              'Nome Vendedor: [frxDBDatasetComissaoAnalitico."VDR_FANTASIA_APEL' +
              'IDO"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 332.598640000000000000
        Width = 755.906000000000000000
        object Memo19: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoAnalitico."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoAnalitico."VALOR_COMISSAO">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 499.559370000000000000
          Top = 2.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Vendedor:')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 415.748300000000000000
        Width = 755.906000000000000000
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 3.779530000000020000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoAnalitico."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 3.779530000000020000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoAnalitico."VALOR_COMISSAO">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 499.653543307087000000
          Top = 3.779530000000020000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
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
        Height = 37.795300000000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 14155735
          HAlign = haCenter
          Memo.UTF8W = (
            'Por Faturamento')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader2: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149660000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Top = 34.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 151.960730000000000000
          Top = 64.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 65.031540000000000000
          Top = 64.252053940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 393.512060000000000000
          Top = 4.338590000000000000
          Width = 359.055350000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Top = 87.929190000000000000
          Width = 68.031508270000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Venda')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 135.692950000000000000
          Top = 87.929190000000000000
          Width = 359.055350000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 86.149660000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 86.149660000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 68.692950000000000000
          Top = 87.929190000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Recebido')
          ParentFont = False
        end
      end
      object Header2: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795300000000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        object Memo35: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 14155735
          HAlign = haCenter
          Memo.UTF8W = (
            'Por Recebimento')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637795275590000
        Top = 291.023810000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbrprtCOMISSAO_ANA_MR
        DataSetName = 'frxDBDatasetComissaoAnaliticoMR'
        RowCount = 0
        object Memo36: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637795275590000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Top = 1.511811023622047000
          Width = 68.031496060000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnaliticoMR."PDV_ID"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 135.692950000000000000
          Top = 1.511811023622047000
          Width = 359.055169370000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnaliticoMR."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 1.511811023622047000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnaliticoMR."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 1.511811023622047000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnaliticoMR."VALOR_COMISSAO"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 68.692950000000000000
          Top = 1.511811023622047000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoAnaliticoMR."RIT_DT_ACAO"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 245.669450000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetComissaoAnaliticoMR."VDR_FANTASIA_APELIDO"'
        object Memo42: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 16769217
          Memo.UTF8W = (
            
              'Nome Vendedor: [frxDBDatasetComissaoAnaliticoMR."VDR_FANTASIA_AP' +
              'ELIDO"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 332.598640000000000000
        Width = 755.906000000000000000
        object Memo44: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoAnaliticoMR."VALOR_TOTAL">,MasterData2' +
              ')]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoAnaliticoMR."VALOR_COMISSAO">,MasterDa' +
              'ta2)]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 499.559370000000000000
          Top = 2.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Vendedor:')
          ParentFont = False
        end
      end
      object ReportSummary2: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 415.748300000000000000
        Width = 755.906000000000000000
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 3.779530000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoAnaliticoMR."VALOR_TOTAL">,MasterData2' +
              ')]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 3.779530000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoAnaliticoMR."VALOR_COMISSAO">,MasterDa' +
              'ta2)]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 499.653543307087000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
      end
    end
  end
  object frxCOMISSAO_SINTETICO_MR: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44810.499893726850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 96
    Top = 623
    Datasets = <
      item
        DataSet = frxdbdtstCOMISSAO_SINTETICO
        DataSetName = 'frxDBDatasetComissaoSintetico'
      end
      item
        DataSet = frxdbdtstCOMISSAO_SINT_MR
        DataSetName = 'frxDBDatasetComissaoSinteticoMR'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelatorioVendedorComissaoSinteticoMinasRio: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149660000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Top = 34.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 151.960730000000000000
          Top = 64.252010000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Date: TfrxMemoView
          AllowVectorExport = True
          Left = 65.031540000000000000
          Top = 64.252010000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Time: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 393.512060000000000000
          Top = 4.338590000000000000
          Width = 359.055350000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 84.929190000000000000
          Width = 52.913388270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Top = 84.929190000000000000
          Width = 309.921460000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Vendedor')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 501.913730000000000000
          Top = 83.149660000000000000
          Width = 60.472440940000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '(%)')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 566.386210000000000000
          Top = 83.149660000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 660.858690000000000000
          Top = 83.149660000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 268.346630000000000000
          Top = 64.252010000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina: [Page#]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.566943780000000000
        Top = 245.669450000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstCOMISSAO_SINTETICO
        DataSetName = 'frxDBDatasetComissaoSintetico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 24.566943780000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDataset1PDV_VENDEDOR: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 3.889763780000010000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetComissao'
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSintetico."VDR_ID"]')
        end
        object frxDBDataset1VDR_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Top = 3.889763780000010000
          Width = 421.205010000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetComissao'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSintetico."VDR_FANTASIA_APELIDO"]')
        end
        object frxDBDataset1VDR_COMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 501.913730000000000000
          Top = 3.889763780000010000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetComissao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSintetico."VDR_COMISSAO"]')
        end
        object frxDBDataset1VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 566.386210000000000000
          Top = 3.889763780000010000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetComissao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSintetico."VALOR_TOTAL"]')
        end
        object frxDBDataset1VALOR_COMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 660.858690000000000000
          Top = 3.889763780000010000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetComissao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSintetico."VALOR_COMISSAO"]')
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.015770000000000000
        Top = 294.803340000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 562.606680000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoSintetico."VALOR_TOTAL">,MasterData1)]')
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 660.858690000000000000
          Top = 3.779530000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoSintetico."VALOR_COMISSAO">,MasterData' +
              '1)]')
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795300000000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 14155735
          HAlign = haCenter
          Memo.UTF8W = (
            'Por Faturamento')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
    object RelatorioVendedorComissaoSinteticoMinasRioRec: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object Header2: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795300000000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 14155735
          HAlign = haCenter
          Memo.UTF8W = (
            'Por Recebimento')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.566943780000000000
        Top = 245.669450000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstCOMISSAO_SINT_MR
        DataSetName = 'frxDBDatasetComissaoSinteticoMR'
        RowCount = 0
        object Memo7: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 24.566943780000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 3.889763780000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
          DataField = 'VDR_ID'
          DataSet = frxdbdtstCOMISSAO_SINT_MR
          DataSetName = 'frxDBDatasetComissaoSinteticoMR'
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSinteticoMR."VDR_ID"]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Top = 3.889763780000000000
          Width = 421.205010000000000000
          Height = 18.897650000000000000
          DataField = 'VDR_FANTASIA_APELIDO'
          DataSet = frxdbdtstCOMISSAO_SINT_MR
          DataSetName = 'frxDBDatasetComissaoSinteticoMR'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSinteticoMR."VDR_FANTASIA_APELIDO"]')
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 501.913730000000000000
          Top = 3.889763780000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataField = 'VDR_COMISSAO'
          DataSet = frxdbdtstCOMISSAO_SINT_MR
          DataSetName = 'frxDBDatasetComissaoSinteticoMR'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSinteticoMR."VDR_COMISSAO"]')
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 566.386210000000000000
          Top = 3.889763780000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'VALOR_TOTAL'
          DataSet = frxdbdtstCOMISSAO_SINT_MR
          DataSetName = 'frxDBDatasetComissaoSinteticoMR'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSinteticoMR."VALOR_TOTAL"]')
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 660.858690000000000000
          Top = 3.889763780000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          DataField = 'VALOR_COMISSAO'
          DataSet = frxdbdtstCOMISSAO_SINT_MR
          DataSetName = 'frxDBDatasetComissaoSinteticoMR'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoSinteticoMR."VALOR_COMISSAO"]')
        end
      end
      object Footer2: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.015770000000000000
        Top = 294.803340000000000000
        Width = 755.906000000000000000
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 562.606680000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoSinteticoMR."VALOR_TOTAL">,MasterData2' +
              ')]')
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 660.858690000000000000
          Top = 3.779530000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoSinteticoMR."VALOR_COMISSAO">,MasterDa' +
              'ta2)]')
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 2.779530000000000000
          Top = 0.779530000000000000
          Width = 381.732530000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              'Somente os boletos recebidos no peri'#243'do selecionado com emiss'#227'o ' +
              'menor que 01/08/2022.')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader2: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149660000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Top = 34.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 151.960730000000000000
          Top = 64.252010000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 65.031540000000000000
          Top = 64.252010000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 393.512060000000000000
          Top = 4.338590000000000000
          Width = 359.055350000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Top = 84.929190000000000000
          Width = 52.913388270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Top = 84.929190000000000000
          Width = 309.921460000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Vendedor')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 501.913730000000000000
          Top = 83.149660000000000000
          Width = 60.472440940000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '(%)')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 566.386210000000000000
          Top = 83.149660000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 660.858690000000000000
          Top = 83.149660000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 268.346630000000000000
          Top = 64.252010000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina: [Page#]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryREL_COMISSAO_SINT_MR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select'
      '  tb_vendedor.vdr_id,'
      '  tb_vendedor.vdr_fantasia_apelido,'
      '  tb_vendedor.vdr_comissao,'
      '  (select'
      
        '      coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_to' +
        'tal'
      '    from tb_recebimento_item'
      
        '      left outer join tb_recebimento on (tb_recebimento_item.rit' +
        '_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.r' +
        'it_empresa = tb_recebimento.rec_empresa) '
      
        '      left outer join tb_pdv on (tb_recebimento.rec_empresa = tb' +
        '_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv' +
        '_id) and (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '    where'
      '      ('
      '        (tb_recebimento_item.rit_empresa = :empresa)'
      '        and'
      
        '        (cast(tb_recebimento_item.rit_dt_lancamento as date) bet' +
        'ween :data_inicial and :data_final)'
      '        and'
      '         (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '        and'
      '          (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)'
      '        and '
      
        '        ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_it' +
        'em.rit_acao = '#39'RC'#39'))'
      '        and'
      
        '         ((tb_recebimento_item.rit_especie_moeda <> '#39'CR'#39') and (t' +
        'b_recebimento_item.rit_especie_moeda <> '#39'RS'#39'))'
      '      )'
      '    ) as valor_total,'
      
        '    cast(((select coalesce(sum(tb_recebimento_item.rit_valor), 0' +
        ') from tb_recebimento_item'
      
        '      left outer join tb_recebimento on (tb_recebimento_item.rit' +
        '_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.r' +
        'it_empresa = tb_recebimento.rec_empresa) '
      
        '      left outer join tb_pdv on (tb_recebimento.rec_empresa = tb' +
        '_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv' +
        '_id) and (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '    where'
      '      ('
      '        (tb_recebimento_item.rit_empresa = :empresa)'
      '        and'
      
        '        (cast(tb_recebimento_item.rit_dt_lancamento as date) bet' +
        'ween :data_inicial and :data_final)'
      '        and'
      '         (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '        and'
      '          (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)'
      '        and '
      
        '        ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_it' +
        'em.rit_acao = '#39'RC'#39'))'
      '        and'
      
        '         ((tb_recebimento_item.rit_especie_moeda <> '#39'CR'#39') and (t' +
        'b_recebimento_item.rit_especie_moeda <> '#39'RS'#39'))'
      '      )'
      '    )'
      
        '    ) * tb_vendedor.vdr_comissao / 100 as numeric(15, 2)) as VAL' +
        'OR_COMISSAO'
      '   from tb_vendedor'
      ' '
      '   where'
      '     (tb_vendedor.vdr_empresa = :empresa)'
      '     and'
      '     (tb_vendedor.vdr_comissao > 0)'
      '     and'
      '     ((select'
      
        '       coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_t' +
        'otal'
      '     from tb_recebimento_item'
      
        '       left outer join tb_recebimento on (tb_recebimento_item.ri' +
        't_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.' +
        'rit_empresa = tb_recebimento.rec_empresa)'
      
        '       left outer join tb_pdv on (tb_recebimento.rec_empresa = t' +
        'b_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pd' +
        'v_id) and (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '     where'
      '       ('
      '         (tb_recebimento_item.rit_empresa = :empresa)'
      '         and'
      
        '         (cast(tb_recebimento_item.rit_dt_lancamento as date) be' +
        'tween :data_inicial and :data_final)'
      '         and'
      '          (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '         and'
      '           (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)'
      '         and'
      
        '         ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_i' +
        'tem.rit_acao = '#39'RC'#39'))'
      '         and'
      
        '         ((tb_recebimento_item.rit_especie_moeda <> '#39'CR'#39') and (t' +
        'b_recebimento_item.rit_especie_moeda <> '#39'RS'#39'))'
      '       )'
      '     ) > 0)'
      
        '  Order by  VALOR_COMISSAO desc, tb_vendedor.vdr_fantasia_apelid' +
        'o')
    Left = 96
    Top = 521
    ParamData = <
      item
        Name = 'EMPRESA'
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
    object fdqryREL_COMISSAO_SINT_MRVDR_ID: TIntegerField
      FieldName = 'VDR_ID'
      Origin = 'VDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_COMISSAO_SINT_MRVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryREL_COMISSAO_SINT_MRVDR_COMISSAO: TBCDField
      FieldName = 'VDR_COMISSAO'
      Origin = 'VDR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_COMISSAO_SINT_MRVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_COMISSAO_SINT_MRVALOR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstCOMISSAO_SINT_MR: TfrxDBDataset
    UserName = 'frxDBDatasetComissaoSinteticoMR'
    CloseDataSource = False
    FieldAliases.Strings = (
      'VDR_ID=VDR_ID'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'VDR_COMISSAO=VDR_COMISSAO'
      'VALOR_TOTAL=VALOR_TOTAL'
      'VALOR_COMISSAO=VALOR_COMISSAO')
    DataSet = fdqryREL_COMISSAO_SINT_MR
    BCDToCurrency = False
    DataSetOptions = []
    Left = 96
    Top = 571
  end
  object fdqryREL_COMISSAO_ANA_MR: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '  tb_recebimento_item.rit_dt_acao,'
      '  tb_pdv.pdv_id,'
      
        '  case when coalesce(tb_cliente.cli_fantasia_apelido, '#39#39') = '#39#39' t' +
        'hen tb_cliente.cli_rsocial_nome'
      
        '                                                               e' +
        'lse tb_cliente.cli_fantasia_apelido'
      '  end as cli_rsocial_nome,'
      '  tb_pdv.pdv_vendedor,'
      '  tb_vendedor.vdr_fantasia_apelido,'
      '  sum(tb_recebimento_item.rit_valor) as valor_total,'
      
        '  sum(tb_recebimento_item.rit_valor * (tb_vendedor.vdr_comissao ' +
        '/ 100)) as valor_comissao'
      'from tb_recebimento_item'
      
        '  left outer join tb_recebimento on (tb_recebimento_item.rit_rec' +
        'ebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_e' +
        'mpresa = tb_recebimento.rec_empresa) '
      
        '  left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv' +
        '.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id)' +
        ' and (tb_recebimento.rec_origem = '#39'PDV'#39')'
      
        '  left outer join tb_vendedor on (tb_pdv.pdv_empresa = tb_vended' +
        'or.vdr_empresa) and (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)'
      
        '  left outer join tb_cliente on (tb_recebimento.rec_empresa = tb' +
        '_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clien' +
        'te.cli_id)'
      'where'
      '  ('
      '    (tb_recebimento_item.rit_empresa = :rit_empresa)'
      '    and'
      
        '    (cast(tb_recebimento_item.rit_dt_lancamento as date) between' +
        ' :data_inicial and :data_final)'
      '    and'
      '     (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '    and '
      
        '    ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_item.r' +
        'it_acao = '#39'RC'#39'))'
      '    and'
      
        '    ((tb_recebimento_item.rit_especie_moeda <> '#39'CR'#39') and (tb_rec' +
        'ebimento_item.rit_especie_moeda <> '#39'RS'#39'))'
      '    and'
      '    (tb_pdv.pdv_vendedor > 0)'
      '  )'
      '  group by'
      '  tb_recebimento_item.rit_dt_acao,'
      '  tb_pdv.pdv_id,'
      '  cli_rsocial_nome,'
      '  tb_pdv.pdv_vendedor,'
      '  tb_vendedor.vdr_fantasia_apelido'
      
        '  Order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item' +
        '.rit_dt_acao, tb_pdv.pdv_id')
    Left = 278
    Top = 521
    ParamData = <
      item
        Name = 'RIT_EMPRESA'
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
    object fdqryREL_COMISSAO_ANA_MRRIT_DT_ACAO: TDateField
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryREL_COMISSAO_ANA_MRPDV_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PDV_ID'
      Origin = 'PDV_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_COMISSAO_ANA_MRCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_COMISSAO_ANA_MRPDV_VENDEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PDV_VENDEDOR'
      Origin = 'PDV_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_COMISSAO_ANA_MRVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_COMISSAO_ANA_MRVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_COMISSAO_ANA_MRVALOR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object frxdbrprtCOMISSAO_ANA_MR: TfrxDBDataset
    UserName = 'frxDBDatasetComissaoAnaliticoMR'
    CloseDataSource = False
    FieldAliases.Strings = (
      'RIT_DT_ACAO=RIT_DT_ACAO'
      'PDV_ID=PDV_ID'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'PDV_VENDEDOR=PDV_VENDEDOR'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'VALOR_TOTAL=VALOR_TOTAL'
      'VALOR_COMISSAO=VALOR_COMISSAO')
    DataSet = fdqryREL_COMISSAO_ANA_MR
    BCDToCurrency = False
    DataSetOptions = []
    Left = 278
    Top = 571
  end
  object fdqryREL_COMISSAO_DET_MR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      'select'
      '  tb_recebimento_item.rit_dt_acao,'
      '  tb_recebimento.rec_id,'
      '  tb_recebimento.rec_documento,'
      '  tb_cliente.cli_rsocial_nome,'
      '  tb_pdv.pdv_vendedor,'
      '  tb_vendedor.vdr_fantasia_apelido,'
      '  Sum(tb_recebimento_item.rit_valor) as valor_total,'
      
        '  Sum(tb_recebimento_item.rit_valor * (tb_vendedor.vdr_comissao ' +
        '/ 100)) as valor_comissao,'
      
        '  case tb_recebimento_item.rit_especie_moeda when '#39'DN'#39' then '#39'DIN' +
        'HEIRO'#39
      
        '                                             when '#39'CH'#39' then '#39'CHE' +
        'QUE'#39
      
        '                                             when '#39'CC'#39' then '#39'CAR' +
        'TAO'#39
      
        '                                             when '#39'BL'#39' then '#39'BOL' +
        'ETO'#39
      '  end as tipo_pagamento'
      'from tb_recebimento_item'
      
        '  left outer join tb_recebimento on (tb_recebimento_item.rit_rec' +
        'ebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_e' +
        'mpresa = tb_recebimento.rec_empresa) '
      
        '  left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv' +
        '.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id)' +
        ' and (tb_recebimento.rec_origem = '#39'PDV'#39')'
      
        '  left outer join tb_vendedor on (tb_pdv.pdv_empresa = tb_vended' +
        'or.vdr_empresa) and (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)'
      
        '  left outer join tb_cliente on (tb_recebimento.rec_empresa = tb' +
        '_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clien' +
        'te.cli_id)'
      'where'
      '  ('
      '    (tb_recebimento_item.rit_empresa = :rit_empresa)'
      '    and'
      
        '    (cast(tb_recebimento_item.rit_dt_lancamento as date) between' +
        ' :data_inicial and :data_final)'
      '    and'
      '     (tb_recebimento.rec_origem = '#39'PDV'#39')'
      '    and '
      
        '    ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_item.r' +
        'it_acao = '#39'RC'#39'))'
      '    and'
      
        '    ((tb_recebimento_item.rit_especie_moeda <> '#39'CR'#39') and (tb_rec' +
        'ebimento_item.rit_especie_moeda <> '#39'RS'#39'))'
      '    and'
      '    (tb_pdv.pdv_vendedor > 0)'
      '  )'
      '  group by'
      '  tb_recebimento_item.rit_dt_acao,'
      '  tb_recebimento.rec_id,'
      '  tb_recebimento.rec_documento,'
      '  tb_cliente.cli_rsocial_nome,'
      '  tb_pdv.pdv_vendedor,'
      '  tb_vendedor.vdr_fantasia_apelido,'
      '  tb_recebimento_item.rit_especie_moeda'
      
        '  Order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item' +
        '.rit_dt_acao, tb_recebimento.rec_id')
    Left = 462
    Top = 521
    ParamData = <
      item
        Name = 'RIT_EMPRESA'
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
    object fdqryREL_COMISSAO_DET_MRRIT_DT_ACAO: TDateField
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryREL_COMISSAO_DET_MRREC_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_COMISSAO_DET_MRREC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_COMISSAO_DET_MRCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_COMISSAO_DET_MRPDV_VENDEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PDV_VENDEDOR'
      Origin = 'PDV_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_COMISSAO_DET_MRVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_COMISSAO_DET_MRVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_COMISSAO_DET_MRVALOR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_COMISSAO_DET_MRTIPO_PAGAMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TIPO_PAGAMENTO'
      Origin = 'TIPO_PAGAMENTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
  end
  object frxdbdtstCOMISSAO_DET_MR: TfrxDBDataset
    UserName = 'frxDBDatasetComissaoDetalhadoMR'
    CloseDataSource = False
    FieldAliases.Strings = (
      'RIT_DT_ACAO=RIT_DT_ACAO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'PDV_VENDEDOR=PDV_VENDEDOR'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'VALOR_TOTAL=VALOR_TOTAL'
      'VALOR_COMISSAO=VALOR_COMISSAO'
      'TIPO_PAGAMENTO=TIPO_PAGAMENTO'
      'REC_ID=REC_ID'
      'REC_DOCUMENTO=REC_DOCUMENTO')
    DataSet = fdqryREL_COMISSAO_DET_MR
    BCDToCurrency = False
    DataSetOptions = []
    Left = 462
    Top = 571
  end
  object frxrprtCOMISSAO_DET_MR: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44806.725371793980000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 462
    Top = 623
    Datasets = <
      item
        DataSet = frxdbdtstCOMISSAO_DETALHADO
        DataSetName = 'frxDBDatasetComissaoDetalhado'
      end
      item
        DataSet = frxdbdtstCOMISSAO_DET_MR
        DataSetName = 'frxDBDatasetComissaoDetalhadoMR'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelatorioVendedorComissaoDetalhadoMinasRio: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftBottom]
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149660000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Top = 34.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 64.252010000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 151.960730000000000000
          Top = 64.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 393.512060000000000000
          Top = 4.338590000000000000
          Width = 359.055350000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 84.929190000000000000
          Width = 68.031508270000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Documento')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 135.692950000000000000
          Top = 84.929190000000000000
          Width = 359.055350000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 84.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 84.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 68.692950000000000000
          Top = 84.929190000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Faturado')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 496.897960000000000000
          Top = 84.929190000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_DET_MR
          DataSetName = 'frxDBDatasetComissaoDetalhadoMR'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Forma Pgto')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 291.023810000000000000
          Top = 64.252010000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637795275590000
        Top = 287.244280000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstCOMISSAO_DET_MR
        DataSetName = 'frxDBDatasetComissaoDetalhadoMR'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637795275590000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDataset1PDV_VENDEDOR: TfrxMemoView
          AllowVectorExport = True
          Top = 1.511811023622047000
          Width = 68.031496060000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDataset1VDR_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 135.692950000000000000
          Top = 1.511811023622047000
          Width = 356.055169370000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object frxDBDataset1VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 1.511811023622047000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."VALOR_TOTAL"]')
          ParentFont = False
        end
        object frxDBDataset1VALOR_COMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 1.511811023622047000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."VALOR_COMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetComissaoAnaliticoPDV_DT_FATURAMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 68.692950000000000000
          Top = 1.511811023622047000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."RIT_DT_ACAO"]')
          ParentFont = False
        end
        object frxDBDatasetComissaoAnaliticoTIPO_PAGAMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 496.897960000000000000
          Top = 1.511811023622047000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_DET_MR
          DataSetName = 'frxDBDatasetComissaoDetalhadoMR'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhado."TIPO_PAGAMENTO"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 241.889920000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetComissaoDetalhado."VDR_FANTASIA_APELIDO"'
        object Memo16: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 16769217
          Memo.UTF8W = (
            
              'Nome Vendedor: [frxDBDatasetComissaoDetalhado."VDR_FANTASIA_APEL' +
              'IDO"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 328.819110000000000000
        Width = 755.906000000000000000
        object Memo19: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoDetalhado."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoDetalhado."VALOR_COMISSAO">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 499.559370000000000000
          Top = 2.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Vendedor:')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 408.189240000000000000
        Width = 755.906000000000000000
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 3.779530000000020000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoDetalhado."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 3.779530000000020000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoDetalhado."VALOR_COMISSAO">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 499.653543307087000000
          Top = 3.779530000000020000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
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
        Height = 37.795300000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        object Memo50: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 14155735
          HAlign = haCenter
          Memo.UTF8W = (
            'Por Faturamento')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader2: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149660000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Top = 34.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Top = 64.252010000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 151.960730000000000000
          Top = 64.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 393.512060000000000000
          Top = 4.338590000000000000
          Width = 359.055350000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Top = 84.929190000000000000
          Width = 68.031508270000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Documento')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 135.692950000000000000
          Top = 84.929190000000000000
          Width = 359.055350000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 84.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 84.929190000000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 68.692950000000000000
          Top = 84.929190000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Faturado')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 496.897960000000000000
          Top = 84.929190000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_DET_MR
          DataSetName = 'frxDBDatasetComissaoDetalhadoMR'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Forma Pgto')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 291.023810000000000000
          Top = 64.252010000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 287.244280000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstCOMISSAO_DET_MR
        DataSetName = 'frxDBDatasetComissaoDetalhadoMR'
        RowCount = 0
        object Memo4: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Top = 1.511811020000000000
          Width = 68.031496060000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhadoMR."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 135.692950000000000000
          Top = 1.511811020000000000
          Width = 356.055169370000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhadoMR."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 598.386210000000000000
          Top = 1.511811020000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhadoMR."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 676.858690000000000000
          Top = 1.511811020000000000
          Width = 75.590541420000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhadoMR."VALOR_COMISSAO"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 68.692950000000000000
          Top = 1.511811020000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_ANALITICO
          DataSetName = 'frxDBDatasetComissaoAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhadoMR."RIT_DT_ACAO"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 496.897960000000000000
          Top = 1.511811020000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCOMISSAO_DET_MR
          DataSetName = 'frxDBDatasetComissaoDetalhadoMR'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoDetalhadoMR."TIPO_PAGAMENTO"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 241.889920000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetComissaoDetalhadoMR."VDR_FANTASIA_APELIDO"'
        object Memo41: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 16769217
          Memo.UTF8W = (
            
              'Nome Vendedor: [frxDBDatasetComissaoDetalhadoMR."VDR_FANTASIA_AP' +
              'ELIDO"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 328.819110000000000000
        Width = 755.906000000000000000
        object Memo43: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoDetalhadoMR."VALOR_TOTAL">,MasterData1' +
              ')]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoDetalhadoMR."VALOR_COMISSAO">,MasterDa' +
              'ta1)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 499.559370000000000000
          Top = 2.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Vendedor:')
          ParentFont = False
        end
      end
      object ReportSummary2: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 408.189240000000000000
        Width = 755.906000000000000000
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 3.779530000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoDetalhadoMR."VALOR_TOTAL">,MasterData1' +
              ')]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 675.638161420000000000
          Top = 3.779530000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoDetalhadoMR."VALOR_COMISSAO">,MasterDa' +
              'ta1)]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 499.653543307087000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
      end
      object Header2: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795300000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        object Memo51: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 14155735
          HAlign = haCenter
          Memo.UTF8W = (
            'Por Recebimento')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryCOMISSAO_PARMASOFT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVendedor
    SQL.Strings = (
      
        '    select                                                      ' +
        '                                                                ' +
        '          '
      
        '         tb_recebimento.rec_id,                                 ' +
        '                                                                ' +
        '          '
      
        '         tb_cliente.cli_id,                                     ' +
        '                                                                ' +
        '          '
      
        '         tb_cliente.cli_rsocial_nome,                           ' +
        '                                                                ' +
        '          '
      
        '         tb_cliente.cli_vendedor,                               ' +
        '                                                                ' +
        '          '
      
        '         tb_vendedor.vdr_fantasia_apelido,                      ' +
        '                                                                ' +
        '          '
      
        '         tb_recebimento_item.rit_dt_acao,                       ' +
        '                                                                ' +
        '          '
      
        '         sum(tb_recebimento_item.rit_valor) as rit_valor,       ' +
        '                                                                ' +
        '                            '
      
        '         sum(tb_recebimento_item.rit_valor * cast(tb_cliente.cli' +
        '_comissao_preposto as numeric(15,2)) / 100) as valor_comissao   ' +
        '          '
      
        '     from tb_recebimento_item                                   ' +
        '                                                                ' +
        '          '
      
        '        left outer join tb_recebimento on (tb_recebimento.rec_id' +
        ' = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_' +
        'empresa = tb_recebimento_item.rit_empresa) '
      
        '        left outer join tb_cliente on (tb_recebimento.rec_empres' +
        'a = tb_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb' +
        '_cliente.cli_id)                           '
      
        '        left outer join tb_vendedor on (tb_cliente.cli_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vend' +
        'edor.vdr_id)                               '
      
        '     where                                                      ' +
        '                                                                ' +
        '                                        '
      
        '    (                                                           ' +
        '                                                                ' +
        '                                        '
      '       (tb_recebimento_item.rit_empresa = :rec_empresa)'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                        '
      
        '       (tb_recebimento_item.rit_dt_acao between :DataInicial and' +
        ' :DataFinal)'
      
        '    and                                                         ' +
        '                                                                ' +
        '                                        '
      
        '       (tb_recebimento_item.rit_acao = '#39'RC'#39')                    ' +
        '                                                                ' +
        '                                      '
      
        '    and                                                         ' +
        '                                                                ' +
        '                                        '
      
        '       (tb_recebimento_item.rit_especie_moeda <> '#39'RS'#39')          ' +
        '                                                                ' +
        '                                      '
      
        '    and                                                         ' +
        '                                                                ' +
        '                                        '
      
        '       (tb_cliente.cli_comissao_preposto > 0)                   ' +
        '                                                                ' +
        '                                        '
      
        '    and                                                         ' +
        '                                                                ' +
        '                                     '
      
        '       (tb_recebimento.rec_vendedor = :rec_vendedor)            ' +
        '                                                                ' +
        '                                     '
      
        '    )                                                           ' +
        '                                                                ' +
        '                                       '
      
        ' group by tb_cliente.cli_vendedor,                              ' +
        '                                                                ' +
        '           '
      
        '          tb_vendedor.vdr_fantasia_apelido,                     ' +
        '                                                                ' +
        '           '
      
        '          tb_cliente.cli_id,                                    ' +
        '                                                                ' +
        '           '
      
        '          tb_cliente.cli_rsocial_nome,                          ' +
        '                                                                ' +
        '           '
      
        '          tb_recebimento_item.rit_dt_acao,                      ' +
        '                                                                ' +
        '           '
      
        '          tb_recebimento.rec_id                                 ' +
        '                                                                ' +
        '           '
      
        '  order by tb_vendedor.vdr_fantasia_apelido                     ' +
        '                                                                ' +
        '                                       ')
    Left = 662
    Top = 521
    ParamData = <
      item
        Name = 'REC_EMPRESA'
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
      end
      item
        Name = 'REC_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCOMISSAO_PARMASOFTREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
    end
    object fdqryCOMISSAO_PARMASOFTCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
    end
    object fdqryCOMISSAO_PARMASOFTCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryCOMISSAO_PARMASOFTCLI_VENDEDOR: TIntegerField
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
    end
    object fdqryCOMISSAO_PARMASOFTVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryCOMISSAO_PARMASOFTRIT_DT_ACAO: TDateField
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryCOMISSAO_PARMASOFTRIT_VALOR: TBCDField
      FieldName = 'RIT_VALOR'
      Origin = 'RIT_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryCOMISSAO_PARMASOFTVALOR_COMISSAO: TBCDField
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      Precision = 18
    end
  end
  object frxdbCOMISSAO_PARMASOFT: TfrxDBDataset
    UserName = 'frxDBDatasetComissaoParmasoft'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'CLI_ID=CLI_ID'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_VENDEDOR=CLI_VENDEDOR'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'RIT_DT_ACAO=RIT_DT_ACAO'
      'RIT_VALOR=RIT_VALOR'
      'VALOR_COMISSAO=VALOR_COMISSAO')
    DataSet = fdqryCOMISSAO_PARMASOFT
    BCDToCurrency = False
    DataSetOptions = []
    Left = 662
    Top = 571
  end
  object frxCOMISSAO_PARMASOFT: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44950.647644467600000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'begin'
      ''
      'end.')
    Left = 662
    Top = 623
    Datasets = <
      item
        DataSet = frxdbCOMISSAO_PARMASOFT
        DataSetName = 'frxDBDatasetComissaoParmasoft'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vTipo'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelComissaoParmasoft: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      PrintIfEmpty = False
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 366.614410000000000000
        Width = 755.906000000000000000
        object Memo28: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779999950000
          Width = 446.179344760000000000
          Height = 17.007874015748000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.889763779999950000
          Width = 75.590600000000000000
          Height = 17.007874015748000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 60.472431180000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000000000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Comiss'#227'o por Recebimento Parmasoft')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Top = 28.724409450000000000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 393.512060000000000000
          Top = 1.889763780000000000
          Width = 359.055350000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Sintetico: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677165350000000000
        Top = 238.110390000000000000
        Width = 755.906000000000000000
        DataSet = frxdbCOMISSAO_PARMASOFT
        DataSetName = 'frxDBDatasetComissaoParmasoft'
        PrintIfDetailEmpty = True
        RowCount = 0
        object mmoLinhaRec: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 206.763713620000000000
          Top = 2.889778430000000000
          Width = 396.850418110000000000
          Height = 17.007874020000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxdbCOMISSAO_PARMASOFT
          DataSetName = 'frxDBDatasetComissaoParmasoft'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 2.889778430000000000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataField = 'VALOR_COMISSAO'
          DataSet = frxdbCOMISSAO_PARMASOFT
          DataSetName = 'frxDBDatasetComissaoParmasoft'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."VALOR_COMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 606.761904760000000000
          Top = 2.889778430000000000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataField = 'RIT_VALOR'
          DataSet = frxdbCOMISSAO_PARMASOFT
          DataSetName = 'frxDBDatasetComissaoParmasoft'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."RIT_VALOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 0.761904760000000000
          Top = 2.889775980000000000
          Width = 79.370130000000000000
          Height = 17.007874020000000000
          DataField = 'REC_ID'
          DataSet = frxdbCOMISSAO_PARMASOFT
          DataSetName = 'frxDBDatasetComissaoParmasoft'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."REC_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 144.196970000000000000
          Top = 3.099566669999970000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DataField = 'CLI_ID'
          DataSet = frxdbCOMISSAO_PARMASOFT
          DataSetName = 'frxDBDatasetComissaoParmasoft'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."CLI_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 81.857142860000000000
          Top = 2.889775980000000000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DataField = 'RIT_DT_ACAO'
          DataSet = frxdbCOMISSAO_PARMASOFT
          DataSetName = 'frxDBDatasetComissaoParmasoft'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."RIT_DT_ACAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Cabeçalho: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 76.724409448818910000
        Top = 139.842610000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetComissaoParmasoft."VDR_FANTASIA_APELIDO"'
        StartNewPage = True
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Top = 31.149660000000000000
          Width = 755.906000000000000000
          Height = 45.354333150000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clMoneyGreen
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            'Listagem de Recebimentos')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Top = 55.716589130000000000
          Width = 755.906000000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 206.763713620000000000
          Top = 55.716589130000000000
          Width = 396.850418110000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 55.716589130000000000
          Width = 73.700787400000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 606.761904760000000000
          Top = 55.716589130000000000
          Width = 73.700787400000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Recebido')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 0.761904760000000000
          Top = 55.716589130000000000
          Width = 79.370130000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Rec.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 81.857142860000000000
          Top = 55.716589130000000000
          Width = 60.472480000000000000
          Height = 20.787404020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Rcbto')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 144.196970000000000000
          Top = 55.716589130000000000
          Width = 60.472480000000000000
          Height = 20.787404020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Fill.BackColor = clInfoBk
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
      end
      object Rodape_Recebimentos: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 283.464750000000000000
        Width = 755.906000000000000000
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 0.761904760000000000
          Top = 2.779530000000000000
          Width = 75.590568270000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde: [COUNT(Sintetico)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 681.866564020000000000
          Top = 2.779530000000000000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoParmasoft."VALOR_COMISSAO">,Sintetico)' +
              ']')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 606.761904760000000000
          Top = 2.779530000000000000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoParmasoft."RIT_VALOR">,Sintetico)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 534.165740000000000000
          Top = 2.779530000000000000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstComissaoRecLista
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdtrnsVendedor: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 11
  end
end
