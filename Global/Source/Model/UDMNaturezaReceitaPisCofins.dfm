object DMNaturezaReceitaPisCofins: TDMNaturezaReceitaPisCofins
  Height = 473
  Width = 855
  object fdtrnsNaturezaReceitaPisCofins: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 88
    Top = 32
  end
  object fdqryPESQUISA_NAT_RECEITA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNaturezaReceitaPisCofins
    SQL.Strings = (
      'select '
      '    tb_receita_sem_contribuicao.id,'
      '    tb_receita_sem_contribuicao.codigo,'
      '    tb_receita_sem_contribuicao.descricao,'
      '    tb_receita_sem_contribuicao.cst'
      'from tb_receita_sem_contribuicao'
      'where'
      'tb_receita_sem_contribuicao.cst = :cst'
      'order by tb_receita_sem_contribuicao.cst')
    Left = 96
    Top = 96
    ParamData = <
      item
        Name = 'CST'
        DataType = ftString
        ParamType = ptInput
        Size = 2
      end>
    object fdqryPESQUISA_NAT_RECEITAID: TIntegerField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryPESQUISA_NAT_RECEITACST: TStringField
      DisplayLabel = 'Cst'
      DisplayWidth = 5
      FieldName = 'CST'
      Origin = 'CST'
      Size = 2
    end
    object fdqryPESQUISA_NAT_RECEITACODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 10
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      Size = 16
    end
    object fdqryPESQUISA_NAT_RECEITADESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 100
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      Size = 1024
    end
  end
  object dsPESQUISA_NAT_RECEITA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_NAT_RECEITA
    Left = 96
    Top = 144
  end
end
