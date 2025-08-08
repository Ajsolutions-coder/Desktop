object DMGondola: TDMGondola
  OldCreateOrder = False
  Height = 316
  Width = 783
  object fdtrnsGondola: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryLISTA_GONDOLA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGondola
    SQL.Strings = (
      'select '
      '    tb_gondola.gdl_empresa,'
      '    tb_gondola.gdl_id,'
      '    tb_gondola.gdl_produto,'
      '    tb_gondola.gdl_descricao,'
      '    tb_gondola.gdl_quantidade,'
      '    tb_gondola.gdl_selecionado,'
      '    tb_gondola.gdl_usuario,'
      '    tb_gondola.gdl_valor,'
      '    tb_gondola.gdl_un,'
      '    tb_gondola.gdl_codigo_barras,'
      '    tb_produto.prd_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_gondola'
      
        '   left outer join tb_produto on (tb_gondola.gdl_empresa = tb_pr' +
        'oduto.prd_empresa) and (tb_gondola.gdl_produto = tb_produto.prd_' +
        'id)'
      
        '   left outer join tb_usuario on (tb_gondola.gdl_usuario = tb_us' +
        'uario.usu_id)'
      'where '
      '   ('
      '      (tb_gondola.gdl_empresa = :gdl_empresa)'
      '   )'
      'order by tb_produto.prd_descricao')
    Left = 56
    Top = 81
    ParamData = <
      item
        Name = 'GDL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_GONDOLAGDL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'GDL_EMPRESA'
      Origin = 'GDL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GONDOLAGDL_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GDL_PRODUTO'
      Origin = 'GDL_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GONDOLAGDL_QUANTIDADE: TIntegerField
      DisplayLabel = 'Quantidade'
      FieldName = 'GDL_QUANTIDADE'
      Origin = 'GDL_QUANTIDADE'
    end
    object fdqryLISTA_GONDOLAGDL_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'GDL_SELECIONADO'
      Origin = 'GDL_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_GONDOLAGDL_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'GDL_USUARIO'
      Origin = 'GDL_USUARIO'
    end
    object fdqryLISTA_GONDOLAPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_GONDOLAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_GONDOLAGDL_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Gondola'
      FieldName = 'GDL_DESCRICAO'
      Origin = 'GDL_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_GONDOLAGDL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GDL_ID'
      Origin = 'GDL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GONDOLAGDL_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'GDL_VALOR'
      Origin = 'GDL_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_GONDOLAGDL_UN: TStringField
      DisplayLabel = 'UN'
      FieldName = 'GDL_UN'
      Origin = 'GDL_UN'
      Size = 3
    end
    object fdqryLISTA_GONDOLAGDL_CODIGO_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'GDL_CODIGO_BARRAS'
      Origin = 'GDL_CODIGO_BARRAS'
    end
  end
  object fdqryTB_GONDOLA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGondola
    SQL.Strings = (
      'select '
      '    tb_gondola.gdl_empresa,'
      '    tb_gondola.gdl_id,'
      '    tb_gondola.gdl_produto,'
      '    tb_gondola.gdl_descricao,'
      '    tb_gondola.gdl_quantidade,'
      '    tb_gondola.gdl_selecionado,'
      '    tb_gondola.gdl_usuario,'
      '    tb_gondola.gdl_valor,'
      '    tb_gondola.gdl_un,'
      '    tb_gondola.gdl_codigo_barras'
      'from tb_gondola'
      'where '
      '   ('
      '      (tb_gondola.gdl_empresa = :gdl_empresa)'
      '   and'
      '      (tb_gondola.gdl_id = :gdl_id)'
      '   )')
    Left = 208
    Top = 24
    ParamData = <
      item
        Name = 'GDL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'GDL_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_GONDOLAGDL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'GDL_EMPRESA'
      Origin = 'GDL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GONDOLAGDL_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GDL_PRODUTO'
      Origin = 'GDL_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GONDOLAGDL_QUANTIDADE: TIntegerField
      DisplayLabel = 'Quantidade'
      FieldName = 'GDL_QUANTIDADE'
      Origin = 'GDL_QUANTIDADE'
    end
    object fdqryTB_GONDOLAGDL_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'GDL_SELECIONADO'
      Origin = 'GDL_SELECIONADO'
      Size = 1
    end
    object fdqryTB_GONDOLAGDL_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'GDL_USUARIO'
      Origin = 'GDL_USUARIO'
    end
    object fdqryTB_GONDOLAGDL_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GDL_DESCRICAO'
      Origin = 'GDL_DESCRICAO'
      Size = 100
    end
    object fdqryTB_GONDOLAGDL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GDL_ID'
      Origin = 'GDL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GONDOLAGDL_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'GDL_VALOR'
      Origin = 'GDL_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_GONDOLAGDL_UN: TStringField
      DisplayLabel = 'UN'
      FieldName = 'GDL_UN'
      Origin = 'GDL_UN'
      Size = 3
    end
    object fdqryTB_GONDOLAGDL_CODIGO_BARRAS: TStringField
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'GDL_CODIGO_BARRAS'
      Origin = 'GDL_CODIGO_BARRAS'
    end
  end
  object dsLISTA_GONDOLA: TDataSource
    DataSet = fdqryLISTA_GONDOLA
    Left = 56
    Top = 136
  end
  object dsTB_GONDOLA: TDataSource
    DataSet = fdqryTB_GONDOLA
    Left = 208
    Top = 81
  end
  object fdqryREL_GONDOLA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGondola
    SQL.Strings = (
      'select '
      
        '    coalesce(tb_produto.prd_cod_atacado, tb_produto.prd_id) As p' +
        'rd_codigo,'
      '    tb_produto.prd_caixa_master,'
      '    tb_produto.prd_qtde_caixa,'
      '    tb_produto.prd_aplica_desconto,'
      
        '    ('#39'Pre'#231'o Prazo: R$ '#39' || Cast(tb_produto.prd_preco_venda as Nu' +
        'meric(15,2))) As prd_preco_venda ,'
      '    case when (tb_produto.prd_aplica_desconto = '#39'S'#39') then'
      
        '           ('#39'R$ '#39' || Cast((tb_produto.prd_preco_venda - (tb_prod' +
        'uto.prd_preco_venda * 0.06)) as Numeric(15,2)) || '#39' '#39' || tb_prod' +
        'uto.prd_un_venda)'
      '         when (tb_produto.prd_aplica_desconto <> '#39'S'#39') then'
      
        '          ('#39'R$ '#39' || Cast(tb_produto.prd_preco_venda as Numeric(1' +
        '5,2)) || '#39' '#39' || tb_produto.prd_un_venda)'
      '    end  As prd_preco_vista,'
      
        '    case when ((tb_produto.prd_qtde_caixa > 1) And (tb_produto.p' +
        'rd_aplica_desconto = '#39'S'#39')) then'
      
        '           ('#39'Emb: '#39' || tb_produto.prd_qtde_caixa || '#39'     '#39' || '#39 +
        'Vlr UN: '#39' || Cast(((tb_produto.prd_preco_venda - (tb_produto.prd' +
        '_preco_venda * 0.06)) / tb_produto.prd_qtde_caixa) as Numeric(15' +
        ',2)))'
      
        '         when ((tb_produto.prd_qtde_caixa > 1) And (tb_produto.p' +
        'rd_aplica_desconto <> '#39'S'#39')) then'
      
        '           ('#39'Emb: '#39' || tb_produto.prd_qtde_caixa || '#39'     '#39' || '#39 +
        'Vlr UN: '#39' || Cast((tb_produto.prd_preco_venda / tb_produto.prd_q' +
        'tde_caixa) as Numeric(15,2)))'
      '    end As prd_preco_embalagem,'
      '    tb_produto.prd_descricao,'
      '    tb_gondola.gdl_produto,'
      '    tb_gondola.gdl_descricao,'
      '    tb_gondola.gdl_quantidade,'
      '    tb_gondola.gdl_selecionado'
      'from tb_gondola'
      
        '   left outer join tb_produto on (tb_gondola.gdl_empresa = tb_pr' +
        'oduto.prd_empresa) and (tb_gondola.gdl_produto = tb_produto.prd_' +
        'id)'
      'where '
      '   ('
      '      (tb_gondola.gdl_empresa = :gdl_empresa)'
      '    and'
      '      (tb_gondola.gdl_selecionado = '#39'S'#39')'
      '   )'
      'order by tb_produto.prd_descricao')
    Left = 208
    Top = 136
    ParamData = <
      item
        Name = 'GDL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_GONDOLAPRD_CODIGO: TStringField
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
    end
    object fdqryREL_GONDOLAPRD_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_GONDOLAPRD_APLICA_DESCONTO: TStringField
      FieldName = 'PRD_APLICA_DESCONTO'
      Origin = 'PRD_APLICA_DESCONTO'
      Size = 10
    end
    object fdqryREL_GONDOLAPRD_PRECO_VISTA: TStringField
      DisplayLabel = 'Pre'#231'o '#224' vista'
      FieldName = 'PRD_PRECO_VISTA'
      Origin = 'PRD_PRECO_VISTA'
      Size = 28
    end
    object fdqryREL_GONDOLAPRD_PRECO_VENDA: TStringField
      DisplayLabel = 'Pre'#231'o prazo'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Size = 37
    end
    object fdqryREL_GONDOLAPRD_PRECO_EMBALAGEM: TStringField
      DisplayLabel = 'Pre'#231'o Embalagem'
      FieldName = 'PRD_PRECO_EMBALAGEM'
      Origin = 'PRD_PRECO_EMBALAGEM'
      Size = 60
    end
    object fdqryREL_GONDOLAPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryREL_GONDOLAGDL_PRODUTO: TIntegerField
      FieldName = 'GDL_PRODUTO'
      Origin = 'GDL_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_GONDOLAGDL_QUANTIDADE: TIntegerField
      FieldName = 'GDL_QUANTIDADE'
      Origin = 'GDL_QUANTIDADE'
    end
    object fdqryREL_GONDOLAGDL_SELECIONADO: TStringField
      FieldName = 'GDL_SELECIONADO'
      Origin = 'GDL_SELECIONADO'
      Size = 1
    end
    object fdqryREL_GONDOLAPRD_CAIXA_MASTER: TBCDField
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryREL_GONDOLAGDL_DESCRICAO: TStringField
      FieldName = 'GDL_DESCRICAO'
      Origin = 'GDL_DESCRICAO'
      Size = 100
    end
  end
  object frxdbdtstGONDOLA: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRD_CODIGO=PRD_CODIGO'
      'PRD_QTDE_CAIXA=PRD_QTDE_CAIXA'
      'PRD_APLICA_DESCONTO=PRD_APLICA_DESCONTO'
      'PRD_PRECO_VISTA=PRD_PRECO_VISTA'
      'PRD_PRECO_VENDA=PRD_PRECO_VENDA'
      'PRD_PRECO_EMBALAGEM=PRD_PRECO_EMBALAGEM'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'GDL_PRODUTO=GDL_PRODUTO'
      'GDL_QUANTIDADE=GDL_QUANTIDADE'
      'GDL_SELECIONADO=GDL_SELECIONADO'
      'PRD_CAIXA_MASTER=PRD_CAIXA_MASTER'
      'GDL_DESCRICAO=GDL_DESCRICAO')
    DataSet = fdqryREL_GONDOLA
    BCDToCurrency = False
    Left = 208
    Top = 193
  end
  object frxrprtGONDOLA_A4: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'PDFCreator'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42019.360232338000000000
    ReportOptions.LastChange = 42831.616456574070000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 344
    Top = 24
    Datasets = <
      item
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 144.385900000000000000
        Top = 18.897650000000000000
        Width = 737.008350000000000000
        Columns = 2
        ColumnWidth = 359.055118110236000000
        ColumnGap = 11.338582677165400000
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        RowCount = 0
        object Memo10: TfrxMemoView
          Left = 1.000000000000000000
          Top = 2.102350000000001000
          Width = 355.275820000000000000
          Height = 132.283550000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBdtsGONDOLA_ZEBRAPRD_DESCRICAO: TfrxMemoView
          Left = 3.000000000000000000
          Top = 23.102350000000000000
          Width = 351.496290000000000000
          Height = 34.015770000000000000
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBdtsGONDOLA_ZEBRA."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object BarCode1: TfrxBarCodeView
          Left = 6.000000000000000000
          Top = 59.338590000000010000
          Width = 103.000000000000000000
          Height = 52.913420000000000000
          BarType = bcCodeEAN13
          DataField = 'PRD_COD_BARRAS'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Expression = '<frxDBdtsGONDOLA_ZEBRA."PRD_COD_BARRAS">'
          Rotation = 0
          Text = '12345678'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
        end
        object Memo1: TfrxMemoView
          Left = 140.283550000000000000
          Top = 59.338590000000000000
          Width = 213.133890000000000000
          Height = 49.133890000000000000
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -43
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'R$ [frxDBdtsGONDOLA_ZEBRA."PRD_PRECO_VENDA"]')
          ParentFont = False
        end
        object frxDBdtsGONDOLA_ZEBRAPRD_UN_VENDA: TfrxMemoView
          Left = 111.378170000000000000
          Top = 74.102350000000000000
          Width = 26.456710000000000000
          Height = 22.677180000000000000
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBdtsGONDOLA_ZEBRA."PRD_UN_VENDA"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object ACBrETQ: TACBrETQ
    Porta = 'LPT1'
    Ativo = False
    Device.HandShake = hsRTS_CTS
    Device.HardFlow = True
    Left = 344
    Top = 81
  end
  object fdqryEtiqueta_Gondola: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGondola
    SQL.Strings = (
      'select '
      '    tb_gondola.gdl_empresa,'
      '    tb_gondola.gdl_produto,'
      '    tb_gondola.gdl_descricao,'
      '    tb_gondola.gdl_quantidade,'
      '    tb_gondola.gdl_selecionado,'
      '    tb_gondola.gdl_usuario,'
      '    tb_gondola.gdl_valor as prd_preco_venda,'
      '    tb_gondola.gdl_un as prd_un_venda,'
      '    tb_gondola.gdl_codigo_barras as prd_cod_barras,'
      '    tb_produto.prd_balanca_codigo,'
      '    tb_produto.prd_descricao'
      'from tb_gondola'
      
        '   left outer join tb_produto on (tb_gondola.gdl_empresa = tb_pr' +
        'oduto.prd_empresa) and (tb_gondola.gdl_produto = tb_produto.prd_' +
        'id)'
      'where '
      '   ('
      '      (tb_gondola.gdl_empresa = :gdl_empresa)'
      '  and'
      '      (tb_gondola.gdl_selecionado = '#39'S'#39')'
      '   )'
      'order by tb_gondola.gdl_descricao')
    Left = 337
    Top = 136
    ParamData = <
      item
        Name = 'GDL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryEtiqueta_GondolaGDL_EMPRESA: TIntegerField
      FieldName = 'GDL_EMPRESA'
      Origin = 'GDL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryEtiqueta_GondolaGDL_PRODUTO: TIntegerField
      FieldName = 'GDL_PRODUTO'
      Origin = 'GDL_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryEtiqueta_GondolaGDL_QUANTIDADE: TIntegerField
      FieldName = 'GDL_QUANTIDADE'
      Origin = 'GDL_QUANTIDADE'
    end
    object fdqryEtiqueta_GondolaGDL_SELECIONADO: TStringField
      FieldName = 'GDL_SELECIONADO'
      Origin = 'GDL_SELECIONADO'
      Size = 1
    end
    object fdqryEtiqueta_GondolaPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryEtiqueta_GondolaPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryEtiqueta_GondolaPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryEtiqueta_GondolaPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryEtiqueta_GondolaPRD_BALANCA_CODIGO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_BALANCA_CODIGO'
      Origin = 'PRD_BALANCA_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryEtiqueta_GondolaGDL_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GDL_DESCRICAO'
      Origin = 'GDL_DESCRICAO'
      Size = 100
    end
    object fdqryEtiqueta_GondolaGDL_USUARIO: TIntegerField
      FieldName = 'GDL_USUARIO'
      Origin = 'GDL_USUARIO'
    end
  end
  object frxDBdtsGONDOLA_ZEBRA: TfrxDBDataset
    UserName = 'frxDBdtsGONDOLA_ZEBRA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRD_CODIGO=PRD_CODIGO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_COD_BARRAS=PRD_COD_BARRAS'
      'PRD_PRECO_VENDA=PRD_PRECO_VENDA'
      'PRD_UN_VENDA=PRD_UN_VENDA'
      'PRD_CODIGO2=PRD_CODIGO2'
      'PRD_DESCRICAO2=PRD_DESCRICAO2'
      'PRD_COD_BARRAS2=PRD_COD_BARRAS2'
      'PRD_PRECO_VENDA2=PRD_PRECO_VENDA2'
      'PRD_UN_VENDA2=PRD_UN_VENDA2'
      'PRD_CODIGO3=PRD_CODIGO3'
      'PRD_DESCRICAO3=PRD_DESCRICAO3'
      'PRD_COD_BARRAS3=PRD_COD_BARRAS3'
      'PRD_PRECO_VENDA3=PRD_PRECO_VENDA3'
      'PRD_UN_VENDA3=PRD_UN_VENDA3')
    DataSet = fdmmtGONDOLA_ZEBRA
    BCDToCurrency = False
    Left = 492
    Top = 81
  end
  object frxrptGONDOLA_ZEBRA: TfrxReport
    Version = '5.3.16'
    DataSet = frxDBdtsGONDOLA_ZEBRA
    DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42661.619365717600000000
    ReportOptions.LastChange = 42692.613471354170000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 652
    Top = 24
    Datasets = <
      item
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 102.000000000000000000
      PaperHeight = 26.000000000000000000
      PaperSize = 256
      object frxDBdtsGONDOLA_ZEBRAPRD_DESCRICAO: TfrxMemoView
        Left = 7.559060000000000000
        Top = 2.559060000000000000
        Width = 370.393940000000000000
        Height = 34.015770000000000000
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = []
        Memo.UTF8W = (
          '[frxDBdtsGONDOLA_ZEBRA."PRD_DESCRICAO"]')
        ParentFont = False
      end
      object BarCode1: TfrxBarCodeView
        Left = 7.559060000000000000
        Top = 39.795300000000000000
        Width = 64.000000000000000000
        Height = 52.913420000000000000
        BarType = bcCode_2_5_interleaved
        DataField = 'PRD_COD_BARRAS'
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        Rotation = 0
        Text = '12345678'
        WideBarRatio = 2.000000000000000000
        Zoom = 1.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
      end
      object frxDBdtsGONDOLA_ZEBRAPRD_PRECO_VENDA: TfrxMemoView
        Left = 207.874150000000000000
        Top = 39.795300000000000000
        Width = 170.078850000000000000
        Height = 49.133890000000000000
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        DisplayFormat.FormatStr = '%2.2n'
        DisplayFormat.Kind = fkNumeric
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -43
        Font.Name = 'Arial'
        Font.Style = []
        Memo.UTF8W = (
          '[frxDBdtsGONDOLA_ZEBRA."PRD_PRECO_VENDA"]')
        ParentFont = False
      end
      object Memo1: TfrxMemoView
        Left = 147.842610000000000000
        Top = 39.795300000000000000
        Width = 60.472480000000000000
        Height = 49.133890000000000000
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -43
        Font.Name = 'Arial'
        Font.Style = []
        HAlign = haCenter
        Memo.UTF8W = (
          'R$')
        ParentFont = False
      end
      object frxDBdtsGONDOLA_ZEBRAPRD_UN_VENDA: TfrxMemoView
        Left = 116.937230000000000000
        Top = 52.559060000000000000
        Width = 26.456710000000000000
        Height = 22.677180000000000000
        DataField = 'PRD_UN_VENDA'
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = []
        HAlign = haCenter
        Memo.UTF8W = (
          '[frxDBdtsGONDOLA_ZEBRA."PRD_UN_VENDA"]')
        ParentFont = False
        VAlign = vaCenter
      end
    end
  end
  object frxrptGONDOLA_ZEBRA_3COL: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42719.355320011570000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure BarCode1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<frxDBdtsGONDOLA_ZEBRA."PRD_DESCRICAO"> = '#39#39') then'
      '    BarCode1.Visible := False'
      '  else'
      '    BarCode1.Visible := True;                               '
      'end;'
      ''
      'procedure BarCode2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<frxDBdtsGONDOLA_ZEBRA."PRD_DESCRICAO2"> = '#39#39') then'
      '    BarCode2.Visible := False'
      '  else'
      '    BarCode2.Visible := True;                               '
      'end;'
      ''
      'procedure BarCode3OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<frxDBdtsGONDOLA_ZEBRA."PRD_DESCRICAO3"> = '#39#39') then'
      '    BarCode3.Visible := False'
      '  else'
      '    BarCode3.Visible := True;                               '
      'end;'
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 652
    Top = 136
    Datasets = <
      item
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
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
    object RelGondolaZebra3Col: TfrxReportPage
      PaperWidth = 120.000000000000000000
      PaperHeight = 21.000000000000000000
      PaperSize = 256
      LeftMargin = 3.000000000000000000
      RightMargin = 2.000000000000000000
      BottomMargin = 2.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 79.370078740000000000
        Top = 18.897650000000000000
        Width = 434.645950000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        Columns = 1
        ColumnWidth = 132.283464566929000000
        ColumnGap = 13.228346456692900000
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        RowCount = 0
        object BarCode1: TfrxBarCodeView
          Left = 27.338590000000000000
          Top = 27.913420000000000000
          Width = 103.000000000000000000
          Height = 41.574805590000000000
          OnBeforePrint = 'BarCode1OnBeforePrint'
          BarType = bcCodeEAN13
          DataField = 'PRD_COD_BARRAS'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Expression = '<frxDBdtsGONDOLA_ZEBRA."PRD_COD_BARRAS">'
          Rotation = 0
          Text = '7891035210006'
          WideBarRatio = 1.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
        end
        object frxDBdtsGONDOLA_ZEBRAPRD_CODIGO: TfrxMemoView
          Left = 21.338590000000000000
          Top = 2.338590000000000000
          Width = 117.165354330000000000
          Height = 22.677180000000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBdtsGONDOLA_ZEBRA."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object BarCode2: TfrxBarCodeView
          Left = 161.000000000000000000
          Top = 27.913420000000000000
          Width = 103.000000000000000000
          Height = 41.574805590000000000
          OnBeforePrint = 'BarCode2OnBeforePrint'
          BarType = bcCodeEAN13
          DataField = 'PRD_COD_BARRAS2'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Expression = '<frxDBdtsGONDOLA_ZEBRA."PRD_COD_BARRAS2">'
          Rotation = 0
          Text = '7891035210006'
          WideBarRatio = 1.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
        end
        object Memo1: TfrxMemoView
          Left = 155.000000000000000000
          Top = 2.338590000000000000
          Width = 120.944884330000000000
          Height = 22.677180000000000000
          DataField = 'PRD_DESCRICAO2'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBdtsGONDOLA_ZEBRA."PRD_DESCRICAO2"]')
          ParentFont = False
        end
        object BarCode3: TfrxBarCodeView
          Left = 294.000000000000000000
          Top = 27.913420000000000000
          Width = 103.000000000000000000
          Height = 41.574805590000000000
          OnBeforePrint = 'BarCode3OnBeforePrint'
          BarType = bcCodeEAN13
          DataField = 'PRD_COD_BARRAS3'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Expression = '<frxDBdtsGONDOLA_ZEBRA."PRD_COD_BARRAS3">'
          Rotation = 0
          Text = '7891035210006'
          WideBarRatio = 1.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
        end
        object Memo2: TfrxMemoView
          Left = 288.000000000000000000
          Top = 2.338590000000000000
          Width = 120.944884330000000000
          Height = 22.677180000000000000
          DataField = 'PRD_DESCRICAO3'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBdtsGONDOLA_ZEBRA."PRD_DESCRICAO3"]')
          ParentFont = False
        end
      end
    end
  end
  object fdmmtGONDOLA_ZEBRA: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'PRD_CODIGO'
        DataType = ftInteger
      end
      item
        Name = 'PRD_DESCRICAO'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'PRD_COD_BARRAS'
        DataType = ftString
        Size = 14
      end
      item
        Name = 'PRD_PRECO_VENDA'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PRD_UN_VENDA'
        DataType = ftString
        Size = 3
      end
      item
        Name = 'PRD_CODIGO2'
        DataType = ftInteger
      end
      item
        Name = 'PRD_DESCRICAO2'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'PRD_COD_BARRAS2'
        DataType = ftString
        Size = 14
      end
      item
        Name = 'PRD_PRECO_VENDA2'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PRD_UN_VENDA2'
        DataType = ftString
        Size = 3
      end
      item
        Name = 'PRD_CODIGO3'
        DataType = ftInteger
      end
      item
        Name = 'PRD_DESCRICAO3'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'PRD_COD_BARRAS3'
        DataType = ftString
        Size = 14
      end
      item
        Name = 'PRD_PRECO_VENDA3'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PRD_UN_VENDA3'
        DataType = ftString
        Size = 3
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 492
    Top = 24
    object fdmmtGONDOLA_ZEBRAPRD_CODIGO: TIntegerField
      FieldName = 'PRD_CODIGO'
    end
    object fdmmtGONDOLA_ZEBRAPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS: TStringField
      FieldName = 'PRD_COD_BARRAS'
      Size = 14
    end
    object fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA: TCurrencyField
      FieldName = 'PRD_PRECO_VENDA'
    end
    object fdmmtGONDOLA_ZEBRAPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdmmtGONDOLA_ZEBRAPRD_CODIGO2: TIntegerField
      FieldName = 'PRD_CODIGO2'
    end
    object fdmmtGONDOLA_ZEBRAPRD_DESCRICAO2: TStringField
      FieldName = 'PRD_DESCRICAO2'
      Size = 100
    end
    object fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS2: TStringField
      FieldName = 'PRD_COD_BARRAS2'
      Size = 14
    end
    object fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA2: TCurrencyField
      FieldName = 'PRD_PRECO_VENDA2'
    end
    object fdmmtGONDOLA_ZEBRAPRD_UN_VENDA2: TStringField
      FieldName = 'PRD_UN_VENDA2'
      Size = 3
    end
    object fdmmtGONDOLA_ZEBRAPRD_CODIGO3: TIntegerField
      FieldName = 'PRD_CODIGO3'
    end
    object fdmmtGONDOLA_ZEBRAPRD_DESCRICAO3: TStringField
      FieldName = 'PRD_DESCRICAO3'
      Size = 100
    end
    object fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS3: TStringField
      FieldName = 'PRD_COD_BARRAS3'
      Size = 14
    end
    object fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA3: TCurrencyField
      FieldName = 'PRD_PRECO_VENDA3'
    end
    object fdmmtGONDOLA_ZEBRAPRD_UN_VENDA3: TStringField
      FieldName = 'PRD_UN_VENDA3'
      Size = 3
    end
  end
  object frxGONDOLA_ZEBRA_76X30: TfrxReport
    Version = '5.3.16'
    DataSet = frxDBdtsGONDOLA_ZEBRA
    DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42661.619365717600000000
    ReportOptions.LastChange = 42692.612995081020000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 652
    Top = 81
    Datasets = <
      item
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 102.000000000000000000
      PaperHeight = 26.000000000000000000
      PaperSize = 256
      LeftMargin = 13.000000000000000000
      object frxDBdtsGONDOLA_ZEBRAPRD_DESCRICAO: TfrxMemoView
        Left = 7.559060000000000000
        Top = 0.559060000000000000
        Width = 275.905690000000000000
        Height = 37.795300000000000000
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = []
        Memo.UTF8W = (
          '[frxDBdtsGONDOLA_ZEBRA."PRD_DESCRICAO"]')
        ParentFont = False
        WordBreak = True
      end
      object BarCode1: TfrxBarCodeView
        Left = 13.559060000000000000
        Top = 41.795300000000000000
        Width = 64.000000000000000000
        Height = 45.354360000000000000
        BarType = bcCode_2_5_interleaved
        DataField = 'PRD_COD_BARRAS'
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        Rotation = 0
        Text = '12345678'
        WideBarRatio = 2.000000000000000000
        Zoom = 1.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
      end
      object frxDBdtsGONDOLA_ZEBRAPRD_PRECO_VENDA: TfrxMemoView
        Left = 192.756030000000000000
        Top = 41.795300000000000000
        Width = 147.401670000000000000
        Height = 41.574830000000000000
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        DisplayFormat.FormatStr = '%2.2n'
        DisplayFormat.Kind = fkNumeric
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -35
        Font.Name = 'Arial'
        Font.Style = []
        Memo.UTF8W = (
          '[frxDBdtsGONDOLA_ZEBRA."PRD_PRECO_VENDA"]')
        ParentFont = False
        WordWrap = False
        VAlign = vaCenter
      end
      object Memo1: TfrxMemoView
        Left = 154.842610000000000000
        Top = 41.795300000000000000
        Width = 37.795300000000000000
        Height = 41.574830000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -27
        Font.Name = 'Arial'
        Font.Style = []
        HAlign = haCenter
        Memo.UTF8W = (
          'R$')
        ParentFont = False
        VAlign = vaCenter
      end
      object frxDBdtsGONDOLA_ZEBRAPRD_UN_VENDA: TfrxMemoView
        Left = 117.937230000000000000
        Top = 49.559060000000000000
        Width = 34.015770000000000000
        Height = 26.456710000000000000
        DataField = 'PRD_UN_VENDA'
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -19
        Font.Name = 'Arial'
        Font.Style = []
        HAlign = haCenter
        Memo.UTF8W = (
          '[frxDBdtsGONDOLA_ZEBRA."PRD_UN_VENDA"]')
        ParentFont = False
        VAlign = vaCenter
      end
    end
  end
  object frxGONDOLA_ZEBRA_3COL_PRECO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42711.653527731480000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure BarCode1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '                               '
      'end;'
      ''
      'procedure BarCode2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '                               '
      'end;'
      ''
      'procedure BarCode3OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '                               '
      'end;'
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 652
    Top = 200
    Datasets = <
      item
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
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
    object RelGondolaZebra3ColPreco: TfrxReportPage
      PaperWidth = 120.000000000000000000
      PaperHeight = 21.000000000000000000
      PaperSize = 256
      LeftMargin = 3.000000000000000000
      RightMargin = 2.000000000000000000
      BottomMargin = 2.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 79.370078740000000000
        Top = 18.897650000000000000
        Width = 434.645950000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        Columns = 1
        ColumnWidth = 132.283464566929000000
        ColumnGap = 13.228346456692900000
        DataSet = frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        RowCount = 0
        object frxDBdtsGONDOLA_ZEBRAPRD_CODIGO: TfrxMemoView
          Left = 21.338590000000000000
          Top = 2.338590000000000000
          Width = 117.165354330000000000
          Height = 30.236240000000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBdtsGONDOLA_ZEBRA."PRD_DESCRICAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 155.000000000000000000
          Top = 2.338590000000000000
          Width = 120.944884330000000000
          Height = 30.236240000000000000
          DataField = 'PRD_DESCRICAO2'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBdtsGONDOLA_ZEBRA."PRD_DESCRICAO2"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 288.000000000000000000
          Top = 2.338590000000000000
          Width = 120.944884330000000000
          Height = 30.236240000000000000
          DataField = 'PRD_DESCRICAO3'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBdtsGONDOLA_ZEBRA."PRD_DESCRICAO3"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBdtsGONDOLA_ZEBRAPRD_PRECO_VENDA: TfrxMemoView
          Left = 27.212598430000000000
          Top = 32.362245000000000000
          Width = 103.000000000000000000
          Height = 22.677155590000000000
          DataField = 'PRD_PRECO_VENDA'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBdtsGONDOLA_ZEBRA."PRD_PRECO_VENDA"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 159.000000000000000000
          Top = 32.362245000000000000
          Width = 103.000000000000000000
          Height = 22.677155590000000000
          DataField = 'PRD_PRECO_VENDA2'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBdtsGONDOLA_ZEBRA."PRD_PRECO_VENDA2"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 296.000000000000000000
          Top = 32.362245000000000000
          Width = 103.000000000000000000
          Height = 22.677155590000000000
          DataField = 'PRD_PRECO_VENDA3'
          DataSet = frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBdtsGONDOLA_ZEBRA."PRD_PRECO_VENDA3"]')
          ParentFont = False
        end
      end
    end
  end
end
