object DMGeradorSQL: TDMGeradorSQL
  Height = 368
  Width = 646
  object fdtrnsSQL: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 32
    Top = 24
  end
  object fdqry_relatorio: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSQL
    SQL.Strings = (
      'select * from SQLARQUIVO'
      'where CDARQUIVO = :arquivo')
    Left = 360
    Top = 32
    ParamData = <
      item
        Name = 'ARQUIVO'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqry_relatorioCDARQUIVO: TStringField
      FieldName = 'CDARQUIVO'
      Origin = 'CDARQUIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry_relatorioCDPASTAMAE: TStringField
      FieldName = 'CDPASTAMAE'
      Origin = 'CDPASTAMAE'
    end
    object fdqry_relatorioNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 60
    end
    object fdqry_relatorioDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      Size = 150
    end
    object fdqry_relatorioARQUIVO: TBlobField
      FieldName = 'ARQUIVO'
      Origin = 'ARQUIVO'
    end
    object fdqry_relatorioTIMER: TIntegerField
      FieldName = 'TIMER'
      Origin = 'TIMER'
    end
    object fdqry_relatorioGRID: TMemoField
      FieldName = 'GRID'
      Origin = 'GRID'
      BlobType = ftMemo
    end
    object fdqry_relatorioGRAFICO: TMemoField
      FieldName = 'GRAFICO'
      Origin = 'GRAFICO'
      BlobType = ftMemo
    end
    object fdqry_relatorioALERTA: TStringField
      FieldName = 'ALERTA'
      Origin = 'ALERTA'
      Size = 1
    end
  end
  object fdqry_relatorios: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSQL
    SQL.Strings = (
      'select SQLARQUIVO.*, sqlpasta.nome as nome_pasta from SQLARQUIVO'
      
        'left outer join SQLpasta on (SQLarquivo.cdpastamae = SQLpasta.cd' +
        'pasta)'
      'where SQLARQUIVO.CDPASTAMAE = :pastamae'
      'order by NOME')
    Left = 272
    Top = 32
    ParamData = <
      item
        Name = 'PASTAMAE'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqry_relatoriosCDARQUIVO: TStringField
      FieldName = 'CDARQUIVO'
      Origin = 'CDARQUIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry_relatoriosCDPASTAMAE: TStringField
      FieldName = 'CDPASTAMAE'
      Origin = 'CDPASTAMAE'
    end
    object fdqry_relatoriosNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 60
    end
    object fdqry_relatoriosDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      Size = 150
    end
    object fdqry_relatoriosARQUIVO: TBlobField
      FieldName = 'ARQUIVO'
      Origin = 'ARQUIVO'
    end
    object fdqry_relatoriosNOME_PASTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOME_PASTA'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqry_relatoriosTIMER: TIntegerField
      FieldName = 'TIMER'
      Origin = 'TIMER'
    end
    object fdqry_relatoriosGRID: TMemoField
      FieldName = 'GRID'
      Origin = 'GRID'
      BlobType = ftMemo
    end
    object fdqry_relatoriosGRAFICO: TMemoField
      FieldName = 'GRAFICO'
      Origin = 'GRAFICO'
      BlobType = ftMemo
    end
    object fdqry_relatoriosALERTA: TStringField
      FieldName = 'ALERTA'
      Origin = 'ALERTA'
      Size = 1
    end
    object fdqry_relatoriosEXPORTAR: TStringField
      FieldName = 'EXPORTAR'
      Origin = 'EXPORTAR'
      Size = 1
    end
    object fdqry_relatoriosULTIMA_ALTERACAO: TSQLTimeStampField
      FieldName = 'ULTIMA_ALTERACAO'
      Origin = 'ULTIMA_ALTERACAO'
    end
  end
  object fdqry_ultimotagpasta: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSQL
    SQL.Strings = (
      'select MAX(CDPASTA) as MAIORPASTA'
      'from SQLPASTA where '
      'CDPASTAMAE = :pasta')
    Left = 160
    Top = 24
    ParamData = <
      item
        Name = 'PASTA'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqry_ultimotagpastaMAIORPASTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MAIORPASTA'
      Origin = 'MAIORPASTA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqry_ultimotagrel: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSQL
    SQL.Strings = (
      'select MAX(CDARQUIVO) as MAIORPASTA'
      'from SQLARQUIVO where '
      'CDPASTAMAE = :pasta')
    Left = 144
    Top = 88
    ParamData = <
      item
        Name = 'PASTA'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqry_ultimotagrelMAIORPASTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MAIORPASTA'
      Origin = 'MAIORPASTA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqry_novo: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSQL
    SQL.Strings = (
      'select * from tb_produto')
    Left = 280
    Top = 184
  end
  object DSqry_novo: TDataSource
    DataSet = fdqry_novo
    Left = 280
    Top = 240
  end
  object fdqryPESQUISA_SQL: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select'
      'sqlarquivo.cdarquivo,'
      'sqlarquivo.cdpastamae,'
      'sqlarquivo.nome'
      ''
      ' from sqlarquivo')
    Left = 480
    Top = 120
    object fdqryPESQUISA_SQLCDARQUIVO: TStringField
      FieldName = 'CDARQUIVO'
      Origin = 'CDARQUIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_SQLCDPASTAMAE: TStringField
      FieldName = 'CDPASTAMAE'
      Origin = 'CDPASTAMAE'
    end
    object fdqryPESQUISA_SQLNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 60
    end
  end
  object dsPESQUISA_SQL: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_SQL
    Left = 480
    Top = 168
  end
end
