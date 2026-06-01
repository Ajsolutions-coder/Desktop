object DMNaturezaOperacao: TDMNaturezaOperacao
  Height = 243
  Width = 445
  object fdtrnsNaturezaOperacao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 24
  end
  object fdqryLISTA_NAT_OP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNaturezaOperacao
    SQL.Strings = (
      'select  '
      '    tb_natureza_operacao.*,'
      '    tb_cfop_grupo.cfopg_descricao'
      'from tb_natureza_operacao'
      
        '   left outer join tb_cfop_grupo on (tb_natureza_operacao.nop_cf' +
        'op_grupo = tb_cfop_grupo.cfopg_id)'
      'where '
      '   ('
      '      (tb_natureza_operacao.nop_empresa = :nop_empresa)'
      '   )'
      'order by tb_natureza_operacao.nop_id desc')
    Left = 72
    Top = 96
    ParamData = <
      item
        Name = 'NOP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_NAT_OPNOP_EMPRESA: TIntegerField
      FieldName = 'NOP_EMPRESA'
      Origin = 'NOP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NAT_OPNOP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NOP_ID'
      Origin = 'NOP_ID'
    end
    object fdqryLISTA_NAT_OPNOP_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'NOP_TIPO'
      Origin = 'NOP_TIPO'
      Size = 1
    end
    object fdqryLISTA_NAT_OPNOP_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      Size = 4
    end
    object fdqryLISTA_NAT_OPNOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_NAT_OPNOP_DESCRICAO_NF: TStringField
      DisplayLabel = 'Descri'#231#227'o NFe'
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      Size = 100
    end
    object fdqryLISTA_NAT_OPNOP_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'NOP_CST'
      Origin = 'NOP_CST'
      Size = 4
    end
    object fdqryLISTA_NAT_OPNOP_GERA_FINANCEIRO: TStringField
      DisplayLabel = 'Gerar Financeiro'
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryLISTA_NAT_OPNOP_MOVIMENTA_ESTOQUE: TStringField
      DisplayLabel = 'Movimenta Estoque'
      FieldName = 'NOP_MOVIMENTA_ESTOQUE'
      Origin = 'NOP_MOVIMENTA_ESTOQUE'
      Size = 1
    end
    object fdqryLISTA_NAT_OPNOP_MENSAGEM: TBlobField
      FieldName = 'NOP_MENSAGEM'
      Origin = 'NOP_MENSAGEM'
    end
    object fdqryLISTA_NAT_OPNOP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NOP_STATUS'
      Origin = 'NOP_STATUS'
      Size = 1
    end
    object fdqryLISTA_NAT_OPNOP_EMITIR_RECEBER: TStringField
      DisplayLabel = 'Emitir / Receber'
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryLISTA_NAT_OPNOP_DESTINATARIO_REMETENTE: TStringField
      DisplayLabel = 'Destinat'#225'rio / Remetente'
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
    object fdqryLISTA_NAT_OPCFOPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grupo CFOPs'
      FieldName = 'CFOPG_DESCRICAO'
      Origin = 'CFOPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NAT_OPNOP_CFOP_GRUPO: TIntegerField
      DisplayLabel = 'Grupo CFOP'
      FieldName = 'NOP_CFOP_GRUPO'
      Origin = 'NOP_CFOP_GRUPO'
    end
    object fdqryLISTA_NAT_OPNOP_CONTA_CREDITO_AVISTA: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito '#192' Vista'
      FieldName = 'NOP_CONTA_CREDITO_AVISTA'
      Origin = 'NOP_CONTA_CREDITO_AVISTA'
    end
    object fdqryLISTA_NAT_OPNOP_CONTA_CREDITO_APRAZO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito '#224' Prazo'
      FieldName = 'NOP_CONTA_CREDITO_APRAZO'
      Origin = 'NOP_CONTA_CREDITO_APRAZO'
    end
    object fdqryLISTA_NAT_OPNOP_CONTA_CREDITO_CARTAO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito Cart'#227'o'
      FieldName = 'NOP_CONTA_CREDITO_CARTAO'
      Origin = 'NOP_CONTA_CREDITO_CARTAO'
    end
    object fdqryLISTA_NAT_OPNOP_CONTA_DEBITO_AVISTA: TIntegerField
      DisplayLabel = 'Conta D'#233'bito '#224' Vista'
      FieldName = 'NOP_CONTA_DEBITO_AVISTA'
      Origin = 'NOP_CONTA_DEBITO_AVISTA'
    end
    object fdqryLISTA_NAT_OPNOP_CONTA_DEBITO_APRAZO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito '#224' Prazo'
      FieldName = 'NOP_CONTA_DEBITO_APRAZO'
      Origin = 'NOP_CONTA_DEBITO_APRAZO'
    end
    object fdqryLISTA_NAT_OPNOP_CONTA_DEBITO_CARTAO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito Cart'#227'o'
      FieldName = 'NOP_CONTA_DEBITO_CARTAO'
      Origin = 'NOP_CONTA_DEBITO_CARTAO'
    end
    object fdqryLISTA_NAT_OPNOP_CALCULA_ICMS: TStringField
      FieldName = 'NOP_CALCULA_ICMS'
      Origin = 'NOP_CALCULA_ICMS'
      Size = 1
    end
    object fdqryLISTA_NAT_OPNOP_PADRAO: TStringField
      DisplayLabel = 'Padr'#227'o'
      FieldName = 'NOP_PADRAO'
      Origin = 'NOP_PADRAO'
      Size = 1
    end
    object fdqryLISTA_NAT_OPNOP_EXPORTAR: TStringField
      DisplayLabel = 'Exportar'
      FieldName = 'NOP_EXPORTAR'
      Origin = 'NOP_EXPORTAR'
      Size = 1
    end
    object fdqryLISTA_NAT_OPNOP_ALIQ_CREDITO_ICMS: TBCDField
      DisplayLabel = 'Al'#237'q. Cr'#233'dito ICMS (%)'
      FieldName = 'NOP_ALIQ_CREDITO_ICMS'
      Origin = 'NOP_ALIQ_CREDITO_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NAT_OPNOP_PEDIR_LIBERACAO: TStringField
      DisplayLabel = 'Exigir Libera'#231#227'o'
      FieldName = 'NOP_PEDIR_LIBERACAO'
      Origin = 'NOP_PEDIR_LIBERACAO'
      Size = 1
    end
    object fdqryLISTA_NAT_OPNOP_CALCULO_DOLLAR_NET: TStringField
      FieldName = 'NOP_CALCULO_DOLLAR_NET'
      Origin = 'NOP_CALCULO_DOLLAR_NET'
      Size = 1
    end
  end
  object fdqryTB_NAT_OP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNaturezaOperacao
    SQL.Strings = (
      'select *'
      'from tb_natureza_operacao'
      'where '
      '   ('
      '      (tb_natureza_operacao.nop_empresa = :nop_empresa)'
      '    and'
      '      (tb_natureza_operacao.nop_id = :nop_id)'
      '   )'
      '')
    Left = 208
    Top = 96
    ParamData = <
      item
        Name = 'NOP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NAT_OPNOP_EMPRESA: TIntegerField
      FieldName = 'NOP_EMPRESA'
      Origin = 'NOP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NAT_OPNOP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NOP_ID'
      Origin = 'NOP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NAT_OPNOP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NOP_STATUS'
      Origin = 'NOP_STATUS'
      Size = 1
    end
    object fdqryTB_NAT_OPNOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      Size = 100
    end
    object fdqryTB_NAT_OPNOP_DESCRICAO_NF: TStringField
      DisplayLabel = 'Descri'#231#227'o Nota Fiscal'
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      Size = 100
    end
    object fdqryTB_NAT_OPNOP_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'NOP_TIPO'
      Origin = 'NOP_TIPO'
      Size = 1
    end
    object fdqryTB_NAT_OPNOP_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      Size = 4
    end
    object fdqryTB_NAT_OPNOP_CST: TStringField
      FieldName = 'NOP_CST'
      Origin = 'NOP_CST'
      Size = 4
    end
    object fdqryTB_NAT_OPNOP_DESTINATARIO_REMETENTE: TStringField
      DisplayLabel = 'Destinat'#225'rio / Remetente'
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
    object fdqryTB_NAT_OPNOP_EMITIR_RECEBER: TStringField
      DisplayLabel = 'Emitir / Receber'
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryTB_NAT_OPNOP_GERA_FINANCEIRO: TStringField
      DisplayLabel = 'Gera Financeiro'
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryTB_NAT_OPNOP_MOVIMENTA_ESTOQUE: TStringField
      DisplayLabel = 'Movimenta Estoque'
      FieldName = 'NOP_MOVIMENTA_ESTOQUE'
      Origin = 'NOP_MOVIMENTA_ESTOQUE'
      Size = 1
    end
    object fdqryTB_NAT_OPNOP_MENSAGEM: TBlobField
      DisplayLabel = 'Mensagem Nota Fiscal'
      FieldName = 'NOP_MENSAGEM'
      Origin = 'NOP_MENSAGEM'
    end
    object fdqryTB_NAT_OPNOP_CALCULA_ICMS: TStringField
      DisplayLabel = 'Calcula ICMS'
      FieldName = 'NOP_CALCULA_ICMS'
      Origin = 'NOP_CALCULA_ICMS'
      Size = 1
    end
    object fdqryTB_NAT_OPNOP_PADRAO: TStringField
      DisplayLabel = 'Padr'#227'o'
      FieldName = 'NOP_PADRAO'
      Origin = 'NOP_PADRAO'
      Size = 1
    end
    object fdqryTB_NAT_OPNOP_CFOP_GRUPO: TIntegerField
      DisplayLabel = 'Grupo CFOP'
      FieldName = 'NOP_CFOP_GRUPO'
      Origin = 'NOP_CFOP_GRUPO'
    end
    object fdqryTB_NAT_OPNOP_EXPORTAR: TStringField
      DisplayLabel = 'Exportar'
      FieldName = 'NOP_EXPORTAR'
      Origin = 'NOP_EXPORTAR'
      Size = 1
    end
    object fdqryTB_NAT_OPNOP_ALIQ_CREDITO_ICMS: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'dito ICMS'
      FieldName = 'NOP_ALIQ_CREDITO_ICMS'
      Origin = 'NOP_ALIQ_CREDITO_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NAT_OPNOP_PEDIR_LIBERACAO: TStringField
      DisplayLabel = 'Pedir Libera'#231#227'o'
      FieldName = 'NOP_PEDIR_LIBERACAO'
      Origin = 'NOP_PEDIR_LIBERACAO'
      Size = 1
    end
    object fdqryTB_NAT_OPNOP_CONTA_CREDITO_AVISTA: TIntegerField
      DisplayLabel = 'Conta '#224' Vista'
      FieldName = 'NOP_CONTA_CREDITO_AVISTA'
      Origin = 'NOP_CONTA_CREDITO_AVISTA'
    end
    object fdqryTB_NAT_OPNOP_CONTA_CREDITO_APRAZO: TIntegerField
      DisplayLabel = 'Cr'#233'dito '#224' Prazo'
      FieldName = 'NOP_CONTA_CREDITO_APRAZO'
      Origin = 'NOP_CONTA_CREDITO_APRAZO'
    end
    object fdqryTB_NAT_OPNOP_CONTA_CREDITO_CARTAO: TIntegerField
      DisplayLabel = 'Cr'#233'dito Cart'#227'o'
      FieldName = 'NOP_CONTA_CREDITO_CARTAO'
      Origin = 'NOP_CONTA_CREDITO_CARTAO'
    end
    object fdqryTB_NAT_OPNOP_CONTA_DEBITO_AVISTA: TIntegerField
      DisplayLabel = 'D'#233'bito '#224' Vista'
      FieldName = 'NOP_CONTA_DEBITO_AVISTA'
      Origin = 'NOP_CONTA_DEBITO_AVISTA'
    end
    object fdqryTB_NAT_OPNOP_CONTA_DEBITO_APRAZO: TIntegerField
      DisplayLabel = 'D'#233'bito '#224' Prazo'
      FieldName = 'NOP_CONTA_DEBITO_APRAZO'
      Origin = 'NOP_CONTA_DEBITO_APRAZO'
    end
    object fdqryTB_NAT_OPNOP_CONTA_DEBITO_CARTAO: TIntegerField
      DisplayLabel = 'D'#233'bito Cart'#227'o'
      FieldName = 'NOP_CONTA_DEBITO_CARTAO'
      Origin = 'NOP_CONTA_DEBITO_CARTAO'
    end
    object fdqryTB_NAT_OPNOP_CALCULO_DOLLAR_NET: TStringField
      FieldName = 'NOP_CALCULO_DOLLAR_NET'
      Origin = 'NOP_CALCULO_DOLLAR_NET'
      Size = 1
    end
    object fdqryTB_NAT_OPNOP_SITUACAO_DOCUMENTO: TStringField
      FieldName = 'NOP_SITUACAO_DOCUMENTO'
      Origin = 'NOP_SITUACAO_DOCUMENTO'
      Size = 2
    end
    object fdqryTB_NAT_OPNOP_REGRA_TRIBUTARIA: TIntegerField
      FieldName = 'NOP_REGRA_TRIBUTARIA'
      Origin = 'NOP_REGRA_TRIBUTARIA'
    end
  end
  object dsLISTA_NAT_OP: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NAT_OP
    Left = 72
    Top = 160
  end
  object dsTB_NAT_OP: TDataSource
    DataSet = fdqryTB_NAT_OP
    Left = 208
    Top = 160
  end
  object dsPESQUISA_NAT_OP: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_NAT_OP
    Left = 339
    Top = 161
  end
  object fdqryPESQUISA_NAT_OP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNaturezaOperacao
    SQL.Strings = (
      'select '
      '    tb_natureza_operacao.nop_empresa,'
      '    tb_natureza_operacao.nop_id,'
      '    tb_natureza_operacao.nop_status,'
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_natureza_operacao.nop_descricao_nf,'
      '    case tb_natureza_operacao.nop_tipo when '#39'E'#39' then '#39'ENTRADA'#39
      '                                       when '#39'S'#39' then '#39'SA'#205'DA'#39
      '                                       end as nop_tipo,'
      '    tb_natureza_operacao.nop_cfop,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then '#39'CLIENTE'#39
      
        '                                                         when '#39'F' +
        #39' then '#39'FORNECEDOR'#39
      
        '                                                         end as ' +
        'nop_destinatario_remetente,'
      
        '    case tb_natureza_operacao.nop_gera_financeiro when '#39'S'#39' then ' +
        #39'SIM'#39
      
        '                                                  when '#39'N'#39' then ' +
        #39'N'#195'O'#39
      
        '                                                  end as nop_ger' +
        'a_financeiro,'
      
        '    case tb_natureza_operacao.nop_movimenta_estoque when '#39'S'#39' the' +
        'n '#39'SIM'#39
      
        '                                                  when '#39'N'#39' then ' +
        #39'N'#195'O'#39
      
        '                                                  end as nop_mov' +
        'imenta_estoque, '
      '    tb_natureza_operacao.nop_mensagem'
      'from tb_natureza_operacao'
      'where '
      '   ('
      '      (tb_natureza_operacao.nop_empresa = :nop_empresa)'
      '    and'
      
        '      (tb_natureza_operacao.nop_emitir_receber = :nop_emitir_rec' +
        'eber)'
      '   )'
      'order by tb_natureza_operacao.nop_id ')
    Left = 337
    Top = 96
    ParamData = <
      item
        Name = 'NOP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOP_EMITIR_RECEBER'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end>
    object fdqryPESQUISA_NAT_OPNOP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 7
      FieldName = 'NOP_ID'
      Origin = 'NOP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_NAT_OPNOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 40
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_NAT_OPNOP_TIPO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      DisplayWidth = 10
      FieldName = 'NOP_TIPO'
      Origin = 'NOP_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryPESQUISA_NAT_OPNOP_CFOP: TStringField
      DisplayLabel = 'CFOP'
      DisplayWidth = 10
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      Size = 4
    end
    object fdqryPESQUISA_NAT_OPNOP_DESCRICAO_NF: TStringField
      DisplayLabel = 'Descri'#231#227'o NF-e'
      DisplayWidth = 40
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      Size = 100
    end
    object fdqryPESQUISA_NAT_OPNOP_DESTINATARIO_REMETENTE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dest/Remet.'
      DisplayWidth = 15
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      FixedChar = True
      Size = 10
    end
    object fdqryPESQUISA_NAT_OPNOP_GERA_FINANCEIRO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Gera Fin.'
      DisplayWidth = 10
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      FixedChar = True
      Size = 3
    end
    object fdqryPESQUISA_NAT_OPNOP_MOVIMENTA_ESTOQUE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Mov.Estoque'
      DisplayWidth = 12
      FieldName = 'NOP_MOVIMENTA_ESTOQUE'
      Origin = 'NOP_MOVIMENTA_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      FixedChar = True
      Size = 3
    end
    object fdqryPESQUISA_NAT_OPNOP_EMPRESA: TIntegerField
      FieldName = 'NOP_EMPRESA'
      Origin = 'NOP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryPESQUISA_NAT_OPNOP_STATUS: TStringField
      FieldName = 'NOP_STATUS'
      Origin = 'NOP_STATUS'
      Visible = False
      Size = 1
    end
    object fdqryPESQUISA_NAT_OPNOP_EMITIR_RECEBER: TStringField
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      Visible = False
      Size = 1
    end
    object fdqryPESQUISA_NAT_OPNOP_MENSAGEM: TBlobField
      FieldName = 'NOP_MENSAGEM'
      Origin = 'NOP_MENSAGEM'
      Visible = False
    end
  end
end
