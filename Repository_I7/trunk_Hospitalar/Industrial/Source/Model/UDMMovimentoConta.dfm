object DMMovimentoConta: TDMMovimentoConta
  OldCreateOrder = False
  Height = 507
  Width = 814
  object fdtrnsMovimentoConta: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 87
    Top = 33
  end
  object fdqryTB_MOVIMENTO_CONTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovimentoConta
    SQL.Strings = (
      'select '
      '    tb_movimento_conta.mov_empresa,'
      '    tb_movimento_conta.mov_id,'
      '    tb_movimento_conta.mov_conta_debito,'
      '    tb_movimento_conta.mov_conta_credito,'
      '    tb_movimento_conta.mov_dt_emissao,'
      '    tb_movimento_conta.mov_valor,'
      '    tb_movimento_conta.mov_compensado,'
      '    tb_movimento_conta.mov_dt_compensado,'
      '    tb_movimento_conta.mov_dt_agendado,'
      '    tb_movimento_conta.mov_usuario,'
      '    tb_movimento_conta.mov_dt_lancamento,'
      '    tb_movimento_conta.mov_historico,'
      '    tb_movimento_conta.mov_observacao,'
      '    tb_movimento_conta.mov_status,'
      '    tb_movimento_conta.mov_origem,'
      '    tb_movimento_conta.mov_id_origem'
      'from tb_movimento_conta'
      'where '
      '   ('
      '      (tb_movimento_conta.mov_empresa = :mov_empresa)'
      '     and'
      '      (tb_movimento_conta.mov_id = :mov_id)'
      '   )')
    Left = 263
    Top = 105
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
    object fdqryTB_MOVIMENTO_CONTAMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'MOV_DT_EMISSAO'
      Origin = 'MOV_DT_EMISSAO'
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_COMPENSADO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Compensado'
      FieldName = 'MOV_COMPENSADO'
      Origin = 'MOV_COMPENSADO'
      Size = 1
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'MOV_DT_COMPENSADO'
      Origin = 'MOV_DT_COMPENSADO'
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'MOV_DT_AGENDADO'
      Origin = 'MOV_DT_AGENDADO'
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOV_USUARIO'
      Origin = 'MOV_USUARIO'
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'MOV_DT_LANCAMENTO'
      Origin = 'MOV_DT_LANCAMENTO'
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_HISTORICO: TStringField
      DisplayLabel = 'Historico'
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MOV_STATUS'
      Origin = 'MOV_STATUS'
      Size = 1
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MOV_OBSERVACAO'
      Origin = 'MOV_OBSERVACAO'
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOV_ORIGEM'
      Origin = 'MOV_ORIGEM'
      Size = 30
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'MOV_ID_ORIGEM'
      Origin = 'MOV_ID_ORIGEM'
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'MOV_CONTA_DEBITO'
      Origin = 'MOV_CONTA_DEBITO'
    end
    object fdqryTB_MOVIMENTO_CONTAMOV_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'MOV_CONTA_CREDITO'
      Origin = 'MOV_CONTA_CREDITO'
    end
  end
  object fdqryLISTA_MOVIMENTO_CONTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovimentoConta
    SQL.Strings = (
      'select '
      '    tb_movimento_conta.mov_empresa,'
      '    tb_movimento_conta.mov_id,'
      '    tb_movimento_conta.mov_conta_debito,'
      '    tb_movimento_conta.mov_conta_credito,'
      '    tb_movimento_conta.mov_dt_emissao,'
      '    tb_movimento_conta.mov_valor,'
      
        '    (select valor from sp_mov_conta_realizado(:mov_empresa, tb_m' +
        'ovimento_conta.mov_id, tb_movimento_conta.mov_dt_emissao, curren' +
        't_date)) as valor_realizado,'
      '    tb_movimento_conta.mov_compensado,'
      '    tb_movimento_conta.mov_dt_compensado,'
      '    tb_movimento_conta.mov_dt_agendado,'
      '    tb_movimento_conta.mov_usuario,'
      '    tb_movimento_conta.mov_dt_lancamento,'
      '    tb_movimento_conta.mov_historico,'
      '    tb_movimento_conta.mov_observacao,'
      '    tb_movimento_conta.mov_status,'
      '    tb_movimento_conta.mov_origem,'
      '    tb_movimento_conta.mov_id_origem,'
      '    tb_usuario.usu_nome,'
      '    tb_plano_conta_debito.plc_codigo as plc_codigo_db,'
      '    tb_plano_conta_debito.plc_descricao as plc_descricao_db,'
      '    tb_plano_conta_credito.plc_codigo as plc_codigo_cr,'
      '    tb_plano_conta_credito.plc_descricao as plc_descricao_cr'
      'from tb_movimento_conta'
      
        '   left outer join tb_usuario on (tb_movimento_conta.mov_usuario' +
        ' = tb_usuario.usu_id)'
      
        '   left outer join tb_plano_conta tb_plano_conta_debito on (tb_m' +
        'ovimento_conta.mov_conta_debito = tb_plano_conta_debito.plc_id)'
      
        '   left outer join tb_plano_conta tb_plano_conta_credito on (tb_' +
        'movimento_conta.mov_conta_credito = tb_plano_conta_credito.plc_i' +
        'd)'
      'where'
      '   ('
      '      (tb_movimento_conta.mov_empresa = :mov_empresa)'
      '     and'
      '      (tb_movimento_conta.mov_dt_emissao = :mov_dt_emissao)'
      '   )'
      '   order by tb_movimento_conta.mov_id desc')
    Left = 79
    Top = 105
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
    object fdqryLISTA_MOVIMENTO_CONTAMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'MOV_DT_EMISSAO'
      Origin = 'MOV_DT_EMISSAO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_COMPENSADO: TStringField
      DisplayLabel = 'Compensado'
      FieldName = 'MOV_COMPENSADO'
      Origin = 'MOV_COMPENSADO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'MOV_DT_COMPENSADO'
      Origin = 'MOV_DT_COMPENSADO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'MOV_DT_AGENDADO'
      Origin = 'MOV_DT_AGENDADO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOV_USUARIO'
      Origin = 'MOV_USUARIO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'MOV_DT_LANCAMENTO'
      Origin = 'MOV_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MOV_OBSERVACAO'
      Origin = 'MOV_OBSERVACAO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MOV_STATUS'
      Origin = 'MOV_STATUS'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CONTAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOV_ORIGEM'
      Origin = 'MOV_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'MOV_ID_ORIGEM'
      Origin = 'MOV_ID_ORIGEM'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'MOV_CONTA_DEBITO'
      Origin = 'MOV_CONTA_DEBITO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'MOV_CONTA_CREDITO'
      Origin = 'MOV_CONTA_CREDITO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_DB: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Conta D'#233'bito'
      FieldName = 'PLC_CODIGO_DB'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_DB: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Conta D'#233'bito'
      FieldName = 'PLC_DESCRICAO_DB'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_CR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Conta Cr'#233'dito'
      FieldName = 'PLC_CODIGO_CR'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_CR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Conta Cr'#233'dito'
      FieldName = 'PLC_DESCRICAO_CR'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CONTAVALOR_REALIZADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Realizado'
      FieldName = 'VALOR_REALIZADO'
      Origin = 'VALOR_REALIZADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_MOVIMENTO_CONTA: TDataSource
    DataSet = fdqryTB_MOVIMENTO_CONTA
    Left = 263
    Top = 161
  end
  object dsLISTA_MOVIMENTO_CONTA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOVIMENTO_CONTA
    Left = 79
    Top = 161
  end
  object fdqryEXTRATO_CONTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovimentoConta
    SQL.Strings = (
      'select '
      '    tb_movimento_conta.mov_empresa,'
      '    tb_movimento_conta.mov_id,'
      '    tb_movimento_conta.mov_dt_emissao,'
      '    tb_movimento_conta.mov_dt_compensado,'
      
        '    case :mov_conta when tb_movimento_conta.mov_conta_debito the' +
        'n tb_movimento_conta.mov_conta_credito'
      
        '                    when tb_movimento_conta.mov_conta_credito th' +
        'en tb_movimento_conta.mov_conta_debito'
      '                    end as contra_partida,'
      
        '    case :mov_conta when tb_movimento_conta.mov_conta_debito the' +
        'n tb_plano_conta_cred.plc_descricao'
      
        '                    when tb_movimento_conta.mov_conta_credito th' +
        'en tb_plano_conta_deb.plc_descricao'
      '                    end as descricao_contra_partida,'
      '    tb_movimento_conta.mov_historico,'
      
        '    case :mov_conta when tb_movimento_conta.mov_conta_debito the' +
        'n tb_movimento_conta.mov_valor'
      
        '                    when tb_movimento_conta.mov_conta_credito th' +
        'en null'
      '                    end as valor_debito,'
      
        '    case :mov_conta when tb_movimento_conta.mov_conta_debito the' +
        'n null'
      
        '                    when tb_movimento_conta.mov_conta_credito th' +
        'en tb_movimento_conta.mov_valor'
      '                    end as valor_credito,'
      
        '    (select (saldo_conta) from sp_saldo_conta(tb_movimento_conta' +
        '.mov_empresa, :mov_conta, tb_movimento_conta.mov_dt_compensado, ' +
        'tb_movimento_conta.mov_id)) as SALDO,'
      '    tb_movimento_conta.mov_conta_debito,'
      '    tb_movimento_conta.mov_conta_credito,'
      '    tb_plano_conta_deb.plc_descricao,'
      '    tb_plano_conta_cred.plc_descricao,'
      ''
      ''
      '    tb_movimento_conta.mov_valor,'
      '    tb_movimento_conta.mov_compensado,'
      ''
      '    tb_movimento_conta.mov_usuario,'
      '    tb_movimento_conta.mov_dt_lancamento,'
      '    tb_movimento_conta.mov_origem,'
      '    tb_movimento_conta.mov_id_origem,'
      '    tb_usuario.usu_nome'
      'from tb_movimento_conta'
      
        '   left outer join tb_plano_conta tb_plano_conta_deb on (tb_movi' +
        'mento_conta.mov_conta_debito = tb_plano_conta_deb.plc_id)'
      
        '   left outer join tb_plano_conta tb_plano_conta_cred on (tb_mov' +
        'imento_conta.mov_conta_credito = tb_plano_conta_cred.plc_id)'
      
        '   left outer join tb_usuario on (tb_movimento_conta.mov_usuario' +
        ' = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_movimento_conta.mov_empresa = :mov_empresa)'
      '   and '
      '      (tb_movimento_conta.mov_status = '#39'P'#39')'
      '   and '
      
        '      (tb_movimento_conta.mov_dt_compensado between :data_inicia' +
        'l and :data_final)'
      '   and '
      '      ('
      '         (tb_movimento_conta.mov_conta_debito = :mov_conta)'
      '      or '
      '         (tb_movimento_conta.mov_conta_credito = :mov_conta)'
      '      )'
      '   )'
      
        'order by tb_movimento_conta.mov_dt_compensado, tb_movimento_cont' +
        'a.mov_id')
    Left = 80
    Top = 240
    ParamData = <
      item
        Name = 'MOV_CONTA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryEXTRATO_CONTAMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryEXTRATO_CONTAMOV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryEXTRATO_CONTAMOV_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'MOV_DT_EMISSAO'
      Origin = 'MOV_DT_EMISSAO'
    end
    object fdqryEXTRATO_CONTAMOV_DT_COMPENSADO: TDateField
      DisplayLabel = 'Data'
      FieldName = 'MOV_DT_COMPENSADO'
      Origin = 'MOV_DT_COMPENSADO'
    end
    object fdqryEXTRATO_CONTACONTRA_PARTIDA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta'
      FieldName = 'CONTRA_PARTIDA'
      Origin = 'CONTRA_PARTIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryEXTRATO_CONTADESCRICAO_CONTRA_PARTIDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Contra Partida'
      FieldName = 'DESCRICAO_CONTRA_PARTIDA'
      Origin = 'DESCRICAO_CONTRA_PARTIDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryEXTRATO_CONTAMOV_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryEXTRATO_CONTAVALOR_DEBITO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'D'#233'bito'
      FieldName = 'VALOR_DEBITO'
      Origin = 'VALOR_DEBITO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryEXTRATO_CONTAVALOR_CREDITO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cr'#233'dito'
      FieldName = 'VALOR_CREDITO'
      Origin = 'VALOR_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryEXTRATO_CONTAMOV_CONTA_DEBITO: TIntegerField
      FieldName = 'MOV_CONTA_DEBITO'
      Origin = 'MOV_CONTA_DEBITO'
    end
    object fdqryEXTRATO_CONTAMOV_CONTA_CREDITO: TIntegerField
      FieldName = 'MOV_CONTA_CREDITO'
      Origin = 'MOV_CONTA_CREDITO'
    end
    object fdqryEXTRATO_CONTAPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryEXTRATO_CONTAPLC_DESCRICAO_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_DESCRICAO_1'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryEXTRATO_CONTAMOV_VALOR: TBCDField
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryEXTRATO_CONTAMOV_COMPENSADO: TStringField
      FieldName = 'MOV_COMPENSADO'
      Origin = 'MOV_COMPENSADO'
      Size = 1
    end
    object fdqryEXTRATO_CONTAMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOV_USUARIO'
      Origin = 'MOV_USUARIO'
    end
    object fdqryEXTRATO_CONTAMOV_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'MOV_DT_LANCAMENTO'
      Origin = 'MOV_DT_LANCAMENTO'
    end
    object fdqryEXTRATO_CONTAMOV_ORIGEM: TStringField
      FieldName = 'MOV_ORIGEM'
      Origin = 'MOV_ORIGEM'
      Size = 30
    end
    object fdqryEXTRATO_CONTAMOV_ID_ORIGEM: TIntegerField
      FieldName = 'MOV_ID_ORIGEM'
      Origin = 'MOV_ID_ORIGEM'
    end
    object fdqryEXTRATO_CONTAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryEXTRATO_CONTASALDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Saldo'
      FieldName = 'SALDO'
      Origin = 'SALDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsEXTRATO_CONTA: TDataSource
    DataSet = fdqryEXTRATO_CONTA
    Left = 80
    Top = 296
  end
  object frxEXTRATO_CONTAS: TfrxReport
    Version = '5.3.16'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 42899.458808252310000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '                                             '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      
        'procedure Memo23OnBeforePrint(Sender: TfrxComponent);           ' +
        '           '
      'begin'
      
        '                                                                ' +
        '                            '
      'end;    '
      ''
      ''
      'procedure Memo3OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '                                    '
      'end;'
      ''
      'procedure Memo17OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '                                                                ' +
        '   '
      'end;'
      ''
      'procedure GroupFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin                                           '
      
        '                                                                ' +
        '         '
      'end;'
      ''
      
        'procedure Footer1OnBeforePrint(Sender: TfrxComponent);          ' +
        '  '
      
        'begin                                                           ' +
        '                 '
      'end;'
      ''
      'begin                                                     '
      ''
      'end.')
    Left = 248
    Top = 296
    Datasets = <
      item
        DataSet = frxdbdtstEXTRATO_CONTA
        DataSetName = 'Extrato Conta'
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
      end
      item
        Name = 'vSituacao'
        Value = Null
      end
      item
        Name = 'vDescPeriodo'
        Value = Null
      end
      item
        Name = ' Variav'#233'is Internas'
        Value = Null
      end
      item
        Name = 'vQtdeClientesAtivo'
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
    object RelGerenciamentoPositivacao: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 200.315090000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstEXTRATO_CONTA
        DataSetName = 'Extrato Conta'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          LineSpacing = 3.000000000000000000
          ParentFont = False
        end
        object ExtratoContaMOV_ID: TfrxMemoView
          Left = 0.952380950000000000
          Top = 2.000000000000000000
          Width = 37.795260940000000000
          Height = 15.118120000000000000
          DataField = 'MOV_ID'
          DataSet = frxdbdtstEXTRATO_CONTA
          DataSetName = 'Extrato Conta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Extrato Conta."MOV_ID"]')
          ParentFont = False
        end
        object ExtratoContaMOV_DT_EMISSAO: TfrxMemoView
          Left = 39.692950000000010000
          Top = 2.000000000000000000
          Width = 60.472440940000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstEXTRATO_CONTA
          DataSetName = 'Extrato Conta'
          Memo.UTF8W = (
            '[Extrato Conta."MOV_DT_COMPENSADO"]')
        end
        object ExtratoContaCONTRA_PARTIDA: TfrxMemoView
          Left = 101.606370000000000000
          Top = 2.000000000000000000
          Width = 34.015730940000000000
          Height = 15.118120000000000000
          DataField = 'CONTRA_PARTIDA'
          DataSet = frxdbdtstEXTRATO_CONTA
          DataSetName = 'Extrato Conta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Extrato Conta."CONTRA_PARTIDA"]')
          ParentFont = False
        end
        object ExtratoContaDESCRICAO_CONTRA_PARTIDA: TfrxMemoView
          Left = 138.078404260000000000
          Top = 2.000000000000000000
          Width = 139.670068100000000000
          Height = 15.118120000000000000
          DataField = 'DESCRICAO_CONTRA_PARTIDA'
          DataSet = frxdbdtstEXTRATO_CONTA
          DataSetName = 'Extrato Conta'
          Memo.UTF8W = (
            '[Extrato Conta."DESCRICAO_CONTRA_PARTIDA"]')
        end
        object ExtratoContaMOV_HISTORICO: TfrxMemoView
          Left = 280.141930000000000000
          Top = 2.000000000000000000
          Width = 283.292208100000000000
          Height = 15.118120000000000000
          DataField = 'MOV_HISTORICO'
          DataSet = frxdbdtstEXTRATO_CONTA
          DataSetName = 'Extrato Conta'
          Memo.UTF8W = (
            '[Extrato Conta."MOV_HISTORICO"]')
        end
        object ExtratoContaVALOR_DEBITO: TfrxMemoView
          Left = 563.134199999999900000
          Top = 2.000000000000000000
          Width = 60.135127140000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_DEBITO'
          DataSet = frxdbdtstEXTRATO_CONTA
          DataSetName = 'Extrato Conta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Fill.BackColor = clCream
          HAlign = haRight
          Memo.UTF8W = (
            '[Extrato Conta."VALOR_DEBITO"]')
          ParentFont = False
        end
        object ExtratoContaVALOR_CREDITO: TfrxMemoView
          Left = 624.063390000000000000
          Top = 2.000000000000000000
          Width = 60.135127140000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_CREDITO'
          DataSet = frxdbdtstEXTRATO_CONTA
          DataSetName = 'Extrato Conta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Fill.BackColor = clCream
          HAlign = haRight
          Memo.UTF8W = (
            '[Extrato Conta."VALOR_CREDITO"]')
          ParentFont = False
        end
        object ExtratoContaSALDO: TfrxMemoView
          Left = 685.079160000000000000
          Top = 2.000000000000000000
          Width = 67.694187140000000000
          Height = 15.118120000000000000
          DataField = 'SALDO'
          DataSet = frxdbdtstEXTRATO_CONTA
          DataSetName = 'Extrato Conta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Fill.BackColor = clCream
          HAlign = haRight
          Memo.UTF8W = (
            '[Extrato Conta."SALDO"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897632910000000000
        Top = 325.039580000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Top = 1.889763780000010000
          Width = 419.527830000000000000
          Height = 15.118120000000000000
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
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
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
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 241.889920000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo1: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 2.559060000000000000
          Top = 3.779529999999994000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 446.764070000000000000
          Top = 3.779529999999994000
          Width = 90.371367140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<Extrato Conta."VALOR_DEBITO">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 619.842920000000000000
          Top = 3.779529999999994000
          Width = 90.371367140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<Extrato Conta."VALOR_CREDITO">,MasterData1)]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 385.732530000000000000
          Top = 3.779529999999994000
          Width = 60.135127140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'D'#233'bito:')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 559.370440000000000000
          Top = 3.779529999999994000
          Width = 60.135127140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Cr'#233'dito:')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 122.456714880000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Extrato de Plano de Contas')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Top = 32.252010000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
          Left = 153.740260000000000000
          Top = 32.252053940000010000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo30: TfrxMemoView
          Left = 1.779530000000000000
          Top = 101.543294880000000000
          Width = 748.346940000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 0.952380950000000000
          Top = 103.252010000000000000
          Width = 37.795260940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 138.078404260000000000
          Top = 103.118149290000000000
          Width = 135.890538100000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Contra Partida')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 391.850650000000000000
          Width = 359.055350000000000000
          Height = 68.031540000000000000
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
        object Memo8: TfrxMemoView
          Top = 78.047310000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo2: TfrxMemoView
          Left = 685.079160000000000000
          Top = 103.488250000000000000
          Width = 67.694187140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Per'#237'odo')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 563.134200000000000000
          Top = 103.252010000000000000
          Width = 60.135127140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'D'#233'bito')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 624.063390000000000000
          Top = 103.252010000000000000
          Width = 60.135127140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Cr'#233'dito')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 39.692950000000010000
          Top = 103.370130000000000000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Data')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 101.606370000000000000
          Top = 103.149660000000000000
          Width = 34.015730940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Conta')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 280.141930000000000000
          Top = 103.370130000000000000
          Width = 283.292208100000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Hit'#243'rico')
          ParentFont = False
        end
        object vDescPeriodo: TfrxMemoView
          Top = 55.370130000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescPeriodo]')
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstEXTRATO_CONTA: TfrxDBDataset
    UserName = 'Extrato Conta'
    CloseDataSource = False
    FieldAliases.Strings = (
      'MOV_EMPRESA=MOV_EMPRESA'
      'MOV_ID=MOV_ID'
      'MOV_DT_EMISSAO=MOV_DT_EMISSAO'
      'MOV_DT_COMPENSADO=MOV_DT_COMPENSADO'
      'CONTRA_PARTIDA=CONTRA_PARTIDA'
      'DESCRICAO_CONTRA_PARTIDA=DESCRICAO_CONTRA_PARTIDA'
      'MOV_HISTORICO=MOV_HISTORICO'
      'VALOR_DEBITO=VALOR_DEBITO'
      'VALOR_CREDITO=VALOR_CREDITO'
      'MOV_CONTA_DEBITO=MOV_CONTA_DEBITO'
      'MOV_CONTA_CREDITO=MOV_CONTA_CREDITO'
      'PLC_DESCRICAO=PLC_DESCRICAO'
      'PLC_DESCRICAO_1=PLC_DESCRICAO_1'
      'MOV_VALOR=MOV_VALOR'
      'MOV_COMPENSADO=MOV_COMPENSADO'
      'MOV_USUARIO=MOV_USUARIO'
      'MOV_DT_LANCAMENTO=MOV_DT_LANCAMENTO'
      'MOV_ORIGEM=MOV_ORIGEM'
      'MOV_ID_ORIGEM=MOV_ID_ORIGEM'
      'USU_NOME=USU_NOME'
      'SALDO=SALDO')
    DataSet = fdqryEXTRATO_CONTA
    BCDToCurrency = False
    Left = 248
    Top = 240
  end
  object fdqryLISTA_MOV_CONTA_REALIZADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovimentoConta
    SQL.Strings = (
      'select '
      '    tb_mov_conta_realizado.movr_empresa,'
      '    tb_mov_conta_realizado.movr_movimento_conta,'
      '    tb_mov_conta_realizado.movr_sequencia,'
      '    tb_mov_conta_realizado.movr_plano_contas,'
      '    tb_mov_conta_realizado.movr_dt_emissao,'
      '    tb_mov_conta_realizado.movr_valor,'
      '    tb_mov_conta_realizado.movr_usuario,'
      '    tb_mov_conta_realizado.movr_dt_lancamento,'
      '    tb_mov_conta_realizado.movr_origem,'
      '    tb_mov_conta_realizado.movr_id_origem,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_plano_conta.plc_tipo_conta'
      'from tb_mov_conta_realizado'
      
        '   left outer join tb_plano_conta on (tb_mov_conta_realizado.mov' +
        'r_plano_contas = tb_plano_conta.plc_id)'
      'where '
      '   ('
      '      (tb_mov_conta_realizado.movr_empresa = :movr_empresa)'
      '   and '
      
        '      (tb_mov_conta_realizado.movr_movimento_conta = :movr_movim' +
        'ento_conta)'
      '   )'
      'order by tb_mov_conta_realizado.movr_sequencia')
    Left = 504
    Top = 106
    ParamData = <
      item
        Name = 'MOVR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOVR_MOVIMENTO_CONTA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_EMPRESA: TIntegerField
      FieldName = 'MOVR_EMPRESA'
      Origin = 'MOVR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_MOVIMENTO_CONTA: TIntegerField
      DisplayLabel = 'Mov. Conta'
      FieldName = 'MOVR_MOVIMENTO_CONTA'
      Origin = 'MOVR_MOVIMENTO_CONTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'MOVR_SEQUENCIA'
      Origin = 'MOVR_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'MOVR_PLANO_CONTAS'
      Origin = 'MOVR_PLANO_CONTAS'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'MOVR_DT_EMISSAO'
      Origin = 'MOVR_DT_EMISSAO'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_VALOR: TBCDField
      DisplayLabel = 'Valor '
      FieldName = 'MOVR_VALOR'
      Origin = 'MOVR_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOVR_USUARIO'
      Origin = 'MOVR_USUARIO'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'MOVR_DT_LANCAMENTO'
      Origin = 'MOVR_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOVR_ORIGEM'
      Origin = 'MOVR_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'MOVR_ID_ORIGEM'
      Origin = 'MOVR_ID_ORIGEM'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano Conta'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOPLC_TIPO_CONTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'PLC_TIPO_CONTA'
      Origin = 'PLC_TIPO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object dsLISTA_MOV_CONTA_REALIZADO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOV_CONTA_REALIZADO
    Left = 504
    Top = 159
  end
end
