object DMPerca: TDMPerca
  OldCreateOrder = False
  Height = 345
  Width = 779
  object fdtrnsPerca: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 32
  end
  object fdqryLISTA_PERCA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPerca
    SQL.Strings = (
      'select '
      '    tb_perca.prc_empresa,'
      '    tb_perca.prc_id,'
      '    tb_perca.prc_produto,'
      '    tb_perca.prc_dt_emissao,'
      '    tb_perca.prc_dt_lancamento,'
      '    tb_perca.prc_tipo,'
      '    tb_perca.prc_status,'
      '    tb_perca.prc_quantidade,'
      '    tb_perca.prc_usuario,'
      '    tb_perca.prc_observacao,'
      '    tb_produto.prd_descricao'
      'from tb_produto'
      
        '   right outer join tb_perca on (tb_produto.prd_empresa = tb_per' +
        'ca.prc_empresa) and (tb_produto.prd_id = tb_perca.prc_produto)'
      'where '
      '   ('
      '      (tb_perca.prc_empresa = :prc_empresa)'
      '   )'
      'order by tb_perca.prc_id desc')
    Left = 72
    Top = 96
    ParamData = <
      item
        Name = 'PRC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object fdqryTB_PERCA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPerca
    SQL.Strings = (
      'select '
      '    tb_perca.prc_empresa,'
      '    tb_perca.prc_id,'
      '    tb_perca.prc_produto,'
      '    tb_perca.prc_dt_emissao,'
      '    tb_perca.prc_dt_lancamento,'
      '    tb_perca.prc_tipo,'
      '    tb_perca.prc_status,'
      '    tb_perca.prc_quantidade,'
      '    tb_perca.prc_usuario,'
      '    tb_perca.prc_observacao'
      'from tb_perca'
      'where '
      '   ('
      '      (tb_perca.prc_empresa = :prc_empresa)'
      '   and'
      '      (tb_perca.prc_id = :prc_id)'
      '   )')
    Left = 192
    Top = 96
    ParamData = <
      item
        Name = 'PRC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object dsLISTA_PERCA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PERCA
    Left = 72
    Top = 168
  end
  object dsTB_PERCA: TDataSource
    DataSet = fdqryTB_PERCA
    Left = 192
    Top = 168
  end
end
