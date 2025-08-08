object DMConferePedidoTablet: TDMConferePedidoTablet
  OldCreateOrder = False
  Height = 382
  Width = 803
  object fdqryLISTA_RECEPCAO_PEDIDO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_recepcao_pedido_item.repi_empresa,'
      '    tb_recepcao_pedido_item.repi_vendedor,'
      '    tb_recepcao_pedido_item.repi_recepcao_pedido,'
      '    tb_recepcao_pedido_item.repi_sequencia,'
      '    tb_recepcao_pedido_item.repi_produto,'
      '    tb_recepcao_pedido_item.repi_quantidade,'
      '    tb_recepcao_pedido_item.repi_qtde_vendida,'
      '    tb_recepcao_pedido_item.repi_status,'
      '    tb_recepcao_pedido_item.repi_valor_unitario,'
      '    tb_produto.prd_descricao'
      'from tb_recepcao_pedido_item'
      
        '   left outer join tb_produto on (tb_recepcao_pedido_item.repi_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_recepcao_pedido_item.re' +
        'pi_produto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_recepcao_pedido_item.repi_empresa = :repi_empresa)'
      '   and '
      '      (tb_recepcao_pedido_item.repi_vendedor = :repi_vendedor)'
      '   and '
      
        '      (tb_recepcao_pedido_item.repi_recepcao_pedido = :repi_rece' +
        'pcao_pedido)'
      '   and '
      '      (tb_recepcao_pedido_item.repi_status <> '#39'AT'#39')'
      '     )'
      'order by tb_recepcao_pedido_item.repi_sequencia desc')
    Left = 259
    Top = 210
    ParamData = <
      item
        Name = 'REPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REPI_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'REPI_RECEPCAO_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_EMPRESA: TIntegerField
      FieldName = 'REPI_EMPRESA'
      Origin = 'REPI_EMPRESA'
      Required = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VENDEDOR: TIntegerField
      FieldName = 'REPI_VENDEDOR'
      Origin = 'REPI_VENDEDOR'
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_RECEPCAO_PEDIDO: TIntegerField
      FieldName = 'REPI_RECEPCAO_PEDIDO'
      Origin = 'REPI_RECEPCAO_PEDIDO'
      Required = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'REPI_SEQUENCIA'
      Origin = 'REPI_SEQUENCIA'
      Required = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'REPI_PRODUTO'
      Origin = 'REPI_PRODUTO'
    end
    object fdmtbLISTA_RECEPCAO_PEDIDO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o '
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE: TBCDField
      DisplayLabel = 'Qtde Pedida'
      FieldName = 'REPI_QUANTIDADE'
      Origin = 'REPI_QUANTIDADE'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Pre'#231'o Unit'#225'rio'
      FieldName = 'REPI_VALOR_UNITARIO'
      Origin = 'REPI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_QTDE_VENDIDA: TBCDField
      DisplayLabel = 'Qtde Vendida'
      FieldName = 'REPI_QTDE_VENDIDA'
      Origin = 'REPI_QTDE_VENDIDA'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Precision = 18
    end
    object fdmtbLISTA_RECEPCAO_PEDIDO_ITEMREPI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REPI_STATUS'
      Origin = 'REPI_STATUS'
      Size = 2
    end
  end
  object dsLISTA_RECEPCAO_PEDIDO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RECEPCAO_PEDIDO_ITEM
    Left = 259
    Top = 258
  end
  object fdqryLISTA_RECEPCAO_PEDIDO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_recepcao_pedido.recp_empresa,'
      '    tb_recepcao_pedido.recp_id,'
      '    tb_recepcao_pedido.recp_cliente,'
      '    tb_recepcao_pedido.recp_desconto,'
      '    tb_recepcao_pedido.recp_acrescimo,'
      '    tb_recepcao_pedido.recp_status,'
      '    tb_recepcao_pedido.recp_total_venda,'
      '    tb_recepcao_pedido.recp_sub_total,'
      '    tb_recepcao_pedido.recp_volume,'
      '    tb_recepcao_pedido.recp_dt_emissao,'
      '    tb_recepcao_pedido.recp_dt_lancamento,'
      '    tb_recepcao_pedido.recp_ajuste,'
      '    tb_recepcao_pedido.recp_vendedor,'
      '    tb_recepcao_pedido.recp_impresso,'
      '    tb_recepcao_pedido.recp_dt_impressao,'
      '    tb_recepcao_pedido.recp_forma_pagto,'
      '    tb_recepcao_pedido.recp_desconto_perc,'
      '    tb_recepcao_pedido.recp_venda_especial,'
      '    tb_recepcao_pedido.recp_observacao,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_forma_pagto.fpg_id,'
      '    tb_cliente.cli_id,'
      '    tb_vendedor.vdr_id'
      'from tb_recepcao_pedido'
      
        '   left outer join tb_vendedor on (tb_recepcao_pedido.recp_vende' +
        'dor = tb_vendedor.vdr_id) and (tb_recepcao_pedido.recp_empresa =' +
        ' tb_vendedor.vdr_empresa)'
      
        '   left outer join tb_cliente on (tb_recepcao_pedido.recp_client' +
        'e = tb_cliente.cli_id) and (tb_recepcao_pedido.recp_empresa = tb' +
        '_cliente.cli_empresa)'
      
        '   left outer join tb_forma_pagto on (tb_recepcao_pedido.recp_fo' +
        'rma_pagto = tb_forma_pagto.fpg_id) and (tb_recepcao_pedido.recp_' +
        'empresa = tb_forma_pagto.fpg_empresa)'
      'where '
      '   ('
      '      (tb_recepcao_pedido.recp_empresa = :recp_empresa)'
      '   )'
      'order by tb_recepcao_pedido.recp_id desc')
    Left = 264
    Top = 48
    ParamData = <
      item
        Name = 'RECP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_RECEPCAO_PEDIDORECP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'RECP_EMPRESA'
      Origin = 'RECP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RECP_ID'
      Origin = 'RECP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDOCLI_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo do Cliente'
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'RECP_CLIENTE'
      Origin = 'RECP_CLIENTE'
    end
    object fdqryLISTA_RECEPCAO_PEDIDOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social do Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'RECP_DESCONTO'
      Origin = 'RECP_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'RECP_ACRESCIMO'
      Origin = 'RECP_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'RECP_STATUS'
      Origin = 'RECP_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_TOTAL_VENDA: TBCDField
      DisplayLabel = 'Total da Venda'
      FieldName = 'RECP_TOTAL_VENDA'
      Origin = 'RECP_TOTAL_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub-Total'
      FieldName = 'RECP_SUB_TOTAL'
      Origin = 'RECP_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_VOLUME: TBCDField
      DisplayLabel = 'Volume'
      FieldName = 'RECP_VOLUME'
      Origin = 'RECP_VOLUME'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_DT_EMISSAO: TDateField
      DisplayLabel = 'Data de Emiss'#227'o'
      FieldName = 'RECP_DT_EMISSAO'
      Origin = 'RECP_DT_EMISSAO'
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data de Lan'#231'amento'
      FieldName = 'RECP_DT_LANCAMENTO'
      Origin = 'RECP_DT_LANCAMENTO'
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'RECP_AJUSTE'
      Origin = 'RECP_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'RECP_VENDEDOR'
      Origin = 'RECP_VENDEDOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDOVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_IMPRESSO: TStringField
      DisplayLabel = 'Data de Impress'#227'o'
      FieldName = 'RECP_IMPRESSO'
      Origin = 'RECP_IMPRESSO'
      Size = 1
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma de Pagamento'
      FieldName = 'RECP_FORMA_PAGTO'
      Origin = 'RECP_FORMA_PAGTO'
    end
    object fdqryLISTA_RECEPCAO_PEDIDOFPG_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo da Forma de Pagamento'
      FieldName = 'FPG_ID'
      Origin = 'FPG_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDOFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma de Pagamento'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_DESCONTO_PERC: TBCDField
      DisplayLabel = 'Percentual Desconto'
      FieldName = 'RECP_DESCONTO_PERC'
      Origin = 'RECP_DESCONTO_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_VENDA_ESPECIAL: TIntegerField
      DisplayLabel = 'Venda Especial'
      FieldName = 'RECP_VENDA_ESPECIAL'
      Origin = 'RECP_VENDA_ESPECIAL'
    end
    object fdqryLISTA_RECEPCAO_PEDIDOVDR_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Vendedor'
      FieldName = 'VDR_ID'
      Origin = 'VDR_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'RECP_OBSERVACAO'
      Origin = 'RECP_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_DT_IMPRESSAO: TSQLTimeStampField
      FieldName = 'RECP_DT_IMPRESSAO'
      Origin = 'RECP_DT_IMPRESSAO'
    end
  end
  object dtsLISTA_RECEPCAO_PEDIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RECEPCAO_PEDIDO
    Left = 264
    Top = 104
  end
  object fdtransConferePedidoTablet: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 24
  end
  object Print: TRDprint
    ImpressoraPersonalizada.NomeImpressora = 'Modelo Personalizado - (Epson)'
    ImpressoraPersonalizada.AvancaOitavos = '27 48'
    ImpressoraPersonalizada.AvancaSextos = '27 50'
    ImpressoraPersonalizada.SaltoPagina = '12'
    ImpressoraPersonalizada.TamanhoPagina = '27 67 66'
    ImpressoraPersonalizada.Negrito = '27 69'
    ImpressoraPersonalizada.Italico = '27 52'
    ImpressoraPersonalizada.Sublinhado = '27 45 49'
    ImpressoraPersonalizada.Expandido = '27 14'
    ImpressoraPersonalizada.Normal10 = '18 27 80'
    ImpressoraPersonalizada.Comprimir12 = '18 27 77'
    ImpressoraPersonalizada.Comprimir17 = '27 80 27 15'
    ImpressoraPersonalizada.Comprimir20 = '27 77 27 15'
    ImpressoraPersonalizada.Reset = '27 80 18 20 27 53 27 70 27 45 48'
    ImpressoraPersonalizada.Inicializar = '27 64'
    OpcoesPreview.PaginaZebrada = True
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Visualiza'#231#227'o de Venda - PDV'
    OpcoesPreview.PreviewZoom = -1
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = True
    OpcoesPreview.BotaoSetup = Ativo
    OpcoesPreview.BotaoImprimir = Ativo
    OpcoesPreview.BotaoGravar = Ativo
    OpcoesPreview.BotaoLer = Ativo
    OpcoesPreview.BotaoProcurar = Ativo
    OpcoesPreview.BotaoPDF = Ativo
    OpcoesPreview.BotaoEMAIL = Ativo
    Margens.Left = 10
    Margens.Right = 10
    Margens.Top = 10
    Margens.Bottom = 10
    Autor = Deltress
    RegistroUsuario.NomeRegistro = 'PARMASOFT LTDA'
    RegistroUsuario.SerieProduto = 'SITE-0314/02017'
    RegistroUsuario.AutorizacaoKey = '5HU0-12W2-U4HH-XZSX-FGI3'
    About = 'RDprint 5.0 - Registrado'
    Acentuacao = Transliterate
    CaptionSetup = 'Ticket Venda'
    TitulodoRelatorio = 'Ticket Venda'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Bobina
    Mapeamento.Strings = (
      '//--- Grafico Compativel com Windows/USB ---//'
      '//'
      'GRAFICO=GRAFICO'
      'HP=GRAFICO'
      'DESKJET=GRAFICO'
      'LASERJET=GRAFICO'
      'INKJET=GRAFICO'
      'STYLUS=GRAFICO'
      'EPL=GRAFICO'
      'USB=GRAFICO'
      '//'
      '//--- Linha Epson Matricial 9 e 24 agulhas ---//'
      '//'
      'EPSON=EPSON'
      'GENERIC=EPSON'
      'TEXT=EPSON'
      'LX-300=EPSON'
      'LX-810=EPSON'
      'FX-2170=EPSON'
      'FX-1170=EPSON'
      'LQ-1170=EPSON'
      'LQ-2170=EPSON'
      'OKIDATA=EPSON'
      '//'
      '//--- Rima e Emilia ---//'
      '//'
      'RIMA=RIMA'
      'EMILIA=RIMA'
      '//'
      '//--- Linha HP/Xerox padr'#227'o PCL ---//'
      '//'
      'PCL=HP'
      '//'
      '//--- Impressoras 40 Colunas ---//'
      '//'
      'DARUMA=MODELO'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 1
    TamanhoQteColunas = 58
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S20cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    Left = 72
    Top = 96
  end
end
