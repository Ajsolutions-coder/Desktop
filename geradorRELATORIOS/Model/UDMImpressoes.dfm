object DMImpressoes: TDMImpressoes
  Height = 432
  Width = 816
  object fdtrnsImpressoes: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 32
  end
  object fdqryTB_IMPRESSAO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsImpressoes
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_impressao.imp_id,'
      '    tb_impressao.imp_arquivo,'
      '    tb_impressao.imp_principal,'
      '    tb_impressao.imp_tela,'
      '    tb_impressao.imp_descricao_tela,'
      '    tb_impressao.imp_usuario_adm,'
      '    tb_impressao.imp_usuario,'
      '    tb_impressao.imp_todos,'
      '    tb_impressao.imp_dt_lancamento,'
      ''
      ' tb_impressao.imp_SQL,'
      ''
      ' tb_impressao.imp_SQL_DESCRICAO'
      ''
      'from tb_impressao'
      'where '
      '   ('
      '      (tb_impressao.imp_id = :imp_id)'
      '   )')
    Left = 81
    Top = 88
    ParamData = <
      item
        Name = 'IMP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_IMPRESSAOIMP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IMP_ID'
      Origin = 'IMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_IMPRESSAOIMP_ARQUIVO: TStringField
      DisplayLabel = 'Relat'#243'rio'
      FieldName = 'IMP_ARQUIVO'
      Origin = 'IMP_ARQUIVO'
    end
    object fdqryTB_IMPRESSAOIMP_PRINCIPAL: TStringField
      DisplayLabel = 'Principal'
      FieldName = 'IMP_PRINCIPAL'
      Origin = 'IMP_PRINCIPAL'
      Size = 1
    end
    object fdqryTB_IMPRESSAOIMP_TELA: TStringField
      DisplayLabel = 'Tela'
      FieldName = 'IMP_TELA'
      Origin = 'IMP_TELA'
      Size = 100
    end
    object fdqryTB_IMPRESSAOIMP_DESCRICAO_TELA: TStringField
      DisplayLabel = 'Descri'#231#227'o Tela'
      FieldName = 'IMP_DESCRICAO_TELA'
      Origin = 'IMP_DESCRICAO_TELA'
      Size = 100
    end
    object fdqryTB_IMPRESSAOIMP_USUARIO_ADM: TIntegerField
      DisplayLabel = 'Usu'#225'rio Adm.'
      FieldName = 'IMP_USUARIO_ADM'
      Origin = 'IMP_USUARIO_ADM'
    end
    object fdqryTB_IMPRESSAOIMP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'IMP_USUARIO'
      Origin = 'IMP_USUARIO'
    end
    object fdqryTB_IMPRESSAOIMP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Date e hora lan'#231'amento'
      FieldName = 'IMP_DT_LANCAMENTO'
      Origin = 'IMP_DT_LANCAMENTO'
    end
    object fdqryTB_IMPRESSAOIMP_TODOS: TStringField
      DisplayLabel = 'Todos Usu'#225'rios'
      FieldName = 'IMP_TODOS'
      Origin = 'IMP_TODOS'
      Size = 1
    end
    object fdqryTB_IMPRESSAOIMP_SQL: TStringField
      FieldName = 'IMP_SQL'
      Origin = 'IMP_SQL'
    end
    object fdqryTB_IMPRESSAOIMP_SQL_DESCRICAO: TStringField
      FieldName = 'IMP_SQL_DESCRICAO'
      Origin = 'IMP_SQL_DESCRICAO'
      Size = 100
    end
  end
  object dsTB_IMPRESSAO: TDataSource
    DataSet = fdqryTB_IMPRESSAO
    Left = 80
    Top = 136
  end
  object fdqryLISTA_IMPRESSAO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsImpressoes
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_impressao.imp_id,'
      
        '    iif(tb_impressao.imp_arquivo <> '#39#39',  tb_impressao.imp_arquiv' +
        'o, tb_impressao.imp_sql) imp_arquivo,'
      '    tb_impressao.imp_principal,'
      '    tb_impressao.imp_tela,'
      '    tb_impressao.imp_descricao_tela,'
      '    tb_impressao.imp_usuario_adm,'
      '    tb_impressao.imp_usuario,'
      '    tb_impressao.imp_todos,'
      '    tb_impressao.imp_dt_lancamento,'
      '    tb_usuario.usu_nome,'
      '    tb_usuario_adm.usu_nome as usu_nome_adm,'
      
        '    iif(relatorioarquivo.nome <> '#39#39' , relatorioarquivo.nome, sql' +
        'arquivo.nome)  as rel_nome,'
      '    relatorioarquivo.descricao as rel_descricao,'
      '    relatoriopasta.nome as nome_pasta'
      'from tb_impressao'
      
        '   left outer join tb_usuario on (tb_impressao.imp_usuario = tb_' +
        'usuario.usu_id)'
      
        '   left outer join tb_usuario tb_usuario_adm on (tb_impressao.im' +
        'p_usuario_adm = tb_usuario_adm.usu_id)'
      
        '   left outer join relatorioarquivo on (tb_impressao.imp_arquivo' +
        ' = relatorioarquivo.cdarquivo)'
      
        '   left outer join relatoriopasta on (relatorioarquivo.cdpastama' +
        'e = relatoriopasta.cdpasta)'
      
        '   left outer join sqlarquivo on (sqlarquivo.cdarquivo = tb_impr' +
        'essao.imp_sql)'
      'where '
      '      (tb_impressao.imp_tela = :imp_tela)'
      '   ')
    Left = 225
    Top = 88
    ParamData = <
      item
        Name = 'IMP_TELA'
        DataType = ftString
        ParamType = ptInput
        Size = 100
        Value = Null
      end>
    object fdqryLISTA_IMPRESSAOIMP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IMP_ID'
      Origin = 'IMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_IMPRESSAOIMP_ARQUIVO: TStringField
      DisplayLabel = 'Relat'#243'rio'
      FieldName = 'IMP_ARQUIVO'
      Origin = 'IMP_ARQUIVO'
    end
    object fdqryLISTA_IMPRESSAOREL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Relat'#243'rio'
      FieldName = 'REL_NOME'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryLISTA_IMPRESSAOREL_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Relat'#243'rio'
      FieldName = 'REL_DESCRICAO'
      Origin = 'DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryLISTA_IMPRESSAOIMP_PRINCIPAL: TStringField
      DisplayLabel = 'Principal'
      FieldName = 'IMP_PRINCIPAL'
      Origin = 'IMP_PRINCIPAL'
      Size = 1
    end
    object fdqryLISTA_IMPRESSAOIMP_TELA: TStringField
      DisplayLabel = 'Tela'
      FieldName = 'IMP_TELA'
      Origin = 'IMP_TELA'
      Size = 100
    end
    object fdqryLISTA_IMPRESSAOIMP_DESCRICAO_TELA: TStringField
      DisplayLabel = 'Descri'#231#227'o Tela'
      FieldName = 'IMP_DESCRICAO_TELA'
      Origin = 'IMP_DESCRICAO_TELA'
      Size = 100
    end
    object fdqryLISTA_IMPRESSAOIMP_USUARIO_ADM: TIntegerField
      DisplayLabel = 'Usu'#225'rio Adm.'
      FieldName = 'IMP_USUARIO_ADM'
      Origin = 'IMP_USUARIO_ADM'
    end
    object fdqryLISTA_IMPRESSAOIMP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'IMP_USUARIO'
      Origin = 'IMP_USUARIO'
    end
    object fdqryLISTA_IMPRESSAOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_IMPRESSAOUSU_NOME_ADM: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio Adm.'
      FieldName = 'USU_NOME_ADM'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_IMPRESSAOIMP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Date e hora lan'#231'amento'
      FieldName = 'IMP_DT_LANCAMENTO'
      Origin = 'IMP_DT_LANCAMENTO'
    end
    object fdqryLISTA_IMPRESSAONOME_PASTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pasta do Relat'#243'rio'
      FieldName = 'NOME_PASTA'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_IMPRESSAOIMP_TODOS: TStringField
      DisplayLabel = 'Todos Usu'#225'rios'
      FieldName = 'IMP_TODOS'
      Origin = 'IMP_TODOS'
      Size = 1
    end
  end
  object dsLISTA_IMPRESSAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_IMPRESSAO
    Left = 224
    Top = 136
  end
  object fdqryPESQUISA_IMPRESSAO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsImpressoes
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_impressao.imp_id,'
      
        '    iif(tb_impressao.imp_arquivo <> '#39#39',  tb_impressao.imp_arquiv' +
        'o, tb_impressao.imp_sql) imp_arquivo,'
      '    tb_impressao.imp_principal,'
      '    tb_impressao.imp_tela,'
      '    tb_impressao.imp_descricao_tela,'
      '    tb_impressao.imp_usuario_adm,'
      '    tb_impressao.imp_usuario,'
      '    tb_impressao.imp_todos,'
      '    tb_impressao.imp_dt_lancamento,'
      
        '    iif(relatorioarquivo.nome <> '#39#39' , relatorioarquivo.nome, sql' +
        'arquivo.nome)  as rel_nome,'
      '    relatorioarquivo.descricao as rel_descricao,'
      '    relatoriopasta.nome as nome_pasta ,'
      
        '     iif(tb_impressao.imp_arquivo <> '#39#39',  '#39'R'#39', '#39'T'#39') as TIPO_IMPR' +
        'ESSAO,'
      '    TB_IMPRESSAO.IMP_IMPRESSORA,'
      '    coalesce(TB_IMPRESSAO.IMP_DIALOG, '#39'N'#39')  IMP_DIALOG,'
      '   coalesce( TB_IMPRESSAO.IMP_PREVIEW, '#39'S'#39') IMP_PREVIEW'
      ''
      'from tb_impressao'
      
        '   left outer join relatorioarquivo on (tb_impressao.imp_arquivo' +
        ' = relatorioarquivo.cdarquivo)'
      
        '   left outer join relatoriopasta on (relatorioarquivo.cdpastama' +
        'e = relatoriopasta.cdpasta)'
      
        '   left outer join sqlarquivo on (sqlarquivo.cdarquivo = tb_impr' +
        'essao.imp_sql)'
      'where '
      '   ('
      '      (UPPER(tb_impressao.imp_tela) = UPPER(:imp_tela))'
      '    and'
      '      ('
      '          (tb_impressao.imp_usuario = :imp_usuario)'
      '        or'
      '          (tb_impressao.imp_todos = '#39'S'#39')'
      '       )'
      '   )'
      
        'order by case when tb_impressao.imp_principal = '#39'S'#39' then '#39'0'#39' els' +
        'e '#39'1'#39' end, relatorioarquivo.nome')
    Left = 408
    Top = 88
    ParamData = <
      item
        Name = 'IMP_TELA'
        DataType = ftString
        ParamType = ptInput
        Size = 100
        Value = Null
      end
      item
        Name = 'IMP_USUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_IMPRESSAOIMP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IMP_ID'
      Origin = 'IMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO: TStringField
      DisplayLabel = 'Relat'#243'rio'
      FieldName = 'IMP_ARQUIVO'
      Origin = 'IMP_ARQUIVO'
    end
    object fdqryPESQUISA_IMPRESSAOIMP_PRINCIPAL: TStringField
      DisplayLabel = 'Principal'
      FieldName = 'IMP_PRINCIPAL'
      Origin = 'IMP_PRINCIPAL'
      Size = 1
    end
    object fdqryPESQUISA_IMPRESSAOIMP_TELA: TStringField
      FieldName = 'IMP_TELA'
      Origin = 'IMP_TELA'
      Size = 100
    end
    object fdqryPESQUISA_IMPRESSAOIMP_DESCRICAO_TELA: TStringField
      DisplayLabel = 'Tela'
      FieldName = 'IMP_DESCRICAO_TELA'
      Origin = 'IMP_DESCRICAO_TELA'
      Size = 100
    end
    object fdqryPESQUISA_IMPRESSAOIMP_USUARIO_ADM: TIntegerField
      FieldName = 'IMP_USUARIO_ADM'
      Origin = 'IMP_USUARIO_ADM'
    end
    object fdqryPESQUISA_IMPRESSAOIMP_USUARIO: TIntegerField
      FieldName = 'IMP_USUARIO'
      Origin = 'IMP_USUARIO'
    end
    object fdqryPESQUISA_IMPRESSAOIMP_TODOS: TStringField
      DisplayLabel = 'Todos'
      FieldName = 'IMP_TODOS'
      Origin = 'IMP_TODOS'
      Size = 1
    end
    object fdqryPESQUISA_IMPRESSAOIMP_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'IMP_DT_LANCAMENTO'
      Origin = 'IMP_DT_LANCAMENTO'
    end
    object fdqryPESQUISA_IMPRESSAOREL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome de Relat'#243'rio'
      FieldName = 'REL_NOME'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryPESQUISA_IMPRESSAOREL_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Relat'#243'rio'
      FieldName = 'REL_DESCRICAO'
      Origin = 'DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryPESQUISA_IMPRESSAONOME_PASTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Pasta'
      FieldName = 'NOME_PASTA'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryPESQUISA_IMPRESSAOTIPO_IMPRESSAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO_IMPRESSAO'
      Origin = 'TIPO_IMPRESSAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryPESQUISA_IMPRESSAOIMP_IMPRESSORA: TIntegerField
      FieldName = 'IMP_IMPRESSORA'
      Origin = 'IMP_IMPRESSORA'
    end
    object fdqryPESQUISA_IMPRESSAOIMP_DIALOG: TStringField
      FieldName = 'IMP_DIALOG'
      Origin = 'IMP_DIALOG'
      Size = 1
    end
    object fdqryPESQUISA_IMPRESSAOIMP_PREVIEW: TStringField
      FieldName = 'IMP_PREVIEW'
      Origin = 'IMP_PREVIEW'
      Size = 1
    end
  end
  object dsPESQUISA_IMPRESSAO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_IMPRESSAO
    Left = 408
    Top = 136
  end
end
