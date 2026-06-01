object DMClienteRelatorios: TDMClienteRelatorios
  Height = 732
  Width = 1323
  object fdqryRelatorioNovosClientes: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMCliente.fdtrnsCliente
    SQL.Strings = (
      'SELECT  '
      '   tb_cliente.cli_id,'
      '   tb_cliente.cli_cnpj_cpf,'
      '   tb_cliente.cli_grupo,'
      '   TRIM(tb_cliente.cli_rsocial_nome) AS cli_rsocial_nome,'
      '   tb_cliente.cli_fantasia_apelido,'
      '   tb_cliente.cli_limite_credito,'
      '   tb_cliente.cli_vcto_boleto,'
      '   tb_cliente.cli_dt_cadastro,'
      '   CASE tb_cliente.cli_especial '
      '       WHEN '#39'S'#39' THEN '#39'SIM'#39
      '       ELSE '#39'NAO'#39
      '   END AS cli_especial,'
      '   tb_cliente.cli_esp_percentual_desconto,'
      '   CASE tb_cliente.cli_status '
      '       WHEN '#39'A'#39' THEN '#39'ATIVO'#39
      '       WHEN '#39'I'#39' THEN '#39'INATIVO'#39
      '   END AS cli_status,'
      '   tb_cliente.cli_endereco,'
      '   tb_cliente.cli_numero, '
      '   tb_cliente.cli_bairro,'
      '   tb_cidade.cid_nome,'
      '   tb_estado.est_sigla,'
      '   tb_cliente_emp.cli_rsocial_nome AS emp_razao_social,'
      '   COALESCE(TRIM(tb_cliente.cli_celular), '#39#39') ||'
      '    CASE '
      
        '        WHEN (tb_cliente.cli_celular IS NOT NULL AND tb_cliente.' +
        'cli_telefone IS NOT NULL) THEN '#39'/'#39' '
      '        ELSE '#39#39' '
      '    END ||'
      '    COALESCE(TRIM(tb_cliente.cli_telefone), '#39#39') ||'
      '    CASE '
      
        '        WHEN ((tb_cliente.cli_celular IS NOT NULL OR tb_cliente.' +
        'cli_telefone IS NOT NULL) '
      '              AND tb_cliente.cli_fax IS NOT NULL) THEN '#39'/'#39' '
      '        ELSE '#39#39' '
      '    END ||'
      '    COALESCE(TRIM(tb_cliente.cli_fax), '#39#39') AS cli_telefone,'
      '   tb_cliente.cli_dt_cadastro,'
      '   COALESCE(('
      '      SELECT tb_cli_grupo.cli_rsocial_nome'
      '      FROM tb_cliente tb_cli_grupo'
      '      WHERE tb_cli_grupo.cli_empresa = :cli_empresa'
      '        AND tb_cli_grupo.cli_id      = tb_cliente.cli_grupo'
      '   ), '#39'PLANO PREFERENCIAL'#39') AS clig_descricao'
      'FROM tb_cliente'
      '   LEFT JOIN tb_cliente tb_cliente_emp '
      '       ON tb_cliente_emp.cli_empresa = tb_cliente.cli_empresa'
      '      AND tb_cliente_emp.cli_id      = tb_cliente.cli_grupo'
      '   LEFT JOIN tb_cidade '
      '       ON tb_cliente.cli_cidade      = tb_cidade.cid_id'
      '   LEFT JOIN tb_estado '
      '       ON tb_cidade.cid_estado       = tb_estado.est_id'
      'WHERE'
      '      tb_cliente.cli_empresa      = :cli_empresa'
      '  AND tb_cliente.cli_dt_cadastro BETWEEN :data1 AND :data2'
      '  AND coalesce(tb_cliente.cli_status, '#39'A'#39') <> '#39'I'#39
      '  AND ('
      
        '        (:pTipo = '#39'P'#39' AND (tb_cliente.cli_tipo_pessoa = '#39'F'#39') AND' +
        ' (COALESCE(tb_cliente.cli_grupo, 0) = 23888))  -- Preferencial'
      '     OR (:pTipo = '#39'E'#39' AND (tb_cliente.cli_tipo_pessoa = '#39'F'#39')'
      
        '                      AND (COALESCE(tb_cliente.cli_grupo, 0) <> ' +
        '23888)'
      
        '                      AND (COALESCE(tb_cliente.cli_grupo, 0) <> ' +
        '0))   -- Empresarial'
      '      )'
      ''
      'ORDER BY'
      '   clig_descricao,'
      '   TRIM(tb_cliente_emp.cli_rsocial_nome),'
      '   TRIM(tb_cliente.cli_rsocial_nome);'
      '')
    Left = 112
    Top = 52
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA1'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA2'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PTIPO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end>
    object fdqryRelatorioNovosClientesCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRelatorioNovosClientesCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRelatorioNovosClientesCLI_FANTASIA_APELIDO: TStringField
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryRelatorioNovosClientesCLI_LIMITE_CREDITO: TBCDField
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryRelatorioNovosClientesCLI_VCTO_BOLETO: TIntegerField
      FieldName = 'CLI_VCTO_BOLETO'
      Origin = 'CLI_VCTO_BOLETO'
    end
    object fdqryRelatorioNovosClientesCLI_ESPECIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ESPECIAL'
      Origin = 'CLI_ESPECIAL'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryRelatorioNovosClientesCLI_ESP_PERCENTUAL_DESCONTO: TBCDField
      FieldName = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Origin = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryRelatorioNovosClientesCLI_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryRelatorioNovosClientesCLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryRelatorioNovosClientesCLI_NUMERO: TStringField
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryRelatorioNovosClientesCLI_BAIRRO: TStringField
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryRelatorioNovosClientesCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRelatorioNovosClientesEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryRelatorioNovosClientesCLI_GRUPO: TIntegerField
      FieldName = 'CLI_GRUPO'
      Origin = 'CLI_GRUPO'
    end
    object fdqryRelatorioNovosClientesEMP_RAZAO_SOCIAL: TStringField
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryRelatorioNovosClientesCLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryRelatorioNovosClientesCLI_DT_CADASTRO: TDateField
      FieldName = 'CLI_DT_CADASTRO'
      Origin = 'CLI_DT_CADASTRO'
    end
    object fdqryRelatorioNovosClientesCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
      Size = 62
    end
    object fdqryRelatorioNovosClientesCLIG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxDBRelatorioNovosClientes: TfrxDBDataset
    UserName = 'frxDBRelatorioNovosClientes'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CLI_ID=CLI_ID'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_FANTASIA_APELIDO=CLI_FANTASIA_APELIDO'
      'CLI_LIMITE_CREDITO=CLI_LIMITE_CREDITO'
      'CLI_VCTO_BOLETO=CLI_VCTO_BOLETO'
      'CLI_ESPECIAL=CLI_ESPECIAL'
      'CLI_ESP_PERCENTUAL_DESCONTO=CLI_ESP_PERCENTUAL_DESCONTO'
      'CLI_STATUS=CLI_STATUS'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA'
      'CLI_GRUPO=CLI_GRUPO'
      'EMP_RAZAO_SOCIAL=EMP_RAZAO_SOCIAL'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_DT_CADASTRO=CLI_DT_CADASTRO'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLIG_DESCRICAO=CLIG_DESCRICAO')
    DataSet = fdqryRelatorioNovosClientes
    BCDToCurrency = False
    DataSetOptions = []
    Left = 112
    Top = 109
  end
  object frxRelatorioNovosClientes: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 46118.451305254630000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      ''
      'end;'
      ''
      ''
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ''
      '  if <vTipo> = '#39'E'#39' then'
      '    ReportSummary1.Visible := True;'
      'end;'
      ''
      'procedure MasterData2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha1.Color := $00EBEBEB'
      '  else'
      '   mmoLinha1.Color := clWhite;  '
      'end;'
      ''
      'procedure MasterData2OnAfterPrint(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 112
    Top = 168
    Datasets = <
      item
        DataSet = frxDBRelatorioNovosClientes
        DataSetName = 'frxDBRelatorioNovosClientes'
      end
      item
        DataSet = frxDBRelatorioNovosDependentes
        DataSetName = 'frxDBRelatorioNovosDependentes'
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
        Name = 'vTipo'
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
    object RelNovosPlanos: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      PrintIfEmpty = False
      OnBeforePrint = 'PageHeader1OnBeforePrint'
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 215.433210000000000000
        Width = 755.906000000000000000
        OnAfterPrint = 'MasterData1OnAfterPrint'
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxDBRelatorioNovosClientes
        DataSetName = 'frxDBRelatorioNovosClientes'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          LineSpacing = 3.000000000000000000
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 2.731910950000000000
          Top = 1.889763780000010000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          DataField = 'CLI_ID'
          DataSet = frxDBRelatorioNovosClientes
          DataSetName = 'frxDBRelatorioNovosClientes'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBRelatorioNovosClientes."CLI_ID"]')
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 54.385454260000000000
          Top = 1.889763780000000000
          Width = 464.709648100000000000
          Height = 15.118110240000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxDBRelatorioNovosClientes
          DataSetName = 'frxDBRelatorioNovosClientes'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBRelatorioNovosClientes."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          AllowVectorExport = True
          Left = 679.017625240000000000
          Top = 1.889763780000000000
          Width = 75.253247140000000000
          Height = 15.118110240000000000
          DataField = 'CLI_DT_CADASTRO'
          DataSet = frxDBRelatorioNovosClientes
          DataSetName = 'frxDBRelatorioNovosClientes'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBRelatorioNovosClientes."CLI_DT_CADASTRO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 522.803030950000000000
          Top = 1.889763780000000000
          Width = 154.623377140000000000
          Height = 15.118110240000000000
          DataField = 'CID_NOME'
          DataSet = frxDBRelatorioNovosClientes
          DataSetName = 'frxDBRelatorioNovosClientes'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBRelatorioNovosClientes."CID_NOME"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 89.952755910000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Width = 752.126470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Listagem Novos Planos ')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 54.252010000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 152.740260000000000000
          Top = 54.252053940000000000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 32.133890000000000000
          Width = 748.346940000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 71.488188976378000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 2.731910950000000000
          Top = 72.874145120000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 54.385454260000000000
          Top = 72.874145120000000000
          Width = 464.709648100000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo14OnBeforePrint'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 522.803030950000000000
          Top = 72.874145120000000000
          Width = 154.623377140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Cidade')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 679.017625240000000000
          Top = 72.874145120000000000
          Width = 75.253247140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data Cadastro')
          ParentFont = False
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
        Top = 170.078850000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBRelatorioNovosClientes."CLIG_DESCRICAO"'
        object Memo9: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          DataSet = DMCliente.frxdbdtstREL_POSITIVACAO_SINTETICO
          DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            'Empresa: [frxDBRelatorioNovosClientes."CLIG_DESCRICAO"]')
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
        Frame.Typ = [ftTop, ftBottom]
        Height = 22.677180000000000000
        Top = 257.008040000000000000
        Width = 755.906000000000000000
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 2.897650000000000000
          Top = 0.779530000000000000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Cadastro: [COUNT(MasterData1)]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftTop, ftBottom]
        Height = 22.677180000000000000
        Top = 340.157700000000000000
        Visible = False
        Width = 755.906000000000000000
        OnBeforePrint = 'ReportSummary1OnBeforePrint'
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 2.897650000000000000
          Top = 1.755905510000000000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Cadastro: [COUNT(MasterData1)]')
        end
      end
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      PrintIfEmpty = False
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 215.433210000000000000
        Width = 755.906000000000000000
        OnAfterPrint = 'MasterData2OnAfterPrint'
        OnBeforePrint = 'MasterData2OnBeforePrint'
        DataSet = frxDBRelatorioNovosDependentes
        DataSetName = 'frxDBRelatorioNovosDependentes'
        RowCount = 0
        object mmoLinha1: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          LineSpacing = 3.000000000000000000
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 242.731910950000000000
          Top = 1.889763780000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          DataField = 'DEP_ID'
          DataSet = frxDBRelatorioNovosDependentes
          DataSetName = 'frxDBRelatorioNovosDependentes'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBRelatorioNovosDependentes."DEP_ID"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 294.385454260000000000
          Top = 1.889763780000000000
          Width = 253.055968100000000000
          Height = 15.118110240000000000
          DataField = 'DEP_NOME'
          DataSet = frxDBRelatorioNovosDependentes
          DataSetName = 'frxDBRelatorioNovosDependentes'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBRelatorioNovosDependentes."DEP_NOME"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 679.017625240000000000
          Top = 1.889763780000000000
          Width = 75.253247140000000000
          Height = 15.118110240000000000
          DataField = 'DEP_DT_CADASTRO'
          DataSet = frxDBRelatorioNovosDependentes
          DataSetName = 'frxDBRelatorioNovosDependentes'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBRelatorioNovosDependentes."DEP_DT_CADASTRO"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 550.803030950000000000
          Top = 1.889763780000000000
          Width = 124.387137140000000000
          Height = 15.118110240000000000
          DataField = 'CID_NOME'
          DataSet = frxDBRelatorioNovosDependentes
          DataSetName = 'frxDBRelatorioNovosDependentes'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBRelatorioNovosDependentes."CID_NOME"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 1.731774260000000000
          Top = 1.889763780000000000
          Width = 237.937848100000000000
          Height = 15.118110240000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxDBRelatorioNovosDependentes
          DataSetName = 'frxDBRelatorioNovosDependentes'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBRelatorioNovosDependentes."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
      end
      object PageHeader2: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 89.952755910000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Width = 752.126470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Listagem Cadastro Dependentes')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 54.252010000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 152.740260000000000000
          Top = 54.252053940000000000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 32.133890000000000000
          Width = 748.346940000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 71.488188980000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 242.731910950000000000
          Top = 72.874145120000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 294.385454260000000000
          Top = 72.874145120000000000
          Width = 253.055968100000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo14OnBeforePrint'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 550.803030950000000000
          Top = 72.874145120000000000
          Width = 124.387137140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cidade')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 679.017625240000000000
          Top = 72.874145120000000000
          Width = 75.253247140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data Cadastro')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 1.731774260000000000
          Top = 72.874145120000000000
          Width = 136.063040940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Titular')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 170.078850000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBRelatorioNovosDependentes."DEP_QUEBRA"'
        object Memo35: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          DataSet = DMCliente.frxdbdtstREL_POSITIVACAO_SINTETICO
          DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            
              'Titular: [frxDBRelatorioNovosDependentes."CLI_GRUPO"] - [frxDBRe' +
              'latorioNovosDependentes."DEP_QUEBRA"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftTop, ftBottom]
        Height = 22.677180000000000000
        Top = 257.008040000000000000
        Width = 755.906000000000000000
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 2.897650000000000000
          Top = 0.779530000000000000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Cadastro: [COUNT(MasterData2)]')
        end
      end
      object ReportSummary2: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftTop, ftBottom]
        Height = 22.677180000000000000
        Top = 340.157700000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'ReportSummary1OnBeforePrint'
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 2.897650000000000000
          Top = 1.755905510000000000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Cadastro: [COUNT(MasterData2)]')
        end
      end
    end
  end
  object fdqryRelatorioNovosDependentes: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMCliente.fdtrnsCliente
    SQL.Strings = (
      'SELECT'
      '   d.dep_id,'
      '   d.dep_cpf,'
      '   c.cli_grupo,'
      '   d.dep_nome,'
      '   c.cli_limite_credito,'
      '   c.cli_vcto_boleto,'
      '   d.dep_dt_cadastro,'
      '   '#39'NAO'#39' AS cli_especial,'
      '   0 AS cli_esp_percentual_desconto,'
      
        '   CASE d.dep_status WHEN '#39'A'#39' THEN '#39'ATIVO'#39' ELSE '#39'INATIVO'#39' END AS' +
        ' cli_status,'
      '   d.dep_endereco,'
      '   d.dep_numero,'
      '   d.dep_bairro,'
      '   cid.cid_nome,'
      '   est.est_sigla,'
      '   COALESCE(TRIM(d.dep_celular), '#39#39') AS cli_telefone,   '
      '   CASE '
      
        '       WHEN c.cli_tipo_pessoa = '#39'F'#39' AND COALESCE(c.cli_grupo, 0)' +
        ' NOT IN (0, 23888) THEN cli_emp.cli_rsocial_nome'
      '       ELSE TRIM(c.cli_rsocial_nome)'
      '   END AS dep_quebra,'
      '   TRIM(c.cli_rsocial_nome) AS cli_rsocial_nome'
      'FROM tb_dependente d'
      
        '   INNER JOIN tb_cliente c ON (c.cli_id = d.dep_cliente AND c.cl' +
        'i_empresa = d.dep_empresa) and (coalesce(c.cli_status, '#39'A'#39') <> '#39 +
        'I'#39')'
      
        '   LEFT JOIN tb_cliente cli_emp ON (cli_emp.cli_id = c.cli_grupo' +
        ' AND cli_emp.cli_empresa = c.cli_empresa) and (coalesce(cli_emp.' +
        'cli_status, '#39'A'#39') <> '#39'I'#39')'
      '   LEFT JOIN tb_cidade cid ON (d.dep_cidade = cid.cid_id)'
      '   LEFT JOIN tb_estado est ON (cid.cid_estado = est.est_id)'
      'WHERE d.dep_empresa = :cli_empresa'
      '  AND d.dep_dt_cadastro BETWEEN :data1 AND :data2'
      '  AND d.dep_dt_cadastro <> c.cli_dt_cadastro '
      '  AND ('
      
        '        (:pTipo = '#39'P'#39' AND c.cli_tipo_pessoa = '#39'F'#39' AND COALESCE(c' +
        '.cli_grupo, 0) = 23888) '
      
        '     OR (:pTipo = '#39'E'#39' AND c.cli_tipo_pessoa = '#39'F'#39' AND COALESCE(c' +
        '.cli_grupo, 0) NOT IN (0, 23888))'
      '      )'
      'ORDER BY 17, 18, 4;')
    Left = 296
    Top = 60
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA1'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA2'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PTIPO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end>
    object fdqryRelatorioNovosDependentesDEP_ID: TIntegerField
      FieldName = 'DEP_ID'
      Origin = 'DEP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRelatorioNovosDependentesDEP_CPF: TStringField
      FieldName = 'DEP_CPF'
      Origin = 'DEP_CPF'
      Size = 11
    end
    object fdqryRelatorioNovosDependentesCLI_GRUPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_GRUPO'
      Origin = 'CLI_GRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelatorioNovosDependentesDEP_NOME: TStringField
      FieldName = 'DEP_NOME'
      Origin = 'DEP_NOME'
      Size = 100
    end
    object fdqryRelatorioNovosDependentesCLI_LIMITE_CREDITO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelatorioNovosDependentesCLI_VCTO_BOLETO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_VCTO_BOLETO'
      Origin = 'CLI_VCTO_BOLETO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelatorioNovosDependentesDEP_DT_CADASTRO: TDateField
      FieldName = 'DEP_DT_CADASTRO'
      Origin = 'DEP_DT_CADASTRO'
    end
    object fdqryRelatorioNovosDependentesCLI_ESPECIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ESPECIAL'
      Origin = 'CLI_ESPECIAL'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryRelatorioNovosDependentesCLI_ESP_PERCENTUAL_DESCONTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Origin = 'CLI_ESP_PERCENTUAL_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelatorioNovosDependentesCLI_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryRelatorioNovosDependentesDEP_ENDERECO: TStringField
      FieldName = 'DEP_ENDERECO'
      Origin = 'DEP_ENDERECO'
      Size = 100
    end
    object fdqryRelatorioNovosDependentesDEP_NUMERO: TStringField
      FieldName = 'DEP_NUMERO'
      Origin = 'DEP_NUMERO'
      Size = 10
    end
    object fdqryRelatorioNovosDependentesDEP_BAIRRO: TStringField
      FieldName = 'DEP_BAIRRO'
      Origin = 'DEP_BAIRRO'
      Size = 50
    end
    object fdqryRelatorioNovosDependentesCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRelatorioNovosDependentesEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryRelatorioNovosDependentesCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelatorioNovosDependentesDEP_QUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEP_QUEBRA'
      Origin = 'DEP_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRelatorioNovosDependentesCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxDBRelatorioNovosDependentes: TfrxDBDataset
    UserName = 'frxDBRelatorioNovosDependentes'
    CloseDataSource = False
    FieldAliases.Strings = (
      'DEP_ID=DEP_ID'
      'DEP_CPF=DEP_CPF'
      'CLI_GRUPO=CLI_GRUPO'
      'DEP_NOME=DEP_NOME'
      'CLI_LIMITE_CREDITO=CLI_LIMITE_CREDITO'
      'CLI_VCTO_BOLETO=CLI_VCTO_BOLETO'
      'DEP_DT_CADASTRO=DEP_DT_CADASTRO'
      'CLI_ESPECIAL=CLI_ESPECIAL'
      'CLI_ESP_PERCENTUAL_DESCONTO=CLI_ESP_PERCENTUAL_DESCONTO'
      'CLI_STATUS=CLI_STATUS'
      'DEP_ENDERECO=DEP_ENDERECO'
      'DEP_NUMERO=DEP_NUMERO'
      'DEP_BAIRRO=DEP_BAIRRO'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA'
      'CLI_TELEFONE=CLI_TELEFONE'
      'DEP_QUEBRA=DEP_QUEBRA'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME')
    DataSet = fdqryRelatorioNovosDependentes
    BCDToCurrency = False
    DataSetOptions = []
    Left = 296
    Top = 117
  end
end
