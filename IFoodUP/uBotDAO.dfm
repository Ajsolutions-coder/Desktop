object BotDAO: TBotDAO
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 444
  Width = 944
  object CN: TFDConnection
    Params.Strings = (
      'Database=C:\UpSystem\Dados\DADOSFIELGAS.FDB'
      'User_Name=sysdba'
      'Password=masterkey'
      'DriverID=FB')
    LoginPrompt = False
    Transaction = TR
    Left = 56
    Top = 32
  end
  object qry_verificaListaNegra: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 55
    Top = 104
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 191
    Top = 33
  end
  object qry_registrarCardapio: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 55
    Top = 160
  end
  object qry_mostrarCardapio: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 55
    Top = 216
  end
  object qry_registrarEndereco: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 191
    Top = 160
  end
  object qry_mostrarEndereco: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 191
    Top = 216
  end
  object qry_pizza: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_pizza')
    Left = 321
    Top = 160
    object qry_pizzaPIZZA_ID: TIntegerField
      FieldName = 'PIZZA_ID'
      Origin = 'PIZZA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qry_pizzaPIZZA_ID_MENU: TIntegerField
      FieldName = 'PIZZA_ID_MENU'
      Origin = 'PIZZA_ID_MENU'
    end
    object qry_pizzaPIZZA_DESCRICAO: TStringField
      FieldName = 'PIZZA_DESCRICAO'
      Origin = 'PIZZA_DESCRICAO'
      Size = 50
    end
    object qry_pizzaPIZZA_VALORGRANDE: TSingleField
      FieldName = 'PIZZA_VALORGRANDE'
      Origin = 'PIZZA_VALORGRANDE'
      currency = True
    end
    object qry_pizzaPIZZA_VALORMEDIA: TSingleField
      FieldName = 'PIZZA_VALORMEDIA'
      Origin = 'PIZZA_VALORMEDIA'
    end
    object qry_pizzaSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Size = 1
    end
  end
  object qry_bebida: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_bebida')
    Left = 447
    Top = 160
    object qry_bebidaBEBIDA_ID: TIntegerField
      FieldName = 'BEBIDA_ID'
      Origin = 'BEBIDA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qry_bebidaBEBIDA_ID_MENU: TIntegerField
      FieldName = 'BEBIDA_ID_MENU'
      Origin = 'BEBIDA_ID_MENU'
    end
    object qry_bebidaBEBIDA_DESCRICAO: TStringField
      FieldName = 'BEBIDA_DESCRICAO'
      Origin = 'BEBIDA_DESCRICAO'
      Size = 50
    end
    object qry_bebidaBEBIDA_VALOR: TSingleField
      FieldName = 'BEBIDA_VALOR'
      Origin = 'BEBIDA_VALOR'
      currency = True
    end
    object qry_bebidaSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Size = 1
    end
  end
  object ds_bebida: TDataSource
    DataSet = qry_bebida
    Left = 448
    Top = 216
  end
  object ds_pizza: TDataSource
    DataSet = qry_pizza
    Left = 322
    Top = 216
  end
  object qry_listaMenuPizza: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 55
    Top = 304
  end
  object qry_listaOpcoesPizza: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 191
    Top = 304
  end
  object qry_insereItemPedido: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 319
    Top = 304
  end
  object qry_consultaPedido: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 55
    Top = 384
  end
  object qry_novoPedido: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 191
    Top = 384
  end
  object qry_removerItemPedido: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 319
    Top = 384
  end
  object qry_atualizaPedido: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 744
    Top = 384
  end
  object qry_somatorioPizzaGrande: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 451
    Top = 384
  end
  object qry_somatorioPizzaMedia: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 596
    Top = 384
  end
  object qry_retornaValor: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 591
    Top = 304
  end
  object qry_retornaCamposItemPedido: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 447
    Top = 304
  end
  object qry_atualizaCamposItemPedido: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 590
    Top = 224
  end
  object qry_listaOpcoesBebidas: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_agenda as a join tbl_cliente as b'
      'on a.id_cliente = b.id')
    Left = 599
    Top = 184
  end
  object qry_listaMenuBebida: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_listaNegra')
    Left = 743
    Top = 160
  end
  object qry_blackList: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_listaNegra')
    Left = 743
    Top = 224
    object qry_blackListLISTANEGRA_ID: TIntegerField
      FieldName = 'LISTANEGRA_ID'
      Origin = 'LISTANEGRA_ID'
    end
    object qry_blackListLISTANEGRA_FONE: TStringField
      FieldName = 'LISTANEGRA_FONE'
      Origin = 'LISTANEGRA_FONE'
    end
  end
  object ds_blackList: TDataSource
    DataSet = qry_blackList
    Left = 744
    Top = 304
  end
  object qry_pedidos: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'SELECT * FROM tbl_pedido ORDER BY pedido_id DESC')
    Left = 847
    Top = 160
    object qry_pedidosPEDIDO_ID: TIntegerField
      FieldName = 'PEDIDO_ID'
      Origin = 'PEDIDO_ID'
    end
    object qry_pedidosPEDIDO_CLIENTE_FONE: TStringField
      FieldName = 'PEDIDO_CLIENTE_FONE'
      Origin = 'PEDIDO_CLIENTE_FONE'
    end
    object qry_pedidosPEDIDO_STATUS: TStringField
      FieldName = 'PEDIDO_STATUS'
      Origin = 'PEDIDO_STATUS'
    end
    object qry_pedidosPEDIDO_FORMA_PGT: TStringField
      FieldName = 'PEDIDO_FORMA_PGT'
      Origin = 'PEDIDO_FORMA_PGT'
    end
    object qry_pedidosPEDIDO_VALOR_TOTAL: TSingleField
      FieldName = 'PEDIDO_VALOR_TOTAL'
      Origin = 'PEDIDO_VALOR_TOTAL'
      currency = True
    end
    object qry_pedidosPEDIDO_DATA: TSQLTimeStampField
      FieldName = 'PEDIDO_DATA'
      Origin = 'PEDIDO_DATA'
    end
    object qry_pedidosPEDIDO_OBS: TStringField
      FieldName = 'PEDIDO_OBS'
      Origin = 'PEDIDO_OBS'
      Size = 250
    end
    object qry_pedidosPEDIDO_LOCALENTREGA: TStringField
      FieldName = 'PEDIDO_LOCALENTREGA'
      Origin = 'PEDIDO_LOCALENTREGA'
      Size = 250
    end
    object qry_pedidosPEDIDO_NOME_CLIENTE: TStringField
      FieldName = 'PEDIDO_NOME_CLIENTE'
      Origin = 'PEDIDO_NOME_CLIENTE'
      Size = 100
    end
  end
  object ds_pedidos: TDataSource
    DataSet = qry_pedidos
    Left = 848
    Top = 224
  end
  object qry_itemPedido: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'SELECT * FROM tbl_pedido ORDER BY pedido_id DESC')
    Left = 847
    Top = 304
    object qry_itemPedidoPEDIDO_ID: TIntegerField
      FieldName = 'PEDIDO_ID'
      Origin = 'PEDIDO_ID'
    end
    object qry_itemPedidoPEDIDO_CLIENTE_FONE: TStringField
      FieldName = 'PEDIDO_CLIENTE_FONE'
      Origin = 'PEDIDO_CLIENTE_FONE'
    end
    object qry_itemPedidoPEDIDO_STATUS: TStringField
      FieldName = 'PEDIDO_STATUS'
      Origin = 'PEDIDO_STATUS'
    end
    object qry_itemPedidoPEDIDO_FORMA_PGT: TStringField
      FieldName = 'PEDIDO_FORMA_PGT'
      Origin = 'PEDIDO_FORMA_PGT'
    end
    object qry_itemPedidoPEDIDO_VALOR_TOTAL: TSingleField
      FieldName = 'PEDIDO_VALOR_TOTAL'
      Origin = 'PEDIDO_VALOR_TOTAL'
    end
    object qry_itemPedidoPEDIDO_DATA: TSQLTimeStampField
      FieldName = 'PEDIDO_DATA'
      Origin = 'PEDIDO_DATA'
    end
    object qry_itemPedidoPEDIDO_OBS: TStringField
      FieldName = 'PEDIDO_OBS'
      Origin = 'PEDIDO_OBS'
      Size = 250
    end
    object qry_itemPedidoPEDIDO_LOCALENTREGA: TStringField
      FieldName = 'PEDIDO_LOCALENTREGA'
      Origin = 'PEDIDO_LOCALENTREGA'
      Size = 250
    end
  end
  object ds_itemPedido: TDataSource
    DataSet = qry_itemPedido
    Left = 848
    Top = 384
  end
  object qry_grupos: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tb_prod_grupo where pgru_exibir_touch = '#39'S'#39' '
      'order by pgru_ordem_touch')
    Left = 447
    Top = 88
    object qry_gruposPGRU_EMPRESA: TIntegerField
      FieldName = 'PGRU_EMPRESA'
      Origin = 'PGRU_EMPRESA'
      Required = True
    end
    object qry_gruposPGRU_ID: TIntegerField
      FieldName = 'PGRU_ID'
      Origin = 'PGRU_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qry_gruposPGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object qry_gruposPGRU_EXIBIR_TOUCH: TStringField
      FieldName = 'PGRU_EXIBIR_TOUCH'
      Origin = 'PGRU_EXIBIR_TOUCH'
      Size = 1
    end
    object qry_gruposPGRU_ORDEM_TOUCH: TIntegerField
      FieldName = 'PGRU_ORDEM_TOUCH'
      Origin = 'PGRU_ORDEM_TOUCH'
    end
    object qry_gruposPGRU_IMAGEM: TBlobField
      FieldName = 'PGRU_IMAGEM'
      Origin = 'PGRU_IMAGEM'
    end
  end
  object qry_produtos: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tb_produto')
    Left = 447
    Top = 40
    object qry_produtosPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qry_produtosPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object qry_produtosPRD_PRECO_VENDA: TFMTBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
      Size = 6
    end
  end
  object qry_empresa: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      
        'select * from tb_empresa left join tb_cidade on tb_cidade.cid_id' +
        ' = tb_empresa.emp_cidade inner join tb_estado on tb_estado.est_i' +
        'd = tb_cidade.cid_estado')
    Left = 511
    Top = 40
    object qry_empresaEMP_ID: TIntegerField
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qry_empresaEMP_FANTASIA: TStringField
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object qry_empresaEMP_RAZAO_SOCIAL: TStringField
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object qry_empresaEMP_CNPJ: TStringField
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object qry_empresaEMP_ENDERECO: TStringField
      FieldName = 'EMP_ENDERECO'
      Origin = 'EMP_ENDERECO'
      Size = 80
    end
    object qry_empresaEMP_COMPLEMENTO: TStringField
      FieldName = 'EMP_COMPLEMENTO'
      Origin = 'EMP_COMPLEMENTO'
    end
    object qry_empresaEMP_NUMERO: TStringField
      FieldName = 'EMP_NUMERO'
      Origin = 'EMP_NUMERO'
      Size = 10
    end
    object qry_empresaEMP_BAIRRO: TStringField
      FieldName = 'EMP_BAIRRO'
      Origin = 'EMP_BAIRRO'
      Size = 50
    end
    object qry_empresaEMP_CEP: TStringField
      FieldName = 'EMP_CEP'
      Origin = 'EMP_CEP'
      Size = 10
    end
    object qry_empresaEMP_TELEFONE: TStringField
      FieldName = 'EMP_TELEFONE'
      Origin = 'EMP_TELEFONE'
    end
    object qry_empresaEMP_CELULAR: TStringField
      FieldName = 'EMP_CELULAR'
      Origin = 'EMP_CELULAR'
    end
    object qry_empresaEMP_EMAIL: TStringField
      FieldName = 'EMP_EMAIL'
      Origin = 'EMP_EMAIL'
      Size = 50
    end
    object qry_empresaEMP_OBSERVACAO: TStringField
      FieldName = 'EMP_OBSERVACAO'
      Origin = 'EMP_OBSERVACAO'
      Size = 100
    end
    object qry_empresaCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object qry_empresaEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object TB_PEDIDO_VENDA_ITEM: TFDQuery
    Connection = CN
    Transaction = TR
    SQL.Strings = (
      'select * from TB_PEDIDO_VENDA_ITEM')
    Left = 586
    Top = 104
  end
  object TB_PEDIDO_VENDA: TFDQuery
    Connection = CN
    Transaction = TR
    SQL.Strings = (
      'select * from TB_PEDIDO_VENDA')
    Left = 596
    Top = 56
  end
  object QryDados: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from TB_PEDIDO_VENDA')
    Left = 724
    Top = 56
  end
  object TB_SEQUENCIAL: TFDQuery
    Connection = CN
    Transaction = TR
    SQL.Strings = (
      'select * FROM TB_SEQUENCIAL')
    Left = 824
    Top = 56
    object TB_SEQUENCIALSEQ_EMPRESA: TIntegerField
      FieldName = 'SEQ_EMPRESA'
      Origin = 'SEQ_EMPRESA'
    end
    object TB_SEQUENCIALSEQ_TABELA: TStringField
      FieldName = 'SEQ_TABELA'
      Origin = 'SEQ_TABELA'
      Required = True
      Size = 40
    end
    object TB_SEQUENCIALSEQ_SEQUENCIAL: TIntegerField
      FieldName = 'SEQ_SEQUENCIAL'
      Origin = 'SEQ_SEQUENCIAL'
    end
  end
  object qryDados2: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from TB_PEDIDO_VENDA')
    Left = 724
    Top = 104
  end
  object TB_PESSOA: TFDQuery
    Connection = CN
    Transaction = TR
    SQL.Strings = (
      'select * from TB_PESSOA')
    Left = 596
    Top = 8
  end
  object TB_CLIENTE: TFDQuery
    Connection = CN
    Transaction = TR
    SQL.Strings = (
      'select * from TB_CLIENTE')
    Left = 724
    Top = 8
  end
  object TR: TFDTransaction
    Connection = CN
    Left = 104
    Top = 32
  end
  object CreateScript: TFDScript
    SQLScripts = <
      item
        Name = 'ScriptInicial'
        SQL.Strings = (
          'CREATE TABLE TBL_BEBIDA ('
          '    BEBIDA_ID         INTEGER NOT NULL,'
          '    BEBIDA_ID_MENU    INTEGER DEFAULT NULL,'
          '    BEBIDA_DESCRICAO  VARCHAR(50) DEFAULT NULL,'
          '    BEBIDA_VALOR      FLOAT DEFAULT NULL,'
          '    STATUS            VARCHAR(1) DEFAULT NULL'
          ');'
          ''
          'ALTER TABLE TBL_BEBIDA ADD PRIMARY KEY (BEBIDA_ID);'
          ''
          'CREATE TABLE TBL_CARDAPIO ('
          '    CARDAPIO_ID      INTEGER DEFAULT NULL,'
          '    CARDAPIO_IMAGEM  BLOB SUB_TYPE 0 SEGMENT SIZE 80'
          ');'
          ''
          'CREATE TABLE TBL_ENDERECO ('
          '    ENDERECO_ID      INTEGER DEFAULT NULL,'
          '    ENDERECO_IMAGEM  BLOB SUB_TYPE 0 SEGMENT SIZE 80'
          ');'
          ''
          ''
          'CREATE TABLE TBL_ITEMPEDIDO ('
          '    ITEMPEDIDO_ID           INTEGER DEFAULT NULL,'
          '    ITEMPEDIDO_PEDIDO_ID    INTEGER DEFAULT NULL,'
          '    ITEMPEDIDO_ITEM_ID      INTEGER DEFAULT NULL,'
          '    ITEMPEDIDO_ITEM_TIPO    VARCHAR(20) DEFAULT NULL,'
          '    ITEMPEDIDO_DOISSABORES  VARCHAR(20) DEFAULT NULL,'
          '    ITEMPEDIDO_IDSABORES    INTEGER DEFAULT NULL,'
          '    ITEMPEDIDO_CONCATENADO  VARCHAR(50) DEFAULT NULL,'
          '    ITEMPEDIDO_MAIORVALOR   FLOAT DEFAULT NULL,'
          #9#9#9#9'ITEMPEDIDO_ID_UP INTEGER,'
          #9#9#9#9'ITEMPEDIDO_OBS VARCHAR(255),'
          #9#9#9#9'ITEMPEDIDO_ACRES VARCHAR(255)'
          ''
          #9#9#9#9
          ');'
          ''
          'CREATE TABLE TBL_LISTANEGRA ('
          '    LISTANEGRA_ID    INTEGER DEFAULT NULL,'
          '    LISTANEGRA_FONE  VARCHAR(20) DEFAULT NULL'
          ');'
          ''
          'CREATE TABLE TBL_PEDIDO ('
          '    PEDIDO_ID            INTEGER DEFAULT NULL,'
          '    PEDIDO_CLIENTE_FONE  VARCHAR(20) DEFAULT NULL,'
          '    PEDIDO_STATUS        VARCHAR(20) DEFAULT NULL,'
          '    PEDIDO_FORMA_PGT     VARCHAR(20) DEFAULT NULL,'
          '    PEDIDO_VALOR_TOTAL   FLOAT DEFAULT NULL,'
          '    PEDIDO_DATA          TIMESTAMP,'
          '    PEDIDO_OBS           VARCHAR(250) DEFAULT NULL,'
          '    PEDIDO_LOCALENTREGA  VARCHAR(250) DEFAULT NULL,'
          #9#9#9#9'PEDIDO_NOME_CLIENTE  VARCHAR(100),'
          #9#9#9#9'PEDIDO_DATAHORA TIMESTAMP'
          ');'
          ''
          'CREATE TABLE TBL_PIZZA ('
          '    PIZZA_ID           INTEGER NOT NULL,'
          '    PIZZA_ID_MENU      INTEGER DEFAULT NULL,'
          '    PIZZA_DESCRICAO    VARCHAR(50) DEFAULT NULL,'
          '    PIZZA_VALORGRANDE  FLOAT DEFAULT NULL,'
          '    PIZZA_VALORMEDIA   FLOAT DEFAULT NULL,'
          '    STATUS             VARCHAR(1) DEFAULT NULL'
          ');'
          'ALTER TABLE TBL_PIZZA ADD PRIMARY KEY (PIZZA_ID);')
      end>
    Connection = CN
    Params = <>
    Macros = <>
    Left = 296
    Top = 32
  end
  object QRY_TAXA: TFDQuery
    Connection = CN
    Transaction = TR
    FetchOptions.AssignedValues = [evAutoClose]
    SQL.Strings = (
      'select * from tbl_pizza')
    Left = 321
    Top = 112
  end
  object TB_PEDIDO_VENDA_ITEM_COMP: TFDQuery
    Connection = CN
    Transaction = TR
    SQL.Strings = (
      'select * from TB_PEDIDO_VENDA_ITEM_COMP')
    Left = 594
    Top = 144
  end
  object TB_COMPLEMENTO: TFDQuery
    Connection = CN
    Transaction = TR
    SQL.Strings = (
      'select * from tb_complemento')
    Left = 680
    Top = 344
  end
end
