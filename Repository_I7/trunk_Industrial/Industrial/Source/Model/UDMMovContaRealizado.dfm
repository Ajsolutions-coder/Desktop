object DMMovContaRealizado: TDMMovContaRealizado
  OldCreateOrder = False
  Height = 437
  Width = 1083
  object fdtrnsMovContaRealizado: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 123
    Top = 32
  end
  object fdqryLISTA_MOV_CONTA_REALIZADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovContaRealizado
    SQL.Strings = (
      'select '
      '    tb_mov_conta_realizado.movr_empresa,'
      '    tb_mov_conta_realizado.movr_movimento_conta,'
      '    tb_mov_conta_realizado.movr_sequencia,'
      '    tb_mov_conta_realizado.movr_plano_contas,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_mov_conta_realizado.movr_dt_emissao,'
      '    tb_mov_conta_realizado.movr_tipo,'
      '    tb_mov_conta_realizado.movr_valor,'
      
        '    case tb_mov_conta_realizado.movr_tipo when '#39'D'#39' then tb_mov_c' +
        'onta_realizado.movr_valor * -1'
      
        '                                          when '#39'R'#39' then tb_mov_c' +
        'onta_realizado.movr_valor'
      '    end as valor,'
      
        '    case tb_mov_conta_realizado.movr_tipo when '#39'D'#39' then '#39'DESPESA' +
        'S'#39
      
        '                                          when '#39'R'#39' then '#39'RECEITA' +
        'S'#39
      '    end as movr_tipo_mov,'
      '    tb_mov_conta_realizado.movr_usuario,'
      '    tb_mov_conta_realizado.movr_dt_lancamento,'
      '    tb_mov_conta_realizado.movr_origem,'
      '    tb_mov_conta_realizado.movr_id_origem,'
      '    tb_mov_conta_realizado.movr_doc_origem,'
      '    tb_mov_conta_realizado.movr_doc_id_origem,'
      '    tb_mov_conta_realizado.movr_historico,'
      
        '    lpad(tb_mov_conta_realizado.movr_plano_contas, 4, '#39'0'#39') as mo' +
        'vr_plano_contas_rel,'
      
        '    '#39'Plano de Contas ==> '#39' || lpad(tb_mov_conta_realizado.movr_p' +
        'lano_contas, 4, '#39'0'#39')  || '#39' '#39' || tb_plano_conta.plc_descricao as ' +
        'Agrupar,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_id'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_id'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then tb_movimento_caixa.mov_id'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then tb_conta_bancaria_mov.cbcm_id'
      '    end as cod_doc,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_documento'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_documento'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then '#39'MOV.CX: '#39' || tb_movimento_caixa.mov_id'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then '#39'MOV.BANC: '#39' ||tb_conta_bancaria_mov.cbcm_id'
      
        '                                                when '#39'VENDA'#39' the' +
        'n '#39'VENDA: '#39' || tb_pedido_venda.pev_id'
      '    end as documento,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_fornecedor'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_cliente'
      
        '                                                when '#39'VENDA'#39' the' +
        'n cliente_venda.cli_id'
      '    end as cod_pessoa,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_fornecedor.for_rsocial_nome'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_cliente.cli_rsocial_nome'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then tb_movimento_caixa.mov_historico'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then '#39'CONTA: '#39' || tb_conta_bancaria_mov.cbcm_numero_conta || '#39 +
        ', '#39' || tb_conta_bancaria_mov.cbcm_historico'
      
        '                                                when '#39'VENDA'#39' the' +
        'n cliente_venda.cli_rsocial_nome'
      '    end as rsocial_nome,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_dt_vencimento'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_dt_vencimento'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then tb_movimento_caixa.mov_dt_agendado'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then tb_conta_bancaria_mov.cbcm_dt_agendado'
      
        '                                                when '#39'VENDA'#39' the' +
        'n tb_recebimento.rec_dt_vencimento'
      '    end as dt_vencimento,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_dt_emissao'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_dt_emissao'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then tb_movimento_caixa.mov_dt_emissao'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then tb_conta_bancaria_mov.cbcm_dt_emissao'
      
        '                                                when '#39'VENDA'#39' the' +
        'n tb_pedido_venda.pev_dt_emissao'
      '    end as dt_emissao,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        '(case tb_pagamento.pag_sistema when '#39'S'#39' then '#39'SIM'#39
      
        '                                                                ' +
        '                                        else '#39'NAO'#39
      
        '                                                                ' +
        ' end)'
      ''
      
        '                                                when '#39'REC'#39' then ' +
        '(case tb_recebimento.rec_sistema when '#39'S'#39' then '#39'SIM'#39
      
        '                                                                ' +
        '                                          else '#39'NAO'#39
      
        '                                                                ' +
        ' end)'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then (case tb_caixa.cax_sistema when '#39'S'#39' then '#39'SIM'#39
      
        '                                                                ' +
        '                                          else '#39'NAO'#39
      
        '                                                                ' +
        '       end)'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then (case tb_conta_bancaria.cbc_sistema when '#39'S'#39' then '#39'SIM'#39
      
        '                                                                ' +
        '                                                    else '#39'NAO'#39
      
        '                                                                ' +
        '        end)'
      
        '                                                when '#39'VENDA'#39' the' +
        'n (case when tb_pedido_venda.pev_nota_fiscal > 0 then '#39'SIM'#39
      
        '                                                                ' +
        '                                                 else '#39'NAO'#39
      
        '                                                                ' +
        '   end)'
      '    end as mcr_sistema'
      'from tb_mov_conta_realizado'
      
        '   left outer join tb_plano_conta on (tb_mov_conta_realizado.mov' +
        'r_plano_contas = tb_plano_conta.plc_id)'
      
        '   left outer join tb_recebimento on (tb_mov_conta_realizado.mov' +
        'r_empresa = tb_recebimento.rec_empresa) and (tb_mov_conta_realiz' +
        'ado.movr_doc_origem = '#39'REC'#39') and (tb_mov_conta_realizado.movr_do' +
        'c_id_origem = tb_recebimento.rec_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_cliente = t' +
        'b_cliente.cli_id)'
      
        '   left outer join tb_pagamento on (tb_mov_conta_realizado.movr_' +
        'empresa = tb_pagamento.pag_empresa) and (tb_mov_conta_realizado.' +
        'movr_doc_origem = '#39'PAG'#39') and (tb_mov_conta_realizado.movr_doc_id' +
        '_origem = tb_pagamento.pag_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)'
      
        '   left outer join tb_movimento_caixa on (tb_mov_conta_realizado' +
        '.movr_empresa = tb_movimento_caixa.mov_empresa) and (tb_mov_cont' +
        'a_realizado.movr_doc_origem = '#39'MOV.CAIXA'#39') and (tb_mov_conta_rea' +
        'lizado.movr_doc_id_origem = tb_movimento_caixa.mov_id)'
      
        '   left outer join tb_caixa on (tb_movimento_caixa.mov_caixa = t' +
        'b_caixa.cax_id)'
      
        '   left outer join tb_conta_bancaria_mov on (tb_mov_conta_realiz' +
        'ado.movr_empresa = tb_conta_bancaria_mov.cbcm_empresa) and (tb_m' +
        'ov_conta_realizado.movr_doc_origem = '#39'TRANS.BANC'#39') and (tb_mov_c' +
        'onta_realizado.movr_doc_id_origem = tb_conta_bancaria_mov.cbcm_i' +
        'd)'
      
        '   left outer join tb_conta_bancaria on (tb_conta_bancaria_mov.c' +
        'bcm_banco = tb_conta_bancaria.cbc_banco) and (tb_conta_bancaria_' +
        'mov.cbcm_banco_agencia = tb_conta_bancaria.cbc_banco_agencia) an' +
        'd (tb_conta_bancaria_mov.cbcm_numero_conta = tb_conta_bancaria.c' +
        'bc_numero_conta)'
      
        '   left outer join tb_pedido_venda on (tb_mov_conta_realizado.mo' +
        'vr_empresa = tb_pedido_venda.pev_empresa) and (tb_mov_conta_real' +
        'izado.movr_doc_origem = '#39'VENDA'#39') and (tb_mov_conta_realizado.mov' +
        'r_doc_id_origem = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_cliente cliente_venda on (tb_pedido_venda.' +
        'pev_cliente = cliente_venda.cli_id)'
      'where'
      '   ('
      '      (tb_mov_conta_realizado.movr_empresa = :movr_empresa)'
      '   and '
      
        '      (tb_mov_conta_realizado.movr_dt_emissao between :data_inic' +
        'ial and :data_final)'
      '   )'
      
        'order by tb_mov_conta_realizado.movr_tipo, tb_mov_conta_realizad' +
        'o.movr_plano_contas, tb_mov_conta_realizado.movr_dt_emissao')
    Left = 123
    Top = 104
    ParamData = <
      item
        Name = 'MOVR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
      FieldName = 'MOVR_PLANO_CONTAS'
      Origin = 'MOVR_PLANO_CONTAS'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Movimento'
      FieldName = 'MOVR_DT_EMISSAO'
      Origin = 'MOVR_DT_EMISSAO'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_VALOR: TBCDField
      DisplayLabel = 'Valor Movimento'
      FieldName = 'MOVR_VALOR'
      Origin = 'MOVR_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_USUARIO: TIntegerField
      FieldName = 'MOVR_USUARIO'
      Origin = 'MOVR_USUARIO'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_DT_LANCAMENTO: TSQLTimeStampField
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
      DisplayLabel = 'Id. Origem'
      FieldName = 'MOVR_ID_ORIGEM'
      Origin = 'MOVR_ID_ORIGEM'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_DOC_ORIGEM: TStringField
      DisplayLabel = 'Doc. Origem'
      FieldName = 'MOVR_DOC_ORIGEM'
      Origin = 'MOVR_DOC_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_DOC_ID_ORIGEM: TIntegerField
      DisplayLabel = 'Id. Doc. Origem'
      FieldName = 'MOVR_DOC_ID_ORIGEM'
      Origin = 'MOVR_DOC_ID_ORIGEM'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_HISTORICO: TStringField
      DisplayLabel = 'Historico'
      FieldName = 'MOVR_HISTORICO'
      Origin = 'MOVR_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOCOD_DOC: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Doc'
      FieldName = 'COD_DOC'
      Origin = 'COD_DOC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_CONTA_REALIZADODOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Documento'
      FieldName = 'DOCUMENTO'
      Origin = 'DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOCOD_PESSOA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cod. Pessoa'
      FieldName = 'COD_PESSOA'
      Origin = 'COD_PESSOA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_CONTA_REALIZADORSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome / Historico'
      FieldName = 'RSOCIAL_NOME'
      Origin = 'RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOAGRUPAR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Agrupar'
      FieldName = 'AGRUPAR'
      Origin = 'AGRUPAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 105
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'MOVR_TIPO'
      Origin = 'MOVR_TIPO'
      Size = 1
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOVALOR: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor '
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_TIPO_MOV: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MOVR_TIPO_MOV'
      Origin = 'MOVR_TIPO_MOV'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryLISTA_MOV_CONTA_REALIZADODT_VENCIMENTO: TDateField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'DT_VENCIMENTO'
      Origin = 'DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_CONTA_REALIZADODT_EMISSAO: TDateField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'DT_EMISSAO'
      Origin = 'DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMCR_SISTEMA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'MCR_SISTEMA'
      Origin = 'MCR_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_PLANO_CONTAS_REL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MOVR_PLANO_CONTAS_REL'
      Origin = 'MOVR_PLANO_CONTAS_REL'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
  end
  object dsLISTA_MOV_CONTA_REALIZADO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOV_CONTA_REALIZADO
    Left = 123
    Top = 153
  end
  object frxdbSALDO_PLANO_CONTAS_ANALITICO: TfrxDBDataset
    UserName = 'frxDBMOVCONTASREALIZADO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'MOVR_EMPRESA=MOVR_EMPRESA'
      'MOVR_MOVIMENTO_CONTA=MOVR_MOVIMENTO_CONTA'
      'MOVR_SEQUENCIA=MOVR_SEQUENCIA'
      'MOVR_PLANO_CONTAS=MOVR_PLANO_CONTAS'
      'PLC_CODIGO=PLC_CODIGO'
      'PLC_DESCRICAO=PLC_DESCRICAO'
      'MOVR_DT_EMISSAO=MOVR_DT_EMISSAO'
      'MOVR_VALOR=MOVR_VALOR'
      'MOVR_USUARIO=MOVR_USUARIO'
      'MOVR_DT_LANCAMENTO=MOVR_DT_LANCAMENTO'
      'MOVR_ORIGEM=MOVR_ORIGEM'
      'MOVR_ID_ORIGEM=MOVR_ID_ORIGEM'
      'MOVR_DOC_ORIGEM=MOVR_DOC_ORIGEM'
      'MOVR_DOC_ID_ORIGEM=MOVR_DOC_ID_ORIGEM'
      'MOVR_HISTORICO=MOVR_HISTORICO'
      'COD_DOC=COD_DOC'
      'DOCUMENTO=DOCUMENTO'
      'COD_PESSOA=COD_PESSOA'
      'RSOCIAL_NOME=RSOCIAL_NOME'
      'AGRUPAR=AGRUPAR'
      'MOVR_TIPO=MOVR_TIPO'
      'VALOR=VALOR'
      'MOVR_TIPO_MOV=MOVR_TIPO_MOV'
      'DT_VENCIMENTO=DT_VENCIMENTO'
      'DT_EMISSAO=DT_EMISSAO'
      'MCR_SISTEMA=MCR_SISTEMA'
      'MOVR_PLANO_CONTAS_REL=MOVR_PLANO_CONTAS_REL')
    DataSet = fdqryLISTA_MOV_CONTA_REALIZADO
    BCDToCurrency = False
    Left = 357
    Top = 104
  end
  object frxSALDO_PLANO_CONTAS_ANALITICO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43106.380242465300000000
    ReportOptions.LastChange = 43186.421884687500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MovimentoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      
        'procedure GrupoTipoMovimentoOnBeforePrint(Sender: TfrxComponent)' +
        ';'
      'begin'
      '  mmTipoMov.Color := $00EBEBEB'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 357
    Top = 153
    Datasets = <
      item
        DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
        DataSetName = 'frxDBMOVCONTASREALIZADO'
      end>
    Variables = <
      item
        Name = ' Variaveis'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelPlanoContasRealizado: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object Movimento: TfrxMasterData
        FillType = ftBrush
        Height = 22.677165350000000000
        Top = 268.346630000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'MovimentoOnBeforePrint'
        DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
        DataSetName = 'frxDBMOVCONTASREALIZADO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 22.677165350000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          LineSpacing = 3.000000000000000000
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBMOVCONTASREALIZADODOCUMENTO: TfrxMemoView
          Left = 1.779530000000000000
          Top = 1.960419999999999000
          Width = 102.047270940000000000
          Height = 18.897650000000000000
          DataField = 'DOCUMENTO'
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBMOVCONTASREALIZADO."DOCUMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 105.605924260000000000
          Top = 1.960419999999999000
          Width = 225.259842520000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[<frxDBMOVCONTASREALIZADO."RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBMOVCONTASREALIZADOMOVR_DT_EMISSAO: TfrxMemoView
          Left = 418.000000000000000000
          Top = 1.960419999999999000
          Width = 52.576067140000000000
          Height = 18.897650000000000000
          DataField = 'DT_EMISSAO'
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMOVCONTASREALIZADO."DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBMOVCONTASREALIZADOVALOR: TfrxMemoView
          Left = 611.079160000000000000
          Top = 1.960419999999999000
          Width = 105.387137140000000000
          Height = 18.897650000000000000
          DataField = 'VALOR'
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBMOVCONTASREALIZADO."VALOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 333.000000000000000000
          Top = 1.960419999999999000
          Width = 83.149620940000000000
          Height = 18.897650000000000000
          DataField = 'MOVR_TIPO_MOV'
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBMOVCONTASREALIZADO."MOVR_TIPO_MOV"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 473.000000000000000000
          Top = 1.653369999999995000
          Width = 52.576067140000000000
          Height = 18.897650000000000000
          DataField = 'DT_VENCIMENTO'
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMOVCONTASREALIZADO."DT_VENCIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 528.000000000000000000
          Top = 1.653369999999995000
          Width = 52.576067140000000000
          Height = 18.897650000000000000
          DataField = 'MOVR_DT_EMISSAO'
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMOVCONTASREALIZADO."MOVR_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 583.000000000000000000
          Top = 1.653369999999995000
          Width = 26.119357140000000000
          Height = 18.897650000000000000
          DataField = 'MCR_SISTEMA'
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMOVCONTASREALIZADO."MCR_SISTEMA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897632910000000000
        Top = 487.559370000000000000
        Width = 718.110700000000000000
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
          Left = 642.520100000000000000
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
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 99.779534880000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo23: TfrxMemoView
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Plano de Contas Realizado Anal'#237'tico')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 1.779530000000000000
          Top = 55.252010000000000000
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
          Top = 55.252053939999990000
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
          Align = baBottom
          Top = 80.881884880000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Align = baBottom
          Left = 1.779530000000000000
          Top = 80.881894640000000000
          Width = 102.047270940000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Documento')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Align = baBottom
          Left = 105.605924260000000000
          Top = 80.881894640000000000
          Width = 225.259842519685000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nome / Hist'#243'rico')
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
          Left = 1.779530000000000000
          Top = 30.133890000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo2: TfrxMemoView
          Align = baBottom
          Left = 611.079160000000000000
          Top = 80.881894640000000000
          Width = 105.387137140000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Align = baBottom
          Left = 418.000000000000000000
          Top = 80.881894640000000000
          Width = 52.576067140000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Inclus'#227'o')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          Left = 333.000000000000000000
          Top = 80.881894640000000000
          Width = 83.149620940000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Tipo Doc.')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Align = baBottom
          Left = 473.000000000000000000
          Top = 80.881894640000000000
          Width = 52.576067140000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Vcto')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Align = baBottom
          Left = 528.000000000000000000
          Top = 80.881894640000000000
          Width = 52.576067140000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Pagamento')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Align = baBottom
          Left = 583.000000000000000000
          Top = 80.881894640000000000
          Width = 26.119357140000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
      end
      object GrupoMovimento: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677165350000000000
        Top = 222.992270000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBMOVCONTASREALIZADO."AGRUPAR"'
        object frxDBMOVCONTASREALIZADOAGRUPAR: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 22.677165350000000000
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[<frxDBMOVCONTASREALIZADO."AGRUPAR">]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GrupoTipoMovimento: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 177.637910000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'GrupoTipoMovimentoOnBeforePrint'
        Condition = 'frxDBMOVCONTASREALIZADO."MOVR_TIPO"'
        object mmTipoMov: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            'Tipo Movimento: [frxDBMOVCONTASREALIZADO."MOVR_TIPO_MOV"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object SomatorioGrupoMovimento: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 313.700990000000000000
        Width = 718.110700000000000000
        object Memo11: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 269.764997140000000000
          Top = 1.299010000000010000
          Width = 339.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total de [COUNT(Movimento)] movimento(s)')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 611.079160000000000000
          Top = 1.299010000000010000
          Width = 105.387137140000000000
          Height = 18.897650000000000000
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBMOVCONTASREALIZADO."VALOR">,Movimento)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677165350000000000
        Top = 442.205010000000000000
        Width = 718.110700000000000000
        object Memo16: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 269.764997140000000000
          Top = 1.133858270000019000
          Width = 339.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral de [COUNT(Movimento)] movimento(s)')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 611.079160000000000000
          Top = 1.133858270000019000
          Width = 105.387137140000000000
          Height = 18.897650000000000000
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBMOVCONTASREALIZADO."VALOR">,Movimento)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object SomatorioGrupoTipoMovimento: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677165354330700000
        Top = 359.055350000000000000
        Width = 718.110700000000000000
        object Memo13: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 22.677165354330700000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 269.764997140000000000
          Top = 1.133858270000019000
          Width = 339.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'SubTotal de [COUNT(Movimento)] movimento(s)')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 611.079160000000000000
          Top = 1.133858270000019000
          Width = 105.387137140000000000
          Height = 18.897650000000000000
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBMOVCONTASREALIZADO."VALOR">,Movimento)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqrySALDO_PLANO_CONTAS_REALIZADO: TFDQuery
    Connection = DMBase.fdconBase
    FetchOptions.AssignedValues = [evRowsetSize]
    FetchOptions.RowsetSize = 10
    SQL.Strings = (
      'select'
      '       sp_plano_contas_realizado.conta_id,'
      '       sp_plano_contas_realizado.conta_codigo,'
      '       sp_plano_contas_realizado.conta_desc,'
      '       sp_plano_contas_realizado.conta_pai,'
      '       sp_plano_contas_realizado.conta_tipo,'
      '       sp_plano_contas_realizado.conta_valor,'
      
        '       (sp_plano_contas_realizado.conta_codigo || '#39'             ' +
        '                    '#39' || sp_plano_contas_realizado.conta_desc) a' +
        's descricao'
      'from sp_plano_contas_realizado(:empresa, :dt_inicial, :dt_final)'
      
        'order by sp_plano_contas_realizado.conta_codigo, sp_plano_contas' +
        '_realizado.conta_id')
    Left = 123
    Top = 208
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      DisplayLabel = 'Id.'
      FieldName = 'CONTA_ID'
      Origin = 'CONTA_ID'
    end
    object StringField1: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CONTA_CODIGO'
      Origin = 'CONTA_CODIGO'
      Size = 30
    end
    object StringField2: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CONTA_DESC'
      Origin = 'CONTA_DESC'
      Size = 80
    end
    object StringField3: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CONTA_TIPO'
      Origin = 'CONTA_TIPO'
      Size = 1
    end
    object StringField4: TStringField
      DisplayLabel = 'Pai'
      FieldName = 'CONTA_PAI'
      Origin = 'CONTA_PAI'
      Size = 30
    end
    object StringField5: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 118
    end
    object fdqrySALDO_PLANO_CONTAS_REALIZADOCONTA_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CONTA_VALOR'
      Origin = 'CONTA_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsSALDO_PLNO_CONTAS_REALIZADO: TDataSource
    AutoEdit = False
    DataSet = fdqrySALDO_PLANO_CONTAS_REALIZADO
    Left = 123
    Top = 257
  end
  object frxdbdtstSALDO_PLANO_CONTAS_REALIZADO: TfrxDBDataset
    UserName = 'frxDBSALDO_PLANO_CONTAS_REALIZADO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CONTA_ID=CONTA_ID'
      'CONTA_CODIGO=CONTA_CODIGO'
      'CONTA_DESC=CONTA_DESC'
      'CONTA_TIPO=CONTA_TIPO'
      'CONTA_PAI=CONTA_PAI'
      'DESCRICAO=DESCRICAO'
      'CONTA_VALOR=CONTA_VALOR')
    DataSet = fdqrySALDO_PLANO_CONTAS_REALIZADO
    BCDToCurrency = False
    Left = 357
    Top = 208
  end
  object frxSALDO_PLANO_CONTAS_REALIZADO: TfrxReport
    Version = '5.3.16'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 43186.426802951390000000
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
    Left = 357
    Top = 257
    Datasets = <
      item
        DataSet = frxdbdtstSALDO_PLANO_CONTAS_REALIZADO
        DataSetName = 'frxDBSALDO_PLANO_CONTAS_REALIZADO'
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
    object RelSaldoPlanoContasRealizado: TfrxReportPage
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
        Top = 177.637910000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstSALDO_PLANO_CONTAS_REALIZADO
        DataSetName = 'frxDBSALDO_PLANO_CONTAS_REALIZADO'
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
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 67.952380950000000000
          Top = 1.889763780000010000
          Width = 574.316018100000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstSALDO_PLANO_CONTAS_REALIZADO
          DataSetName = 'frxDBSALDO_PLANO_CONTAS_REALIZADO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBSALDO_PLANO_CONTAS_REALIZADO."DESCRICAO"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 652.079160000000000000
          Top = 2.000000000000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBSALDO_PLANO_CONTAS_REALIZADO."CONTA_VALOR"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 3.779530000000000000
          Top = 2.779529999999994000
          Width = 60.299938100000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstSALDO_PLANO_CONTAS_REALIZADO
          DataSetName = 'frxDBSALDO_PLANO_CONTAS_REALIZADO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBSALDO_PLANO_CONTAS_REALIZADO."CONTA_ID"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897632910000000000
        Top = 302.362400000000000000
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
        Top = 219.212740000000000000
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
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 99.779534880000000000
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
            'Saldo do Plano de Contas Realizado')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 1.779530000000000000
          Top = 55.252010000000000000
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
          Left = 157.519790000000000000
          Top = 55.252053939999990000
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
          Top = 79.543294880000000000
          Width = 752.126470000000000000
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
          Left = 67.952380950000000000
          Top = 81.252010000000000000
          Width = 49.133850940000000000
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
          Left = 178.605924260000000000
          Top = 81.118149290000000000
          Width = 460.930118100001000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o da Conta')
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
          Left = 1.779530000000000000
          Top = 30.133890000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo2: TfrxMemoView
          Left = 652.079160000000000000
          Top = 81.488250000000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor     ')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 3.779530000000000000
          Top = 81.370130000000000000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Reduzido')
          ParentFont = False
        end
      end
    end
  end
  object frxSALDO_PLANO_CONTAS_SINTETICO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43106.380242465300000000
    ReportOptions.LastChange = 43187.700218969900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      ''
      'begin'
      ''
      'end.')
    Left = 357
    Top = 355
    Datasets = <
      item
        DataSet = frxdbSALDO_PLANO_CONTAS_SINTETICO
        DataSetName = 'frxDBSALDO_PLANO_CONTAS_SINTETICO'
      end>
    Variables = <
      item
        Name = ' Variaveis'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelPlanoContasRealizado: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object Movimento: TfrxMasterData
        FillType = ftBrush
        Top = 200.315090000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'MovimentoOnBeforePrint'
        DataSet = frxdbSALDO_PLANO_CONTAS_SINTETICO
        DataSetName = 'frxDBSALDO_PLANO_CONTAS_SINTETICO'
        RowCount = 0
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897632910000000000
        Top = 351.496290000000000000
        Width = 718.110700000000000000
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
          Left = 642.520100000000000000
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
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 99.779534880000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo23: TfrxMemoView
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Plano de Contas Realizado Anal'#237'tico')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 1.779530000000000000
          Top = 55.252010000000000000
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
          Top = 55.252053939999990000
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
          Align = baBottom
          Top = 80.881884880000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Align = baBottom
          Left = 2.605924260000000000
          Top = 80.881894640000000000
          Width = 507.228820000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Plano de Contas')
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
          Left = 1.779530000000000000
          Top = 30.133890000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo2: TfrxMemoView
          Align = baBottom
          Left = 611.079160000000000000
          Top = 80.881894640000000000
          Width = 105.387137140000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Pago')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Align = baBottom
          Left = 520.764997140000000000
          Top = 80.881894640000000000
          Width = 84.252010000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
        end
      end
      object GrupoMovimento: TfrxGroupHeader
        FillType = ftBrush
        Top = 177.637910000000000000
        Width = 718.110700000000000000
        Condition = '<frxDBSALDO_PLANO_CONTAS_SINTETICO."AGRUPAR">'
      end
      object SomatorioGrupoMovimento: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 222.992270000000000000
        Width = 718.110700000000000000
        object Memo11: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 520.764997140000000000
          Top = 1.299010000000010000
          Width = 84.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[COUNT(Movimento)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 611.079160000000000000
          Top = 1.299010000000010000
          Width = 105.387137140000000000
          Height = 18.897650000000000000
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBSALDO_PLANO_CONTAS_SINTETICO."VALOR">,Movimento)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = -1.000000000000000000
          Top = 1.299010000000010000
          Width = 507.228820000000000000
          Height = 18.897650000000000000
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBSALDO_PLANO_CONTAS_SINTETICO."MOVR_PLANO_CONTAS_REL"] - [f' +
              'rxDBSALDO_PLANO_CONTAS_SINTETICO."PLC_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677165350000000000
        Top = 306.141930000000000000
        Width = 718.110700000000000000
        object Memo16: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 520.764997140000000000
          Top = 1.133858270000019000
          Width = 84.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[COUNT(Movimento)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 611.079160000000000000
          Top = 1.133858270000019000
          Width = 105.387137140000000000
          Height = 18.897650000000000000
          DataSet = frxdbSALDO_PLANO_CONTAS_ANALITICO
          DataSetName = 'frxDBMOVCONTASREALIZADO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBSALDO_PLANO_CONTAS_SINTETICO."VALOR">,Movimento)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 437.000000000000000000
          Top = 1.133858270000019000
          Width = 84.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
      end
    end
  end
  object fdqrySALDO_PLANO_CONTAS_SINTETICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovContaRealizado
    SQL.Strings = (
      'select '
      '    tb_mov_conta_realizado.movr_empresa,'
      '    tb_mov_conta_realizado.movr_movimento_conta,'
      '    tb_mov_conta_realizado.movr_sequencia,'
      '    tb_mov_conta_realizado.movr_plano_contas,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_mov_conta_realizado.movr_dt_emissao,'
      '    tb_mov_conta_realizado.movr_tipo,'
      '    tb_mov_conta_realizado.movr_valor,'
      
        '    case tb_mov_conta_realizado.movr_tipo when '#39'D'#39' then tb_mov_c' +
        'onta_realizado.movr_valor * -1'
      
        '                                          when '#39'R'#39' then tb_mov_c' +
        'onta_realizado.movr_valor'
      '    end as valor,'
      
        '    case tb_mov_conta_realizado.movr_tipo when '#39'D'#39' then '#39'DESPESA' +
        'S'#39
      
        '                                          when '#39'R'#39' then '#39'RECEITA' +
        'S'#39
      '    end as movr_tipo_mov,'
      '    tb_mov_conta_realizado.movr_usuario,'
      '    tb_mov_conta_realizado.movr_dt_lancamento,'
      '    tb_mov_conta_realizado.movr_origem,'
      '    tb_mov_conta_realizado.movr_id_origem,'
      '    tb_mov_conta_realizado.movr_doc_origem,'
      '    tb_mov_conta_realizado.movr_doc_id_origem,'
      '    tb_mov_conta_realizado.movr_historico,'
      
        '    lpad(tb_mov_conta_realizado.movr_plano_contas, 4, '#39'0'#39') as mo' +
        'vr_plano_contas_rel,'
      
        '    '#39'Plano de Contas ==> '#39' || lpad(tb_mov_conta_realizado.movr_p' +
        'lano_contas, 4, '#39'0'#39')  || '#39' '#39' || tb_plano_conta.plc_descricao as ' +
        'Agrupar,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_id'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_id'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then tb_movimento_caixa.mov_id'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then tb_conta_bancaria_mov.cbcm_id'
      '    end as cod_doc,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_documento'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_documento'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then '#39'MOV.CX: '#39' || tb_movimento_caixa.mov_id'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then '#39'MOV.BANC: '#39' ||tb_conta_bancaria_mov.cbcm_id'
      
        '                                                when '#39'VENDA'#39' the' +
        'n '#39'VENDA: '#39' || tb_pedido_venda.pev_id'
      '    end as documento,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_fornecedor'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_cliente'
      
        '                                                when '#39'VENDA'#39' the' +
        'n cliente_venda.cli_id'
      '    end as cod_pessoa,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_fornecedor.for_rsocial_nome'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_cliente.cli_rsocial_nome'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then tb_movimento_caixa.mov_historico'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then '#39'CONTA: '#39' || tb_conta_bancaria_mov.cbcm_numero_conta || '#39 +
        ', '#39' || tb_conta_bancaria_mov.cbcm_historico'
      
        '                                                when '#39'VENDA'#39' the' +
        'n cliente_venda.cli_rsocial_nome'
      '    end as rsocial_nome,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_dt_vencimento'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_dt_vencimento'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then tb_movimento_caixa.mov_dt_agendado'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then tb_conta_bancaria_mov.cbcm_dt_agendado'
      
        '                                                when '#39'VENDA'#39' the' +
        'n tb_recebimento.rec_dt_vencimento'
      '    end as dt_vencimento,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_dt_emissao'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_dt_emissao'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then tb_movimento_caixa.mov_dt_emissao'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then tb_conta_bancaria_mov.cbcm_dt_emissao'
      
        '                                                when '#39'VENDA'#39' the' +
        'n tb_pedido_venda.pev_dt_emissao'
      '    end as dt_emissao,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        '(case tb_pagamento.pag_sistema when '#39'S'#39' then '#39'SIM'#39
      
        '                                                                ' +
        '                                        else '#39'NAO'#39
      
        '                                                                ' +
        ' end)'
      ''
      
        '                                                when '#39'REC'#39' then ' +
        '(case tb_recebimento.rec_sistema when '#39'S'#39' then '#39'SIM'#39
      
        '                                                                ' +
        '                                          else '#39'NAO'#39
      
        '                                                                ' +
        ' end)'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then (case tb_caixa.cax_sistema when '#39'S'#39' then '#39'SIM'#39
      
        '                                                                ' +
        '                                          else '#39'NAO'#39
      
        '                                                                ' +
        '       end)'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then (case tb_conta_bancaria.cbc_sistema when '#39'S'#39' then '#39'SIM'#39
      
        '                                                                ' +
        '                                                    else '#39'NAO'#39
      
        '                                                                ' +
        '        end)'
      
        '                                                when '#39'VENDA'#39' the' +
        'n (case when tb_pedido_venda.pev_nota_fiscal > 0 then '#39'SIM'#39
      
        '                                                                ' +
        '                                                 else '#39'NAO'#39
      
        '                                                                ' +
        '   end)'
      '    end as mcr_sistema'
      'from tb_mov_conta_realizado'
      
        '   left outer join tb_plano_conta on (tb_mov_conta_realizado.mov' +
        'r_plano_contas = tb_plano_conta.plc_id)'
      
        '   left outer join tb_recebimento on (tb_mov_conta_realizado.mov' +
        'r_empresa = tb_recebimento.rec_empresa) and (tb_mov_conta_realiz' +
        'ado.movr_doc_origem = '#39'REC'#39') and (tb_mov_conta_realizado.movr_do' +
        'c_id_origem = tb_recebimento.rec_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_cliente = t' +
        'b_cliente.cli_id)'
      
        '   left outer join tb_pagamento on (tb_mov_conta_realizado.movr_' +
        'empresa = tb_pagamento.pag_empresa) and (tb_mov_conta_realizado.' +
        'movr_doc_origem = '#39'PAG'#39') and (tb_mov_conta_realizado.movr_doc_id' +
        '_origem = tb_pagamento.pag_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)'
      
        '   left outer join tb_movimento_caixa on (tb_mov_conta_realizado' +
        '.movr_empresa = tb_movimento_caixa.mov_empresa) and (tb_mov_cont' +
        'a_realizado.movr_doc_origem = '#39'MOV.CAIXA'#39') and (tb_mov_conta_rea' +
        'lizado.movr_doc_id_origem = tb_movimento_caixa.mov_id)'
      
        '   left outer join tb_caixa on (tb_movimento_caixa.mov_caixa = t' +
        'b_caixa.cax_id)'
      
        '   left outer join tb_conta_bancaria_mov on (tb_mov_conta_realiz' +
        'ado.movr_empresa = tb_conta_bancaria_mov.cbcm_empresa) and (tb_m' +
        'ov_conta_realizado.movr_doc_origem = '#39'TRANS.BANC'#39') and (tb_mov_c' +
        'onta_realizado.movr_doc_id_origem = tb_conta_bancaria_mov.cbcm_i' +
        'd)'
      
        '   left outer join tb_conta_bancaria on (tb_conta_bancaria_mov.c' +
        'bcm_banco = tb_conta_bancaria.cbc_banco) and (tb_conta_bancaria_' +
        'mov.cbcm_banco_agencia = tb_conta_bancaria.cbc_banco_agencia) an' +
        'd (tb_conta_bancaria_mov.cbcm_numero_conta = tb_conta_bancaria.c' +
        'bc_numero_conta)'
      
        '   left outer join tb_pedido_venda on (tb_mov_conta_realizado.mo' +
        'vr_empresa = tb_pedido_venda.pev_empresa) and (tb_mov_conta_real' +
        'izado.movr_doc_origem = '#39'VENDA'#39') and (tb_mov_conta_realizado.mov' +
        'r_doc_id_origem = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_cliente cliente_venda on (tb_pedido_venda.' +
        'pev_cliente = cliente_venda.cli_id)'
      'where'
      '   ('
      '      (tb_mov_conta_realizado.movr_empresa = :movr_empresa)'
      '   and '
      
        '      (tb_mov_conta_realizado.movr_dt_emissao between :data_inic' +
        'ial and :data_final)'
      '   )'
      
        'order by tb_mov_conta_realizado.movr_plano_contas, tb_mov_conta_' +
        'realizado.movr_dt_emissao')
    Left = 123
    Top = 307
    ParamData = <
      item
        Name = 'MOVR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
    object fdqry2: TIntegerField
      FieldName = 'MOVR_EMPRESA'
      Origin = 'MOVR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry3: TIntegerField
      DisplayLabel = 'Mov. Conta'
      FieldName = 'MOVR_MOVIMENTO_CONTA'
      Origin = 'MOVR_MOVIMENTO_CONTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry4: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'MOVR_SEQUENCIA'
      Origin = 'MOVR_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry5: TIntegerField
      FieldName = 'MOVR_PLANO_CONTAS'
      Origin = 'MOVR_PLANO_CONTAS'
    end
    object fdqry6: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqry7: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqry8: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Movimento'
      FieldName = 'MOVR_DT_EMISSAO'
      Origin = 'MOVR_DT_EMISSAO'
    end
    object fdqry9: TBCDField
      DisplayLabel = 'Valor Movimento'
      FieldName = 'MOVR_VALOR'
      Origin = 'MOVR_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySALDO_PLANO_CONTAS_SINTETICO0: TIntegerField
      FieldName = 'MOVR_USUARIO'
      Origin = 'MOVR_USUARIO'
    end
    object fdqrySALDO_PLANO_CONTAS_SINTETICO1: TSQLTimeStampField
      FieldName = 'MOVR_DT_LANCAMENTO'
      Origin = 'MOVR_DT_LANCAMENTO'
    end
    object fdqrySALDO_PLANO_CONTAS_SINTETICO2: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOVR_ORIGEM'
      Origin = 'MOVR_ORIGEM'
      Size = 30
    end
    object fdqrySALDO_PLANO_CONTAS_SINTETICO3: TIntegerField
      DisplayLabel = 'Id. Origem'
      FieldName = 'MOVR_ID_ORIGEM'
      Origin = 'MOVR_ID_ORIGEM'
    end
    object fdqrySALDO_PLANO_CONTAS_SINTETICO4: TStringField
      DisplayLabel = 'Doc. Origem'
      FieldName = 'MOVR_DOC_ORIGEM'
      Origin = 'MOVR_DOC_ORIGEM'
      Size = 30
    end
    object fdqrySALDO_PLANO_CONTAS_SINTETICO5: TIntegerField
      DisplayLabel = 'Id. Doc. Origem'
      FieldName = 'MOVR_DOC_ID_ORIGEM'
      Origin = 'MOVR_DOC_ID_ORIGEM'
    end
    object fdqrySALDO_PLANO_CONTAS_SINTETICO6: TStringField
      DisplayLabel = 'Historico'
      FieldName = 'MOVR_HISTORICO'
      Origin = 'MOVR_HISTORICO'
      Size = 100
    end
    object fdqrySALDO_PLANO_CONTAS_SINTETICO7: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Doc'
      FieldName = 'COD_DOC'
      Origin = 'COD_DOC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySALDO_PLANO_CONTAS_SINTETICO8: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Documento'
      FieldName = 'DOCUMENTO'
      Origin = 'DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySALDO_PLANO_CONTAS_SINTETICO9: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cod. Pessoa'
      FieldName = 'COD_PESSOA'
      Origin = 'COD_PESSOA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqry20: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome / Historico'
      FieldName = 'RSOCIAL_NOME'
      Origin = 'RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqry21: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Agrupar'
      FieldName = 'AGRUPAR'
      Origin = 'AGRUPAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 105
    end
    object fdqry22: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'MOVR_TIPO'
      Origin = 'MOVR_TIPO'
      Size = 1
    end
    object fdqry23: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor '
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqry24: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MOVR_TIPO_MOV'
      Origin = 'MOVR_TIPO_MOV'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqry25: TDateField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'DT_VENCIMENTO'
      Origin = 'DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqry26: TDateField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'DT_EMISSAO'
      Origin = 'DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqry27: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'MCR_SISTEMA'
      Origin = 'MCR_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqry28: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MOVR_PLANO_CONTAS_REL'
      Origin = 'MOVR_PLANO_CONTAS_REL'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
  end
  object dsSALDO_PLANO_CONTAS_SINTETICO: TDataSource
    AutoEdit = False
    DataSet = fdqrySALDO_PLANO_CONTAS_SINTETICO
    Left = 123
    Top = 355
  end
  object frxdbSALDO_PLANO_CONTAS_SINTETICO: TfrxDBDataset
    UserName = 'frxDBSALDO_PLANO_CONTAS_SINTETICO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'MOVR_EMPRESA=MOVR_EMPRESA'
      'MOVR_MOVIMENTO_CONTA=MOVR_MOVIMENTO_CONTA'
      'MOVR_SEQUENCIA=MOVR_SEQUENCIA'
      'MOVR_PLANO_CONTAS=MOVR_PLANO_CONTAS'
      'PLC_CODIGO=PLC_CODIGO'
      'PLC_DESCRICAO=PLC_DESCRICAO'
      'MOVR_DT_EMISSAO=MOVR_DT_EMISSAO'
      'MOVR_VALOR=MOVR_VALOR'
      'MOVR_USUARIO=MOVR_USUARIO'
      'MOVR_DT_LANCAMENTO=MOVR_DT_LANCAMENTO'
      'MOVR_ORIGEM=MOVR_ORIGEM'
      'MOVR_ID_ORIGEM=MOVR_ID_ORIGEM'
      'MOVR_DOC_ORIGEM=MOVR_DOC_ORIGEM'
      'MOVR_DOC_ID_ORIGEM=MOVR_DOC_ID_ORIGEM'
      'MOVR_HISTORICO=MOVR_HISTORICO'
      'COD_DOC=COD_DOC'
      'DOCUMENTO=DOCUMENTO'
      'COD_PESSOA=COD_PESSOA'
      'RSOCIAL_NOME=RSOCIAL_NOME'
      'AGRUPAR=AGRUPAR'
      'MOVR_TIPO=MOVR_TIPO'
      'VALOR=VALOR'
      'MOVR_TIPO_MOV=MOVR_TIPO_MOV'
      'DT_VENCIMENTO=DT_VENCIMENTO'
      'DT_EMISSAO=DT_EMISSAO'
      'MCR_SISTEMA=MCR_SISTEMA'
      'MOVR_PLANO_CONTAS_REL=MOVR_PLANO_CONTAS_REL')
    DataSet = fdqrySALDO_PLANO_CONTAS_SINTETICO
    BCDToCurrency = False
    Left = 357
    Top = 307
  end
  object fdqryLISTA_MOVIMENTO_CONTA_REALIZADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovContaRealizado
    SQL.Strings = (
      'select '
      '    tb_mov_conta_realizado.movr_empresa,'
      '    tb_mov_conta_realizado.movr_movimento_conta,'
      '    tb_mov_conta_realizado.movr_sequencia,'
      '    tb_mov_conta_realizado.movr_plano_contas,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_mov_conta_realizado.movr_dt_emissao,'
      '    tb_mov_conta_realizado.movr_tipo,'
      '    tb_mov_conta_realizado.movr_valor,'
      
        '    case tb_mov_conta_realizado.movr_tipo when '#39'D'#39' then tb_mov_c' +
        'onta_realizado.movr_valor * -1'
      
        '                                          when '#39'R'#39' then tb_mov_c' +
        'onta_realizado.movr_valor'
      '    end as valor,'
      
        '    case tb_mov_conta_realizado.movr_tipo when '#39'D'#39' then '#39'DESPESA' +
        'S'#39
      
        '                                          when '#39'R'#39' then '#39'RECEITA' +
        'S'#39
      '    end as movr_tipo_mov,'
      '    tb_mov_conta_realizado.movr_usuario,'
      '    tb_mov_conta_realizado.movr_dt_lancamento,'
      '    tb_mov_conta_realizado.movr_origem,'
      '    tb_mov_conta_realizado.movr_id_origem,'
      '    tb_mov_conta_realizado.movr_doc_origem,'
      '    tb_mov_conta_realizado.movr_doc_id_origem,'
      '    tb_mov_conta_realizado.movr_historico,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_documento'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_documento'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then '#39'MOV.CX: '#39' || tb_movimento_caixa.mov_id'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then '#39'MOV.BANC: '#39' ||tb_conta_bancaria_mov.cbcm_id'
      
        '                                                when '#39'VENDA'#39' the' +
        'n '#39'VENDA: '#39' || tb_pedido_venda.pev_id'
      '    end as documento,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_fornecedor'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_cliente'
      
        '                                                when '#39'VENDA'#39' the' +
        'n cliente_venda.cli_id'
      '    end as cod_pessoa,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_fornecedor.for_rsocial_nome'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_cliente.cli_rsocial_nome'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then tb_movimento_caixa.mov_historico'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then '#39'CONTA: '#39' || tb_conta_bancaria_mov.cbcm_numero_conta || '#39 +
        ', '#39' || tb_conta_bancaria_mov.cbcm_historico'
      
        '                                                when '#39'VENDA'#39' the' +
        'n cliente_venda.cli_rsocial_nome'
      '    end as rsocial_nome,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_dt_vencimento'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_dt_vencimento'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then tb_movimento_caixa.mov_dt_agendado'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then tb_conta_bancaria_mov.cbcm_dt_agendado'
      
        '                                                when '#39'VENDA'#39' the' +
        'n tb_recebimento.rec_dt_vencimento'
      '    end as dt_vencimento,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        'tb_pagamento.pag_dt_emissao'
      
        '                                                when '#39'REC'#39' then ' +
        'tb_recebimento.rec_dt_emissao'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then tb_movimento_caixa.mov_dt_emissao'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then tb_conta_bancaria_mov.cbcm_dt_emissao'
      
        '                                                when '#39'VENDA'#39' the' +
        'n tb_pedido_venda.pev_dt_emissao'
      '    end as dt_emissao,'
      
        '    case tb_mov_conta_realizado.movr_doc_origem when '#39'PAG'#39' then ' +
        '(case tb_pagamento.pag_sistema when '#39'S'#39' then '#39'SIM'#39
      
        '                                                                ' +
        '                                        else '#39'NAO'#39
      
        '                                                                ' +
        ' end)'
      ''
      
        '                                                when '#39'REC'#39' then ' +
        '(case tb_recebimento.rec_sistema when '#39'S'#39' then '#39'SIM'#39
      
        '                                                                ' +
        '                                          else '#39'NAO'#39
      
        '                                                                ' +
        ' end)'
      
        '                                                when '#39'MOV.CAIXA'#39 +
        ' then (case tb_caixa.cax_sistema when '#39'S'#39' then '#39'SIM'#39
      
        '                                                                ' +
        '                                          else '#39'NAO'#39
      
        '                                                                ' +
        '       end)'
      
        '                                                when '#39'TRANS.BANC' +
        #39' then (case tb_conta_bancaria.cbc_sistema when '#39'S'#39' then '#39'SIM'#39
      
        '                                                                ' +
        '                                                    else '#39'NAO'#39
      
        '                                                                ' +
        '        end)'
      
        '                                                when '#39'VENDA'#39' the' +
        'n (case when tb_pedido_venda.pev_nota_fiscal > 0 then '#39'SIM'#39
      
        '                                                                ' +
        '                                                 else '#39'NAO'#39
      
        '                                                                ' +
        '   end)'
      '    end as mcr_sistema'
      'from tb_mov_conta_realizado'
      
        '   left outer join tb_plano_conta on (tb_mov_conta_realizado.mov' +
        'r_plano_contas = tb_plano_conta.plc_id)'
      
        '   left outer join tb_recebimento on (tb_mov_conta_realizado.mov' +
        'r_empresa = tb_recebimento.rec_empresa) and (tb_mov_conta_realiz' +
        'ado.movr_doc_origem = '#39'REC'#39') and (tb_mov_conta_realizado.movr_do' +
        'c_id_origem = tb_recebimento.rec_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_cliente = t' +
        'b_cliente.cli_id)'
      
        '   left outer join tb_pagamento on (tb_mov_conta_realizado.movr_' +
        'empresa = tb_pagamento.pag_empresa) and (tb_mov_conta_realizado.' +
        'movr_doc_origem = '#39'PAG'#39') and (tb_mov_conta_realizado.movr_doc_id' +
        '_origem = tb_pagamento.pag_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)'
      
        '   left outer join tb_movimento_caixa on (tb_mov_conta_realizado' +
        '.movr_empresa = tb_movimento_caixa.mov_empresa) and (tb_mov_cont' +
        'a_realizado.movr_doc_origem = '#39'MOV.CAIXA'#39') and (tb_mov_conta_rea' +
        'lizado.movr_doc_id_origem = tb_movimento_caixa.mov_id)'
      
        '   left outer join tb_caixa on (tb_movimento_caixa.mov_caixa = t' +
        'b_caixa.cax_id)'
      
        '   left outer join tb_conta_bancaria_mov on (tb_mov_conta_realiz' +
        'ado.movr_empresa = tb_conta_bancaria_mov.cbcm_empresa) and (tb_m' +
        'ov_conta_realizado.movr_doc_origem = '#39'TRANS.BANC'#39') and (tb_mov_c' +
        'onta_realizado.movr_doc_id_origem = tb_conta_bancaria_mov.cbcm_i' +
        'd)'
      
        '   left outer join tb_conta_bancaria on (tb_conta_bancaria_mov.c' +
        'bcm_banco = tb_conta_bancaria.cbc_banco) and (tb_conta_bancaria_' +
        'mov.cbcm_banco_agencia = tb_conta_bancaria.cbc_banco_agencia) an' +
        'd (tb_conta_bancaria_mov.cbcm_numero_conta = tb_conta_bancaria.c' +
        'bc_numero_conta)'
      
        '   left outer join tb_pedido_venda on (tb_mov_conta_realizado.mo' +
        'vr_empresa = tb_pedido_venda.pev_empresa) and (tb_mov_conta_real' +
        'izado.movr_doc_origem = '#39'VENDA'#39') and (tb_mov_conta_realizado.mov' +
        'r_doc_id_origem = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_cliente cliente_venda on (tb_pedido_venda.' +
        'pev_cliente = cliente_venda.cli_id)'
      'where'
      '   ('
      '      (tb_mov_conta_realizado.movr_empresa = :movr_empresa)'
      '   and '
      
        '      (tb_mov_conta_realizado.movr_dt_emissao = :movr_dt_emissao' +
        ')'
      '   )'
      
        'order by tb_mov_conta_realizado.movr_tipo, tb_mov_conta_realizad' +
        'o.movr_plano_contas, tb_mov_conta_realizado.movr_dt_emissao')
    Left = 619
    Top = 104
    ParamData = <
      item
        Name = 'MOVR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOVR_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_EMPRESA: TIntegerField
      FieldName = 'MOVR_EMPRESA'
      Origin = 'MOVR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_MOVIMENTO_CONTA: TIntegerField
      DisplayLabel = 'Mov. Conta'
      FieldName = 'MOVR_MOVIMENTO_CONTA'
      Origin = 'MOVR_MOVIMENTO_CONTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'MOVR_SEQUENCIA'
      Origin = 'MOVR_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'MOVR_PLANO_CONTAS'
      Origin = 'MOVR_PLANO_CONTAS'
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano Contas'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Movimento'
      FieldName = 'MOVR_DT_EMISSAO'
      Origin = 'MOVR_DT_EMISSAO'
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_VALOR: TBCDField
      DisplayLabel = 'Valor Movimento'
      FieldName = 'MOVR_VALOR'
      Origin = 'MOVR_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOVR_USUARIO'
      Origin = 'MOVR_USUARIO'
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'MOVR_DT_LANCAMENTO'
      Origin = 'MOVR_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOVR_ORIGEM'
      Origin = 'MOVR_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_ID_ORIGEM: TIntegerField
      DisplayLabel = 'Id. Origem'
      FieldName = 'MOVR_ID_ORIGEM'
      Origin = 'MOVR_ID_ORIGEM'
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_DOC_ORIGEM: TStringField
      DisplayLabel = 'Doc. Origem'
      FieldName = 'MOVR_DOC_ORIGEM'
      Origin = 'MOVR_DOC_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_DOC_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd Doc'
      FieldName = 'MOVR_DOC_ID_ORIGEM'
      Origin = 'MOVR_DOC_ID_ORIGEM'
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_HISTORICO: TStringField
      DisplayLabel = 'Historico'
      FieldName = 'MOVR_HISTORICO'
      Origin = 'MOVR_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADODOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Documento'
      FieldName = 'DOCUMENTO'
      Origin = 'DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOCOD_PESSOA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cod. Pessoa'
      FieldName = 'COD_PESSOA'
      Origin = 'COD_PESSOA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADORSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome / Historico'
      FieldName = 'RSOCIAL_NOME'
      Origin = 'RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'MOVR_TIPO'
      Origin = 'MOVR_TIPO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOVALOR: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor '
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_TIPO_MOV: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'MOVR_TIPO_MOV'
      Origin = 'MOVR_TIPO_MOV'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADODT_VENCIMENTO: TDateField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Vencto Doc'
      FieldName = 'DT_VENCIMENTO'
      Origin = 'DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADODT_EMISSAO: TDateField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Emiss'#227'o Doc'
      FieldName = 'DT_EMISSAO'
      Origin = 'DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMCR_SISTEMA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Sistema'
      FieldName = 'MCR_SISTEMA'
      Origin = 'MCR_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
  end
  object dsLISTA_MOVIMENTO_CONTA_REALIZADO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOVIMENTO_CONTA_REALIZADO
    Left = 621
    Top = 152
  end
  object fdqryTB_MOV_CONTA_REALIZADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovContaRealizado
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
      '    tb_mov_conta_realizado.movr_doc_origem,'
      '    tb_mov_conta_realizado.movr_doc_id_origem,'
      '    tb_mov_conta_realizado.movr_historico,'
      '    tb_mov_conta_realizado.movr_tipo'
      'from tb_mov_conta_realizado'
      'where '
      '   ('
      '      (tb_mov_conta_realizado.movr_empresa = :movr_empresa)'
      '   and '
      
        '      (tb_mov_conta_realizado.movr_movimento_conta = :movr_movim' +
        'ento)'
      '   and '
      '      (tb_mov_conta_realizado.movr_sequencia = :movr_sequencia)'
      '   )')
    Left = 616
    Top = 208
    ParamData = <
      item
        Name = 'MOVR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOVR_MOVIMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MOVR_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_EMPRESA: TIntegerField
      FieldName = 'MOVR_EMPRESA'
      Origin = 'MOVR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_MOVIMENTO_CONTA: TIntegerField
      FieldName = 'MOVR_MOVIMENTO_CONTA'
      Origin = 'MOVR_MOVIMENTO_CONTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_SEQUENCIA: TIntegerField
      FieldName = 'MOVR_SEQUENCIA'
      Origin = 'MOVR_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_PLANO_CONTAS: TIntegerField
      FieldName = 'MOVR_PLANO_CONTAS'
      Origin = 'MOVR_PLANO_CONTAS'
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_DT_EMISSAO: TDateField
      FieldName = 'MOVR_DT_EMISSAO'
      Origin = 'MOVR_DT_EMISSAO'
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_VALOR: TBCDField
      FieldName = 'MOVR_VALOR'
      Origin = 'MOVR_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_USUARIO: TIntegerField
      FieldName = 'MOVR_USUARIO'
      Origin = 'MOVR_USUARIO'
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'MOVR_DT_LANCAMENTO'
      Origin = 'MOVR_DT_LANCAMENTO'
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_ORIGEM: TStringField
      FieldName = 'MOVR_ORIGEM'
      Origin = 'MOVR_ORIGEM'
      Size = 30
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_ID_ORIGEM: TIntegerField
      FieldName = 'MOVR_ID_ORIGEM'
      Origin = 'MOVR_ID_ORIGEM'
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_DOC_ORIGEM: TStringField
      FieldName = 'MOVR_DOC_ORIGEM'
      Origin = 'MOVR_DOC_ORIGEM'
      Size = 30
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_DOC_ID_ORIGEM: TIntegerField
      FieldName = 'MOVR_DOC_ID_ORIGEM'
      Origin = 'MOVR_DOC_ID_ORIGEM'
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_HISTORICO: TStringField
      FieldName = 'MOVR_HISTORICO'
      Origin = 'MOVR_HISTORICO'
      Size = 100
    end
    object fdqryTB_MOV_CONTA_REALIZADOMOVR_TIPO: TStringField
      FieldName = 'MOVR_TIPO'
      Origin = 'MOVR_TIPO'
      Size = 1
    end
  end
  object dsTB_MOV_CONTA_REALIZADO: TDataSource
    DataSet = fdqryTB_MOV_CONTA_REALIZADO
    Left = 616
    Top = 256
  end
end
