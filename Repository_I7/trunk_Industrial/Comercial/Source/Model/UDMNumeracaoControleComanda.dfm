object DMNumeracaoControleComanda: TDMNumeracaoControleComanda
  OldCreateOrder = False
  Height = 292
  Width = 610
  object fdtrnsNumeracaoControleComanda: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 120
    Top = 40
  end
  object fdqryLISTA_NUMERACAO_CONTROLE_COMANDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNumeracaoControleComanda
    SQL.Strings = (
      'select '
      '    tb_numeracao_controle_comanda.ncc_empresa,'
      '    tb_numeracao_controle_comanda.ncc_id,'
      '    tb_numeracao_controle_comanda.ncc_emissao,'
      '    tb_numeracao_controle_comanda.ncc_valor_um_ini,'
      '    tb_numeracao_controle_comanda.ncc_valor_um_fim,'
      '    tb_numeracao_controle_comanda.ncc_valor_dois_ini,'
      '    tb_numeracao_controle_comanda.ncc_valor_dois_fim'
      'from tb_numeracao_controle_comanda'
      ''
      'where'
      '   tb_numeracao_controle_comanda.ncc_empresa = :ncc_empresa'
      ''
      '   order by tb_numeracao_controle_comanda.ncc_id desc')
    Left = 120
    Top = 104
    ParamData = <
      item
        Name = 'NCC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_EMPRESA: TIntegerField
      FieldName = 'NCC_EMPRESA'
      Origin = 'NCC_EMPRESA'
      Required = True
    end
    object fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'NCC_ID'
      Origin = 'NCC_ID'
      Required = True
    end
    object fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_EMISSAO: TDateField
      Alignment = taCenter
      FieldName = 'NCC_EMISSAO'
      Origin = 'NCC_EMISSAO'
      Required = True
    end
    object fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_VALOR_UM_INI: TIntegerField
      Alignment = taCenter
      FieldName = 'NCC_VALOR_UM_INI'
      Origin = 'NCC_VALOR_UM_INI'
    end
    object fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_VALOR_UM_FIM: TIntegerField
      Alignment = taCenter
      FieldName = 'NCC_VALOR_UM_FIM'
      Origin = 'NCC_VALOR_UM_FIM'
    end
    object fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_VALOR_DOIS_INI: TIntegerField
      Alignment = taCenter
      FieldName = 'NCC_VALOR_DOIS_INI'
      Origin = 'NCC_VALOR_DOIS_INI'
    end
    object fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_VALOR_DOIS_FIM: TIntegerField
      Alignment = taCenter
      FieldName = 'NCC_VALOR_DOIS_FIM'
      Origin = 'NCC_VALOR_DOIS_FIM'
    end
  end
  object fdqryTB_NUMERACAO_CONTROLE_COMANDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNumeracaoControleComanda
    SQL.Strings = (
      'select '
      '    tb_numeracao_controle_comanda.ncc_empresa,'
      '    tb_numeracao_controle_comanda.ncc_id,'
      '    tb_numeracao_controle_comanda.ncc_emissao,'
      '    tb_numeracao_controle_comanda.ncc_valor_um_ini,'
      '    tb_numeracao_controle_comanda.ncc_valor_um_fim,'
      '    tb_numeracao_controle_comanda.ncc_valor_dois_ini,'
      '    tb_numeracao_controle_comanda.ncc_valor_dois_fim'
      'from tb_numeracao_controle_comanda'
      ''
      'where '
      '   ('
      '      tb_numeracao_controle_comanda.ncc_empresa =:ncc_empresa)'
      '   and '
      '      (tb_numeracao_controle_comanda.ncc_id = :ncc_id)')
    Left = 464
    Top = 104
    ParamData = <
      item
        Name = 'NCC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NCC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_EMPRESA: TIntegerField
      Alignment = taCenter
      FieldName = 'NCC_EMPRESA'
      Origin = 'NCC_EMPRESA'
      Required = True
    end
    object fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'NCC_ID'
      Origin = 'NCC_ID'
      Required = True
    end
    object fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_EMISSAO: TDateField
      Alignment = taCenter
      FieldName = 'NCC_EMISSAO'
      Origin = 'NCC_EMISSAO'
      Required = True
    end
    object fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_VALOR_UM_INI: TIntegerField
      Alignment = taCenter
      FieldName = 'NCC_VALOR_UM_INI'
      Origin = 'NCC_VALOR_UM_INI'
    end
    object fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_VALOR_UM_FIM: TIntegerField
      Alignment = taCenter
      FieldName = 'NCC_VALOR_UM_FIM'
      Origin = 'NCC_VALOR_UM_FIM'
    end
    object fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_VALOR_DOIS_INI: TIntegerField
      Alignment = taCenter
      FieldName = 'NCC_VALOR_DOIS_INI'
      Origin = 'NCC_VALOR_DOIS_INI'
    end
    object fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_VALOR_DOIS_FIM: TIntegerField
      Alignment = taCenter
      FieldName = 'NCC_VALOR_DOIS_FIM'
      Origin = 'NCC_VALOR_DOIS_FIM'
    end
  end
  object dsLISTA_NUMERACAO_CONTROLE_COMANDA: TDataSource
    DataSet = fdqryLISTA_NUMERACAO_CONTROLE_COMANDA
    Left = 120
    Top = 168
  end
  object dsTB_NUMERACAO_CONTROLE_COMANDA: TDataSource
    DataSet = fdqryTB_NUMERACAO_CONTROLE_COMANDA
    Left = 464
    Top = 168
  end
  object fdtrnsNumeracao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 312
    Top = 40
  end
end
