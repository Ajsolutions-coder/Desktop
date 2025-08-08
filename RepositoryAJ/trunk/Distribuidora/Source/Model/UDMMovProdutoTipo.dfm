object DMMovProdutoTipo: TDMMovProdutoTipo
  OldCreateOrder = False
  Height = 282
  Width = 453
  object fdtrnsMovProdutoTipo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryPESQUISA_MOV_PRODUTO_TIPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovProdutoTipo
    SQL.Strings = (
      'select '
      '    tb_mov_produto_tipo.mvpt_empresa,'
      '    tb_mov_produto_tipo.mvpt_id,'
      '    tb_mov_produto_tipo.mvpt_descricao'
      'from tb_mov_produto_tipo'
      'where '
      '   (tb_mov_produto_tipo.mvpt_empresa = :mvpt_empresa)'
      'order by tb_mov_produto_tipo.mvpt_descricao ')
    Left = 296
    Top = 104
    ParamData = <
      item
        Name = 'MVPT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_MOV_PRODUTO_TIPOMVPT_EMPRESA: TIntegerField
      FieldName = 'MVPT_EMPRESA'
      Origin = 'MVPT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryPESQUISA_MOV_PRODUTO_TIPOMVPT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 10
      FieldName = 'MVPT_ID'
      Origin = 'MVPT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_MOV_PRODUTO_TIPOMVPT_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'MVPT_DESCRICAO'
      Origin = 'MVPT_DESCRICAO'
      Size = 30
    end
  end
  object fdqryTB_MOV_PRODUTO_TIPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovProdutoTipo
    SQL.Strings = (
      'select '
      '    tb_mov_produto_tipo.mvpt_empresa,'
      '    tb_mov_produto_tipo.mvpt_id,'
      '    tb_mov_produto_tipo.mvpt_descricao'
      'from tb_mov_produto_tipo'
      'where '
      '   ('
      '      (tb_mov_produto_tipo.mvpt_empresa = :mvpt_empresa)'
      '   and '
      '      (tb_mov_produto_tipo.mvpt_id = :mvpt_id)'
      '   )')
    Left = 72
    Top = 104
    ParamData = <
      item
        Name = 'MVPT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MVPT_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MOV_PRODUTO_TIPOMVPT_EMPRESA: TIntegerField
      FieldName = 'MVPT_EMPRESA'
      Origin = 'MVPT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOV_PRODUTO_TIPOMVPT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MVPT_ID'
      Origin = 'MVPT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOV_PRODUTO_TIPOMVPT_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'MVPT_DESCRICAO'
      Origin = 'MVPT_DESCRICAO'
      Size = 30
    end
  end
  object dsTB_MOV_PRODUTO_TIPO: TDataSource
    DataSet = fdqryTB_MOV_PRODUTO_TIPO
    Left = 72
    Top = 160
  end
end
