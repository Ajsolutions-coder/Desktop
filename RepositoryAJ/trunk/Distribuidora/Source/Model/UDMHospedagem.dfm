object DMHospedagem: TDMHospedagem
  Height = 581
  Width = 1205
  object fdtrnsHospedagem: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 24
  end
  object fdqryTB_HOSPEDAGEM: TFDQuery
    OnCalcFields = fdqryTB_HOSPEDAGEMCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select *'
      'from tb_hospedagem'
      'where '
      '   ('
      '      (tb_hospedagem.hos_empresa = :hos_empresa)'
      '   and '
      '      (tb_hospedagem.hos_id = :hos_id)'
      '   )')
    Left = 221
    Top = 71
    ParamData = <
      item
        Name = 'HOS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HOS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_HOSPEDAGEMHOS_EMPRESA: TIntegerField
      FieldName = 'HOS_EMPRESA'
      Origin = 'HOS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HOSPEDAGEMHOS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'HOS_ID'
      Origin = 'HOS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HOSPEDAGEMHOS_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'HOS_STATUS'
      Origin = 'HOS_STATUS'
      Size = 1
    end
    object fdqryTB_HOSPEDAGEMHOS_DT_INICIO: TDateField
      DisplayLabel = 'Data In'#237'cio'
      FieldName = 'HOS_DT_INICIO'
      Origin = 'HOS_DT_INICIO'
    end
    object fdqryTB_HOSPEDAGEMHOS_HR_INICIO: TTimeField
      DisplayLabel = 'Hora In'#237'cio'
      FieldName = 'HOS_HR_INICIO'
      Origin = 'HOS_HR_INICIO'
    end
    object fdqryTB_HOSPEDAGEMHOS_DT_TERMINO: TDateField
      DisplayLabel = 'Data T'#233'rmino'
      FieldName = 'HOS_DT_TERMINO'
      Origin = 'HOS_DT_TERMINO'
    end
    object fdqryTB_HOSPEDAGEMHOS_HR_TERMINO: TTimeField
      DisplayLabel = 'Hora T'#233'rmino'
      FieldName = 'HOS_HR_TERMINO'
      Origin = 'HOS_HR_TERMINO'
    end
    object fdqryTB_HOSPEDAGEMHOS_DT_CHEGADA: TDateField
      DisplayLabel = 'Data Chegada'
      FieldName = 'HOS_DT_CHEGADA'
      Origin = 'HOS_DT_CHEGADA'
    end
    object fdqryTB_HOSPEDAGEMHOS_HR_CHEGADA: TTimeField
      DisplayLabel = 'Hora Chegada'
      FieldName = 'HOS_HR_CHEGADA'
      Origin = 'HOS_HR_CHEGADA'
    end
    object fdqryTB_HOSPEDAGEMHOS_DT_SAIDA: TDateField
      DisplayLabel = 'Data Sa'#237'da'
      FieldName = 'HOS_DT_SAIDA'
      Origin = 'HOS_DT_SAIDA'
    end
    object fdqryTB_HOSPEDAGEMHOS_HR_SAIDA: TTimeField
      DisplayLabel = 'Hora Sa'#237'da'
      FieldName = 'HOS_HR_SAIDA'
      Origin = 'HOS_HR_SAIDA'
    end
    object fdqryTB_HOSPEDAGEMHOS_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'HOS_CLIENTE'
      Origin = 'HOS_CLIENTE'
    end
    object fdqryTB_HOSPEDAGEMHOS_APARTAMENTO: TIntegerField
      DisplayLabel = 'Apartamento'
      FieldName = 'HOS_APARTAMENTO'
      Origin = 'HOS_APARTAMENTO'
    end
    object fdqryTB_HOSPEDAGEMHOS_TIPO_APARTAMENTO: TIntegerField
      DisplayLabel = 'Tipo Ap.'
      FieldName = 'HOS_TIPO_APARTAMENTO'
      Origin = 'HOS_TIPO_APARTAMENTO'
    end
    object fdqryTB_HOSPEDAGEMHOS_CONVENIO: TIntegerField
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'HOS_CONVENIO'
      Origin = 'HOS_CONVENIO'
    end
    object fdqryTB_HOSPEDAGEMHOS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'HOS_DT_LANCAMENTO'
      Origin = 'HOS_DT_LANCAMENTO'
    end
    object fdqryTB_HOSPEDAGEMHOS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio Reserva'
      FieldName = 'HOS_USUARIO'
      Origin = 'HOS_USUARIO'
    end
    object fdqryTB_HOSPEDAGEMHOS_PESSOA_RESERVOU: TStringField
      DisplayLabel = 'Pessoa que Reservou'
      FieldName = 'HOS_PESSOA_RESERVOU'
      Origin = 'HOS_PESSOA_RESERVOU'
      Size = 100
    end
    object fdqryTB_HOSPEDAGEMHOS_TELEFONE_RESERVOU: TStringField
      DisplayLabel = 'Tel. Reserva'
      FieldName = 'HOS_TELEFONE_RESERVOU'
      Origin = 'HOS_TELEFONE_RESERVOU'
    end
    object fdqryTB_HOSPEDAGEMHOS_VALOR_DIARIA: TBCDField
      DisplayLabel = 'Valor Di'#225'ria'
      FieldName = 'HOS_VALOR_DIARIA'
      Origin = 'HOS_VALOR_DIARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_DESCONTO: TBCDField
      DisplayLabel = 'Desconto (%)'
      FieldName = 'HOS_DESCONTO'
      Origin = 'HOS_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'HOS_OBSERVACAO'
      Origin = 'HOS_OBSERVACAO'
    end
    object fdqryTB_HOSPEDAGEMHOS_QTDE_HOSPEDE: TIntegerField
      DisplayLabel = 'Qtde H'#243'spede'
      FieldName = 'HOS_QTDE_HOSPEDE'
      Origin = 'HOS_QTDE_HOSPEDE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_HOSPEDAGEMHOS_CASAL: TStringField
      DisplayLabel = 'Casal'
      FieldName = 'HOS_CASAL'
      Origin = 'HOS_CASAL'
      Size = 1
    end
    object fdqryTB_HOSPEDAGEMHOS_TOTAL_DIARIA: TBCDField
      DisplayLabel = 'Total Di'#225'ria'
      FieldName = 'HOS_TOTAL_DIARIA'
      Origin = 'HOS_TOTAL_DIARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_TOTAL_PRODUTOS: TBCDField
      DisplayLabel = 'Total Produtos'
      FieldName = 'HOS_TOTAL_PRODUTOS'
      Origin = 'HOS_TOTAL_PRODUTOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'HOS_VALOR_TOTAL'
      Origin = 'HOS_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_VALOR_RECEBER: TBCDField
      DisplayLabel = 'Valor '#224' Receber'
      FieldName = 'HOS_VALOR_RECEBER'
      Origin = 'HOS_VALOR_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_VALOR_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'HOS_VALOR_RECEBIDO'
      Origin = 'HOS_VALOR_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_VALOR_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Dinheiro'
      FieldName = 'HOS_VALOR_DINHEIRO'
      Origin = 'HOS_VALOR_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'HOS_VALOR_ACRESCIMO'
      Origin = 'HOS_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'HOS_VALOR_DESCONTO'
      Origin = 'HOS_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_TIPO_ACRESCIMO: TStringField
      DisplayLabel = 'Tipo Acr'#233'scimo'
      FieldName = 'HOS_TIPO_ACRESCIMO'
      Origin = 'HOS_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryTB_HOSPEDAGEMHOS_TIPO_DESCONTO: TStringField
      DisplayLabel = 'Tipo Desconto'
      FieldName = 'HOS_TIPO_DESCONTO'
      Origin = 'HOS_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryTB_HOSPEDAGEMHOS_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'HOS_ACRESCIMO'
      Origin = 'HOS_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA: TBCDField
      DisplayLabel = 'Valor Diferen'#231'a'
      FieldName = 'HOS_VALOR_DIFERENCA'
      Origin = 'HOS_VALOR_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'HOS_CAIXA'
      Origin = 'HOS_CAIXA'
    end
    object fdqryTB_HOSPEDAGEMHOS_DIAS: TIntegerField
      DisplayLabel = 'Dias'
      FieldName = 'HOS_DIAS'
      Origin = 'HOS_DIAS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_HOSPEDAGEMFC_TOTAL_PRODUTOS: TCurrencyField
      DisplayLabel = 'Total Produtos'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PRODUTOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_HOSPEDAGEMFC_TOTAL_RECEBIDO: TCurrencyField
      DisplayLabel = 'Total Recebido'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_HOSPEDAGEMHOS_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'HOS_SUB_TOTAL'
      Origin = 'HOS_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMHOS_VALOR_LIGACAO: TBCDField
      FieldName = 'HOS_VALOR_LIGACAO'
      Origin = 'HOS_VALOR_LIGACAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSPEDAGEMFC_TOTAL_LIGACAO: TCurrencyField
      DisplayLabel = 'Total Liga'#231#227'o'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_LIGACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_HOSPEDAGEMHOS_PLACA: TStringField
      FieldName = 'HOS_PLACA'
      Origin = 'HOS_PLACA'
      Size = 10
    end
  end
  object dsTB_HOSPEDAGEM: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_HOSPEDAGEM
    Left = 221
    Top = 119
  end
  object fdqryLISTA_HOSPEDAGEM_PERIODO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select'
      '    tb_apartamento.ap_descricao,'
      '    tb_tipo_ap.tap_abrev,'
      '    tb_tipo_ap.tap_descricao,'
      '    tb_hospedagem.hos_empresa,'
      '    tb_hospedagem.hos_id,'
      '    tb_hospedagem.hos_status,'
      '    tb_hospedagem.hos_dt_inicio,'
      '    tb_hospedagem.hos_hr_inicio,'
      '    tb_hospedagem.hos_dt_termino,'
      '    tb_hospedagem.hos_hr_termino,'
      '    tb_hospedagem.hos_dt_chegada,'
      '    tb_hospedagem.hos_hr_chegada,'
      '    tb_hospedagem.hos_dt_saida,'
      '    tb_hospedagem.hos_hr_saida,'
      '    tb_hospedagem.hos_cliente,'
      '    tb_hospedagem.hos_apartamento,'
      '    tb_hospedagem.hos_tipo_apartamento,'
      '    tb_hospedagem.hos_convenio,'
      '    tb_hospedagem.hos_dt_lancamento,'
      '    tb_hospedagem.hos_usuario,'
      '    tb_hospedagem.hos_pessoa_reservou,'
      '    tb_hospedagem.hos_telefone_reservou,'
      '    tb_hospedagem.hos_valor_diaria,'
      '    tb_hospedagem.hos_desconto,'
      '    tb_hospedagem.hos_observacao,'
      '    tb_hospedagem.hos_qtde_hospede,'
      '    tb_hospedagem.hos_casal,'
      '    tb_hospedagem.hos_total_diaria,'
      '    tb_hospedagem.hos_total_produtos,'
      '    tb_hospedagem.hos_valor_total,'
      '    tb_hospedagem.hos_valor_receber,'
      '    tb_hospedagem.hos_valor_recebido,'
      '    tb_hospedagem.hos_valor_dinheiro,'
      '    tb_hospedagem.hos_valor_acrescimo,'
      '    tb_hospedagem.hos_valor_desconto,'
      '    tb_hospedagem.hos_tipo_acrescimo,'
      '    tb_hospedagem.hos_tipo_desconto,'
      '    tb_hospedagem.hos_acrescimo,'
      '    tb_hospedagem.hos_valor_diferenca,'
      '    tb_hospedagem.hos_caixa,'
      '    tb_hospedagem.hos_dias,'
      '    tb_hospedagem.hos_sub_total,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_caixa.cax_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_hospedagem'
      
        '   left outer join tb_apartamento on (tb_hospedagem.hos_empresa ' +
        '= tb_apartamento.ap_empresa) and (tb_hospedagem.hos_apartamento ' +
        '= tb_apartamento.ap_id)'
      
        '   left outer join tb_tipo_ap on (tb_apartamento.ap_empresa = tb' +
        '_tipo_ap.tap_empresa) and (tb_apartamento.ap_tipo_ap = tb_tipo_a' +
        'p.tap_id)'
      
        '   left outer join tb_cliente on (tb_hospedagem.hos_empresa = tb' +
        '_cliente.cli_empresa) and (tb_hospedagem.hos_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_usuario on (tb_hospedagem.hos_usuario = tb' +
        '_usuario.usu_id)'
      
        '   left outer join tb_caixa on (tb_hospedagem.hos_empresa = tb_c' +
        'aixa.cax_empresa) and (tb_hospedagem.hos_caixa = tb_caixa.cax_id' +
        ')'
      'where '
      '   ('
      '      (tb_hospedagem.hos_empresa = :hos_empresa)'
      '     and'
      '      (tb_hospedagem.hos_dt_chegada = :data)'
      '   )'
      'order by tb_apartamento.ap_id desc')
    Left = 72
    Top = 266
    ParamData = <
      item
        Name = 'HOS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_EMPRESA: TIntegerField
      FieldName = 'HOS_EMPRESA'
      Origin = 'HOS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_ID: TIntegerField
      DisplayLabel = 'Nr. Controle '
      FieldName = 'HOS_ID'
      Origin = 'HOS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_APARTAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Apto'
      FieldName = 'HOS_APARTAMENTO'
      Origin = 'HOS_APARTAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOTAP_ABREV: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'TAP_ABREV'
      Origin = 'TAP_ABREV'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'HOS_STATUS'
      Origin = 'HOS_STATUS'
      Size = 1
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_DT_INICIO: TDateField
      DisplayLabel = 'Chegada'
      FieldName = 'HOS_DT_INICIO'
      Origin = 'HOS_DT_INICIO'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_HR_INICIO: TTimeField
      DisplayLabel = 'Hora In'#237'cio'
      FieldName = 'HOS_HR_INICIO'
      Origin = 'HOS_HR_INICIO'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_DT_TERMINO: TDateField
      DisplayLabel = 'Sa'#237'da'
      FieldName = 'HOS_DT_TERMINO'
      Origin = 'HOS_DT_TERMINO'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_HR_TERMINO: TTimeField
      DisplayLabel = 'Hora T'#233'rmino'
      FieldName = 'HOS_HR_TERMINO'
      Origin = 'HOS_HR_TERMINO'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_DT_CHEGADA: TDateField
      DisplayLabel = 'Previs'#227'o Chegada'
      FieldName = 'HOS_DT_CHEGADA'
      Origin = 'HOS_DT_CHEGADA'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_HR_CHEGADA: TTimeField
      DisplayLabel = 'Hora Chegada'
      FieldName = 'HOS_HR_CHEGADA'
      Origin = 'HOS_HR_CHEGADA'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_DT_SAIDA: TDateField
      DisplayLabel = 'Previs'#227'o Sa'#237'da'
      FieldName = 'HOS_DT_SAIDA'
      Origin = 'HOS_DT_SAIDA'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_HR_SAIDA: TTimeField
      DisplayLabel = 'Hora Sa'#237'da'
      FieldName = 'HOS_HR_SAIDA'
      Origin = 'HOS_HR_SAIDA'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'HOS_CLIENTE'
      Origin = 'HOS_CLIENTE'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_CONVENIO: TIntegerField
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'HOS_CONVENIO'
      Origin = 'HOS_CONVENIO'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'HOS_DT_LANCAMENTO'
      Origin = 'HOS_DT_LANCAMENTO'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio Reserva'
      FieldName = 'HOS_USUARIO'
      Origin = 'HOS_USUARIO'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_PESSOA_RESERVOU: TStringField
      DisplayLabel = 'Pessoa que Reservou'
      FieldName = 'HOS_PESSOA_RESERVOU'
      Origin = 'HOS_PESSOA_RESERVOU'
      Size = 100
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_TELEFONE_RESERVOU: TStringField
      DisplayLabel = 'Tel. Reserva'
      FieldName = 'HOS_TELEFONE_RESERVOU'
      Origin = 'HOS_TELEFONE_RESERVOU'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_QTDE_HOSPEDE: TIntegerField
      DisplayLabel = 'Qtde H'#243'spede'
      FieldName = 'HOS_QTDE_HOSPEDE'
      Origin = 'HOS_QTDE_HOSPEDE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOAP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Apto'
      FieldName = 'AP_DESCRICAO'
      Origin = 'AP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOTAP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Tipo Apartamento'
      FieldName = 'TAP_DESCRICAO'
      Origin = 'TAP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_TIPO_APARTAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_TIPO_APARTAMENTO'
      Origin = 'HOS_TIPO_APARTAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_VALOR_DIARIA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Di'#225'ria'
      FieldName = 'HOS_VALOR_DIARIA'
      Origin = 'HOS_VALOR_DIARIA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Desconto'
      FieldName = 'HOS_DESCONTO'
      Origin = 'HOS_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_OBSERVACAO: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_OBSERVACAO'
      Origin = 'HOS_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_CASAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_CASAL'
      Origin = 'HOS_CASAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_TOTAL_DIARIA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Di'#225'ria'
      FieldName = 'HOS_TOTAL_DIARIA'
      Origin = 'HOS_TOTAL_DIARIA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_TOTAL_PRODUTOS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Produtos'
      FieldName = 'HOS_TOTAL_PRODUTOS'
      Origin = 'HOS_TOTAL_PRODUTOS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'HOS_VALOR_TOTAL'
      Origin = 'HOS_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_VALOR_RECEBER: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total '#224' Receber'
      FieldName = 'HOS_VALOR_RECEBER'
      Origin = 'HOS_VALOR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_VALOR_RECEBIDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Recebido'
      FieldName = 'HOS_VALOR_RECEBIDO'
      Origin = 'HOS_VALOR_RECEBIDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_VALOR_DINHEIRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_VALOR_DINHEIRO'
      Origin = 'HOS_VALOR_DINHEIRO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_VALOR_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Acr'#233'scimo'
      DisplayWidth = 19
      FieldName = 'HOS_VALOR_ACRESCIMO'
      Origin = 'HOS_VALOR_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Desconto'
      FieldName = 'HOS_VALOR_DESCONTO'
      Origin = 'HOS_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_TIPO_ACRESCIMO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_TIPO_ACRESCIMO'
      Origin = 'HOS_TIPO_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_TIPO_DESCONTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_TIPO_DESCONTO'
      Origin = 'HOS_TIPO_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_ACRESCIMO'
      Origin = 'HOS_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_VALOR_DIFERENCA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Troco'
      FieldName = 'HOS_VALOR_DIFERENCA'
      Origin = 'HOS_VALOR_DIFERENCA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_CAIXA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa'
      FieldName = 'HOS_CAIXA'
      Origin = 'HOS_CAIXA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_DIAS: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dias'
      FieldName = 'HOS_DIAS'
      Origin = 'HOS_DIAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOHOS_SUB_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_SUB_TOTAL'
      Origin = 'HOS_SUB_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEM_PERIODOCAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Caixa'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object dsLISTA_HOSPEDAGEM_PERIODO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_HOSPEDAGEM_PERIODO
    Left = 72
    Top = 315
  end
  object fdqryTB_HOSP_HOSPEDE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_hosp_hospede.hhos_empresa,'
      '    tb_hosp_hospede.hhos_hospedagem,'
      '    tb_hosp_hospede.hhos_sequencia,'
      '    tb_hosp_hospede.hhos_data_chegada,'
      '    tb_hosp_hospede.hhos_hora_chegada,'
      '    tb_hosp_hospede.hhos_data_saida,'
      '    tb_hosp_hospede.hhos_hora_saida,'
      '    tb_hosp_hospede.hhos_dt_lancamento,'
      '    tb_hosp_hospede.hhos_usuario,'
      '    tb_hosp_hospede.hhos_cliente,'
      '    tb_hosp_hospede.hhos_observacao,'
      '    tb_hosp_hospede.hhos_placa,'
      '    tb_hosp_hospede.hhos_impresso'
      'from tb_hosp_hospede'
      'where '
      '   ('
      '      (tb_hosp_hospede.hhos_empresa = :hhos_empresa)'
      '   and '
      '      (tb_hosp_hospede.hhos_hospedagem = :hhos_hospedagem)'
      '   and '
      '      (tb_hosp_hospede.hhos_sequencia = :hhos_sequencia)'
      '   )')
    Left = 376
    Top = 71
    ParamData = <
      item
        Name = 'HHOS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HHOS_HOSPEDAGEM'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HHOS_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_HOSP_HOSPEDEHHOS_EMPRESA: TIntegerField
      FieldName = 'HHOS_EMPRESA'
      Origin = 'HHOS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HOSP_HOSPEDEHHOS_HOSPEDAGEM: TIntegerField
      DisplayLabel = 'Hospedagem'
      FieldName = 'HHOS_HOSPEDAGEM'
      Origin = 'HHOS_HOSPEDAGEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HOSP_HOSPEDEHHOS_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'HHOS_SEQUENCIA'
      Origin = 'HHOS_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HOSP_HOSPEDEHHOS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'HHOS_DT_LANCAMENTO'
      Origin = 'HHOS_DT_LANCAMENTO'
    end
    object fdqryTB_HOSP_HOSPEDEHHOS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'HHOS_USUARIO'
      Origin = 'HHOS_USUARIO'
    end
    object fdqryTB_HOSP_HOSPEDEHHOS_DATA_CHEGADA: TDateField
      DisplayLabel = 'Data Chegada'
      FieldName = 'HHOS_DATA_CHEGADA'
      Origin = 'HHOS_DATA_CHEGADA'
    end
    object fdqryTB_HOSP_HOSPEDEHHOS_HORA_CHEGADA: TTimeField
      DisplayLabel = 'Hora Chegada'
      FieldName = 'HHOS_HORA_CHEGADA'
      Origin = 'HHOS_HORA_CHEGADA'
    end
    object fdqryTB_HOSP_HOSPEDEHHOS_DATA_SAIDA: TDateField
      DisplayLabel = 'Data Sa'#237'da'
      FieldName = 'HHOS_DATA_SAIDA'
      Origin = 'HHOS_DATA_SAIDA'
    end
    object fdqryTB_HOSP_HOSPEDEHHOS_HORA_SAIDA: TTimeField
      DisplayLabel = 'Hora Sa'#237'da'
      FieldName = 'HHOS_HORA_SAIDA'
      Origin = 'HHOS_HORA_SAIDA'
    end
    object fdqryTB_HOSP_HOSPEDEHHOS_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'HHOS_CLIENTE'
      Origin = 'HHOS_CLIENTE'
    end
    object fdqryTB_HOSP_HOSPEDEHHOS_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'HHOS_OBSERVACAO'
      Origin = 'HHOS_OBSERVACAO'
      Size = 1000
    end
    object fdqryTB_HOSP_HOSPEDEHHOS_PLACA: TStringField
      FieldName = 'HHOS_PLACA'
      Origin = 'HHOS_PLACA'
      Size = 10
    end
    object fdqryTB_HOSP_HOSPEDEHHOS_IMPRESSO: TStringField
      FieldName = 'HHOS_IMPRESSO'
      Origin = 'HHOS_IMPRESSO'
      Size = 1
    end
  end
  object dsTB_HOSP_HOSPEDE: TDataSource
    DataSet = fdqryTB_HOSP_HOSPEDE
    Left = 376
    Top = 119
  end
  object fdqryLISTA_HOSP_HOSPEDE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    (select count(*)'
      '     from tb_hosp_hospede thh'
      '     where'
      '         (thh.hhos_empresa = tb_hosp_hospede.hhos_empresa)'
      '       and'
      '         (thh.hhos_hospedagem = tb_hosp_hospede.hhos_hospedagem)'
      '       and'
      '         (thh.hhos_data_saida is null)'
      '    ) as qtde_hospedes,'
      '    case when (tb_hosp_hospede.hhos_data_saida is null) then '#39'A'#39
      '                                                        else '#39'F'#39
      '    end as hhos_status,'
      '    tb_hosp_hospede.hhos_empresa,'
      '    tb_hosp_hospede.hhos_hospedagem,'
      '    tb_hosp_hospede.hhos_sequencia,'
      '    tb_hosp_hospede.hhos_data_chegada,'
      '    tb_hosp_hospede.hhos_hora_chegada,'
      '    tb_hosp_hospede.hhos_data_saida,'
      '    tb_hosp_hospede.hhos_hora_saida,'
      '    tb_hosp_hospede.hhos_dt_lancamento,'
      '    tb_hosp_hospede.hhos_usuario,'
      '    tb_hosp_hospede.hhos_cliente,'
      '    tb_hosp_hospede.hhos_observacao,'
      '    tb_usuario.usu_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_hosp_hospede.hhos_placa'
      'from tb_hosp_hospede'
      
        '   left outer join tb_usuario on (tb_hosp_hospede.hhos_usuario =' +
        ' tb_usuario.usu_id)'
      
        '   left outer join tb_cliente on (tb_hosp_hospede.hhos_cliente =' +
        ' tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_hosp_hospede.hhos_empresa = :hhos_empresa)'
      '   and '
      '      (tb_hosp_hospede.hhos_hospedagem = :hhos_hospedagem)'
      '   )'
      'order by tb_hosp_hospede.hhos_sequencia')
    Left = 520
    Top = 71
    ParamData = <
      item
        Name = 'HHOS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HHOS_HOSPEDAGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_HOSP_HOSPEDEHHOS_EMPRESA: TIntegerField
      FieldName = 'HHOS_EMPRESA'
      Origin = 'HHOS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSP_HOSPEDEHHOS_HOSPEDAGEM: TIntegerField
      DisplayLabel = 'Hospedagem'
      FieldName = 'HHOS_HOSPEDAGEM'
      Origin = 'HHOS_HOSPEDAGEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSP_HOSPEDEHHOS_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'HHOS_SEQUENCIA'
      Origin = 'HHOS_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSP_HOSPEDEHHOS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'HHOS_DT_LANCAMENTO'
      Origin = 'HHOS_DT_LANCAMENTO'
    end
    object fdqryLISTA_HOSP_HOSPEDEHHOS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'HHOS_USUARIO'
      Origin = 'HHOS_USUARIO'
    end
    object fdqryLISTA_HOSP_HOSPEDEHHOS_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'HHOS_CLIENTE'
      Origin = 'HHOS_CLIENTE'
    end
    object fdqryLISTA_HOSP_HOSPEDEUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_HOSP_HOSPEDECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_HOSP_HOSPEDEHHOS_DATA_CHEGADA: TDateField
      DisplayLabel = 'Data Chegada'
      FieldName = 'HHOS_DATA_CHEGADA'
      Origin = 'HHOS_DATA_CHEGADA'
    end
    object fdqryLISTA_HOSP_HOSPEDEHHOS_HORA_CHEGADA: TTimeField
      DisplayLabel = 'Hora Chegada'
      FieldName = 'HHOS_HORA_CHEGADA'
      Origin = 'HHOS_HORA_CHEGADA'
    end
    object fdqryLISTA_HOSP_HOSPEDEHHOS_DATA_SAIDA: TDateField
      DisplayLabel = 'Data Sa'#237'da'
      FieldName = 'HHOS_DATA_SAIDA'
      Origin = 'HHOS_DATA_SAIDA'
    end
    object fdqryLISTA_HOSP_HOSPEDEHHOS_HORA_SAIDA: TTimeField
      DisplayLabel = 'Hora Sa'#237'da'
      FieldName = 'HHOS_HORA_SAIDA'
      Origin = 'HHOS_HORA_SAIDA'
    end
    object fdqryLISTA_HOSP_HOSPEDEHHOS_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'HHOS_OBSERVACAO'
      Origin = 'HHOS_OBSERVACAO'
      Size = 1000
    end
    object fdqryLISTA_HOSP_HOSPEDEHHOS_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'HHOS_PLACA'
      Origin = 'HHOS_PLACA'
      Size = 10
    end
    object fdqryLISTA_HOSP_HOSPEDEQTDE_HOSPEDES: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE_HOSPEDES'
      Origin = 'QTDE_HOSPEDES'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSP_HOSPEDEHHOS_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HHOS_STATUS'
      Origin = 'HHOS_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
  end
  object dsLISTA_HOSP_HOSPEDE: TDataSource
    DataSet = fdqryLISTA_HOSP_HOSPEDE
    Left = 520
    Top = 119
  end
  object dsTB_HOSP_PRODUTO: TDataSource
    DataSet = fdqryTB_HOSP_PRODUTO
    Left = 820
    Top = 119
  end
  object fdqryTB_HOSP_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_hosp_produto.hprd_empresa,'
      '    tb_hosp_produto.hprd_hospedagem,'
      '    tb_hosp_produto.hprd_sequencia,'
      '    tb_hosp_produto.hprd_produto,'
      '    tb_hosp_produto.hprd_quantidade,'
      '    tb_hosp_produto.hprd_valor_unitario,'
      '    tb_hosp_produto.hprd_sub_total,'
      '    tb_hosp_produto.hprd_valor_total,'
      '    tb_hosp_produto.hprd_unidade,'
      '    tb_hosp_produto.hprd_data,'
      '    tb_hosp_produto.hprd_hora,'
      '    tb_hosp_produto.hprd_dt_lancamento,'
      '    tb_hosp_produto.hprd_observacao,  '
      '    tb_hosp_produto.hprd_usuario'
      'from tb_hosp_produto'
      'where '
      '   ('
      '      (tb_hosp_produto.hprd_empresa = :hprd_empresa)'
      '   and '
      '      (tb_hosp_produto.hprd_hospedagem = :hprd_hospedagem)'
      '   and '
      '      (tb_hosp_produto.hprd_sequencia = :hprd_sequencia)'
      '   )')
    Left = 820
    Top = 71
    ParamData = <
      item
        Name = 'HPRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HPRD_HOSPEDAGEM'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HPRD_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_HOSP_PRODUTOHPRD_EMPRESA: TIntegerField
      FieldName = 'HPRD_EMPRESA'
      Origin = 'HPRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HOSP_PRODUTOHPRD_HOSPEDAGEM: TIntegerField
      FieldName = 'HPRD_HOSPEDAGEM'
      Origin = 'HPRD_HOSPEDAGEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HOSP_PRODUTOHPRD_SEQUENCIA: TIntegerField
      FieldName = 'HPRD_SEQUENCIA'
      Origin = 'HPRD_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HOSP_PRODUTOHPRD_PRODUTO: TIntegerField
      FieldName = 'HPRD_PRODUTO'
      Origin = 'HPRD_PRODUTO'
    end
    object fdqryTB_HOSP_PRODUTOHPRD_QUANTIDADE: TFMTBCDField
      FieldName = 'HPRD_QUANTIDADE'
      Origin = 'HPRD_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_HOSP_PRODUTOHPRD_VALOR_UNITARIO: TBCDField
      FieldName = 'HPRD_VALOR_UNITARIO'
      Origin = 'HPRD_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryTB_HOSP_PRODUTOHPRD_SUB_TOTAL: TBCDField
      FieldName = 'HPRD_SUB_TOTAL'
      Origin = 'HPRD_SUB_TOTAL'
      Precision = 18
    end
    object fdqryTB_HOSP_PRODUTOHPRD_VALOR_TOTAL: TBCDField
      FieldName = 'HPRD_VALOR_TOTAL'
      Origin = 'HPRD_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryTB_HOSP_PRODUTOHPRD_UNIDADE: TStringField
      FieldName = 'HPRD_UNIDADE'
      Origin = 'HPRD_UNIDADE'
      Size = 3
    end
    object fdqryTB_HOSP_PRODUTOHPRD_DATA: TDateField
      FieldName = 'HPRD_DATA'
      Origin = 'HPRD_DATA'
    end
    object fdqryTB_HOSP_PRODUTOHPRD_HORA: TTimeField
      FieldName = 'HPRD_HORA'
      Origin = 'HPRD_HORA'
    end
    object fdqryTB_HOSP_PRODUTOHPRD_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'HPRD_DT_LANCAMENTO'
      Origin = 'HPRD_DT_LANCAMENTO'
    end
    object fdqryTB_HOSP_PRODUTOHPRD_OBSERVACAO: TStringField
      FieldName = 'HPRD_OBSERVACAO'
      Origin = 'HPRD_OBSERVACAO'
      Size = 1000
    end
    object fdqryTB_HOSP_PRODUTOHPRD_USUARIO: TIntegerField
      FieldName = 'HPRD_USUARIO'
      Origin = 'HPRD_USUARIO'
    end
  end
  object dsLISTA_HOSP_PRODUTO: TDataSource
    DataSet = fdqryLISTA_HOSP_PRODUTO
    Left = 676
    Top = 119
  end
  object fdqryLISTA_HOSP_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_hosp_produto.hprd_empresa,'
      '    tb_hosp_produto.hprd_hospedagem,'
      '    tb_hosp_produto.hprd_sequencia,'
      '    tb_hosp_produto.hprd_produto,'
      '    tb_hosp_produto.hprd_quantidade,'
      '    tb_hosp_produto.hprd_valor_unitario,'
      '    tb_hosp_produto.hprd_sub_total,'
      '    tb_hosp_produto.hprd_valor_total,'
      '    tb_hosp_produto.hprd_unidade,'
      '    tb_hosp_produto.hprd_data,'
      '    tb_hosp_produto.hprd_hora,'
      '    tb_hosp_produto.hprd_dt_lancamento,'
      '    tb_hosp_produto.hprd_usuario,'
      '    tb_hosp_produto.hprd_observacao,    '
      '    tb_produto.prd_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_hosp_produto'
      
        '   left outer join tb_produto on (tb_hosp_produto.hprd_empresa =' +
        ' tb_produto.prd_empresa) and (tb_hosp_produto.hprd_produto = tb_' +
        'produto.prd_id)'
      
        '   left outer join tb_usuario on (tb_hosp_produto.hprd_usuario =' +
        ' tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_hosp_produto.hprd_empresa = :hprd_empresa)'
      '   and '
      '      (tb_hosp_produto.hprd_hospedagem = :hprd_hospedagem)'
      '   )'
      'order by tb_hosp_produto.hprd_sequencia')
    Left = 676
    Top = 71
    ParamData = <
      item
        Name = 'HPRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HPRD_HOSPEDAGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_HOSP_PRODUTOHPRD_EMPRESA: TIntegerField
      FieldName = 'HPRD_EMPRESA'
      Origin = 'HPRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_HOSPEDAGEM: TIntegerField
      DisplayLabel = 'Hospedagem'
      FieldName = 'HPRD_HOSPEDAGEM'
      Origin = 'HPRD_HOSPEDAGEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'HPRD_SEQUENCIA'
      Origin = 'HPRD_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'HPRD_PRODUTO'
      Origin = 'HPRD_PRODUTO'
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'HPRD_QUANTIDADE'
      Origin = 'HPRD_QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'HPRD_VALOR_UNITARIO'
      Origin = 'HPRD_VALOR_UNITARIO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'HPRD_SUB_TOTAL'
      Origin = 'HPRD_SUB_TOTAL'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'HPRD_VALOR_TOTAL'
      Origin = 'HPRD_VALOR_TOTAL'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'HPRD_UNIDADE'
      Origin = 'HPRD_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_DATA: TDateField
      DisplayLabel = 'Data'
      FieldName = 'HPRD_DATA'
      Origin = 'HPRD_DATA'
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_HORA: TTimeField
      DisplayLabel = 'Hora'
      FieldName = 'HPRD_HORA'
      Origin = 'HPRD_HORA'
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'HPRD_DT_LANCAMENTO'
      Origin = 'HPRD_DT_LANCAMENTO'
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'HPRD_USUARIO'
      Origin = 'HPRD_USUARIO'
    end
    object fdqryLISTA_HOSP_PRODUTOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryLISTA_HOSP_PRODUTOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_HOSP_PRODUTOHPRD_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'HPRD_OBSERVACAO'
      Origin = 'HPRD_OBSERVACAO'
      Size = 1000
    end
  end
  object fdmtbFormasPagto1: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 72
    Top = 168
    object fdmtbFormasPagto1DESCRICAO: TStringField
      DisplayLabel = 'Forma Pagamento'
      FieldName = 'DESCRICAO'
    end
    object fdmtbFormasPagto1ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Especie'
      FieldName = 'ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsFORMA_PAGTO: TDataSource
    AutoEdit = False
    DataSet = fdmtbFormasPagto1
    Left = 72
    Top = 216
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_dt_emissao,  '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor, '
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_boleto,   '
      '    tb_recebimento.rec_especie_moeda,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'HOSPEDAGEM'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 221
    Top = 168
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Documento'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Rec.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_RECEBIMENTOREC_BOLETO: TStringField
      DisplayLabel = 'Boleto'
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Aberto'
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'REC_ESPECIE_MOEDA'
      Origin = 'REC_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 221
    Top = 216
  end
  object fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_emitente.emt_rsocial_nome'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cheque_emitente on (tb_cheque_recebido.chr' +
        '_banco = tb_cheque_emitente.emt_banco_codigo) and (tb_cheque_rec' +
        'ebido.chr_numero_agencia = tb_cheque_emitente.emt_agencia) and (' +
        'tb_cheque_recebido.chr_numero_conta = tb_cheque_emitente.emt_con' +
        'ta)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_origem = '#39'HOSPEDAGEM'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_id_origem = :id_origem)'
      '   )'
      'order by tb_cheque_recebido.chr_id')
    Left = 376
    Top = 168
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField
      DisplayLabel = 'Venc.Original'
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      DisplayLabel = 'Tipo Cheque'
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emitente'
      FieldName = 'EMT_RSOCIAL_NOME'
      Origin = 'EMT_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_CHEQUE_RECEBIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    Left = 376
    Top = 216
  end
  object fdqryLISTA_MOVIMENTO_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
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
      
        '   left outer join tb_plano_conta on (tb_movimento_caixa.mov_emp' +
        'resa = tb_plano_conta.plc_empresa) and (tb_movimento_caixa.mov_p' +
        'lano_conta = tb_plano_conta.plc_id)'
      
        '   left outer join tb_caixa on (tb_movimento_caixa.mov_empresa =' +
        ' tb_caixa.cax_empresa) and (tb_movimento_caixa.mov_caixa = tb_ca' +
        'ixa.cax_id)'
      
        '   left outer join tb_usuario on (tb_movimento_caixa.mov_usuario' +
        ' = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_movimento_caixa.mov_empresa = :mov_empresa)'
      '      and'
      '      (tb_movimento_caixa.mov_origem = '#39'HOSPEDAGEM'#39')'
      '     and'
      '      (tb_movimento_caixa.mov_id_origem = :id_origem)'
      '   )'
      '   order by tb_movimento_caixa.mov_id desc')
    Left = 520
    Top = 168
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID_ORIGEM'
        DataType = ftInteger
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
  object dsLISTA_MOVIMENTO_CAIXA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOVIMENTO_CAIXA
    Left = 520
    Top = 216
  end
  object fdmtbRECEBIMENTO: TFDMemTable
    IndexFieldNames = 'REC_SEQ'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 676
    Top = 168
    object fdmtbRECEBIMENTOREC_SEQ: TIntegerField
      DisplayLabel = 'Parcela'
      FieldName = 'REC_SEQ'
    end
    object fdmtbRECEBIMENTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vecimento'
      FieldName = 'REC_DT_VENCIMENTO'
    end
    object fdmtbRECEBIMENTOREC_VALOR: TCurrencyField
      DisplayLabel = 'Valor'
      FieldName = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbRECEBIMENTOREC_DIAS: TIntegerField
      DisplayLabel = 'Dias'
      FieldName = 'REC_DIAS'
    end
    object fdmtbRECEBIMENTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
    end
  end
  object dsRECEBIMENTO: TDataSource
    DataSet = fdmtbRECEBIMENTO
    Left = 676
    Top = 216
  end
  object fdqryLISTA_HOSPEDAGEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'WITH LISTA AS ('
      '    SELECT'
      '        CASE'
      
        '            WHEN COALESCE(H.HOS_ID, 0) = 0 AND A.AP_STATUS <> '#39'M' +
        #39' THEN '#39'L'#39
      
        '            WHEN COALESCE(H.HOS_ID, 0) = 0 AND A.AP_STATUS = '#39'M'#39 +
        ' THEN '#39'M'#39
      
        '            WHEN COALESCE(H.HOS_ID, 0) > 0 AND H.HOS_STATUS = '#39'R' +
        #39' THEN '#39'R'#39
      
        '            WHEN COALESCE(H.HOS_ID, 0) > 0 AND H.HOS_STATUS = '#39'F' +
        #39' THEN '#39'F'#39
      '            WHEN COALESCE(H.HOS_ID, 0) > 0 THEN '#39'O'#39
      '        END AS STATUS,'
      '        CASE'
      
        '            WHEN COALESCE(H.HOS_ID, 0) = 0 AND A.AP_STATUS <> '#39'M' +
        #39' THEN HC.HSPC_IMAGEM_LIVRE'
      
        '            WHEN COALESCE(H.HOS_ID, 0) = 0 AND A.AP_STATUS = '#39'M'#39 +
        ' THEN HC.HSPC_IMAGEM_MANUTENCAO'
      
        '            WHEN COALESCE(H.HOS_ID, 0) > 0 AND H.HOS_STATUS = '#39'R' +
        #39' THEN HC.HSPC_IMAGEM_RESERVADO'
      
        '            WHEN COALESCE(H.HOS_ID, 0) > 0 AND H.HOS_STATUS = '#39'F' +
        #39' THEN HC.HSPC_IMAGEM_FINALIZADO'
      
        '            WHEN COALESCE(H.HOS_ID, 0) > 0 THEN HC.HSPC_IMAGEM_O' +
        'CUPADO'
      '        END AS IMAGEM,'
      '        A.AP_ID,'
      '        A.AP_DESCRICAO,'
      '        A.AP_STATUS,'
      '        COALESCE(A.AP_BLOCO, 1) AS AP_BLOCO,'
      '        T.TAP_ABREV,'
      '        T.TAP_DESCRICAO,'
      '        H.HOS_EMPRESA,'
      '        H.HOS_ID,'
      '        H.HOS_STATUS,'
      '        H.HOS_DT_INICIO,'
      '        H.HOS_HR_INICIO,'
      '        H.HOS_DT_TERMINO,'
      '        H.HOS_HR_TERMINO,'
      '        H.HOS_DT_CHEGADA,'
      '        H.HOS_HR_CHEGADA,'
      '        H.HOS_DT_SAIDA,'
      '        H.HOS_HR_SAIDA,'
      '        H.HOS_CLIENTE,'
      '        H.HOS_APARTAMENTO,'
      '        H.HOS_TIPO_APARTAMENTO,'
      '        H.HOS_CONVENIO,'
      '        H.HOS_DT_LANCAMENTO,'
      '        H.HOS_USUARIO,'
      '        H.HOS_PESSOA_RESERVOU,'
      '        H.HOS_TELEFONE_RESERVOU,'
      '        H.HOS_VALOR_DIARIA,'
      '        H.HOS_DESCONTO,'
      '        H.HOS_OBSERVACAO,'
      '        H.HOS_QTDE_HOSPEDE,'
      '        H.HOS_CASAL,'
      '        H.HOS_TOTAL_DIARIA,'
      '        H.HOS_TOTAL_PRODUTOS,'
      '        H.HOS_VALOR_TOTAL,'
      '        H.HOS_VALOR_RECEBER,'
      '        H.HOS_VALOR_RECEBIDO,'
      '        H.HOS_VALOR_DINHEIRO,'
      '        H.HOS_VALOR_ACRESCIMO,'
      '        H.HOS_VALOR_DESCONTO,'
      '        H.HOS_TIPO_ACRESCIMO,'
      '        H.HOS_TIPO_DESCONTO,'
      '        H.HOS_ACRESCIMO,'
      '        H.HOS_VALOR_DIFERENCA,'
      '        H.HOS_CAIXA,'
      '        H.HOS_PLACA,'
      '        H.HOS_DIAS,'
      '        H.HOS_SUB_TOTAL,'
      '        C.CLI_RSOCIAL_NOME,'
      '        CX.CAX_DESCRICAO,'
      '        U.USU_NOME,'
      '        A.AP_STATUS AS AP_SITUACAO'
      '    FROM TB_APARTAMENTO A'
      '    LEFT JOIN TB_HOSPEDAGEM H'
      '           ON H.HOS_EMPRESA = A.AP_EMPRESA'
      '          AND H.HOS_APARTAMENTO = A.AP_ID'
      
        '          AND :DATA BETWEEN H.HOS_DT_CHEGADA AND COALESCE(H.HOS_' +
        'DT_SAIDA, H.HOS_DT_TERMINO, :DATA)'
      '          AND ('
      '                CAST(:MOSTRAR_TUDO AS VARCHAR(1)) = '#39'S'#39
      '                OR H.HOS_STATUS <> '#39'F'#39
      '              )'
      '    LEFT JOIN TB_CLIENTE C'
      '           ON C.CLI_EMPRESA = H.HOS_EMPRESA'
      '          AND C.CLI_ID = H.HOS_CLIENTE'
      '    LEFT JOIN TB_USUARIO U'
      '           ON U.USU_ID = H.HOS_USUARIO'
      '    LEFT JOIN TB_CAIXA CX'
      '           ON CX.CAX_EMPRESA = H.HOS_EMPRESA'
      '          AND CX.CAX_ID = H.HOS_CAIXA'
      '    LEFT JOIN TB_TIPO_AP T'
      '           ON T.TAP_EMPRESA = A.AP_EMPRESA'
      '          AND T.TAP_ID = A.AP_TIPO_AP'
      '    LEFT JOIN TB_HOSP_CONFIG HC'
      '           ON HC.HSPC_EMPRESA = A.AP_EMPRESA'
      '    WHERE A.AP_EMPRESA = :AP_EMPRESA'
      '      AND ('
      '            :AP_ID = 0'
      '            OR A.AP_ID = :AP_ID'
      '          )'
      '      AND ('
      '            :CLIENTE = 0'
      '            OR H.HOS_CLIENTE = :CLIENTE'
      '          )'
      ')'
      'SELECT *'
      'FROM LISTA'
      'WHERE'
      '    ('
      '        CAST(:FILTRO_STATUS AS VARCHAR(1)) = '#39#39
      '        OR STATUS = CAST(:FILTRO_STATUS AS VARCHAR(1))'
      '    )'
      'AND ('
      '        :FILTRO_ANDAR = 0'
      '        OR AP_BLOCO = :FILTRO_ANDAR'
      '    )'
      'ORDER BY'
      '    AP_ID,'
      '    HOS_ID;')
    Left = 72
    Top = 71
    ParamData = <
      item
        Name = 'DATA'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOSTRAR_TUDO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'AP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'AP_ID'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'CLIENTE'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'FILTRO_STATUS'
        DataType = ftFixedChar
        ParamType = ptInput
      end
      item
        Name = 'FILTRO_ANDAR'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryLISTA_HOSPEDAGEMHOS_EMPRESA: TIntegerField
      FieldName = 'HOS_EMPRESA'
      Origin = 'HOS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSPEDAGEMSTATUS: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Origin = 'STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_HOSPEDAGEMHOS_ID: TIntegerField
      DisplayLabel = 'Nr. Controle '
      FieldName = 'HOS_ID'
      Origin = 'HOS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSPEDAGEMHOS_STATUS: TStringField
      DisplayLabel = 'Status Hospedagem'
      FieldName = 'HOS_STATUS'
      Origin = 'HOS_STATUS'
      Size = 1
    end
    object fdqryLISTA_HOSPEDAGEMHOS_DT_INICIO: TDateField
      DisplayLabel = 'Chegada'
      FieldName = 'HOS_DT_INICIO'
      Origin = 'HOS_DT_INICIO'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_HR_INICIO: TTimeField
      DisplayLabel = 'Hora In'#237'cio'
      FieldName = 'HOS_HR_INICIO'
      Origin = 'HOS_HR_INICIO'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_DT_TERMINO: TDateField
      DisplayLabel = 'Sa'#237'da'
      FieldName = 'HOS_DT_TERMINO'
      Origin = 'HOS_DT_TERMINO'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_HR_TERMINO: TTimeField
      DisplayLabel = 'Hora T'#233'rmino'
      FieldName = 'HOS_HR_TERMINO'
      Origin = 'HOS_HR_TERMINO'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_DT_CHEGADA: TDateField
      DisplayLabel = 'Previs'#227'o Chegada'
      FieldName = 'HOS_DT_CHEGADA'
      Origin = 'HOS_DT_CHEGADA'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_HR_CHEGADA: TTimeField
      DisplayLabel = 'Hora Chegada'
      FieldName = 'HOS_HR_CHEGADA'
      Origin = 'HOS_HR_CHEGADA'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_DT_SAIDA: TDateField
      DisplayLabel = 'Previs'#227'o Sa'#237'da'
      FieldName = 'HOS_DT_SAIDA'
      Origin = 'HOS_DT_SAIDA'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_HR_SAIDA: TTimeField
      DisplayLabel = 'Hora Sa'#237'da'
      FieldName = 'HOS_HR_SAIDA'
      Origin = 'HOS_HR_SAIDA'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'HOS_CLIENTE'
      Origin = 'HOS_CLIENTE'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_CONVENIO: TIntegerField
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'HOS_CONVENIO'
      Origin = 'HOS_CONVENIO'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'HOS_DT_LANCAMENTO'
      Origin = 'HOS_DT_LANCAMENTO'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio Reserva'
      FieldName = 'HOS_USUARIO'
      Origin = 'HOS_USUARIO'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_PESSOA_RESERVOU: TStringField
      DisplayLabel = 'Pessoa que Reservou'
      FieldName = 'HOS_PESSOA_RESERVOU'
      Origin = 'HOS_PESSOA_RESERVOU'
      Size = 100
    end
    object fdqryLISTA_HOSPEDAGEMHOS_TELEFONE_RESERVOU: TStringField
      DisplayLabel = 'Tel. Reserva'
      FieldName = 'HOS_TELEFONE_RESERVOU'
      Origin = 'HOS_TELEFONE_RESERVOU'
    end
    object fdqryLISTA_HOSPEDAGEMHOS_QTDE_HOSPEDE: TIntegerField
      DisplayLabel = 'Qtde H'#243'spede'
      FieldName = 'HOS_QTDE_HOSPEDE'
      Origin = 'HOS_QTDE_HOSPEDE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_HOSPEDAGEMCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_HOSPEDAGEMAP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Apto'
      FieldName = 'AP_DESCRICAO'
      Origin = 'AP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_HOSPEDAGEMTAP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Tipo Apartamento'
      FieldName = 'TAP_DESCRICAO'
      Origin = 'TAP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_HOSPEDAGEMUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_HOSPEDAGEMAP_ID: TIntegerField
      DisplayLabel = 'Apto'
      FieldName = 'AP_ID'
      Origin = 'AP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSPEDAGEMTAP_ABREV: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'TAP_ABREV'
      Origin = 'TAP_ABREV'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEMAP_STATUS: TStringField
      FieldName = 'AP_STATUS'
      Origin = 'AP_STATUS'
      Size = 1
    end
    object fdqryLISTA_HOSPEDAGEMHOS_APARTAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_APARTAMENTO'
      Origin = 'HOS_APARTAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEMHOS_TIPO_APARTAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_TIPO_APARTAMENTO'
      Origin = 'HOS_TIPO_APARTAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEMHOS_VALOR_DIARIA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_VALOR_DIARIA'
      Origin = 'HOS_VALOR_DIARIA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMHOS_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_DESCONTO'
      Origin = 'HOS_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMHOS_OBSERVACAO: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_OBSERVACAO'
      Origin = 'HOS_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEMHOS_CASAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_CASAL'
      Origin = 'HOS_CASAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_HOSPEDAGEMHOS_TOTAL_DIARIA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Di'#225'ria'
      FieldName = 'HOS_TOTAL_DIARIA'
      Origin = 'HOS_TOTAL_DIARIA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMHOS_TOTAL_PRODUTOS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Produtos'
      FieldName = 'HOS_TOTAL_PRODUTOS'
      Origin = 'HOS_TOTAL_PRODUTOS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMHOS_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'HOS_VALOR_TOTAL'
      Origin = 'HOS_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMHOS_VALOR_RECEBER: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'total '#224' Receber'
      FieldName = 'HOS_VALOR_RECEBER'
      Origin = 'HOS_VALOR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMHOS_VALOR_RECEBIDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Recebido'
      FieldName = 'HOS_VALOR_RECEBIDO'
      Origin = 'HOS_VALOR_RECEBIDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMHOS_VALOR_DINHEIRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_VALOR_DINHEIRO'
      Origin = 'HOS_VALOR_DINHEIRO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMHOS_VALOR_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Acr'#233'scimo'
      DisplayWidth = 19
      FieldName = 'HOS_VALOR_ACRESCIMO'
      Origin = 'HOS_VALOR_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMHOS_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Desconto'
      FieldName = 'HOS_VALOR_DESCONTO'
      Origin = 'HOS_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMHOS_TIPO_ACRESCIMO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_TIPO_ACRESCIMO'
      Origin = 'HOS_TIPO_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_HOSPEDAGEMHOS_TIPO_DESCONTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_TIPO_DESCONTO'
      Origin = 'HOS_TIPO_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_HOSPEDAGEMHOS_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_ACRESCIMO'
      Origin = 'HOS_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMHOS_VALOR_DIFERENCA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Troco'
      FieldName = 'HOS_VALOR_DIFERENCA'
      Origin = 'HOS_VALOR_DIFERENCA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMHOS_CAIXA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa'
      FieldName = 'HOS_CAIXA'
      Origin = 'HOS_CAIXA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEMHOS_DIAS: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dias'
      FieldName = 'HOS_DIAS'
      Origin = 'HOS_DIAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEMHOS_SUB_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_SUB_TOTAL'
      Origin = 'HOS_SUB_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSPEDAGEMCAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Caixa'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_HOSPEDAGEMAP_SITUACAO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Sit. Atual'
      FieldName = 'AP_SITUACAO'
      Origin = 'AP_STATUS'
      ProviderFlags = []
      Size = 1
    end
    object fdqryLISTA_HOSPEDAGEMHOS_PLACA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Placa'
      FieldName = 'HOS_PLACA'
      Origin = 'HOS_PLACA'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_HOSPEDAGEMIMAGEM: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'IMAGEM'
      Origin = 'IMAGEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_HOSPEDAGEMAP_BLOCO: TIntegerField
      FieldName = 'AP_BLOCO'
      Origin = 'AP_BLOCO'
    end
  end
  object dsLISTA_HOSPEDAGEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_HOSPEDAGEM
    Left = 72
    Top = 119
  end
  object fdqryREL_RESERVA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select'
      '    case '
      
        '         when (coalesce(tb_hospedagem.hos_id, 0) = 0) then '#39'L'#39'  ' +
        '       '
      
        '         when (coalesce(tb_hospedagem.hos_id, 0) > 0) then tb_ho' +
        'spedagem.hos_status                                             ' +
        '        '
      '    end as status,'
      '    tb_hospedagem.hos_id,'
      '    tb_hospedagem.hos_dt_chegada,'
      '    tb_hospedagem.hos_status,'
      '    tb_hospedagem.hos_apartamento,'
      
        '    coalesce(tb_hospedagem.hos_qtde_hospede, 1) as hos_qtde_hosp' +
        'ede,'
      '    tb_hospedagem.hos_cliente,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_apartamento'
      
        '   left outer join tb_hospedagem on (tb_apartamento.ap_empresa =' +
        ' tb_hospedagem.hos_empresa) and (tb_apartamento.ap_id = tb_hospe' +
        'dagem.hos_apartamento) and ((:data between tb_hospedagem.hos_dt_' +
        'chegada and tb_hospedagem.hos_dt_saida))'
      
        '   left outer join tb_cliente on (tb_hospedagem.hos_empresa = tb' +
        '_cliente.cli_empresa) and (tb_hospedagem.hos_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_tipo_ap on (tb_apartamento.ap_empresa = tb' +
        '_tipo_ap.tap_empresa) and (tb_apartamento.ap_tipo_ap = tb_tipo_a' +
        'p.tap_id)'
      'where '
      '   ('
      '      (tb_apartamento.ap_empresa = :ap_empresa)'
      '    and'
      '      (tb_hospedagem.hos_status = '#39'L'#39')'
      '   )'
      'order by tb_hospedagem.hos_apartamento')
    Left = 376
    Top = 266
    ParamData = <
      item
        Name = 'DATA'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'AP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_RESERVASTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Size = 1
    end
    object fdqryREL_RESERVAHOS_DT_CHEGADA: TDateField
      FieldName = 'HOS_DT_CHEGADA'
      Origin = 'HOS_DT_CHEGADA'
    end
    object fdqryREL_RESERVAHOS_STATUS: TStringField
      FieldName = 'HOS_STATUS'
      Origin = 'HOS_STATUS'
      Size = 1
    end
    object fdqryREL_RESERVAHOS_APARTAMENTO: TIntegerField
      FieldName = 'HOS_APARTAMENTO'
      Origin = 'HOS_APARTAMENTO'
    end
    object fdqryREL_RESERVAHOS_QTDE_HOSPEDE: TIntegerField
      FieldName = 'HOS_QTDE_HOSPEDE'
      Origin = 'HOS_QTDE_HOSPEDE'
    end
    object fdqryREL_RESERVAHOS_CLIENTE: TIntegerField
      FieldName = 'HOS_CLIENTE'
      Origin = 'HOS_CLIENTE'
    end
    object fdqryREL_RESERVACLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryREL_RESERVAHOS_ID: TIntegerField
      FieldName = 'HOS_ID'
      Origin = 'HOS_ID'
    end
  end
  object frxdbREL_RESERVA: TfrxDBDataset
    UserName = 'frxDBDatasetRelReserva'
    CloseDataSource = False
    FieldAliases.Strings = (
      'STATUS=STATUS'
      'HOS_DT_CHEGADA=HOS_DT_CHEGADA'
      'HOS_STATUS=HOS_STATUS'
      'HOS_APARTAMENTO=HOS_APARTAMENTO'
      'HOS_QTDE_HOSPEDE=HOS_QTDE_HOSPEDE'
      'HOS_CLIENTE=HOS_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'HOS_ID=HOS_ID')
    DataSet = fdqryREL_RESERVA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 376
    Top = 363
  end
  object frxREL_RESERVA: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43580.440056805560000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      ''
      'procedure DetailData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '              '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 376
    Top = 461
    Datasets = <
      item
        DataSet = frxdbREL_RESERVA
        DataSetName = 'frxDBDatasetRelReserva'
      end
      item
        DataSet = frxdb_REL_RESERVA_HOSP
        DataSetName = 'frxDBDatasetRelReservaHospede'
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
    object RelListagemReserva: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.897650000000000000
        Top = 177.637910000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_RESERVA
        DataSetName = 'frxDBDatasetRelReserva'
        RowCount = 0
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.031496060000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Fill.BackColor = 15461355
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 3.889610000000004000
          Width = 39.488250000000000000
          Height = 15.118120000000000000
          DataField = 'HOS_APARTAMENTO'
          DataSet = frxdbREL_RESERVA
          DataSetName = 'frxDBDatasetRelReserva'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelReserva."HOS_APARTAMENTO"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 44.000000000000000000
          Top = 3.889610000000004000
          Width = 90.283550000000000000
          Height = 15.118120000000000000
          DataField = 'HOS_CLIENTE'
          DataSet = frxdbREL_RESERVA
          DataSetName = 'frxDBDatasetRelReserva'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelReserva."HOS_CLIENTE"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 136.000000000000000000
          Top = 3.889610000000004000
          Width = 505.692950000000000000
          Height = 15.118120000000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxdbREL_RESERVA
          DataSetName = 'frxDBDatasetRelReserva'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelReserva."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 644.000000000000000000
          Top = 3.889610000000004000
          Width = 77.385900000000000000
          Height = 15.118120000000000000
          DataField = 'HOS_QTDE_HOSPEDE'
          DataSet = frxdbREL_RESERVA
          DataSetName = 'frxDBDatasetRelReserva'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelReserva."HOS_QTDE_HOSPEDE"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 23.456710000000000000
        Top = 366.614410000000000000
        Width = 755.906000000000000000
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 99.504020000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 75.826840000000000000
          Width = 755.906000000000000000
          Height = 23.055118110236220000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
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
          Left = 1.559060000000000000
          Top = 37.015770000000010000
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
          Left = 1.559060000000000000
          Top = 58.031540000000010000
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
          Top = 58.031583940000000000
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
          Left = 66.590600000000000000
          Top = 58.031583940000000000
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
          Top = 3.779530000000001000
          Width = 253.228278110000000000
          Height = 51.677167800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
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
          Top = 58.031540000000010000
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
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 79.606370000000000000
          Width = 39.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Apto')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 44.000000000000000000
          Top = 79.606370000000000000
          Width = 90.283550000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 136.000000000000000000
          Top = 80.102350000000000000
          Width = 505.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome H'#243'spede')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 644.000000000000000000
          Top = 80.102350000000000000
          Width = 77.385900000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde H'#243'sp.')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 36.527559060000000000
        Top = 306.141930000000000000
        Width = 755.906000000000000000
        object Memo25: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 36.527559060000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 1.582249999999988000
          Width = 88.724490000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total H'#243'spedes:')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 18.582249999999990000
          Width = 88.724490000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Apto:')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 91.000000000000000000
          Top = 1.582249999999988000
          Width = 77.385900000000000000
          Height = 15.118120000000000000
          DataSet = frxdbREL_RESERVA
          DataSetName = 'frxDBDatasetRelReserva'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetRelReserva."HOS_QTDE_HOSPEDE">,MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 91.000000000000000000
          Top = 18.582249999999990000
          Width = 77.385900000000000000
          Height = 15.118120000000000000
          DataSet = frxdbREL_RESERVA
          DataSetName = 'frxDBDatasetRelReserva'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 222.992270000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'DetailData1OnBeforePrint'
        DataSet = frxdb_REL_RESERVA_HOSP
        DataSetName = 'frxDBDatasetRelReservaHospede'
        Filter = 
          '<frxDBDatasetRelReserva."HOS_ID"> = <frxDBDatasetRelReservaHospe' +
          'de."HHOS_HOSPEDAGEM">'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.031496060000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object frxDBDatasetRelReservaHospedeCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 136.000000000000000000
          Top = 3.007730000000010000
          Width = 505.692950000000000000
          Height = 15.118120000000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxdb_REL_RESERVA_HOSP
          DataSetName = 'frxDBDatasetRelReservaHospede'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelReservaHospede."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object frxDBDatasetRelReservaHospedeHHOS_CLIENTE: TfrxMemoView
          AllowVectorExport = True
          Left = 44.000000000000000000
          Top = 3.007730000000010000
          Width = 90.283550000000000000
          Height = 15.118120000000000000
          DataSet = frxdb_REL_RESERVA_HOSP
          DataSetName = 'frxDBDatasetRelReservaHospede'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelReservaHospede."HHOS_CLIENTE"]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryREL_HOSPEDAGEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select'
      '    tb_hospedagem.hos_id,'
      '    tb_hospedagem.hos_status,'
      '    tb_hospedagem.hos_dt_lancamento,'
      '    tb_hospedagem.hos_dt_inicio,'
      '    tb_hospedagem.hos_hr_inicio,'
      '    tb_hospedagem.hos_dt_termino,'
      '    tb_hospedagem.hos_hr_termino,'
      '    tb_hospedagem.hos_apartamento,'
      '    tb_hospedagem.hos_cliente,'
      '    tb_hospedagem.hos_valor_diaria,'
      '    tb_hospedagem.hos_observacao,'
      '    tb_hospedagem.hos_qtde_hospede,'
      '    tb_hospedagem.hos_total_diaria,'
      '    tb_hospedagem.hos_total_produtos,'
      '    tb_hospedagem.hos_valor_total,'
      '    tb_hospedagem.hos_dias,'
      '    tb_hospedagem.hos_sub_total,'
      '    tb_hospedagem.hos_placa,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_cep,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_apartamento.ap_descricao,'
      '    tb_tipo_ap.tap_abrev'
      'from tb_hospedagem'
      
        '   left outer join tb_apartamento on (tb_hospedagem.hos_empresa ' +
        '= tb_apartamento.ap_empresa) and (tb_hospedagem.hos_apartamento ' +
        '= tb_apartamento.ap_id)'
      
        '   left outer join tb_tipo_ap on (tb_apartamento.ap_empresa = tb' +
        '_tipo_ap.tap_empresa) and (tb_apartamento.ap_tipo_ap = tb_tipo_a' +
        'p.tap_id)'
      
        '   left outer join tb_cliente on (tb_hospedagem.hos_empresa = tb' +
        '_cliente.cli_empresa) and (tb_hospedagem.hos_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade on (tb_cidade.cid_id = tb_cliente.c' +
        'li_cidade)'
      
        '   left outer join tb_estado on (tb_estado.est_id = tb_cidade.ci' +
        'd_estado)'
      'where '
      '   ('
      '      (tb_hospedagem.hos_empresa = :hos_empresa)'
      '    and'
      '      (tb_hospedagem.hos_id = :hos_id)'
      '   )'
      '')
    Left = 520
    Top = 266
    ParamData = <
      item
        Name = 'HOS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HOS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_HOSPEDAGEMHOS_ID: TIntegerField
      FieldName = 'HOS_ID'
      Origin = 'HOS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_HOSPEDAGEMHOS_DT_INICIO: TDateField
      FieldName = 'HOS_DT_INICIO'
      Origin = 'HOS_DT_INICIO'
    end
    object fdqryREL_HOSPEDAGEMHOS_DT_TERMINO: TDateField
      FieldName = 'HOS_DT_TERMINO'
      Origin = 'HOS_DT_TERMINO'
    end
    object fdqryREL_HOSPEDAGEMHOS_CLIENTE: TIntegerField
      FieldName = 'HOS_CLIENTE'
      Origin = 'HOS_CLIENTE'
    end
    object fdqryREL_HOSPEDAGEMHOS_VALOR_DIARIA: TBCDField
      FieldName = 'HOS_VALOR_DIARIA'
      Origin = 'HOS_VALOR_DIARIA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_HOSPEDAGEMHOS_OBSERVACAO: TBlobField
      FieldName = 'HOS_OBSERVACAO'
      Origin = 'HOS_OBSERVACAO'
    end
    object fdqryREL_HOSPEDAGEMHOS_QTDE_HOSPEDE: TIntegerField
      FieldName = 'HOS_QTDE_HOSPEDE'
      Origin = 'HOS_QTDE_HOSPEDE'
    end
    object fdqryREL_HOSPEDAGEMHOS_TOTAL_DIARIA: TBCDField
      FieldName = 'HOS_TOTAL_DIARIA'
      Origin = 'HOS_TOTAL_DIARIA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_HOSPEDAGEMHOS_TOTAL_PRODUTOS: TBCDField
      FieldName = 'HOS_TOTAL_PRODUTOS'
      Origin = 'HOS_TOTAL_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryREL_HOSPEDAGEMHOS_VALOR_TOTAL: TBCDField
      FieldName = 'HOS_VALOR_TOTAL'
      Origin = 'HOS_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_HOSPEDAGEMHOS_DIAS: TIntegerField
      FieldName = 'HOS_DIAS'
      Origin = 'HOS_DIAS'
    end
    object fdqryREL_HOSPEDAGEMHOS_SUB_TOTAL: TBCDField
      FieldName = 'HOS_SUB_TOTAL'
      Origin = 'HOS_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_HOSPEDAGEMCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_HOSPEDAGEMHOS_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'HOS_DT_LANCAMENTO'
      Origin = 'HOS_DT_LANCAMENTO'
    end
    object fdqryREL_HOSPEDAGEMCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryREL_HOSPEDAGEMCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryREL_HOSPEDAGEMCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_HOSPEDAGEMCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_HOSPEDAGEMCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryREL_HOSPEDAGEMCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_HOSPEDAGEMCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_HOSPEDAGEMCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_HOSPEDAGEMEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryREL_HOSPEDAGEMCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_HOSPEDAGEMHOS_HR_INICIO: TTimeField
      FieldName = 'HOS_HR_INICIO'
      Origin = 'HOS_HR_INICIO'
    end
    object fdqryREL_HOSPEDAGEMHOS_HR_TERMINO: TTimeField
      FieldName = 'HOS_HR_TERMINO'
      Origin = 'HOS_HR_TERMINO'
    end
    object fdqryREL_HOSPEDAGEMHOS_APARTAMENTO: TIntegerField
      FieldName = 'HOS_APARTAMENTO'
      Origin = 'HOS_APARTAMENTO'
    end
    object fdqryREL_HOSPEDAGEMAP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'AP_DESCRICAO'
      Origin = 'AP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_HOSPEDAGEMTAP_ABREV: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TAP_ABREV'
      Origin = 'TAP_ABREV'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_HOSPEDAGEMHOS_PLACA: TStringField
      FieldName = 'HOS_PLACA'
      Origin = 'HOS_PLACA'
      Size = 10
    end
    object fdqryREL_HOSPEDAGEMHOS_STATUS: TStringField
      FieldName = 'HOS_STATUS'
      Origin = 'HOS_STATUS'
      Size = 1
    end
  end
  object frxdbREL_HOSPEDAGEM: TfrxDBDataset
    UserName = 'frxDBDatasetRelHospedagem'
    CloseDataSource = False
    FieldAliases.Strings = (
      'HOS_ID=HOS_ID'
      'HOS_DT_INICIO=HOS_DT_INICIO'
      'HOS_DT_TERMINO=HOS_DT_TERMINO'
      'HOS_CLIENTE=HOS_CLIENTE'
      'HOS_VALOR_DIARIA=HOS_VALOR_DIARIA'
      'HOS_OBSERVACAO=HOS_OBSERVACAO'
      'HOS_QTDE_HOSPEDE=HOS_QTDE_HOSPEDE'
      'HOS_TOTAL_DIARIA=HOS_TOTAL_DIARIA'
      'HOS_TOTAL_PRODUTOS=HOS_TOTAL_PRODUTOS'
      'HOS_VALOR_TOTAL=HOS_VALOR_TOTAL'
      'HOS_DIAS=HOS_DIAS'
      'HOS_SUB_TOTAL=HOS_SUB_TOTAL'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'HOS_DT_LANCAMENTO=HOS_DT_LANCAMENTO'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_IE_RG=CLI_IE_RG'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_COMPLEMENTO=CLI_COMPLEMENTO'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA'
      'CLI_CEP=CLI_CEP'
      'HOS_HR_INICIO=HOS_HR_INICIO'
      'HOS_HR_TERMINO=HOS_HR_TERMINO'
      'HOS_APARTAMENTO=HOS_APARTAMENTO'
      'AP_DESCRICAO=AP_DESCRICAO'
      'TAP_ABREV=TAP_ABREV'
      'HOS_PLACA=HOS_PLACA')
    DataSet = fdqryREL_HOSPEDAGEM
    BCDToCurrency = False
    DataSetOptions = []
    Left = 520
    Top = 315
  end
  object frxREL_HOSPEDAGEM: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44958.728553611110000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      
        '  vTotalDiaria, vTotalConsumo, vTotalLigacao: Currency;         ' +
        '                                                  '
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<frxDBDatasetRelHospedagem."HOS_DT_INICIO"> > 0) then'
      '  begin'
      
        '    mmDtEnt.Text := (FormatDateTime('#39'DD/MM/YYYY'#39', <frxDBDatasetR' +
        'elHospedagem."HOS_DT_INICIO">) + '#39' '#39' +'
      
        '                     FormatDateTime('#39'HH:MM:SS'#39', <frxDBDatasetRel' +
        'Hospedagem."HOS_HR_INICIO">));                                  ' +
        '                                                                ' +
        '                                                                ' +
        '                                                                ' +
        '                                                                ' +
        '                                                                ' +
        '                                                                ' +
        '                        '
      '  end;'
      ''
      '  if (<frxDBDatasetRelHospedagem."HOS_DT_TERMINO"> > 0) then'
      '  begin'
      
        '    mmDtSai.Text := (FormatDateTime('#39'DD/MM/YYYY'#39', <frxDBDatasetR' +
        'elHospedagem."HOS_DT_TERMINO">) + '#39' '#39' +'
      
        '                     FormatDateTime('#39'HH:MM:SS'#39', <frxDBDatasetRel' +
        'Hospedagem."HOS_HR_TERMINO">));                                 ' +
        '                                                                ' +
        '                                                                ' +
        '                                                                ' +
        '                                                                ' +
        '                                                                ' +
        '                                                                ' +
        '                         '
      '  end;'
      'end;'
      ''
      'procedure DiariasOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  vTotalDiaria := vTotalDiaria + <frxDBDatasetRelHospDiaria."HOS' +
        'P_VALOR_TOTAL">;                                                ' +
        '                      '
      'end;'
      ''
      'procedure ItensOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  vTotalConsumo := vTotalConsumo + <frxDBDatasetRelHospProduto."' +
        'HPRD_VALOR_TOTAL">;  '
      'end;'
      ''
      'procedure ReportSummary1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  mmTotalHospedagem.Text := FormatFloat('#39'##,##0.00'#39',vTotalDiaria' +
        ' + vTotalConsumo + vTotalLigacao);                              ' +
        '  '
      'end;'
      ''
      'procedure LigacoesOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  vTotalLigacao := vTotalLigacao + <frxDBDatasetRelHospLigacao."' +
        'HLIG_VALOR">;       '
      'end;'
      ''
      'begin'
      '  vTotalDiaria := 0;            '
      '  vTotalConsumo := 0;'
      '  vTotalLigacao := 0;                    '
      'end.')
    Left = 676
    Top = 461
    Datasets = <
      item
        DataSet = frxdbREL_HOSP_DIARIA
        DataSetName = 'frxDBDatasetRelHospDiaria'
      end
      item
        DataSet = frxdbREL_HOSPEDAGEM
        DataSetName = 'frxDBDatasetRelHospedagem'
      end
      item
        DataSet = frxdbREL_HOSP_HSPD
        DataSetName = 'frxDBDatasetRelHospHospedes'
      end
      item
        DataSet = frxdbREL_HOSP_LIGACAO
        DataSetName = 'frxDBDatasetRelHospLigacao'
      end
      item
        DataSet = frxdbREL_HOSP_PROD
        DataSetName = 'frxDBDatasetRelHospProduto'
      end
      item
        DataSet = frxdbREL_HOSP_REC
        DataSetName = 'frxDBDatasetRelHospRecebimento'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vOpcao'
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
    object RelFechamentoHospedagem: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 188.094488190000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Top = 4.228200000000001000
          Width = 755.905511810000000000
          Height = 41.574820240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[<vEmpresa>]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Top = 93.378169050000000000
          Width = 755.906000000000000000
          Height = 3.779520240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Top = 78.228200000000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Controle:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Top = 95.282930950000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Conv'#234'nio:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Top = 110.378169050000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Top = 125.473407140000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Top = 140.425788100000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CNPJ/CPF:')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 79.095238100000000000
          Top = 78.330550000000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospedagem."HOS_ID"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 95.282930950000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelHospedagem."HOS_CLIENTE"] - [frxDBDatasetRelHosp' +
              'edagem."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 110.378169050000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelHospedagem."CLI_ENDERECO"] [frxDBDatasetRelHospe' +
              'dagem."CLI_NUMERO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 125.473407140000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelHospedagem."CID_NOME"] - [frxDBDatasetRelHospeda' +
              'gem."EST_SIGLA"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 140.425788100000000000
          Width = 214.608173980000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospedagem."CLI_CNPJ_CPF"]')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 534.523809520000000000
          Top = 95.282930950000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          AllowVectorExport = True
          Left = 534.571428570000000000
          Top = 110.378169050000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 534.523809520000000000
          Top = 125.473407140000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cep:')
          ParentFont = False
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 534.571428570000000000
          Top = 140.425788100000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'I.E./C.I.:')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 95.282930950000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospedagem."CLI_TELEFONE"]')
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 110.378169050000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospedagem."CLI_BAIRRO"]')
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 125.473407140000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospedagem."CLI_CEP"]')
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 140.425788100000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospedagem."CLI_IE_RG"]')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 180.857142860000000000
          Top = 78.228200000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Emiss'#227'o:')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 241.380952390000000000
          Top = 78.228200000000000000
          Width = 188.976500000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospedagem."HOS_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object Memo122: TfrxMemoView
          AllowVectorExport = True
          Top = 51.228200000000000000
          Width = 755.905511810000000000
          Height = 26.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo93: TfrxMemoView
          AllowVectorExport = True
          Left = 598.000000000000000000
          Top = 78.102350000000000000
          Width = 30.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'g:')
          ParentFont = False
        end
        object mmPage: TfrxMemoView
          AllowVectorExport = True
          Left = 628.000000000000000000
          Top = 78.102350000000000000
          Width = 22.913420000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Page]')
          ParentFont = False
        end
        object mmTotalPages: TfrxMemoView
          AllowVectorExport = True
          Left = 670.000000000000000000
          Top = 78.102350000000000000
          Width = 23.055118110000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TotalPages#]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 651.000000000000000000
          Top = 78.102350000000000000
          Width = 19.133890000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'de')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Top = 156.102350000000000000
          Width = 755.906000000000000000
          Height = 3.779520240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Top = 156.102350000000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Apartamento:')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 156.102350000000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospedagem."HOS_APARTAMENTO"]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Top = 171.102350000000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Tipo Apto:')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 171.102350000000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospedagem."TAP_ABREV"]')
          ParentFont = False
        end
        object mmTitDtEnt: TfrxMemoView
          AllowVectorExport = True
          Left = 278.000000000000000000
          Top = 157.102350000000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Data Entrada:')
          ParentFont = False
        end
        object mmDtEnt: TfrxMemoView
          AllowVectorExport = True
          Left = 356.857142860000000000
          Top = 157.102350000000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelHospedagem."HOS_DT_INICIO"] [frxDBDatasetRelHosp' +
              'edagem."HOS_HR_INICIO"]')
          ParentFont = False
        end
        object mmTitDtSai: TfrxMemoView
          AllowVectorExport = True
          Left = 278.000000000000000000
          Top = 172.102350000000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Data Sa'#237'da:')
          ParentFont = False
        end
        object mmDtSai: TfrxMemoView
          AllowVectorExport = True
          Left = 356.857142860000000000
          Top = 172.102350000000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelHospedagem."HOS_DT_TERMINO"] [frxDBDatasetRelHos' +
              'pedagem."HOS_HR_TERMINO"]')
          ParentFont = False
        end
      end
      object Itens: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 578.268090000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'ItensOnBeforePrint'
        DataSet = frxdbREL_HOSP_PROD
        DataSetName = 'frxDBDatasetRelHospProduto'
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo2: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 1.889763779999953000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataField = 'HPRD_PRODUTO'
          DataSet = frxdbREL_HOSP_PROD
          DataSetName = 'frxDBDatasetRelHospProduto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelHospProduto."HPRD_PRODUTO"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 64.047619050000000000
          Top = 1.889763780000067000
          Width = 448.251968500000000000
          Height = 15.118110240000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbREL_HOSP_PROD
          DataSetName = 'frxDBDatasetRelHospProduto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospProduto."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 515.370078740000100000
          Top = 1.889763779999953000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_HOSP_PROD
          DataSetName = 'frxDBDatasetRelHospProduto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelHospProduto."HPRD_UNIDADE"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 548.448818900000000000
          Top = 1.889763780000067000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          DataField = 'HPRD_QUANTIDADE'
          DataSet = frxdbREL_HOSP_PROD
          DataSetName = 'frxDBDatasetRelHospProduto'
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
            '[frxDBDatasetRelHospProduto."HPRD_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 617.761904760000000000
          Top = 1.889763779999953000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_HOSP_PROD
          DataSetName = 'frxDBDatasetRelHospProduto'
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
            
              '[<frxDBDatasetRelHospProduto."HPRD_VALOR_TOTAL"> / <frxDBDataset' +
              'RelHospProduto."HPRD_QUANTIDADE">]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 684.205151580000000000
          Top = 1.889763780000067000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          DataField = 'HPRD_VALOR_TOTAL'
          DataSet = frxdbREL_HOSP_PROD
          DataSetName = 'frxDBDatasetRelHospProduto'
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
            '[frxDBDatasetRelHospProduto."HPRD_VALOR_TOTAL"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 117.102184020000000000
        Top = 869.291900000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'ReportSummary1OnBeforePrint'
        object Memo58: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 117.102184020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 553.181487080000000000
          Top = 61.291123780000030000
          Width = 114.543287560000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Hospedagem:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTotalHospedagem: TfrxMemoView
          AllowVectorExport = True
          Left = 668.220904490000000000
          Top = 61.291123780000030000
          Width = 85.795275590000000000
          Height = 18.897640240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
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
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 553.000000000000000000
          Top = 3.291123780000021000
          Width = 114.897647560000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Di'#225'ria:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 668.220904490000000000
          Top = 3.291123780000021000
          Width = 85.795275590000000000
          Height = 18.897640240000000000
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
            '[SUM(<frxDBDatasetRelHospDiaria."HOSP_VALOR_TOTAL">,Diarias)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 553.000000000000000000
          Top = 22.291123780000020000
          Width = 114.897647560000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Consumo:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 668.220904490000000000
          Top = 22.291123780000020000
          Width = 85.795275590000000000
          Height = 18.897640240000000000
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
            '[SUM(<frxDBDatasetRelHospProduto."HPRD_VALOR_TOTAL">,Itens)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetRelHospedagemHOS_OBSERVACAO: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 3.291123780000021000
          Width = 544.370130000000000000
          Height = 57.118120000000000000
          DataSet = frxdbREL_HOSPEDAGEM
          DataSetName = 'frxDBDatasetRelHospedagem'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Observa'#231#227'o:'
            '[frxDBDatasetRelHospedagem."HOS_OBSERVACAO"]')
          ParentFont = False
        end
        object Memo100: TfrxMemoView
          AllowVectorExport = True
          Left = 552.811380000000000000
          Top = 41.574830000000020000
          Width = 114.897647560000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Ligacao:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo107: TfrxMemoView
          AllowVectorExport = True
          Left = 668.032284490000000000
          Top = 41.574830000000020000
          Width = 85.795275590000000000
          Height = 18.897640240000000000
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
            '[SUM(<frxDBDatasetRelHospLigacao."HLIG_VALOR">,Ligacoes)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Recebimentos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 684.094930000000000000
        Width = 755.906000000000000000
        DataSet = frxdbREL_HOSP_REC
        DataSetName = 'frxDBDatasetRelHospRecebimento'
        RowCount = 0
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779527698000
          Width = 448.251968500000000000
          Height = 15.118110240000000000
          DataField = 'REC_ESPECIE_MOEDA'
          DataSet = frxdbREL_HOSP_REC
          DataSetName = 'frxDBDatasetRelHospRecebimento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospRecebimento."REC_ESPECIE_MOEDA"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 684.205151580000000000
          Top = 1.889763779527698000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          DataField = 'REC_VALOR'
          DataSet = frxdbREL_HOSP_REC
          DataSetName = 'frxDBDatasetRelHospRecebimento'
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
            '[frxDBDatasetRelHospRecebimento."REC_VALOR"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
      end
      object CabecalhoConsumo: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 42.677180000000000000
        Top = 514.016080000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRelHospProduto."PGRU_DESCRICAO"'
        object Memo18: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 27.559069760000000000
          Width = 755.906000000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 27.559069760000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Produto')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 64.047619050000000000
          Top = 27.559069760000000000
          Width = 448.251968500000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 515.370078740000000000
          Top = 27.559069760000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Uni')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 548.448818900000000000
          Top = 27.559069760000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 617.761904760000000000
          Top = 27.559069760000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 684.205151580000000000
          Top = 27.559069760000000000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Item')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Top = 0.889609999999947800
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelHospProduto."PGRU_DESCRICAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 42.677180000000000000
        Top = 619.842920000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRelHospRecebimento."REC_EMPRESA"'
        object Memo16: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 27.559069760000000000
          Width = 239.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o Recebimento')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 684.205151580000000000
          Top = 27.559069760000000000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Pago')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 27.559069760000000000
          Width = 755.906000000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Top = 0.755905510000047700
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'Recebimentos')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object CabecalhoDiaria: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 42.708661420000000000
        Top = 404.409710000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRelHospDiaria."HOSP_EMPRESA"'
        object Memo26: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 27.590551180000000000
          Width = 755.906000000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 27.590551180000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 166.448818900000000000
          Top = 27.590551180000000000
          Width = 97.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde H'#243'sp.')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 66.047619050000000000
          Top = 27.590551180000000000
          Width = 97.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Di'#225'ria')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 267.205151580000000000
          Top = 27.590551180000000000
          Width = 97.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'Di'#225'rias')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 394.000000000000000000
          Top = 27.590551180000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data')
          ParentFont = False
        end
        object Memo87: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 558.448818900000000000
          Top = 27.590551180000000000
          Width = 97.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde H'#243'sp.')
          ParentFont = False
        end
        object Memo88: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 458.047619050000000000
          Top = 27.590551180000000000
          Width = 97.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Di'#225'ria')
          ParentFont = False
        end
        object Memo89: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 659.205151580000000000
          Top = 27.590551180000000000
          Width = 97.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
        end
      end
      object Diarias: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 468.661720000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'DiariasOnBeforePrint'
        Columns = 2
        ColumnWidth = 393.070866141732000000
        DataSet = frxdbREL_HOSP_DIARIA
        DataSetName = 'frxDBDatasetRelHospDiaria'
        RowCount = 0
        object Memo47: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 4.149350000000027000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataField = 'HOSP_DATA'
          DataSet = frxdbREL_HOSP_DIARIA
          DataSetName = 'frxDBDatasetRelHospDiaria'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelHospDiaria."HOSP_DATA"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 66.047619050000000000
          Top = 4.149350000000027000
          Width = 97.252010000000000000
          Height = 15.118110240000000000
          DataField = 'HOSP_VALOR_DIARIA'
          DataSet = frxdbREL_HOSP_DIARIA
          DataSetName = 'frxDBDatasetRelHospDiaria'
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
            '[frxDBDatasetRelHospDiaria."HOSP_VALOR_DIARIA"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 166.448818900000000000
          Top = 4.149350000000027000
          Width = 97.252010000000000000
          Height = 15.118110240000000000
          DataField = 'HOSP_QTDE'
          DataSet = frxdbREL_HOSP_DIARIA
          DataSetName = 'frxDBDatasetRelHospDiaria'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelHospDiaria."HOSP_QTDE"]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 267.205151580000000000
          Top = 4.149350000000027000
          Width = 97.252010000000000000
          Height = 15.118110240000000000
          DataField = 'HOSP_VALOR_TOTAL'
          DataSet = frxdbREL_HOSP_DIARIA
          DataSetName = 'frxDBDatasetRelHospDiaria'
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
            '[frxDBDatasetRelHospDiaria."HOSP_VALOR_TOTAL"]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 28.110080000000000000
        Top = 268.346630000000000000
        Width = 755.906000000000000000
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Top = 1.653369999999995000
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Hospedes')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 62.677180000000000000
        Top = 317.480520000000000000
        Width = 755.906000000000000000
        DataSet = frxdbREL_HOSP_HSPD
        DataSetName = 'frxDBDatasetRelHospHospedes'
        RowCount = 0
        object Memo86: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 62.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 0.519479999999987300
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Nome:')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 15.614718100000010000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 30.709956190000010000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 45.662337149999990000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CPF:')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          AllowVectorExport = True
          Left = 79.857142860000000000
          Top = 0.519479999999987300
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelHospHospedes."HHOS_CLIENTE"] - [frxDBDatasetRelH' +
              'ospHospedes."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo66: TfrxMemoView
          AllowVectorExport = True
          Left = 79.857142860000000000
          Top = 15.614718100000010000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelHospHospedes."CLI_ENDERECO"] [frxDBDatasetRelHos' +
              'pHospedes."CLI_NUMERO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 79.857142860000000000
          Top = 30.709956190000010000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelHospHospedes."CID_NOME"] - [frxDBDatasetRelHospH' +
              'ospedes."EST_SIGLA"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 79.857142860000000000
          Top = 45.662337149999990000
          Width = 214.608173980000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospHospedes."CLI_CNPJ_CPF"]')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 535.523809520000000000
          Top = 0.519479999999987300
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 535.571428570000000000
          Top = 15.614718100000010000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 535.523809520000000000
          Top = 30.709956190000010000
          Width = 68.031540000000010000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cep:')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 326.571428570000000000
          Top = 45.662337149999990000
          Width = 26.456710000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Doc:')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Left = 604.047619050000000000
          Top = 0.519479999999987300
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          DataField = 'CLI_TELEFONE'
          DataSet = frxdbREL_HOSP_HSPD
          DataSetName = 'frxDBDatasetRelHospHospedes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospHospedes."CLI_TELEFONE"]')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 604.047619050000000000
          Top = 15.614718100000010000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospHospedes."CLI_BAIRRO"]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 604.047619050000000000
          Top = 30.709956190000010000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospHospedes."CLI_CEP"]')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 353.047619050000000000
          Top = 45.662337149999990000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospHospedes."CLI_IE_RG"]')
          ParentFont = False
        end
        object Memo108: TfrxMemoView
          AllowVectorExport = True
          Left = 535.693260000000000000
          Top = 45.354359999999990000
          Width = 68.031540000000010000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Placa:')
          ParentFont = False
        end
        object Memo109: TfrxMemoView
          AllowVectorExport = True
          Left = 604.217069530000000000
          Top = 45.354359999999990000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          DataField = 'HHOS_PLACA'
          DataSet = frxdbREL_HOSP_HSPD
          DataSetName = 'frxDBDatasetRelHospHospedes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospHospedes."HHOS_PLACA"]')
          ParentFont = False
        end
      end
      object CabecalhoLigacao: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 42.677180000000000000
        Top = 725.669760000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRelHospRecebimento."REC_EMPRESA"'
        object Memo90: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 27.559069760000000000
          Width = 755.906000000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo91: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 0.897650000000000000
          Top = 27.559069760000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Ramal')
          ParentFont = False
        end
        object Memo92: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 43.945269050000000000
          Top = 27.559069760000000000
          Width = 92.976148500000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data')
          ParentFont = False
        end
        object Memo94: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 139.031488740000000000
          Top = 27.559069760000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Hora')
          ParentFont = False
        end
        object Memo95: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 201.535398900000000000
          Top = 27.559069760000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dura'#231#227'o')
          ParentFont = False
        end
        object Memo96: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 355.068954760000000000
          Top = 27.559069760000000000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Telefone')
          ParentFont = False
        end
        object Memo97: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 470.087031580000000000
          Top = 27.559069760000000000
          Width = 79.370088500000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor (R$)')
          ParentFont = False
        end
        object Memo98: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Liga'#231#245'es')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Ligacoes: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 789.921770000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'LigacoesOnBeforePrint'
        DataSet = frxdbREL_HOSP_LIGACAO
        DataSetName = 'frxDBDatasetRelHospLigacao'
        RowCount = 0
        object Memo101: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo99: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779999953000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataField = 'HLIG_APTO'
          DataSet = frxdbREL_HOSP_LIGACAO
          DataSetName = 'frxDBDatasetRelHospLigacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelHospLigacao."HLIG_APTO"]')
          ParentFont = False
        end
        object Memo102: TfrxMemoView
          AllowVectorExport = True
          Left = 43.945269050000000000
          Top = 1.889763779999953000
          Width = 92.976148500000000000
          Height = 15.118110240000000000
          DataField = 'HLIG_DATA'
          DataSet = frxdbREL_HOSP_LIGACAO
          DataSetName = 'frxDBDatasetRelHospLigacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelHospLigacao."HLIG_DATA"]')
          ParentFont = False
        end
        object Memo103: TfrxMemoView
          AllowVectorExport = True
          Left = 139.031488740000000000
          Top = 1.889763779999953000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataField = 'HLIG_HORA'
          DataSet = frxdbREL_HOSP_LIGACAO
          DataSetName = 'frxDBDatasetRelHospLigacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelHospLigacao."HLIG_HORA"]')
          ParentFont = False
        end
        object Memo104: TfrxMemoView
          AllowVectorExport = True
          Left = 201.535398900000000000
          Top = 1.889763779999953000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          DataField = 'HLIG_DURACAO'
          DataSet = frxdbREL_HOSP_LIGACAO
          DataSetName = 'frxDBDatasetRelHospLigacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelHospLigacao."HLIG_DURACAO"]')
          ParentFont = False
        end
        object Memo105: TfrxMemoView
          AllowVectorExport = True
          Left = 355.068954760000000000
          Top = 1.889763779999953000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          DataField = 'HLIG_TELEFONE'
          DataSet = frxdbREL_HOSP_LIGACAO
          DataSetName = 'frxDBDatasetRelHospLigacao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelHospLigacao."HLIG_TELEFONE"]')
          ParentFont = False
        end
        object Memo106: TfrxMemoView
          AllowVectorExport = True
          Left = 470.087031580000000000
          Top = 1.889763779999953000
          Width = 79.370088500000000000
          Height = 15.118110240000000000
          DataField = 'HLIG_VALOR'
          DataSet = frxdbREL_HOSP_LIGACAO
          DataSetName = 'frxDBDatasetRelHospLigacao'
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
            '[frxDBDatasetRelHospLigacao."HLIG_VALOR"]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryREL_HOSP_PROD: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_hosp_produto.hprd_hospedagem,'
      '    tb_hosp_produto.hprd_produto,'
      '    tb_hosp_produto.hprd_unidade,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      
        '    sum(coalesce(tb_hosp_produto.hprd_quantidade, 0)) as hprd_qu' +
        'antidade,'
      
        '    sum(coalesce(tb_hosp_produto.hprd_valor_total, 0)) as hprd_v' +
        'alor_total'
      'from tb_hosp_produto'
      
        '   left outer join tb_produto on (tb_hosp_produto.hprd_empresa =' +
        ' tb_produto.prd_empresa) and (tb_hosp_produto.hprd_produto = tb_' +
        'produto.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_prod_grupo.pgru_empresa ' +
        '= tb_produto.prd_empresa) and (tb_prod_grupo.pgru_id = tb_produt' +
        'o.prd_grupo)'
      'where '
      '   ('
      '      (tb_hosp_produto.hprd_empresa = :hprd_empresa)'
      '   and '
      '      (tb_hosp_produto.hprd_hospedagem = :hprd_hospedagem)'
      '   )'
      'group by tb_hosp_produto.hprd_hospedagem,'
      '         tb_hosp_produto.hprd_produto,'
      '         tb_hosp_produto.hprd_unidade,'
      '         tb_produto.prd_descricao,'
      '         tb_prod_grupo.pgru_descricao'
      'order by tb_prod_grupo.pgru_descricao'
      '')
    Left = 520
    Top = 363
    ParamData = <
      item
        Name = 'HPRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HPRD_HOSPEDAGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_HOSP_PRODHPRD_HOSPEDAGEM: TIntegerField
      FieldName = 'HPRD_HOSPEDAGEM'
      Origin = 'HPRD_HOSPEDAGEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_HOSP_PRODHPRD_PRODUTO: TIntegerField
      FieldName = 'HPRD_PRODUTO'
      Origin = 'HPRD_PRODUTO'
    end
    object fdqryREL_HOSP_PRODHPRD_UNIDADE: TStringField
      FieldName = 'HPRD_UNIDADE'
      Origin = 'HPRD_UNIDADE'
      Size = 3
    end
    object fdqryREL_HOSP_PRODPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryREL_HOSP_PRODPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_HOSP_PRODHPRD_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HPRD_QUANTIDADE'
      Origin = 'HPRD_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryREL_HOSP_PRODHPRD_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HPRD_VALOR_TOTAL'
      Origin = 'HPRD_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object frxdbREL_HOSP_PROD: TfrxDBDataset
    UserName = 'frxDBDatasetRelHospProduto'
    CloseDataSource = False
    FieldAliases.Strings = (
      'HPRD_HOSPEDAGEM=HPRD_HOSPEDAGEM'
      'HPRD_PRODUTO=HPRD_PRODUTO'
      'HPRD_UNIDADE=HPRD_UNIDADE'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'HPRD_QUANTIDADE=HPRD_QUANTIDADE'
      'HPRD_VALOR_TOTAL=HPRD_VALOR_TOTAL')
    DataSet = fdmREL_HOSP_PRODUTO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 824
    Top = 512
  end
  object fdqryREL_HOSP_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select'
      '    tb_recebimento.rec_empresa,'
      
        '    case when tb_recebimento.rec_especie_moeda = '#39'CH'#39' then '#39'CHEQ' +
        'UE'#39
      
        '         when tb_recebimento.rec_especie_moeda = '#39'CC'#39' then '#39'CART' +
        'AO CREDITO'#39
      
        '         when tb_recebimento.rec_especie_moeda = '#39'DN'#39' then '#39'DINH' +
        'EIRO'#39
      
        '         when tb_recebimento.rec_especie_moeda = '#39'PZ'#39' then '#39'PRAZ' +
        'O'#39
      
        '         when tb_recebimento.rec_especie_moeda = '#39'CD'#39' then '#39'CART' +
        'AO DEBITO'#39
      '    end as rec_especie_moeda,'
      '    sum(coalesce(tb_recebimento.rec_valor, 0)) as rec_valor'
      'from tb_recebimento'
      'where'
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'HOSPEDAGEM'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   )'
      'group by tb_recebimento.rec_empresa, rec_especie_moeda'
      '')
    Left = 676
    Top = 266
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_HOSP_RECREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_HOSP_RECREC_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ESPECIE_MOEDA'
      Origin = 'REC_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 14
    end
    object fdqryREL_HOSP_RECREC_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbREL_HOSP_REC: TfrxDBDataset
    UserName = 'frxDBDatasetRelHospRecebimento'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_EMPRESA=REC_EMPRESA'
      'REC_ESPECIE_MOEDA=REC_ESPECIE_MOEDA'
      'REC_VALOR=REC_VALOR')
    DataSet = fdqryREL_HOSP_REC
    BCDToCurrency = False
    DataSetOptions = []
    Left = 676
    Top = 315
  end
  object fdmREL_HOSP_DIARIA: TFDMemTable
    Active = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 824
    Top = 364
    object fdqryREL_HOSP_DIARIAHOSP_DATA: TDateField
      FieldName = 'HOSP_DATA'
    end
    object fdqryREL_HOSP_DIARIAHOSP_QTDE: TIntegerField
      FieldName = 'HOSP_QTDE'
    end
    object fdqryREL_HOSP_DIARIAHOSP_VALOR_DIARIA: TCurrencyField
      FieldName = 'HOSP_VALOR_DIARIA'
    end
    object fdqryREL_HOSP_DIARIAHOSP_VALOR_TOTAL: TCurrencyField
      FieldName = 'HOSP_VALOR_TOTAL'
    end
    object fdqryREL_HOSP_DIARIAHOSP_EMPRESA: TIntegerField
      FieldName = 'HOSP_EMPRESA'
    end
  end
  object frxdbREL_HOSP_DIARIA: TfrxDBDataset
    UserName = 'frxDBDatasetRelHospDiaria'
    CloseDataSource = False
    FieldAliases.Strings = (
      'HOSP_DATA=HOSP_DATA'
      'HOSP_QTDE=HOSP_QTDE'
      'HOSP_VALOR_DIARIA=HOSP_VALOR_DIARIA'
      'HOSP_VALOR_TOTAL=HOSP_VALOR_TOTAL'
      'HOSP_EMPRESA=HOSP_EMPRESA')
    DataSet = fdmREL_HOSP_DIARIA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 824
    Top = 462
  end
  object fdqryREL_HOSP_HSPD: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_hosp_hospede.hhos_empresa,'
      '    tb_hosp_hospede.hhos_hospedagem,'
      '    tb_hosp_hospede.hhos_sequencia,'
      '    tb_hosp_hospede.hhos_data_chegada,'
      '    tb_hosp_hospede.hhos_hora_chegada,'
      '    tb_hosp_hospede.hhos_data_saida,'
      '    tb_hosp_hospede.hhos_hora_saida,'
      '    tb_hosp_hospede.hhos_dt_lancamento,'
      '    tb_hosp_hospede.hhos_usuario,'
      '    tb_hosp_hospede.hhos_cliente,'
      '    tb_hosp_hospede.hhos_observacao,'
      '    tb_usuario.usu_nome,'
      '    tb_hosp_hospede.hhos_placa,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_cep,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla'
      'from tb_hosp_hospede'
      
        '   left outer join tb_usuario on (tb_hosp_hospede.hhos_usuario =' +
        ' tb_usuario.usu_id)'
      
        '   left outer join tb_cliente on (tb_hosp_hospede.hhos_empresa =' +
        ' tb_cliente.cli_empresa) and (tb_hosp_hospede.hhos_cliente = tb_' +
        'cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cidade.cid_id = tb_cliente.c' +
        'li_cidade)'
      
        '   left outer join tb_estado on (tb_estado.est_id = tb_cidade.ci' +
        'd_estado)'
      'where '
      '   ('
      '      (tb_hosp_hospede.hhos_empresa = :hhos_empresa)'
      '   and '
      '      (tb_hosp_hospede.hhos_hospedagem = :hhos_hospedagem)'
      '   )'
      'order by tb_hosp_hospede.hhos_sequencia')
    Left = 820
    Top = 266
    ParamData = <
      item
        Name = 'HHOS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HHOS_HOSPEDAGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_HOSP_HSPDHHOS_EMPRESA: TIntegerField
      FieldName = 'HHOS_EMPRESA'
      Origin = 'HHOS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_HOSP_HSPDHHOS_HOSPEDAGEM: TIntegerField
      FieldName = 'HHOS_HOSPEDAGEM'
      Origin = 'HHOS_HOSPEDAGEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_HOSP_HSPDHHOS_SEQUENCIA: TIntegerField
      FieldName = 'HHOS_SEQUENCIA'
      Origin = 'HHOS_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_HOSP_HSPDHHOS_DATA_CHEGADA: TDateField
      FieldName = 'HHOS_DATA_CHEGADA'
      Origin = 'HHOS_DATA_CHEGADA'
    end
    object fdqryREL_HOSP_HSPDHHOS_HORA_CHEGADA: TTimeField
      FieldName = 'HHOS_HORA_CHEGADA'
      Origin = 'HHOS_HORA_CHEGADA'
    end
    object fdqryREL_HOSP_HSPDHHOS_DATA_SAIDA: TDateField
      FieldName = 'HHOS_DATA_SAIDA'
      Origin = 'HHOS_DATA_SAIDA'
    end
    object fdqryREL_HOSP_HSPDHHOS_HORA_SAIDA: TTimeField
      FieldName = 'HHOS_HORA_SAIDA'
      Origin = 'HHOS_HORA_SAIDA'
    end
    object fdqryREL_HOSP_HSPDHHOS_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'HHOS_DT_LANCAMENTO'
      Origin = 'HHOS_DT_LANCAMENTO'
    end
    object fdqryREL_HOSP_HSPDHHOS_USUARIO: TIntegerField
      FieldName = 'HHOS_USUARIO'
      Origin = 'HHOS_USUARIO'
    end
    object fdqryREL_HOSP_HSPDHHOS_CLIENTE: TIntegerField
      FieldName = 'HHOS_CLIENTE'
      Origin = 'HHOS_CLIENTE'
    end
    object fdqryREL_HOSP_HSPDHHOS_OBSERVACAO: TStringField
      FieldName = 'HHOS_OBSERVACAO'
      Origin = 'HHOS_OBSERVACAO'
      Size = 1000
    end
    object fdqryREL_HOSP_HSPDUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_HOSP_HSPDHHOS_PLACA: TStringField
      FieldName = 'HHOS_PLACA'
      Origin = 'HHOS_PLACA'
      Size = 10
    end
    object fdqryREL_HOSP_HSPDCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_HOSP_HSPDCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryREL_HOSP_HSPDCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryREL_HOSP_HSPDCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_HOSP_HSPDCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_HOSP_HSPDCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryREL_HOSP_HSPDCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_HOSP_HSPDCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_HOSP_HSPDCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_HOSP_HSPDCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_HOSP_HSPDEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object frxdbREL_HOSP_HSPD: TfrxDBDataset
    UserName = 'frxDBDatasetRelHospHospedes'
    CloseDataSource = False
    FieldAliases.Strings = (
      'HHOS_EMPRESA=HHOS_EMPRESA'
      'HHOS_HOSPEDAGEM=HHOS_HOSPEDAGEM'
      'HHOS_SEQUENCIA=HHOS_SEQUENCIA'
      'HHOS_DATA_CHEGADA=HHOS_DATA_CHEGADA'
      'HHOS_HORA_CHEGADA=HHOS_HORA_CHEGADA'
      'HHOS_DATA_SAIDA=HHOS_DATA_SAIDA'
      'HHOS_HORA_SAIDA=HHOS_HORA_SAIDA'
      'HHOS_DT_LANCAMENTO=HHOS_DT_LANCAMENTO'
      'HHOS_USUARIO=HHOS_USUARIO'
      'HHOS_CLIENTE=HHOS_CLIENTE'
      'HHOS_OBSERVACAO=HHOS_OBSERVACAO'
      'USU_NOME=USU_NOME'
      'HHOS_PLACA=HHOS_PLACA'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_IE_RG=CLI_IE_RG'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_COMPLEMENTO=CLI_COMPLEMENTO'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_CEP=CLI_CEP'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA')
    DataSet = fdqryREL_HOSP_HSPD
    BCDToCurrency = False
    DataSetOptions = []
    Left = 820
    Top = 315
  end
  object fdqryLISTA_APTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      ' select'
      '    tb_apartamento.ap_empresa,'
      '    tb_apartamento.ap_id,'
      '    tb_apartamento.ap_descricao,'
      '    tb_apartamento.ap_tipo_ap,'
      '    tb_apartamento.ap_valor_diaria,'
      '    tb_apartamento.ap_ramal,'
      '    tb_apartamento.ap_status,'
      '    tb_tipo_ap.tap_descricao,'
      '    tb_tipo_ap.tap_abrev'
      ' from tb_apartamento'
      
        '    left outer join tb_tipo_ap on (tb_apartamento.ap_empresa = t' +
        'b_tipo_ap.tap_empresa) and (tb_apartamento.ap_tipo_ap = tb_tipo_' +
        'ap.tap_id)'
      ' where'
      '     (tb_apartamento.ap_empresa = :ap_empresa)'
      'order by tb_apartamento.ap_descricao')
    Left = 221
    Top = 266
    ParamData = <
      item
        Name = 'AP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_APTOAP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'AP_ID'
      Origin = 'AP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_APTOAP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'AP_DESCRICAO'
      Origin = 'AP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_APTOAP_TIPO_AP: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'AP_TIPO_AP'
      Origin = 'AP_TIPO_AP'
    end
    object fdqryLISTA_APTOAP_VALOR_DIARIA: TBCDField
      DisplayLabel = 'Valor Di'#225'ria'
      FieldName = 'AP_VALOR_DIARIA'
      Origin = 'AP_VALOR_DIARIA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTOAP_RAMAL: TStringField
      DisplayLabel = 'Ramal'
      FieldName = 'AP_RAMAL'
      Origin = 'AP_RAMAL'
      Size = 10
    end
    object fdqryLISTA_APTOTAP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Apto'
      FieldName = 'TAP_DESCRICAO'
      Origin = 'TAP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_APTOTAP_ABREV: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Abreviatura'
      FieldName = 'TAP_ABREV'
      Origin = 'TAP_ABREV'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTOAP_STATUS: TStringField
      FieldName = 'AP_STATUS'
      Origin = 'AP_STATUS'
      Size = 1
    end
  end
  object dsLISTA_APTO: TDataSource
    DataSet = fdqryLISTA_APTO
    Left = 221
    Top = 315
  end
  object fdmREL_HOSP_PRODUTO: TFDMemTable
    Active = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 824
    Top = 413
    object fdqryREL_HOSP_PRODUTOHPRD_HOSPEDAGEM: TIntegerField
      FieldName = 'HPRD_HOSPEDAGEM'
    end
    object fdqryREL_HOSP_PRODUTOHPRD_PRODUTO: TIntegerField
      FieldName = 'HPRD_PRODUTO'
    end
    object fdqryREL_HOSP_PRODUTOHPRD_UNIDADE: TStringField
      FieldName = 'HPRD_UNIDADE'
      Size = 3
    end
    object fdqryREL_HOSP_PRODUTOPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Size = 255
    end
    object fdqryREL_HOSP_PRODUTOPGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryREL_HOSP_PRODUTOHPRD_QUANTIDADE: TCurrencyField
      FieldName = 'HPRD_QUANTIDADE'
    end
    object fdqryREL_HOSP_PRODUTOHPRD_VALOR_TOTAL: TCurrencyField
      FieldName = 'HPRD_VALOR_TOTAL'
    end
  end
  object fdqryLISTA_HOSP_VALORES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_hosp_valores.hosv_empresa,'
      '    tb_hosp_valores.hosv_hospedagem,'
      '    tb_hosp_valores.hosv_data_valor,'
      '    tb_hosp_valores.hosv_novo_valor,'
      '    tb_hosp_valores.hosv_qtde_hospede'
      'from tb_hosp_valores'
      'where '
      '   ('
      '      (tb_hosp_valores.hosv_empresa = :hosv_empresa)'
      '    and'
      '      (tb_hosp_valores.hosv_hospedagem = :hosv_hospedagem)'
      '   )'
      'order by tb_hosp_valores.hosv_data_valor')
    Left = 72
    Top = 363
    ParamData = <
      item
        Name = 'HOSV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HOSV_HOSPEDAGEM'
        ParamType = ptInput
      end>
    object fdqryLISTA_HOSP_VALORESHOSV_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'HOSV_EMPRESA'
      Origin = 'HOSV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSP_VALORESHOSV_HOSPEDAGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Hospedagem'
      FieldName = 'HOSV_HOSPEDAGEM'
      Origin = 'HOSV_HOSPEDAGEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSP_VALORESHOSV_DATA_VALOR: TDateField
      Alignment = taCenter
      DisplayLabel = 'A partir da Data'
      FieldName = 'HOSV_DATA_VALOR'
      Origin = 'HOSV_DATA_VALOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HOSP_VALORESHOSV_NOVO_VALOR: TBCDField
      DisplayLabel = 'Vlr Di'#225'ria'
      FieldName = 'HOSV_NOVO_VALOR'
      Origin = 'HOSV_NOVO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HOSP_VALORESHOSV_QTDE_HOSPEDE: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Qtde Hosp.'
      FieldName = 'HOSV_QTDE_HOSPEDE'
      Origin = 'HOSV_QTDE_HOSPEDE'
    end
  end
  object dsLISTA_HOSP_VALORES: TDataSource
    DataSet = fdqryLISTA_HOSP_VALORES
    Left = 72
    Top = 413
  end
  object fdqryTB_HOSP_VALORES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_hosp_valores.hosv_empresa,'
      '    tb_hosp_valores.hosv_hospedagem,'
      '    tb_hosp_valores.hosv_data_valor,'
      '    tb_hosp_valores.hosv_novo_valor,'
      '    tb_hosp_valores.hosv_qtde_hospede'
      'from tb_hosp_valores'
      'where '
      '   ('
      '      (tb_hosp_valores.hosv_empresa = :hosv_empresa)'
      '    and'
      '      (tb_hosp_valores.hosv_hospedagem = :hosv_hospedagem)'
      '    and'
      '      (tb_hosp_valores.hosv_data_valor = :hosv_data_valor)'
      '   )'
      '')
    Left = 960
    Top = 71
    ParamData = <
      item
        Name = 'HOSV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HOSV_HOSPEDAGEM'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HOSV_DATA_VALOR'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryTB_HOSP_VALORESHOSV_EMPRESA: TIntegerField
      FieldName = 'HOSV_EMPRESA'
      Origin = 'HOSV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HOSP_VALORESHOSV_HOSPEDAGEM: TIntegerField
      FieldName = 'HOSV_HOSPEDAGEM'
      Origin = 'HOSV_HOSPEDAGEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HOSP_VALORESHOSV_DATA_VALOR: TDateField
      Alignment = taCenter
      FieldName = 'HOSV_DATA_VALOR'
      Origin = 'HOSV_DATA_VALOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HOSP_VALORESHOSV_NOVO_VALOR: TBCDField
      FieldName = 'HOSV_NOVO_VALOR'
      Origin = 'HOSV_NOVO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HOSP_VALORESHOSV_QTDE_HOSPEDE: TIntegerField
      Alignment = taCenter
      FieldName = 'HOSV_QTDE_HOSPEDE'
      Origin = 'HOSV_QTDE_HOSPEDE'
    end
  end
  object dsTB_HOSP_VALORES: TDataSource
    DataSet = fdqryTB_HOSP_VALORES
    Left = 960
    Top = 119
  end
  object fdqryTB_HOSP_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select *'
      'from tb_hosp_config'
      'where '
      '   ('
      '      (tb_hosp_config.hspc_empresa = :hspc_empresa)'
      '   )')
    Left = 820
    Top = 168
    ParamData = <
      item
        Name = 'HSPC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_HOSP_CONFIGHSPC_EMPRESA: TIntegerField
      FieldName = 'HSPC_EMPRESA'
      Origin = 'HSPC_EMPRESA'
    end
    object fdqryTB_HOSP_CONFIGHSPC_CAIXA: TIntegerField
      FieldName = 'HSPC_CAIXA'
      Origin = 'HSPC_CAIXA'
    end
    object fdqryTB_HOSP_CONFIGHSPC_CAMINHO_ARQUIVO: TStringField
      FieldName = 'HSPC_CAMINHO_ARQUIVO'
      Origin = 'HSPC_CAMINHO_ARQUIVO'
      Size = 2000
    end
    object fdqryTB_HOSP_CONFIGHSPC_CHECK_IN: TTimeField
      FieldName = 'HSPC_CHECK_IN'
      Origin = 'HSPC_CHECK_IN'
    end
    object fdqryTB_HOSP_CONFIGHSPC_CHECK_OUT: TTimeField
      FieldName = 'HSPC_CHECK_OUT'
      Origin = 'HSPC_CHECK_OUT'
    end
    object fdqryTB_HOSP_CONFIGHSPC_CAMINHO_ARQUIVO_LIGACAO: TStringField
      FieldName = 'HSPC_CAMINHO_ARQUIVO_LIGACAO'
      Origin = 'HSPC_CAMINHO_ARQUIVO_LIGACAO'
      Size = 2000
    end
    object fdqryTB_HOSP_CONFIGHSPC_EMAIL_HOST: TStringField
      FieldName = 'HSPC_EMAIL_HOST'
      Origin = 'HSPC_EMAIL_HOST'
      Size = 100
    end
    object fdqryTB_HOSP_CONFIGHSPC_EMAIL_PORTA: TStringField
      FieldName = 'HSPC_EMAIL_PORTA'
      Origin = 'HSPC_EMAIL_PORTA'
      Size = 10
    end
    object fdqryTB_HOSP_CONFIGHSPC_EMAIL_USUARIO: TStringField
      FieldName = 'HSPC_EMAIL_USUARIO'
      Origin = 'HSPC_EMAIL_USUARIO'
      Size = 100
    end
    object fdqryTB_HOSP_CONFIGHSPC_EMAIL_SENHA: TStringField
      FieldName = 'HSPC_EMAIL_SENHA'
      Origin = 'HSPC_EMAIL_SENHA'
      Size = 40
    end
    object fdqryTB_HOSP_CONFIGHSPC_EMAIL_SSL: TStringField
      FieldName = 'HSPC_EMAIL_SSL'
      Origin = 'HSPC_EMAIL_SSL'
      Size = 1
    end
    object fdqryTB_HOSP_CONFIGHSPC_EMAIL_TSL: TStringField
      FieldName = 'HSPC_EMAIL_TSL'
      Origin = 'HSPC_EMAIL_TSL'
      Size = 1
    end
    object fdqryTB_HOSP_CONFIGHSPC_EMAIL_CONFIRMA: TStringField
      FieldName = 'HSPC_EMAIL_CONFIRMA'
      Origin = 'HSPC_EMAIL_CONFIRMA'
      Size = 1
    end
    object fdqryTB_HOSP_CONFIGHSPC_HORA_FEC_CX: TTimeField
      FieldName = 'HSPC_HORA_FEC_CX'
      Origin = 'HSPC_HORA_FEC_CX'
    end
    object fdqryTB_HOSP_CONFIGHSPC_ATUA_PREV_SAIDA: TStringField
      FieldName = 'HSPC_ATUA_PREV_SAIDA'
      Origin = 'HSPC_ATUA_PREV_SAIDA'
      Size = 1
    end
    object fdqryTB_HOSP_CONFIGHSPC_CAMINHO_FEC_CX: TStringField
      FieldName = 'HSPC_CAMINHO_FEC_CX'
      Origin = 'HSPC_CAMINHO_FEC_CX'
      Size = 2000
    end
    object fdqryTB_HOSP_CONFIGHSPC_CAMINHO_FICHA_HOSP: TStringField
      FieldName = 'HSPC_CAMINHO_FICHA_HOSP'
      Origin = 'HSPC_CAMINHO_FICHA_HOSP'
      Size = 2000
    end
    object fdqryTB_HOSP_CONFIGHSPC_SOMAR_PRE_VENDA: TStringField
      FieldName = 'HSPC_SOMAR_PRE_VENDA'
      Origin = 'HSPC_SOMAR_PRE_VENDA'
      Size = 1
    end
    object fdqryTB_HOSP_CONFIGHSPC_TEMPO_ATUALIZACAO: TIntegerField
      FieldName = 'HSPC_TEMPO_ATUALIZACAO'
      Origin = 'HSPC_TEMPO_ATUALIZACAO'
    end
    object fdqryTB_HOSP_CONFIGHSPC_IMAGEM_LIVRE: TBlobField
      FieldName = 'HSPC_IMAGEM_LIVRE'
      Origin = 'HSPC_IMAGEM_LIVRE'
    end
    object fdqryTB_HOSP_CONFIGHSPC_IMAGEM_RESERVADO: TBlobField
      FieldName = 'HSPC_IMAGEM_RESERVADO'
      Origin = 'HSPC_IMAGEM_RESERVADO'
    end
    object fdqryTB_HOSP_CONFIGHSPC_IMAGEM_OCUPADO: TBlobField
      FieldName = 'HSPC_IMAGEM_OCUPADO'
      Origin = 'HSPC_IMAGEM_OCUPADO'
    end
    object fdqryTB_HOSP_CONFIGHSPC_IMAGEM_FINALIZADO: TBlobField
      FieldName = 'HSPC_IMAGEM_FINALIZADO'
      Origin = 'HSPC_IMAGEM_FINALIZADO'
    end
    object fdqryTB_HOSP_CONFIGHSPC_IMAGEM_MANUTENCAO: TBlobField
      FieldName = 'HSPC_IMAGEM_MANUTENCAO'
      Origin = 'HSPC_IMAGEM_MANUTENCAO'
    end
    object fdqryTB_HOSP_CONFIGHSPC_IMAGEM_BLOCO: TBlobField
      FieldName = 'HSPC_IMAGEM_BLOCO'
      Origin = 'HSPC_IMAGEM_BLOCO'
    end
  end
  object dsTB_HOSP_CONFIG: TDataSource
    DataSet = fdqryTB_HOSP_CONFIG
    Left = 820
    Top = 216
  end
  object fdqryREL_RESERVA_HOSP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_hosp_hospede.hhos_hospedagem,'
      '    tb_hosp_hospede.hhos_cliente,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_hosp_hospede'
      
        '   left outer join tb_hospedagem on (tb_hosp_hospede.hhos_empres' +
        'a = tb_hospedagem.hos_empresa) and (tb_hosp_hospede.hhos_hospeda' +
        'gem = tb_hospedagem.hos_id)'
      
        '   left outer join tb_cliente on (tb_hosp_hospede.hhos_empresa =' +
        ' tb_cliente.cli_empresa) and (tb_hosp_hospede.hhos_cliente = tb_' +
        'cliente.cli_id)'
      'where '
      '   ('
      '      (tb_hosp_hospede.hhos_empresa = :hhos_empresa)'
      '    and'
      '      (tb_hosp_hospede.hhos_data_chegada = :hhos_data)'
      '   )'
      'order by tb_hosp_hospede.hhos_sequencia')
    Left = 376
    Top = 315
    ParamData = <
      item
        Name = 'HHOS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HHOS_DATA'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_RESERVA_HOSPHHOS_CLIENTE: TIntegerField
      FieldName = 'HHOS_CLIENTE'
      Origin = 'HHOS_CLIENTE'
    end
    object fdqryREL_RESERVA_HOSPCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_RESERVA_HOSPHHOS_HOSPEDAGEM: TIntegerField
      FieldName = 'HHOS_HOSPEDAGEM'
      Origin = 'HHOS_HOSPEDAGEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object frxdb_REL_RESERVA_HOSP: TfrxDBDataset
    UserName = 'frxDBDatasetRelReservaHospede'
    CloseDataSource = False
    FieldAliases.Strings = (
      'HHOS_CLIENTE=HHOS_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'HHOS_HOSPEDAGEM=HHOS_HOSPEDAGEM')
    DataSet = fdqryREL_RESERVA_HOSP
    BCDToCurrency = False
    DataSetOptions = []
    Left = 376
    Top = 413
  end
  object fdqryREL_FICHA_HOSP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select distinct'
      '    tb_hospedagem.hos_apartamento,'
      '    tb_hospedagem.hos_dt_saida,'
      '    tb_hosp_hospede.hhos_hospedagem,'
      '    tb_hosp_hospede.hhos_data_chegada,'
      '    tb_hosp_hospede.hhos_hora_chegada,'
      '    tb_hosp_hospede.hhos_data_saida,'
      '    tb_hosp_hospede.hhos_hora_saida,'
      '    tb_hosp_hospede.hhos_dt_lancamento,'
      '    tb_hosp_hospede.hhos_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_cep,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_dt_nascimento,'
      
        '    coalesce(tb_cliente.cli_profissao, '#39'NAO INFORMADA'#39') as cli_p' +
        'rofissao,'
      
        '    coalesce(tb_cliente.cli_estado_civil, '#39'NAO INFORMADO'#39') as cl' +
        'i_estado_civil,'
      '    tb_hosp_hospede.hhos_placa'
      'from tb_hosp_hospede'
      
        '   left outer join tb_cliente on (tb_hosp_hospede.hhos_empresa =' +
        ' tb_cliente.cli_empresa) and (tb_hosp_hospede.hhos_cliente = tb_' +
        'cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cidade.cid_id = tb_cliente.c' +
        'li_cidade)'
      
        '   left outer join tb_estado on (tb_estado.est_id = tb_cidade.ci' +
        'd_estado)'
      
        '   left outer join tb_hospedagem on (tb_hosp_hospede.hhos_empres' +
        'a = tb_hospedagem.hos_empresa) and (tb_hosp_hospede.hhos_hospeda' +
        'gem = tb_hospedagem.hos_id)'
      'where '
      '   ('
      '      (tb_hosp_hospede.hhos_empresa = :hhos_empresa)'
      '   and '
      '      (tb_hosp_hospede.hhos_hospedagem = :hhos_hospedagem)'
      '   and '
      '      (coalesce(tb_hosp_hospede.hhos_impresso, '#39'N'#39') = '#39'N'#39')'
      '   )'
      '')
    Left = 960
    Top = 168
    ParamData = <
      item
        Name = 'HHOS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HHOS_HOSPEDAGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_FICHA_HOSPHOS_APARTAMENTO: TIntegerField
      FieldName = 'HOS_APARTAMENTO'
      Origin = 'HOS_APARTAMENTO'
    end
    object fdqryREL_FICHA_HOSPHOS_DT_SAIDA: TDateField
      FieldName = 'HOS_DT_SAIDA'
      Origin = 'HOS_DT_SAIDA'
    end
    object fdqryREL_FICHA_HOSPHHOS_HOSPEDAGEM: TIntegerField
      FieldName = 'HHOS_HOSPEDAGEM'
      Origin = 'HHOS_HOSPEDAGEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_FICHA_HOSPHHOS_DATA_CHEGADA: TDateField
      FieldName = 'HHOS_DATA_CHEGADA'
      Origin = 'HHOS_DATA_CHEGADA'
    end
    object fdqryREL_FICHA_HOSPHHOS_HORA_CHEGADA: TTimeField
      FieldName = 'HHOS_HORA_CHEGADA'
      Origin = 'HHOS_HORA_CHEGADA'
    end
    object fdqryREL_FICHA_HOSPHHOS_DATA_SAIDA: TDateField
      FieldName = 'HHOS_DATA_SAIDA'
      Origin = 'HHOS_DATA_SAIDA'
    end
    object fdqryREL_FICHA_HOSPHHOS_HORA_SAIDA: TTimeField
      FieldName = 'HHOS_HORA_SAIDA'
      Origin = 'HHOS_HORA_SAIDA'
    end
    object fdqryREL_FICHA_HOSPHHOS_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'HHOS_DT_LANCAMENTO'
      Origin = 'HHOS_DT_LANCAMENTO'
    end
    object fdqryREL_FICHA_HOSPHHOS_CLIENTE: TIntegerField
      FieldName = 'HHOS_CLIENTE'
      Origin = 'HHOS_CLIENTE'
    end
    object fdqryREL_FICHA_HOSPCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryREL_FICHA_HOSPHHOS_PLACA: TStringField
      FieldName = 'HHOS_PLACA'
      Origin = 'HHOS_PLACA'
      Size = 10
    end
    object fdqryREL_FICHA_HOSPCLI_DT_NASCIMENTO: TDateField
      FieldName = 'CLI_DT_NASCIMENTO'
      Origin = 'CLI_DT_NASCIMENTO'
    end
    object fdqryREL_FICHA_HOSPCLI_PROFISSAO: TStringField
      FieldName = 'CLI_PROFISSAO'
      Origin = 'CLI_PROFISSAO'
      Size = 80
    end
    object fdqryREL_FICHA_HOSPCLI_ESTADO_CIVIL: TStringField
      FieldName = 'CLI_ESTADO_CIVIL'
      Origin = 'CLI_ESTADO_CIVIL'
      Size = 50
    end
    object fdqryREL_FICHA_HOSPCLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryREL_FICHA_HOSPCLI_IE_RG: TStringField
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryREL_FICHA_HOSPCLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryREL_FICHA_HOSPCLI_NUMERO: TStringField
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryREL_FICHA_HOSPCLI_BAIRRO: TStringField
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryREL_FICHA_HOSPCLI_COMPLEMENTO: TStringField
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      Size = 80
    end
    object fdqryREL_FICHA_HOSPCLI_TELEFONE: TStringField
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryREL_FICHA_HOSPCLI_CEP: TStringField
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryREL_FICHA_HOSPCID_NOME: TStringField
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryREL_FICHA_HOSPEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
  end
  object frxdbREL_FICHA_HOSP: TfrxDBDataset
    UserName = 'frxDBDatasetREL_FICHA_HOSP'
    CloseDataSource = False
    FieldAliases.Strings = (
      'HOS_APARTAMENTO=HOS_APARTAMENTO'
      'HOS_DT_SAIDA=HOS_DT_SAIDA'
      'HHOS_HOSPEDAGEM=HHOS_HOSPEDAGEM'
      'HHOS_DATA_CHEGADA=HHOS_DATA_CHEGADA'
      'HHOS_HORA_CHEGADA=HHOS_HORA_CHEGADA'
      'HHOS_DATA_SAIDA=HHOS_DATA_SAIDA'
      'HHOS_HORA_SAIDA=HHOS_HORA_SAIDA'
      'HHOS_DT_LANCAMENTO=HHOS_DT_LANCAMENTO'
      'HHOS_CLIENTE=HHOS_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'HHOS_PLACA=HHOS_PLACA'
      'CLI_DT_NASCIMENTO=CLI_DT_NASCIMENTO'
      'CLI_PROFISSAO=CLI_PROFISSAO'
      'CLI_ESTADO_CIVIL=CLI_ESTADO_CIVIL'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_IE_RG=CLI_IE_RG'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_COMPLEMENTO=CLI_COMPLEMENTO'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_CEP=CLI_CEP'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA')
    DataSet = fdqryREL_FICHA_HOSP
    BCDToCurrency = False
    DataSetOptions = []
    Left = 960
    Top = 216
  end
  object frxREL_FICHA_HOSP: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44987.381230196760000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '          '
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (FormatDateTime('#39'DD/MM/YYYY'#39', <frxDBDatasetREL_FICHA_HOSP."' +
        'CLI_DT_NASCIMENTO">) = '#39'30/12/1899'#39') then'
      '    mmDtNasc.Text := '#39#39
      '  else'
      
        '    mmDtNasc.Text := FormatDateTime('#39'DD/MM/YYYY'#39', <frxDBDatasetR' +
        'EL_FICHA_HOSP."CLI_DT_NASCIMENTO">);                   '
      '   '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 960
    Top = 266
    Datasets = <
      item
        DataSet = frxdbREL_FICHA_HOSP
        DataSetName = 'frxDBDatasetREL_FICHA_HOSP'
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
    object RelFichaHospede: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      OnBeforePrint = 'RelFichaHospedeOnBeforePrint'
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 561.259842520000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_FICHA_HOSP
        DataSetName = 'frxDBDatasetREL_FICHA_HOSP'
        RowCount = 0
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 160.519480000000000000
          Width = 79.370078740000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Nome:')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 179.614718100000000000
          Width = 79.370078740000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 197.709956190000000000
          Width = 79.370078740000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 141.662337150000000000
          Width = 79.370078740000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CPF/CNPJ:')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          AllowVectorExport = True
          Left = 79.857142860000000000
          Top = 160.519480000000000000
          Width = 455.800505410000000000
          Height = 18.897637800000000000
          DataSet = frxdbREL_FICHA_HOSP
          DataSetName = 'frxDBDatasetREL_FICHA_HOSP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_FICHA_HOSP."HHOS_CLIENTE"] - [frxDBDatasetREL_F' +
              'ICHA_HOSP."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          AllowVectorExport = True
          Left = 79.857142860000000000
          Top = 179.614718100000000000
          Width = 455.800505410000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_FICHA_HOSP."CLI_ENDERECO"] [frxDBDatasetREL_FIC' +
              'HA_HOSP."CLI_NUMERO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 79.857142860000000000
          Top = 197.709956190000000000
          Width = 455.800505410000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_FICHA_HOSP."CID_NOME"] - [frxDBDatasetREL_FICHA' +
              '_HOSP."EST_SIGLA"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 79.857142860000000000
          Top = 141.662337150000000000
          Width = 214.608173980000000000
          Height = 18.897637800000000000
          DataField = 'CLI_CNPJ_CPF'
          DataSet = frxdbREL_FICHA_HOSP
          DataSetName = 'frxDBDatasetREL_FICHA_HOSP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_FICHA_HOSP."CLI_CNPJ_CPF"]')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 535.523809520000000000
          Top = 160.519480000000000000
          Width = 68.031540000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 535.571428570000000000
          Top = 179.614718100000000000
          Width = 68.031540000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 535.523809520000000000
          Top = 197.709956190000000000
          Width = 68.031540000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cep:')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 535.571428570000000000
          Top = 141.662337150000000000
          Width = 68.031540000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C.I.:')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Left = 604.047619050000000000
          Top = 160.519480000000000000
          Width = 151.181200000000000000
          Height = 18.897637800000000000
          DataField = 'CLI_TELEFONE'
          DataSet = frxdbREL_FICHA_HOSP
          DataSetName = 'frxDBDatasetREL_FICHA_HOSP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_FICHA_HOSP."CLI_TELEFONE"]')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 604.047619050000000000
          Top = 179.614718100000000000
          Width = 151.181200000000000000
          Height = 18.897637800000000000
          DataField = 'CLI_BAIRRO'
          DataSet = frxdbREL_FICHA_HOSP
          DataSetName = 'frxDBDatasetREL_FICHA_HOSP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_FICHA_HOSP."CLI_BAIRRO"]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 604.047619050000000000
          Top = 197.709956190000000000
          Width = 151.181200000000000000
          Height = 18.897637800000000000
          DataField = 'CLI_CEP'
          DataSet = frxdbREL_FICHA_HOSP
          DataSetName = 'frxDBDatasetREL_FICHA_HOSP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_FICHA_HOSP."CLI_CEP"]')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 604.047619050000000000
          Top = 141.662337150000000000
          Width = 151.181200000000000000
          Height = 18.897637800000000000
          DataField = 'CLI_IE_RG'
          DataSet = frxdbREL_FICHA_HOSP
          DataSetName = 'frxDBDatasetREL_FICHA_HOSP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_FICHA_HOSP."CLI_IE_RG"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 97.559060000000000000
          Width = 79.370078740000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'APART.:')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 80.370130000000000000
          Top = 97.559060000000000000
          Width = 79.370078740000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_FICHA_HOSP."HOS_APARTAMENTO"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 379.094620000000000000
          Top = 97.559060000000000000
          Width = 98.267728740000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DT. ENTRADA:')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 477.203772860000000000
          Top = 97.559060000000000000
          Width = 86.104153980000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_FICHA_HOSP."HHOS_DATA_CHEGADA"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 576.929500000000000000
          Top = 97.559060000000000000
          Width = 90.708668740000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'PREV. SAIDA:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 668.038652860000000000
          Top = 97.559060000000000000
          Width = 86.104153980000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_FICHA_HOSP."HOS_DT_SAIDA"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 216.385900000000000000
          Width = 79.370078740000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'DT. NASC:')
          ParentFont = False
        end
        object mmDtNasc: TfrxMemoView
          AllowVectorExport = True
          Left = 79.523809530000000000
          Top = 216.385900000000000000
          Width = 86.173228350000000000
          Height = 18.897637800000000000
          DataSet = frxdbREL_FICHA_HOSP
          DataSetName = 'frxDBDatasetREL_FICHA_HOSP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 229.976500000000000000
          Top = 216.385900000000000000
          Width = 79.370078740000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'EST. CIVIL:')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 308.500309530000000000
          Top = 216.385900000000000000
          Width = 135.307118350000000000
          Height = 18.897637800000000000
          DataField = 'CLI_ESTADO_CIVIL'
          DataSet = frxdbREL_FICHA_HOSP
          DataSetName = 'frxDBDatasetREL_FICHA_HOSP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_FICHA_HOSP."CLI_ESTADO_CIVIL"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 535.523809520000000000
          Top = 216.385900000000000000
          Width = 68.031540000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'PLACA:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 604.047619050000000000
          Top = 216.385900000000000000
          Width = 151.181200000000000000
          Height = 18.897637800000000000
          DataField = 'HHOS_PLACA'
          DataSet = frxdbREL_FICHA_HOSP
          DataSetName = 'frxDBDatasetREL_FICHA_HOSP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_FICHA_HOSP."HHOS_PLACA"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 298.637910000000000000
          Width = 750.236218030000000000
          Height = 90.708720000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            
              '          COMPROMETO-ME DEIXAR O APARTAMENTO ATE AS 12:00 HORAS ' +
              'DO DIA MARCADO ACIMA, CASO TENHA SIDO AVISADO QUE ESTE APARTAMEN' +
              'TO ESTA COMPROMETIDO COM OUTRO HOSPEDE.'
            
              '          SE, PORVENTURA EU NAO O FIZER ATE O HORARIO LIMITE DA ' +
              'DIARA, AUTORIZO A GERENCIA A RETIRAR MINHA BAGAGEM DO APARTAMENT' +
              'O, FICANDO ASSIM SOB MINHA RESPONSABILIDADE OS DEBITOS EM REFERE' +
              'NCIA.')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 294.803340000000000000
          Top = 455.937230000000000000
          Width = 455.800505410000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_FICHA_HOSP."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 78.433131890000000000
          Width = 755.906000000000000000
          Height = 7.936998110000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 36.779530000000000000
          Width = 748.346940000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 67.031540000000010000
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
          Top = 67.031583940000000000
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
          Left = 61.590600000000000000
          Top = 67.031583940000000000
          Width = 86.929190000000000000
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
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 191.315090000000000000
          Top = 67.031540000000010000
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
      end
    end
  end
  object fdqryPESQUISA_FICHA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      
        ' select                                                         ' +
        '                           '
      '    tb_hosp_hospede.hhos_cliente,'
      '    tb_cliente.cli_rsocial_nome'
      ' from tb_hospedagem'
      
        '   left outer join tb_hosp_hospede on (tb_hosp_hospede.hhos_empr' +
        'esa = tb_hospedagem.hos_empresa) and (tb_hosp_hospede.hhos_hospe' +
        'dagem = tb_hospedagem.hos_id) '
      
        '   left outer join tb_cliente on (tb_hosp_hospede.hhos_empresa =' +
        ' tb_cliente.cli_empresa) and (tb_hosp_hospede.hhos_cliente = tb_' +
        'cliente.cli_id)               '
      
        '   left outer join tb_cidade on (tb_cidade.cid_id = tb_cliente.c' +
        'li_cidade)                                                      ' +
        '                              '
      
        '   left outer join tb_estado on (tb_estado.est_id = tb_cidade.ci' +
        'd_estado)                                                       ' +
        '                              '
      
        ' where                                                          ' +
        '                           '
      
        '   (                                                            ' +
        '                           '
      '      (tb_hospedagem.hos_empresa = :hos_empresa )'
      
        '   and                                                          ' +
        '                           '
      '      (tb_hospedagem.hos_id = :hos_id)'
      
        '   )                                                            ' +
        '                           '
      
        '                                                                ' +
        '                           '
      
        ' union                                                          ' +
        '                           '
      
        '                                                                ' +
        '                           '
      
        ' select                                                         ' +
        '                           '
      '    tb_hospedagem.hos_cliente,'
      '    tb_cliente.cli_rsocial_nome'
      ' from tb_hospedagem'
      
        '   left outer join tb_cliente on (tb_hospedagem.hos_empresa = tb' +
        '_cliente.cli_empresa) and (tb_hospedagem.hos_cliente = tb_client' +
        'e.cli_id) '
      
        '   left outer join tb_cidade on (tb_cidade.cid_id = tb_cliente.c' +
        'li_cidade)                                                      ' +
        '          '
      
        '   left outer join tb_estado on (tb_estado.est_id = tb_cidade.ci' +
        'd_estado)                                                       ' +
        '          '
      ' where'
      '   ('
      '      (tb_hospedagem.hos_empresa = :hos_empresa )'
      
        '   and                                                          ' +
        '                           '
      '      (tb_hospedagem.hos_id = :hos_id)'
      '   and'
      
        '      (tb_cliente.cli_tipo_pessoa <> '#39'J'#39')                       ' +
        '                         '
      
        '                                                                ' +
        '                           '
      
        '   )                                                            ' +
        '                           '
      '   '
      ' order by 2')
    Left = 520
    Top = 413
    ParamData = <
      item
        Name = 'HOS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HOS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_FICHACLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_FICHAHHOS_CLIENTE: TIntegerField
      FieldName = 'HHOS_CLIENTE'
      Origin = 'HHOS_CLIENTE'
      Visible = False
    end
  end
  object dsPESQUISA_FICHA: TDataSource
    DataSet = fdqryPESQUISA_FICHA
    Left = 520
    Top = 461
  end
  object fdqryLISTA_HISTORICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'SELECT'
      '    H.HOS_APARTAMENTO,'
      '    H.HOS_ID,'
      '    H.HOS_DT_CHEGADA,'
      '    H.HOS_HR_CHEGADA,'
      '    H.HOS_DT_SAIDA,'
      '    H.HOS_HR_SAIDA,'
      '    H.HOS_DT_LANCAMENTO,'
      '    H.HOS_VALOR_TOTAL,'
      '    H.HOS_VALOR_DIARIA'
      'FROM TB_HOSPEDAGEM H'
      ''
      'LEFT JOIN TB_CLIENTE C'
      '       ON C.CLI_EMPRESA = H.HOS_EMPRESA'
      '      AND C.CLI_ID      = H.HOS_CLIENTE'
      ''
      'WHERE H.HOS_EMPRESA = :HOS_EMPRESA'
      '  AND H.HOS_STATUS  = '#39'F'#39
      '  AND COALESCE(C.CLI_TIPO_PESSOA, '#39#39') <> '#39'J'#39
      ''
      '  AND ('
      '        H.HOS_CLIENTE = :HOS_CLIENTE'
      ''
      '        OR EXISTS ('
      '            SELECT 1'
      '            FROM TB_HOSP_HOSPEDE HH'
      '            WHERE HH.HHOS_EMPRESA    = H.HOS_EMPRESA'
      '              AND HH.HHOS_HOSPEDAGEM = H.HOS_ID'
      '              AND HH.HHOS_CLIENTE    = :HOS_CLIENTE'
      '        )'
      '      )'
      ''
      'ORDER BY'
      '    H.HOS_DT_CHEGADA DESC,'
      '    H.HOS_APARTAMENTO;')
    Left = 221
    Top = 363
    ParamData = <
      item
        Name = 'HOS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HOS_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_HISTORICOHOS_APARTAMENTO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Apto'
      FieldName = 'HOS_APARTAMENTO'
      Origin = 'HOS_APARTAMENTO'
    end
    object fdqryLISTA_HISTORICOHOS_DT_SAIDA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Sa'#237'da'
      FieldName = 'HOS_DT_SAIDA'
      Origin = 'HOS_DT_SAIDA'
    end
    object fdqryLISTA_HISTORICOHOS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'HOS_ID'
      Origin = 'HOS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HISTORICOHOS_DT_CHEGADA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Chegada'
      FieldName = 'HOS_DT_CHEGADA'
      Origin = 'HOS_DT_CHEGADA'
    end
    object fdqryLISTA_HISTORICOHOS_HR_CHEGADA: TTimeField
      Alignment = taCenter
      DisplayLabel = 'Hr. Chegada'
      FieldName = 'HOS_HR_CHEGADA'
      Origin = 'HOS_HR_CHEGADA'
    end
    object fdqryLISTA_HISTORICOHOS_HR_SAIDA: TTimeField
      Alignment = taCenter
      DisplayLabel = 'Hr. Sa'#237'da'
      FieldName = 'HOS_HR_SAIDA'
      Origin = 'HOS_HR_SAIDA'
    end
    object fdqryLISTA_HISTORICOHOS_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor (R$)'
      FieldName = 'HOS_VALOR_TOTAL'
      Origin = 'HOS_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HISTORICOHOS_VALOR_DIARIA: TBCDField
      DisplayLabel = 'Vlr Di'#225'ria'
      FieldName = 'HOS_VALOR_DIARIA'
      Origin = 'HOS_VALOR_DIARIA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_HISTORICOHOS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'HOS_DT_LANCAMENTO'
      Origin = 'HOS_DT_LANCAMENTO'
    end
  end
  object dsLISTA_HISTORICO: TDataSource
    DataSet = fdqryLISTA_HISTORICO
    Left = 221
    Top = 413
  end
  object fdqryREL_PROD_VENDIDOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'with recursive n as ('
      '                    select'
      '                        tb_hosp_produto.hprd_produto as n1,'
      '                        tb_produto.prd_descricao as n2,'
      
        '                        cast(tb_hosp_produto.hprd_dt_lancamento ' +
        'as date) as n3,'
      
        '                        sum(coalesce(tb_hosp_produto.hprd_quanti' +
        'dade, 0))  as n4,'
      
        '                        sum(coalesce(tb_hosp_produto.hprd_valor_' +
        'total, 0)) as n5'
      '                    from tb_hosp_produto'
      
        '                       left outer join tb_hospedagem on (tb_hosp' +
        'edagem.hos_empresa = tb_hosp_produto.hprd_empresa) and (tb_hospe' +
        'dagem.hos_id = tb_hosp_produto.hprd_hospedagem)'
      
        '                       left outer join tb_produto on (tb_hosp_pr' +
        'oduto.hprd_empresa = tb_produto.prd_empresa) and (tb_hosp_produt' +
        'o.hprd_produto = tb_produto.prd_id)'
      '                    where '
      '                       ('
      
        '                         (tb_hosp_produto.hprd_empresa = :hprd_e' +
        'mpresa)'
      '                       and '
      
        '                         (tb_hosp_produto.hprd_dt_lancamento bet' +
        'ween :datainicial and :datafinal)'
      '                       and'
      '                         (tb_hospedagem.hos_status <> '#39'C'#39')'
      '                       )'
      '                    group by 1, 2, 3'
      ''
      '      union all'
      '    '
      '                    select'
      '                        tb_orcamento_item.orci_produto as n1,'
      '                        tb_produto.prd_descricao as n2,'
      
        '                        cast(tb_orcamento.orc_dt_lancamento as d' +
        'ate) as n3,'
      
        '                        sum(coalesce(tb_orcamento_item.orci_quan' +
        'tidade, 0))  as n4,'
      
        '                        sum(coalesce(tb_orcamento_item.orci_valo' +
        'r_total, 0)) as n5'
      '                    from tb_orcamento_item'
      
        '                       left outer join tb_orcamento on (tb_orcam' +
        'ento.orc_empresa = tb_orcamento_item.orci_empresa) and (tb_orcam' +
        'ento.orc_id = tb_orcamento_item.orci_orcamento)'
      
        '                       left outer join tb_produto on (tb_orcamen' +
        'to_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento' +
        '_item.orci_produto = tb_produto.prd_id)'
      '                    where '
      '                       ('
      
        '                         (tb_orcamento_item.orci_empresa = :hprd' +
        '_empresa)'
      '                       and '
      
        '                         (tb_orcamento.orc_dt_lancamento between' +
        ' :datainicial and :datafinal)'
      '                       and'
      '                         (tb_orcamento.orc_status <> '#39'C'#39')'
      '                       )'
      '                    group by 1, 2, 3'
      '      order by 3, 2'
      '     )'
      'select'
      '     (n.n1) as hprd_produto,'
      '     (n.n2) as prd_descricao,'
      '     (n.n3) as hos_dt_termino,'
      '     sum(n.n4) as hprd_quantidade,'
      '     sum(n.n5) as hprd_valor_total'
      'from n'
      'group by hprd_produto, prd_descricao, hos_dt_termino'
      'order by hos_dt_termino, prd_descricao;')
    Left = 960
    Top = 315
    ParamData = <
      item
        Name = 'HPRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_PROD_VENDIDOSHPRD_PRODUTO: TIntegerField
      FieldName = 'HPRD_PRODUTO'
      Origin = 'HPRD_PRODUTO'
    end
    object fdqryREL_PROD_VENDIDOSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryREL_PROD_VENDIDOSHPRD_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HPRD_QUANTIDADE'
      Origin = 'HPRD_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryREL_PROD_VENDIDOSHPRD_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HPRD_VALOR_TOTAL'
      Origin = 'HPRD_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_PROD_VENDIDOSHOS_DT_TERMINO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_DT_TERMINO'
      Origin = 'HOS_DT_TERMINO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object frxdbREL_PROD_VENDIDOS: TfrxDBDataset
    UserName = 'frxDBDatasetRelProdVendidos'
    CloseDataSource = False
    FieldAliases.Strings = (
      'HPRD_PRODUTO=HPRD_PRODUTO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'HPRD_QUANTIDADE=HPRD_QUANTIDADE'
      'HPRD_VALOR_TOTAL=HPRD_VALOR_TOTAL'
      'HOS_DT_TERMINO=HOS_DT_TERMINO')
    DataSet = fdqryREL_PROD_VENDIDOS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 960
    Top = 364
  end
  object frxREL_PROD_VENDIDOS: TfrxReport
    Version = '2023.1'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 43752.465696701390000000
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
    Left = 960
    Top = 413
    Datasets = <
      item
        DataSet = frxdbREL_PROD_VENDIDOS
        DataSetName = 'frxDBDatasetRelProdVendidos'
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
    object RelListagemProdutosVendidos: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      TitleBeforeHeader = False
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 112.385841420000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 112.385841420000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779527560000000000
          Top = 89.708661420000000000
          Width = 60.472440940000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 63.653543310000000000
          Top = 89.708661420000000000
          Width = 457.323130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 524.071120000000000000
          Top = 89.708661420000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 679.811380000000000000
          Top = 89.708661420000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Item')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 4.456710000000000000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Listagem Produtos Vendidos')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 34.692950000000000000
          Width = 374.173470000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 68.708720000000000000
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
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 155.740260000000000000
          Top = 68.708763940000000000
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
        object Date: TfrxMemoView
          AllowVectorExport = True
          Left = 63.811070000000000000
          Top = 68.708763940000000000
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
        object Time: TfrxMemoView
          AllowVectorExport = True
          Left = 194.094620000000000000
          Top = 68.708720000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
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
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 397.291590000000000000
          Top = 4.456710000000000000
          Width = 359.055350000000000000
          Height = 52.913420000000000000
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
        object Memo14: TfrxMemoView
          AllowVectorExport = True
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
          AllowVectorExport = True
          Left = 602.220780000000000000
          Top = 89.708661420000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 238.110390000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_PROD_VENDIDOS
        DataSetName = 'frxDBDatasetRelProdVendidos'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779527560000000000
          Top = 1.559060000000000000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          DataField = 'HPRD_PRODUTO'
          DataSet = frxdbREL_PROD_VENDIDOS
          DataSetName = 'frxDBDatasetRelProdVendidos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelProdVendidos."HPRD_PRODUTO"]')
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 63.653543310000000000
          Top = 1.559060000000000000
          Width = 457.323130000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbREL_PROD_VENDIDOS
          DataSetName = 'frxDBDatasetRelProdVendidos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelProdVendidos."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          AllowVectorExport = True
          Left = 524.071120000000000000
          Top = 1.559060000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'HPRD_QUANTIDADE'
          DataSet = frxdbREL_PROD_VENDIDOS
          DataSetName = 'frxDBDatasetRelProdVendidos'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelProdVendidos."HPRD_QUANTIDADE"]')
          ParentFont = False
        end
        object frxDBClienteCLI_LIMITE_CREDITO: TfrxMemoView
          AllowVectorExport = True
          Left = 679.811380000000000000
          Top = 1.559060000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'HPRD_VALOR_TOTAL'
          DataSet = frxdbREL_PROD_VENDIDOS
          DataSetName = 'frxDBDatasetRelProdVendidos'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelProdVendidos."HPRD_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 602.220780000000000000
          Top = 1.559060000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBDatasetRelProdVendidos."HPRD_VALOR_TOTAL"> / <frxDBDatase' +
              'tRelProdVendidos."HPRD_QUANTIDADE">]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 23.677180000000000000
        Top = 408.189240000000000000
        Width = 755.906000000000000000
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
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 192.756030000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRelProdVendidos."HOS_DT_TERMINO"'
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'Data da Venda: [frxDBDatasetRelProdVendidos."HOS_DT_TERMINO"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 279.685220000000000000
        Width = 755.906000000000000000
        object Memo17: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          DataSet = frxdbREL_PROD_VENDIDOS
          DataSetName = 'frxDBDatasetRelProdVendidos'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 642.016080000000000000
          Top = 3.779530000000000000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_PROD_VENDIDOS
          DataSetName = 'frxDBDatasetRelProdVendidos'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelProdVendidos."HPRD_VALOR_TOTAL">,MasterData' +
              '1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779527560000000000
          Top = 3.779530000000000000
          Width = 117.165430000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_PROD_VENDIDOS
          DataSetName = 'frxDBDatasetRelProdVendidos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde Reg.: [COUNT(MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 563.118430000000000000
          Top = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_PROD_VENDIDOS
          DataSetName = 'frxDBDatasetRelProdVendidos'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Vendido:')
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
        Height = 22.677180000000000000
        Top = 362.834880000000000000
        Width = 755.906000000000000000
        object Memo19: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          DataSet = frxdbREL_PROD_VENDIDOS
          DataSetName = 'frxDBDatasetRelProdVendidos'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 563.118430000000000000
          Top = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_PROD_VENDIDOS
          DataSetName = 'frxDBDatasetRelProdVendidos'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 642.016080000000000000
          Top = 3.779530000000000000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_PROD_VENDIDOS
          DataSetName = 'frxDBDatasetRelProdVendidos'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelProdVendidos."HPRD_VALOR_TOTAL">,MasterData' +
              '1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779527560000000000
          Top = 3.779530000000000000
          Width = 117.165430000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_PROD_VENDIDOS
          DataSetName = 'frxDBDatasetRelProdVendidos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [COUNT(MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryLISTA_HOSP_LIGACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_hosp_ligacoes.hlig_empresa,'
      '    tb_hosp_ligacoes.hlig_hospedagem,'
      '    tb_hosp_ligacoes.hlig_apto,'
      '    tb_hosp_ligacoes.hlig_data,'
      '    tb_hosp_ligacoes.hlig_hora,'
      '    tb_hosp_ligacoes.hlig_duracao,'
      '    tb_hosp_ligacoes.hlig_telefone,'
      '    tb_hosp_ligacoes.hlig_valor'
      'from tb_hosp_ligacoes'
      'where '
      '   ('
      '      (tb_hosp_ligacoes.hlig_empresa = :hlig_empresa)'
      '   and '
      '      (tb_hosp_ligacoes.hlig_hospedagem = :hlig_hospedagem)'
      '   )'
      'order by tb_hosp_ligacoes.hlig_data,'
      '         tb_hosp_ligacoes.hlig_hora '
      '')
    Left = 72
    Top = 461
    ParamData = <
      item
        Name = 'HLIG_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'HLIG_HOSPEDAGEM'
        ParamType = ptInput
      end>
    object fdqryLISTA_HOSP_LIGACAOHLIG_HOSPEDAGEM: TIntegerField
      DisplayLabel = 'Hospedagem'
      FieldName = 'HLIG_HOSPEDAGEM'
      Origin = 'HLIG_HOSPEDAGEM'
    end
    object fdqryLISTA_HOSP_LIGACAOHLIG_APTO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Ramal'
      FieldName = 'HLIG_APTO'
      Origin = 'HLIG_APTO'
    end
    object fdqryLISTA_HOSP_LIGACAOHLIG_DATA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Data'
      FieldName = 'HLIG_DATA'
      Origin = 'HLIG_DATA'
    end
    object fdqryLISTA_HOSP_LIGACAOHLIG_HORA: TTimeField
      Alignment = taCenter
      DisplayLabel = 'Hora'
      FieldName = 'HLIG_HORA'
      Origin = 'HLIG_HORA'
    end
    object fdqryLISTA_HOSP_LIGACAOHLIG_DURACAO: TTimeField
      Alignment = taCenter
      DisplayLabel = 'Dura'#231#227'o'
      FieldName = 'HLIG_DURACAO'
      Origin = 'HLIG_DURACAO'
    end
    object fdqryLISTA_HOSP_LIGACAOHLIG_TELEFONE: TStringField
      Alignment = taCenter
      DisplayLabel = 'Telefone'
      FieldName = 'HLIG_TELEFONE'
      Origin = 'HLIG_TELEFONE'
    end
    object fdqryLISTA_HOSP_LIGACAOHLIG_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'HLIG_VALOR'
      Origin = 'HLIG_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_HOSP_LIGACAO: TDataSource
    DataSet = fdqryLISTA_HOSP_LIGACAO
    Left = 72
    Top = 512
  end
  object fdqryLISTA_RESERVADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select'
      '    tb_apartamento.ap_id,'
      '    tb_tipo_ap.tap_descricao,'
      '    tb_hospedagem.hos_status,'
      '    tb_hospedagem.hos_dt_chegada,'
      '    tb_hospedagem.hos_hr_chegada,'
      '    tb_hospedagem.hos_dt_saida,'
      '    tb_hospedagem.hos_hr_saida,'
      '    tb_hospedagem.hos_cliente,'
      '    tb_hospedagem.hos_pessoa_reservou,'
      '    tb_hospedagem.hos_telefone_reservou,'
      '    tb_hospedagem.hos_qtde_hospede,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_apartamento'
      
        '   left outer join tb_hospedagem on (tb_apartamento.ap_empresa =' +
        ' tb_hospedagem.hos_empresa) and (tb_apartamento.ap_id = tb_hospe' +
        'dagem.hos_apartamento) and (tb_hospedagem.hos_status <> '#39'F'#39')'
      
        '   left outer join tb_cliente on (tb_hospedagem.hos_empresa = tb' +
        '_cliente.cli_empresa) and (tb_hospedagem.hos_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_tipo_ap on (tb_apartamento.ap_empresa = tb' +
        '_tipo_ap.tap_empresa) and (tb_apartamento.ap_tipo_ap = tb_tipo_a' +
        'p.tap_id)'
      'where '
      '   ('
      '      (tb_apartamento.ap_empresa = :ap_empresa)'
      '    and'
      '      (tb_hospedagem.hos_status = '#39'R'#39')'
      '    and'
      '      (tb_apartamento.ap_id = :ap_id)'
      '   )'
      'order by tb_hospedagem.hos_dt_chegada,'
      '         tb_hospedagem.hos_hr_chegada'
      ''
      ''
      '')
    Left = 221
    Top = 461
    ParamData = <
      item
        Name = 'AP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'AP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RESERVADOHOS_DT_CHEGADA: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Chegada'
      FieldName = 'HOS_DT_CHEGADA'
      Origin = 'HOS_DT_CHEGADA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RESERVADOHOS_HR_CHEGADA: TTimeField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Hr. Chegada'
      FieldName = 'HOS_HR_CHEGADA'
      Origin = 'HOS_HR_CHEGADA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RESERVADOHOS_DT_SAIDA: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Sa'#237'da'
      FieldName = 'HOS_DT_SAIDA'
      Origin = 'HOS_DT_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RESERVADOHOS_HR_SAIDA: TTimeField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Hr. Sa'#237'da'
      FieldName = 'HOS_HR_SAIDA'
      Origin = 'HOS_HR_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RESERVADOHOS_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'HOS_CLIENTE'
      Origin = 'HOS_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RESERVADOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RESERVADOHOS_PESSOA_RESERVOU: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Quem Reservou?'
      FieldName = 'HOS_PESSOA_RESERVOU'
      Origin = 'HOS_PESSOA_RESERVOU'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RESERVADOHOS_TELEFONE_RESERVOU: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Telefone'
      FieldName = 'HOS_TELEFONE_RESERVOU'
      Origin = 'HOS_TELEFONE_RESERVOU'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RESERVADOHOS_QTDE_HOSPEDE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Hosp.'
      FieldName = 'HOS_QTDE_HOSPEDE'
      Origin = 'HOS_QTDE_HOSPEDE'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_RESERVADO: TDataSource
    DataSet = fdqryLISTA_RESERVADO
    Left = 221
    Top = 512
  end
  object fdqryREL_HOSP_LIGACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_hosp_ligacoes.hlig_empresa,'
      '    tb_hosp_ligacoes.hlig_hospedagem,'
      '    tb_hosp_ligacoes.hlig_apto,'
      '    tb_hosp_ligacoes.hlig_data,'
      '    tb_hosp_ligacoes.hlig_hora,'
      '    tb_hosp_ligacoes.hlig_duracao,'
      '    tb_hosp_ligacoes.hlig_telefone,'
      '    tb_hosp_ligacoes.hlig_valor'
      'from tb_hosp_ligacoes'
      'where '
      '   ('
      '      (tb_hosp_ligacoes.hlig_empresa = :hlig_empresa)'
      '   and '
      '      (tb_hosp_ligacoes.hlig_hospedagem = :hlig_hospedagem)'
      '   )'
      'order by tb_hosp_ligacoes.hlig_data,'
      '         tb_hosp_ligacoes.hlig_hora '
      '')
    Left = 676
    Top = 363
    ParamData = <
      item
        Name = 'HLIG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HLIG_HOSPEDAGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_HOSP_LIGACAOHLIG_EMPRESA: TIntegerField
      FieldName = 'HLIG_EMPRESA'
      Origin = 'HLIG_EMPRESA'
      Required = True
    end
    object fdqryREL_HOSP_LIGACAOHLIG_HOSPEDAGEM: TIntegerField
      FieldName = 'HLIG_HOSPEDAGEM'
      Origin = 'HLIG_HOSPEDAGEM'
      Required = True
    end
    object fdqryREL_HOSP_LIGACAOHLIG_APTO: TIntegerField
      FieldName = 'HLIG_APTO'
      Origin = 'HLIG_APTO'
      Required = True
    end
    object fdqryREL_HOSP_LIGACAOHLIG_DATA: TDateField
      FieldName = 'HLIG_DATA'
      Origin = 'HLIG_DATA'
    end
    object fdqryREL_HOSP_LIGACAOHLIG_HORA: TTimeField
      FieldName = 'HLIG_HORA'
      Origin = 'HLIG_HORA'
    end
    object fdqryREL_HOSP_LIGACAOHLIG_DURACAO: TTimeField
      FieldName = 'HLIG_DURACAO'
      Origin = 'HLIG_DURACAO'
    end
    object fdqryREL_HOSP_LIGACAOHLIG_TELEFONE: TStringField
      FieldName = 'HLIG_TELEFONE'
      Origin = 'HLIG_TELEFONE'
    end
    object fdqryREL_HOSP_LIGACAOHLIG_VALOR: TBCDField
      FieldName = 'HLIG_VALOR'
      Origin = 'HLIG_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object frxdbREL_HOSP_LIGACAO: TfrxDBDataset
    UserName = 'frxDBDatasetRelHospLigacao'
    CloseDataSource = False
    FieldAliases.Strings = (
      'HLIG_EMPRESA=HLIG_EMPRESA'
      'HLIG_HOSPEDAGEM=HLIG_HOSPEDAGEM'
      'HLIG_APTO=HLIG_APTO'
      'HLIG_DATA=HLIG_DATA'
      'HLIG_HORA=HLIG_HORA'
      'HLIG_DURACAO=HLIG_DURACAO'
      'HLIG_TELEFONE=HLIG_TELEFONE'
      'HLIG_VALOR=HLIG_VALOR')
    DataSet = fdqryREL_HOSP_LIGACAO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 676
    Top = 413
  end
  object fdqryLISTA_FORMA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'select '
      '    tb_forma_pagto.fpg_empresa,'
      '    tb_forma_pagto.fpg_id,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_forma_pagto.fpg_descricao_resumida,'
      '    tb_forma_pagto.fpg_nr_parcelas,'
      '    case tb_forma_pagto.fpg_entrada when '#39'S'#39' then '#39'SIM'#39
      '                                    when '#39'N'#39' then '#39'N'#195'O'#39
      '                                    end as fpg_entrada,'
      '    tb_forma_pagto.fpg_status,'
      '    tb_forma_pagto.fpg_aplicar_despesa,'
      '    tb_forma_pagto.fpg_valor_despesa,'
      '    tb_forma_pagto.fpg_valor_pedido_despesa,'
      
        '    coalesce(tb_forma_pagto.fpg_especie_moeda, '#39'IN'#39') as fpg_espe' +
        'cie_moeda,'
      '    tb_forma_pagto.fpg_nota_fiscal,'
      '    tb_forma_pagto.fpg_forma_pagto_nfe,'
      '    tb_forma_pagto.fpg_plano_contas'
      'from tb_forma_pagto'
      'where '
      '   ('
      '      (tb_forma_pagto.fpg_empresa = :fpg_empresa)'
      '     and'
      '      (tb_forma_pagto.fpg_status = '#39'A'#39')'
      '     and'
      '      (coalesce(tb_forma_pagto.fpg_usar_nfce, '#39'N'#39') = '#39'S'#39')'
      '   )'
      'order by tb_forma_pagto.fpg_ordem, tb_forma_pagto.fpg_descricao')
    Left = 1103
    Top = 71
    ParamData = <
      item
        Name = 'FPG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FORMA_PGTOFPG_EMPRESA: TIntegerField
      FieldName = 'FPG_EMPRESA'
      Origin = 'FPG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_FORMA_PGTOFPG_ID: TIntegerField
      FieldName = 'FPG_ID'
      Origin = 'FPG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_FORMA_PGTOFPG_DESCRICAO: TStringField
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_FORMA_PGTOFPG_NR_PARCELAS: TIntegerField
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
      Visible = False
    end
    object fdqryLISTA_FORMA_PGTOFPG_ENTRADA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      FixedChar = True
      Size = 3
    end
    object fdqryLISTA_FORMA_PGTOFPG_STATUS: TStringField
      FieldName = 'FPG_STATUS'
      Origin = 'FPG_STATUS'
      Visible = False
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_APLICAR_DESPESA: TStringField
      FieldName = 'FPG_APLICAR_DESPESA'
      Origin = 'FPG_APLICAR_DESPESA'
      Visible = False
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_VALOR_DESPESA: TBCDField
      FieldName = 'FPG_VALOR_DESPESA'
      Origin = 'FPG_VALOR_DESPESA'
      Visible = False
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_VALOR_PEDIDO_DESPESA: TBCDField
      FieldName = 'FPG_VALOR_PEDIDO_DESPESA'
      Origin = 'FPG_VALOR_PEDIDO_DESPESA'
      Visible = False
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_DESCRICAO_RESUMIDA: TStringField
      FieldName = 'FPG_DESCRICAO_RESUMIDA'
      Origin = 'FPG_DESCRICAO_RESUMIDA'
      Size = 100
    end
    object fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA: TStringField
      FieldName = 'FPG_ESPECIE_MOEDA'
      Origin = 'FPG_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_NOTA_FISCAL: TStringField
      FieldName = 'FPG_NOTA_FISCAL'
      Origin = 'FPG_NOTA_FISCAL'
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_FORMA_PAGTO_NFE: TStringField
      FieldName = 'FPG_FORMA_PAGTO_NFE'
      Origin = 'FPG_FORMA_PAGTO_NFE'
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_PLANO_CONTAS: TIntegerField
      FieldName = 'FPG_PLANO_CONTAS'
      Origin = 'FPG_PLANO_CONTAS'
      Visible = False
    end
  end
  object dsLISTA_FORMA_PGTO: TDataSource
    DataSet = fdqryLISTA_FORMA_PGTO
    Left = 1103
    Top = 120
  end
  object fdqryLISTA_BLOCO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'WITH ANDARES AS ('
      '    SELECT'
      '        COALESCE(A.AP_BLOCO, 1) AS AP_BLOCO,'
      '        A.AP_EMPRESA'
      '    FROM TB_APARTAMENTO A'
      '    WHERE A.AP_EMPRESA = :AP_EMPRESA'
      '    GROUP BY'
      '        A.AP_EMPRESA,'
      '        COALESCE(A.AP_BLOCO, 1)'
      ')'
      'SELECT'
      '    HC.HSPC_IMAGEM_BLOCO,'
      '    ANDARES.AP_BLOCO,'
      '    B.BAP_DESCRICAO'
      'FROM ANDARES'
      ''
      'LEFT JOIN TB_HOSP_CONFIG HC'
      '       ON HC.HSPC_EMPRESA = ANDARES.AP_EMPRESA'
      ''
      'LEFT JOIN TB_BLOCO_APTO B'
      '       ON B.BAP_EMPRESA = ANDARES.AP_EMPRESA'
      '      AND B.BAP_BLOCO   = ANDARES.AP_BLOCO'
      ''
      'ORDER BY'
      '    ANDARES.AP_BLOCO;')
    Left = 1104
    Top = 183
    ParamData = <
      item
        Name = 'AP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BLOCOHSPC_IMAGEM_BLOCO: TBlobField
      DisplayLabel = 'Imagem'
      FieldName = 'HSPC_IMAGEM_BLOCO'
      Origin = 'HSPC_IMAGEM_BLOCO'
    end
    object fdqryLISTA_BLOCOAP_BLOCO: TIntegerField
      DisplayLabel = 'Bloco Descri'#231#227'o'
      FieldName = 'AP_BLOCO'
      Origin = 'AP_BLOCO'
    end
    object fdqryLISTA_BLOCOBAP_DESCRICAO: TStringField
      FieldName = 'BAP_DESCRICAO'
      Origin = 'BAP_DESCRICAO'
      Size = 50
    end
  end
  object dsLISTA_BLOCO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BLOCO
    Left = 1104
    Top = 231
  end
  object fdqryLISTA_STATUS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHospedagem
    SQL.Strings = (
      'SELECT'
      '    1 AS STATUS_ID,'
      '    '#39'LIVRE'#39' AS STATUS_DESCRICAO,'
      '    '#39'L'#39' AS STATUS,'
      '    H.HSPC_IMAGEM_LIVRE AS IMAGEM'
      'FROM TB_HOSP_CONFIG H'
      'WHERE H.HSPC_EMPRESA = :AP_EMPRESA'
      ''
      'UNION ALL'
      ''
      'SELECT'
      '    2 AS STATUS_ID,'
      '    '#39'RESERVADO'#39' AS STATUS_DESCRICAO,'
      '    '#39'R'#39' AS STATUS,'
      '    H.HSPC_IMAGEM_RESERVADO AS IMAGEM'
      'FROM TB_HOSP_CONFIG H'
      'WHERE H.HSPC_EMPRESA = :AP_EMPRESA'
      ''
      'UNION ALL'
      ''
      'SELECT'
      '    3 AS STATUS_ID,'
      '    '#39'OCUPADO'#39' AS STATUS_DESCRICAO,'
      '    '#39'O'#39' AS STATUS,'
      '    H.HSPC_IMAGEM_OCUPADO AS IMAGEM'
      'FROM TB_HOSP_CONFIG H'
      'WHERE H.HSPC_EMPRESA = :AP_EMPRESA'
      ''
      'UNION ALL'
      ''
      'SELECT'
      '    4 AS STATUS_ID,'
      '    '#39'MANUTEN'#199#195'O'#39' AS STATUS_DESCRICAO,'
      '    '#39'M'#39' AS STATUS,'
      '    H.HSPC_IMAGEM_MANUTENCAO AS IMAGEM'
      'FROM TB_HOSP_CONFIG H'
      'WHERE H.HSPC_EMPRESA = :AP_EMPRESA'
      ''
      'UNION ALL'
      ''
      'SELECT'
      '    5 AS STATUS_ID,'
      '    '#39'FINALIZADO'#39' AS STATUS_DESCRICAO,'
      '    '#39'F'#39' AS STATUS,'
      '    H.HSPC_IMAGEM_FINALIZADO AS IMAGEM'
      'FROM TB_HOSP_CONFIG H'
      'WHERE H.HSPC_EMPRESA = :AP_EMPRESA'
      ''
      'ORDER BY 1;')
    Left = 1104
    Top = 295
    ParamData = <
      item
        Name = 'AP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_STATUSSTATUS_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'STATUS_ID'
      Origin = 'STATUS_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_STATUSSTATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'STATUS'
      Origin = 'STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_STATUSSTATUS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'STATUS_DESCRICAO'
      Origin = 'STATUS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryLISTA_STATUSIMAGEM: TBlobField
      FieldName = 'IMAGEM'
      Origin = 'HSPC_IMAGEM_LIVRE'
    end
  end
  object dsLISTA_STATUS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_STATUS
    Left = 1104
    Top = 343
  end
end
