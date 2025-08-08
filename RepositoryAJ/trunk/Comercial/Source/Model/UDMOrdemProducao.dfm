object DMOrdemProducao: TDMOrdemProducao
  OldCreateOrder = False
  Height = 502
  Width = 794
  object fdtrnsOrdemProducao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object dsLISTA_ORDEM_PRODUCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORDEM_PRODUCAO
    Left = 104
    Top = 176
  end
  object fdqryLISTA_ORDEM_PRODUCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao_item.opi_empresa,'
      '    tb_ordem_producao_item.opi_ordem_producao,'
      '    tb_ordem_producao_item.opi_sequencia,'
      '    tb_ordem_producao_item.opi_quantidade,'
      '    tb_ordem_producao_item.opi_dt_emissao,'
      '    tb_ordem_producao_item.opi_colaborador,'
      '    tb_ordem_producao_item.opi_valor_unitario,'
      '    tb_ordem_producao_item.opi_valor_total,'
      '    tb_ordem_producao_item.opi_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_ordem_producao_item.opi_unidade,'
      '    tb_ordem_producao_item.opi_tipo_produto,'
      '    tb_colaborador.col_nome'
      'from tb_ordem_producao_item'
      
        '   left outer join tb_produto on (tb_ordem_producao_item.opi_emp' +
        'resa = tb_produto.prd_empresa) and (tb_ordem_producao_item.opi_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao_item.opi' +
        '_empresa = tb_colaborador.col_empresa) and (tb_ordem_producao_it' +
        'em.opi_colaborador = tb_colaborador.col_id)'
      'where'
      '   ( '
      '      (tb_ordem_producao_item.opi_empresa = :opi_empresa)'
      '   and '
      
        '      (tb_ordem_producao_item.opi_ordem_producao = :opi_ordem_pr' +
        'oducao)'
      '   )')
    Left = 104
    Top = 256
    ParamData = <
      item
        Name = 'OPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPI_ORDEM_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField
      FieldName = 'OPI_EMPRESA'
      Origin = 'OPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField
      DisplayLabel = 'Ordem Produ'#231#227'o'
      FieldName = 'OPI_ORDEM_PRODUCAO'
      Origin = 'OPI_ORDEM_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'OPI_SEQUENCIA'
      Origin = 'OPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OPI_QUANTIDADE'
      Origin = 'OPI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OPI_DT_EMISSAO'
      Origin = 'OPI_DT_EMISSAO'
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'OPI_COLABORADOR'
      Origin = 'OPI_COLABORADOR'
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'OPI_VALOR_UNITARIO'
      Origin = 'OPI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OPI_VALOR_TOTAL'
      Origin = 'OPI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OPI_PRODUTO'
      Origin = 'OPI_PRODUTO'
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 4
      FieldName = 'OPI_UNIDADE'
      Origin = 'OPI_UNIDADE'
      Size = 4
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'OPI_TIPO_PRODUTO'
      Origin = 'OPI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Colaborador'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_ORDEM_PRODUCAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORDEM_PRODUCAO_ITEM
    Left = 104
    Top = 312
  end
  object rdprtOrdemProducao: TRDprint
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
    OpcoesPreview.Remalina = True
    OpcoesPreview.CaptionPreview = 'Rdprint Preview'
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
    RegistroUsuario.SerieProduto = 'SITE-0216/02017'
    RegistroUsuario.AutorizacaoKey = '5HU0-11WS-U4HH-XZSX-FGI3'
    About = 'RDprint 6.0 - Registrado'
    Acentuacao = Transliterate
    CaptionSetup = 'Rdprint Setup'
    TitulodoRelatorio = 'Gerado por RDprint'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Grafico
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
      'DARUMA=BOBINA'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 66
    TamanhoQteColunas = 96
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprtOrdemProducaoNewPage
    Left = 200
    Top = 24
  end
  object fdqryTB_ORDEM_PRODUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao.op_empresa,'
      '    tb_ordem_producao.op_id,'
      '    tb_ordem_producao.op_nr_controle,'
      '    tb_ordem_producao.op_produto,'
      '    tb_ordem_producao.op_descricao,'
      '    tb_ordem_producao.op_dt_emissao,'
      '    tb_ordem_producao.op_quantidade,'
      '    tb_ordem_producao.op_status,'
      '    tb_ordem_producao.op_origem,'
      '    tb_ordem_producao.op_id_origem,'
      '    tb_ordem_producao.op_usuario,'
      '    tb_ordem_producao.op_colaborador,'
      '    tb_ordem_producao.op_dt_lancamento,'
      '    tb_ordem_producao.op_dt_producao,'
      '    tb_ordem_producao.op_tipo_produto,'
      '    tb_ordem_producao.op_unidade,'
      '    tb_ordem_producao.op_observacao'
      'from tb_ordem_producao'
      'where '
      '   ('
      '      (tb_ordem_producao.op_empresa = :op_empresa)'
      '      and'
      '      (tb_ordem_producao.op_id = :op_id)'
      '   )')
    Left = 309
    Top = 112
    ParamData = <
      item
        Name = 'OP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField
      FieldName = 'OP_EMPRESA'
      Origin = 'OP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PRODUCAOOP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'OP_ID'
      Origin = 'OP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OP_PRODUTO'
      Origin = 'OP_PRODUTO'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OP_DT_EMISSAO'
      Origin = 'OP_DT_EMISSAO'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OP_QUANTIDADE'
      Origin = 'OP_QUANTIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_PRODUCAOOP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'OP_STATUS'
      Origin = 'OP_STATUS'
      Size = 1
    end
    object fdqryTB_ORDEM_PRODUCAOOP_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'OP_ORIGEM'
      Origin = 'OP_ORIGEM'
      Size = 10
    end
    object fdqryTB_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'OP_ID_ORIGEM'
      Origin = 'OP_ID_ORIGEM'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'OP_USUARIO'
      Origin = 'OP_USUARIO'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'OP_COLABORADOR'
      Origin = 'OP_COLABORADOR'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora Lan'#231'amento'
      FieldName = 'OP_DT_LANCAMENTO'
      Origin = 'OP_DT_LANCAMENTO'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField
      DisplayLabel = 'Dt. Produ'#231#227'o'
      FieldName = 'OP_DT_PRODUCAO'
      Origin = 'OP_DT_PRODUCAO'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'OP_TIPO_PRODUTO'
      Origin = 'OP_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_ORDEM_PRODUCAOOP_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'OP_UNIDADE'
      Origin = 'OP_UNIDADE'
      Size = 3
    end
    object fdqryTB_ORDEM_PRODUCAOOP_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OP_OBSERVACAO'
      Origin = 'OP_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_ORDEM_PRODUCAOOP_NR_CONTROLE: TStringField
      Alignment = taCenter
      DisplayLabel = 'Nr. Controle'
      FieldName = 'OP_NR_CONTROLE'
      Origin = 'OP_NR_CONTROLE'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'OP_DESCRICAO'
      Origin = 'OP_DESCRICAO'
      Size = 100
    end
  end
  object dsTB_ORDEM_PRODUCAO: TDataSource
    DataSet = fdqryTB_ORDEM_PRODUCAO
    Left = 312
    Top = 184
  end
  object fdqryLISTA_ORDEM_PRODUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao.op_empresa,'
      '    tb_ordem_producao.op_id,'
      '    tb_ordem_producao.op_nr_controle,'
      '    tb_ordem_producao.op_produto,'
      
        '    coalesce(tb_ordem_producao.op_descricao, tb_produto.prd_desc' +
        'ricao) as op_descricao,'
      '    tb_ordem_producao.op_dt_emissao,'
      '    tb_ordem_producao.op_quantidade,'
      '    tb_ordem_producao.op_status,'
      '    tb_ordem_producao.op_origem,'
      '    tb_ordem_producao.op_id_origem,'
      '    tb_ordem_producao.op_usuario,'
      '    tb_ordem_producao.op_colaborador,'
      '    tb_ordem_producao.op_dt_lancamento,'
      '    tb_ordem_producao.op_dt_producao,'
      '    tb_colaborador.col_nome,'
      '    tb_produto.prd_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_ordem_producao'
      
        '   left outer join tb_produto on (tb_ordem_producao.op_empresa =' +
        ' tb_produto.prd_empresa) and (tb_ordem_producao.op_produto = tb_' +
        'produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao.op_empre' +
        'sa = tb_colaborador.col_empresa) and (tb_ordem_producao.op_colab' +
        'orador = tb_colaborador.col_id)'
      
        '   left outer join tb_usuario on (tb_ordem_producao.op_usuario =' +
        ' tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_ordem_producao.op_empresa = :op_empresa)'
      '    and '
      '      (tb_ordem_producao.op_status in ('#39'A'#39', '#39'E'#39'))'
      '   )'
      'order by tb_ordem_producao.op_id desc')
    Left = 104
    Top = 112
    ParamData = <
      item
        Name = 'OP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField
      FieldName = 'OP_EMPRESA'
      Origin = 'OP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'OP_ID'
      Origin = 'OP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OP_PRODUTO'
      Origin = 'OP_PRODUTO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OP_DT_EMISSAO'
      Origin = 'OP_DT_EMISSAO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OP_QUANTIDADE'
      Origin = 'OP_QUANTIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'OP_STATUS'
      Origin = 'OP_STATUS'
      Size = 1
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'OP_ORIGEM'
      Origin = 'OP_ORIGEM'
      Size = 10
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'OP_ID_ORIGEM'
      Origin = 'OP_ID_ORIGEM'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'OP_COLABORADOR'
      Origin = 'OP_COLABORADOR'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora Lan'#231'amento'
      FieldName = 'OP_DT_LANCAMENTO'
      Origin = 'OP_DT_LANCAMENTO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField
      DisplayLabel = 'Dt. Produ'#231#227'o'
      FieldName = 'OP_DT_PRODUCAO'
      Origin = 'OP_DT_PRODUCAO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Respons'#225'vel'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_PRODUCAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'OP_USUARIO'
      Origin = 'OP_USUARIO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_NR_CONTROLE: TStringField
      Alignment = taCenter
      DisplayLabel = 'Nr. Controle'
      FieldName = 'OP_NR_CONTROLE'
      Origin = 'OP_NR_CONTROLE'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'OP_DESCRICAO'
      Origin = 'OP_DESCRICAO'
      Size = 100
    end
  end
  object fdqryTB_ORDEM_PRODUCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao_item.opi_empresa,'
      '    tb_ordem_producao_item.opi_ordem_producao,'
      '    tb_ordem_producao_item.opi_sequencia,'
      '    tb_ordem_producao_item.opi_quantidade,'
      '    tb_ordem_producao_item.opi_dt_emissao,'
      '    tb_ordem_producao_item.opi_colaborador,'
      '    tb_ordem_producao_item.opi_valor_unitario,'
      '    tb_ordem_producao_item.opi_valor_total,'
      '    tb_ordem_producao_item.opi_produto,    '
      '    tb_ordem_producao_item.opi_unidade,'
      '    tb_ordem_producao_item.opi_tipo_produto'
      'from tb_ordem_producao_item'
      'where '
      '   ('
      '      (tb_ordem_producao_item.opi_empresa = :opi_empresa)'
      '   and '
      
        '      (tb_ordem_producao_item.opi_ordem_producao = :opi_ordem_pr' +
        'oducao)'
      '   and '
      '      (tb_ordem_producao_item.opi_sequencia = :opi_sequencia)'
      '   )')
    Left = 312
    Top = 256
    ParamData = <
      item
        Name = 'OPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPI_ORDEM_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OPI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField
      FieldName = 'OPI_EMPRESA'
      Origin = 'OPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField
      DisplayLabel = 'Ordem Produ'#231#227'o'
      FieldName = 'OPI_ORDEM_PRODUCAO'
      Origin = 'OPI_ORDEM_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'OPI_SEQUENCIA'
      Origin = 'OPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OPI_QUANTIDADE'
      Origin = 'OPI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OPI_DT_EMISSAO'
      Origin = 'OPI_DT_EMISSAO'
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'OPI_COLABORADOR'
      Origin = 'OPI_COLABORADOR'
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'OPI_VALOR_UNITARIO'
      Origin = 'OPI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OPI_VALOR_TOTAL'
      Origin = 'OPI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OPI_PRODUTO'
      Origin = 'OPI_PRODUTO'
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 4
      FieldName = 'OPI_UNIDADE'
      Origin = 'OPI_UNIDADE'
      Size = 4
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'OPI_TIPO_PRODUTO'
      Origin = 'OPI_TIPO_PRODUTO'
      Size = 1
    end
  end
  object dsTB_ORDEM_PRODUCAO_ITEM: TDataSource
    DataSet = fdqryTB_ORDEM_PRODUCAO_ITEM
    Left = 312
    Top = 312
  end
  object fdqryIMPRIMIR_ORDEM_PRODUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao.op_empresa,'
      '    tb_ordem_producao.op_id,'
      '    tb_ordem_producao.op_produto,'
      '    tb_ordem_producao.op_dt_emissao,'
      '    tb_ordem_producao.op_quantidade,'
      '    tb_ordem_producao.op_status,'
      '    tb_ordem_producao.op_origem,'
      '    tb_ordem_producao.op_id_origem,'
      '    tb_ordem_producao.op_usuario,'
      '    tb_ordem_producao.op_colaborador,'
      '    tb_ordem_producao.op_dt_lancamento,'
      '    tb_ordem_producao.op_dt_producao,'
      '    tb_ordem_producao.op_unidade,'
      
        '    case tb_ordem_producao.op_tipo_produto when '#39'P'#39' then '#39'PROD.A' +
        'CABADO'#39
      
        '                                           when '#39'S'#39' then '#39'SERVIC' +
        'O'#39
      
        '                                           when '#39'M'#39' then '#39'MAT.PR' +
        'IMA'#39
      '    end as tipo_produto,'
      '    tb_ordem_producao.op_observacao,'
      '    tb_colaborador.col_nome,'
      
        '    coalesce(tb_ordem_producao.op_descricao, tb_produto.prd_desc' +
        'ricao) as prd_desricao,'
      '    tb_usuario.usu_nome'
      'from tb_ordem_producao'
      
        '   left outer join tb_produto on (tb_ordem_producao.op_empresa =' +
        ' tb_produto.prd_empresa) and (tb_ordem_producao.op_produto = tb_' +
        'produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao.op_empre' +
        'sa = tb_colaborador.col_empresa) and (tb_ordem_producao.op_colab' +
        'orador = tb_colaborador.col_id)'
      
        '   left outer join tb_usuario on (tb_ordem_producao.op_usuario =' +
        ' tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_ordem_producao.op_empresa = :op_empresa)'
      '    and'
      '      (tb_ordem_producao.op_origem = :op_origem)'
      '    and'
      '      (tb_ordem_producao.op_id_origem = :op_id_origem)'
      '   )')
    Left = 536
    Top = 112
    ParamData = <
      item
        Name = 'OP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OP_ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'OP_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField
      FieldName = 'OP_EMPRESA'
      Origin = 'OP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID: TIntegerField
      FieldName = 'OP_ID'
      Origin = 'OP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField
      FieldName = 'OP_PRODUTO'
      Origin = 'OP_PRODUTO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField
      FieldName = 'OP_DT_EMISSAO'
      Origin = 'OP_DT_EMISSAO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField
      FieldName = 'OP_QUANTIDADE'
      Origin = 'OP_QUANTIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_STATUS: TStringField
      FieldName = 'OP_STATUS'
      Origin = 'OP_STATUS'
      Size = 1
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ORIGEM: TStringField
      FieldName = 'OP_ORIGEM'
      Origin = 'OP_ORIGEM'
      Size = 10
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField
      FieldName = 'OP_ID_ORIGEM'
      Origin = 'OP_ID_ORIGEM'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_USUARIO: TIntegerField
      FieldName = 'OP_USUARIO'
      Origin = 'OP_USUARIO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField
      FieldName = 'OP_COLABORADOR'
      Origin = 'OP_COLABORADOR'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'OP_DT_LANCAMENTO'
      Origin = 'OP_DT_LANCAMENTO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField
      FieldName = 'OP_DT_PRODUCAO'
      Origin = 'OP_DT_PRODUCAO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      DisplayWidth = 4
      FieldName = 'OP_UNIDADE'
      Origin = 'OP_UNIDADE'
      Size = 4
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OP_OBSERVACAO'
      Origin = 'OP_OBSERVACAO'
      Size = 2000
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOTIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TIPO_PRODUTO'
      Origin = 'TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 12
    end
  end
  object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao_item.opi_empresa,'
      '    tb_ordem_producao_item.opi_ordem_producao,'
      '    tb_ordem_producao_item.opi_sequencia,'
      '    tb_ordem_producao_item.opi_quantidade,'
      '    tb_ordem_producao_item.opi_dt_emissao,'
      '    tb_ordem_producao_item.opi_colaborador,'
      '    tb_ordem_producao_item.opi_valor_unitario,'
      '    tb_ordem_producao_item.opi_valor_total,'
      '    tb_ordem_producao_item.opi_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_ordem_producao_item.opi_unidade,'
      '    tb_ordem_producao_item.opi_tipo_produto,'
      '    tb_colaborador.col_nome'
      'from tb_ordem_producao_item'
      
        '   left outer join tb_produto on (tb_ordem_producao_item.opi_emp' +
        'resa = tb_produto.prd_empresa) and (tb_ordem_producao_item.opi_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao_item.opi' +
        '_empresa = tb_colaborador.col_empresa) and (tb_ordem_producao_it' +
        'em.opi_colaborador = tb_colaborador.col_id)'
      'where'
      '   ( '
      '      (tb_ordem_producao_item.opi_empresa = :opi_empresa)'
      '   and '
      
        '      (tb_ordem_producao_item.opi_ordem_producao = :opi_ordem_pr' +
        'oducao)'
      '   )')
    Left = 536
    Top = 184
    ParamData = <
      item
        Name = 'OPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPI_ORDEM_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField
      FieldName = 'OPI_EMPRESA'
      Origin = 'OPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField
      FieldName = 'OPI_ORDEM_PRODUCAO'
      Origin = 'OPI_ORDEM_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField
      FieldName = 'OPI_SEQUENCIA'
      Origin = 'OPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField
      FieldName = 'OPI_QUANTIDADE'
      Origin = 'OPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField
      FieldName = 'OPI_DT_EMISSAO'
      Origin = 'OPI_DT_EMISSAO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField
      FieldName = 'OPI_COLABORADOR'
      Origin = 'OPI_COLABORADOR'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField
      FieldName = 'OPI_VALOR_UNITARIO'
      Origin = 'OPI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField
      FieldName = 'OPI_VALOR_TOTAL'
      Origin = 'OPI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField
      FieldName = 'OPI_PRODUTO'
      Origin = 'OPI_PRODUTO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField
      DisplayWidth = 4
      FieldName = 'OPI_UNIDADE'
      Origin = 'OPI_UNIDADE'
      Size = 3
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField
      FieldName = 'OPI_TIPO_PRODUTO'
      Origin = 'OPI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
end
