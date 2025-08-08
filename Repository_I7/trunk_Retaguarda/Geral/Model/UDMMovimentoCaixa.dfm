object DMMovimentoCaixa: TDMMovimentoCaixa
  Height = 488
  Width = 1031
  object fdtrnsMovimentoCaixa: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 87
    Top = 33
  end
  object fdqryTB_MOVIMENTO_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovimentoCaixa
    SQL.Strings = (
      'select '
      '    tb_movimento_caixa.mov_empresa,'
      '    tb_movimento_caixa.mov_id,'
      '    tb_movimento_caixa.mov_caixa,'
      '    tb_movimento_caixa.mov_conta_caixa,'
      '    tb_movimento_caixa.mov_fechamento,'
      '    tb_movimento_caixa.mov_debito_credito,'
      '    tb_movimento_caixa.mov_dt_emissao,'
      '    tb_movimento_caixa.mov_valor,'
      '    tb_movimento_caixa.mov_compensado,'
      '    tb_movimento_caixa.mov_dt_compensado,'
      '    tb_movimento_caixa.mov_dt_agendado,'
      '    tb_movimento_caixa.mov_usuario,'
      '    tb_movimento_caixa.mov_dt_lancamento,'
      '    tb_movimento_caixa.mov_historico,'
      '    tb_movimento_caixa.mov_observacao,'
      '    tb_movimento_caixa.mov_status,'
      '    tb_movimento_caixa.mov_plano_conta,'
      '    tb_movimento_caixa.mov_origem,'
      '    tb_movimento_caixa.mov_id_origem,'
      '    tb_movimento_caixa.mov_cliente,'
      '    tb_movimento_caixa.mov_fornecedor,'
      '    tb_movimento_caixa.mov_especie_moeda'
      'from tb_movimento_caixa'
      'where '
      '   ('
      '      (tb_movimento_caixa.mov_empresa = :mov_empresa)'
      '     and'
      '      (tb_movimento_caixa.mov_id = :mov_id)'
      '   )')
    Left = 87
    Top = 177
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MOVIMENTO_CAIXAMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'MOV_CAIXA'
      Origin = 'MOV_CAIXA'
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo Movimento'
      FieldName = 'MOV_DEBITO_CREDITO'
      Origin = 'MOV_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'MOV_DT_EMISSAO'
      Origin = 'MOV_DT_EMISSAO'
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_COMPENSADO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Compensado'
      FieldName = 'MOV_COMPENSADO'
      Origin = 'MOV_COMPENSADO'
      Size = 1
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'MOV_DT_COMPENSADO'
      Origin = 'MOV_DT_COMPENSADO'
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'MOV_DT_AGENDADO'
      Origin = 'MOV_DT_AGENDADO'
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOV_USUARIO'
      Origin = 'MOV_USUARIO'
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'MOV_DT_LANCAMENTO'
      Origin = 'MOV_DT_LANCAMENTO'
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_HISTORICO: TStringField
      DisplayLabel = 'Historico'
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MOV_STATUS'
      Origin = 'MOV_STATUS'
      Size = 1
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'MOV_PLANO_CONTA'
      Origin = 'MOV_PLANO_CONTA'
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MOV_OBSERVACAO'
      Origin = 'MOV_OBSERVACAO'
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOV_ORIGEM'
      Origin = 'MOV_ORIGEM'
      Size = 30
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'MOV_ID_ORIGEM'
      Origin = 'MOV_ID_ORIGEM'
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'MOV_CLIENTE'
      Origin = 'MOV_CLIENTE'
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'MOV_FORNECEDOR'
      Origin = 'MOV_FORNECEDOR'
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'MOV_ESPECIE_MOEDA'
      Origin = 'MOV_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'MOV_FECHAMENTO'
      Origin = 'MOV_FECHAMENTO'
    end
    object fdqryTB_MOVIMENTO_CAIXAMOV_CONTA_CAIXA: TIntegerField
      DisplayLabel = 'Conta Caixa'
      FieldName = 'MOV_CONTA_CAIXA'
      Origin = 'MOV_CONTA_CAIXA'
    end
  end
  object fdqryLISTA_MOVIMENTO_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovimentoCaixa
    SQL.Strings = (
      'select '
      '    tb_movimento_caixa.mov_empresa,'
      '    tb_movimento_caixa.mov_id,'
      '    tb_movimento_caixa.mov_caixa,'
      '    tb_movimento_caixa.mov_debito_credito,'
      '    tb_movimento_caixa.mov_dt_emissao,'
      
        '    case tb_movimento_caixa.mov_debito_credito when '#39'C'#39' then tb_' +
        'movimento_caixa.mov_valor'
      
        '                                               when '#39'D'#39' then tb_' +
        'movimento_caixa.mov_valor * -1'
      '                                               end as mov_valor,'
      '    tb_movimento_caixa.mov_compensado,'
      '    tb_movimento_caixa.mov_fechamento,'
      '    tb_movimento_caixa.mov_dt_compensado,'
      '    tb_movimento_caixa.mov_dt_agendado,'
      '    tb_movimento_caixa.mov_usuario,'
      '    tb_movimento_caixa.mov_dt_lancamento,'
      '    tb_movimento_caixa.mov_historico,'
      '    tb_movimento_caixa.mov_observacao,'
      '    tb_movimento_caixa.mov_status,'
      '    tb_movimento_caixa.mov_plano_conta,'
      '    tb_movimento_caixa.mov_especie_moeda,'
      '    tb_movimento_caixa.mov_origem,'
      '    tb_movimento_caixa.mov_id_origem,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_caixa.cax_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_movimento_caixa'
      
        '   left outer join tb_plano_conta on (tb_movimento_caixa.mov_pla' +
        'no_conta = tb_plano_conta.plc_id)'
      
        '   left outer join tb_caixa on (tb_movimento_caixa.mov_caixa = t' +
        'b_caixa.cax_id)'
      
        '   left outer join tb_usuario on (tb_movimento_caixa.mov_usuario' +
        ' = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_movimento_caixa.mov_empresa = :mov_empresa)'
      '     and'
      '      (tb_movimento_caixa.mov_dt_emissao = :mov_dt_emissao)'
      '   )'
      '   order by tb_movimento_caixa.mov_id desc')
    Left = 87
    Top = 82
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'MOV_CAIXA'
      Origin = 'MOV_CAIXA'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO: TStringField
      DisplayLabel = 'Tipo Movimento'
      FieldName = 'MOV_DEBITO_CREDITO'
      Origin = 'MOV_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'MOV_DT_EMISSAO'
      Origin = 'MOV_DT_EMISSAO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_COMPENSADO: TStringField
      DisplayLabel = 'Compensado'
      FieldName = 'MOV_COMPENSADO'
      Origin = 'MOV_COMPENSADO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'MOV_DT_COMPENSADO'
      Origin = 'MOV_DT_COMPENSADO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'MOV_DT_AGENDADO'
      Origin = 'MOV_DT_AGENDADO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOV_USUARIO'
      Origin = 'MOV_USUARIO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'MOV_DT_LANCAMENTO'
      Origin = 'MOV_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MOV_OBSERVACAO'
      Origin = 'MOV_OBSERVACAO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MOV_STATUS'
      Origin = 'MOV_STATUS'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_PLANO_CONTA: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'MOV_PLANO_CONTA'
      Origin = 'MOV_PLANO_CONTA'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Plano de Contas'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_MOVIMENTO_CAIXAPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano de Contas'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CAIXACAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Caixa'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_MOVIMENTO_CAIXAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ESPECIE_MOEDA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'MOV_ESPECIE_MOEDA'
      Origin = 'MOV_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOV_ORIGEM'
      Origin = 'MOV_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'MOV_ID_ORIGEM'
      Origin = 'MOV_ID_ORIGEM'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'MOV_FECHAMENTO'
      Origin = 'MOV_FECHAMENTO'
    end
  end
  object dsTB_MOVIMENTO_CAIXA: TDataSource
    DataSet = fdqryTB_MOVIMENTO_CAIXA
    Left = 87
    Top = 224
  end
  object dsLISTA_MOVIMENTO_CAIXA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOVIMENTO_CAIXA
    Left = 87
    Top = 130
  end
  object fdqryREL_MOV_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovimentoCaixa
    SQL.Strings = (
      'select '
      '    tb_movimento_caixa.mov_empresa,'
      '    tb_movimento_caixa.mov_caixa,'
      '    tb_caixa.cax_descricao,'
      
        '    ((select sp_saldo_previsao_caixa.valor_saldo from sp_saldo_p' +
        'revisao_caixa(:mov_empresa, tb_movimento_caixa.mov_caixa, :mov_b' +
        'ase, '#39'P'#39'))) as valor_realizado,'
      
        '    ((select sp_saldo_previsao_caixa.valor_saldo from sp_saldo_p' +
        'revisao_caixa(:mov_empresa, tb_movimento_caixa.mov_caixa, :mov_b' +
        'ase, '#39'A'#39'))) as valor_previsto'
      ' from tb_movimento_caixa'
      
        '   left outer join tb_caixa on (tb_movimento_caixa.mov_caixa = t' +
        'b_caixa.cax_id)'
      'where '
      '   ('
      '      (tb_movimento_caixa.mov_empresa = :mov_empresa)'
      '    and'
      '      (tb_movimento_caixa.mov_caixa > 0)'
      '   )'
      'group by tb_movimento_caixa.mov_empresa,'
      '         tb_movimento_caixa.mov_caixa,'
      '         tb_caixa.cax_descricao'
      ''
      'order by tb_caixa.cax_descricao'
      '')
    Left = 239
    Top = 82
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_BASE'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_MOV_CAIXAMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_MOV_CAIXAMOV_CAIXA: TIntegerField
      FieldName = 'MOV_CAIXA'
      Origin = 'MOV_CAIXA'
    end
    object fdqryREL_MOV_CAIXACAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryREL_MOV_CAIXAVALOR_REALIZADO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_REALIZADO'
      Origin = 'VALOR_REALIZADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_MOV_CAIXAVALOR_PREVISTO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_PREVISTO'
      Origin = 'VALOR_PREVISTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstRelMovCaixa: TfrxDBDataset
    UserName = 'frxDBDatasetREL_MOV_CAIXA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'MOV_EMPRESA=MOV_EMPRESA'
      'MOV_CAIXA=MOV_CAIXA'
      'CAX_DESCRICAO=CAX_DESCRICAO'
      'VALOR_REALIZADO=VALOR_REALIZADO'
      'VALOR_PREVISTO=VALOR_PREVISTO')
    DataSet = fdqryREL_MOV_CAIXA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 239
    Top = 130
  end
  object frxREL_SALDO_CONTA: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43481.396765833330000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      '  vResumoPrevisto, vResumoRealizado: double;'
      '    '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinhaCaixa.Color := $00EBEBEB'
      '  else'
      '   mmoLinhaCaixa.Color := clWhite;'
      ''
      
        '  vResumoPrevisto := vResumoPrevisto + <frxDBDatasetREL_MOV_CAIX' +
        'A."VALOR_PREVISTO">;                        '
      
        '  vResumoRealizado := vResumoRealizado + <frxDBDatasetREL_MOV_CA' +
        'IXA."VALOR_REALIZADO">;      '
      '     '
      'end;'
      '                    '
      'procedure Movimento_ContaOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinhaConta.Color := $00EBEBEB'
      '  else'
      '   mmoLinhaConta.Color := clWhite;'
      ''
      
        '  vResumoPrevisto := vResumoPrevisto + <frxDBDatasetREL_MOV_CONT' +
        'A."VALOR_PREVISTO_CONTA">;                        '
      
        '  vResumoRealizado := vResumoRealizado + <frxDBDatasetREL_MOV_CO' +
        'NTA."VALOR_REALIZADO_CONTA">;      '
      '     '
      'end;'
      ''
      'procedure ReportSummary1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  mmResumoPrevisto.Text := FormatFloat('#39'##,##0.00'#39', vResumoPrevi' +
        'sto);'
      
        '  mmResumoRealizado.Text := FormatFloat('#39'##,##0.00'#39', vResumoReal' +
        'izado);      '
      'end;'
      ''
      'begin'
      ''
      '  vResumoPrevisto := 0;'
      
        '  vResumoRealizado := 0;                                        ' +
        '          '
      ''
      'end.')
    ShowProgress = False
    Left = 239
    Top = 274
    Datasets = <
      item
        DataSet = frxdbdtstRelMovCaixa
        DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
      end
      item
        DataSet = frxdbRelMovConta
        DataSetName = 'frxDBDatasetREL_MOV_CONTA'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelSaldoContas: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object Movimento_Caixa: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.779530000000000000
        Top = 238.110390000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRelMovCaixa
        DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
        RowCount = 0
        object mmoLinhaCaixa: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.779530000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetREL_MOV_CAIXACAX_DESCRICAO: TfrxMemoView
          AllowVectorExport = True
          Width = 453.630180000000000000
          Height = 18.897650000000000000
          DataField = 'CAX_DESCRICAO'
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Memo.UTF8W = (
            '[frxDBDatasetREL_MOV_CAIXA."CAX_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_MOV_CAIXAVALOR_PREVISTO: TfrxMemoView
          AllowVectorExport = True
          Left = 454.000000000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataField = 'VALOR_PREVISTO'
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_MOV_CAIXA."VALOR_PREVISTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_MOV_CAIXAVALOR_REALIZADO: TfrxMemoView
          AllowVectorExport = True
          Left = 604.724800000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataField = 'VALOR_REALIZADO'
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_MOV_CAIXA."VALOR_REALIZADO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 616.063390000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 200.315090000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 158.283550000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 105.826840000000000000
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 498.629723540000000000
          Top = 35.015745590000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 498.629723540000000000
          Top = 64.251966060000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Top = 38.015770000000000000
          Width = 491.338900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Top = 68.031540000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 153.519790000000000000
          Top = 68.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 64.590600000000000000
          Top = 68.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 498.630167800000000000
          Top = 7.779530000000000000
          Width = 253.228278110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 68.031540000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 132.385900000000000000
          Width = 453.630180000000000000
          Height = 25.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Descri'#231#227'o Caixa')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 454.000000000000000000
          Top = 132.385900000000000000
          Width = 151.181200000000000000
          Height = 25.897650000000000000
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Saldo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 604.724800000000000000
          Top = 132.385900000000000000
          Width = 151.181200000000000000
          Height = 25.897650000000000000
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Saldo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 454.000000000000000000
          Top = 105.826840000000000000
          Width = 151.181200000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Previsto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 604.724800000000000000
          Top = 105.826840000000000000
          Width = 151.181200000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Realizado')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 48.456692910000000000
        Top = 279.685220000000000000
        Width = 755.906000000000000000
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 0.377952760000028000
          Width = 453.630180000000000000
          Height = 25.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral Caixa:')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmPreCaixa: TfrxMemoView
          AllowVectorExport = True
          Left = 454.000000000000000000
          Top = 0.377952760000028000
          Width = 151.181200000000000000
          Height = 25.897650000000000000
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_MOV_CAIXA."VALOR_PREVISTO">,Movimento_Caix' +
              'a)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmReaCaixa: TfrxMemoView
          AllowVectorExport = True
          Left = 604.724800000000000000
          Top = 0.377952760000028000
          Width = 151.181200000000000000
          Height = 25.897650000000000000
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_MOV_CAIXA."VALOR_REALIZADO">,Movimento_Cai' +
              'xa)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Movimento_Conta: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.779530000000000000
        Top = 400.630180000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Movimento_ContaOnBeforePrint'
        DataSet = frxdbRelMovConta
        DataSetName = 'frxDBDatasetREL_MOV_CONTA'
        RowCount = 0
        object mmoLinhaConta: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.779530000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Width = 453.630180000000000000
          Height = 20.031496060000000000
          DataSet = frxdbRelMovConta
          DataSetName = 'frxDBDatasetREL_MOV_CONTA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_MOV_CONTA."CBC_NUMERO_CONTA"] - [frxDBDatasetRE' +
              'L_MOV_CONTA."CBC_TITULAR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_MOV_CONTAVALOR_PREVISTO: TfrxMemoView
          AllowVectorExport = True
          Left = 454.000000000000000000
          Width = 151.181200000000000000
          Height = 20.031496060000000000
          DataField = 'VALOR_PREVISTO_CONTA'
          DataSet = frxdbRelMovConta
          DataSetName = 'frxDBDatasetREL_MOV_CONTA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_MOV_CONTA."VALOR_PREVISTO_CONTA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 604.724800000000000000
          Width = 151.181200000000000000
          Height = 20.031496060000000000
          DataField = 'VALOR_REALIZADO_CONTA'
          DataSet = frxdbRelMovConta
          DataSetName = 'frxDBDatasetREL_MOV_CONTA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_MOV_CONTA."VALOR_REALIZADO_CONTA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Footer2: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 48.377952760000000000
        Top = 445.984540000000000000
        Width = 755.906000000000000000
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Top = 0.377952760000028000
          Width = 453.630180000000000000
          Height = 25.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral Conta:')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmPreConta: TfrxMemoView
          AllowVectorExport = True
          Left = 454.000000000000000000
          Top = 0.377952760000028000
          Width = 151.181200000000000000
          Height = 25.897650000000000000
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_MOV_CONTA."VALOR_PREVISTO_CONTA">,Moviment' +
              'o_Conta)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmReaConta: TfrxMemoView
          AllowVectorExport = True
          Left = 604.724800000000000000
          Top = 0.377952760000028000
          Width = 151.181200000000000000
          Height = 25.897650000000000000
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_MOV_CONTA."VALOR_REALIZADO_CONTA">,Movimen' +
              'to_Conta)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456692913385800000
        Top = 351.496290000000000000
        Width = 755.906000000000000000
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 454.000000000000000000
          Top = 0.377952760000028000
          Width = 151.181200000000000000
          Height = 25.897650000000000000
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Saldo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Top = 0.377952760000028000
          Width = 453.630180000000000000
          Height = 25.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Descri'#231#227'o Conta')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 604.724800000000000000
          Top = 0.377952760000028000
          Width = 151.181200000000000000
          Height = 25.897650000000000000
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Saldo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 36.677180000000000000
        Top = 555.590910000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'ReportSummary1OnBeforePrint'
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Top = 0.377952759999971000
          Width = 453.630180000000000000
          Height = 25.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Resumo:')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmResumoPrevisto: TfrxMemoView
          AllowVectorExport = True
          Left = 454.000000000000000000
          Top = 0.377952759999971000
          Width = 151.181200000000000000
          Height = 25.897650000000000000
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmResumoRealizado: TfrxMemoView
          AllowVectorExport = True
          Left = 604.724800000000000000
          Top = 0.377952759999971000
          Width = 151.181200000000000000
          Height = 25.897650000000000000
          DataSet = frxdbdtstRelMovCaixa
          DataSetName = 'frxDBDatasetREL_MOV_CAIXA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryREL_MOV_CONTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovimentoCaixa
    SQL.Strings = (
      'select '
      '    tb_conta_bancaria.cbc_empresa,'
      '    tb_conta_bancaria.cbc_banco_agencia,'
      '    tb_conta_bancaria.cbc_numero_conta,'
      '    tb_conta_bancaria.cbc_banco,'
      '    tb_conta_bancaria.cbc_titular,'
      
        '    ((select sp_saldo_previsao_conta.valor_saldo from sp_saldo_p' +
        'revisao_conta(:mov_empresa, tb_conta_bancaria.cbc_numero_conta, ' +
        ':mov_base, '#39'P'#39'))) as valor_realizado_conta,'
      
        '    ((select sp_saldo_previsao_conta.valor_saldo from sp_saldo_p' +
        'revisao_conta(:mov_empresa, tb_conta_bancaria.cbc_numero_conta, ' +
        ':mov_base, '#39'A'#39'))) as valor_previsto_conta'
      ' from tb_conta_bancaria'
      'where '
      '   ('
      '      (tb_conta_bancaria.cbc_empresa = :mov_empresa)'
      '    and'
      '      (tb_conta_bancaria.cbc_status <> '#39'I'#39')'
      '   )'
      'group by tb_conta_bancaria.cbc_empresa,'
      '         tb_conta_bancaria.cbc_banco_agencia,'
      '         tb_conta_bancaria.cbc_numero_conta,'
      '         tb_conta_bancaria.cbc_banco,'
      '         tb_conta_bancaria.cbc_titular'
      ''
      'order by tb_conta_bancaria.cbc_titular'
      '')
    Left = 239
    Top = 177
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_BASE'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_MOV_CONTACBC_EMPRESA: TIntegerField
      FieldName = 'CBC_EMPRESA'
      Origin = 'CBC_EMPRESA'
      Required = True
    end
    object fdqryREL_MOV_CONTACBC_BANCO_AGENCIA: TStringField
      FieldName = 'CBC_BANCO_AGENCIA'
      Origin = 'CBC_BANCO_AGENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryREL_MOV_CONTACBC_TITULAR: TStringField
      FieldName = 'CBC_TITULAR'
      Origin = 'CBC_TITULAR'
      Size = 80
    end
    object fdqryREL_MOV_CONTACBC_NUMERO_CONTA: TStringField
      FieldName = 'CBC_NUMERO_CONTA'
      Origin = 'CBC_NUMERO_CONTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryREL_MOV_CONTACBC_BANCO: TStringField
      FieldName = 'CBC_BANCO'
      Origin = 'CBC_BANCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryREL_MOV_CONTAVALOR_REALIZADO_CONTA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_REALIZADO_CONTA'
      Origin = 'VALOR_REALIZADO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_MOV_CONTAVALOR_PREVISTO_CONTA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_PREVISTO_CONTA'
      Origin = 'VALOR_PREVISTO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbRelMovConta: TfrxDBDataset
    UserName = 'frxDBDatasetREL_MOV_CONTA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CBC_EMPRESA=CBC_EMPRESA'
      'CBC_BANCO_AGENCIA=CBC_BANCO_AGENCIA'
      'CBC_TITULAR=CBC_TITULAR'
      'CBC_NUMERO_CONTA=CBC_NUMERO_CONTA'
      'CBC_BANCO=CBC_BANCO'
      'VALOR_REALIZADO_CONTA=VALOR_REALIZADO_CONTA'
      'VALOR_PREVISTO_CONTA=VALOR_PREVISTO_CONTA')
    DataSet = fdqryREL_MOV_CONTA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 239
    Top = 224
  end
  object fdqryREL_MOV_CX_DIARIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovimentoCaixa
    SQL.Strings = (
      'select '
      '    sp_saldo_previsao_diario.empresa,'
      '    sp_saldo_previsao_diario.data_vcto,'
      '    sp_saldo_previsao_diario.vlr_receber,'
      '    sp_saldo_previsao_diario.vlr_ch_emitido,'
      '    sp_saldo_previsao_diario.vlr_a_pagar,'
      '    sp_saldo_previsao_diario.vlr_saldo_dia,'
      '    sp_saldo_previsao_diario.vlr_saldo_acumulado'
      
        'from sp_saldo_previsao_diario(:pempresa, :pDataInicial, :pDataFi' +
        'nal, :pSaldoInicial, :pSistema)')
    Left = 391
    Top = 82
    ParamData = <
      item
        Name = 'PEMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PDATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PDATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PSALDOINICIAL'
        DataType = ftBCD
        Precision = 18
        NumericScale = 2
        ParamType = ptInput
      end
      item
        Name = 'PSISTEMA'
        ParamType = ptInput
      end>
    object fdqryREL_MOV_CX_DIARIOEMPRESA: TIntegerField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object fdqryREL_MOV_CX_DIARIODATA_VCTO: TDateField
      FieldName = 'DATA_VCTO'
      Origin = 'DATA_VCTO'
    end
    object fdqryREL_MOV_CX_DIARIOVLR_RECEBER: TBCDField
      FieldName = 'VLR_RECEBER'
      Origin = 'VLR_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryREL_MOV_CX_DIARIOVLR_CH_EMITIDO: TBCDField
      FieldName = 'VLR_CH_EMITIDO'
      Origin = 'VLR_CH_EMITIDO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_MOV_CX_DIARIOVLR_A_PAGAR: TBCDField
      FieldName = 'VLR_A_PAGAR'
      Origin = 'VLR_A_PAGAR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_MOV_CX_DIARIOVLR_SALDO_DIA: TBCDField
      FieldName = 'VLR_SALDO_DIA'
      Origin = 'VLR_SALDO_DIA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_MOV_CX_DIARIOVLR_SALDO_ACUMULADO: TBCDField
      FieldName = 'VLR_SALDO_ACUMULADO'
      Origin = 'VLR_SALDO_ACUMULADO'
      Precision = 18
      Size = 2
    end
  end
  object frxdbRelMovCxDiario: TfrxDBDataset
    UserName = 'frxDBDatasetREL_MOV_CX_DIARIO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'EMPRESA=EMPRESA'
      'DATA_VCTO=DATA_VCTO'
      'VLR_RECEBER=VLR_RECEBER'
      'VLR_CH_EMITIDO=VLR_CH_EMITIDO'
      'VLR_A_PAGAR=VLR_A_PAGAR'
      'VLR_SALDO_DIA=VLR_SALDO_DIA'
      'VLR_SALDO_ACUMULADO=VLR_SALDO_ACUMULADO')
    DataSet = fdqryREL_MOV_CX_DIARIO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 391
    Top = 130
  end
  object frxREL_SALDO_DIARIO: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43154.596274224540000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '    '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinhaCaixa.Color := $00EBEBEB'
      '  else'
      '   mmoLinhaCaixa.Color := clWhite;'
      ''
      
        '  mmSaldoAcumulado.Text := mmAcumulado.Text;                    ' +
        '                                                                ' +
        '        '
      'end;'
      '                    '
      'begin'
      ''
      'end.')
    ShowProgress = False
    Left = 391
    Top = 177
    Datasets = <
      item
        DataSet = frxdbRelMovCxDiario
        DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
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
        Name = 'vSaldoInicial'
        Value = ''
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelSaldoContas: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object Movimento_Caixa: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.496072760000000000
        Top = 241.889920000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbRelMovCxDiario
        DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
        RowCount = 0
        object mmoLinhaCaixa: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.496072760000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 2.377952760000028000
          Width = 112.409710000000000000
          Height = 18.338590000000000000
          DataField = 'DATA_VCTO'
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_MOV_CX_DIARIO."DATA_VCTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 112.000000000000000000
          Top = 2.377952760000028000
          Width = 128.503937010000000000
          Height = 18.338590000000000000
          DataField = 'VLR_RECEBER'
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_MOV_CX_DIARIO."VLR_RECEBER"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmSaldoDia: TfrxMemoView
          AllowVectorExport = True
          Left = 498.724800000000000000
          Top = 2.377952759999999000
          Width = 128.503937010000000000
          Height = 18.338590000000000000
          DataField = 'VLR_SALDO_DIA'
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_MOV_CX_DIARIO."VLR_SALDO_DIA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 241.000000000000000000
          Top = 2.377952760000028000
          Width = 128.503937010000000000
          Height = 18.338590000000000000
          DataField = 'VLR_CH_EMITIDO'
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_MOV_CX_DIARIO."VLR_CH_EMITIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 370.000000000000000000
          Top = 2.377952760000028000
          Width = 128.503937010000000000
          Height = 18.338590000000000000
          DataField = 'VLR_A_PAGAR'
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_MOV_CX_DIARIO."VLR_A_PAGAR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmAcumulado: TfrxMemoView
          AllowVectorExport = True
          Left = 627.402062990000000000
          Top = 2.377952759999999000
          Width = 128.503937010000000000
          Height = 18.338590000000000000
          DataField = 'VLR_SALDO_ACUMULADO'
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_MOV_CX_DIARIO."VLR_SALDO_ACUMULADO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 374.173470000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 200.315090000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 112.724490000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000001000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Top = 38.015770000000010000
          Width = 491.338900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Top = 68.031540000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 153.519790000000000000
          Top = 68.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 64.590600000000000000
          Top = 68.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 502.677721890000000000
          Top = 6.779530000000001000
          Width = 253.228278110000000000
          Height = 74.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 68.031540000000010000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 86.826840000000000000
          Width = 112.409710000000000000
          Height = 25.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 112.000000000000000000
          Top = 86.826840000000000000
          Width = 128.503937010000000000
          Height = 25.897650000000000000
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor a Receber')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 498.724800000000000000
          Top = 86.826840000000000000
          Width = 128.503937010000000000
          Height = 25.897650000000000000
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo do dia')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 241.000000000000000000
          Top = 86.826840000000000000
          Width = 128.503937010000000000
          Height = 25.897650000000000000
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor a Depositar')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 370.000000000000000000
          Top = 86.826840000000000000
          Width = 128.503937010000000000
          Height = 25.897650000000000000
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor a Pagar')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 627.402062990000000000
          Top = 86.826840000000000000
          Width = 128.503937010000000000
          Height = 25.897650000000000000
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Acumulado')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.275602760000000000
        Top = 287.244280000000000000
        Width = 755.906000000000000000
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 112.000000000000000000
          Top = 0.377952759999971000
          Width = 128.503937010000000000
          Height = 25.897650000000000000
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_MOV_CX_DIARIO."VLR_RECEBER">,Movimento_Cai' +
              'xa)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 498.724800000000000000
          Top = 0.377952760000027800
          Width = 128.503937010000000000
          Height = 25.897650000000000000
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_MOV_CX_DIARIO."VLR_SALDO_DIA">,Movimento_C' +
              'aixa)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 241.000000000000000000
          Top = 0.377952759999971000
          Width = 128.503937010000000000
          Height = 25.897650000000000000
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_MOV_CX_DIARIO."VLR_CH_EMITIDO">,Movimento_' +
              'Caixa)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 370.000000000000000000
          Top = 0.377952759999971000
          Width = 128.503937010000000000
          Height = 25.897650000000000000
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_MOV_CX_DIARIO."VLR_A_PAGAR">,Movimento_Cai' +
              'xa)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmSaldoAcumulado: TfrxMemoView
          AllowVectorExport = True
          Left = 627.402062990000000000
          Top = 0.377952760000027800
          Width = 128.503937010000000000
          Height = 25.897650000000000000
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Top = 0.377952759999971000
          Width = 112.409710000000000000
          Height = 25.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Final:')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 25.000000000000000000
        Top = 192.756030000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_MOV_CX_DIARIO."EMPRESA"'
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 312.740487010000000000
          Top = 3.243969999999990000
          Width = 314.488250000000000000
          Height = 18.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Inicial em Contas + Caixa ==>')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmSaldoInicial: TfrxMemoView
          AllowVectorExport = True
          Left = 627.402062990000000000
          Top = 3.243969999999990000
          Width = 128.503937010000000000
          Height = 18.338590000000000000
          DataSet = frxdbRelMovCxDiario
          DataSetName = 'frxDBDatasetREL_MOV_CX_DIARIO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vSaldoInicial]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
end
