object DMSpedFiscal: TDMSpedFiscal
  OldCreateOrder = False
  Height = 622
  Width = 1147
  object fdtrnsSpedFiscal: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 63
    Top = 16
  end
  object fdqryBloco0_Reg0150: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select'
      '    distinct'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_rsocial_nome'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_rsocial_nome'
      
        '                                                         end as ' +
        'Dest_Nome,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_tipo_pessoa'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_tipo_pessoa'
      
        '                                                         end as ' +
        'Dest_Tipo_Pessoa,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'Dest_Cnpj_Cpf,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_ie_rg'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_ie_rg'
      
        '                                                         end as ' +
        'Dest_IE_RG,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_endereco'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_endereco'
      
        '                                                         end as ' +
        'Dest_Endereco,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_complemento'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_complemento'
      
        '                                                         end as ' +
        'Dest_Complemento,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_numero'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_numero'
      
        '                                                         end as ' +
        'Dest_Numero,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_bairro'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_bairro'
      
        '                                                         end as ' +
        'Dest_Bairro,'
      ''
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cidade.cid_codigo_municipio'
      
        '                                                         when '#39'F' +
        #39' then tb_cidade_for.cid_codigo_municipio'
      
        '                                                         end as ' +
        'Dest_Cod_Municipio'
      '    '
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      '      ( '
      
        '        (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39') and ((tb' +
        '_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39 +
        ')) and (tb_nota_fiscal.nf_modelo <> '#39'65'#39')'
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '    and'
      '      (select'
      '            Count(tb_nota_fiscal_item.nfi_nota_fiscal)'
      '        from tb_nota_fiscal_item'
      '        where'
      '           (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '           and'
      
        '           (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal' +
        '.nf_id)'
      ''
      '      ) > 0'
      '   )'
      '   order by tb_nota_fiscal.nf_id')
    Left = 195
    Top = 115
    ParamData = <
      item
        Name = 'NF_EMPRESA'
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
    object fdqryBloco0_Reg0150DEST_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_NOME'
      Origin = 'DEST_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryBloco0_Reg0150DEST_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_TIPO_PESSOA'
      Origin = 'DEST_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryBloco0_Reg0150DEST_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryBloco0_Reg0150DEST_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_IE_RG'
      Origin = 'DEST_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryBloco0_Reg0150DEST_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_ENDERECO'
      Origin = 'DEST_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryBloco0_Reg0150DEST_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_COMPLEMENTO'
      Origin = 'DEST_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryBloco0_Reg0150DEST_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_NUMERO'
      Origin = 'DEST_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryBloco0_Reg0150DEST_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_BAIRRO'
      Origin = 'DEST_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryBloco0_Reg0150DEST_COD_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_COD_MUNICIPIO'
      Origin = 'DEST_COD_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryBloco0_Reg0150NOP_DESTINATARIO_REMETENTE: TStringField
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
  end
  object fdqryBloco0_Reg0190: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    distinct'
      '    tb_nota_fiscal_item.nfi_unidade,'
      '    tb_unidade_medida.un_descricao'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal_item.' +
        'nfi_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fis' +
        'cal_item.nfi_cfop = tb_natureza_operacao.nop_cfop)'
      
        '   left outer join tb_unidade_medida on (tb_nota_fiscal_item.nfi' +
        '_unidade = tb_unidade_medida.un_sigla)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   and'
      '      (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '   )'
      '   order by tb_nota_fiscal.nf_id'
      ''
      ''
      ''
      '')
    Left = 195
    Top = 163
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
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
    object fdqryBloco0_Reg0190NFI_UNIDADE: TStringField
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 3
    end
    object fdqryBloco0_Reg0190UN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryBloco0_Reg0200: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select distinct '
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_cod_barras,'
      '    tb_produto_tributo.prdt_tipo_produto,'
      '    tb_ncm.ncm_codigo,'
      '    tb_ncm.ncm_genero,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_un_compra,'
      '    tb_produto_tributo.prdt_icms_aliq,'
      '    tb_produto_tributo.prdt_cest'
      'from tb_produto'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      
        '   left outer join tb_ncm on (tb_produto.prd_ncm = tb_ncm.ncm_co' +
        'digo)'
      'where'
      '   (tb_produto.prd_empresa = :prd_empresa)'
      '   and'
      
        '   ( tb_produto.prd_id in ( select tb_nota_fiscal_item.nfi_produ' +
        'to from tb_nota_fiscal_item'
      
        '                            left outer join tb_nota_fiscal on (t' +
        'b_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and ' +
        '(tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '                            left outer join tb_natureza_operacao' +
        ' on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empres' +
        'a) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operac' +
        'ao.nop_id)'
      '                            where'
      
        '                              (tb_nota_fiscal_item.nfi_empresa =' +
        ' :prd_empresa)'
      '                            and'
      
        '                              (tb_nota_fiscal.nf_dt_emissao betw' +
        'een :data_inicial and :data_final)'
      '                            and'
      
        '                              (tb_natureza_operacao.nop_emitir_r' +
        'eceber = '#39'R'#39')'
      '                            and'
      
        '                              (tb_nota_fiscal.nf_modelo in ('#39'55'#39 +
        ', '#39'01'#39', '#39'1B'#39', '#39'04'#39', '#39'65'#39'))'
      '                          )'
      '   or'
      
        '   ( tb_produto.prd_id in ( select tb_cupom_fiscal_item.cfii_pro' +
        'duto from tb_cupom_fiscal_item'
      
        '                            left outer join tb_cupom_fiscal on (' +
        'tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa)' +
        ' and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.c' +
        'fi_id)'
      
        '                            left outer join tb_ecf on (tb_cupom_' +
        'fiscal.cfi_empresa = tb_ecf.ecf_empresa) and (tb_cupom_fiscal.cf' +
        'i_ecf = tb_ecf.ecf_id)'
      '                            where'
      
        '                              (tb_cupom_fiscal_item.cfii_empresa' +
        ' = :prd_empresa)'
      '                            and'
      
        '                              (tb_cupom_fiscal.cfi_dt_emissao be' +
        'tween :data_inicial and :data_final)'
      '                            and'
      
        '                              (tb_cupom_fiscal.cfi_situacao <> '#39 +
        'C'#39')'
      '                            and'
      
        '                              (tb_cupom_fiscal_item.cfii_situaca' +
        'o <> '#39'C'#39')'
      '                            and'
      '                              (tb_ecf.ecf_status <> '#39'I'#39')'
      '                          )'
      '   )'
      '   or'
      
        '   ( tb_produto.prd_id in ( select tb_nota_fiscal_consumidor_ite' +
        'm.nfci_produto from tb_nota_fiscal_consumidor_item'
      
        '                            left outer join tb_nota_fiscal_consu' +
        'midor on (tb_nota_fiscal_consumidor_item.nfci_empresa = tb_nota_' +
        'fiscal_consumidor.nfc_empresa) and (tb_nota_fiscal_consumidor_it' +
        'em.nfci_numero_nota = tb_nota_fiscal_consumidor.nfc_id)'
      '                            where'
      
        '                              (tb_nota_fiscal_consumidor_item.nf' +
        'ci_empresa = :prd_empresa)'
      '                            and'
      
        '                              (tb_nota_fiscal_consumidor.nfc_dt_' +
        'venda between :data_inicial and :data_final)'
      '                            and'
      
        '                              (tb_nota_fiscal_consumidor.nfc_sit' +
        'uacao <> '#39'C'#39')'
      '                            and'
      
        '                              (tb_nota_fiscal_consumidor_item.nf' +
        'ci_situacao <> '#39'C'#39')'
      '                          )'
      '   )'
      '   or'
      '   tb_produto.prd_id in ('
      '                           select'
      '                             tb_produto.prd_id'
      '                           from tb_produto'
      '                           where'
      
        '                             (tb_produto.prd_empresa = :prd_empr' +
        'esa)'
      '                            and'
      
        '                             ((select coalesce (produto_estoque,' +
        ' 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produ' +
        'to.prd_id, :data_inventario))  > 0)'
      '                           )'
      ')')
    Left = 195
    Top = 211
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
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
      end
      item
        Name = 'DATA_INVENTARIO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryBloco0_Reg0200PRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
    end
    object fdqryBloco0_Reg0200PRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryBloco0_Reg0200PRD_COD_BARRAS: TStringField
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryBloco0_Reg0200PRDT_TIPO_PRODUTO: TStringField
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      Size = 2
    end
    object fdqryBloco0_Reg0200NCM_GENERO: TStringField
      FieldName = 'NCM_GENERO'
      Origin = 'NCM_GENERO'
      Size = 2
    end
    object fdqryBloco0_Reg0200PRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryBloco0_Reg0200PRDT_ICMS_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBloco0_Reg0200NCM_CODIGO: TStringField
      FieldName = 'NCM_CODIGO'
      Origin = 'NCM_CODIGO'
      Size = 8
    end
    object fdqryBloco0_Reg0200PRDT_CEST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      ProviderFlags = []
      ReadOnly = True
      Size = 7
    end
    object fdqryBloco0_Reg0200PRD_UN_COMPRA: TStringField
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Size = 3
    end
  end
  object fdqryTB_SPED_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select *    '
      'from tb_sped_fiscal'
      'where '
      '   ('
      '      (tb_sped_fiscal.spf_empresa = :spf_empresa)'
      '   and '
      '      (tb_sped_fiscal.spf_id = :spf_id)'
      '   )')
    Left = 63
    Top = 163
    ParamData = <
      item
        Name = 'SPF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SPF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_SPED_FISCALSPF_EMPRESA: TIntegerField
      FieldName = 'SPF_EMPRESA'
      Origin = 'SPF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SPED_FISCALSPF_ID: TIntegerField
      FieldName = 'SPF_ID'
      Origin = 'SPF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SPED_FISCALSPF_MES: TIntegerField
      FieldName = 'SPF_MES'
      Origin = 'SPF_MES'
    end
    object fdqryTB_SPED_FISCALSPF_ANO: TIntegerField
      FieldName = 'SPF_ANO'
      Origin = 'SPF_ANO'
    end
    object fdqryTB_SPED_FISCALSPF_DT_GERACAO: TDateField
      FieldName = 'SPF_DT_GERACAO'
      Origin = 'SPF_DT_GERACAO'
    end
    object fdqryTB_SPED_FISCALSPF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'SPF_DT_LANCAMENTO'
      Origin = 'SPF_DT_LANCAMENTO'
    end
    object fdqryTB_SPED_FISCALSPF_DT_INICIO: TDateField
      FieldName = 'SPF_DT_INICIO'
      Origin = 'SPF_DT_INICIO'
    end
    object fdqryTB_SPED_FISCALSPF_DT_FIM: TDateField
      FieldName = 'SPF_DT_FIM'
      Origin = 'SPF_DT_FIM'
    end
    object fdqryTB_SPED_FISCALSPF_CAMINHO_ARQUIVO: TStringField
      FieldName = 'SPF_CAMINHO_ARQUIVO'
      Origin = 'SPF_CAMINHO_ARQUIVO'
      Size = 200
    end
    object fdqryTB_SPED_FISCALSPF_USUARIO: TIntegerField
      FieldName = 'SPF_USUARIO'
      Origin = 'SPF_USUARIO'
    end
    object fdqryTB_SPED_FISCALSPF_DT_INVENTARIO: TDateField
      FieldName = 'SPF_DT_INVENTARIO'
      Origin = 'SPF_DT_INVENTARIO'
    end
    object fdqryTB_SPED_FISCALSPF_MOTIVO_INVENTARIO: TStringField
      FieldName = 'SPF_MOTIVO_INVENTARIO'
      Origin = 'SPF_MOTIVO_INVENTARIO'
      Size = 2
    end
    object fdqryTB_SPED_FISCALSPF_ATUALIZADO: TStringField
      FieldName = 'SPF_ATUALIZADO'
      Origin = 'SPF_ATUALIZADO'
      Size = 1
    end
    object fdqryTB_SPED_FISCALSPF_FINALIDADE: TIntegerField
      FieldName = 'SPF_FINALIDADE'
      Origin = 'SPF_FINALIDADE'
    end
    object fdqryTB_SPED_FISCALSPF_ATIVIDADE: TIntegerField
      FieldName = 'SPF_ATIVIDADE'
      Origin = 'SPF_ATIVIDADE'
    end
    object fdqryTB_SPED_FISCALSPF_POSICAO_CUSTO: TStringField
      FieldName = 'SPF_POSICAO_CUSTO'
      Origin = 'SPF_POSICAO_CUSTO'
      Size = 1
    end
    object fdqryTB_SPED_FISCALSPF_COD_INVENTARIO: TIntegerField
      FieldName = 'SPF_COD_INVENTARIO'
      Origin = 'SPF_COD_INVENTARIO'
    end
    object fdqryTB_SPED_FISCALSPF_GERAR_BLOCO_H: TStringField
      FieldName = 'SPF_GERAR_BLOCO_H'
      Origin = 'SPF_GERAR_BLOCO_H'
      Size = 1
    end
    object fdqryTB_SPED_FISCALSPF_GERAR_BLOCO_K: TStringField
      FieldName = 'SPF_GERAR_BLOCO_K'
      Origin = 'SPF_GERAR_BLOCO_K'
      Size = 1
    end
  end
  object dsTB_SPED_FISCAL: TDataSource
    DataSet = fdqryTB_SPED_FISCAL
    Left = 63
    Top = 211
  end
  object fdqryBlocoC_RegC100: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_fornecedor.for_tipo_pessoa,'
      '    tb_natureza_operacao.nop_tipo,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'Dest_Cnpj_Cpf,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_estado.est_sigla'
      
        '                                                       when '#39'F'#39' ' +
        'then tb_estado_for.est_sigla'
      
        '                                                       end as De' +
        'st_UF,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then coalesce(tb_cliente.cli_regime, '#39#39')'
      
        '                                                         when '#39'F' +
        #39' then coalesce(tb_fornecedor.for_regime, '#39#39')'
      
        '                                                         end as ' +
        'Dest_Regime,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_finalidade, '
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_nota_fiscal.nf_nfe_referenciada,'
      '    (iif ((tb_nota_fiscal.nf_finalidade = 4),'
      '       '#39'NFe ref: '#39' || tb_nota_fiscal.nf_nfe_referenciada,'
      
        '       substring(cast(replace(tb_nota_fiscal.nf_dados_adicionais' +
        ', '#39'|'#39', '#39#39') as blob sub_type text) from 1 for 255)))'
      '    as nf_dados_adicionais,'
      '    tb_natureza_operacao.nop_gera_financeiro,'
      '    tb_forma_pagto.fpg_entrada,'
      '    tb_forma_pagto.fpg_nr_parcelas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_valor_seguro,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      '    tb_nota_fiscal.nf_valor_pis,'
      '    tb_nota_fiscal.nf_valor_cofins'
      'from tb_nota_fiscal'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   left outer join tb_forma_pagto on (tb_nota_fiscal.nf_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_nota_fiscal.nf_forma_pagto' +
        ' = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      
        '      (tb_nota_fiscal.nf_modelo in ('#39'55'#39', '#39'01'#39', '#39'1B'#39', '#39'04'#39', '#39'65'#39 +
        '))'
      '    and'
      '      ( '
      
        '        (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39') and ((tb' +
        '_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39 +
        ') or (tb_nota_fiscal.nf_status = '#39'C'#39')) '
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '        or'
      '        (tb_nota_fiscal_nfe.nfe_forma_emissao = 9)'
      '      )'
      '    and'
      '      (select'
      '            Count(tb_nota_fiscal_item.nfi_nota_fiscal)'
      '        from tb_nota_fiscal_item'
      '        where'
      '           (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '           and'
      
        '           (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal' +
        '.nf_id)'
      ''
      '      ) > 0'
      '   )'
      '   order by tb_nota_fiscal.nf_id')
    Left = 312
    Top = 68
    ParamData = <
      item
        Name = 'NF_EMPRESA'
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
    object fdqryBlocoC_RegC100NOP_TIPO: TStringField
      FieldName = 'NOP_TIPO'
      Origin = 'NOP_TIPO'
      Size = 1
    end
    object fdqryBlocoC_RegC100NOP_EMITIR_RECEBER: TStringField
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryBlocoC_RegC100NOP_DESTINATARIO_REMETENTE: TStringField
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
    object fdqryBlocoC_RegC100NF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryBlocoC_RegC100NF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryBlocoC_RegC100NF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryBlocoC_RegC100NFE_CHAVE_ACESSO: TStringField
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryBlocoC_RegC100NF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryBlocoC_RegC100NF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryBlocoC_RegC100NF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NOP_GERA_FINANCEIRO: TStringField
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryBlocoC_RegC100FPG_ENTRADA: TStringField
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      Size = 1
    end
    object fdqryBlocoC_RegC100FPG_NR_PARCELAS: TIntegerField
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
    end
    object fdqryBlocoC_RegC100NF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryBlocoC_RegC100NF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_PIS: TBCDField
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100NF_VALOR_COFINS: TBCDField
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC100DEST_CNPJ_CPF: TStringField
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      Size = 14
    end
    object fdqryBlocoC_RegC100NF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC100DEST_UF: TStringField
      FieldName = 'DEST_UF'
      Origin = 'DEST_UF'
      Size = 2
    end
    object fdqryBlocoC_RegC100FOR_TIPO_PESSOA: TStringField
      FieldName = 'FOR_TIPO_PESSOA'
      Origin = 'FOR_TIPO_PESSOA'
      Size = 1
    end
    object fdqryBlocoC_RegC100DEST_REGIME: TStringField
      FieldName = 'DEST_REGIME'
      Origin = 'DEST_REGIME'
      Size = 1
    end
    object fdqryBlocoC_RegC100NF_NFE_REFERENCIADA: TStringField
      FieldName = 'NF_NFE_REFERENCIADA'
      Origin = 'NF_NFE_REFERENCIADA'
      Size = 44
    end
    object fdqryBlocoC_RegC100NF_DADOS_ADICIONAIS: TMemoField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
      BlobType = ftMemo
    end
    object fdqryBlocoC_RegC100NF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
  end
  object fdqryBlocoC_RegC170: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.nfi_sequencia,'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_tipo_produto,'
      '    tb_nota_fiscal_item.nfi_descricao,'
      '    tb_nota_fiscal_item.nfi_quantidade,'
      '    tb_nota_fiscal_item.nfi_fator_conversao,'
      '    tb_nota_fiscal_item.nfi_qtde_conversao,'
      '    tb_nota_fiscal_item.nfi_unidade,'
      '    tb_nota_fiscal_item.nfi_valor_total,'
      '    tb_nota_fiscal_item.nfi_valor_desconto,'
      '    tb_nota_fiscal_item.nfi_icms_cst,'
      ''
      
        '    case when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (t' +
        'b_nota_fiscal_item.nfi_icms_cst = 10) and (cast(:pVaiConverter a' +
        's varchar(1)) = '#39'N'#39')) then coalesce(tb_nota_fiscal_item.nfi_icms' +
        '_origem,0) || tb_nota_fiscal_item.nfi_icms_cst'
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (t' +
        'b_nota_fiscal_item.nfi_icms_cst = 10) and (cast(:pVaiConverter a' +
        's varchar(1)) = '#39'S'#39')) then coalesce(tb_nota_fiscal_item.nfi_icms' +
        '_origem,0) || '#39'60'#39
      ''
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (t' +
        'b_nota_fiscal_item.nfi_icms_cst = 60) and (cast(:pVaiConverter a' +
        's varchar(1)) = '#39'N'#39')) then coalesce(tb_nota_fiscal_item.nfi_icms' +
        '_origem,0) || tb_nota_fiscal_item.nfi_icms_cst'
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (t' +
        'b_nota_fiscal_item.nfi_icms_cst = 60) and (cast(:pVaiConverter a' +
        's varchar(1)) = '#39'S'#39')) then coalesce(tb_nota_fiscal_item.nfi_icms' +
        '_origem,0) || '#39'60'#39
      ''
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (t' +
        'b_nota_fiscal_item.nfi_icms_cst = 10) and (cast(:pVaiConverter a' +
        's varchar(1)) = '#39'N'#39')) then coalesce(tb_nota_fiscal_item.nfi_icms' +
        '_origem,0) || tb_nota_fiscal_item.nfi_icms_cst'
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (t' +
        'b_nota_fiscal_item.nfi_icms_cst = 70) and (cast(:pVaiConverter a' +
        's varchar(1)) = '#39'S'#39')) then coalesce(tb_nota_fiscal_item.nfi_icms' +
        '_origem,0) || '#39'60'#39
      ''
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (c' +
        'ast(:pVaiConverter as varchar(1)) = '#39'S'#39')) then coalesce(tb_nota_' +
        'fiscal_item.nfi_icms_origem,0) || tb_nota_fiscal_item.nfi_icms_c' +
        'st'
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (c' +
        'ast(:pVaiConverter as varchar(1)) = '#39'N'#39')) then coalesce(tb_nota_' +
        'fiscal_item.nfi_icms_origem,0) || tb_nota_fiscal_item.nfi_icms_c' +
        'st'
      ''
      '         else tb_nota_fiscal_item.nfi_icms_csosn'
      ''
      '    end as cst,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal_item.nfi_icms_origem,'
      '    tb_nota_fiscal_item.nfi_icms_bc,'
      '    case when ((tb_nota_fiscal_item.nfi_cfop = '#39'5929'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'6929'#39')) then 0'
      '         when ((tb_nota_fiscal_item.nfi_cfop = '#39'1403'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'2403'#39') and'
      '                tb_nota_fiscal_item.nfi_icms_cst = '#39'10'#39'  and'
      '                (:pAtividade = 1) and'
      '                (:pVaiConverter = '#39'S'#39')) then 0'
      '         when ((tb_nota_fiscal_item.nfi_cfop = '#39'1403'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'2403'#39') and'
      '                tb_nota_fiscal_item.nfi_icms_cst = '#39'60'#39'  and'
      '                (:pAtividade = 1) and'
      '                (:pVaiConverter = '#39'S'#39')) then 0'
      '         when ((tb_nota_fiscal_item.nfi_cfop = '#39'1403'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'2403'#39') and'
      '                tb_nota_fiscal_item.nfi_icms_cst = '#39'70'#39'  and'
      '                (:pAtividade = 1) and'
      '                (:pVaiConverter = '#39'S'#39')) then 0'
      '         when ((tb_nota_fiscal_item.nfi_cfop = '#39'5401'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'5405'#39') and'
      '                tb_nota_fiscal_item.nfi_icms_cst = '#39'10'#39'  and'
      '                (:pAtividade = 1) and'
      '                (:pVaiConverter = '#39'S'#39')) then 0'
      '         when ((tb_nota_fiscal_item.nfi_cfop = '#39'5401'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'5405'#39') and'
      '                tb_nota_fiscal_item.nfi_icms_cst = '#39'60'#39'  and'
      '                (:pAtividade = 1) and'
      '                (:pVaiConverter = '#39'S'#39')) then 0'
      '         when ((tb_nota_fiscal_item.nfi_cfop = '#39'5401'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'5405'#39') and'
      '                tb_nota_fiscal_item.nfi_icms_cst = '#39'70'#39'  and'
      '                (:pAtividade = 1) and'
      '                (:pVaiConverter = '#39'S'#39')) then 0'
      '         else coalesce(tb_nota_fiscal_item.nfi_icms_aliq, 0)'
      '    end as nfi_icms_aliq,'
      '    tb_nota_fiscal_item.nfi_icms_valor,'
      '    tb_nota_fiscal_item.nfi_icms_st_bc,'
      '    tb_nota_fiscal_item.nfi_icms_st_aliq,'
      '    tb_nota_fiscal_item.nfi_icms_st_valor,'
      '    tb_nota_fiscal_item.nfi_ipi_cst,'
      '    tb_nota_fiscal_item.nfi_ipi_valor,'
      '    tb_nota_fiscal_item.nfi_ipi_aliq,'
      '    tb_nota_fiscal_item.nfi_valor_sub_total,'
      '    tb_nota_fiscal_item.nfi_pis_cst,'
      '    tb_nota_fiscal_item.nfi_pis_bc,'
      '    tb_nota_fiscal_item.nfi_pis_aliq,'
      '    tb_nota_fiscal_item.nfi_pis_valor,'
      '    tb_nota_fiscal_item.nfi_confins_cst,'
      '    tb_nota_fiscal_item.nfi_confins_bc,'
      '    tb_nota_fiscal_item.nfi_confins_aliq,'
      '    tb_nota_fiscal_item.nfi_confins_valor,'
      '    tb_nota_fiscal_item_veic.nfiv_tipo_operacao,'
      '    tb_nota_fiscal_item_veic.nfiv_chassi'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_i' +
        'tem.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa) and (tb' +
        '_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfi' +
        'v_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_' +
        'fiscal_item_veic.nfiv_sequencia)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )'
      'order by tb_nota_fiscal_item.nfi_sequencia')
    Left = 312
    Top = 163
    ParamData = <
      item
        Name = 'PVAICONVERTER'
        ParamType = ptInput
      end
      item
        Name = 'PATIVIDADE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC170NFI_SEQUENCIA: TIntegerField
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC170NFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryBlocoC_RegC170NFI_DESCRICAO: TStringField
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 100
    end
    object fdqryBlocoC_RegC170NFI_QUANTIDADE: TFMTBCDField
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryBlocoC_RegC170NFI_UNIDADE: TStringField
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 3
    end
    object fdqryBlocoC_RegC170NFI_VALOR_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryBlocoC_RegC170NFI_VALOR_DESCONTO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryBlocoC_RegC170NFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryBlocoC_RegC170NF_NATUREZA_OPERACAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryBlocoC_RegC170NFI_ICMS_BC: TBCDField
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_ICMS_VALOR: TBCDField
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_ICMS_ST_BC: TBCDField
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_ICMS_ST_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR: TBCDField
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_IPI_CST: TStringField
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_IPI_VALOR: TBCDField
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_IPI_ALIQ: TBCDField
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      Precision = 18
    end
    object fdqryBlocoC_RegC170NFI_PIS_CST: TStringField
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_PIS_BC: TBCDField
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_PIS_ALIQ: TBCDField
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_PIS_VALOR: TBCDField
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_CONFINS_CST: TStringField
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_CONFINS_BC: TBCDField
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_CONFINS_ALIQ: TBCDField
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFI_CONFINS_VALOR: TBCDField
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC170NFIV_TIPO_OPERACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_TIPO_OPERACAO'
      Origin = 'NFIV_TIPO_OPERACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryBlocoC_RegC170NFIV_CHASSI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_CHASSI'
      Origin = 'NFIV_CHASSI'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryBlocoC_RegC170NFI_TIPO_PRODUTO: TStringField
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryBlocoC_RegC170NFI_ICMS_ORIGEM: TStringField
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryBlocoC_RegC170CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CST'
      Origin = 'CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryBlocoC_RegC170NFI_FATOR_CONVERSAO: TStringField
      FieldName = 'NFI_FATOR_CONVERSAO'
      Origin = 'NFI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryBlocoC_RegC170NFI_QTDE_CONVERSAO: TBCDField
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryBlocoC_RegC170NFI_ICMS_CST: TStringField
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
  end
  object fdqryBlocoC_RegC190: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select'
      
        '    case when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (t' +
        'b_nota_fiscal_item.nfi_icms_cst = 10) and (cast(:pVaiConverter a' +
        's varchar(1)) = '#39'N'#39')) then coalesce(tb_nota_fiscal_item.nfi_icms' +
        '_origem,0) || tb_nota_fiscal_item.nfi_icms_cst'
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (t' +
        'b_nota_fiscal_item.nfi_icms_cst = 10) and (cast(:pVaiConverter a' +
        's varchar(1)) = '#39'S'#39')) then coalesce(tb_nota_fiscal_item.nfi_icms' +
        '_origem,0) || '#39'60'#39
      ''
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (t' +
        'b_nota_fiscal_item.nfi_icms_cst = 60) and (cast(:pVaiConverter a' +
        's varchar(1)) = '#39'N'#39')) then coalesce(tb_nota_fiscal_item.nfi_icms' +
        '_origem,0) || tb_nota_fiscal_item.nfi_icms_cst'
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (t' +
        'b_nota_fiscal_item.nfi_icms_cst = 60) and (cast(:pVaiConverter a' +
        's varchar(1)) = '#39'S'#39')) then coalesce(tb_nota_fiscal_item.nfi_icms' +
        '_origem,0) || '#39'60'#39
      ''
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (t' +
        'b_nota_fiscal_item.nfi_icms_cst = 10) and (cast(:pVaiConverter a' +
        's varchar(1)) = '#39'N'#39')) then coalesce(tb_nota_fiscal_item.nfi_icms' +
        '_origem,0) || tb_nota_fiscal_item.nfi_icms_cst'
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (t' +
        'b_nota_fiscal_item.nfi_icms_cst = 70) and (cast(:pVaiConverter a' +
        's varchar(1)) = '#39'S'#39')) then coalesce(tb_nota_fiscal_item.nfi_icms' +
        '_origem,0) || '#39'60'#39
      ''
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (c' +
        'ast(:pVaiConverter as varchar(1)) = '#39'S'#39')) then coalesce(tb_nota_' +
        'fiscal_item.nfi_icms_origem,0) || tb_nota_fiscal_item.nfi_icms_c' +
        'st'
      
        '         when (not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') and (c' +
        'ast(:pVaiConverter as varchar(1)) = '#39'N'#39')) then coalesce(tb_nota_' +
        'fiscal_item.nfi_icms_origem,0) || tb_nota_fiscal_item.nfi_icms_c' +
        'st'
      ''
      '         else tb_nota_fiscal_item.nfi_icms_csosn'
      ''
      '    end as cst,'
      ''
      '    tb_nota_fiscal_item.nfi_cfop,'
      ''
      '    case when ((tb_nota_fiscal_item.nfi_cfop = '#39'5929'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'6929'#39')) then 0'
      '         when ((tb_nota_fiscal_item.nfi_cfop = '#39'1403'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'2403'#39') and'
      '                (tb_nota_fiscal_item.nfi_icms_cst = '#39'10'#39') and'
      '                (:pAtividade = 1) and'
      '                (:pVaiConverter = '#39'S'#39')) then 0'
      '         when ((tb_nota_fiscal_item.nfi_cfop = '#39'1403'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'2403'#39') and'
      '                tb_nota_fiscal_item.nfi_icms_cst = '#39'60'#39' and'
      '                (:pAtividade = 1) and'
      '                (:pVaiConverter = '#39'S'#39')) then 0'
      '         when ((tb_nota_fiscal_item.nfi_cfop = '#39'1403'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'2403'#39') and'
      '                tb_nota_fiscal_item.nfi_icms_cst = '#39'70'#39' and'
      '                (:pAtividade = 1) and'
      '                (:pVaiConverter = '#39'S'#39')) then 0'
      '         when ((tb_nota_fiscal_item.nfi_cfop = '#39'5401'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'5405'#39') and'
      '                tb_nota_fiscal_item.nfi_icms_cst = '#39'10'#39' and'
      '                (:pAtividade = 1) and'
      '                (:pVaiConverter = '#39'S'#39')) then 0'
      '         when ((tb_nota_fiscal_item.nfi_cfop = '#39'5401'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'5405'#39') and'
      '                tb_nota_fiscal_item.nfi_icms_cst = '#39'60'#39' and'
      '                (:pAtividade = 1) and'
      '                (:pVaiConverter = '#39'S'#39')) then 0'
      '         when ((tb_nota_fiscal_item.nfi_cfop = '#39'5401'#39' or'
      '                tb_nota_fiscal_item.nfi_cfop = '#39'5405'#39') and'
      '                tb_nota_fiscal_item.nfi_icms_cst = '#39'70'#39' and'
      '                (:pAtividade = 1) and'
      '                (:pVaiConverter = '#39'S'#39')) then 0'
      '         else coalesce(tb_nota_fiscal_item.nfi_icms_aliq, 0)'
      '    end as nfi_icms_aliq,'
      '    sum (tb_nota_fiscal_item.nfi_valor_total) as Vlr_Op,'
      '    sum (tb_nota_fiscal_item.nfi_icms_bc) as Vlr_BC_ICMS,'
      '    sum (tb_nota_fiscal_item.nfi_icms_red_bc) as Vlr_RED_BC,'
      '    sum (tb_nota_fiscal_item.nfi_icms_valor) as Vlr_ICMS,'
      '    sum (tb_nota_fiscal_item.nfi_icms_st_bc) as Vlr_BC_ICMS_ST,'
      '    sum (tb_nota_fiscal_item.nfi_icms_st_valor) as Vlr_ICMS_ST,'
      '    sum (tb_nota_fiscal_item.nfi_ipi_valor) as Vlr_IPI,'
      '    sum (tb_nota_fiscal_item.nfi_fcp_st_valor) as Vlr_FCP_ST'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      'where'
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and'
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   '
      '   group by'
      '   cst,'
      '   tb_nota_fiscal_item.nfi_cfop,'
      '   nfi_icms_aliq')
    Left = 312
    Top = 211
    ParamData = <
      item
        Name = 'PVAICONVERTER'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'PATIVIDADE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC190CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CST'
      Origin = 'CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryBlocoC_RegC190NFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryBlocoC_RegC190NFI_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_OP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_OP'
      Origin = 'VLR_OP'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryBlocoC_RegC190VLR_BC_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_BC_ICMS'
      Origin = 'VLR_BC_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_ICMS'
      Origin = 'VLR_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_BC_ICMS_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_BC_ICMS_ST'
      Origin = 'VLR_BC_ICMS_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_ICMS_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_ICMS_ST'
      Origin = 'VLR_ICMS_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_IPI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_IPI'
      Origin = 'VLR_IPI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_RED_BC: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 19
      FieldName = 'VLR_RED_BC'
      Origin = 'VLR_RED_BC'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC190VLR_FCP_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_FCP_ST'
      Origin = 'VLR_FCP_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_SPED_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_sped_fiscal.spf_empresa,'
      '    tb_sped_fiscal.spf_id,'
      '    tb_sped_fiscal.spf_mes,'
      '    tb_sped_fiscal.spf_ano,'
      '    tb_sped_fiscal.spf_dt_geracao,'
      '    tb_sped_fiscal.spf_dt_lancamento,'
      '    tb_sped_fiscal.spf_dt_inicio,'
      '    tb_sped_fiscal.spf_dt_fim,'
      '    tb_sped_fiscal.spf_caminho_arquivo,'
      '    tb_sped_fiscal.spf_dt_inventario,'
      '    tb_sped_fiscal.spf_usuario,'
      '    tb_usuario.usu_nome'
      'from tb_sped_fiscal'
      
        '   left outer join tb_usuario on (tb_sped_fiscal.spf_usuario = t' +
        'b_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_sped_fiscal.spf_empresa = :spf_empresa)'
      '   )'
      'order by tb_sped_fiscal.spf_dt_lancamento desc')
    Left = 63
    Top = 68
    ParamData = <
      item
        Name = 'SPF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_SPED_FISCALSPF_EMPRESA: TIntegerField
      FieldName = 'SPF_EMPRESA'
      Origin = 'SPF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SPED_FISCALSPF_ID: TIntegerField
      FieldName = 'SPF_ID'
      Origin = 'SPF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SPED_FISCALSPF_MES: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'M'#234's'
      FieldName = 'SPF_MES'
      Origin = 'SPF_MES'
    end
    object fdqryLISTA_SPED_FISCALSPF_ANO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Ano'
      FieldName = 'SPF_ANO'
      Origin = 'SPF_ANO'
    end
    object fdqryLISTA_SPED_FISCALSPF_DT_GERACAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Gera'#231#227'o'
      FieldName = 'SPF_DT_GERACAO'
      Origin = 'SPF_DT_GERACAO'
    end
    object fdqryLISTA_SPED_FISCALSPF_DT_LANCAMENTO: TSQLTimeStampField
      Alignment = taCenter
      DisplayLabel = 'Data Hora lan'#231'amento'
      FieldName = 'SPF_DT_LANCAMENTO'
      Origin = 'SPF_DT_LANCAMENTO'
    end
    object fdqryLISTA_SPED_FISCALSPF_DT_INICIO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Inicio'
      FieldName = 'SPF_DT_INICIO'
      Origin = 'SPF_DT_INICIO'
    end
    object fdqryLISTA_SPED_FISCALSPF_DT_FIM: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Final'
      FieldName = 'SPF_DT_FIM'
      Origin = 'SPF_DT_FIM'
    end
    object fdqryLISTA_SPED_FISCALSPF_CAMINHO_ARQUIVO: TStringField
      FieldName = 'SPF_CAMINHO_ARQUIVO'
      Origin = 'SPF_CAMINHO_ARQUIVO'
      Size = 200
    end
    object fdqryLISTA_SPED_FISCALSPF_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'SPF_USUARIO'
      Origin = 'SPF_USUARIO'
    end
    object fdqryLISTA_SPED_FISCALUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object dtfldLISTA_SPED_FISCALSPF_DT_INVENTARIO: TDateField
      Alignment = taCenter
      FieldName = 'SPF_DT_INVENTARIO'
      Origin = 'SPF_DT_INVENTARIO'
    end
  end
  object dsLISTA_SPED_FISCAL: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SPED_FISCAL
    Left = 63
    Top = 115
  end
  object fdqryBloco0_Reg0400: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    distinct'
      '    tb_natureza_operacao.nop_id,'
      '    tb_natureza_operacao.nop_descricao_nf'
      'from tb_nota_fiscal'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      'where'
      '  ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      '      (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39') '
      '    and'
      '      (tb_nota_fiscal.nf_modelo in ('#39'55'#39', '#39'01'#39', '#39'1B'#39', '#39'04'#39', 65))'
      '      '
      '   )'
      '   order by tb_nota_fiscal.nf_id')
    Left = 195
    Top = 310
    ParamData = <
      item
        Name = 'NF_EMPRESA'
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
    object fdqryBloco0_Reg0400NOP_ID: TIntegerField
      FieldName = 'NOP_ID'
      Origin = 'NOP_ID'
    end
    object fdqryBloco0_Reg0400NOP_DESCRICAO_NF: TStringField
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      Size = 100
    end
  end
  object fdqryBloco0_Reg0450: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select'
      ' t.codigo,'
      ' t.texto,'
      ' t.referenciada,'
      ' t.Dest_Cnpj_Cpf,'
      ' t.Modelo'
      'from('
      'select'
      '(iif(((char_length(tb_nota_fiscal.nf_id)) <= 6),'
      '  tb_nota_fiscal.nf_id,'
      
        '  substring(tb_nota_fiscal.nf_id from char_length(tb_nota_fiscal' +
        '.nf_id) - 5 for char_length(tb_nota_fiscal.nf_id))))'
      'as codigo,'
      ''
      'tb_nota_fiscal.nf_id,'
      
        'case tb_natureza_operacao.nop_destinatario_remetente when '#39'C'#39' th' +
        'en  tb_cliente.cli_cnpj_cpf'
      
        '                                                     when '#39'F'#39' th' +
        'en  tb_fornecedor.for_cnpj_cpf'
      
        '                                                     end as Dest' +
        '_Cnpj_Cpf,'
      '(tb_nota_fiscal.nf_modelo) as modelo,'
      ''
      '(iif ((tb_nota_fiscal.nf_finalidade = 4),'
      '  '#39'NFe ref: '#39' || tb_nota_fiscal.nf_nfe_referenciada,'
      
        '  substring(cast(replace(tb_nota_fiscal.nf_dados_adicionais, '#39'|'#39 +
        ', '#39#39') as blob sub_type text) from 1 for 255)))'
      'as texto,'
      '(tb_nota_fiscal.nf_nfe_referenciada) as referenciada'
      'from tb_nota_fiscal'
      
        '  left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_emp' +
        'resa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_' +
        'natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '  left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa = ' +
        'tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = t' +
        'b_fornecedor.for_id)'
      
        '  left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb_' +
        'cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_cliente' +
        '.cli_id)'
      'where'
      '  tb_nota_fiscal.nf_empresa = :nf_empresa'
      '  and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      
        '      (tb_nota_fiscal.nf_modelo in ('#39'55'#39', '#39'01'#39', '#39'1B'#39', '#39'04'#39', '#39'65'#39 +
        ')) '
      '  and'
      '      ( '
      
        '        (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39') and ((tb' +
        '_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39 +
        ')) '
      '        or '
      '        (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      ''
      ') t'
      'where'
      't.texto <> '#39#39)
    Left = 195
    Top = 361
    ParamData = <
      item
        Name = 'NF_EMPRESA'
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
    object fdqryBloco0_Reg0450CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryBloco0_Reg0450TEXTO: TMemoField
      AutoGenerateValue = arDefault
      FieldName = 'TEXTO'
      Origin = 'TEXTO'
      ProviderFlags = []
      ReadOnly = True
      BlobType = ftMemo
    end
    object fdqryBloco0_Reg0450REFERENCIADA: TStringField
      FieldName = 'REFERENCIADA'
      Origin = 'NF_NFE_REFERENCIADA'
      Size = 44
    end
    object fdqryBloco0_Reg0450DEST_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryBloco0_Reg0450MODELO: TStringField
      FieldName = 'MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
  end
  object fdqryBloco0_Reg0100: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_emp_contador.econ_empresa,'
      '    tb_emp_contador.econ_nome,'
      '    tb_emp_contador.econ_cpf,'
      '    tb_emp_contador.econ_cnpj,'
      '    tb_emp_contador.econ_crc,'
      '    tb_emp_contador.econ_endereco,'
      '    tb_emp_contador.econ_numero,'
      '    tb_emp_contador.econ_complemento,'
      '    tb_emp_contador.econ_bairro,'
      '    tb_emp_contador.econ_cidade,'
      '    tb_emp_contador.econ_cep,'
      '    tb_emp_contador.econ_telefone,'
      '    tb_emp_contador.econ_fax,'
      '    tb_emp_contador.econ_email,'
      
        '    coalesce(tb_cidade.cid_codigo_municipio,0) as cid_codigo_mun' +
        'icipio'
      'from tb_emp_contador'
      
        '   left outer join tb_cidade on (tb_emp_contador.econ_cidade = t' +
        'b_cidade.cid_id)'
      'where '
      '   ('
      '      (tb_emp_contador.econ_empresa = :econ_empresa)'
      '   )')
    Left = 195
    Top = 68
    ParamData = <
      item
        Name = 'ECON_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryBloco0_Reg0100ECON_EMPRESA: TIntegerField
      FieldName = 'ECON_EMPRESA'
      Origin = 'ECON_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBloco0_Reg0100ECON_NOME: TStringField
      FieldName = 'ECON_NOME'
      Origin = 'ECON_NOME'
      Size = 100
    end
    object fdqryBloco0_Reg0100ECON_CPF: TStringField
      FieldName = 'ECON_CPF'
      Origin = 'ECON_CPF'
      Size = 11
    end
    object fdqryBloco0_Reg0100ECON_CNPJ: TStringField
      FieldName = 'ECON_CNPJ'
      Origin = 'ECON_CNPJ'
      Size = 14
    end
    object fdqryBloco0_Reg0100ECON_CRC: TStringField
      FieldName = 'ECON_CRC'
      Origin = 'ECON_CRC'
      Size = 15
    end
    object fdqryBloco0_Reg0100ECON_ENDERECO: TStringField
      FieldName = 'ECON_ENDERECO'
      Origin = 'ECON_ENDERECO'
      Size = 100
    end
    object fdqryBloco0_Reg0100ECON_NUMERO: TStringField
      FieldName = 'ECON_NUMERO'
      Origin = 'ECON_NUMERO'
      Size = 10
    end
    object fdqryBloco0_Reg0100ECON_COMPLEMENTO: TStringField
      FieldName = 'ECON_COMPLEMENTO'
      Origin = 'ECON_COMPLEMENTO'
    end
    object fdqryBloco0_Reg0100ECON_BAIRRO: TStringField
      FieldName = 'ECON_BAIRRO'
      Origin = 'ECON_BAIRRO'
      Size = 50
    end
    object fdqryBloco0_Reg0100ECON_CIDADE: TIntegerField
      FieldName = 'ECON_CIDADE'
      Origin = 'ECON_CIDADE'
    end
    object fdqryBloco0_Reg0100ECON_CEP: TStringField
      FieldName = 'ECON_CEP'
      Origin = 'ECON_CEP'
      Size = 10
    end
    object fdqryBloco0_Reg0100ECON_TELEFONE: TStringField
      FieldName = 'ECON_TELEFONE'
      Origin = 'ECON_TELEFONE'
    end
    object fdqryBloco0_Reg0100ECON_FAX: TStringField
      FieldName = 'ECON_FAX'
      Origin = 'ECON_FAX'
    end
    object fdqryBloco0_Reg0100ECON_EMAIL: TStringField
      FieldName = 'ECON_EMAIL'
      Origin = 'ECON_EMAIL'
      Size = 50
    end
    object fdqryBloco0_Reg0100CID_CODIGO_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
  end
  object fdqryBlocoD_RegD100: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_fornecedor.for_tipo_pessoa,'
      '    tb_natureza_operacao.nop_tipo,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'Dest_Cnpj_Cpf,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_estado.est_sigla'
      
        '                                                       when '#39'F'#39' ' +
        'then tb_estado_for.est_sigla'
      
        '                                                       end as De' +
        'st_UF,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cidade.cid_codigo_municipio'
      
        '                                                       when '#39'F'#39' ' +
        'then tb_cidade_for.cid_codigo_municipio'
      
        '                                                       end as co' +
        'd_municipio_Origem,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_natureza_operacao.nop_gera_financeiro,'
      '    tb_forma_pagto.fpg_entrada,'
      '    tb_forma_pagto.fpg_nr_parcelas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_valor_seguro,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      '    tb_nota_fiscal.nf_valor_pis,'
      '    tb_nota_fiscal.nf_valor_cofins'
      'from tb_nota_fiscal'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   left outer join tb_forma_pagto on (tb_nota_fiscal.nf_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_nota_fiscal.nf_forma_pagto' +
        ' = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      
        '      (tb_nota_fiscal.nf_modelo in ('#39'57'#39', '#39'07'#39', '#39'08'#39', '#39'8B'#39', '#39'09'#39 +
        ', '#39'10'#39', '#39'11'#39', '#39'26'#39', '#39'27'#39'))'
      '    and'
      '      ( '
      
        '        (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39') and ((tb' +
        '_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39 +
        ') or (tb_nota_fiscal.nf_status = '#39'C'#39')) '
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '    and'
      '      (select'
      '            Count(tb_nota_fiscal_item.nfi_nota_fiscal)'
      '        from tb_nota_fiscal_item'
      '        where'
      '           (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '           and'
      
        '           (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal' +
        '.nf_id)'
      '      ) > 0'
      '   )'
      '   order by tb_nota_fiscal.nf_id')
    Left = 868
    Top = 68
    ParamData = <
      item
        Name = 'NF_EMPRESA'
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
    object fdqryBlocoD_RegD100FOR_TIPO_PESSOA: TStringField
      FieldName = 'FOR_TIPO_PESSOA'
      Origin = 'FOR_TIPO_PESSOA'
      Size = 1
    end
    object fdqryBlocoD_RegD100NOP_TIPO: TStringField
      FieldName = 'NOP_TIPO'
      Origin = 'NOP_TIPO'
      Size = 1
    end
    object fdqryBlocoD_RegD100NOP_EMITIR_RECEBER: TStringField
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryBlocoD_RegD100NOP_DESTINATARIO_REMETENTE: TStringField
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
    object fdqryBlocoD_RegD100DEST_CNPJ_CPF: TStringField
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      Size = 14
    end
    object fdqryBlocoD_RegD100DEST_UF: TStringField
      FieldName = 'DEST_UF'
      Origin = 'DEST_UF'
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryBlocoD_RegD100NF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryBlocoD_RegD100NF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoD_RegD100NF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryBlocoD_RegD100NFE_CHAVE_ACESSO: TStringField
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryBlocoD_RegD100NF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryBlocoD_RegD100NF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryBlocoD_RegD100NF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100NOP_GERA_FINANCEIRO: TStringField
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryBlocoD_RegD100FPG_ENTRADA: TStringField
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      Size = 1
    end
    object fdqryBlocoD_RegD100FPG_NR_PARCELAS: TIntegerField
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
    end
    object fdqryBlocoD_RegD100NF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryBlocoD_RegD100NF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_VALOR_PIS: TBCDField
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100NF_VALOR_COFINS: TBCDField
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD100COD_MUNICIPIO_ORIGEM: TStringField
      FieldName = 'COD_MUNICIPIO_ORIGEM'
      Origin = 'COD_MUNICIPIO_ORIGEM'
      Size = 10
    end
  end
  object fdmtbBlocoE_RegE210: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 1042
    Top = 260
    object fdmtbBlocoE_RegE210UF: TStringField
      FieldName = 'UF'
      Size = 2
    end
    object fdmtbBlocoE_RegE210VL_SLD_CRED_ANT_ST: TCurrencyField
      FieldName = 'VL_SLD_CRED_ANT_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbBlocoE_RegE210VL_DEVOL_ST: TCurrencyField
      FieldName = 'VL_DEVOL_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbBlocoE_RegE210VL_RESSARC_ST: TCurrencyField
      FieldName = 'VL_RESSARC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbBlocoE_RegE210VL_OUT_CRED_ST: TCurrencyField
      FieldName = 'VL_OUT_CRED_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbBlocoE_RegE210VL_AJ_CREDITOS_ST: TCurrencyField
      FieldName = 'VL_AJ_CREDITOS_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbBlocoE_RegE210VL_RETENÇAO_ST: TCurrencyField
      FieldName = 'VL_RETEN'#199'AO_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbBlocoE_RegE210VL_OUT_DEB_ST: TCurrencyField
      FieldName = 'VL_OUT_DEB_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbBlocoE_RegE210VL_AJ_DEBITOS_ST: TCurrencyField
      FieldName = 'VL_AJ_DEBITOS_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbBlocoE_RegE210VL_SLD_DEV_ANT_ST: TCurrencyField
      FieldName = 'VL_SLD_DEV_ANT_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbBlocoE_RegE210VL_DEDUCOES_ST: TCurrencyField
      FieldName = 'VL_DEDUCOES_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbBlocoE_RegE210VL_ICMS_RECOL_ST: TCurrencyField
      FieldName = 'VL_ICMS_RECOL_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbBlocoE_RegE210VL_SLD_CRED_ST_TRAN: TCurrencyField
      FieldName = 'VL_SLD_CRED_ST_TRAN'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbBlocoE_RegE210DEB_ESP_ST: TCurrencyField
      FieldName = 'DEB_ESP_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object fdqryBlocoH_RegH005: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_inventario.inv_valor'
      'from tb_inventario'
      'where'
      '  ('
      '    (tb_inventario.inv_empresa = :inv_empresa)'
      '  and '
      '    (tb_inventario.inv_id = :inv_id)'
      '  )')
    Left = 718
    Top = 211
    ParamData = <
      item
        Name = 'INV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'INV_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoH_RegH005INV_VALOR: TBCDField
      FieldName = 'INV_VALOR'
      Origin = 'INV_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoH_RegH010: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_inventario_item.invi_produto,'
      '    (tb_produto.prd_un_venda) as invi_unidade,'
      '    tb_inventario_item.invi_unitario,'
      '    tb_inventario_item.invi_qtde_calculado,'
      '    tb_inventario_item.invi_valor_calculado,'
      
        '    (tb_produto_tributo.prdt_icms_origem || tb_produto_tributo.p' +
        'rdt_icms_cst) as prdt_icms_cst,'
      '    tb_produto_tributo.prdt_icms_aliq'
      'from tb_inventario_item'
      
        '   left outer join tb_inventario on (tb_inventario_item.invi_emp' +
        'resa = tb_inventario.inv_empresa) and (tb_inventario_item.invi_i' +
        'nventario = tb_inventario.inv_id)'
      
        '   left outer join tb_produto on (tb_inventario_item.invi_empres' +
        'a = tb_produto.prd_empresa) and (tb_inventario_item.invi_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)   '
      'where'
      '   ('
      '      (tb_inventario_item.invi_empresa = :invi_empresa)'
      '   and '
      '      (tb_inventario_item.invi_inventario = :invi_inventario)'
      '   and'
      '      (tb_inventario_item.invi_qtde_calculado > 0)'
      '   )'
      'order by tb_produto.prd_id')
    Left = 718
    Top = 260
    ParamData = <
      item
        Name = 'INVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INVI_INVENTARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoH_RegH010INVI_PRODUTO: TIntegerField
      FieldName = 'INVI_PRODUTO'
      Origin = 'INVI_PRODUTO'
    end
    object fdqryBlocoH_RegH010INVI_UNIDADE: TStringField
      FieldName = 'INVI_UNIDADE'
      Origin = 'INVI_UNIDADE'
      Size = 3
    end
    object fdqryBlocoH_RegH010INVI_UNITARIO: TBCDField
      FieldName = 'INVI_UNITARIO'
      Origin = 'INVI_UNITARIO'
      Precision = 18
    end
    object fdqryBlocoH_RegH010INVI_QTDE_CALCULADO: TBCDField
      FieldName = 'INVI_QTDE_CALCULADO'
      Origin = 'INVI_QTDE_CALCULADO'
      Precision = 18
    end
    object fdqryBlocoH_RegH010INVI_VALOR_CALCULADO: TBCDField
      FieldName = 'INVI_VALOR_CALCULADO'
      Origin = 'INVI_VALOR_CALCULADO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoH_RegH010PRDT_ICMS_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryBlocoH_RegH010PRDT_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoC_RegC400: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_ecf_reducao_z.rdz_ecf,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_modelo,'
      '    tb_ecf.ecf_numero_cx'
      'from tb_ecf_reducao_z'
      
        '   left outer join tb_ecf on (tb_ecf_reducao_z.rdz_empresa = tb_' +
        'ecf.ecf_empresa) and (tb_ecf_reducao_z.rdz_ecf = tb_ecf.ecf_id)'
      'where'
      '   ('
      '      (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)'
      '   and'
      
        '      (tb_ecf_reducao_z.rdz_data_movimento between :data_inicial' +
        ' and :data_final)'
      '   and '
      '      (tb_ecf.ecf_status <> '#39'I'#39')'
      '   )'
      'group by tb_ecf_reducao_z.rdz_ecf,'
      '         tb_ecf.ecf_numero_serie,'
      '         tb_ecf.ecf_modelo,'
      '         tb_ecf.ecf_numero_cx '
      'order by tb_ecf_reducao_z.rdz_ecf')
    Left = 582
    Top = 68
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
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
    object fdqryBlocoC_RegC400RDZ_ECF: TIntegerField
      FieldName = 'RDZ_ECF'
      Origin = 'RDZ_ECF'
    end
    object fdqryBlocoC_RegC400ECF_NUMERO_SERIE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryBlocoC_RegC400ECF_MODELO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryBlocoC_RegC400ECF_NUMERO_CX: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
  end
  object fdqryBlocoC_RegC405: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_ecf_reducao_z.rdz_id,'
      '    tb_ecf_reducao_z.rdz_empresa,'
      '    tb_ecf_reducao_z.rdz_data_movimento,'
      '    tb_ecf_reducao_z.rdz_coo,'
      '    tb_ecf_reducao_z.rdz_crz,'
      '    coalesce(tb_ecf_reducao_z.rdz_cro, 0) as rdz_cro,'
      '    tb_ecf_reducao_z.rdz_grande_total,'
      '    tb_ecf_reducao_z.rdz_venda_bruta,'
      '    tb_ecf_reducao_z.rdz_icms_cancelamento,'
      '    tb_ecf_reducao_z.rdz_icms_desconto,'
      '    tb_ecf_reducao_z.rdz_icms_acrescimo,'
      '    tb_ecf_reducao_z.rdz_ecf'
      'from tb_ecf_reducao_z'
      'where '
      '   ('
      '      (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)'
      '   and '
      '      (tb_ecf_reducao_z.rdz_ecf = :rdz_ecf)'
      '   and '
      
        '      (tb_ecf_reducao_z.rdz_data_movimento between :data_inicial' +
        ' and :data_final)'
      '   )'
      'order by tb_ecf_reducao_z.rdz_ecf')
    Left = 582
    Top = 115
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RDZ_ECF'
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
    object fdqryBlocoC_RegC405RDZ_ID: TIntegerField
      FieldName = 'RDZ_ID'
      Origin = 'RDZ_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC405RDZ_EMPRESA: TIntegerField
      FieldName = 'RDZ_EMPRESA'
      Origin = 'RDZ_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO: TDateField
      FieldName = 'RDZ_DATA_MOVIMENTO'
      Origin = 'RDZ_DATA_MOVIMENTO'
      Required = True
    end
    object fdqryBlocoC_RegC405RDZ_COO: TStringField
      FieldName = 'RDZ_COO'
      Origin = 'RDZ_COO'
      Size = 6
    end
    object fdqryBlocoC_RegC405RDZ_CRZ: TStringField
      FieldName = 'RDZ_CRZ'
      Origin = 'RDZ_CRZ'
      Size = 6
    end
    object fdqryBlocoC_RegC405RDZ_CRO: TStringField
      FieldName = 'RDZ_CRO'
      Origin = 'RDZ_CRO'
      Size = 6
    end
    object fdqryBlocoC_RegC405RDZ_GRANDE_TOTAL: TBCDField
      FieldName = 'RDZ_GRANDE_TOTAL'
      Origin = 'RDZ_GRANDE_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC405RDZ_VENDA_BRUTA: TBCDField
      FieldName = 'RDZ_VENDA_BRUTA'
      Origin = 'RDZ_VENDA_BRUTA'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC405RDZ_ICMS_CANCELAMENTO: TBCDField
      FieldName = 'RDZ_ICMS_CANCELAMENTO'
      Origin = 'RDZ_ICMS_CANCELAMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC405RDZ_ICMS_DESCONTO: TBCDField
      FieldName = 'RDZ_ICMS_DESCONTO'
      Origin = 'RDZ_ICMS_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC405RDZ_ICMS_ACRESCIMO: TBCDField
      FieldName = 'RDZ_ICMS_ACRESCIMO'
      Origin = 'RDZ_ICMS_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC405RDZ_ECF: TIntegerField
      FieldName = 'RDZ_ECF'
      Origin = 'RDZ_ECF'
      Required = True
    end
  end
  object fdqryBlocoC_RegC410: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    Left = 582
    Top = 163
  end
  object fdqryBlocoC_RegC420: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_ecf_reducao_z_item.rdzi_empresa,'
      '    tb_ecf_reducao_z_item.rdzi_red,'
      '    tb_ecf_reducao_z_item.rdzi_id,'
      '    tb_ecf_reducao_z_item.rdzi_indice,'
      '    tb_ecf_reducao_z_item.rdzi_tipo,'
      '    tb_ecf_reducao_z_item.rdzi_descricao,'
      '    tb_ecf_reducao_z_item.rdzi_aliquota,'
      '    tb_ecf_reducao_z_item.rdzi_total'
      'from tb_ecf_reducao_z_item'
      
        '    left outer join tb_ecf_reducao_z on (tb_ecf_reducao_z_item.r' +
        'dzi_empresa = tb_ecf_reducao_z.rdz_empresa) and (tb_ecf_reducao_' +
        'z_item.rdzi_red = tb_ecf_reducao_z.rdz_id)'
      'where '
      '   ('
      '      (tb_ecf_reducao_z_item.rdzi_empresa = :rdzi_empresa)'
      '   and '
      '      (tb_ecf_reducao_z.rdz_ecf = :rdzi_ecf)'
      '   and '
      '      (tb_ecf_reducao_z_item.rdzi_red = :rdzi_red)'
      '   and'
      '      (tb_ecf_reducao_z_item.rdzi_descricao = '#39'ALIQUOTA'#39')'
      '   )'
      'order by tb_ecf_reducao_z_item.rdzi_indice'
      '')
    Left = 582
    Top = 211
    ParamData = <
      item
        Name = 'RDZI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RDZI_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'RDZI_RED'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC420RDZI_EMPRESA: TIntegerField
      FieldName = 'RDZI_EMPRESA'
      Origin = 'RDZI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC420RDZI_RED: TIntegerField
      FieldName = 'RDZI_RED'
      Origin = 'RDZI_RED'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC420RDZI_ID: TIntegerField
      FieldName = 'RDZI_ID'
      Origin = 'RDZI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC420RDZI_INDICE: TStringField
      FieldName = 'RDZI_INDICE'
      Origin = 'RDZI_INDICE'
      Size = 40
    end
    object fdqryBlocoC_RegC420RDZI_TIPO: TStringField
      FieldName = 'RDZI_TIPO'
      Origin = 'RDZI_TIPO'
      Size = 40
    end
    object fdqryBlocoC_RegC420RDZI_DESCRICAO: TStringField
      FieldName = 'RDZI_DESCRICAO'
      Origin = 'RDZI_DESCRICAO'
      Size = 40
    end
    object fdqryBlocoC_RegC420RDZI_ALIQUOTA: TBCDField
      FieldName = 'RDZI_ALIQUOTA'
      Origin = 'RDZI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC420RDZI_TOTAL: TBCDField
      FieldName = 'RDZI_TOTAL'
      Origin = 'RDZI_TOTAL'
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoC_RegC425: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_cupom_fiscal_item.cfii_unidade,'
      '    sum(tb_cupom_fiscal_item.cfii_quantidade) as qtd_total,'
      
        '    sum((tb_cupom_fiscal_item.cfii_valor_total - coalesce(tb_cup' +
        'om_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb_cupom_fi' +
        'scal_item.cfii_acrescimo_rateado, 0)) as total_item,'
      
        '    Sum(Round(((((tb_cupom_fiscal_item.cfii_valor_total - coales' +
        'ce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb' +
        '_cupom_fiscal_item.cfii_acrescimo_rateado, 0)) * coalesce(tb_pro' +
        'duto_tributo.prdt_pis_aliq_sai, 1.65))) /100, 2)) as total_pis,'
      
        '    Sum(Round(((((tb_cupom_fiscal_item.cfii_valor_total - coales' +
        'ce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb' +
        '_cupom_fiscal_item.cfii_acrescimo_rateado, 0)) * coalesce(tb_pro' +
        'duto_tributo.prdt_confins_aliq_sai, 7.6))) /100, 2)) as total_co' +
        'fins,'
      '    tb_produto_tributo.prdt_pis_aliq_sai,'
      '    tb_produto_tributo.prdt_confins_aliq_sai'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii' +
        '_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_ite' +
        'm.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      
        '   left outer join tb_produto_tributo on (tb_cupom_fiscal_item.c' +
        'fii_empresa = tb_produto_tributo.prdt_empresa) and (tb_cupom_fis' +
        'cal_item.cfii_produto = tb_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '     (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)'
      '   and'
      '     (tb_cupom_fiscal.cfi_ecf = :cfi_ecf)'
      '   and '
      '     (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   and'
      '     (tb_cupom_fiscal.cfi_dt_emissao = :cfi_dt_emissao)'
      '   and'
      '     (tb_cupom_fiscal_item.cfii_situacao <> '#39'C'#39')'
      '   and'
      '     (tb_cupom_fiscal_item.cfii_situacao <> '#39'N'#39')'
      '   and'
      
        '     ((tb_cupom_fiscal_item.cfii_Tributacao = :cfii_Aliquota_Int' +
        'eiro)'
      '   or'
      
        '     (tb_cupom_fiscal_item.cfii_Tributacao = :cfii_Aliquota_Frac' +
        'ao))'
      '   )'
      ' group by tb_cupom_fiscal_item.cfii_produto, '
      '          tb_cupom_fiscal_item.cfii_unidade, '
      '          tb_produto_tributo.prdt_pis_aliq_sai,'
      '          tb_produto_tributo.prdt_confins_aliq_sai'
      ''
      '')
    Left = 582
    Top = 260
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFI_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFI_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'CFII_ALIQUOTA_INTEIRO'
        DataType = ftString
        ParamType = ptInput
        Size = 5
      end
      item
        Name = 'CFII_ALIQUOTA_FRACAO'
        DataType = ftString
        ParamType = ptInput
        Size = 5
      end>
    object fdqryBlocoC_RegC425CFII_PRODUTO: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryBlocoC_RegC425CFII_UNIDADE: TStringField
      FieldName = 'CFII_UNIDADE'
      Origin = 'CFII_UNIDADE'
      Size = 3
    end
    object fdqryBlocoC_RegC425TOTAL_ITEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_ITEM'
      Origin = 'TOTAL_ITEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC425TOTAL_PIS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_PIS'
      Origin = 'TOTAL_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryBlocoC_RegC425TOTAL_COFINS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_COFINS'
      Origin = 'TOTAL_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryBlocoC_RegC425PRDT_PIS_ALIQ_SAI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC425PRDT_CONFINS_ALIQ_SAI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC425QTD_TOTAL: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QTD_TOTAL'
      Origin = 'QTD_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
  end
  object fdqryBlocoC_RegC460: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal.cfi_empresa,'
      '    tb_cliente.cli_empresa,'
      '    tb_cupom_fiscal.cfi_coo,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_cupom_fiscal.cfi_valor_total,'
      '    tb_cupom_fiscal.cfi_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cupom_fiscal.cfi_situacao'
      'from tb_cupom_fiscal'
      
        '   left outer join tb_cliente on (tb_cupom_fiscal.cfi_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_cupom_fiscal.cfi_cliente = tb_cl' +
        'iente.cli_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)'
      '   and '
      '      (tb_cupom_fiscal.cfi_dt_emissao = :dt_emissao)'
      '   )')
    Left = 582
    Top = 310
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object fdqryBlocoC_RegC460CFI_EMPRESA: TIntegerField
      FieldName = 'CFI_EMPRESA'
      Origin = 'CFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC460CLI_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryBlocoC_RegC460CFI_COO: TStringField
      FieldName = 'CFI_COO'
      Origin = 'CFI_COO'
      Size = 6
    end
    object fdqryBlocoC_RegC460CFI_DT_EMISSAO: TDateField
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryBlocoC_RegC460CFI_VALOR_TOTAL: TBCDField
      FieldName = 'CFI_VALOR_TOTAL'
      Origin = 'CFI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC460CFI_CLIENTE: TIntegerField
      FieldName = 'CFI_CLIENTE'
      Origin = 'CFI_CLIENTE'
    end
    object fdqryBlocoC_RegC460CLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryBlocoC_RegC460CLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryBlocoC_RegC460CFI_SITUACAO: TStringField
      FieldName = 'CFI_SITUACAO'
      Origin = 'CFI_SITUACAO'
      Size = 1
    end
  end
  object fdqryBlocoC_RegC470: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_item.cfii_quantidade,'
      '    tb_cupom_fiscal_item.cfii_unidade,'
      '    tb_cupom_fiscal_item.cfii_valor_total,'
      '    tb_cupom_fiscal_item.cfii_aliquota,'
      '    tb_cupom_fiscal_item.cfii_tributacao,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_cupom_fiscal_item.cfii_sequencial'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii' +
        '_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_ite' +
        'm.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)'
      '   and '
      '      (tb_cupom_fiscal.cfi_dt_emissao = :dt_emissao)'
      '   )')
    Left = 582
    Top = 361
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC470CFII_QUANTIDADE: TFMTBCDField
      FieldName = 'CFII_QUANTIDADE'
      Origin = 'CFII_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryBlocoC_RegC470CFII_UNIDADE: TStringField
      FieldName = 'CFII_UNIDADE'
      Origin = 'CFII_UNIDADE'
      Size = 3
    end
    object fdqryBlocoC_RegC470CFII_VALOR_TOTAL: TBCDField
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC470CFII_ALIQUOTA: TBCDField
      FieldName = 'CFII_ALIQUOTA'
      Origin = 'CFII_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC470CFII_TRIBUTACAO: TStringField
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryBlocoC_RegC470CFI_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryBlocoC_RegC470CFII_SEQUENCIAL: TIntegerField
      FieldName = 'CFII_SEQUENCIAL'
      Origin = 'CFII_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object fdqryBlocoC_RegC490: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select'
      '    tb_cupom_fiscal_item.cfii_tributacao,'
      '    tb_cupom_fiscal_item.cfii_aliquota,'
      
        '    Sum((tb_cupom_fiscal_item.cfii_valor_total - coalesce(tb_cup' +
        'om_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb_cupom_fi' +
        'scal_item.cfii_acrescimo_rateado, 0)) as cfii_valor_total,'
      '    Sum(tb_cupom_fiscal_item.cfii_icms_valor) as cfii_icms_valor'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii' +
        '_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_ite' +
        'm.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfi_empresa)'
      '   and'
      '      (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   and '
      '      (tb_cupom_fiscal.cfi_ecf = :cfi_ecf)'
      '   and '
      '      (tb_cupom_fiscal.cfi_dt_emissao = :data_emissao)'
      '   and'
      '      (tb_cupom_fiscal_item.cfii_situacao = '#39'A'#39')'
      '   and'
      '      (tb_cupom_fiscal_item.cfii_situacao = '#39'N'#39')'
      '   and'
      
        '      ((tb_cupom_fiscal_item.cfii_Tributacao = :cfii_Aliquota_In' +
        'teiro)'
      '   or'
      
        '      (tb_cupom_fiscal_item.cfii_Tributacao = :cfii_Aliquota_Fra' +
        'cao))'
      '   )'
      'Group by cfii_tributacao, tb_cupom_fiscal_item.cfii_aliquota')
    Left = 582
    Top = 409
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFI_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'CFII_ALIQUOTA_INTEIRO'
        DataType = ftString
        ParamType = ptInput
        Size = 5
      end
      item
        Name = 'CFII_ALIQUOTA_FRACAO'
        DataType = ftString
        ParamType = ptInput
        Size = 5
      end>
    object fdqryBlocoC_RegC490CFII_TRIBUTACAO: TStringField
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryBlocoC_RegC490CFII_ALIQUOTA: TBCDField
      FieldName = 'CFII_ALIQUOTA'
      Origin = 'CFII_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC490CFII_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC490CFII_ICMS_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFII_ICMS_VALOR'
      Origin = 'CFII_ICMS_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqrySPED_FISCAL_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select *'
      'from tb_sped_fiscal_config'
      'where '
      '   ('
      '      (tb_sped_fiscal_config.spfc_empresa = :spfc_empresa)'
      '   )'
      'order by tb_sped_fiscal_config.spfc_id desc')
    Left = 63
    Top = 260
    ParamData = <
      item
        Name = 'SPFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqrySPED_FISCAL_CONFIGSPFC_EMPRESA: TIntegerField
      FieldName = 'SPFC_EMPRESA'
      Origin = 'SPFC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_ID: TIntegerField
      FieldName = 'SPFC_ID'
      Origin = 'SPFC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_PERFIL: TStringField
      FieldName = 'SPFC_PERFIL'
      Origin = 'SPFC_PERFIL'
      Size = 1
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_GER_REG_NF: TStringField
      FieldName = 'SPFC_GER_REG_NF'
      Origin = 'SPFC_GER_REG_NF'
      Size = 1
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_GER_REG_CUPONS: TStringField
      FieldName = 'SPFC_GER_REG_CUPONS'
      Origin = 'SPFC_GER_REG_CUPONS'
      Size = 1
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_CFOP_ST: TStringField
      FieldName = 'SPFC_CFOP_ST'
      Origin = 'SPFC_CFOP_ST'
      Size = 4
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_CODIGO_AJUSTE_E111: TStringField
      FieldName = 'SPFC_CODIGO_AJUSTE_E111'
      Origin = 'SPFC_CODIGO_AJUSTE_E111'
      Size = 10
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_CODIGO_ICMS_E116: TStringField
      FieldName = 'SPFC_CODIGO_ICMS_E116'
      Origin = 'SPFC_CODIGO_ICMS_E116'
      Size = 10
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_CODIGO_RECEITA_E116: TStringField
      FieldName = 'SPFC_CODIGO_RECEITA_E116'
      Origin = 'SPFC_CODIGO_RECEITA_E116'
      Size = 10
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_INDICADOR_APURACAO_1900: TIntegerField
      FieldName = 'SPFC_INDICADOR_APURACAO_1900'
      Origin = 'SPFC_INDICADOR_APURACAO_1900'
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_DESCRICAO_APURACAO_1900: TStringField
      FieldName = 'SPFC_DESCRICAO_APURACAO_1900'
      Origin = 'SPFC_DESCRICAO_APURACAO_1900'
      Size = 100
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_VENCIMENTO_APURACAO: TIntegerField
      FieldName = 'SPFC_VENCIMENTO_APURACAO'
      Origin = 'SPFC_VENCIMENTO_APURACAO'
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO: TBCDField
      FieldName = 'SPFC_ALIQUOTA_APURACAO'
      Origin = 'SPFC_ALIQUOTA_APURACAO'
      Precision = 18
      Size = 2
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_CODIGO_AJUSTE_1921: TStringField
      FieldName = 'SPFC_CODIGO_AJUSTE_1921'
      Origin = 'SPFC_CODIGO_AJUSTE_1921'
      Size = 10
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_CODIGO_ICMS_1926: TStringField
      FieldName = 'SPFC_CODIGO_ICMS_1926'
      Origin = 'SPFC_CODIGO_ICMS_1926'
      Size = 10
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_CODIGO_RECEITA_1926: TIntegerField
      FieldName = 'SPFC_CODIGO_RECEITA_1926'
      Origin = 'SPFC_CODIGO_RECEITA_1926'
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_CONVERTER_CST: TStringField
      FieldName = 'SPFC_CONVERTER_CST'
      Origin = 'SPFC_CONVERTER_CST'
      Size = 1
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_REGISTRO_1601: TStringField
      FieldName = 'SPFC_REGISTRO_1601'
      Origin = 'SPFC_REGISTRO_1601'
      Size = 1
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO: TStringField
      FieldName = 'SPFC_INFORMAR_DEVOLUCAO'
      Origin = 'SPFC_INFORMAR_DEVOLUCAO'
      Size = 1
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_NATUREZA_OPERACAO: TStringField
      FieldName = 'SPFC_NATUREZA_OPERACAO'
      Origin = 'SPFC_NATUREZA_OPERACAO'
      Size = 1
    end
    object fdqrySPED_FISCAL_CONFIGSPFC_COOPERATIVA: TStringField
      FieldName = 'SPFC_COOPERATIVA'
      Origin = 'SPFC_COOPERATIVA'
      Size = 1
    end
  end
  object dsSPED_FISCAL_CONFIG: TDataSource
    AutoEdit = False
    DataSet = fdqrySPED_FISCAL_CONFIG
    Left = 63
    Top = 310
  end
  object fdqryErro_Roubando_Registros: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal.cfi_id,'
      '    tb_cupom_fiscal.cfi_nrcupom,'
      '    tb_cupom_fiscal.cfi_ecf,'
      '    tb_cupom_fiscal.cfi_valor_total,'
      
        '    sum(tb_cupom_fiscal_item.cfii_valor_total - coalesce(tb_cupo' +
        'm_fiscal_item.cfii_desconto_rateado, 0)) as total_item,'
      
        '    (tb_cupom_fiscal.cfi_valor_total - sum(tb_cupom_fiscal_item.' +
        'cfii_valor_total - coalesce(tb_cupom_fiscal_item.cfii_desconto_r' +
        'ateado, 0)))'
      'from tb_cupom_fiscal'
      
        '   inner join tb_cupom_fiscal_item on (tb_cupom_fiscal.cfi_empre' +
        'sa = tb_cupom_fiscal_item.cfii_empresa) and (tb_cupom_fiscal.cfi' +
        '_id = tb_cupom_fiscal_item.cfii_cupom_fiscal)'
      'where'
      '   ('
      '      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)'
      '    and'
      
        '      (tb_cupom_fiscal.cfi_dt_emissao between :DATA_INICIAL AND ' +
        ':DATA_FINAL)'
      '    and'
      '      (tb_cupom_fiscal_item.cfii_situacao <> '#39'C'#39')'
      '    and'
      '      (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   )'
      
        'group by tb_cupom_fiscal.cfi_id, tb_cupom_fiscal.cfi_nrcupom, tb' +
        '_cupom_fiscal.cfi_ecf, tb_cupom_fiscal.cfi_valor_total'
      '')
    Left = 1042
    Top = 163
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'DATA_INICIAL'
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        ParamType = ptInput
      end>
  end
  object fdqryBlocoC_RegC300: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor.nfc_dt_venda,'
      '    Min(tb_nota_fiscal_consumidor.nfc_id) as nfc_id_Min,'
      '    Max(tb_nota_fiscal_consumidor.nfc_id) as nfc_id_Max,'
      
        '    Sum(tb_nota_fiscal_consumidor_item.nfci_valor_total) as nfci' +
        '_valor_total,'
      
        '    Round(Sum((tb_nota_fiscal_consumidor_item.nfci_valor_total *' +
        ' tb_produto_tributo.prdt_pis_aliq_sai) / 100), 2) as nfci_valor_' +
        'Pis,'
      
        '    Round(Sum((tb_nota_fiscal_consumidor_item.nfci_valor_total *' +
        ' tb_produto_tributo.prdt_confins_aliq_sai) / 100), 2) as nfci_va' +
        'lor_Cofins'
      'from tb_nota_fiscal_consumidor_item'
      
        '   left outer join tb_nota_fiscal_consumidor on (tb_nota_fiscal_' +
        'consumidor_item.nfci_empresa = tb_nota_fiscal_consumidor.nfc_emp' +
        'resa) and (tb_nota_fiscal_consumidor_item.nfci_numero_nota = tb_' +
        'nota_fiscal_consumidor.nfc_id)'
      
        '   left outer join tb_produto_tributo on (tb_nota_fiscal_consumi' +
        'dor_item.nfci_empresa = tb_produto_tributo.prdt_empresa) and (tb' +
        '_nota_fiscal_consumidor_item.nfci_produto = tb_produto_tributo.p' +
        'rdt_produto)'
      'where '
      '   ('
      '      (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)'
      '    and'
      '      (tb_nota_fiscal_consumidor.nfc_situacao <> '#39'C'#39')'
      '    and'
      
        '      (tb_nota_fiscal_consumidor.nfc_dt_venda between :data_inic' +
        'ial and :data_final)'
      '    and'
      '      (tb_nota_fiscal_consumidor_item.nfci_situacao <> '#39'C'#39')'
      '   )'
      'Group by tb_nota_fiscal_consumidor.nfc_dt_venda'
      'Order by tb_nota_fiscal_consumidor.nfc_dt_venda')
    Left = 447
    Top = 68
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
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
    object fdqryBlocoC_RegC300NFC_DT_VENDA: TDateField
      FieldName = 'NFC_DT_VENDA'
      Origin = 'NFC_DT_VENDA'
    end
    object fdqryBlocoC_RegC300NFC_ID_MIN: TIntegerField
      FieldName = 'NFC_ID_MIN'
      Origin = 'NFC_ID_MIN'
    end
    object fdqryBlocoC_RegC300NFC_ID_MAX: TIntegerField
      FieldName = 'NFC_ID_MAX'
      Origin = 'NFC_ID_MAX'
    end
    object fdqryBlocoC_RegC300NFCI_VALOR_TOTAL: TBCDField
      FieldName = 'NFCI_VALOR_TOTAL'
      Origin = 'NFCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC300NFCI_VALOR_PIS: TBCDField
      FieldName = 'NFCI_VALOR_PIS'
      Origin = 'NFCI_VALOR_PIS'
      Precision = 18
    end
    object fdqryBlocoC_RegC300NFCI_VALOR_COFINS: TBCDField
      FieldName = 'NFCI_VALOR_COFINS'
      Origin = 'NFCI_VALOR_COFINS'
      Precision = 18
    end
  end
  object fdqryBlocoC_RegC320: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_produto_tributo.prdt_icms_cst,'
      '    tb_produto_tributo.prdt_icms_aliq,'
      '    tb_nota_fiscal_consumidor_item.nfci_tributacao,'
      
        '    Sum(tb_nota_fiscal_consumidor_item.nfci_icms_valor) as nfci_' +
        'icms_valor,'
      
        '    Sum(tb_nota_fiscal_consumidor_item.nfci_valor_total) as nfci' +
        '_valor_total'
      'from tb_nota_fiscal_consumidor_item'
      
        '   left outer join tb_nota_fiscal_consumidor on (tb_nota_fiscal_' +
        'consumidor_item.nfci_empresa = tb_nota_fiscal_consumidor.nfc_emp' +
        'resa) and (tb_nota_fiscal_consumidor_item.nfci_numero_nota = tb_' +
        'nota_fiscal_consumidor.nfc_id)'
      
        '   left outer join tb_produto_tributo on (tb_nota_fiscal_consumi' +
        'dor_item.nfci_empresa = tb_produto_tributo.prdt_empresa) and (tb' +
        '_nota_fiscal_consumidor_item.nfci_produto = tb_produto_tributo.p' +
        'rdt_produto)'
      'where '
      '   ('
      '      (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)'
      '    and'
      '      (tb_nota_fiscal_consumidor.nfc_situacao <> '#39'C'#39')'
      '    and'
      '      (tb_nota_fiscal_consumidor.nfc_dt_venda = :data_venda)'
      '    and'
      '      (tb_nota_fiscal_consumidor_item.nfci_situacao <> '#39'C'#39')'
      '   )'
      
        'Group by tb_produto_tributo.prdt_icms_cst, tb_produto_tributo.pr' +
        'dt_icms_aliq, tb_nota_fiscal_consumidor_item.nfci_tributacao'
      '')
    Left = 447
    Top = 115
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_VENDA'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC320PRDT_ICMS_CST: TStringField
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdqryBlocoC_RegC320PRDT_ICMS_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC320NFCI_VALOR_TOTAL: TBCDField
      FieldName = 'NFCI_VALOR_TOTAL'
      Origin = 'NFCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC320NFCI_TRIBUTACAO: TStringField
      FieldName = 'NFCI_TRIBUTACAO'
      Origin = 'NFCI_TRIBUTACAO'
      Size = 5
    end
    object fdqryBlocoC_RegC320NFCI_ICMS_VALOR: TBCDField
      FieldName = 'NFCI_ICMS_VALOR'
      Origin = 'NFCI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoC_RegC321: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '   tb_nota_fiscal_consumidor_item.nfci_produto,'
      '   tb_nota_fiscal_consumidor_item.nfci_unidade,'
      '   tb_nota_fiscal_consumidor_item.nfci_aliquota,'
      
        '   Sum(tb_nota_fiscal_consumidor_item.nfci_quantidade) as nfci_q' +
        'uantidade,'
      
        '   Sum(tb_nota_fiscal_consumidor_item.nfci_valor_total) as nfci_' +
        'valor_total,'
      
        '   Sum(tb_nota_fiscal_consumidor_item.nfci_icms_valor) as nfci_i' +
        'cms_valor,'
      
        '   Round(Sum((tb_nota_fiscal_consumidor_item.nfci_valor_total * ' +
        'tb_produto_tributo.prdt_pis_aliq_sai) / 100), 2) as nfci_valor_P' +
        'is,'
      
        '   Round(Sum((tb_nota_fiscal_consumidor_item.nfci_valor_total * ' +
        'tb_produto_tributo.prdt_confins_aliq_sai) / 100), 2) as nfci_val' +
        'or_Cofins'
      'from tb_nota_fiscal_consumidor_item'
      
        '   left outer join tb_nota_fiscal_consumidor on (tb_nota_fiscal_' +
        'consumidor_item.nfci_empresa = tb_nota_fiscal_consumidor.nfc_emp' +
        'resa) and (tb_nota_fiscal_consumidor_item.nfci_numero_nota = tb_' +
        'nota_fiscal_consumidor.nfc_id)'
      
        '   left outer join tb_produto_tributo on (tb_nota_fiscal_consumi' +
        'dor_item.nfci_empresa = tb_produto_tributo.prdt_empresa) and (tb' +
        '_nota_fiscal_consumidor_item.nfci_produto = tb_produto_tributo.p' +
        'rdt_produto)'
      'where '
      '   ('
      '      (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)'
      '    and'
      '      (tb_nota_fiscal_consumidor.nfc_situacao <> '#39'C'#39')'
      '    and'
      '      (tb_nota_fiscal_consumidor.nfc_dt_venda = :data_venda)'
      '    and'
      '      (tb_nota_fiscal_consumidor_item.nfci_situacao <> '#39'C'#39')'
      '    and'
      
        '      (tb_nota_fiscal_consumidor_item.nfci_aliquota = :nfci_aliq' +
        'uota)'
      '    and'
      
        '      (tb_nota_fiscal_consumidor_item.nfci_tributacao = :nfci_tr' +
        'ibutacao)'
      '   )'
      
        'Group by tb_nota_fiscal_consumidor_item.nfci_produto, tb_nota_fi' +
        'scal_consumidor_item.nfci_unidade, tb_nota_fiscal_consumidor_ite' +
        'm.nfci_aliquota'
      '')
    Left = 447
    Top = 163
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_VENDA'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'NFCI_ALIQUOTA'
        DataType = ftBCD
        Precision = 18
        NumericScale = 2
        ParamType = ptInput
      end
      item
        Name = 'NFCI_TRIBUTACAO'
        DataType = ftString
        ParamType = ptInput
        Size = 5
      end>
    object fdqryBlocoC_RegC321NFCI_PRODUTO: TIntegerField
      FieldName = 'NFCI_PRODUTO'
      Origin = 'NFCI_PRODUTO'
      Required = True
    end
    object fdqryBlocoC_RegC321NFCI_UNIDADE: TStringField
      FieldName = 'NFCI_UNIDADE'
      Origin = 'NFCI_UNIDADE'
      Size = 2
    end
    object fdqryBlocoC_RegC321NFCI_QUANTIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_QUANTIDADE'
      Origin = 'NFCI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryBlocoC_RegC321NFCI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_VALOR_TOTAL'
      Origin = 'NFCI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC321NFCI_VALOR_PIS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_VALOR_PIS'
      Origin = 'NFCI_VALOR_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryBlocoC_RegC321NFCI_VALOR_COFINS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_VALOR_COFINS'
      Origin = 'NFCI_VALOR_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryBlocoC_RegC321NFCI_ALIQUOTA: TBCDField
      FieldName = 'NFCI_ALIQUOTA'
      Origin = 'NFCI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC321NFCI_ICMS_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_ICMS_VALOR'
      Origin = 'NFCI_ICMS_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object ACBrSPEDFiscal: TACBrSPEDFiscal
    Path = 'C:\Program Files (x86)\Embarcadero\RAD Studio\12.0\bin\'
    Delimitador = '|'
    ReplaceDelimitador = False
    TrimString = True
    CurMascara = '#0.00'
    Left = 872
    Top = 320
  end
  object fdqryLISTA_SEM_MOVIMENTO_Z: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select'
      '    tb_cupom_fiscal.cfi_ecf,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_ecf.ecf_descricao,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_numero_cx'
      'from tb_cupom_fiscal'
      
        '   left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_e' +
        'cf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '     (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)'
      '   and'
      '     (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   and'
      
        '     (tb_cupom_fiscal.cfi_dt_emissao between :data_inicial and :' +
        'data_final)'
      '   and'
      '     not (tb_cupom_fiscal.cfi_ecf in(Select'
      
        '                                         tb_ecf_reducao_z.rdz_ec' +
        'f'
      '                                     from tb_ecf_reducao_z'
      '                                     where'
      '                                        ('
      
        '                                          (tb_ecf_reducao_z.rdz_' +
        'empresa = tb_cupom_fiscal.cfi_empresa)'
      '                                        and'
      
        '                                          (tb_ecf_reducao_z.rdz_' +
        'ecf = tb_cupom_fiscal.cfi_ecf)'
      '                                        and'
      
        '                                          (tb_ecf_reducao_z.rdz_' +
        'data_movimento = tb_cupom_fiscal.cfi_dt_emissao)'
      '                                        )'
      '                                    )'
      '     )'
      '   )'
      'group by tb_cupom_fiscal.cfi_ecf,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_ecf.ecf_descricao,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_numero_cx')
    Left = 1042
    Top = 211
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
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
    object fdqryLISTA_SEM_MOVIMENTO_ZCFI_ECF: TIntegerField
      FieldName = 'CFI_ECF'
      Origin = 'CFI_ECF'
    end
    object fdqryLISTA_SEM_MOVIMENTO_ZCFI_DT_EMISSAO: TDateField
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryLISTA_SEM_MOVIMENTO_ZECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_SEM_MOVIMENTO_ZECF_NUMERO_SERIE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_SEM_MOVIMENTO_ZECF_NUMERO_CX: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
  end
  object fdqryBloco0_Reg0220: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select distinct'
      '    tb_nota_fiscal_item.nfi_produto,'
      
        '    case when ((coalesce(tb_nota_fiscal_item.nfi_fator_conversao' +
        ', '#39#39') = '#39#39') and coalesce(tb_nota_fiscal_item.nfi_qtde_conversao,' +
        ' 1) <= 1) then tb_nota_fiscal_item.nfi_unidade'
      
        '         when ((tb_nota_fiscal_item.nfi_fator_conversao = '#39'M'#39') a' +
        'nd coalesce(tb_nota_fiscal_item.nfi_qtde_conversao, 1) <= 1) the' +
        'n tb_nota_fiscal_item.nfi_unidade'
      
        '         when ((tb_nota_fiscal_item.nfi_fator_conversao = '#39'D'#39') a' +
        'nd coalesce(tb_nota_fiscal_item.nfi_qtde_conversao, 1) <= 1) the' +
        'n tb_nota_fiscal_item.nfi_unidade'
      
        '                                                                ' +
        '                                                                ' +
        '         else tb_nota_fiscal_item.nfi_unidade || round(coalesce(' +
        'tb_nota_fiscal_item.nfi_qtde_conversao, 1))'
      '    end as nfi_unidade,'
      ''
      
        '    case when (coalesce(tb_nota_fiscal_item.nfi_qtde_conversao, ' +
        '1) > 0) then coalesce(tb_nota_fiscal_item.nfi_qtde_conversao, 1)'
      
        '                                                                ' +
        '        else 1'
      '    end as nfi_qtde_conversao,'
      ''
      
        '    case when (coalesce(tb_nota_fiscal_item.nfi_qtde_conversao, ' +
        '1) > 1) then tb_nota_fiscal_item.nfi_unidade || round(coalesce(t' +
        'b_nota_fiscal_item.nfi_qtde_conversao, 1))'
      
        '                                                                ' +
        '       else tb_nota_fiscal_item.nfi_unidade'
      '    end as un_descricao'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_produto = :nfi_produto)'
      '   )'
      ''
      'group by tb_nota_fiscal_item.nfi_produto,'
      
        '         case when ((coalesce(tb_nota_fiscal_item.nfi_fator_conv' +
        'ersao, '#39#39') = '#39#39') and coalesce(tb_nota_fiscal_item.nfi_qtde_conve' +
        'rsao, 1) <= 1) then tb_nota_fiscal_item.nfi_unidade'
      
        '              when ((tb_nota_fiscal_item.nfi_fator_conversao = '#39 +
        'M'#39') and coalesce(tb_nota_fiscal_item.nfi_qtde_conversao, 1) <= 1' +
        ') then tb_nota_fiscal_item.nfi_unidade'
      
        '              when ((tb_nota_fiscal_item.nfi_fator_conversao = '#39 +
        'D'#39') and coalesce(tb_nota_fiscal_item.nfi_qtde_conversao, 1) <= 1' +
        ') then tb_nota_fiscal_item.nfi_unidade'
      
        '                                                                ' +
        '                                                                ' +
        '         else tb_nota_fiscal_item.nfi_unidade || round(coalesce(' +
        'tb_nota_fiscal_item.nfi_qtde_conversao, 1))'
      '         end,'
      
        '         case when (coalesce(tb_nota_fiscal_item.nfi_qtde_conver' +
        'sao, 1) > 0) then coalesce(tb_nota_fiscal_item.nfi_qtde_conversa' +
        'o, 1)'
      
        '                                                                ' +
        '        else 1'
      '         end,'
      
        '         case when (coalesce(tb_nota_fiscal_item.nfi_qtde_conver' +
        'sao, 1) > 1) then tb_nota_fiscal_item.nfi_unidade || round(coale' +
        'sce(tb_nota_fiscal_item.nfi_qtde_conversao, 1))'
      
        '                                                                ' +
        '             else tb_nota_fiscal_item.nfi_unidade'
      '         end'
      'order by tb_nota_fiscal_item.nfi_produto')
    Left = 195
    Top = 260
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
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
      end
      item
        Name = 'NFI_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBloco0_Reg0220NFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryBloco0_Reg0220NFI_QTDE_CONVERSAO: TBCDField
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryBloco0_Reg0220UN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryBloco0_Reg0220NFI_UNIDADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 24
    end
  end
  object fdqryPESQUISA_INVENTARIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_inventario.inv_id,'
      '    tb_inventario.inv_data,'
      '    tb_inventario.inv_perc_estoque,'
      '    tb_inventario.inv_perc_preco,'
      '    tb_inventario.inv_valor,'
      '    case tb_inventario.inv_gerar_acerto when '#39'S'#39' then '#39'SIM'#39
      '                                        when '#39'N'#39' then '#39'N'#195'O'#39
      '    end as inv_gerar_acerto,'
      '    case tb_inventario.inv_qual_preco when '#39'C'#39' then '#39'CUSTO'#39
      '                                      when '#39'V'#39' then '#39'VENDA'#39
      '                                      when '#39'M'#39' then '#39'M'#201'DIO'#39
      '    end as inv_qual_preco'
      'from tb_inventario'
      'where'
      '    ((tb_inventario.inv_empresa = :inv_empresa)'
      '  and '
      '   (tb_inventario.inv_qual_estoque = '#39'L'#39'))'
      'order by tb_inventario.inv_data desc')
    Left = 447
    Top = 211
    ParamData = <
      item
        Name = 'INV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_INVENTARIOINV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 8
      FieldName = 'INV_ID'
      Origin = 'INV_ID'
    end
    object fdqryPESQUISA_INVENTARIOINV_DATA: TDateField
      DisplayLabel = 'Dt. Invent'#225'rio'
      DisplayWidth = 13
      FieldName = 'INV_DATA'
      Origin = 'INV_DATA'
    end
    object fdqryPESQUISA_INVENTARIOINV_VALOR: TBCDField
      DisplayLabel = 'Vlr Invent'#225'rio'
      DisplayWidth = 16
      FieldName = 'INV_VALOR'
      Origin = 'INV_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_INVENTARIOINV_PERC_ESTOQUE: TBCDField
      Alignment = taCenter
      DisplayLabel = 'Estoque(%)'
      DisplayWidth = 10
      FieldName = 'INV_PERC_ESTOQUE'
      Origin = 'INV_PERC_ESTOQUE'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_INVENTARIOINV_QUAL_PRECO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Unit'#225'rio'
      DisplayWidth = 10
      FieldName = 'INV_QUAL_PRECO'
      Origin = 'INV_QUAL_PRECO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 5
    end
    object fdqryPESQUISA_INVENTARIOINV_PERC_PRECO: TBCDField
      DisplayLabel = 'Pre'#231'o(%)'
      DisplayWidth = 10
      FieldName = 'INV_PERC_PRECO'
      Origin = 'INV_PERC_PRECO'
      Precision = 18
    end
    object fdqryPESQUISA_INVENTARIOINV_GERAR_ACERTO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Acerto?'
      DisplayWidth = 10
      FieldName = 'INV_GERAR_ACERTO'
      Origin = 'INV_GERAR_ACERTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
  end
  object dsPESQUISA_INVENTARIO: TDataSource
    DataSet = fdqryPESQUISA_INVENTARIO
    Left = 447
    Top = 260
  end
  object fdqryBlocoC_RegC500: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_fornecedor.for_tipo_pessoa,'
      '    tb_natureza_operacao.nop_tipo,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'Dest_Cnpj_Cpf,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_estado.est_sigla'
      
        '                                                       when '#39'F'#39' ' +
        'then tb_estado_for.est_sigla'
      
        '                                                       end as De' +
        'st_UF,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_natureza_operacao.nop_gera_financeiro,'
      '    tb_forma_pagto.fpg_entrada,'
      '    tb_forma_pagto.fpg_nr_parcelas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_valor_seguro,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      '    tb_nota_fiscal.nf_valor_pis,'
      '    tb_nota_fiscal.nf_valor_cofins'
      'from tb_nota_fiscal'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   left outer join tb_forma_pagto on (tb_nota_fiscal.nf_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_nota_fiscal.nf_forma_pagto' +
        ' = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      '      (tb_nota_fiscal.nf_modelo in ('#39'06'#39', '#39'29'#39', '#39'28'#39'))'
      '    and'
      '      ( '
      
        '        (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39') and ((tb' +
        '_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39 +
        ') or (tb_nota_fiscal.nf_status = '#39'C'#39')) '
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '    and'
      '      (select'
      '            Count(tb_nota_fiscal_item.nfi_nota_fiscal)'
      '        from tb_nota_fiscal_item'
      '        where'
      '           (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '           and'
      
        '           (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal' +
        '.nf_id)'
      ''
      '      ) > 0'
      '   )'
      'order by tb_nota_fiscal.nf_id')
    Left = 718
    Top = 68
    ParamData = <
      item
        Name = 'NF_EMPRESA'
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
    object fdqryBlocoC_RegC500FOR_TIPO_PESSOA: TStringField
      FieldName = 'FOR_TIPO_PESSOA'
      Origin = 'FOR_TIPO_PESSOA'
      Size = 1
    end
    object fdqryBlocoC_RegC500NOP_TIPO: TStringField
      FieldName = 'NOP_TIPO'
      Origin = 'NOP_TIPO'
      Size = 1
    end
    object fdqryBlocoC_RegC500NOP_EMITIR_RECEBER: TStringField
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryBlocoC_RegC500NOP_DESTINATARIO_REMETENTE: TStringField
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
    object fdqryBlocoC_RegC500DEST_CNPJ_CPF: TStringField
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      Size = 14
    end
    object fdqryBlocoC_RegC500DEST_UF: TStringField
      FieldName = 'DEST_UF'
      Origin = 'DEST_UF'
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryBlocoC_RegC500NF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryBlocoC_RegC500NF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC500NF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryBlocoC_RegC500NFE_CHAVE_ACESSO: TStringField
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryBlocoC_RegC500NF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryBlocoC_RegC500NF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryBlocoC_RegC500NF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC500NOP_GERA_FINANCEIRO: TStringField
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryBlocoC_RegC500FPG_ENTRADA: TStringField
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      Size = 1
    end
    object fdqryBlocoC_RegC500FPG_NR_PARCELAS: TIntegerField
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
    end
    object fdqryBlocoC_RegC500NF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryBlocoC_RegC500NF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_VALOR_PIS: TBCDField
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC500NF_VALOR_COFINS: TBCDField
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoC_RegC590: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select'
      
        '    case when not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') then co' +
        'alesce(tb_nota_fiscal_item.nfi_icms_origem,0) || tb_nota_fiscal_' +
        'item.nfi_icms_cst'
      
        '         when not(tb_nota_fiscal_item.nfi_icms_csosn = '#39#39') then ' +
        'tb_nota_fiscal_item.nfi_icms_csosn   '
      ''
      '    end as cst,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    case when tb_nota_fiscal_item.nfi_icms_cst = '#39'10'#39' then 0'
      '         when tb_nota_fiscal_item.nfi_icms_cst = '#39'60'#39' then 0'
      '         when tb_nota_fiscal_item.nfi_icms_cst = '#39'70'#39' then 0'
      '         else coalesce(tb_nota_fiscal_item.nfi_icms_aliq, 0)'
      '    end as nfi_icms_aliq,'
      '    sum (tb_nota_fiscal_item.nfi_valor_total) as Vlr_Op,'
      '    sum (tb_nota_fiscal_item.nfi_icms_bc) as Vlr_BC_ICMS,'
      '    sum (tb_nota_fiscal_item.nfi_icms_red_bc) as Vlr_RED_BC,'
      '    sum (tb_nota_fiscal_item.nfi_icms_valor) as Vlr_ICMS,'
      '    sum (tb_nota_fiscal_item.nfi_icms_st_bc) as Vlr_BC_ICMS_ST,'
      '    sum (tb_nota_fiscal_item.nfi_icms_st_valor) as Vlr_ICMS_ST,'
      '    sum (tb_nota_fiscal_item.nfi_ipi_valor) as Vlr_IPI'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      'where'
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and'
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   '
      '   group by cst, tb_nota_fiscal_item.nfi_cfop, nfi_icms_aliq')
    Left = 718
    Top = 115
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC590CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CST'
      Origin = 'CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryBlocoC_RegC590NFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryBlocoC_RegC590NFI_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC590VLR_OP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_OP'
      Origin = 'VLR_OP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryBlocoC_RegC590VLR_BC_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_BC_ICMS'
      Origin = 'VLR_BC_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC590VLR_RED_BC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_RED_BC'
      Origin = 'VLR_RED_BC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC590VLR_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_ICMS'
      Origin = 'VLR_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC590VLR_BC_ICMS_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_BC_ICMS_ST'
      Origin = 'VLR_BC_ICMS_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC590VLR_ICMS_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_ICMS_ST'
      Origin = 'VLR_ICMS_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoC_RegC590VLR_IPI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_IPI'
      Origin = 'VLR_IPI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoD_RegD500: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_fornecedor.for_tipo_pessoa,'
      '    tb_natureza_operacao.nop_tipo,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'Dest_Cnpj_Cpf,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_estado.est_sigla'
      
        '                                                       when '#39'F'#39' ' +
        'then tb_estado_for.est_sigla'
      
        '                                                       end as De' +
        'st_UF,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_natureza_operacao.nop_gera_financeiro,'
      '    tb_forma_pagto.fpg_entrada,'
      '    tb_forma_pagto.fpg_nr_parcelas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_valor_seguro,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      '    tb_nota_fiscal.nf_valor_pis,'
      '    tb_nota_fiscal.nf_valor_cofins'
      'from tb_nota_fiscal'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   left outer join tb_forma_pagto on (tb_nota_fiscal.nf_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_nota_fiscal.nf_forma_pagto' +
        ' = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      '      (tb_nota_fiscal.nf_modelo in ('#39'22'#39'))'
      '    and'
      '      ( '
      
        '        (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39') and ((tb' +
        '_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39 +
        ') or (tb_nota_fiscal.nf_status = '#39'C'#39')) '
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '    and'
      '      (select'
      '            Count(tb_nota_fiscal_item.nfi_nota_fiscal)'
      '        from tb_nota_fiscal_item'
      '        where'
      '           (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '           and'
      
        '           (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal' +
        '.nf_id)'
      ''
      '      ) > 0'
      '   )'
      'order by tb_nota_fiscal.nf_id')
    Left = 1042
    Top = 68
    ParamData = <
      item
        Name = 'NF_EMPRESA'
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
    object fdqryBlocoD_RegD500FOR_TIPO_PESSOA: TStringField
      FieldName = 'FOR_TIPO_PESSOA'
      Origin = 'FOR_TIPO_PESSOA'
      Size = 1
    end
    object fdqryBlocoD_RegD500NOP_TIPO: TStringField
      FieldName = 'NOP_TIPO'
      Origin = 'NOP_TIPO'
      Size = 1
    end
    object fdqryBlocoD_RegD500NOP_EMITIR_RECEBER: TStringField
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryBlocoD_RegD500NOP_DESTINATARIO_REMETENTE: TStringField
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
    object fdqryBlocoD_RegD500DEST_CNPJ_CPF: TStringField
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      Size = 14
    end
    object fdqryBlocoD_RegD500DEST_UF: TStringField
      FieldName = 'DEST_UF'
      Origin = 'DEST_UF'
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryBlocoD_RegD500NF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryBlocoD_RegD500NF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoD_RegD500NF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryBlocoD_RegD500NFE_CHAVE_ACESSO: TStringField
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryBlocoD_RegD500NF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryBlocoD_RegD500NF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryBlocoD_RegD500NF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD500NOP_GERA_FINANCEIRO: TStringField
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryBlocoD_RegD500FPG_ENTRADA: TStringField
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      Size = 1
    end
    object fdqryBlocoD_RegD500FPG_NR_PARCELAS: TIntegerField
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
    end
    object fdqryBlocoD_RegD500NF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryBlocoD_RegD500NF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_VALOR_PIS: TBCDField
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD500NF_VALOR_COFINS: TBCDField
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoD_RegD590: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select'
      
        '    case when not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') then co' +
        'alesce(tb_nota_fiscal_item.nfi_icms_origem,0) || tb_nota_fiscal_' +
        'item.nfi_icms_cst'
      
        '         when not(tb_nota_fiscal_item.nfi_icms_csosn = '#39#39') then ' +
        'tb_nota_fiscal_item.nfi_icms_csosn   '
      ''
      '    end as cst,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    case when tb_nota_fiscal_item.nfi_icms_cst = '#39'10'#39' then 0'
      '         when tb_nota_fiscal_item.nfi_icms_cst = '#39'60'#39' then 0'
      '         when tb_nota_fiscal_item.nfi_icms_cst = '#39'70'#39' then 0'
      '         else coalesce(tb_nota_fiscal_item.nfi_icms_aliq, 0)'
      '    end as nfi_icms_aliq,'
      '    sum (tb_nota_fiscal_item.nfi_valor_total) as Vlr_Op,'
      '    sum (tb_nota_fiscal_item.nfi_icms_bc) as Vlr_BC_ICMS,'
      '    sum (tb_nota_fiscal_item.nfi_icms_red_bc) as Vlr_RED_BC,'
      '    sum (tb_nota_fiscal_item.nfi_icms_valor) as Vlr_ICMS,'
      '    sum (tb_nota_fiscal_item.nfi_icms_st_bc) as Vlr_BC_ICMS_ST,'
      '    sum (tb_nota_fiscal_item.nfi_icms_st_valor) as Vlr_ICMS_ST,'
      '    sum (tb_nota_fiscal_item.nfi_ipi_valor) as Vlr_IPI'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      'where'
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and'
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   '
      '   group by cst, tb_nota_fiscal_item.nfi_cfop, nfi_icms_aliq')
    Left = 1042
    Top = 115
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoD_RegD590CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CST'
      Origin = 'CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryBlocoD_RegD590NFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryBlocoD_RegD590NFI_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD590VLR_OP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_OP'
      Origin = 'VLR_OP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryBlocoD_RegD590VLR_BC_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_BC_ICMS'
      Origin = 'VLR_BC_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD590VLR_RED_BC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_RED_BC'
      Origin = 'VLR_RED_BC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD590VLR_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_ICMS'
      Origin = 'VLR_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD590VLR_BC_ICMS_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_BC_ICMS_ST'
      Origin = 'VLR_BC_ICMS_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD590VLR_ICMS_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_ICMS_ST'
      Origin = 'VLR_ICMS_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD590VLR_IPI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_IPI'
      Origin = 'VLR_IPI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoD_RegD190: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select'
      
        '    case when not(tb_nota_fiscal_item.nfi_icms_cst = '#39#39') then co' +
        'alesce(tb_nota_fiscal_item.nfi_icms_origem,0) || tb_nota_fiscal_' +
        'item.nfi_icms_cst'
      
        '         when not(tb_nota_fiscal_item.nfi_icms_csosn = '#39#39') then ' +
        'tb_nota_fiscal_item.nfi_icms_csosn   '
      ''
      '    end as cst,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    case when tb_nota_fiscal_item.nfi_icms_cst = '#39'10'#39' then 0'
      '         when tb_nota_fiscal_item.nfi_icms_cst = '#39'60'#39' then 0'
      '         when tb_nota_fiscal_item.nfi_icms_cst = '#39'70'#39' then 0'
      '         else coalesce(tb_nota_fiscal_item.nfi_icms_aliq, 0)'
      '    end as nfi_icms_aliq,'
      '    sum (tb_nota_fiscal_item.nfi_valor_total) as Vlr_Op,'
      '    sum (tb_nota_fiscal_item.nfi_icms_bc) as Vlr_BC_ICMS,'
      '    sum (tb_nota_fiscal_item.nfi_icms_red_bc) as Vlr_RED_BC,'
      '    sum (tb_nota_fiscal_item.nfi_icms_valor) as Vlr_ICMS,'
      '    sum (tb_nota_fiscal_item.nfi_icms_st_bc) as Vlr_BC_ICMS_ST,'
      '    sum (tb_nota_fiscal_item.nfi_icms_st_valor) as Vlr_ICMS_ST,'
      '    sum (tb_nota_fiscal_item.nfi_ipi_valor) as Vlr_IPI'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      'where'
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and'
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   '
      '   group by cst, tb_nota_fiscal_item.nfi_cfop, nfi_icms_aliq')
    Left = 868
    Top = 115
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoD_RegD190CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CST'
      Origin = 'CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryBlocoD_RegD190NFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryBlocoD_RegD190NFI_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD190VLR_OP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_OP'
      Origin = 'VLR_OP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryBlocoD_RegD190VLR_BC_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_BC_ICMS'
      Origin = 'VLR_BC_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD190VLR_RED_BC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_RED_BC'
      Origin = 'VLR_RED_BC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD190VLR_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_ICMS'
      Origin = 'VLR_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD190VLR_BC_ICMS_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_BC_ICMS_ST'
      Origin = 'VLR_BC_ICMS_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD190VLR_ICMS_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_ICMS_ST'
      Origin = 'VLR_ICMS_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD190VLR_IPI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_IPI'
      Origin = 'VLR_IPI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocod_RegD100_Emitido: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select distinct'
      '    tb_conhecimento_transp.cte_tipo,'
      '    tb_conhecimento_transp.cte_modelo,'
      '    tb_conhecimento_transp.cte_status,'
      '    tb_conhecimento_transp.cte_serie,'
      '    tb_conhecimento_transp.cte_id,'
      '    tb_conhecimento_transp.cte_numero,'
      '    tb_conhecimento_transp_cte.cte_chave_acesso,'
      '    tb_conhecimento_transp_cte.cte_data_hora_trans,'
      '    tb_conhecimento_transp.cte_dt_emissao,'
      '    tb_conhecimento_transp.cte_valor_total,'
      '    tb_conhecimento_transp.cte_valor_carga,'
      '    tb_conhecimento_transp.cte_icms_cst,'
      '    tb_conhecimento_transp.cte_icms_bc,'
      '    tb_conhecimento_transp.cte_icms_aliq,'
      '    tb_conhecimento_transp.cte_icms_valor,'
      '    tb_conhecimento_transp.cte_icms_red_aliq,'
      '    tb_conhecimento_transp.cte_icms_cred_valor,'
      '    tb_conhecimento_transp.cte_icms_bc_dest,'
      '    tb_conhecimento_transp.cte_icms_aliq_dest,'
      '    tb_conhecimento_transp.cte_icms_aliq_inter,'
      '    tb_conhecimento_transp.cte_icms_partilha,'
      '    tb_conhecimento_transp.cte_icms_valor_dest,'
      '    tb_conhecimento_transp.cte_icms_valor_origem,'
      '    tb_conhecimento_transp.cte_fcp_aliq,'
      '    tb_conhecimento_transp.cte_fcp_valor,'
      '    tb_conhecimento_transp.cte_icms_cred_aliq,'
      '    tb_conhecimento_transp.cte_icms_valor_difal,'
      
        '    (tb_cidade_origem.cid_codigo_municipio) as cid_codigo_origem' +
        ','
      
        '    (tb_cidade_destino.cid_codigo_municipio) as cid_codigo_desti' +
        'no,'
      '    tb_cliente.cli_cnpj_cpf'
      'from tb_conhecimento_transp'
      
        '   left outer join tb_conhecimento_transp_cte on (tb_conheciment' +
        'o_transp.cte_empresa = tb_conhecimento_transp_cte.cte_empresa) a' +
        'nd (tb_conhecimento_transp.cte_id = tb_conhecimento_transp_cte.c' +
        'te_conhec_transp)'
      
        '   left outer join tb_conhecimento_transp_pessoas on (tb_conheci' +
        'mento_transp.cte_destinatario = tb_conhecimento_transp_pessoas.c' +
        'tp_id)'
      
        '   left outer join tb_cidade on (tb_conhecimento_transp_pessoas.' +
        'ctp_cidade = tb_cidade.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_cidade tb_cidade_origem on (tb_conheciment' +
        'o_transp.cte_cidade_orig = tb_cidade_origem.cid_id)'
      
        '   left outer join tb_cidade tb_cidade_destino on (tb_conhecimen' +
        'to_transp.cte_cidade_dest = tb_cidade_destino.cid_id)'
      
        '   left outer join tb_cliente on (tb_conhecimento_transp.cte_emp' +
        'resa = tb_cliente.cli_empresa) and (tb_conhecimento_transp.cte_t' +
        'omardor = tb_cliente.cli_id)'
      'where'
      '   ('
      '      (tb_conhecimento_transp.cte_empresa = :cte_empresa)'
      '    and'
      
        '      (tb_conhecimento_transp.cte_dt_emissao between :data_inici' +
        'al and :data_final)'
      '    and'
      '      ((tb_conhecimento_transp.cte_status = '#39'T'#39')'
      '    or '
      '      (tb_conhecimento_transp.cte_status = '#39'C'#39')'
      '    or'
      '      (tb_conhecimento_transp.cte_status = '#39'N'#39')'
      '    or'
      '      (tb_conhecimento_transp.cte_status = '#39'E'#39'))'
      '   )'
      '   order by tb_conhecimento_transp.cte_id')
    Left = 868
    Top = 163
    ParamData = <
      item
        Name = 'CTE_EMPRESA'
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
    object fdqryBlocod_RegD100_EmitidoCTE_TIPO: TIntegerField
      FieldName = 'CTE_TIPO'
      Origin = 'CTE_TIPO'
    end
    object fdqryBlocod_RegD100_EmitidoCTE_MODELO: TStringField
      FieldName = 'CTE_MODELO'
      Origin = 'CTE_MODELO'
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_STATUS: TStringField
      FieldName = 'CTE_STATUS'
      Origin = 'CTE_STATUS'
      Size = 1
    end
    object fdqryBlocod_RegD100_EmitidoCTE_SERIE: TIntegerField
      FieldName = 'CTE_SERIE'
      Origin = 'CTE_SERIE'
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ID: TIntegerField
      FieldName = 'CTE_ID'
      Origin = 'CTE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocod_RegD100_EmitidoCTE_NUMERO: TIntegerField
      FieldName = 'CTE_NUMERO'
      Origin = 'CTE_NUMERO'
    end
    object fdqryBlocod_RegD100_EmitidoCTE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_CHAVE_ACESSO'
      Origin = 'CTE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqryBlocod_RegD100_EmitidoCTE_DATA_HORA_TRANS: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_DATA_HORA_TRANS'
      Origin = 'CTE_DATA_HORA_TRANS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryBlocod_RegD100_EmitidoCTE_DT_EMISSAO: TDateField
      FieldName = 'CTE_DT_EMISSAO'
      Origin = 'CTE_DT_EMISSAO'
    end
    object fdqryBlocod_RegD100_EmitidoCTE_VALOR_TOTAL: TBCDField
      FieldName = 'CTE_VALOR_TOTAL'
      Origin = 'CTE_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_VALOR_CARGA: TBCDField
      FieldName = 'CTE_VALOR_CARGA'
      Origin = 'CTE_VALOR_CARGA'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_CST: TStringField
      FieldName = 'CTE_ICMS_CST'
      Origin = 'CTE_ICMS_CST'
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_BC: TBCDField
      FieldName = 'CTE_ICMS_BC'
      Origin = 'CTE_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_ALIQ: TBCDField
      FieldName = 'CTE_ICMS_ALIQ'
      Origin = 'CTE_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_VALOR: TBCDField
      FieldName = 'CTE_ICMS_VALOR'
      Origin = 'CTE_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_RED_ALIQ: TBCDField
      FieldName = 'CTE_ICMS_RED_ALIQ'
      Origin = 'CTE_ICMS_RED_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_CRED_VALOR: TBCDField
      FieldName = 'CTE_ICMS_CRED_VALOR'
      Origin = 'CTE_ICMS_CRED_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_BC_DEST: TBCDField
      FieldName = 'CTE_ICMS_BC_DEST'
      Origin = 'CTE_ICMS_BC_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_ALIQ_DEST: TBCDField
      FieldName = 'CTE_ICMS_ALIQ_DEST'
      Origin = 'CTE_ICMS_ALIQ_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_ALIQ_INTER: TBCDField
      FieldName = 'CTE_ICMS_ALIQ_INTER'
      Origin = 'CTE_ICMS_ALIQ_INTER'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_PARTILHA: TBCDField
      FieldName = 'CTE_ICMS_PARTILHA'
      Origin = 'CTE_ICMS_PARTILHA'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_VALOR_DEST: TBCDField
      FieldName = 'CTE_ICMS_VALOR_DEST'
      Origin = 'CTE_ICMS_VALOR_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_VALOR_ORIGEM: TBCDField
      FieldName = 'CTE_ICMS_VALOR_ORIGEM'
      Origin = 'CTE_ICMS_VALOR_ORIGEM'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_FCP_ALIQ: TBCDField
      FieldName = 'CTE_FCP_ALIQ'
      Origin = 'CTE_FCP_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_FCP_VALOR: TBCDField
      FieldName = 'CTE_FCP_VALOR'
      Origin = 'CTE_FCP_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_CRED_ALIQ: TBCDField
      FieldName = 'CTE_ICMS_CRED_ALIQ'
      Origin = 'CTE_ICMS_CRED_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCTE_ICMS_VALOR_DIFAL: TBCDField
      FieldName = 'CTE_ICMS_VALOR_DIFAL'
      Origin = 'CTE_ICMS_VALOR_DIFAL'
      Precision = 18
      Size = 2
    end
    object fdqryBlocod_RegD100_EmitidoCID_CODIGO_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_CODIGO_ORIGEM'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryBlocod_RegD100_EmitidoCID_CODIGO_DESTINO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_CODIGO_DESTINO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryBlocod_RegD100_EmitidoCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
  end
  object fdqryBlocoD_RegD190_Emitido: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select'
      '    tb_conhecimento_transp.cte_icms_cst,'
      '    tb_conhecimento_transp.cte_cfop,'
      '    case when tb_conhecimento_transp.cte_icms_cst = '#39'10'#39' then 0'
      '         when tb_conhecimento_transp.cte_icms_cst = '#39'60'#39' then 0'
      '         when tb_conhecimento_transp.cte_icms_cst = '#39'70'#39' then 0'
      '         else coalesce(tb_conhecimento_transp.cte_icms_aliq, 0)'
      '    end as cte_icms_aliq,'
      '    sum (tb_conhecimento_transp.cte_valor_total) as Vlr_Op,'
      '    sum (tb_conhecimento_transp.cte_icms_bc) as Vlr_BC_ICMS,'
      '    sum (tb_conhecimento_transp.cte_icms_valor) as Vlr_ICMS'
      'from tb_conhecimento_transp'
      'where'
      '      (tb_conhecimento_transp.cte_empresa = :cte_empresa)'
      '   and'
      '      (tb_conhecimento_transp.cte_id = :cte_id)'
      '   '
      'group by tb_conhecimento_transp.cte_icms_cst,'
      '         tb_conhecimento_transp.cte_cfop,'
      '         cte_icms_aliq')
    Left = 868
    Top = 211
    ParamData = <
      item
        Name = 'CTE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CTE_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoD_RegD190_EmitidoCTE_ICMS_CST: TStringField
      FieldName = 'CTE_ICMS_CST'
      Origin = 'CTE_ICMS_CST'
      Size = 2
    end
    object fdqryBlocoD_RegD190_EmitidoCTE_CFOP: TStringField
      FieldName = 'CTE_CFOP'
      Origin = 'CTE_CFOP'
      Size = 4
    end
    object fdqryBlocoD_RegD190_EmitidoCTE_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_ICMS_ALIQ'
      Origin = 'CTE_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD190_EmitidoVLR_OP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_OP'
      Origin = 'VLR_OP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD190_EmitidoVLR_BC_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_BC_ICMS'
      Origin = 'VLR_BC_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoD_RegD190_EmitidoVLR_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VLR_ICMS'
      Origin = 'VLR_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryBloco0_Reg0150_Emitido: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select distinct'
      '    (tb_cliente.cli_id) as Dest_Id,'
      '    (tb_cliente.cli_rsocial_nome) as Dest_Nome,'
      '    (tb_cliente.cli_tipo_pessoa) Dest_Tipo_Pessoa,'
      '    (tb_cliente.cli_cnpj_cpf) as Dest_Cnpj_Cpf,'
      '    (tb_cliente.cli_ie_rg) as Dest_IE_RG,'
      '    (tb_cliente.cli_endereco) as Dest_Endereco,'
      '    (tb_cliente.cli_complemento) as Dest_Complemento,'
      '    (tb_cliente.cli_numero) as Dest_Numero,'
      '    (tb_cliente.cli_bairro) as Dest_Bairro,'
      '    (tb_cidade.cid_codigo_municipio) as Dest_Cod_Municipio'
      'from tb_conhecimento_transp'
      
        '   left outer join tb_cliente on (tb_conhecimento_transp.cte_emp' +
        'resa = tb_cliente.cli_empresa) and (tb_conhecimento_transp.cte_t' +
        'omardor = tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      'where '
      '   ('
      '      (tb_conhecimento_transp.cte_empresa = :cte_empresa)'
      '    and'
      
        '      (tb_conhecimento_transp.cte_dt_emissao between :data_inici' +
        'al and :data_final)'
      '    and'
      '      ((tb_conhecimento_transp.cte_status = '#39'T'#39')'
      '    or '
      '      (tb_conhecimento_transp.cte_status = '#39'C'#39')'
      '    or'
      '      (tb_conhecimento_transp.cte_status = '#39'N'#39')'
      '    or'
      '      (tb_conhecimento_transp.cte_status = '#39'E'#39'))'
      '   )'
      '')
    Left = 868
    Top = 260
    ParamData = <
      item
        Name = 'CTE_EMPRESA'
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
    object fdqryBloco0_Reg0150_EmitidoDEST_ID: TIntegerField
      FieldName = 'DEST_ID'
      Origin = 'DEST_ID'
    end
    object fdqryBloco0_Reg0150_EmitidoDEST_NOME: TStringField
      FieldName = 'DEST_NOME'
      Origin = 'DEST_NOME'
      Size = 100
    end
    object fdqryBloco0_Reg0150_EmitidoDEST_TIPO_PESSOA: TStringField
      FieldName = 'DEST_TIPO_PESSOA'
      Origin = 'DEST_TIPO_PESSOA'
      Size = 1
    end
    object fdqryBloco0_Reg0150_EmitidoDEST_CNPJ_CPF: TStringField
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      Size = 14
    end
    object fdqryBloco0_Reg0150_EmitidoDEST_IE_RG: TStringField
      FieldName = 'DEST_IE_RG'
      Origin = 'DEST_IE_RG'
      Size = 18
    end
    object fdqryBloco0_Reg0150_EmitidoDEST_ENDERECO: TStringField
      FieldName = 'DEST_ENDERECO'
      Origin = 'DEST_ENDERECO'
      Size = 100
    end
    object fdqryBloco0_Reg0150_EmitidoDEST_COMPLEMENTO: TStringField
      FieldName = 'DEST_COMPLEMENTO'
      Origin = 'DEST_COMPLEMENTO'
    end
    object fdqryBloco0_Reg0150_EmitidoDEST_NUMERO: TStringField
      FieldName = 'DEST_NUMERO'
      Origin = 'DEST_NUMERO'
      Size = 10
    end
    object fdqryBloco0_Reg0150_EmitidoDEST_BAIRRO: TStringField
      FieldName = 'DEST_BAIRRO'
      Origin = 'DEST_BAIRRO'
      Size = 50
    end
    object fdqryBloco0_Reg0150_EmitidoDEST_COD_MUNICIPIO: TStringField
      FieldName = 'DEST_COD_MUNICIPIO'
      Origin = 'DEST_COD_MUNICIPIO'
      Size = 10
    end
  end
  object fdqryBlocoK_RegK100: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_inventario.inv_data'
      'from tb_inventario'
      'where'
      '  ('
      '    (tb_inventario.inv_empresa = :inv_empresa)'
      '  and '
      '    (tb_inventario.inv_id = :inv_id)'
      '  )')
    Left = 718
    Top = 310
    ParamData = <
      item
        Name = 'INV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'INV_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoK_RegK100INV_DATA: TDateField
      FieldName = 'INV_DATA'
      Origin = 'INV_DATA'
    end
  end
  object fdqryBlocoK_RegK200: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select distinct '
      '    tb_inventario_item.invi_produto,'
      '    tb_inventario_item.invi_qtde_calculado'
      'from tb_inventario_item'
      
        '   left outer join tb_inventario on (tb_inventario_item.invi_emp' +
        'resa = tb_inventario.inv_empresa) and (tb_inventario_item.invi_i' +
        'nventario = tb_inventario.inv_id)'
      
        '   left outer join tb_produto on (tb_inventario_item.invi_empres' +
        'a = tb_produto.prd_empresa) and (tb_inventario_item.invi_produto' +
        ' = tb_produto.prd_id)'
      'where'
      '   ('
      '      (tb_inventario_item.invi_empresa = :invi_empresa)'
      '   and '
      '      (tb_inventario_item.invi_inventario = :invi_inventario)'
      '   and'
      '      (tb_inventario_item.invi_qtde_calculado > 0)'
      '   )'
      'order by tb_produto.prd_id')
    Left = 718
    Top = 361
    ParamData = <
      item
        Name = 'INVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INVI_INVENTARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryBlocoK_RegK200INVI_PRODUTO: TIntegerField
      FieldName = 'INVI_PRODUTO'
      Origin = 'INVI_PRODUTO'
    end
    object fdqryBlocoK_RegK200INVI_QTDE_CALCULADO: TBCDField
      FieldName = 'INVI_QTDE_CALCULADO'
      Origin = 'INVI_QTDE_CALCULADO'
      Precision = 18
    end
  end
  object fdqryBlocoE_RegE510: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '  tb_nota_fiscal_item.nfi_cfop,'
      '  tb_nota_fiscal_item.nfi_ipi_cst,'
      
        '  sum(coalesce(tb_nota_fiscal_item.nfi_valor_total, 0)) as nfi_v' +
        'alor_total,'
      
        '  sum(coalesce(tb_nota_fiscal_item.nfi_icms_bc, 0)) as nfi_icms_' +
        'bc,'
      
        '  sum(coalesce(tb_nota_fiscal_item.nfi_ipi_valor, 0)) as nfi_ipi' +
        '_valor'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      'where'
      '  (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      'and'
      
        '  (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :data_' +
        'final)'
      'and'
      '  (tb_nota_fiscal_item.nfi_ipi_valor > 0)'
      
        'group by tb_nota_fiscal_item.nfi_cfop, tb_nota_fiscal_item.nfi_i' +
        'pi_cst'
      
        'order by tb_nota_fiscal_item.nfi_cfop, tb_nota_fiscal_item.nfi_i' +
        'pi_cst')
    Left = 1042
    Top = 310
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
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
    object fdqryBlocoE_RegE510NFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryBlocoE_RegE510NFI_IPI_CST: TStringField
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryBlocoE_RegE510NFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryBlocoE_RegE510NFI_ICMS_BC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryBlocoE_RegE510NFI_IPI_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryBlocoC_RegC113: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_natureza_operacao.nop_tipo, '
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      
        '    case tb_natureza_operacao.nop_emitir_receber when '#39'R'#39' then '#39 +
        '0'#39
      
        '                                                 when '#39'E'#39' then '#39 +
        '1'#39
      '    end as Dest_Ind_Oper,'
      
        '    case tb_natureza_operacao.nop_emitir_receber when '#39'R'#39' then '#39 +
        '0'#39
      
        '                                                 when '#39'E'#39' then '#39 +
        '1'#39
      '    end as Dest_Ind_Emit,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_cnpj_cpf'
      '    end as Dest_Cnpj_Cpf,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then coalesce(tb_cliente.cli_regime, '#39#39')'
      
        '                                                         when '#39'F' +
        #39' then coalesce(tb_fornecedor.for_regime, '#39#39')'
      '    end as Dest_Regime,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida'
      'from tb_nota_fiscal_referenciada'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa ' +
        '= tb_nota_fiscal_referenciada.nfr_empresa) and (tb_nota_fiscal.n' +
        'f_id = tb_nota_fiscal_referenciada.nfr_nota_fiscal)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      'where'
      '    (tb_nota_fiscal_referenciada.nfr_empresa = :nfr_empresa)'
      '  and'
      
        '    (tb_nota_fiscal_referenciada.nfr_nota_fiscal = :nfr_nota_fis' +
        'cal)'
      ''
      ''
      '')
    Left = 312
    Top = 115
    ParamData = <
      item
        Name = 'NFR_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'NFR_NOTA_FISCAL'
        ParamType = ptInput
      end>
    object fdqryBlocoC_RegC113NF_ENTRADA_SAIDA: TStringField
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryBlocoC_RegC113NOP_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_TIPO'
      Origin = 'NOP_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryBlocoC_RegC113NOP_EMITIR_RECEBER: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryBlocoC_RegC113NOP_DESTINATARIO_REMETENTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryBlocoC_RegC113DEST_IND_OPER: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_IND_OPER'
      Origin = 'DEST_IND_OPER'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryBlocoC_RegC113DEST_IND_EMIT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_IND_EMIT'
      Origin = 'DEST_IND_EMIT'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryBlocoC_RegC113DEST_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryBlocoC_RegC113DEST_REGIME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_REGIME'
      Origin = 'DEST_REGIME'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryBlocoC_RegC113NF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryBlocoC_RegC113NF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryBlocoC_RegC113NF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryBlocoC_RegC113NF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBlocoC_RegC113NF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryBlocoC_RegC113NFE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqryBlocoC_RegC113NF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryBlocoC_RegC113NF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
  end
  object fdqryBloco1_Reg1920: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select '
      
        '    round(sum(tb_nota_fiscal.nf_valor_total * (cast(:pAliquota a' +
        's numeric(3,2)) / 100)), 2) as valor_a_recolher'
      'from tb_nota_fiscal'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   left outer join tb_forma_pagto on (tb_nota_fiscal.nf_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_nota_fiscal.nf_forma_pagto' +
        ' = tb_forma_pagto.fpg_id)'
      'where'
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      '      (tb_nota_fiscal.nf_modelo in ('#39'55'#39', '#39'01'#39', '#39'1B'#39', '#39'04'#39'))'
      '    and'
      '      ( '
      
        '        (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39') and ((tb' +
        '_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39 +
        '))'
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '    and'
      '      (select'
      '            Count(tb_nota_fiscal_item.nfi_nota_fiscal)'
      '        from tb_nota_fiscal_item'
      '        where'
      '           (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '           and'
      
        '           (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal' +
        '.nf_id)'
      ''
      '      ) > 0'
      '   )'
      '')
    Left = 1042
    Top = 361
    ParamData = <
      item
        Name = 'PALIQUOTA'
        DataType = ftCurrency
        Precision = 4
        NumericScale = 2
        ParamType = ptInput
      end
      item
        Name = 'NF_EMPRESA'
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
    object fdqryBloco1_Reg1920VALOR_A_RECOLHER: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_A_RECOLHER'
      Origin = 'VALOR_A_RECOLHER'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object fdqryLISTA_1601: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select'
      '     tb_sped_fiscal_1601.sfd_empresa,'
      '     tb_sped_fiscal_1601.sfd_sped_fiscal,'
      '     tb_sped_fiscal_1601.sfd_sequencial,'
      '     tb_sped_fiscal_1601.sfd_cod_part_ip,'
      '     tb_sped_fiscal_1601.sfd_cod_part_it,'
      '     tb_sped_fiscal_1601.sfd_tot_vs,'
      '     tb_sped_fiscal_1601.sfd_tot_iss,'
      '     tb_sped_fiscal_1601.sfd_tot_outros,'
      '     (tb_1601_pag.bco_nome_banco) as bco_nome_pag,'
      '     (tb_1601_pag.bco_cnpj) as bco_cnpj_pag,'
      '     (tb_1601_pag.bco_ie) as bco_ie_pag,'
      '     (tb_1601_pag.bco_endereco) as bco_end_pag,'
      '     (tb_1601_pag.bco_numero) as bco_num_pag,'
      '     (tb_1601_pag.bco_complemento) as bco_com_pag,'
      '     (tb_1601_pag.bco_bairro) as bco_bai_pag,'
      '     (tb_cid_pag.cid_codigo_municipio) as bco_cod_mun_pag,'
      '     (tb_1601_int.bco_nome_banco) as bco_nome_int,'
      '     (tb_1601_int.bco_cnpj) as bco_cnpj_int,'
      '     (tb_1601_int.bco_ie) as bco_ie_int,'
      '     (tb_1601_int.bco_endereco) as bco_end_int,'
      '     (tb_1601_int.bco_numero) as bco_num_int,'
      '     (tb_1601_int.bco_complemento) as bco_com_int,'
      '     (tb_1601_int.bco_bairro) as bco_bai_int,'
      '     (tb_cid_int.cid_codigo_municipio) as bco_cod_mun_int'
      'from tb_sped_fiscal_1601'
      
        '   left outer join tb_banco tb_1601_pag on (tb_sped_fiscal_1601.' +
        'sfd_cod_part_ip = tb_1601_pag.bco_codigo_banco)'
      
        '   left outer join tb_banco tb_1601_int on (tb_sped_fiscal_1601.' +
        'sfd_cod_part_it = tb_1601_int.bco_codigo_banco)'
      
        '   left outer join tb_cidade tb_cid_pag on (tb_1601_pag.bco_cida' +
        'de = tb_cid_pag.cid_id)'
      
        '   left outer join tb_cidade tb_cid_int on (tb_1601_int.bco_cida' +
        'de = tb_cid_int.cid_id)'
      'where'
      '   ('
      '      (tb_sped_fiscal_1601.sfd_empresa = :sfd_empresa)'
      '    and'
      '      (tb_sped_fiscal_1601.sfd_sped_fiscal = :sfd_sped_fiscal)'
      '   )'
      'order by tb_sped_fiscal_1601.sfd_sequencial')
    Left = 343
    Top = 310
    ParamData = <
      item
        Name = 'SFD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SFD_SPED_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_1601SFD_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'SFD_SEQUENCIAL'
      Origin = 'SFD_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_1601SFD_COD_PART_IP: TStringField
      DisplayLabel = 'C'#243'd. Pag'
      FieldName = 'SFD_COD_PART_IP'
      Origin = 'SFD_COD_PART_IP'
      Size = 10
    end
    object fdqryLISTA_1601SFD_COD_PART_IT: TStringField
      DisplayLabel = 'C'#243'd. Int'
      FieldName = 'SFD_COD_PART_IT'
      Origin = 'SFD_COD_PART_IT'
      Size = 10
    end
    object fdqryLISTA_1601SFD_TOT_VS: TBCDField
      DisplayLabel = 'Valor Vendas'
      FieldName = 'SFD_TOT_VS'
      Origin = 'SFD_TOT_VS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_1601SFD_TOT_ISS: TBCDField
      DisplayLabel = 'Valor ISS'
      FieldName = 'SFD_TOT_ISS'
      Origin = 'SFD_TOT_ISS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_1601SFD_TOT_OUTROS: TBCDField
      FieldName = 'SFD_TOT_OUTROS'
      Origin = 'SFD_TOT_OUTROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_1601BCO_NOME_PAG: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Institui'#231#227'o que efetuou o pagamento.'
      FieldName = 'BCO_NOME_PAG'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_1601BCO_CNPJ_PAG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_CNPJ_PAG'
      Origin = 'BCO_CNPJ_PAG'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryLISTA_1601BCO_IE_PAG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_IE_PAG'
      Origin = 'BCO_IE'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_1601BCO_END_PAG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_END_PAG'
      Origin = 'BCO_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_1601BCO_NUM_PAG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_NUM_PAG'
      Origin = 'BCO_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_1601BCO_COM_PAG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_COM_PAG'
      Origin = 'BCO_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_1601BCO_BAI_PAG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_BAI_PAG'
      Origin = 'BCO_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_1601BCO_COD_MUN_PAG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_COD_MUN_PAG'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_1601BCO_NOME_INT: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Intermediador da transa'#231#227'o'
      FieldName = 'BCO_NOME_INT'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_1601BCO_CNPJ_INT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_CNPJ_INT'
      Origin = 'BCO_CNPJ_INT'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryLISTA_1601BCO_IE_INT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_IE_INT'
      Origin = 'BCO_IE'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_1601BCO_END_INT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_END_INT'
      Origin = 'BCO_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_1601BCO_NUM_INT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_NUM_INT'
      Origin = 'BCO_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_1601BCO_COM_INT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_COM_INT'
      Origin = 'BCO_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_1601BCO_BAI_INT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_BAI_INT'
      Origin = 'BCO_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_1601BCO_COD_MUN_INT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_COD_MUN_INT'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
  end
  object fdqryTB_1601: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSpedFiscal
    SQL.Strings = (
      'select'
      '     tb_sped_fiscal_1601.sfd_empresa,'
      '     tb_sped_fiscal_1601.sfd_sped_fiscal,'
      '     tb_sped_fiscal_1601.sfd_sequencial,'
      '     tb_sped_fiscal_1601.sfd_cod_part_ip,'
      '     tb_sped_fiscal_1601.sfd_cod_part_it,'
      '     tb_sped_fiscal_1601.sfd_tot_vs,'
      '     tb_sped_fiscal_1601.sfd_tot_iss,'
      '     tb_sped_fiscal_1601.sfd_tot_outros'
      'from tb_sped_fiscal_1601'
      'where'
      '   ('
      '      (tb_sped_fiscal_1601.sfd_empresa = :sfd_empresa)'
      '    and'
      '      (tb_sped_fiscal_1601.sfd_sped_fiscal = :sfd_sped_fiscal)'
      '    and'
      '      (tb_sped_fiscal_1601.sfd_sequencial = :sfd_sequencial)'
      '   )')
    Left = 447
    Top = 310
    ParamData = <
      item
        Name = 'SFD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SFD_SPED_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SFD_SEQUENCIAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_1601SFD_EMPRESA: TIntegerField
      FieldName = 'SFD_EMPRESA'
      Origin = 'SFD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_1601SFD_SPED_FISCAL: TIntegerField
      FieldName = 'SFD_SPED_FISCAL'
      Origin = 'SFD_SPED_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_1601SFD_SEQUENCIAL: TIntegerField
      FieldName = 'SFD_SEQUENCIAL'
      Origin = 'SFD_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_1601SFD_TOT_VS: TBCDField
      FieldName = 'SFD_TOT_VS'
      Origin = 'SFD_TOT_VS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_1601SFD_TOT_ISS: TBCDField
      FieldName = 'SFD_TOT_ISS'
      Origin = 'SFD_TOT_ISS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_1601SFD_TOT_OUTROS: TBCDField
      FieldName = 'SFD_TOT_OUTROS'
      Origin = 'SFD_TOT_OUTROS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_1601SFD_COD_PART_IP: TStringField
      FieldName = 'SFD_COD_PART_IP'
      Origin = 'SFD_COD_PART_IP'
      Size = 10
    end
    object fdqryTB_1601SFD_COD_PART_IT: TStringField
      FieldName = 'SFD_COD_PART_IT'
      Origin = 'SFD_COD_PART_IT'
      Size = 10
    end
  end
  object dsTB_1601: TDataSource
    DataSet = fdqryTB_1601
    Left = 447
    Top = 361
  end
  object dsLISTA_1601: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_1601
    Left = 343
    Top = 361
  end
end
