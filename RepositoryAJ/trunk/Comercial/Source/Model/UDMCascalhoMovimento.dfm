object DMCascalhoMovimento: TDMCascalhoMovimento
  OldCreateOrder = False
  Height = 274
  Width = 398
  object fdtrnsCascalhoMovimento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_CASCALHOMovimento: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCascalhoMovimento
    SQL.Strings = (
      'select '
      '    tb_cascalho_movimento.casmov_empresa,'
      '    tb_cascalho_movimento.casmov_id,'
      '    tb_cascalho_movimento.casmov_numero_controle,'
      '    tb_cascalho_movimento.casmov_emissao,'
      '    tb_cascalho_movimento.casmov_hora_entrega,'
      '    tb_cascalho_movimento.casmov_cliente,'
      '    tb_cascalho_movimento.casmov_obra,'
      '    tb_cascalho_movimento.casmov_observacao,'
      '    tb_cascalho_movimento.casmov_veiculo,'
      '    tb_cascalho_movimento.casmov_transportador,'
      '    tb_cascalho_movimento.casmov_duplicata,'
      '    tb_cascalho_movimento.casmov_origem,'
      '    tb_cascalho_movimento.casmov_destino,'
      '    tb_cascalho_movimento.casmov_status,'
      '    tb_cascalho_movimento.casmov_usuario_baixa,'
      '    tb_cascalho_movimento.casmov_data_baixa,'
      '    tb_cascalho_movimento.casmov_hora_baixa,'
      '    tb_cascalho_movimento.casmov_qtde_viagem,'
      '    tb_cascalho_movimento.casmov_qtde_m3,'
      '    tb_cascalho_movimento.casmov_total_m3,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_obras.obr_endereco'
      ''
      'from tb_cascalho_movimento'
      ''
      
        '   left outer join tb_cliente on (tb_cascalho_movimento.casmov_e' +
        'mpresa = tb_cliente.cli_empresa) and (tb_cascalho_movimento.casm' +
        'ov_cliente = tb_cliente.cli_id)'
      
        '   left outer join tb_obras on (tb_cascalho_movimento.casmov_emp' +
        'resa = tb_obras.obr_empresa) and (tb_cascalho_movimento.casmov_o' +
        'bra = tb_obras.obr_id)'
      ''
      'where '
      ''
      '   ('
      '      (tb_cascalho_movimento.casmov_empresa = :casmov_empresa)'
      '   )'
      'order by tb_cascalho_movimento.casmov_id desc')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'CASMOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CASCALHOMovimentoCASMOV_EMPRESA: TIntegerField
      FieldName = 'CASMOV_EMPRESA'
      Origin = 'CASMOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'CASMOV_ID'
      Origin = 'CASMOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_NUMERO_CONTROLE: TIntegerField
      Alignment = taCenter
      FieldName = 'CASMOV_NUMERO_CONTROLE'
      Origin = 'CASMOV_NUMERO_CONTROLE'
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_EMISSAO: TDateField
      Alignment = taCenter
      FieldName = 'CASMOV_EMISSAO'
      Origin = 'CASMOV_EMISSAO'
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_HORA_ENTREGA: TTimeField
      FieldName = 'CASMOV_HORA_ENTREGA'
      Origin = 'CASMOV_HORA_ENTREGA'
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_CLIENTE: TIntegerField
      Alignment = taCenter
      FieldName = 'CASMOV_CLIENTE'
      Origin = 'CASMOV_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CASCALHOMovimentoCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_OBRA: TIntegerField
      Alignment = taCenter
      FieldName = 'CASMOV_OBRA'
      Origin = 'CASMOV_OBRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryLISTA_CASCALHOMovimentoOBR_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'OBR_ENDERECO'
      Origin = 'OBR_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_OBSERVACAO: TBlobField
      FieldName = 'CASMOV_OBSERVACAO'
      Origin = 'CASMOV_OBSERVACAO'
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_VEICULO: TIntegerField
      FieldName = 'CASMOV_VEICULO'
      Origin = 'CASMOV_VEICULO'
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_TRANSPORTADOR: TIntegerField
      FieldName = 'CASMOV_TRANSPORTADOR'
      Origin = 'CASMOV_TRANSPORTADOR'
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_DUPLICATA: TStringField
      FieldName = 'CASMOV_DUPLICATA'
      Origin = 'CASMOV_DUPLICATA'
      Size = 3
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_ORIGEM: TIntegerField
      FieldName = 'CASMOV_ORIGEM'
      Origin = 'CASMOV_ORIGEM'
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_DESTINO: TIntegerField
      FieldName = 'CASMOV_DESTINO'
      Origin = 'CASMOV_DESTINO'
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_STATUS: TStringField
      FieldName = 'CASMOV_STATUS'
      Origin = 'CASMOV_STATUS'
      Size = 10
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_USUARIO_BAIXA: TStringField
      FieldName = 'CASMOV_USUARIO_BAIXA'
      Origin = 'CASMOV_USUARIO_BAIXA'
      Size = 15
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_DATA_BAIXA: TDateField
      FieldName = 'CASMOV_DATA_BAIXA'
      Origin = 'CASMOV_DATA_BAIXA'
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_HORA_BAIXA: TTimeField
      FieldName = 'CASMOV_HORA_BAIXA'
      Origin = 'CASMOV_HORA_BAIXA'
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_QTDE_VIAGEM: TIntegerField
      FieldName = 'CASMOV_QTDE_VIAGEM'
      Origin = 'CASMOV_QTDE_VIAGEM'
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_QTDE_M3: TBCDField
      FieldName = 'CASMOV_QTDE_M3'
      Origin = 'CASMOV_QTDE_M3'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CASCALHOMovimentoCASMOV_TOTAL_M3: TBCDField
      FieldName = 'CASMOV_TOTAL_M3'
      Origin = 'CASMOV_TOTAL_M3'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_CASCALHOMovimento: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCascalhoMovimento
    SQL.Strings = (
      'select '
      '    tb_cascalho_movimento.casmov_empresa,'
      '    tb_cascalho_movimento.casmov_id,'
      '    tb_cascalho_movimento.casmov_numero_controle,'
      '    tb_cascalho_movimento.casmov_emissao,'
      '    tb_cascalho_movimento.casmov_hora_entrega,'
      '    tb_cascalho_movimento.casmov_cliente,'
      '    tb_cascalho_movimento.casmov_obra,'
      '    tb_cascalho_movimento.casmov_observacao,'
      '    tb_cascalho_movimento.casmov_veiculo,'
      '    tb_cascalho_movimento.casmov_transportador,'
      '    tb_cascalho_movimento.casmov_duplicata,'
      '    tb_cascalho_movimento.casmov_origem,'
      '    tb_cascalho_movimento.casmov_destino,'
      '    tb_cascalho_movimento.casmov_status,'
      '    tb_cascalho_movimento.casmov_usuario_baixa,'
      '    tb_cascalho_movimento.casmov_data_baixa,'
      '    tb_cascalho_movimento.casmov_hora_baixa,'
      '    tb_cascalho_movimento.casmov_qtde_viagem,'
      '    tb_cascalho_movimento.casmov_qtde_m3,'
      '    tb_cascalho_movimento.casmov_total_m3'
      '    '
      'from tb_cascalho_movimento'
      'where '
      '   ('
      '      (tb_cascalho_movimento.casmov_empresa = :casmov_empresa)'
      '   and '
      '      (tb_cascalho_movimento.casmov_id = :casmov_id)'
      '   )'
      'order by tb_cascalho_movimento.casmov_id')
    Left = 256
    Top = 104
    ParamData = <
      item
        Name = 'CASMOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CASMOV_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CASCALHOMovimentoCASMOV_EMPRESA: TIntegerField
      FieldName = 'CASMOV_EMPRESA'
      Origin = 'CASMOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_ID: TIntegerField
      FieldName = 'CASMOV_ID'
      Origin = 'CASMOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_NUMERO_CONTROLE: TIntegerField
      FieldName = 'CASMOV_NUMERO_CONTROLE'
      Origin = 'CASMOV_NUMERO_CONTROLE'
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_EMISSAO: TDateField
      FieldName = 'CASMOV_EMISSAO'
      Origin = 'CASMOV_EMISSAO'
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_HORA_ENTREGA: TTimeField
      FieldName = 'CASMOV_HORA_ENTREGA'
      Origin = 'CASMOV_HORA_ENTREGA'
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_CLIENTE: TIntegerField
      FieldName = 'CASMOV_CLIENTE'
      Origin = 'CASMOV_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_OBRA: TIntegerField
      FieldName = 'CASMOV_OBRA'
      Origin = 'CASMOV_OBRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_OBSERVACAO: TBlobField
      FieldName = 'CASMOV_OBSERVACAO'
      Origin = 'CASMOV_OBSERVACAO'
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_VEICULO: TIntegerField
      FieldName = 'CASMOV_VEICULO'
      Origin = 'CASMOV_VEICULO'
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_TRANSPORTADOR: TIntegerField
      FieldName = 'CASMOV_TRANSPORTADOR'
      Origin = 'CASMOV_TRANSPORTADOR'
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_DUPLICATA: TStringField
      FieldName = 'CASMOV_DUPLICATA'
      Origin = 'CASMOV_DUPLICATA'
      Size = 3
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_ORIGEM: TIntegerField
      FieldName = 'CASMOV_ORIGEM'
      Origin = 'CASMOV_ORIGEM'
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_DESTINO: TIntegerField
      FieldName = 'CASMOV_DESTINO'
      Origin = 'CASMOV_DESTINO'
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_STATUS: TStringField
      FieldName = 'CASMOV_STATUS'
      Origin = 'CASMOV_STATUS'
      Size = 10
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_USUARIO_BAIXA: TStringField
      FieldName = 'CASMOV_USUARIO_BAIXA'
      Origin = 'CASMOV_USUARIO_BAIXA'
      Size = 15
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_DATA_BAIXA: TDateField
      FieldName = 'CASMOV_DATA_BAIXA'
      Origin = 'CASMOV_DATA_BAIXA'
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_HORA_BAIXA: TTimeField
      FieldName = 'CASMOV_HORA_BAIXA'
      Origin = 'CASMOV_HORA_BAIXA'
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_QTDE_VIAGEM: TIntegerField
      FieldName = 'CASMOV_QTDE_VIAGEM'
      Origin = 'CASMOV_QTDE_VIAGEM'
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_QTDE_M3: TBCDField
      FieldName = 'CASMOV_QTDE_M3'
      Origin = 'CASMOV_QTDE_M3'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_CASCALHOMovimentoCASMOV_TOTAL_M3: TBCDField
      FieldName = 'CASMOV_TOTAL_M3'
      Origin = 'CASMOV_TOTAL_M3'
      currency = True
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_CASCALHOMovimento: TDataSource
    DataSet = fdqryLISTA_CASCALHOMovimento
    Left = 80
    Top = 168
  end
  object dsTB_CASCALHOMovimento: TDataSource
    DataSet = fdqryTB_CASCALHOMovimento
    Left = 256
    Top = 168
  end
end
