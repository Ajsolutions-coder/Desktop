object DMIFOOD: TDMIFOOD
  Height = 514
  Width = 1312
  object fdtrnsIFOOD: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 48
  end
  object fdqryTB_IFOOD_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsIFOOD
    SQL.Strings = (
      'select '
      '    tb_ifood_conf.*'
      'from tb_ifood_conf'
      'where '
      '   ('
      '      (tb_ifood_conf.ifood_empresa = :ifood_empresa)'
      '   )')
    Left = 208
    Top = 48
    ParamData = <
      item
        Name = 'IFOOD_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_IFOOD_CONFIFOOD_EMPRESA: TIntegerField
      FieldName = 'IFOOD_EMPRESA'
      Origin = 'IFOOD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_IFOOD_CONFIFOOD_USERNAME: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'IFOOD_USERNAME'
      Origin = 'IFOOD_USERNAME'
      Size = 100
    end
    object fdqryTB_IFOOD_CONFIFOOD_PASSWORD: TStringField
      DisplayLabel = 'Senha'
      FieldName = 'IFOOD_PASSWORD'
      Origin = 'IFOOD_PASSWORD'
      Size = 100
    end
    object fdqryTB_IFOOD_CONFIFOOD_FUSO_HORARIO: TStringField
      DisplayLabel = 'Fuso Hor'#225'rio'
      FieldName = 'IFOOD_FUSO_HORARIO'
      Origin = 'IFOOD_FUSO_HORARIO'
      Size = 100
    end
    object fdqryTB_IFOOD_CONFIFOOD_MERCHANTID: TStringField
      DisplayLabel = 'Merchant ID'
      FieldName = 'IFOOD_MERCHANTID'
      Origin = 'IFOOD_MERCHANTID'
      Size = 100
    end
    object fdqryTB_IFOOD_CONFIFOOD_ID_LOJA: TStringField
      DisplayLabel = 'Id Loja'
      FieldName = 'IFOOD_ID_LOJA'
      Origin = 'IFOOD_ID_LOJA'
      Size = 255
    end
    object fdqryTB_IFOOD_CONFIFOOD_TOKEN: TBlobField
      DisplayLabel = 'Token'
      FieldName = 'IFOOD_TOKEN'
      Origin = 'IFOOD_TOKEN'
    end
    object fdqryTB_IFOOD_CONFIFOOD_MONITORAR: TIntegerField
      DisplayLabel = 'Segundos monitorar'
      FieldName = 'IFOOD_MONITORAR'
      Origin = 'IFOOD_MONITORAR'
    end
    object fdqryTB_IFOOD_CONFIFOOD_TABELA_PRECO: TIntegerField
      FieldName = 'IFOOD_TABELA_PRECO'
      Origin = 'IFOOD_TABELA_PRECO'
    end
    object fdqryTB_IFOOD_CONFIFOOD_USER_CODE: TStringField
      DisplayLabel = 'User Code'
      FieldName = 'IFOOD_USER_CODE'
      Origin = 'IFOOD_USER_CODE'
      Size = 100
    end
    object fdqryTB_IFOOD_CONFIFOOD_AUTHORIZATION_CODE: TStringField
      DisplayLabel = 'C'#243'digo Autoriza'#231#227'o'
      FieldName = 'IFOOD_AUTHORIZATION_CODE'
      Origin = 'IFOOD_AUTHORIZATION_CODE'
      Size = 255
    end
    object fdqryTB_IFOOD_CONFIFOOD_AUTHORIZAION_VERIFIER: TBlobField
      DisplayLabel = 'C'#243'digo Verifica'#231#227'o'
      FieldName = 'IFOOD_AUTHORIZAION_VERIFIER'
      Origin = 'IFOOD_AUTHORIZAION_VERIFIER'
    end
    object fdqryTB_IFOOD_CONFIFOOD_EXPIRES: TIntegerField
      DisplayLabel = 'Expirar em'
      FieldName = 'IFOOD_EXPIRES'
      Origin = 'IFOOD_EXPIRES'
    end
    object fdqryTB_IFOOD_CONFIFOOD_URL_COMPLETA: TStringField
      DisplayLabel = 'URL Completa'
      FieldName = 'IFOOD_URL_COMPLETA'
      Origin = 'IFOOD_URL_COMPLETA'
      Size = 255
    end
    object fdqryTB_IFOOD_CONFIFOOD_URL_CODE: TStringField
      DisplayLabel = 'URL C'#243'digo'
      FieldName = 'IFOOD_URL_CODE'
      Origin = 'IFOOD_URL_CODE'
      Size = 255
    end
    object fdqryTB_IFOOD_CONFIFOOD_VALIDADE_TOKEN: TSQLTimeStampField
      DisplayLabel = 'Validade Token'
      FieldName = 'IFOOD_VALIDADE_TOKEN'
      Origin = 'IFOOD_VALIDADE_TOKEN'
    end
    object fdqryTB_IFOOD_CONFIFOOD_NOME_RESTAURANTE: TStringField
      DisplayLabel = 'Nome Restaurante'
      FieldName = 'IFOOD_NOME_RESTAURANTE'
      Origin = 'IFOOD_NOME_RESTAURANTE'
      Size = 100
    end
    object fdqryTB_IFOOD_CONFIFOOD_REFRESH_TOKEN: TBlobField
      DisplayLabel = 'Refresh Token'
      FieldName = 'IFOOD_REFRESH_TOKEN'
      Origin = 'IFOOD_REFRESH_TOKEN'
    end
    object fdqryTB_IFOOD_CONFIFOOD_ARQUIVO_IMPRESSAO: TStringField
      DisplayLabel = 'Arquivo Impress'#227'o'
      FieldName = 'IFOOD_ARQUIVO_IMPRESSAO'
      Origin = 'IFOOD_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryTB_IFOOD_CONFIFOOD_VISUALIZAR_IMPRESSAO: TStringField
      DisplayLabel = 'Visualizar impress'#227'o'
      FieldName = 'IFOOD_VISUALIZAR_IMPRESSAO'
      Origin = 'IFOOD_VISUALIZAR_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_IFOOD_CONFIFOOD_IMPRIMIR_AUTOMATICO: TStringField
      DisplayLabel = 'Imprimir Autom'#225'tico'
      FieldName = 'IFOOD_IMPRIMIR_AUTOMATICO'
      Origin = 'IFOOD_IMPRIMIR_AUTOMATICO'
      Size = 1
    end
    object fdqryTB_IFOOD_CONFIFOOD_AMBIENTE: TStringField
      DisplayLabel = 'Ambiente'
      FieldName = 'IFOOD_AMBIENTE'
      Origin = 'IFOOD_AMBIENTE'
      Size = 1
    end
    object fdqryTB_IFOOD_CONFIFOOD_CLIENTEID: TStringField
      DisplayLabel = 'ClientID'
      FieldName = 'IFOOD_CLIENTEID'
      Origin = 'IFOOD_CLIENTEID'
      Size = 100
    end
    object fdqryTB_IFOOD_CONFIFOOD_CLIENTSECRET: TStringField
      DisplayLabel = 'ClientSecret'
      FieldName = 'IFOOD_CLIENTSECRET'
      Origin = 'IFOOD_CLIENTSECRET'
      Size = 100
    end
  end
  object dsTB_IFOOD_CONF: TDataSource
    DataSet = fdqryTB_IFOOD_CONF
    Left = 208
    Top = 96
  end
  object cdsPolling: TClientDataSet
    Aggregates = <>
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'cdsPollingIndex2'
        Fields = 'createdAt'
        Options = [ixDescending]
      end>
    IndexName = 'cdsPollingIndex2'
    Params = <>
    StoreDefs = True
    Left = 394
    Top = 108
    object cdsPollingid: TStringField
      DisplayLabel = 'ID'
      DisplayWidth = 37
      FieldName = 'id'
      Size = 70
    end
    object cdsPollingcode: TStringField
      DisplayLabel = 'C'#243'digo Status'
      DisplayWidth = 19
      FieldName = 'code'
      Size = 50
    end
    object cdsPollingfullCode: TStringField
      DisplayLabel = 'Status Original'
      FieldName = 'fullCode'
      Size = 50
    end
    object cdsPollingcreatedAt: TDateTimeField
      DisplayLabel = 'Data hora'
      FieldName = 'createdAt'
    end
    object cdsPollingmetaData: TStringField
      DisplayWidth = 120
      FieldName = 'metaData'
      Size = 5000
    end
    object cdsPollingstatus: TStringField
      DisplayLabel = 'Status'
      FieldName = 'status'
      Size = 50
    end
    object cdsPollingorderId: TStringField
      FieldName = 'orderId'
      Size = 100
    end
  end
  object dsPolling: TDataSource
    DataSet = cdsPolling
    Left = 390
    Top = 52
  end
  object dsCategorias: TDataSource
    AutoEdit = False
    DataSet = fdmtbCategorias
    Left = 462
    Top = 188
  end
  object fdmtbCategorias: TFDMemTable
    FieldOptions.AutoCreateMode = acCombineAlways
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 464
    Top = 240
    object fdmtbCategoriasid: TStringField
      FieldName = 'id'
      Size = 100
    end
    object fdmtbCategoriasindex: TIntegerField
      FieldName = 'index'
    end
    object fdmtbCategoriasname: TStringField
      FieldName = 'name'
      Size = 100
    end
    object fdmtbCategoriasexternalCode: TStringField
      FieldName = 'externalCode'
      Size = 100
    end
    object fdmtbCategoriasstatus: TStringField
      FieldName = 'status'
      Size = 50
    end
    object fdmtbCategoriastemplate: TStringField
      FieldName = 'template'
      Size = 100
    end
    object fdmtbCategoriasitems: TWideMemoField
      FieldName = 'items'
      BlobType = ftWideMemo
      Size = 999999999
    end
  end
  object fdmtbProdutos: TFDMemTable
    FieldOptions.AutoCreateMode = acCombineAlways
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 616
    Top = 184
    object fdmtbProdutosid: TStringField
      DisplayLabel = 'Item ID'
      FieldName = 'id'
      Size = 100
    end
    object fdmtbProdutosexternalCode: TStringField
      FieldName = 'externalCode'
      Size = 100
    end
    object fdmtbProdutosname: TStringField
      FieldName = 'name'
      Size = 100
    end
    object fdmtbProdutosdescription: TStringField
      FieldName = 'description'
      Size = 100
    end
    object fdmtbProdutosavailability: TStringField
      FieldName = 'availability'
      Size = 50
    end
    object fdmtbProdutosmerchantId: TStringField
      FieldName = 'merchantId'
      Size = 100
    end
    object fdmtbProdutosprice: TStringField
      FieldName = 'price'
      Size = 200
    end
    object fdmtbProdutossequence: TIntegerField
      FieldName = 'sequence'
    end
    object fdmtbProdutosdietaryRestrictions: TStringField
      FieldName = 'dietaryRestrictions'
      Size = 100
    end
    object fdmtbProdutosproductId: TStringField
      DisplayLabel = 'Produto ID'
      FieldName = 'productId'
      Size = 100
    end
    object fdmtbProdutosoptionGroups: TWideMemoField
      FieldName = 'optionGroups'
      BlobType = ftWideMemo
      Size = 999999999
    end
  end
  object dsProdutos: TDataSource
    AutoEdit = False
    DataSet = fdmtbProdutos
    Left = 616
    Top = 240
  end
  object fdmtbCategoriaProdutos: TFDMemTable
    FieldOptions.AutoCreateMode = acCombineAlways
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 616
    Top = 72
    object fdmtbCategoriaProdutosid: TStringField
      FieldName = 'id'
      Size = 100
    end
    object fdmtbCategoriaProdutosindex: TIntegerField
      FieldName = 'index'
    end
    object fdmtbCategoriaProdutosname: TStringField
      FieldName = 'name'
      Size = 100
    end
    object fdmtbCategoriaProdutosexternalCode: TStringField
      FieldName = 'externalCode'
      Size = 100
    end
    object fdmtbCategoriaProdutosavailability: TStringField
      FieldName = 'status'
      Size = 50
    end
    object fdmtbCategoriaProdutostemplate: TStringField
      FieldName = 'template'
      Size = 100
    end
    object fdmtbCategoriaProdutositems: TWideMemoField
      FieldName = 'items'
      BlobType = ftWideMemo
      Size = 999999999
    end
  end
  object dsComplementos: TDataSource
    AutoEdit = False
    DataSet = fdmtbComplementos
    Left = 760
    Top = 232
  end
  object fdmtbComplementos: TFDMemTable
    FieldOptions.AutoCreateMode = acCombineAlways
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 760
    Top = 184
    object fdmtbComplementosid: TStringField
      FieldName = 'id'
      Size = 100
    end
    object fdmtbComplementosname: TStringField
      FieldName = 'name'
      Size = 100
    end
    object fdmtbComplementosstatus: TStringField
      DisplayLabel = 'status'
      FieldName = 'availability'
      Size = 100
    end
    object fdmtbComplementosindex: TIntegerField
      FieldName = 'index'
    end
    object fdmtbComplementossequence: TIntegerField
      FieldName = 'sequence'
    end
    object fdmtbComplementosexternalCode: TStringField
      FieldName = 'externalCode'
      Size = 100
    end
    object fdmtbComplementosprice: TStringField
      FieldName = 'price'
      Size = 200
    end
    object fdmtbComplementosdescription: TStringField
      FieldName = 'description'
      Size = 100
    end
    object fdmtbComplementosproductId: TStringField
      FieldName = 'productId'
      Size = 100
    end
  end
  object dsCategoriaComplementos: TDataSource
    AutoEdit = False
    DataSet = fdmtbCategoriaComplementos
    Left = 904
    Top = 232
  end
  object fdmtbCategoriaComplementos: TFDMemTable
    FieldOptions.AutoCreateMode = acCombineAlways
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 904
    Top = 184
    object fdmtbCategoriaComplementosid: TStringField
      FieldName = 'id'
      Size = 100
    end
    object fdmtbCategoriaComplementosname: TStringField
      FieldName = 'name'
      Size = 100
    end
    object fdmtbCategoriaComplementosstatus: TStringField
      FieldName = 'status'
      Size = 100
    end
    object fdmtbCategoriaComplementossequence: TIntegerField
      FieldName = 'sequence'
    end
    object fdmtbCategoriaComplementosminQuantity: TIntegerField
      FieldName = 'min'
    end
    object fdmtbCategoriaComplementosmaxQuantity: TIntegerField
      FieldName = 'max'
    end
    object fdmtbCategoriaComplementosexternalCode: TStringField
      FieldName = 'externalCode'
      Size = 100
    end
    object fdmtbCategoriaComplementosindex: TIntegerField
      FieldName = 'index'
    end
    object fdmtbCategoriaComplementosoptions: TWideMemoField
      FieldName = 'options'
      BlobType = ftWideMemo
      Size = 999999999
    end
  end
  object fdmtbCatalogo: TFDMemTable
    FieldOptions.AutoCreateMode = acCombineAlways
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 264
    Top = 256
    object fdmtbCatalogocatalogId: TStringField
      FieldName = 'catalogId'
      Size = 100
    end
    object n: TStringField
      FieldName = 'context'
      Size = 200
    end
    object fdmtbCatalogostatus: TStringField
      FieldName = 'status'
      Size = 50
    end
    object fdmtbCatalogogroupId: TStringField
      FieldName = 'groupId'
      Size = 100
    end
  end
  object dsCatalago: TDataSource
    AutoEdit = False
    DataSet = fdmtbCatalogo
    Left = 262
    Top = 204
  end
  object fdqryIFOOD_EVENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsIFOOD
    SQL.Strings = (
      'select '
      '    tb_ifood_eventos.*'
      'from tb_ifood_eventos'
      'where'
      '  tb_ifood_eventos.ife_empresa = :empresa'
      'and '
      '  tb_ifood_eventos.ife_resposta = '#39'P'#39
      'order by tb_ifood_eventos.ife_createdat desc')
    Left = 264
    Top = 328
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryIFOOD_EVENTOSIFE_ID: TStringField
      DisplayLabel = 'ID'
      FieldName = 'IFE_ID'
      Origin = 'IFE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 50
    end
    object fdqryIFOOD_EVENTOSIFE_CODE: TStringField
      DisplayLabel = 'C'#243'digo Status'
      FieldName = 'IFE_CODE'
      Origin = 'IFE_CODE'
      Size = 10
    end
    object fdqryIFOOD_EVENTOSIFE_FULLCODE: TStringField
      DisplayLabel = 'Status Original'
      FieldName = 'IFE_FULLCODE'
      Origin = 'IFE_FULLCODE'
      Size = 50
    end
    object fdqryIFOOD_EVENTOSIFE_ORDERID: TStringField
      DisplayLabel = 'ID Pedido'
      FieldName = 'IFE_ORDERID'
      Origin = 'IFE_ORDERID'
      Size = 50
    end
    object fdqryIFOOD_EVENTOSIFE_CREATEDAT: TSQLTimeStampField
      DisplayLabel = 'Data hora'
      FieldName = 'IFE_CREATEDAT'
      Origin = 'IFE_CREATEDAT'
    end
    object fdqryIFOOD_EVENTOSIFE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'IFE_STATUS'
      Origin = 'IFE_STATUS'
      Size = 50
    end
    object fdqryIFOOD_EVENTOSIFE_RESPOSTA: TStringField
      DisplayLabel = 'Resposta'
      FieldName = 'IFE_RESPOSTA'
      Origin = 'IFE_RESPOSTA'
      Size = 1
    end
    object fdqryIFOOD_EVENTOSIFE_METADATA: TMemoField
      DisplayLabel = 'Dados'
      FieldName = 'IFE_METADATA'
      Origin = 'IFE_METADATA'
      BlobType = ftMemo
    end
    object fdqryIFOOD_EVENTOSIFE_PEDIDO: TIntegerField
      DisplayLabel = 'Pedido Interno'
      FieldName = 'IFE_PEDIDO'
      Origin = 'IFE_PEDIDO'
    end
    object fdqryIFOOD_EVENTOSIFE_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'IFE_EMPRESA'
      Origin = 'IFE_EMPRESA'
    end
    object fdqryIFOOD_EVENTOSIFE_DT_HR_RESPOSTA: TSQLTimeStampField
      DisplayLabel = 'Data hora resposta'
      FieldName = 'IFE_DT_HR_RESPOSTA'
      Origin = 'IFE_DT_HR_RESPOSTA'
    end
    object fdqryIFOOD_EVENTOSIFE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'IFE_USUARIO'
      Origin = 'IFE_USUARIO'
    end
    object fdqryIFOOD_EVENTOSIFE_COD_CANCEL: TStringField
      DisplayLabel = 'C'#243'd. Cancelamento'
      FieldName = 'IFE_COD_CANCEL'
      Origin = 'IFE_COD_CANCEL'
      Size = 10
    end
    object fdqryIFOOD_EVENTOSIFE_MOTIVO_CANCEL: TStringField
      DisplayLabel = 'Motivo'
      FieldName = 'IFE_MOTIVO_CANCEL'
      Origin = 'IFE_MOTIVO_CANCEL'
      Size = 100
    end
  end
  object fdqryLISTA_EVENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsIFOOD
    SQL.Strings = (
      'select '
      '    tb_ifood_eventos.*'
      'from tb_ifood_eventos'
      'where'
      '  tb_ifood_eventos.ife_empresa = :empresa'
      'and '
      '  tb_ifood_eventos.ife_resposta <> '#39'P'#39
      'and'
      
        '  (cast(tb_ifood_eventos.ife_createdat as date) between :dtinici' +
        'o and :dtfinal)'
      'order by tb_ifood_eventos.ife_createdat desc')
    Left = 408
    Top = 328
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DTINICIO'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DTFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_EVENTOSIFE_ID: TStringField
      DisplayLabel = 'ID'
      FieldName = 'IFE_ID'
      Origin = 'IFE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 50
    end
    object fdqryLISTA_EVENTOSIFE_CODE: TStringField
      DisplayLabel = 'C'#243'digo Status'
      FieldName = 'IFE_CODE'
      Origin = 'IFE_CODE'
      Size = 10
    end
    object fdqryLISTA_EVENTOSIFE_FULLCODE: TStringField
      DisplayLabel = 'Status Original'
      FieldName = 'IFE_FULLCODE'
      Origin = 'IFE_FULLCODE'
      Size = 50
    end
    object fdqryLISTA_EVENTOSIFE_ORDERID: TStringField
      DisplayLabel = 'ID Pedido'
      FieldName = 'IFE_ORDERID'
      Origin = 'IFE_ORDERID'
      Size = 50
    end
    object fdqryLISTA_EVENTOSIFE_CREATEDAT: TSQLTimeStampField
      DisplayLabel = 'Data hora'
      FieldName = 'IFE_CREATEDAT'
      Origin = 'IFE_CREATEDAT'
    end
    object fdqryLISTA_EVENTOSIFE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'IFE_STATUS'
      Origin = 'IFE_STATUS'
      Size = 50
    end
    object fdqryLISTA_EVENTOSIFE_RESPOSTA: TStringField
      DisplayLabel = 'Resposta'
      FieldName = 'IFE_RESPOSTA'
      Origin = 'IFE_RESPOSTA'
      Size = 1
    end
    object fdqryLISTA_EVENTOSIFE_METADATA: TMemoField
      DisplayLabel = 'Dados'
      FieldName = 'IFE_METADATA'
      Origin = 'IFE_METADATA'
      BlobType = ftMemo
    end
    object fdqryLISTA_EVENTOSIFE_PEDIDO: TIntegerField
      DisplayLabel = 'Pedido Interno'
      FieldName = 'IFE_PEDIDO'
      Origin = 'IFE_PEDIDO'
    end
    object fdqryLISTA_EVENTOSIFE_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'IFE_EMPRESA'
      Origin = 'IFE_EMPRESA'
    end
    object fdqryLISTA_EVENTOSIFE_DT_HR_RESPOSTA: TSQLTimeStampField
      DisplayLabel = 'Data hora resposta'
      FieldName = 'IFE_DT_HR_RESPOSTA'
      Origin = 'IFE_DT_HR_RESPOSTA'
    end
    object fdqryLISTA_EVENTOSIFE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'IFE_USUARIO'
      Origin = 'IFE_USUARIO'
    end
    object fdqryLISTA_EVENTOSIFE_COD_CANCEL: TStringField
      DisplayLabel = 'C'#243'd. Cancelamento'
      FieldName = 'IFE_COD_CANCEL'
      Origin = 'IFE_COD_CANCEL'
      Size = 10
    end
    object fdqryLISTA_EVENTOSIFE_MOTIVO_CANCEL: TStringField
      DisplayLabel = 'Motivo'
      FieldName = 'IFE_MOTIVO_CANCEL'
      Origin = 'IFE_MOTIVO_CANCEL'
      Size = 100
    end
  end
  object dsIFOOD_EVENTOS: TDataSource
    AutoEdit = False
    DataSet = fdqryIFOOD_EVENTOS
    Left = 264
    Top = 376
  end
  object dsLISTA_EVENTOS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_EVENTOS
    Left = 408
    Top = 376
  end
  object fdmtbInterrupcoes: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 632
    Top = 336
    object fdmtbInterrupcoesid: TStringField
      DisplayLabel = 'ID'
      FieldName = 'id'
      Size = 100
    end
    object fdmtbInterrupcoesdescription: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'description'
      Size = 255
    end
    object fdmtbInterrupcoesstart: TDateTimeField
      DisplayLabel = 'In'#237'cio'
      FieldName = 'start'
    end
    object fdmtbInterrupcoesend: TDateTimeField
      DisplayLabel = 'Fim'
      FieldName = 'end'
    end
  end
  object dsInterrupcoes: TDataSource
    DataSet = fdmtbInterrupcoes
    Left = 632
    Top = 384
  end
end
