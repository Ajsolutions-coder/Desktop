object DMContaComissao: TDMContaComissao
  OldCreateOrder = False
  Height = 527
  Width = 888
  object fdtrnsContaComissao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 87
    Top = 33
  end
  object fdqryTB_CONTA_COMISSAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsContaComissao
    SQL.Strings = (
      'select '
      '    tb_conta_comissao.ctc_empresa,'
      '    tb_conta_comissao.ctc_id,'
      '    tb_conta_comissao.ctc_caixa,'
      '    tb_conta_comissao.ctc_debito_credito,'
      '    tb_conta_comissao.ctc_dt_emissao,'
      '    tb_conta_comissao.ctc_valor,'
      '    tb_conta_comissao.ctc_compensado,'
      '    tb_conta_comissao.ctc_dt_compensado,'
      '    tb_conta_comissao.ctc_dt_agendado,'
      '    tb_conta_comissao.ctc_usuario,'
      '    tb_conta_comissao.ctc_dt_lancamento,'
      '    tb_conta_comissao.ctc_historico,'
      '    tb_conta_comissao.ctc_observacao,'
      '    tb_conta_comissao.ctc_status,'
      '    tb_conta_comissao.ctc_plano_conta,'
      '    tb_conta_comissao.ctc_origem,'
      '    tb_conta_comissao.ctc_id_origem,'
      '    tb_conta_comissao.ctc_cliente,'
      '    tb_conta_comissao.ctc_fornecedor,'
      '    tb_conta_comissao.ctc_especie_moeda,'
      '    tb_conta_comissao.ctc_fechamento,'
      '    tb_conta_comissao.ctc_conta_caixa,'
      '    tb_conta_comissao.ctc_vendedor'
      'from tb_conta_comissao'
      'where '
      '   ('
      '      (tb_conta_comissao.ctc_empresa = :ctc_empresa)'
      '     and'
      '      (tb_conta_comissao.ctc_id = :ctc_id)'
      '   )')
    Left = 287
    Top = 82
    ParamData = <
      item
        Name = 'CTC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CTC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CONTA_COMISSAOCTC_EMPRESA: TIntegerField
      FieldName = 'CTC_EMPRESA'
      Origin = 'CTC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONTA_COMISSAOCTC_ID: TIntegerField
      FieldName = 'CTC_ID'
      Origin = 'CTC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONTA_COMISSAOCTC_CAIXA: TIntegerField
      FieldName = 'CTC_CAIXA'
      Origin = 'CTC_CAIXA'
    end
    object fdqryTB_CONTA_COMISSAOCTC_DEBITO_CREDITO: TStringField
      FieldName = 'CTC_DEBITO_CREDITO'
      Origin = 'CTC_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryTB_CONTA_COMISSAOCTC_DT_EMISSAO: TDateField
      FieldName = 'CTC_DT_EMISSAO'
      Origin = 'CTC_DT_EMISSAO'
    end
    object fdqryTB_CONTA_COMISSAOCTC_VALOR: TBCDField
      FieldName = 'CTC_VALOR'
      Origin = 'CTC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONTA_COMISSAOCTC_COMPENSADO: TStringField
      FieldName = 'CTC_COMPENSADO'
      Origin = 'CTC_COMPENSADO'
      Size = 1
    end
    object fdqryTB_CONTA_COMISSAOCTC_DT_COMPENSADO: TDateField
      FieldName = 'CTC_DT_COMPENSADO'
      Origin = 'CTC_DT_COMPENSADO'
    end
    object fdqryTB_CONTA_COMISSAOCTC_DT_AGENDADO: TDateField
      FieldName = 'CTC_DT_AGENDADO'
      Origin = 'CTC_DT_AGENDADO'
    end
    object fdqryTB_CONTA_COMISSAOCTC_USUARIO: TIntegerField
      FieldName = 'CTC_USUARIO'
      Origin = 'CTC_USUARIO'
    end
    object fdqryTB_CONTA_COMISSAOCTC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CTC_DT_LANCAMENTO'
      Origin = 'CTC_DT_LANCAMENTO'
    end
    object fdqryTB_CONTA_COMISSAOCTC_HISTORICO: TStringField
      FieldName = 'CTC_HISTORICO'
      Origin = 'CTC_HISTORICO'
      Size = 100
    end
    object fdqryTB_CONTA_COMISSAOCTC_OBSERVACAO: TBlobField
      FieldName = 'CTC_OBSERVACAO'
      Origin = 'CTC_OBSERVACAO'
    end
    object fdqryTB_CONTA_COMISSAOCTC_STATUS: TStringField
      FieldName = 'CTC_STATUS'
      Origin = 'CTC_STATUS'
      Size = 1
    end
    object fdqryTB_CONTA_COMISSAOCTC_PLANO_CONTA: TIntegerField
      FieldName = 'CTC_PLANO_CONTA'
      Origin = 'CTC_PLANO_CONTA'
    end
    object fdqryTB_CONTA_COMISSAOCTC_ORIGEM: TStringField
      FieldName = 'CTC_ORIGEM'
      Origin = 'CTC_ORIGEM'
      Size = 30
    end
    object fdqryTB_CONTA_COMISSAOCTC_ID_ORIGEM: TIntegerField
      FieldName = 'CTC_ID_ORIGEM'
      Origin = 'CTC_ID_ORIGEM'
    end
    object fdqryTB_CONTA_COMISSAOCTC_CLIENTE: TIntegerField
      FieldName = 'CTC_CLIENTE'
      Origin = 'CTC_CLIENTE'
    end
    object fdqryTB_CONTA_COMISSAOCTC_FORNECEDOR: TIntegerField
      FieldName = 'CTC_FORNECEDOR'
      Origin = 'CTC_FORNECEDOR'
    end
    object fdqryTB_CONTA_COMISSAOCTC_ESPECIE_MOEDA: TStringField
      FieldName = 'CTC_ESPECIE_MOEDA'
      Origin = 'CTC_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryTB_CONTA_COMISSAOCTC_FECHAMENTO: TIntegerField
      FieldName = 'CTC_FECHAMENTO'
      Origin = 'CTC_FECHAMENTO'
    end
    object fdqryTB_CONTA_COMISSAOCTC_CONTA_CAIXA: TIntegerField
      FieldName = 'CTC_CONTA_CAIXA'
      Origin = 'CTC_CONTA_CAIXA'
    end
    object fdqryTB_CONTA_COMISSAOCTC_VENDEDOR: TIntegerField
      FieldName = 'CTC_VENDEDOR'
      Origin = 'CTC_VENDEDOR'
    end
  end
  object fdqryLISTA_CONTA_COMISSAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsContaComissao
    SQL.Strings = (
      'select '
      '    tb_conta_comissao.ctc_empresa,'
      '    tb_conta_comissao.ctc_id,'
      '    tb_conta_comissao.ctc_vendedor,'
      '    tb_conta_comissao.ctc_debito_credito,'
      '    tb_conta_comissao.ctc_dt_emissao,'
      
        '    case tb_conta_comissao.ctc_debito_credito when '#39'C'#39' then tb_c' +
        'onta_comissao.ctc_valor'
      
        '                                               when '#39'D'#39' then tb_' +
        'conta_comissao.ctc_valor * -1'
      '                                               end as mov_valor,'
      '    tb_conta_comissao.ctc_compensado,'
      '    tb_conta_comissao.ctc_fechamento,'
      '    tb_conta_comissao.ctc_dt_compensado,'
      '    tb_conta_comissao.ctc_dt_agendado,'
      '    tb_conta_comissao.ctc_usuario,'
      '    tb_conta_comissao.ctc_dt_lancamento,'
      '    tb_conta_comissao.ctc_historico,'
      '    tb_conta_comissao.ctc_observacao,'
      '    tb_conta_comissao.ctc_status,'
      '    tb_conta_comissao.ctc_plano_conta,'
      '    tb_conta_comissao.ctc_especie_moeda,'
      '    tb_conta_comissao.ctc_origem,'
      '    tb_conta_comissao.ctc_id_origem,'
      '    tb_usuario.usu_nome,'
      '    (tb_vendedor.vdr_rsocial_nome) as vdr_fantasia_apelido'
      'from tb_conta_comissao'
      
        '   left outer join tb_vendedor on (tb_conta_comissao.ctc_vendedo' +
        'r = tb_vendedor.vdr_id)'
      
        '   left outer join tb_usuario on (tb_conta_comissao.ctc_usuario ' +
        '= tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_conta_comissao.ctc_empresa = :ctc_empresa)'
      '     and'
      '      (tb_conta_comissao.ctc_dt_emissao = :ctc_dt_emissao)'
      '     and'
      '      (tb_conta_comissao.ctc_status <> '#39'C'#39')'
      '   )'
      '   order by tb_conta_comissao.ctc_id desc')
    Left = 87
    Top = 82
    ParamData = <
      item
        Name = 'CTC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CTC_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_CONTA_COMISSAOCTC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTC_STATUS'
      Origin = 'CTC_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONTA_COMISSAOCTC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTC_ID'
      Origin = 'CTC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONTA_COMISSAOCTC_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'CTC_VENDEDOR'
      Origin = 'CTC_VENDEDOR'
    end
    object fdqryLISTA_CONTA_COMISSAOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CONTA_COMISSAOCTC_DEBITO_CREDITO: TStringField
      DisplayLabel = 'Tp. Mov.'
      FieldName = 'CTC_DEBITO_CREDITO'
      Origin = 'CTC_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryLISTA_CONTA_COMISSAOCTC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CTC_DT_EMISSAO'
      Origin = 'CTC_DT_EMISSAO'
    end
    object fdqryLISTA_CONTA_COMISSAOMOV_VALOR: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor'
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONTA_COMISSAOCTC_COMPENSADO: TStringField
      DisplayLabel = 'Compensado'
      FieldName = 'CTC_COMPENSADO'
      Origin = 'CTC_COMPENSADO'
      Size = 1
    end
    object fdqryLISTA_CONTA_COMISSAOCTC_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'CTC_DT_COMPENSADO'
      Origin = 'CTC_DT_COMPENSADO'
    end
    object fdqryLISTA_CONTA_COMISSAOCTC_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'CTC_DT_AGENDADO'
      Origin = 'CTC_DT_AGENDADO'
    end
    object fdqryLISTA_CONTA_COMISSAOCTC_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'CTC_HISTORICO'
      Origin = 'CTC_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_CONTA_COMISSAOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsTB_CONTA_COMISSAO: TDataSource
    DataSet = fdqryTB_CONTA_COMISSAO
    Left = 287
    Top = 129
  end
  object dsLISTA_CONTA_COMISSAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONTA_COMISSAO
    Left = 87
    Top = 130
  end
  object fdqryREL_HISTORICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsContaComissao
    SQL.Strings = (
      'select '
      '    tb_conta_comissao.ctc_empresa,'
      '    tb_conta_comissao.ctc_id,'
      '    tb_conta_comissao.ctc_vendedor,'
      '    tb_conta_comissao.ctc_dt_emissao,'
      
        '    case tb_conta_comissao.ctc_debito_credito when '#39'C'#39' then tb_c' +
        'onta_comissao.ctc_valor'
      
        '                                              when '#39'D'#39' then tb_c' +
        'onta_comissao.ctc_valor * -1'
      '                                               end as mov_valor,'
      
        '    case tb_conta_comissao.ctc_debito_credito when '#39'C'#39' then '#39'CRE' +
        'DITO'#39
      
        '                                              when '#39'D'#39' then '#39'DEB' +
        'ITO'#39
      
        '                                               end as ctc_debito' +
        '_credito,'
      '    tb_conta_comissao.ctc_compensado,'
      '    tb_conta_comissao.ctc_fechamento,'
      '    tb_conta_comissao.ctc_dt_compensado,'
      '    tb_conta_comissao.ctc_dt_agendado,'
      '    tb_conta_comissao.ctc_usuario,'
      '    tb_conta_comissao.ctc_dt_lancamento,'
      '    tb_conta_comissao.ctc_historico,'
      '    tb_conta_comissao.ctc_observacao,'
      '    tb_conta_comissao.ctc_status,'
      '    tb_conta_comissao.ctc_plano_conta,'
      '    tb_conta_comissao.ctc_especie_moeda,'
      '    tb_conta_comissao.ctc_origem,'
      '    tb_conta_comissao.ctc_id_origem,'
      '    tb_usuario.usu_nome,'
      '    (tb_vendedor.vdr_rsocial_nome) as vdr_fantasia_apelido'
      'from tb_conta_comissao'
      
        '   left outer join tb_vendedor on (tb_conta_comissao.ctc_vendedo' +
        'r = tb_vendedor.vdr_id)'
      
        '   left outer join tb_usuario on (tb_conta_comissao.ctc_usuario ' +
        '= tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_conta_comissao.ctc_empresa = :ctc_empresa)'
      '     and'
      '      (tb_conta_comissao.ctc_dt_emissao = :ctc_dt_emissao)'
      '     and'
      '      (tb_conta_comissao.ctc_status <> '#39'C'#39')'
      '   )'
      '   order by tb_conta_comissao.ctc_dt_emissao')
    Left = 479
    Top = 82
    ParamData = <
      item
        Name = 'CTC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CTC_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_HISTORICOCTC_EMPRESA: TIntegerField
      FieldName = 'CTC_EMPRESA'
      Origin = 'CTC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_HISTORICOCTC_ID: TIntegerField
      FieldName = 'CTC_ID'
      Origin = 'CTC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_HISTORICOCTC_VENDEDOR: TIntegerField
      FieldName = 'CTC_VENDEDOR'
      Origin = 'CTC_VENDEDOR'
    end
    object fdqryREL_HISTORICOCTC_DT_EMISSAO: TDateField
      FieldName = 'CTC_DT_EMISSAO'
      Origin = 'CTC_DT_EMISSAO'
    end
    object fdqryREL_HISTORICOMOV_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_HISTORICOCTC_COMPENSADO: TStringField
      FieldName = 'CTC_COMPENSADO'
      Origin = 'CTC_COMPENSADO'
      Size = 1
    end
    object fdqryREL_HISTORICOCTC_FECHAMENTO: TIntegerField
      FieldName = 'CTC_FECHAMENTO'
      Origin = 'CTC_FECHAMENTO'
    end
    object fdqryREL_HISTORICOCTC_DT_COMPENSADO: TDateField
      FieldName = 'CTC_DT_COMPENSADO'
      Origin = 'CTC_DT_COMPENSADO'
    end
    object fdqryREL_HISTORICOCTC_DT_AGENDADO: TDateField
      FieldName = 'CTC_DT_AGENDADO'
      Origin = 'CTC_DT_AGENDADO'
    end
    object fdqryREL_HISTORICOCTC_USUARIO: TIntegerField
      FieldName = 'CTC_USUARIO'
      Origin = 'CTC_USUARIO'
    end
    object fdqryREL_HISTORICOCTC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CTC_DT_LANCAMENTO'
      Origin = 'CTC_DT_LANCAMENTO'
    end
    object fdqryREL_HISTORICOCTC_HISTORICO: TStringField
      FieldName = 'CTC_HISTORICO'
      Origin = 'CTC_HISTORICO'
      Size = 100
    end
    object fdqryREL_HISTORICOCTC_OBSERVACAO: TBlobField
      FieldName = 'CTC_OBSERVACAO'
      Origin = 'CTC_OBSERVACAO'
    end
    object fdqryREL_HISTORICOCTC_STATUS: TStringField
      FieldName = 'CTC_STATUS'
      Origin = 'CTC_STATUS'
      Size = 1
    end
    object fdqryREL_HISTORICOCTC_PLANO_CONTA: TIntegerField
      FieldName = 'CTC_PLANO_CONTA'
      Origin = 'CTC_PLANO_CONTA'
    end
    object fdqryREL_HISTORICOCTC_ESPECIE_MOEDA: TStringField
      FieldName = 'CTC_ESPECIE_MOEDA'
      Origin = 'CTC_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryREL_HISTORICOCTC_ORIGEM: TStringField
      FieldName = 'CTC_ORIGEM'
      Origin = 'CTC_ORIGEM'
      Size = 30
    end
    object fdqryREL_HISTORICOCTC_ID_ORIGEM: TIntegerField
      FieldName = 'CTC_ID_ORIGEM'
      Origin = 'CTC_ID_ORIGEM'
    end
    object fdqryREL_HISTORICOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_HISTORICOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_HISTORICOCTC_DEBITO_CREDITO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTC_DEBITO_CREDITO'
      Origin = 'CTC_DEBITO_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
  end
  object frxdbREL_HISTORICO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_HISTORICO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CTC_EMPRESA=CTC_EMPRESA'
      'CTC_ID=CTC_ID'
      'CTC_VENDEDOR=CTC_VENDEDOR'
      'CTC_DT_EMISSAO=CTC_DT_EMISSAO'
      'MOV_VALOR=MOV_VALOR'
      'CTC_COMPENSADO=CTC_COMPENSADO'
      'CTC_FECHAMENTO=CTC_FECHAMENTO'
      'CTC_DT_COMPENSADO=CTC_DT_COMPENSADO'
      'CTC_DT_AGENDADO=CTC_DT_AGENDADO'
      'CTC_USUARIO=CTC_USUARIO'
      'CTC_DT_LANCAMENTO=CTC_DT_LANCAMENTO'
      'CTC_HISTORICO=CTC_HISTORICO'
      'CTC_OBSERVACAO=CTC_OBSERVACAO'
      'CTC_STATUS=CTC_STATUS'
      'CTC_PLANO_CONTA=CTC_PLANO_CONTA'
      'CTC_ESPECIE_MOEDA=CTC_ESPECIE_MOEDA'
      'CTC_ORIGEM=CTC_ORIGEM'
      'CTC_ID_ORIGEM=CTC_ID_ORIGEM'
      'USU_NOME=USU_NOME'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'CTC_DEBITO_CREDITO=CTC_DEBITO_CREDITO')
    DataSet = fdqryREL_HISTORICO
    BCDToCurrency = False
    Left = 479
    Top = 129
  end
  object frxREL_HISTORICO: TfrxReport
    Version = '5.3.16'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 43452.692132870370000000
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
    Left = 480
    Top = 176
    Datasets = <
      item
        DataSet = frxdbREL_HISTORICO
        DataSetName = 'frxDBDatasetREL_HISTORICO'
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
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelHistoricoComissao: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      TitleBeforeHeader = False
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 107.716535433071000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Left = 0.811070000000000000
          Top = 89.708661420000000000
          Width = 60.472440940000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 62.653543310000000000
          Top = 89.708661420000000000
          Width = 81.260050000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 660.638220000000000000
          Top = 89.708661420000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 0.811070000000000000
          Top = 4.456710000000001000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hist'#243'rico de Comiss'#227'o')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Left = 0.811070000000000000
          Top = 34.692950000000010000
          Width = 754.126470000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Date: TfrxMemoView
          Left = 0.811070000000000000
          Top = 68.708763940000000000
          Width = 143.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o:  [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          Left = 198.094620000000000000
          Top = 68.708720000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora:  [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 397.291590000000000000
          Top = 4.456710000000001000
          Width = 359.055350000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Top = 84.661417322834600000
          Width = 755.906000000000000000
          Height = 2.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 146.000000000000000000
          Top = 89.708661420000000000
          Width = 81.260050000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Prev. Acerto')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 229.000000000000000000
          Top = 89.708661420000000000
          Width = 430.110236220472400000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Hist'#243'rico')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 234.330860000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_HISTORICO
        DataSetName = 'frxDBDatasetREL_HISTORICO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
          Left = 0.811070000000000000
          Top = 2.559059999999988000
          Width = 60.472440940000000000
          Height = 13.228346460000000000
          DataField = 'CTC_DEBITO_CREDITO'
          DataSet = frxdbREL_HISTORICO
          DataSetName = 'frxDBDatasetREL_HISTORICO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_HISTORICO."CTC_DEBITO_CREDITO"]')
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 62.653543310000000000
          Top = 2.559059999999988000
          Width = 81.260050000000010000
          Height = 13.228346460000000000
          DataField = 'CTC_DT_EMISSAO'
          DataSet = frxdbREL_HISTORICO
          DataSetName = 'frxDBDatasetREL_HISTORICO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_HISTORICO."CTC_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBClienteCLI_LIMITE_CREDITO: TfrxMemoView
          Left = 660.638220000000000000
          Top = 2.559059999999988000
          Width = 94.488250000000000000
          Height = 13.228346460000000000
          DataField = 'MOV_VALOR'
          DataSet = frxdbREL_HISTORICO
          DataSetName = 'frxDBDatasetREL_HISTORICO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_HISTORICO."MOV_VALOR"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 146.000000000000000000
          Top = 2.243969999999990000
          Width = 81.260050000000010000
          Height = 13.228346460000000000
          DataField = 'CTC_DT_AGENDADO'
          DataSet = frxdbREL_HISTORICO
          DataSetName = 'frxDBDatasetREL_HISTORICO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_HISTORICO."CTC_DT_AGENDADO"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 229.000000000000000000
          Top = 3.243969999999990000
          Width = 430.110236220472400000
          Height = 13.228346460000000000
          DataField = 'CTC_HISTORICO'
          DataSet = frxdbREL_HISTORICO
          DataSetName = 'frxDBDatasetREL_HISTORICO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_HISTORICO."CTC_HISTORICO"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.456692910000000000
        Top = 404.409710000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 673.000000000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 23.677180000000000000
        Top = 359.055350000000000000
        Width = 755.906000000000000000
        object Memo18: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 23.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 496.000000000000000000
          Top = 2.653369999999995000
          Width = 163.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Registros: [COUNT(MasterData1)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo10: TfrxMemoView
          Left = 660.638220000000000000
          Top = 2.653369999999995000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_HISTORICO."MOV_VALOR">,MasterData1)]')
          ParentFont = False
          WordWrap = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 20.897650000000000000
        Top = 188.976500000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_HISTORICO."CTC_VENDEDOR"'
        object Memo15: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 20.897650000000000000
          DataSetName = 'frxDBCliente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            
              'Vendedor: [frxDBDatasetREL_HISTORICO."CTC_VENDEDOR"] - [frxDBDat' +
              'asetREL_HISTORICO."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 275.905690000000000000
        Width = 755.906000000000000000
        object Memo16: TfrxMemoView
          Left = 495.283657400000000000
          Top = 2.094310000000007000
          Width = 163.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Registros: [COUNT(MasterData1)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo17: TfrxMemoView
          Left = 660.638220000000000000
          Top = 2.094310000000007000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_HISTORICO."MOV_VALOR">,MasterData1)]')
          ParentFont = False
          WordWrap = False
        end
      end
    end
  end
end
