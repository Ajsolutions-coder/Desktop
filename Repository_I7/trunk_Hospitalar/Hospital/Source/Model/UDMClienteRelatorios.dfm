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
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 45999.716608587970000000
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
      'begin'
      ''
      'end.')
    Left = 112
    Top = 168
    Datasets = <
      item
        DataSet = frxDBRelatorioNovosClientes
        DataSetName = 'frxDBRelatorioNovosClientes'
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
  end
end
