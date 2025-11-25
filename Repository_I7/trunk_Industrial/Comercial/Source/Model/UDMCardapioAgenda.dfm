object DMCardapioAgenda: TDMCardapioAgenda
  OldCreateOrder = False
  Height = 381
  Width = 568
  object fdtrnsCardapio: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 40
  end
  object fdqryLISTA_CARDAPIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCardapio
    SQL.Strings = (
      'select '
      '    tb_cardapio_agenda.cdpa_empresa,'
      '    tb_cardapio_agenda.cdpa_id,'
      '    tb_cardapio_agenda.cdpa_hora_inicial,'
      '    tb_cardapio_agenda.cdpa_hora_final,'
      '    tb_cardapio_agenda.cdpa_segunda,'
      '    tb_cardapio_agenda.cdpa_terca,'
      '    tb_cardapio_agenda.cdpa_quarta,'
      '    tb_cardapio_agenda.cdpa_quinta,'
      '    tb_cardapio_agenda.cdpa_sexta,'
      '    tb_cardapio_agenda.cdpa_sabado,'
      '    tb_cardapio_agenda.cdpa_domingo,'
      '    tb_cardapio_agenda.cdpa_feriado,'
      '    tb_cardapio_agenda.cdpa_grupo,'
      '    tb_cardapio_agenda.cdpa_produto,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_produto.prd_descricao'
      'from tb_cardapio_agenda'
      
        '   left outer join tb_produto on (tb_cardapio_agenda.cdpa_empres' +
        'a = tb_produto.prd_empresa) and (tb_cardapio_agenda.cdpa_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_cardapio_agenda.cdpa_emp' +
        'resa = tb_prod_grupo.pgru_empresa) and (tb_cardapio_agenda.cdpa_' +
        'grupo = tb_prod_grupo.pgru_id)'
      'where'
      '   ('
      '      (tb_cardapio_agenda.cdpa_empresa = :cdph_empresa_empresa)'
      '    )'
      'order by tb_cardapio_agenda.cdpa_id')
    Left = 64
    Top = 112
    ParamData = <
      item
        Name = 'CDPH_EMPRESA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CARDAPIOCDPA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CDPA_ID'
      Origin = 'CDPA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARDAPIOCDPA_HORA_INICIAL: TTimeField
      DisplayLabel = 'Hora Inicial'
      FieldName = 'CDPA_HORA_INICIAL'
      Origin = 'CDPA_HORA_INICIAL'
    end
    object fdqryLISTA_CARDAPIOCDPA_HORA_FINAL: TTimeField
      DisplayLabel = 'Hora Final'
      FieldName = 'CDPA_HORA_FINAL'
      Origin = 'CDPA_HORA_FINAL'
    end
    object fdqryLISTA_CARDAPIOCDPA_SEGUNDA: TStringField
      DisplayLabel = 'Seg'
      FieldName = 'CDPA_SEGUNDA'
      Origin = 'CDPA_SEGUNDA'
      Size = 1
    end
    object fdqryLISTA_CARDAPIOCDPA_TERCA: TStringField
      DisplayLabel = 'Ter'
      FieldName = 'CDPA_TERCA'
      Origin = 'CDPA_TERCA'
      Size = 1
    end
    object fdqryLISTA_CARDAPIOCDPA_QUARTA: TStringField
      DisplayLabel = 'Qua'
      FieldName = 'CDPA_QUARTA'
      Origin = 'CDPA_QUARTA'
      Size = 1
    end
    object fdqryLISTA_CARDAPIOCDPA_QUINTA: TStringField
      DisplayLabel = 'Qui'
      FieldName = 'CDPA_QUINTA'
      Origin = 'CDPA_QUINTA'
      Size = 1
    end
    object fdqryLISTA_CARDAPIOCDPA_SEXTA: TStringField
      DisplayLabel = 'Sex'
      FieldName = 'CDPA_SEXTA'
      Origin = 'CDPA_SEXTA'
      Size = 1
    end
    object fdqryLISTA_CARDAPIOCDPA_SABADO: TStringField
      DisplayLabel = 'S'#225'b'
      FieldName = 'CDPA_SABADO'
      Origin = 'CDPA_SABADO'
      Size = 1
    end
    object fdqryLISTA_CARDAPIOCDPA_DOMINGO: TStringField
      DisplayLabel = 'Dom'
      FieldName = 'CDPA_DOMINGO'
      Origin = 'CDPA_DOMINGO'
      Size = 1
    end
    object fdqryLISTA_CARDAPIOCDPA_FERIADO: TStringField
      DisplayLabel = 'Feriado'
      FieldName = 'CDPA_FERIADO'
      Origin = 'CDPA_FERIADO'
      Size = 1
    end
    object fdqryLISTA_CARDAPIOCDPA_GRUPO: TIntegerField
      DisplayLabel = 'Grupo'
      FieldName = 'CDPA_GRUPO'
      Origin = 'CDPA_GRUPO'
    end
    object fdqryLISTA_CARDAPIOCDPA_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'CDPA_PRODUTO'
      Origin = 'CDPA_PRODUTO'
    end
    object fdqryLISTA_CARDAPIOPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grupo'
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CARDAPIOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
  end
  object fdqryTB_CARDAPIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCardapio
    SQL.Strings = (
      'select '
      '    tb_cardapio_agenda.cdpa_empresa,'
      '    tb_cardapio_agenda.cdpa_id,'
      '    tb_cardapio_agenda.cdpa_hora_inicial,'
      '    tb_cardapio_agenda.cdpa_hora_final,'
      '    tb_cardapio_agenda.cdpa_segunda,'
      '    tb_cardapio_agenda.cdpa_terca,'
      '    tb_cardapio_agenda.cdpa_quarta,'
      '    tb_cardapio_agenda.cdpa_quinta,'
      '    tb_cardapio_agenda.cdpa_sexta,'
      '    tb_cardapio_agenda.cdpa_sabado,'
      '    tb_cardapio_agenda.cdpa_domingo,'
      '    tb_cardapio_agenda.cdpa_feriado,'
      '    tb_cardapio_agenda.cdpa_grupo,'
      '    tb_cardapio_agenda.cdpa_produto'
      'from tb_cardapio_agenda'
      'where '
      '   ('
      '      (tb_cardapio_agenda.cdpa_empresa = :cdpa_empresa)'
      '   and '
      '      (tb_cardapio_agenda.cdpa_id = :cdpa_id)'
      '   )')
    Left = 224
    Top = 112
    ParamData = <
      item
        Name = 'CDPA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CDPA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CARDAPIOCDPA_EMPRESA: TIntegerField
      FieldName = 'CDPA_EMPRESA'
      Origin = 'CDPA_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARDAPIOCDPA_ID: TIntegerField
      FieldName = 'CDPA_ID'
      Origin = 'CDPA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARDAPIOCDPA_HORA_INICIAL: TTimeField
      FieldName = 'CDPA_HORA_INICIAL'
      Origin = 'CDPA_HORA_INICIAL'
    end
    object fdqryTB_CARDAPIOCDPA_HORA_FINAL: TTimeField
      FieldName = 'CDPA_HORA_FINAL'
      Origin = 'CDPA_HORA_FINAL'
    end
    object fdqryTB_CARDAPIOCDPA_SEGUNDA: TStringField
      FieldName = 'CDPA_SEGUNDA'
      Origin = 'CDPA_SEGUNDA'
      Size = 1
    end
    object fdqryTB_CARDAPIOCDPA_TERCA: TStringField
      FieldName = 'CDPA_TERCA'
      Origin = 'CDPA_TERCA'
      Size = 1
    end
    object fdqryTB_CARDAPIOCDPA_QUARTA: TStringField
      FieldName = 'CDPA_QUARTA'
      Origin = 'CDPA_QUARTA'
      Size = 1
    end
    object fdqryTB_CARDAPIOCDPA_QUINTA: TStringField
      FieldName = 'CDPA_QUINTA'
      Origin = 'CDPA_QUINTA'
      Size = 1
    end
    object fdqryTB_CARDAPIOCDPA_SEXTA: TStringField
      FieldName = 'CDPA_SEXTA'
      Origin = 'CDPA_SEXTA'
      Size = 1
    end
    object fdqryTB_CARDAPIOCDPA_SABADO: TStringField
      FieldName = 'CDPA_SABADO'
      Origin = 'CDPA_SABADO'
      Size = 1
    end
    object fdqryTB_CARDAPIOCDPA_DOMINGO: TStringField
      FieldName = 'CDPA_DOMINGO'
      Origin = 'CDPA_DOMINGO'
      Size = 1
    end
    object fdqryTB_CARDAPIOCDPA_FERIADO: TStringField
      FieldName = 'CDPA_FERIADO'
      Origin = 'CDPA_FERIADO'
      Size = 1
    end
    object fdqryTB_CARDAPIOCDPA_GRUPO: TIntegerField
      FieldName = 'CDPA_GRUPO'
      Origin = 'CDPA_GRUPO'
    end
    object fdqryTB_CARDAPIOCDPA_PRODUTO: TIntegerField
      FieldName = 'CDPA_PRODUTO'
      Origin = 'CDPA_PRODUTO'
    end
  end
  object dsLISTA_CARDAPIO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CARDAPIO
    Left = 64
    Top = 176
  end
  object dsTB_CARDAPIO: TDataSource
    DataSet = fdqryTB_CARDAPIO
    Left = 224
    Top = 176
  end
  object fdqryPESQUISA_SUB_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCardapio
    SQL.Strings = (
      'select '
      '    tb_prod_sub_grupo.psgr_empresa,'
      '    tb_prod_sub_grupo.psgr_id,'
      '    tb_prod_sub_grupo.psgr_descricao,'
      '    tb_prod_sub_grupo.psgr_grupo'
      'from tb_prod_sub_grupo'
      'where '
      '   ('
      '      (tb_prod_sub_grupo.psgr_empresa = :psgr_empresa)'
      '   and '
      '      (tb_prod_sub_grupo.psgr_grupo= :psgr_grupo)'
      '   )'
      'order by tb_prod_sub_grupo.psgr_descricao')
    Left = 368
    Top = 112
    ParamData = <
      item
        Name = 'PSGR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PSGR_GRUPO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqry1: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 15
      FieldName = 'PSGR_ID'
      Origin = 'PSGR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry2: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 40
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      Size = 100
    end
    object fdqry3: TIntegerField
      FieldName = 'PSGR_EMPRESA'
      Origin = 'PSGR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_SUB_GRUPO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_SUB_GRUPO
    Left = 368
    Top = 176
  end
end
