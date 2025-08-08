object DMSequencial: TDMSequencial
  OldCreateOrder = False
  Height = 518
  Width = 818
  object fdtrnsSequencial: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_SEQUENCIAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSequencial
    SQL.Strings = (
      'select '
      '    tb_sequencial.seq_empresa,'
      '    tb_sequencial.seq_tabela,'
      '    tb_sequencial.seq_sequencial'
      'from tb_sequencial'
      'where'
      '    (tb_sequencial.seq_empresa = :seq_empresa)'
      'order by tb_sequencial.seq_tabela')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'SEQ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_SEQUENCIALSEQ_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'SEQ_EMPRESA'
      Origin = 'SEQ_EMPRESA'
    end
    object fdqryLISTA_SEQUENCIALSEQ_TABELA: TStringField
      DisplayLabel = 'Nome Tabela'
      FieldName = 'SEQ_TABELA'
      Origin = 'SEQ_TABELA'
      Required = True
      Size = 40
    end
    object fdqryLISTA_SEQUENCIALSEQ_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Sequencial'
      FieldName = 'SEQ_SEQUENCIAL'
      Origin = 'SEQ_SEQUENCIAL'
    end
  end
  object fdqryTB_SEQUENCIAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSequencial
    SQL.Strings = (
      'select '
      '    tb_sequencial.seq_empresa,'
      '    tb_sequencial.seq_tabela,'
      '    tb_sequencial.seq_sequencial'
      'from tb_sequencial'
      'where'
      '    (tb_sequencial.seq_empresa = :seq_empresa)'
      '  and'
      '    (tb_sequencial.seq_tabela = :seq_tabela) '
      '')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'SEQ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SEQ_TABELA'
        DataType = ftString
        ParamType = ptInput
        Size = 40
      end>
    object fdqryTB_SEQUENCIALSEQ_EMPRESA: TIntegerField
      FieldName = 'SEQ_EMPRESA'
      Origin = 'SEQ_EMPRESA'
    end
    object fdqryTB_SEQUENCIALSEQ_TABELA: TStringField
      FieldName = 'SEQ_TABELA'
      Origin = 'SEQ_TABELA'
      Required = True
      Size = 40
    end
    object fdqryTB_SEQUENCIALSEQ_SEQUENCIAL: TIntegerField
      FieldName = 'SEQ_SEQUENCIAL'
      Origin = 'SEQ_SEQUENCIAL'
    end
  end
  object dsLISTA_SEQUENCIAL: TDataSource
    DataSet = fdqryLISTA_SEQUENCIAL
    Left = 80
    Top = 168
  end
  object dsTB_SEQUENCIAL: TDataSource
    DataSet = fdqryTB_SEQUENCIAL
    Left = 224
    Top = 168
  end
end
