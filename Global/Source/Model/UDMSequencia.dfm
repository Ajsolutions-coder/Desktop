object DMSequencia: TDMSequencia
  Height = 649
  Width = 734
  object fdtrnsSeq: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryLISTA_SEQ: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSeq
    SQL.Strings = (
      'select '
      '    coalesce(tb_sequencial.seq_empresa, 0) as seq_empresa,'
      '    tb_sequencial.seq_tabela,'
      '    tb_sequencial.seq_sequencial,'
      
        '    coalesce(tb_empresa.emp_fantasia, '#39' TODAS EMPRESAS'#39') as emp_' +
        'fantasia'
      'from tb_sequencial'
      
        '   left outer join tb_empresa on (tb_sequencial.seq_empresa = tb' +
        '_empresa.emp_id)'
      'order by 1, 2')
    Left = 152
    Top = 33
    object fdqryLISTA_SEQSEQ_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emp'
      FieldName = 'SEQ_EMPRESA'
      Origin = 'SEQ_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_SEQSEQ_TABELA: TStringField
      DisplayLabel = 'Nome Tabela'
      FieldName = 'SEQ_TABELA'
      Origin = 'SEQ_TABELA'
      Required = True
      Size = 40
    end
    object fdqryLISTA_SEQSEQ_SEQUENCIAL: TIntegerField
      DisplayLabel = #218'lt. ID'
      FieldName = 'SEQ_SEQUENCIAL'
      Origin = 'SEQ_SEQUENCIAL'
    end
    object fdqryLISTA_SEQEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Empresa'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_SEQ: TDataSource
    DataSet = fdqryLISTA_SEQ
    Left = 152
    Top = 88
  end
end
