object DMTaxaEntrega: TDMTaxaEntrega
  OldCreateOrder = False
  Height = 436
  Width = 733
  object fdqryLISTA_TAXA_ENTREGA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTaxaEntrega
    SQL.Strings = (
      'select '
      '    tb_taxa_entrega.txe_empresa,'
      '    tb_taxa_entrega.txe_id,'
      '    tb_taxa_entrega.txe_status,'
      '    tb_taxa_entrega.txe_descricao,'
      '    tb_taxa_entrega.txe_valor'
      'from tb_taxa_entrega'
      'where '
      '   ('
      '      (tb_taxa_entrega.txe_empresa = :txe_empresa)'
      '   )'
      'order by tb_taxa_entrega.txe_descricao')
    Left = 112
    Top = 112
    ParamData = <
      item
        Name = 'TXE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_TAXA_ENTREGATXE_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'TXE_EMPRESA'
      Origin = 'TXE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TAXA_ENTREGATXE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TXE_ID'
      Origin = 'TXE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TAXA_ENTREGATXE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'TXE_STATUS'
      Origin = 'TXE_STATUS'
      Size = 1
    end
    object fdqryLISTA_TAXA_ENTREGATXE_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TXE_DESCRICAO'
      Origin = 'TXE_DESCRICAO'
      Size = 255
    end
    object fdqryLISTA_TAXA_ENTREGATXE_VALOR: TBCDField
      DisplayLabel = 'Valor R$'
      FieldName = 'TXE_VALOR'
      Origin = 'TXE_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_TAXA_ENTREGA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTaxaEntrega
    SQL.Strings = (
      'select '
      '    tb_taxa_entrega.txe_empresa,'
      '    tb_taxa_entrega.txe_id,'
      '    tb_taxa_entrega.txe_status,'
      '    tb_taxa_entrega.txe_descricao,'
      '    tb_taxa_entrega.txe_valor'
      'from tb_taxa_entrega'
      'where '
      '   ('
      '      (tb_taxa_entrega.txe_empresa = :txe_empresa)'
      '   and'
      '      (tb_taxa_entrega.txe_id = :txe_id)'
      '   )')
    Left = 272
    Top = 112
    ParamData = <
      item
        Name = 'TXE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TXE_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_TAXA_ENTREGATXE_EMPRESA: TIntegerField
      FieldName = 'TXE_EMPRESA'
      Origin = 'TXE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TAXA_ENTREGATXE_ID: TIntegerField
      FieldName = 'TXE_ID'
      Origin = 'TXE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TAXA_ENTREGATXE_STATUS: TStringField
      FieldName = 'TXE_STATUS'
      Origin = 'TXE_STATUS'
      Size = 1
    end
    object fdqryTB_TAXA_ENTREGATXE_DESCRICAO: TStringField
      FieldName = 'TXE_DESCRICAO'
      Origin = 'TXE_DESCRICAO'
      Size = 255
    end
    object fdqryTB_TAXA_ENTREGATXE_VALOR: TBCDField
      FieldName = 'TXE_VALOR'
      Origin = 'TXE_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object fdtrnsTaxaEntrega: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 120
    Top = 32
  end
  object dsLISTA_TAXA_ENTREGA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_TAXA_ENTREGA
    Left = 112
    Top = 160
  end
  object dsTB_TAXA_ENTREGA: TDataSource
    DataSet = fdqryTB_TAXA_ENTREGA
    Left = 272
    Top = 160
  end
  object fdqryPESQUISA_TAXA_ENTREGA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTaxaEntrega
    SQL.Strings = (
      'select '
      '    tb_taxa_entrega.txe_empresa,'
      '    tb_taxa_entrega.txe_id,'
      '    tb_taxa_entrega.txe_status,'
      '    tb_taxa_entrega.txe_descricao,'
      '    tb_taxa_entrega.txe_valor'
      'from tb_taxa_entrega'
      'where '
      '   ('
      '      (tb_taxa_entrega.txe_empresa = :txe_empresa)'
      '   and '
      '      (tb_taxa_entrega.txe_status <> '#39'I'#39')'
      '   )'
      'order by tb_taxa_entrega.txe_descricao')
    Left = 440
    Top = 112
    ParamData = <
      item
        Name = 'TXE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_TAXA_ENTREGATXE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TXE_ID'
      Origin = 'TXE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_TAXA_ENTREGATXE_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TXE_DESCRICAO'
      Origin = 'TXE_DESCRICAO'
      Size = 50
    end
    object fdqryPESQUISA_TAXA_ENTREGATXE_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'TXE_VALOR'
      Origin = 'TXE_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsPESQUISA_TAXA_ENTREGA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_TAXA_ENTREGA
    Left = 440
    Top = 160
  end
  object fdqryREL_TAXA_ENTREGA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTaxaEntrega
    SQL.Strings = (
      'select'
      '    tb_orcamento.orc_cliente,'
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_nome'
      
        '                                                  else tb_client' +
        'e.cli_rsocial_nome'
      '    end as cli_rsocial_nome,'
      '    tb_cliente.cli_bairro,'
      
        '    (tb_cidade.cid_nome || '#39' - '#39' || tb_estado.est_sigla) as cli_' +
        'cidade,'
      
        '    (tb_orcamento.orc_entregador || '#39' - '#39' || tb_colaborador.col_' +
        'apelido) as orc_entregador,'
      '    case tb_orcamento.orc_tipo_entrega when '#39'E'#39' then '#39'ENTREGA'#39
      '                                       when '#39'R'#39' then '#39'RETIRADA'#39
      '                                       else '#39'INDEFINIDO'#39
      '    end as orc_tipo_entrega,'
      '    case tb_orcamento.orc_tipo_venda when '#39'D'#39' then '#39'DELIVERY'#39
      '    end as orc_tipo_venda,'
      '    tb_orcamento.orc_taxa_entrega,'
      '    tb_taxa_entrega.txe_descricao,'
      
        '    case :pOrdenar when '#39'E'#39' then '#39'Entregador: '#39' || (tb_orcamento' +
        '.orc_entregador || '#39' - '#39' || tb_colaborador.col_apelido)'
      
        '                            else '#39'Bairro: '#39' || tb_cliente.cli_ba' +
        'irro'
      '    end as orc_ordenar,'
      
        '    cast(sum(tb_taxa_entrega.txe_valor) as numeric(15,2)) as orc' +
        '_valor_taxa,'
      '    sum(tb_orcamento.orc_valor_total) as orc_valor_total'
      'from tb_orcamento'
      
        '   left outer join tb_ecf on (tb_orcamento.orc_empresa = tb_ecf.' +
        'ecf_empresa) and (tb_orcamento.orc_ecf = tb_ecf.ecf_id) and (tb_' +
        'ecf.ecf_delivery = '#39'S'#39')'
      
        '   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_' +
        'cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_usuario on (tb_orcamento.orc_usuario = tb_' +
        'usuario.usu_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vende' +
        'dor.vdr_id)'
      
        '   left outer join tb_colaborador on (tb_orcamento.orc_empresa =' +
        ' tb_colaborador.col_empresa) and (tb_orcamento.orc_entregador = ' +
        'tb_colaborador.col_id)'
      
        '   left outer join tb_taxa_entrega on (tb_orcamento.orc_empresa ' +
        '= tb_taxa_entrega.txe_empresa) and (tb_orcamento.orc_taxa_entreg' +
        'a = tb_taxa_entrega.txe_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where'
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_dt_emissao between :orc1 and :orc2)'
      '   and'
      '      (tb_orcamento.orc_tipo_venda = '#39'D'#39')'
      '   and'
      '      (tb_orcamento.orc_status <> '#39'C'#39')'
      '   and'
      '      (tb_orcamento.orc_status_delivery = :pStatus)'
      '   )'
      'group by tb_orcamento.orc_cliente,'
      '         cli_rsocial_nome,'
      '         tb_cliente.cli_bairro,'
      '         cli_cidade,'
      '         orc_entregador,'
      '         orc_tipo_entrega,'
      '         orc_tipo_venda,'
      '         tb_orcamento.orc_taxa_entrega,'
      '         tb_taxa_entrega.txe_descricao,'
      '         orc_ordenar'
      ''
      'order by orc_ordenar, cli_rsocial_nome'
      ''
      '')
    Left = 611
    Top = 112
    ParamData = <
      item
        Name = 'PORDENAR'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORC1'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'ORC2'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PSTATUS'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end>
    object fdqryREL_TAXA_ENTREGAORC_CLIENTE: TIntegerField
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryREL_TAXA_ENTREGACLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_TAXA_ENTREGACLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryREL_TAXA_ENTREGACLI_CIDADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 85
    end
    object fdqryREL_TAXA_ENTREGAORC_ENTREGADOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_ENTREGADOR'
      Origin = 'ORC_ENTREGADOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 94
    end
    object fdqryREL_TAXA_ENTREGAORC_TIPO_ENTREGA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_TIPO_ENTREGA'
      Origin = 'ORC_TIPO_ENTREGA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryREL_TAXA_ENTREGAORC_TIPO_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_TIPO_VENDA'
      Origin = 'ORC_TIPO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryREL_TAXA_ENTREGAORC_TAXA_ENTREGA: TIntegerField
      FieldName = 'ORC_TAXA_ENTREGA'
      Origin = 'ORC_TAXA_ENTREGA'
    end
    object fdqryREL_TAXA_ENTREGATXE_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TXE_DESCRICAO'
      Origin = 'TXE_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryREL_TAXA_ENTREGAORC_ORDENAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_ORDENAR'
      Origin = 'ORC_ORDENAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 58
    end
    object fdqryREL_TAXA_ENTREGAORC_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_TAXA_ENTREGAORC_VALOR_TAXA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_VALOR_TAXA'
      Origin = 'ORC_VALOR_TAXA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbREL_TAXA_ENTREGA: TfrxDBDataset
    UserName = 'frxDBDatasetRelTaxaEntrega'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ORC_CLIENTE=ORC_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CIDADE=CLI_CIDADE'
      'ORC_ENTREGADOR=ORC_ENTREGADOR'
      'ORC_TIPO_ENTREGA=ORC_TIPO_ENTREGA'
      'ORC_TIPO_VENDA=ORC_TIPO_VENDA'
      'ORC_TAXA_ENTREGA=ORC_TAXA_ENTREGA'
      'TXE_DESCRICAO=TXE_DESCRICAO'
      'ORC_ORDENAR=ORC_ORDENAR'
      'ORC_VALOR_TAXA=ORC_VALOR_TAXA'
      'ORC_VALOR_TOTAL=ORC_VALOR_TOTAL')
    DataSet = fdqryREL_TAXA_ENTREGA
    BCDToCurrency = False
    Left = 611
    Top = 160
  end
  object frxREL_TAXA_ENTREGA: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43796.679654664400000000
    ReportOptions.LastChange = 43803.454143726850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure Header1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<vQualOrdem> = '#39'E'#39') then'
      '    mmTitBairro.Text := '#39'Bairro/Cidade'#39
      '  else'
      '    mmTitBairro.Text := '#39'Entregador'#39';'
      ''
      '  if (<vQualTipo> = '#39'S'#39') then'
      '  begin              '
      '    GroupHeader1.Height := 0;'
      '    MasterData1.Height := 0;'
      '    mmQuebra.Visible := False;'
      '    mmCodigo.Visible := False;  '
      '    mmNome.Visible := False;  '
      '    mmBairro.Visible := False;  '
      '    mmValorPedido.Visible := False;  '
      '    mmValorTaxa.Visible := False;'
      '    mmSeparacao.Visible := False;'
      '    mmTitCodigo.Visible := False;  '
      '    mmTitNome.Visible := False;                          '
      '    mmTitBairro.Visible := False;          '
      '    mmTotalGrupo.Visible := True;        '
      '  end'
      '  else'
      '  begin'
      '    mmTotalGrupo.Visible := False;                     '
      '  end;            '
      'end;'
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      '  '
      '  if <vQualOrdem> = '#39'E'#39' then'
      '  begin              '
      
        '    mmBairro.Text := <frxDBDatasetRelTaxaEntrega."CLI_BAIRRO"> +' +
        ' '
      '                     '#39' - '#39' + '
      '                     <frxDBDatasetRelTaxaEntrega."CLI_CIDADE">;'
      '  end                             '
      '  else'
      '  begin              '
      
        '    mmBairro.Text := <frxDBDatasetRelTaxaEntrega."ORC_ENTREGADOR' +
        '">;           '
      '  end;              '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 611
    Top = 211
    Datasets = <
      item
        DataSet = frxdbREL_TAXA_ENTREGA
        DataSetName = 'frxDBDatasetRelTaxaEntrega'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vQualOrdem'
        Value = Null
      end
      item
        Name = 'vQualTipo'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = ''
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelTaxaDeEntrega: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 196.535560000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_TAXA_ENTREGA
        DataSetName = 'frxDBDatasetRelTaxaEntrega'
        RowCount = 0
        object Memo29: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object mmNome: TfrxMemoView
          Left = 49.385900000000000000
          Top = 1.889763780000000000
          Width = 233.196801570000000000
          Height = 15.118110240000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxdbREL_TAXA_ENTREGA
          DataSetName = 'frxDBDatasetRelTaxaEntrega'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRelTaxaEntrega."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmValorPedido: TfrxMemoView
          Left = 562.630180000000000000
          Top = 1.889763780000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'ORC_VALOR_TOTAL'
          DataSet = frxdbREL_TAXA_ENTREGA
          DataSetName = 'frxDBDatasetRelTaxaEntrega'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelTaxaEntrega."ORC_VALOR_TOTAL"]')
          ParentFont = False
        end
        object mmCodigo: TfrxMemoView
          Left = 2.118120000000000000
          Top = 1.889763780000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataField = 'ORC_CLIENTE'
          DataSet = frxdbREL_TAXA_ENTREGA
          DataSetName = 'frxDBDatasetRelTaxaEntrega'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelTaxaEntrega."ORC_CLIENTE"]')
          ParentFont = False
        end
        object mmBairro: TfrxMemoView
          Left = 285.480520000000000000
          Top = 1.889763780000000000
          Width = 274.771631570000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_TAXA_ENTREGA
          DataSetName = 'frxDBDatasetRelTaxaEntrega'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object mmValorTaxa: TfrxMemoView
          Left = 640.181510000000000000
          Top = 1.889763780000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'ORC_VALOR_TAXA'
          DataSet = frxdbREL_TAXA_ENTREGA
          DataSetName = 'frxDBDatasetRelTaxaEntrega'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelTaxaEntrega."ORC_VALOR_TAXA"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 26.456710000000000000
        Top = 366.614410000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Top = 3.000000000000000000
          Width = 619.842920000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 642.520100000000000000
          Top = 3.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 109.606370000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'Header1OnBeforePrint'
        object Memo1: TfrxMemoView
          Top = 88.826840000000000000
          Width = 718.110187400000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779530000000000000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 3.779530000000000000
          Top = 38.015770000000000000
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
        object Memo14: TfrxMemoView
          Left = 3.779530000000000000
          Top = 68.031540000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          Left = 155.740260000000000000
          Top = 68.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          Left = 68.811070000000000000
          Top = 68.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 396.850637800000000000
          Top = 3.779530000000000000
          Width = 317.480288110000000000
          Height = 52.913407800000000000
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
        object Memo17: TfrxMemoView
          Left = 196.535560000000000000
          Top = 68.031540000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object mmTitNome: TfrxMemoView
          Left = 49.385900000000000000
          Top = 90.708720000000000000
          Width = 233.196801570000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nome Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 562.630180000000000000
          Top = 90.708720000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pedido')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTitCodigo: TfrxMemoView
          Left = 2.118120000000000000
          Top = 90.708720000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 640.181510000000000000
          Top = 90.708720000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Taxa')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTitBairro: TfrxMemoView
          Left = 285.480520000000000000
          Top = 90.708720000000000000
          Width = 274.771631570000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 151.181200000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDatasetRelTaxaEntrega."ORC_ORDENAR"'
        object mmSeparacao: TfrxMemoView
          Top = 0.755905511811024000
          Width = 718.110187400000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object mmQuebra: TfrxMemoView
          Left = 1.779530000000000000
          Top = 2.000000000000000000
          Width = 695.433520000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetCxAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetRelTaxaEntrega."ORC_ORDENAR"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 238.110390000000000000
        Width = 718.110700000000000000
        object Memo30: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 434.645781570000000000
          Top = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 562.630180000000000000
          Top = 3.779530000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_TAXA_ENTREGA
          DataSetName = 'frxDBDatasetRelTaxaEntrega'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelTaxaEntrega."ORC_VALOR_TOTAL">,MasterData1)' +
              ']')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 640.181510000000000000
          Top = 3.779530000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_TAXA_ENTREGA
          DataSetName = 'frxDBDatasetRelTaxaEntrega'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetRelTaxaEntrega."ORC_VALOR_TAXA">,MasterData1)]')
          ParentFont = False
        end
        object mmTotalGrupo: TfrxMemoView
          Left = 2.118120000000000000
          Top = 3.779530000000000000
          Width = 430.866420000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetCxAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetRelTaxaEntrega."ORC_ORDENAR"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 515.559370000000000000
          Top = 3.779530000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_TAXA_ENTREGA
          DataSetName = 'frxDBDatasetRelTaxaEntrega'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 321.260050000000000000
        Width = 718.110700000000000000
        object Memo28: TfrxMemoView
          Left = 400.630011570000000000
          Top = 3.779530000000000000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 562.630180000000000000
          Top = 3.779530000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_TAXA_ENTREGA
          DataSetName = 'frxDBDatasetRelTaxaEntrega'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelTaxaEntrega."ORC_VALOR_TOTAL">,MasterData1)' +
              ']')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 640.181510000000000000
          Top = 3.779530000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_TAXA_ENTREGA
          DataSetName = 'frxDBDatasetRelTaxaEntrega'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetRelTaxaEntrega."ORC_VALOR_TAXA">,MasterData1)]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 515.559370000000000000
          Top = 3.779530000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_TAXA_ENTREGA
          DataSetName = 'frxDBDatasetRelTaxaEntrega'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
end
