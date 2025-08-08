inherited frmRelCarteirinhaPreferencial: TfrmRelCarteirinhaPreferencial
  Caption = 'Imprimir Carteirinha'
  ClientHeight = 616
  ClientWidth = 1208
  OnClose = FormClose
  ExplicitWidth = 1220
  ExplicitHeight = 654
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 556
    Width = 1208
    ExplicitTop = 555
    ExplicitWidth = 1204
    inherited btnCancelar: TBitBtn
      Left = 962
      ExplicitLeft = 958
      ExplicitTop = 2
    end
    inherited btnConfirmar: TBitBtn
      Left = 1084
      OnClick = btnConfirmarClick
      ExplicitLeft = 1080
      ExplicitTop = 2
    end
  end
  inherited pnlDados: TPanel
    Width = 1208
    Height = 556
    ExplicitWidth = 1204
    ExplicitHeight = 555
    inherited pgcManutencao: TPageControl
      Width = 1204
      Height = 552
      ExplicitWidth = 1200
      ExplicitHeight = 551
      inherited tsFiltros: TTabSheet
        Caption = 'Por Empresa'
        ExplicitWidth = 1196
        ExplicitHeight = 524
        inherited pnlFiltros: TPanel
          Width = 1196
          Height = 524
          ExplicitWidth = 1192
          ExplicitHeight = 523
          object pnlFiltro2: TPanel
            Left = 2
            Top = 2
            Width = 1192
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitWidth = 1188
            object grpCliente: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 1178
              Height = 69
              Align = alClient
              Caption = '| Empresa |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 1174
              DesignSize = (
                1178
                69)
              object edtNomeCliente: TEdit
                Left = 86
                Top = 32
                Width = 1082
                Height = 21
                TabStop = False
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                ExplicitWidth = 1078
              end
              object edtCodigoCliente: TJvComboEdit
                Left = 11
                Top = 32
                Width = 69
                Height = 21
                Alignment = taCenter
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000120B0000120B00000000000000000000FF00FF314B62
                  AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
                  325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
                  106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
                  379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
                  00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
                  9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
                  A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
                  FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
                  DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
                  FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
                  D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
                  F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
                  C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
                  FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
                  DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
                  B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
                  FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
                  D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
                  C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
                  BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
                  F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
                  A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
                  E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
                  6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
                  9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                TabOrder = 1
                Text = ''
                OnButtonClick = edtCodigoClienteButtonClick
              end
            end
          end
          object pnlTitular: TPanel
            Left = 2
            Top = 85
            Width = 1192
            Height = 437
            Align = alClient
            TabOrder = 1
            ExplicitWidth = 1188
            ExplicitHeight = 436
            object grpTitular: TGroupBox
              Left = 1
              Top = 1
              Width = 1190
              Height = 435
              Align = alClient
              Caption = '| Colaboradores |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 1186
              ExplicitHeight = 434
              object cxgrdCadastro1: TcxGrid
                Left = 2
                Top = 15
                Width = 1186
                Height = 418
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                ExplicitWidth = 1182
                ExplicitHeight = 417
                object cxgrdbtblvw1: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = dsLISTA_COLABORADORES
                  DataController.Filter.Options = [fcoCaseInsensitive]
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'CLI_STATUS'
                    end>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.InfoText = 'Clique aqui para definir filtro'
                  FilterRow.Visible = True
                  FilterRow.ApplyChanges = fracImmediately
                  OptionsCustomize.ColumnsQuickCustomization = True
                  OptionsData.CancelOnExit = False
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Editing = False
                  OptionsData.Inserting = False
                  OptionsSelection.MultiSelect = True
                  OptionsSelection.CellMultiSelect = True
                  OptionsSelection.CheckBoxVisibility = [cbvDataRow, cbvGroupRow, cbvColumnHeader]
                  OptionsSelection.HideSelection = True
                  OptionsSelection.InvertSelect = False
                  OptionsView.CellAutoHeight = True
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxgrdbclmn1: TcxGridDBColumn
                    DataBinding.FieldName = 'CLI_ID'
                    Width = 65
                  end
                  object cxgrdbclmn2: TcxGridDBColumn
                    Caption = 'Nome'
                    DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                    Width = 307
                  end
                  object cxgrdbclmn3: TcxGridDBColumn
                    Caption = 'CPF'
                    DataBinding.FieldName = 'CLI_CNPJ_CPF'
                    Width = 108
                  end
                  object cxgrdbclmn4: TcxGridDBColumn
                    DataBinding.FieldName = 'CID_NOME'
                    Width = 153
                  end
                  object cxgrdbclmn5: TcxGridDBColumn
                    DataBinding.FieldName = 'Identidade'
                  end
                  object cxgrdbclmn6: TcxGridDBColumn
                    DataBinding.FieldName = 'CLI_ENDERECO'
                  end
                  object cxgrdbclmn7: TcxGridDBColumn
                    DataBinding.FieldName = 'CLI_COMPLEMENTO'
                  end
                  object cxgrdbclmn8: TcxGridDBColumn
                    DataBinding.FieldName = 'CLI_NUMERO'
                  end
                  object cxgrdbclmn9: TcxGridDBColumn
                    DataBinding.FieldName = 'CLI_BAIRRO'
                  end
                  object cxgrdbclmn10: TcxGridDBColumn
                    DataBinding.FieldName = 'CLI_CEP'
                  end
                  object cxgrdbclmn11: TcxGridDBColumn
                    DataBinding.FieldName = 'EST_SIGLA'
                    Width = 24
                  end
                  object cxgrdbclmn12: TcxGridDBColumn
                    DataBinding.FieldName = 'CLI_TELEFONE'
                  end
                  object cxgrdbclmn13: TcxGridDBColumn
                    DataBinding.FieldName = 'CLI_FAX'
                  end
                  object cxgrdbclmn14: TcxGridDBColumn
                    DataBinding.FieldName = 'CLI_CELULAR'
                  end
                  object cxgrdbclmn15: TcxGridDBColumn
                    DataBinding.FieldName = 'CLI_EMAIL'
                  end
                  object cxgrdbclmn16: TcxGridDBColumn
                    DataBinding.FieldName = 'CLI_CONTATO'
                  end
                  object cxgrdbclmn17: TcxGridDBColumn
                    DataBinding.FieldName = 'CLI_DT_CADASTRO'
                    Width = 70
                  end
                  object cxgrdbclmnCadastroDBTableView1CLI_DT_NASCIMENTO: TcxGridDBColumn
                    Caption = 'Dt. Nasc'
                    DataBinding.FieldName = 'CLI_DT_NASCIMENTO'
                    Width = 70
                  end
                end
                object cxgrdlvl1: TcxGridLevel
                  GridView = cxgrdbtblvw1
                end
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 1196
        ExplicitHeight = 524
        inherited pnlConfRDPrint: TPanel
          Width = 1196
          Height = 524
          ExplicitWidth = 1196
          ExplicitHeight = 524
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 848
    Top = 161
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 856
    Top = 225
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 880
    Top = 121
    PixelsPerInch = 96
  end
  object dsLISTA_COLABORADORES: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_COLABORADORES
    Left = 832
    Top = 344
  end
  object fdqryLISTA_COLABORADORES: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_empresa,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_regiao,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cidade,'
      '    tb_cliente.cli_cep,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_nome,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_fax,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_email,'
      '    tb_cliente.cli_contato,'
      '    tb_cliente.cli_observacao,'
      '    tb_cliente.cli_dt_cadastro,'
      '    tb_cliente.cli_dt_nascimento,'
      '    tb_cliente.cli_comprador_autorizado_1,'
      '    tb_cliente.cli_comprador_autorizado_2,'
      '    tb_cliente.cli_tel_comp_autorizado_1,'
      '    tb_cliente.cli_tel_comp_autorizado_2,'
      '    tb_cliente.cli_limite_credito,'
      '    tb_cliente.cli_nacionalidade,'
      '    tb_cliente.cli_estado_civil,'
      '    tb_cliente.cli_profissao,'
      '    tb_cliente.cli_status,'
      '    tb_cliente.cli_vendedor,'
      '    tb_cliente.cli_rede,'
      '    tb_cliente.cli_dt_inicio,'
      '    tb_cliente.cli_parentesco,'
      '    tb_cliente.cli_carteira,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_f' +
        'antasia_apelido) as vdr_fantasia_apelido,'
      '    tb_regiao.reg_descricao,'
      '    coalesce(tb_cliente.cli_contrato, '#39'N'#39') as cli_contrato,'
      '    case when (tb_cliente.cli_gerar_boletos = '#39'S'#39') then '#39'SIM'#39
      '                                                   else '#39'NAO'#39
      '    end as cli_gerar_boletos,'
      '    tb_cliente.cli_grupo,'
      '    (select tb_cli_grupo.cli_rsocial_nome'
      '     from tb_cliente tb_cli_grupo'
      '     where'
      '         (tb_cli_grupo.cli_empresa = :cli_empresa)'
      '       and'
      
        '         (tb_cli_grupo.cli_id = tb_cliente.cli_grupo)) as clig_d' +
        'escricao'
      'from tb_cliente'
      
        '   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_v' +
        'endedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.' +
        'vdr_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      'where'
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)  '
      '    and'
      '      (tb_cliente.cli_status <> '#39'I'#39')    '
      '    and'
      '      (tb_cliente.cli_grupo = :cli_grupo)'
      '   )'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 832
    Top = 296
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CLI_GRUPO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_COLABORADORESCLI_EMPRESA: TIntegerField
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COLABORADORESCLI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COLABORADORESCLI_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      Size = 1
    end
    object fdqryLISTA_COLABORADORESCLI_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_COLABORADORESCLI_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTA_COLABORADORESCLI_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_COLABORADORESCLI_IE_RG: TStringField
      DisplayLabel = 'IE / RG'
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryLISTA_COLABORADORESCLI_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_COLABORADORESCLI_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
    end
    object fdqryLISTA_COLABORADORESCLI_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryLISTA_COLABORADORESCLI_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_COLABORADORESCLI_CIDADE: TIntegerField
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
    end
    object fdqryLISTA_COLABORADORESCLI_CEP: TStringField
      DisplayLabel = 'Cep'
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryLISTA_COLABORADORESCLI_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryLISTA_COLABORADORESCLI_FAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'CLI_FAX'
      Origin = 'CLI_FAX'
    end
    object fdqryLISTA_COLABORADORESCLI_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
    end
    object fdqryLISTA_COLABORADORESCLI_EMAIL: TStringField
      DisplayLabel = 'E-MAIL'
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      Size = 50
    end
    object fdqryLISTA_COLABORADORESCLI_CONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'CLI_CONTATO'
      Origin = 'CLI_CONTATO'
      Size = 50
    end
    object fdqryLISTA_COLABORADORESCLI_DT_CADASTRO: TDateField
      DisplayLabel = 'Dt. Cadastro'
      FieldName = 'CLI_DT_CADASTRO'
      Origin = 'CLI_DT_CADASTRO'
    end
    object fdqryLISTA_COLABORADORESCLI_DT_NASCIMENTO: TDateField
      DisplayLabel = 'Dt. Nasc/Institui'#231#227'o'
      FieldName = 'CLI_DT_NASCIMENTO'
      Origin = 'CLI_DT_NASCIMENTO'
    end
    object fdqryLISTA_COLABORADORESCLI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      Size = 1
    end
    object fdqryLISTA_COLABORADORESCLI_NACIONALIDADE: TStringField
      FieldName = 'CLI_NACIONALIDADE'
      Origin = 'CLI_NACIONALIDADE'
      Size = 50
    end
    object fdqryLISTA_COLABORADORESCLI_ESTADO_CIVIL: TStringField
      FieldName = 'CLI_ESTADO_CIVIL'
      Origin = 'CLI_ESTADO_CIVIL'
      Size = 50
    end
    object fdqryLISTA_COLABORADORESCLI_PROFISSAO: TStringField
      FieldName = 'CLI_PROFISSAO'
      Origin = 'CLI_PROFISSAO'
      Size = 80
    end
    object fdqryLISTA_COLABORADORESCLI_COMPRADOR_AUTORIZADO_1: TStringField
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_1'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_1'
      Size = 200
    end
    object fdqryLISTA_COLABORADORESCLI_COMPRADOR_AUTORIZADO_2: TStringField
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_2'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_2'
      Size = 200
    end
    object fdqryLISTA_COLABORADORESCLI_TEL_COMP_AUTORIZADO_1: TStringField
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_1'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_1'
      Size = 12
    end
    object fdqryLISTA_COLABORADORESCLI_TEL_COMP_AUTORIZADO_2: TStringField
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_2'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_2'
      Size = 12
    end
    object fdqryLISTA_COLABORADORESCLI_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vendedor'
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
    end
    object fdqryLISTA_COLABORADORESVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_COLABORADORESEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_COLABORADORESCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_COLABORADORESCLI_REGIAO: TIntegerField
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'CLI_REGIAO'
      Origin = 'CLI_REGIAO'
    end
    object fdqryLISTA_COLABORADORESCLI_OBSERVACAO: TStringField
      FieldName = 'CLI_OBSERVACAO'
      Origin = 'CLI_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_COLABORADORESREG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o'
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_COLABORADORESCLI_DT_INICIO: TDateField
      DisplayLabel = 'Dt. Inicio Ativ.'
      FieldName = 'CLI_DT_INICIO'
      Origin = 'CLI_DT_INICIO'
    end
    object fdqryLISTA_COLABORADORESCLIG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grupo'
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_COLABORADORESCLI_GRUPO: TIntegerField
      DisplayLabel = 'Grupo'
      FieldName = 'CLI_GRUPO'
      Origin = 'CLI_GRUPO'
    end
    object fdqryLISTA_COLABORADORESCLI_REDE: TIntegerField
      FieldName = 'CLI_REDE'
      Origin = 'CLI_REDE'
    end
    object fdqryLISTA_COLABORADORESCLI_CONTRATO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Contrato'
      FieldName = 'CLI_CONTRATO'
      Origin = 'CLI_CONTRATO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_COLABORADORESCLI_GERAR_BOLETOS: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'CLI_GERAR_BOLETOS'
      Origin = 'CLI_GERAR_BOLETOS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryLISTA_COLABORADORESCLI_PARENTESCO: TStringField
      DisplayLabel = 'Parentesco'
      FieldName = 'CLI_PARENTESCO'
      Origin = 'CLI_PARENTESCO'
      Size = 50
    end
    object fdqryLISTA_COLABORADORESCLI_LIMITE_CREDITO: TBCDField
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_COLABORADORESCLI_CARTEIRA: TStringField
      FieldName = 'CLI_CARTEIRA'
      Origin = 'CLI_CARTEIRA'
    end
  end
  object fdmtbCarteirinha: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 568
    Top = 200
    object fdqryCarteirinhaCLI_CARTEIRA: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'CLI_CARTEIRA'
    end
    object fdqryCarteirinhaCLI_RSOCIAL_NOME: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'CLI_RSOCIAL_NOME'
      Size = 255
    end
    object fdqryCarteirinhaCLI_DT_CADASTRO: TDateField
      FieldKind = fkInternalCalc
      FieldName = 'CLI_DT_CADASTRO'
    end
    object fdqryCarteirinhaCLI_NOME_EMPRESA: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'CLI_NOME_EMPRESA'
      Size = 255
    end
  end
  object frxDBCarteirinha: TfrxDBDataset
    UserName = 'frxDBCarteirinha'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CLI_CARTEIRA=CLI_CARTEIRA'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_DT_CADASTRO=CLI_DT_CADASTRO'
      'CLI_NOME_EMPRESA=CLI_NOME_EMPRESA')
    DataSet = fdmtbCarteirinha
    BCDToCurrency = False
    DataSetOptions = []
    Left = 568
    Top = 263
  end
  object frxCarteirinha: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45796.492497708340000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure BarCode1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'procedure BarCode2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      ''
      'procedure BarCode3OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 568
    Top = 319
    Datasets = <
      item
        DataSet = frxDBCarteirinha
        DataSetName = 'frxDBCarteirinha'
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
    object RelCarteirinhaPreferencial: TfrxReportPage
      PaperWidth = 55.000000000000000000
      PaperHeight = 85.000000000000000000
      PaperSize = 256
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 321.260050000000000000
        Left = 22.677180000000000000
        Vertical = True
        Width = 196.535560000000000000
        DataSet = frxDBCarteirinha
        DataSetName = 'frxDBCarteirinha'
        RowCount = 0
      end
      object Picture1: TfrxPictureView
        AllowVectorExport = True
        Left = -7.574830000000000000
        Top = -196.968770000000000000
        Width = 225.692640000000000000
        Height = 723.314780000000000000
        Center = True
        Frame.Typ = []
        Picture.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000002890000
          03EB08030000000342E6F6000000097048597300002E2300002E230178A53F76
          000002F4504C54458F3D0D764824406A5E5958406E7960C4753CF37329E17430
          9D774D2B807C1A7C82037E8B158A95198C971D8F9A5BAFB653ABB34AA6AE2895
          9F7CBFC587C4CA2F99A28FC8CD379DA699CDD2A2D2D7ADD6D9B7DCDFC3E2E4CF
          E8EA62B2B96AB6BD73BBC121929C40A1AA0683901A878958866420908F5E8E68
          CD881DF08706F38704C0BF7EA8F4E8E3F4F5D7EFF0DEF2F388D5D593D9D99EDC
          DCE9F6F7FDFEFEFFFFFFFAFDFDF5FBFBEFF9F9B2E4E459C4C4A8E0E075CECE6C
          CBCB62C7C7BBE7E7C5EBEBCEEEEE7ED1D136B7B73DBABA46BDBE4DC1C12EB5B5
          29B3B328B2B226B1B127B0B126AFB026AEAF25ADAF25ACAE24ACAE23ACAD24AB
          AD23AAAC22A9AC22A9AB22A8AB22A8AA21A7AA21A6AA20A6A920A5A920A5A81F
          A4A81FA4A71FA3A71EA3A71EA2A71EA2A61DA1A61DA1A51DA0A51CA0A51C9FA4
          1C9EA41B9EA31B9DA31B9DA21A9DA21A9CA21A9CA11A9BA1199BA1199AA0189A
          A01899A018999F18989F17989F17979E16979E16969E16969D15959D15959C15
          949C14949B14939B14929B13929A13919A139199129199129099129098128F98
          118F98118E98118E97108D97108D96108C960F8C960F8B950E8A950E8A940E89
          940D89930D88930C87920B86910B859009849009838F08828E08818E07808D07
          7F8C077F8C0A85910A85910D8A94108D9729B3B329B3B327B1B224ACAE23AAAC
          22AAAC21A7AA20A6A91FA5A81EA3A71DA1A620A5A91FA4A820A6A921A6A921A6
          AA21A7AA21A8AA22A8AB077F8B26AFB025AEAF25AFB024ACAE24ABAD23AAAC22
          A8AB108D9612919916969E16979E08818D07808D0D8993199BA11B9EA31CA0A5
          29B3B329B3B327B1B228B1B232B3B550CCCF5DD5D87AEAEC93FAFA6DE0E288F3
          F496FFFF9AFFFF9DFFFFA4FFFFA7FFFFF2CB9AF29E37F2D3ADF2ECE5F2F0EDF2
          F3F3F2F4F7F2E8DAF2BB78F2C286F29524F28500F28F16F2B263F2E1CCF2DABD
          F2A84FF28A0CF28602F28705F78701D588178588482B8B8331948A8A904ED78B
          1A8F97533CA596369C902CA19D31A9A3689E74D08C2062966E2699960A88ECAF
          000000CB74524E53FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFF5FCF5F5F6F5FCF5F5FCF5F5FCF6D8D8D8D8D8D8D8D8D8D8A1D8
          D8A8D8D8D8A8A8D8D8A8A8D8D8D8D8A8A8D8D802B929FB0000E9FF4944415478
          DAECBD4B9024497A98E7EEF1C8887CD52B6B6640E92A1D7892E9A49360D28DA6
          8799CC04C24889060A208C0216D8E5EE4E77CFF4CC7467F5CCF44CF7ECEC7007
          58405AAEC9446009109404C94CC43E2499893A41471E74D15D0467BA2A332B5F
          F17677B97B44644646C6C3233322ABBAAB6377AA33C33D3C3C3CBEFCFDFF7F77
          FF1DFEE5BFA2608783EC7251C171B04AFCA754FF77EAADFABFA47FBE43EDC95F
          4746F8C9A50F7EADEEE67CD90EF86F13F897FFEA7F159FFFE39FFE0DB8F5FFBA
          6F8815F6BF1B7DE43FFD134AFFBD9DB0CF3BFEC531A5FF3904F46FFFE9FA3F91
          F0B78AAEFA13EFB9AA851F5D72FFEFDE689BDC86E3DFA28244D17299AF87E67F
          CF7E9D1414CAB782649AF1A9E0463249743B2B65247AF4DFAFA9FDC4F12F1989
          E97343001E5F64E67E24FE424C9FE9283CE390874AFE1BB823C7058D64622E21
          AF1A8AF89F7212417D28429A45A2B85B018AD07B8E5AE177177E577BF2A8EC69
          5EF56345620121055814B09BDBA8B4ECCA927B826A49E95F4E2813EB6A3F76FC
          723689E1DD325914D4E1CFD4B448047719C5358935F6D00DA0588F58E41F2399
          58DF91476291587C4CBDCF54158ACF2E7C5B413479CD9D3C1224D6D843DF6614
          0F261341018A434C62914803FF21927B9857FAD820F14EA048FEF47024E6A238
          0C3E5919CEF09E4AD3D7DCC163934479140B88499CBC8D281E5226E6A138C4F8
          390CED152612EFB7E8D63577EF48912867D9A6BE16D839F98D4A4BAE2CBE6559
          E5B693561982C3E989EBFBA6601C3ACFB55824D2FB092DB1FC695ED94390F8CF
          539DAD1C8AEBEFBBA37838137A95811C542666A3F838F88C462E1C3FB8D7A239
          17DDA9232411EC89E26DE8A165516C4626FE4AD97326517C449E6A91E14CFD7B
          08D1BC8BEED21191B8ED75CBCCFD2AA0D88C4CFC95D2E75CA3381CBEB7369C83
          7751C14577E88849DC7EF9156DE89706C5A6646269CD56283EC64FE3B90F4C24
          2AD59FE6953CD6246EE97D2F1F8A52E32D8DC944591487C4FF3CD212A947B2B4
          C4D28779158F2489E9B75F71EC6F1714A56E54238AEC2F6EC49FF82B32CF19B2
          78613F8FB544973E401F3EDAE1615EC16383C49D7AE81BF0E6944AD98224DAA0
          4C2CAF1847F1B1FFBDB5E17CBF3504B928DE29163749BC0328364C62398AC360
          653813EF015487E0358AFC4891786B5194EFA2CB865B1A26B1BC621BBEC44F87
          43F01A457E0812FF22F38DD76CB7ECE9E3AE0D45BF31DB59AE6278ED4B74C9FB
          68283EBE463122111C02C53D4DE8BADC39B86199585C31B869388722911F77DE
          6E8948DC785E1913BA228A854337D2CC4B8FFD15A1D83C8945B787FE53D45A19
          CECA9375CA5D479193F857FF1CDC2114C94F1A2731FFF69078B148E4EBA88CC7
          89B43B8EE28A44900DD3A1502C48DE09C5FCA4A07999987F772612D75AE203A4
          0C9389F9CAE25D805190185B2CD550AC6A42EF8C6281B2B8038A879089B9B787
          EEF79293705293C5EE348A2189608BB8FDEC96DD51ACD16EC9493A884CCCBBFB
          CA9748C1964804771BC51589F5A2B8873BA7AA93BB2A8A0792895977878F1F7E
          8FEA218941704F7FB295E30EA3B826F16028EE2415EB43F1503231E3EE092DD1
          A5E4FD2719D7DC5D141324DE06A928A52CEE87E2C164E2D6DD215EFB1283E07E
          8B66ADB5BAB3282649DC222EA5F7D582E2EE764B3E8B95503C9C4C4CDF1D6E4E
          C241452122649FE6D5393648CC4751D2B24D7FDDB5876E12C503CAC4F4DDFDE4
          88B3C9A383E58788907C9A1B3C60BA52507C84AB13709D0EE34F30F71136493C
          1C8AFB7AB9697E5249C22165E26695DDE78949388A22E2D4BDBC285210449F90
          035B7C314E6081B602C892FD853C5C90CF1F96A1A7401A8404AAEC5F05669797
          22F10EA078509998BCFDE6EA15155291F292A2080976E7D167D4F71513516A11
          A2B6A88B11D2750A280D2602BAB6A1623C1155EF530D38FDEC12D32496A128A5
          2CDE321437530E4D627CF7E1FB9FC4917048704F5B2595298B6B1172B19950F0
          D870E33CCCC90AB72F86DB3961E62D2099D3852E3E6A80989491E88F0855CEE9
          889C42A451885F104D03BEB6D4CED09C5A809E013A0506503AD942718BC40213
          5A72442EF5FDB6A1D80C897FB3ECEE302071BC441E09475D2765A3B842AEEC31
          B3DE2BDD384D73B2D2ED8BE9764E9A790B46229CC7E74FAF07AC77A6F60C7575
          E02E80693299B80C5A3E31A6A63A3D57B0A38DC1A90708508099BD96318BC434
          073BA15836F65782A294677137149B22B1E48705EDCF129170B46452018AD055
          9CE2BA42036EE144D9354C758BCE6337B620F4A48EC6C8499FF25737C3A6169F
          DACA155D8E2D257E64688A3AB0FE79094E7C807BFCDB82F5D27353A34B601C11
          F6EBBBEEE8E1CF4F524F5C354F6565B1EA307413E32D32CA62732416DD1D62FC
          2C1109C74CFD9CF2B445E85F1E4DCE8AEE4EA6675AEA944F31021E6A872BFAE9
          12474B5A1DCD4C5010100281A768FA5A6406974791D49E9D45F10030E6B9682F
          1D1D001282C73D2DD40441DB645609081CE59A9ECCCDE58029C1C0C2DA353C9A
          C29EA77500F41C65FA86C89C03623689AF348A0D9258644E38CF911EC74BFCAE
          A6A41F210745E42F71715872424F0489705D58308608B8030D71A709205FD350
          9F836EAFB5829699B3638D806EA0B7562F1B06961392084D5FB00701BE5229E8
          E204AFD1F5C48670D65A86051A0C5540AC80F5C9034FA784658701C673D2D1AF
          06D38142A14FAECEBC25EBC87D236781773689AF328A4D92987FF7C7CCA08CE4
          8D4B1E6ADB365D368A8C440E475EB1704D62E208C67E0BF4A016C9C4AFA9160A
          23A7BF361604891876FD565226C62422A305C3ABC995869576168973489C3653
          FFF8A10E58767F7C3C3A8154216334D009F06DAB8B18943E17BB9CC4B61FB0DA
          74B44EF6D3E490580F8A7B2A8BCD78731A2531E7EE90B8B148A41E7CFBE9C546
          B602142F3C4622558220B35855259C449D521C298B94328D2EB83A9E80B6D261
          70705DF1CA6FE592E8A276788E5F982291F0429D45006907F6B663F7500A2874
          08771842136BFC07D0771D43A758BF1E30713B3380CA642AA4C2B9E8F9917D43
          DEA860B1241A28D31FB3D3D8DF2D40314C6996C4ECBBC3E0A378CD00D312DFDB
          EA9F723D8B432E13A1A3F4B2505417580F49C457FDF0FD92D94001942C556010
          95C92DA70FC1553BDCEB258B44E49CD2D0D8980E54E42749545C97299864D603
          4117AB19DA1D85945C76966D152FDBDC46F147C7A3C108749667103199682D5A
          AAB051A2B9476809F8B7A0AD6637630189F928CA7B166F218A0D9398ED7C7357
          6B067CFA765E94BA0C14871E830399B80D3755FD0F3FF8F07DE851BA08492473
          2F145A2AEC72DB410CAB7141846CBCBA709B44B2AEADEA9D296912C7B8051DB4
          6510AD8A60960C192BE7B60A26CC4661668EE3770840CBBE3070660E3E9E9D00
          E091B646B981732D5AC0318F0A7AE79F1674B6AF9C546C9AC48CBB432FB1D83E
          A525262FDA46F1C20D49EC6C756917E031F6D724D2D0AE512212A3DBFACA7CCD
          2FB358B6498C0FA4B6D3247A23A2030FBEA9E40A1EBCB08E49CB82B35366E0B0
          1F994B98DE78E64183893D38757CDD3F65BFC2E9B946A0EFA813A006049CD222
          3DF1A7A02A8A72E644D635D9B90F8862E32466DC3DB166807EB755F0A0691663
          99C810626A5B32BB82A0BB9289787474254EC39EC28A2721F67C1CC422A04398
          84647D233A26ED584360DC2C1D66EAEA2A57E4020F40D5E800D7F7D2243ADA80
          C677DCF65B7AF07A80B0AB52DC4694529B75D88C71E15E84F885296C76CF5454
          0AF1E5B1E31E79760B29EDEC668C4804456F3B73C0445E2CDE3213BA7912B7EE
          2E26C886FA989B2D12410E8A2B990859DF67AE6518B20648755624FA36D23D7E
          5E1FB3FED1EDEAE13D28F608D06D0F42D29D760134426737371F0C56C48907AC
          238B205B6D037DC2B449FDDA086FB12651B13AD11D5B8A9AAE3871271D05D125
          3EA626F4D1557FCE705E3ABDE980DD9F62E4108841973084E1D4364C1F29C1CC
          2C1CEDFB69C1CB4B89C55D5094128B65E3236537CABF673AE18F9A2771E3EE90
          EFBD124E4B09E38F143EE7268A6B994897AA9D4830BC9E6647246A5CCA85A791
          3D6B83A572AEC68D1600784535E8686728009186803C422DB85498B4F3A18B91
          C1884397D464428E44395624C692904285A6153CE85F9DD84C0EAA809E29BE17
          58E6F28CC9C47980062A9F01F1E208BAACCEE78C7F185C9E78CB230F9116D24A
          49BC6114F7ECA1A5513C088989BB43EAF3A90FC24FCCA73EC092E7DC40312113
          17F3E42BEC6253F3FD158928D223FDE5D4008A336008095F354400BB573AF4D0
          9981C35147D6533B64C4A49DF32682D7946205C263E0D2694215E59EED90C475
          E534D84F551D12FAE278A47B8369D744FE958218B7FC293A62064470790C47A7
          53665A1BDC62610AAB058E46A8AD95F6CEE0A6513C90543C0C89896907017E16
          BA12215F46D5A6653FB9248AB14CEC42B29C256C6EDADB209106A13F91A21798
          91E8196D8E0EEF9ED95DAF88C6498C94027E0A5D12EE833CD3E05473B1D26246
          843F624052D5F7047C41B7C36CE7D1F19C19D5917A0A35DADFFA11511AB80459
          5DD6EDFB3E9E53C83A7C663CBFC1DDE24BA2CD4C95CC8F027ACC0DC5B9028D17
          1DD0528AC6587EBA2E3AAF815E1DA9782012577787D6676A480174E1DBFAE684
          ADCC8B1228C632B190449DF110D9C8B0E76280CC1905272A4484D84B008E9C20
          4122B196225716898A318B6ED1311444EC19046D7D199EDA26917DC19E3AE173
          603B26F76262D7EE1A0BD0A5843B7E16D8EDAAD857172DADEDC78EA465C95C9C
          9F6E149FDD3E2F8163B1C0564A9E3C1089D1DD85480C9D7D4C6E3CD465C47F22
          387C8E4C849D04899F7EC012A33E4F687A5C409A48535C1F39549C5A93B854C2
          5359243ACA1B3054388546C9954FDB897C3DB49522918FB160EC8A1A23310883
          9D85483971F8370BAB33D847632613DBF10F85FD06002EB7588ADE5E2AA9016F
          4EE128627172BE58CCCA7F3012C3DB43FB39123D1EE4531F3E7952F2934BF5D0
          5232919118FB13D747176A9A6FC7FE4446A24EC454FEA51A0AB9348974CA483C
          47064E5683CF808848DC92893E9DD0A36B316CC2ED610488ED2F742E0D8DA0D5
          22EC1748C6B46381D3C040574757D11890A49E98DF482F2B8A1917344462A621
          C23B303ECE178A4487BCAF2493F21F13C42CAE4844B84826626B967CBF5C0A76
          2703057B289C70481D65804269E7AAD11C448BD9CEAA2D6C676A06F04AC8C4F3
          30971A8DCBF0F13C7E57A62B6E9148ED59677EE680169D1D7B1D310302B7AD53
          EE24427A8B88DE9A99677E4B4178251301EDB7E4F4C4DC367A59513C1489BF9A
          59352AC6F9746138538FDC3760691B6CA29847E2A64C7CE4936B735D00599A04
          385D76668CE2D3D649F461F3D47560727FE231189BCCEA51A07D1AA605D1AC56
          C02C123EC0ADD06D3D31B0AC63E8B83D30C3277CF540303EA21C648A3B6272A3
          6F1BD7A64D7ACC9C6165239B3BBD01C485E3CE9B24EE84622D3EEE8348C5C648
          CC1C71763F51A399CAC44B8A442087A29C4C7C447D66F8469C408AF84C32887C
          E09D12231280368E868F75353A85AEB00A342A26CBF800687CF99DEA8799BC7E
          279A15C657E5315969936D122108460150FB73AF6D103EC6F235530905E642CB
          F4FDB9987A815A8A46A1E706E1D8D2CC281A77FE998CA69F167E4D98D0BB8FB7
          C8A3D81C89DB3583D87B0E238082203153BBA0094012452999A8A78A0BC63E9F
          A54D992D4CC259DA30B88AF764EB70F115CFC58927CA808D99B60028ABF989E2
          E45CCF22918F263A3DE53A682FB501143365971DDEF59FAAFCE219743C780646
          A7D7E1B8336624C2B1AA17CE4FFC999C032445DC9E28EEE4592C929AB994A7DE
          7F73246ED54C9D7D168B441E415695FAC527922E12246E78B6B7497C22D6BD44
          8CF9E17A01641213F173C8BF6A45A6489B9A7CA5757A06C4E681922432E01889
          29DB19126C75B1620303DAF36E9B0F3493AF4F9608F84013160B58607D2A1694
          1A98AF39C596F8EC82C271E79F49FAE2727BE81A51DCBD879644B14912D33726
          4FD0CA8313BCBB3DBDAA14451493F8E4D1D4494E9D70CEE18AC416F5EC683902
          E44BA13649145E169FCB44D57498C572ECF15C7A383F31BCA6E7264A6ECD59D7
          DEB98E879B0DEE96BC3274CF54134B1EF8D835B6BB73D03129530CF8940B66DD
          870B66461D955B2CD60274C51347638C62BCD3BF2C1E77FE19B84328364A626A
          C0997B70227305BEFDF44986F954FC9C0912C13BCA2291DAC51AC22B1283ABA3
          A8779D0E54E06793086DB51700C3364627D373754D2232919328D9204BA6305A
          D1322E8783E3F35B7748F297845C7746BB16ED88C1F05E8B4B7EEC3088293DF5
          0D863D0CB0CDA9673F47732D1311D50AC79D7F96D528B599D0B70CC566494CDE
          0A7E805028C7A098A99DB332B9E8395724C2F402666E86AE48C4EBF9893D04F3
          4874FA1D0416EA9212A3A39215894ACB3F5E550392194DCE0F67AA9E96D026D7
          CF46E69A4B292B997DD1143137568CFDB9C7BE58730A834BAA06AC9627D301D7
          13DD802B11687C4C3AD98FBB26715F14E52CDBF457A99BC827E75B446BF1DD30
          89EB613EE27C4E432B838FF319A5BF9E8C9498C4CE878F9383808FC242699244
          314DBB9444BA542D922631317915D290C4C888614679DE9CED80D8CB36B39079
          46855B2C945CF9EDA0E7B67C61785BFEE2CC4500D86D43E7168BC27DDBD4558C
          9C59710912E506CBF24DE81AC5621328C6271A2731BE11749F6A6B0FCE7B5ADE
          3D8BC4A22011DA5A0777175BA90A991971EFDC47606C623E673BD93BDB832000
          1D0413245A581B6FF6CE8244D17B768982048961EF3C5349486246EFCC8E00D9
          4B40F80A162A5654F994CC037A3A3B023E630F2C0950C4283BE1D1809881C3DA
          2260FF157AB67FB67A729936CA47315F2CDE22149B2731BE91F72CF2E03073E5
          5E8796396DB20EC849E4F3628599CB7D86E18CDBF018B5494822A14CD39B1FCF
          E12689CC466177551405059721891004964A2137673749F4BD40873E6AE9A277
          869D498F59C71EE224EA845E32B3799A5E9407A9AF00A200E1B006DC79744418
          6A2430C4DA3E6BDE46A21FA02AB6626347BF065DB34C4FCC6A9457512A1E80C4
          B06F5B7E169A2B9CC9071F7F984F62018A2189E9EC491A432F0EEB1CC10C2E05
          894FDE8D490C0FBD8318892D1C9218C50D497871E21910889927E7AD8093888C
          1652ED31D119896F2A78AE5B9499C0475B15E55D3F7F2E511D7F7C440315228C
          388970EA042701B36768B70599C88E6CFBF149D0CD7E5441E2CF255D719B6F34
          33D3A1A4A214F499281E82447E23F2241A70E6D312DFD560E9C3641DD01DF92D
          04A2490859D7B91A27918FA42DD136895CD50C0648F4CEC84EADEDD30911BA65
          3803E2D2A4DE19322212A399B2A277CEF36CF3813D48904BC5081E244B65E1E9
          A07F7516B4740AA770261C9DBE3A6065B7225E5DBB70BDF3CF6534FDED9315ED
          96AA637F254E6E5A726576C9F4302432109D68C0998F98BD6D143D6841027408
          9EF0C9DE40075A2AA7185203BDEB333D5C6D85C922452245D803080D14E45F9E
          CC02B1A28AF2AC94E983C1150957548524BADA95DE0B8CB07766369249D0152B
          86AFA88236B372B2C7582CD89B1F5F9D21A432B6F1E589CDD8B695015F2F1358
          0239DD23A6986DCB57E9A340AC6AC93C22126F04C532166550AC2E160F43A262
          3D8D3D3804FBEFC5CA7EA92B3B7DE0002D54FEFB01E198DE3891C6672B78A8C5
          43B61297006386C02689C8411DC00334404FB129403C7CD8CC36F480AF8EE24B
          F1C0F2D822A1C542787C31EE0814160BED514FACAF52F8BAAB9613C02C99188C
          FB747A6C4310797188B368335BB9CD0D6956A9483BE4EB9D595E876A604AA199
          114E421C3189B717C5BABD39072111057C6169ECC1F96E3B350420D538F1317C
          44E9C7EF259C7C1B43C42AE4724ECC0AC3304DA24934350867BD82209CEBB554
          1C626B03858A537C4555E8C58932445E1CBE20454C2EA3623960D6AC30DE942E
          637D01BA8B633103825A0B64029B9C7AA4AD322CC3C5AE54AC77F67CDF184105
          F4A7E74A0989B717C57AA52205FFF81024CE3F0B5751710FCE03A4973C6749D2
          667FC63BBD307A8338CFFA3CE22FD62BEF55E8AD49F4FA2A094DA5B88CC8B3CD
          70E0B64BBCA28AC678A73DDBEBCAB532492413783C3D218C44407C7C1D25744C
          86B5BBA050ED8FA972AE12885F9C78D6D1F5A9AB16CED9FE79E9DBCB6DB74CC3
          438A90927B9696247DA3F4C31C824472911C70D693493BA0883F7AB0754EFB10
          80F763666CB808671DDADD7692C4369F8A45E3A0367C8617B3B56312F9E21217
          8955A6EB116D0A5D64459F8538A4D13489ACDE195B0B93B63DB068431EB5EE6B
          628471CD20758E3DA621DAB0AF8C3B162771EAF430828A6360452B27B1228ADB
          C22F75FDED44F10024226C7F1E062D849406F7B4CDFEA82A8AF0F1439BC161DA
          C9FF1F2B8A3AFC26330A4C31F01BBB884E034D5FFB1321EE0636E88841616E2D
          3BAC98DE024231C6E2F37086BDB1C90C92D379E2762D2BFAE12073C6E46DDF8A
          DA785B2642CF0B2CAA9CB82A1FED864C264ED4E3B169D0D9D1CC3BE5B6D2FC88
          50CB54DA7CECEF784698F474552912ABF6D05BC0C9A058D184DEDD9B9318E0DB
          387B00129D8F1303CE0FF5F415D55884C10C3AA9F10DBFEBF7347FA94493684C
          7F151F82BDE71589C2CDE893732466613069C88B61167338DA370A748D7F13B9
          120789EAA07886092D18E4AC63119E2A57F518AD80CF0AE3FE44BF03B1C7B4D5
          EBA3D1C0B30215F429020E3CA2424F1C9B363D9B16CE94FD79B2F49C2679A951
          DCA862E32422DF8BCD15E0C1B7CDED9B55401102EDE1B7342B9DADEBF64D8BCF
          8008EFD26B9980842E4B44DCC986671B0F44D0268519D8CB501C294A38EE9C3B
          3F31CCE50EBABE3B5233652224C4D603B2E0D31F21DFE802527FC224A00E6D0D
          4C3A3AF5DADE829C4E8EC6278A989719B8CB3E04646E98BA1489AF2A8A872571
          FED97AC9C086B952D298194943F8E0D93B9E4F8517398A0DC25437DA0B5A0A26
          C411E7A9DF33A2E5ABDCDC407C5C26CCCA833369B4CDC76428B4A8178A565B19
          44332020176694F7EDA152C88DE43882FC52359925EC402D2E6693C47574634F
          E7D18DA93F3A99E92EE8CFFBD3A351AFADFA1E08BA979089641E669991BB381D
          9FFAAD9C652C5B24E6E87DF9CD5782A294B278081FF7EA63F324D2616CAE8080
          0F384BB4405E12B46DA487ABA034872F4BEA20A05E6B90BADA310013C824A1B1
          A48CC4562883199B1A181F3B1828A60788CE9442DA9D46ABA9568BA9ECB6A185
          E3CE8AC1CC5F3137D6E5D6AF6510AA1AD1621660D1533086EDCC15553CBC883A
          6B6B13E11FE07371289D43876366771C7C8A908A99D0D47CD5E331EC8008FA39
          B02CD4D572E6F66C9158340E97FFB66F83099D99BE5DB16648FC5BAB6165055B
          91B9224657748DEC812274AF70DBEFF2C9D0E4D2A48432D5CDC34C75E3BADDB2
          AF6840B9D4C98A44E87AEA4C13A2CD45E704397C713382022DCDEFC3D874A22A
          8AE26C438520CC3A79A4D236B0A0836027561BD1E531B38DAE07347B4595AFF0
          E8C6E16323B11490CEAD23A6169A0198750D155F9E386ACB5160C0E3E2F88E46
          114297B847E5F4C49CB757DC7E2F0B8A91F06C88C4D59D3E5060EC1571C9FB9A
          6C0B642641D7C218B6F1F72F1E7F67D6A2840CBA9E378A143C46CF2970AE0CCC
          493485EDE1BAD348450C57DE232B519698291B15BE8EF86EFA96B2A4AA1245F2
          841DBF2FC674903B8E22799259E6B833B758F8A00AFBC7163D300F54B7005DDE
          950395C7805090422E8FE60385A2E0B23F1D28802FC192B29DB71B691714D3EA
          D9ED42B13112C3E215CF7B0E2391E891FB5D22DD025949D01D41A41882C4A949
          1C75A063B2643291D9A44455E811082E058962FE296424CEC35F01E9AD48A4C2
          15CE178BF6B99216AFA95F91687B2B1247BE81CC804FAA66D9BD31D6118F6E4C
          6D94BDCAD47395317FD468CE7638CF87994C1C4ABE33504705744188D6069C44
          DC617DFAE551E1EA815F14F0F6CAA1D834891BCBF9B438AA8C4C0B642441873B
          4A1CF307C3E1B79C96EE391D08E64736A5AA491808C73ED06CC22729B621C06D
          0DBAB6D30BAF9C774DCDF61989D4E5410D272DCAAC5A912BF62E6E93E8B19B81
          60D9137B5441CF639F028BDD7181CDCCB93878B1D059AF1F98B0074399180DFB
          705F3A97892A58584701EB8F796C129F81BAE817C7C5F905A803C56C986A33A1
          B7792FA9436671B4491259F18AF391A6ACCD955EEC28D91545ECF30EF5D3C7EC
          4DBDCB3443FB6802482780D4EB3383F8C5D135FB86C5BA6A04BA4A07123FDE23
          8D120DB99C44A8A82675316694E0802F65EEADD73B6F9208C5BE173659303D92
          9B2041B40B06206D923BEECCA3911C85EB057CDBE07B5699564FEC0C74790288
          A74FCE267CDC99CCE9129E8E586DCE8B6685FD02146051C184CE47B116137A67
          14377E588D92C834A7EFC5E60AC16FB7D484CBAE4C5E67270DC5FFC3033A7CCA
          A008B4C4D73B0FEF533E3812C5C14326E9C2640B418879EF0CF9FC443E673B4C
          D958799F22515C3DA73E505BC99D81C42DB264226124BA7D300B4EC40C081B33
          B38495DC8690C7C5A1EC8742D0F1F43C7410CD2D5307414B4145B3C27E91D128
          55514C0BBFFDEC960651240D92A804ABE8232B73A5B8DD647AE8D519688F82D8
          2071FB0C219A5CDCD2E6240A6F2009AF862E5F8042C999AED8C995F788423EF5
          7F45A2AB71DBD9D4C2919878A6ACC80582ABD8B3BD1D531604231C45230977D5
          3D99F16195590FF3F5CE628F490A7127422F3267F2A6272648BC5D28CA798CB2
          8B2B7EE38D92E83E8977E7E3E64A1B6D8E62EC882270140700E3E96368BB34DE
          63B4C57ADA99D90270CC2C00E49C0030358F100E2CA6E9B5C53A3AD61BD3AB3E
          CBC53D857C80431CD373A860BE7510511C0284ED3C7798B53CE76B5C3AD1FCC4
          708F2A916B791455E2FA8DF4742E1E8DC484CBA3D140ECAACB2334F92ABA66AA
          208F012106DDF9CCA1E82A5125447217512448BC23283644625833EBF3D5301F
          7DD0DADE8A56A205B692E0E3F75E301CA6834F2E86EF2E2389ABBA2AA473CE18
          0D84C58280413E195E7C136AC055A3CDF8A86F73EBD5D0A1EB74A3CA1898E98F
          1E5FA73762F56324B6305F7647E74760BDA22ADAA38A6AD44B5CB83D58E4FB04
          B1F2DD0E8F9BE88F8FE9D430AE8FE084EFDBB7F530016268D2BC7D863648DC6E
          947C2EF2B1AA0D45B9311DF9F458936B8E446519AF2B653D97FFB0BDBD0BE92E
          28C260A62D01D0BA4F2FC29554EC2F9DE836D9F427B2BCC3A1E38A88EFE75A5C
          2A3337BEA222CEB61E9647C5DE03A34897E5248AFD06BC30A6EC205EC7D2825A
          BCA20AE5D69312DB02262088697F5CEEAA73431DEBAA03F92E1820DE4C309C6C
          4BA96599C0EAE985A37DBF007937DB05C58A26745514A5C46281D06E8A44DED8
          CEB3952B117E377B3525953A954C8278AA2D2154BAAB7026140CBF9545225324
          DDB91EEE3D105D0B56241A248F44E11A2C2531A396C1E8D816295174636CDBC0
          F480AE71DBD9F3173DAE69521E0382B5CD72AE79009C2154B0F29E5993B98D72
          00142B6805EB933BF5D0E2646324A2C08A0219B31B79843CCDDE98B99A58A431
          89B48BCD4824924F87C3F796FAF874DA3181B3D0087595684BD28525F61EE81A
          DC8B03C3FD555E1C4DE0C9D48C167772EF8EC7B7048766006312F94E67EA189E
          5CF70D60A94B668707A4BBB08F26F46496B8305D37EA2EBC335EF7A9D86D8099
          285DBA3440208696670E5F8530185385AF390D30A1D3AE7EDD778BA21BD37F0C
          EE108ACD91F86E1C0687BB12DFD5D59C2DC2ABA21891E89E8AADCC08B27A6D05
          383E0368815A882C0D0A14D34184FF0F181601D039F180D333154C5F7488D88B
          4A6C41250E93EF49406D3E4FC2266B12C5FA2A91AB356218D3AE07362F4419DB
          5790B9E1297CDE78141F22EC85F96218C0F71ED0676DED1A1A8E583D707984A0
          0AE676E1180B23F1102816007448149B221179EECA95C8672596554FE6A44808
          495CE540CEE0F963EE641C5E6CF813A323FA06A371671B2BFE002AFE3A9267B8
          9B3D1371A3D08BD322710578547983C6453093E59C297F57BA58A200992AB035
          7521B8325D838B4C1A7B6A1251BA179875C4B64A2D938FB1E068B4EFC5915242
          6291D19A9BB40B8A157DDC9237914FA68D91388D87F95837E5BFD70EF2AFA886
          220C4212E37C9E20919D1FDEA78BBC8BC40C0831DA078381A2B857F12E566D7F
          35C6A207797BDE8B8391A81292BBF740B47AE024D13BF3B5AE00E83EDF1F104E
          9DA36B70E493960BFB7C2F10CA6334CDFB9E5A102B4C90581F8AF926748130DB
          C984DE0945F2DF374222B23FD222AF2D0F837384A53C85A527C18A443EF5952B
          7ECC88187C0A1E3C03E01D42EC78ABFB8D8B21EB1F4D8414EC2A0E331DCE54C5
          BDA406148BEEDB34420F8D185C666092F54E03C1081B5094C54BB054A6E0914B
          A4E6AD320578E487F19684C542E74EC03B05CD0844743097EF5F15B42DC47711
          A473BAA41092C1E45CCD7ED035893BA12885C94DA0982F7F1B22112C937D734B
          C7724E6B89B3F0D1B7B89EE82927607CE462AA9A5E94C2A7B28A63726C25F76A
          366627E114579B9CF2BDBD75E8DA481F43CCFA5EE73412D636E51361F902E5E3
          4803841E9F967B1DB498A6A9B22BD985D4B70D9609B768F6B8F3188A9DA7B917
          87FA236206AC70721A7AB6030B7417C6846F96C59B7D6E7554CF6D9B45A37D11
          897704C56648FCD5C4305FE0938F4A2A5705C588C48E6F3E7BF72AB9BD6860D0
          2FD9BF0F045509F38875ABF0E3EF60470DBADC912CD6E68BFDA63487ACB769B6
          21DFCBD4F7D44087B106C8C38479D0622C73C9196F54053D941D1787CC5B33A1
          278A31BC601C9C5D732347C4948DDB82EF1FE82B0BD6366401C1895FB80B464C
          E20DA358D0F7D789623324FE671F2787F9FA009754AE028A218950E9EAFA6C9C
          DC5E14A91D6EE652B85E792F0EC51918E80AFA94AFBC5F297E2820734292B9DE
          54C035839361B756DDE07A8C255AB10F51C067CA668E3B8F7B01E237EEF2F889
          7C9769458C30C55A0A10763405F89289431D783C4A8E6316CCD95E91D81C8A72
          26747ED1520A69591DC2A31912FF9378C5009F9568AC1D3835288B914CD4BA4F
          3FB4AE8809568B9B91AA7C9FFDF3180C1FAE48E461442C65D002FE155470D7EF
          234A449C110431E524D2C817036399A8607DB5B4448DA29124F61E08C5E442CD
          DCDFD99E756C7E520D63CA5E1EF9168F67AC86178B3560146880258CA109D8CF
          49D592016C378E4D12E558AC03454999B09F58CC4C6E84C4FFE8B344DFFCB043
          4AEA5DFA48C96325139F3E79FC9D1902E63C0A940C3BDE129C3A7D654D2272BA
          36A0A6F9E963CF5D407AA2280C2D63CC72F5345F90E8B5E38D06C2C087C23D14
          DDF454C52DB24962E0CDA2B9D81D63CBD4C096138A3F246240584198C114B3C2
          00B6A9CA744ECF507DB45416C71EA37566224592C422F5AC3613BA641444EA9E
          A525E5253742E27FF8C3B86F0EE877DA7C74ABA471E45B2049E2A377D85D3CEC
          47CFA5041E184C7E3C7CBC2291F58EAC7FA4DA87E0FD80CF8251D093F797EA48
          EF5D0F8C90C44E100DD52C1D4CC0A9A232FB168711C81251EB5624E24B4AD031
          E6BB526FCFE7F2BD683FBE6E8BAF771EE3B6D86DCDE1BB60881D2401DF699CB4
          F84CD94B4311FEC4C25D3036487CE5516C84C4FF77BD9AEF9EAE93F27A973ED2
          FA5891D8D298D9A1AE17C38B43F17EF4B1EF262234E9BC4BBCE02BA5C3B2F057
          AC6E8E7AD673F01C53D0F68F14AEBF31BB9715D30DDA6DCB5223B724DFCB3458
          CF4F143B485E315BD73D36B5CCE95C3E0C03DC8AD03B7C2ECE750FC6FBF65958
          F381162CFBF381C2A391F415A8027A593AC692DD127BA2B8A512A63AF81B41B1
          0912FFDD3F4DF8B40D945A45B5278A118966EB294B1A42EA8DB8471047FB383B
          CAE9A7E021DF0543A888FDF6D3C7EB4D0A1E7167CA88191B8E76A6F836DF9299
          75A47C9EE19347FE0869D4C4BA98B31D66177B99FA3E6105870B53C2BD4CA141
          B4ECC00D10AEE50D8F8BE3697CB8339CFAB5C06E47B3A1D8695C78B6C9B4CBEA
          47B1B44C3C0C8A3B0D43D76242D74E22FDE5FFE53F38FD67E1676E376F2F5DD9
          0FC5C862E9411FC0D62743EA3A5807D009A0582BE5395D0034E26040D89D3D7B
          F0C99AC4479EADF0050D1012DD6402EABAA583E91BC2C5F2E491E7B262E6464F
          5B93488C16CFD563C59C478E186CF35C0398137E3314C57C134A11DDF8FA983B
          2B2D93471C5912624EFA44B3111FED2373B8208849F4C2752C69128B06DB2A9A
          D05B1CA4AF97110A65AF54C6845E273749A2471F68ADB5A74486C5F21F634822
          E0C1E4181126217C2684AD590421D5004B8B5044DA18D22E62D851F5C3D585C3
          8B6F528B69867C01325A027482F86087129120222233F185DC15892297F073AF
          9442312E0372BCD194D854B89566E7308C5A27A68189752C7C45D508AAFDD119
          1471717C856FD02BE9D9CE6E08792CF21B754F14A5C4A2AC37A749125DF25E9B
          66D6760FB1189128EA4E06A658D81ECF943D03F655B44D3DED906E24B922A138
          BCF84E7AE5BD926110AD49145F3B7E0F48364F70751C6E5B1ED9CE4B3115499F
          77B56845D58499EFE19834679AAFE9228573B6B749BCBD28EEEF586C90448FDC
          EBF0DF7FBD286E9308523365C30B3AE4FB43CA317CF424BC3083C455CFB8DE47
          634DA238C749946D1D3267725A0D4E678658651A587C95293D71DA0AA23CB437
          60B6920F0D1C4D198B268DE51C392416298B5294A6CFDE06A918FED31C891EBC
          17F9DC0A1C06320FBB79322251B1CE588F6AB4C9F0DD250F16DA8274D6264021
          5180434EE205F6F87652ED4FC5C51189C43FA3634DA1E10E9262EB49BECC0EB4
          C358B3218910F70118F15C2E8FE3C47241BEA22A001D25BFDA731D3A48F59C23
          5FC480F06DBB3F01A7535318D0EE02F4988C7467304F33DC3C724994B35BE4BD
          DC8740B1CC8416FF344622B79BE39DA8EA4431B258BA187701F9F482BA97C790
          99B9A4BBB04C038C68149F9193F8E4F1777C83F3DA127E1C4122D558569B604C
          156BC0176621D5F6029E2B94902189C8201820C5C57C432C406703A8B8D45E9E
          3979EE3F7E602F5CEF8C79C4777611C4DCA31330090931B697A0E302D0430E3C
          9269EE7C121B4451CA846E0445F66F632406C1BDA38C472AE842245A0D24FC89
          9F3CE65D1C75471A056DD6150FEF134B44BC097373122D1E1707E3418244BEF2
          5EF1C4FC441E2147813DCD21572D14E033E1D91324F295F78859BF4E980BB5F8
          DABE382E4EEE9307230C95BE038819AD771E77197E8B538854B25CF0E13D56FC
          C975DE3CB0CDA380C46403D5816281FE548737679BF7EC3A344522C16FC7E134
          F3DBAE1A8AE1D998C48E299C96D81E31F3B3EB7EF9F17BF7532BEF3989626DDF
          C0E0CE6BF4E83BBCAFC6E995F78CC4914E297E53E19E4FE473CF3652DB8ABADA
          9A0D9AD11E55225698F016D2AD2A42D67FBF409DB9B93CBD3EE79BC28C8F1C68
          428B1AD703D5F7E606B0BBBC0003E54BD5C42149E2AB83625324528F3C8A57B1
          D42615C5D988C436EF9DF961F3C5F05EE7E9C5E36F2766E68CCEA6C60FB84CD4
          81E275C2B50B0BC4032F4ECE9F5E38848CC3BDC379EF2C4854BDAE98A9D85D18
          AC17A68C1E185C1E4DE25C3024D1E92BD17CC6F45EA66211A943109D23DAD3C2
          F5CE8498C04688AF77A6D4D602BE77A958CE2FD18CC524BE8252B12112FFCC27
          F78E56B3A676918AD94974A527BAA7D10459B4EC3279A419F0F14337B9C09DB4
          5BE12A53B1A24A1C2E61F0B6F1A7C38B8776EC3A686B0A2711203B9E0BC67341
          6C6ACCE488C33C204D438244C58A73994AB29365F230DE7D851D6D93AF77F6C9
          BCE782D6BC8775BECAD4B6440C5BB1BFB344330A12FF48AA79F634A14B50ACC5
          C72D83226E84C49FC0B7DB092B7327BB2507C5D88B4345440FA2D8621D8B3831
          DCC83A8CD63BAFCA510D627EF40870A7CEA344BE90C4951AAA40B1F03319DD49
          E88F9E980C1997C538EC27CA08F7BC0734AC07DFE09CCF0A23DC7A0AF7ED8353
          C71711484EC51EBBE54748A25CF3C88B4529AF5F132674993B87253543E21F13
          F2E9F66FB31614398989BD07A83778F6247981E8C1A3ACF62AA62C3F90E9FDE0
          82E172912CEF514CE22A9741BBC9668BB43AE86E4CCBDDDA7B805EF6C144037D
          02471DA513AEA8B2599F8F60388CB20C5AD73C9623CC0A6392714424EE86A21C
          A5B9AF674F1477F22C32F5A60912FF82BEBBB5642DD761501145F8C1B7F806B5
          3C5E37654A9B77763D4838A6E9333A04433E5B8C3E7B0C6D4F993359C8574021
          1F04C77CF7293E472C793C428EAB267375E951B2ED82A86C74793C035AEE1E55
          BEB25010F495409D9D782189349874E0E24415F31997C436FAA1C925D58C3189
          0744B136A9B81B8AE4BFAB9B447AFDCB7F5D31B5CCC62970A366179675CEE1D3
          554D8688D8362A0A22CC5D779CBFDEF787D4E13BADB4CDA717C377ED0580470E
          06CEE9341AD7E8B4129322F8F118538BE7B22870BA0E05BD5672AB556C5BAB6F
          B4688F2A48890BAFCF5AAE8FA808CAC8E76C2BC6529DF1C8617CD35493CFCEA0
          5491B758FE48BA795E06A958A22C3640A2FB37FE0D5DCF4A01F54845BE47FD3A
          E2BBCF836BAEE2E1517A62526FC12C59937E7E21AE76F91E55AB88EF30387B3A
          1C6E14F708D0389267C0431D2685165F3D104A32C53D5768D17A67F6E0938E8A
          95457086DBA1C5428DEE953F08B8C5822FC9A9836CB392C5F2C7256EE1E650DC
          D384DE05C5DA49FCE5FFF398FE3F4FA52AB2AB5864E0D05944A2EFF2E00DAB94
          1589B4433F1F02B17DE34490F8FCC9A3EF6493C8508C237906BAB18149622FD3
          ED95F7E96A05636C5A67234D837CBD33F7E2F0857C105D0F54CA2C164CB88535
          B83E57E5492C1BA1D88DC58A28CA8FB7947A458A50AC9F44BEA2EABF2868B67D
          7A681A9B1B0FDC3927F1FC63F8F02A690138E83426917C119E7A77C4499C9CE9
          9E8FF8CAFB01FC18BCFF61386F96A97FC2945EC5943594388248188C36F061D4
          3BAF49E4737033565401BED65ED3C0F214F3FE3DDA2DCD8513859108024BD1C0
          F814F8D894B758FE181C10C502BFAF348A72CA6276D24149DC5759844B7F16CD
          D037223D31A5FFD33ED31305897EDB892E3AB23120DDD9DAAC01274E4F25BE3B
          87A0DBD2D090E98A21894477E262340611BF593BDA47634D22A5BA4B41D7D89E
          0B41E7C6B509ACAE083FB2F227F67DB12747C08759D0B2AFE50F17268F98C457
          512A66271D98C4FD50549657C7B3D04DDD09F87A119FDBCEE7C9F298C52C4804
          0846D30CF584ED6C507879CC57549D9938B0162A03BAAF0C5724B25C1ED7703D
          A89C69C8BB4A5ACB2B12A1D36F1348D42D1B98F29D8108404C1554C54A03CC77
          08B4C5DE69C0F7B1363E1B9DCEC2CD0E4A8F158977462A1E9AC4BD505417164E
          05BFA3DE806FF0C35F3D8F644DB973C7DB5879BF3A843F11FFEB704555DB23AE
          1DAEA8E2A50FDFDDD8CB5461C6BFE2A62334E91873123B387B455520B6B00471
          244F4A5F982DE0DAED1E9FF980AF829339857D38A93003E28F138F7FB3DE9C02
          15AF2E140F4EE23E28AA8B91DF42E186B9D156533C56D810AC0658867C06B720
          5164D82893917884F057C4C49E726604CCB425C0A4E6471F44B1C262B8081473
          715060CDCCF5E41E1EB58ED290444DA3196E4132F7B4D5CA7BFE2FDF0D8646C2
          73192045530317232A3F2BEC8F73DA2CA779404D28E68B452914771C6F6986C4
          FFB2ACDD7633A1D1C25B9A401DB7F8B87300C8B28D43126D9FE8BCD7D67DF3E3
          8B9044E7CC07A4E5248423275179FCDD799BA972CC46F6891B056D12C7240AEE
          2AF63245E6F569784A1DC7DB949BB3133039E2BB5CF18D539D76DA63CA77069A
          768D453C3B224C8E815D60974F84586292174576F3D824B14C2CDE2C8A4545CB
          3BB99B22B1FC279CEFD2CFBFE8D13B08404B5D40D8663ADF12CE0C4122F597FA
          480C159F5EFFF882F2F5CEB48B54BAE4D18D578720913A4250E9F0E27DBE9224
          B0236DF2F4BA1DCEED5958277C572A9BD935D7ED0EE4D18DC3FBAB3C561E574F
          91C5F78B3E4FEF8201F0A8373BE7E48BB877D4563D63156A9EAF779E7699F2A8
          CD064A7599F8F2A2282F151B23B1191421D0DCB16601AA750D63CC83B033122F
          C8A4B50CAF54BC1F3D216EE84F3C52DFFBF62C39A2CCF4C427345916005335BE
          D0F9F190FBC735CB8AD7B1D023D473AF69760C52556BA72379FAA323C0077D40
          4FC4806072D95F59273C06045363F924C696B60B89F2CAE22D43515A2A364762
          332832DD7FC2CD59D46D69B311D19536643271A23B24DCC85EFB5124133BE48B
          C7AE338F8351203EB7817CFF03FA2118D28B47ACAC8FC0FBE0A37FA05951606D
          7CF6ECFD8FC07BC8F394D08348FC33110322333E38CA8CD0E440B11C5578B6E9
          529DA09E01624D11637CCD744CC5C8DBF762F3D822B182B2288F457DDE9C9D50
          DC486A90C4F276DB492A62FFF208D2E999A1CD5C6C501F7554EA5FF505888028
          CF23127B4CCB53E7711463B11CC5878CBA0E52C1C53BF160B28DC3F84ECC4689
          E6C0AAAA1DF5E88EAA9B01B93C06518C91C4FF990EB9B5471508C64757C28EEA
          F3EDC9C952717D1E7760DE152123280D5CE27425A76C67917830144B55792916
          ABA2D828898DA04887EFF061B34F9E0012EA7C0604C377E3E52BB415F91315FB
          74BDBE0AB8AAD1E573B6476793731DD90447B3B1AFDAD15021035C9C199D7990
          74C532842E5114EAA125E866C4EF4ECFD966750BECC83FC3C37342F2F5C91C41
          B1F21EE97CF752A85F01B18364457F62EAF96B46B180AA03A3D82C89157AE84A
          8EC5ADEDE6575312B9F489FC89494F4B173EFFF8BD68DC59D717ABBD0792CE98
          50E42A2DDA494C332B6AEAF5C1D43F5BF7B5497859DB649D34B1E7C248260EDF
          5517904B7CE620666621A5B23F71B302AF2A8A0D93D888545CED7411CE07E31F
          139B11647AB6BB503757242656546D1FC8F08F2388937E1831DE9D98EA9DB256
          C85C83B3D6B2EDF36F8658EF1C586263A471B7CDBD8B7CA66C9B6F2FE4EFE24F
          DCB8AD1C8AF258C899B78DA3D834893BD92DB9D760A76CD93AEBABA3D13E0B02
          A82A62C62A85C7D3379839839955AC760DEACE8FC794F24DC99525A22217C401
          CBCAFA6AA5E51F53EA2B25F7A11BFA1EEF7CD5595B9B889A879EEDC05DB6388A
          81C265E282DA7C4ACE62612ABBF81373DB2C3339B315A51C3DE9B3F928561C70
          29C7BD7112EB34A19539EB040BEECDB724F887B1C572DD0374C94C0745E1F683
          D5634C847BEFEA3CA218A41AB128E84E7A905007318B85A1353BB10823F164F8
          BE450A4D5C6631A52C16862E854EF8F288D0132D24A653E09ED013A7765BD179
          0EBB6BCACCDBCE23B10C45B91E5ADE9F531B8AA562B17912774331F32A7D3AF2
          CD788A76F23F6EDC0ADDCE41FF28EDC5519C73154C2126B847BE0F1E8C489B38
          CAD927F09B9410D0A6DAA70F2F295FEF3CF8F43D1BBA5890F80E1D99A40897ED
          5961AC02C4B6F8F23D62F3284CFEF8787C3A82C79353B1B66FEAE013DF36F5F1
          896F75CC32895B40620527F7CB85E20148DC4D59CCBA489D5B25DD33A191679B
          3176A63EE09E6DC539EBA3F9D2A7B0E3FEE0C9A3DFC40670D4D3FEC3870B46A2
          0A4F8C6B3AE2B9DED295E59C4624F2BD4C8BEE0395F4DE031078148FF9CECE40
          E17A22DF697CD683D74790EF572A66CAC2B31157404F6783F2D03882C49FC88F
          5064B7F6CB84E241482C6D364914B5D988F5B428C81EF6E071C3188917D4E18E
          BDB66252F442EC656AB481B760CA6207FEE0225828D7E40CC18E8FE338DB9675
          3C42A7933728B0552796895308215A661143F834B3CC3DAA160B1D687E608A10
          B4FEE8044C7B93DE1CF099B23070625710A4D232F1271506CBB25BBB6614D37A
          5F9D281E86C4DDA4E2D655EA9C9108EDFE32B32073618424DABE3A162BAD4C95
          C758327D5B18D8A77EEB93E1F03D6B01BAE4CB8B4090E8745D10C68EE332B065
          B5E89A44A535CBAC766791B34795071DD0A2B3235F78B66D7FD12796499C01DF
          C3998A80642A08BA84AAB27AE24FCADE5E51936637616D28D66E421F88C47A50
          14321199F8FBC38C572976901424023A1C0EBF83B8FD10FA7A981882DA478F9E
          F0A96343F001F8100C211624321398DAFDCEC7F01D312B8CE9866B121D256BC9
          09A4733D738F2A3E17C771FB741E9C90369F1BEB2D3A6079CC43998899B20B31
          4F915E9FCBAFBCFF49D9DB2B69D4AC4C52D675C19D76E9A14B1D7482F71F1F86
          4450FA1396E8A1854C4426395260CAF78C81F2F0DB5A4C229367C11426D6E783
          2E6C459B718461D929271187A513A3DDF5ED49044882C473C4D757257B68BE5D
          339E4524A61F231861A0F6596FCC6385F135300C4064CF4FC5CE401B3B8D4B34
          E39AC49B46B1CCEF5B8737879F3E2089FBA318CBC42304F0C58344C2B3C7083E
          5AC944CAD3BCC08BC6E37870EC2E7C7E110220AE7B462F1E3FB4666178005B31
          4CA02C8370DC6F83C41621C1C6A2531541129178B4EDDD765AE6E4680495736C
          F3FD87D8C931EC7B26EF9D37761A9768C60489378DE281A4E22149DC1BC54826
          72126D3B3918DC6BB5F4F75624AEF444E1DC69EB365E9328F4C453E7CBE1E377
          DCE56AB01A842BEFF9B12913B1EFCE13F73975FA288F445E8ED382D6F24485F8
          EAE42A3CA72B2E1CE884EF340E754CC29DC6259A3149E24DA358AF54CCBBC741
          49DC17C5B54CA45365B69E82F027FF95FF83A76B125D6B6140A8463E70340AD7
          3B5F08C384B8D4A6EDC99949873094AACFDEC5D406D1B6022912DBFE1426C705
          CDC99B4A3E8971E86C4459474DF528425957D5750AAC457FBADA695CE2D82031
          A7E54A4C68B9511569BB25B38BDD09C5EC87392C897BA2B89689F47AD64A2C6A
          EA7A5124CF953F119A34DA57CA9EC4240AAF957B65500F9D99AB2E125974A4AF
          D5CE348934585500B20B0B494C34AB2DEACD7E0C1ED2F9F62CBE8BE6046133DC
          69BCFC1024FE93B2B757D8A40DA2286542574411FEB70725B1ACDD0A1C066043
          267212D7E93D374D22ED84C66D9A44FC15D5E00689CA928A5861345B266ECCD9
          E6316557243E79B4F934AC730EBF631EEE368056183131DC1908045697FD9944
          019B4A8F90C4524152D2A6378B6205AD801DE4B032713F145332719D9C94891F
          070E27D1EBB58047BE1C0241A2D335A3BCB60743121D9FF3A27FF2A12011B53D
          BE7CCAA44524523F45E2467583D15108190F410B08B396F9F6859A11883DEF45
          56BCDAEDB9EC88487C6551DCCEDF8C4CFC3B525D466652118AB93271A377A68E
          988B1304E0747A6A408B93B81E97E123318CC4F6070F47CC2C56068A31A322BA
          F1203DC6224362B2BA982FE5071AC59A888B333AB17D0DD8A6E9B7561B75899D
          C6A58E98C47D512CF09FDC32A9D88C4CFC3B72DA4B765266DB8B4F5232312291
          1F0AECB64212370F46E26A2FD3BE2948A4F8C7433862FF2083F6E44884A9DA86
          BBEAC2DE44CC0AE3E3CEBE06AFFB80E8529170360F41E29FA47E9AF928D62C16
          2B9AD0B5288B0DC944D9C6C94CCA45B18A4CE487D855D7CE2591CFC511245EB5
          20C63FA6C309235181505226C2B494F0D500A8D845013796FCC9119D1AC6751F
          4D0652ABF9368F90C4825E62EB5489319899A53614B72A9A5B522E8A4DC9C4C2
          B6D915C5AA3211992800846FF0B379A448F4B10A3CBB07817ADD83AEFD865689
          C4350A94F5CE81B220626720B254E7863A066D07EE41A20C8AA562B16665B121
          141B948975A3C848AC281321322980B3AD55781B246A7E80160CF223005C93A9
          931DD2BAA844625CC560C41718C2B161505361D2F5F2680AFB0BD0A5DACEBD33
          9042B111A97870149B9489B5A3A8CC65BC386B12F30E0FC5F313DBFE0F3EE463
          CBC49E883DEFBFF8D86736C5859417673D032272DE84C3877EFF7A4098ED0C5D
          D5E93A73D0E5EBF02B37E38AC4224F6BBA910E8562BEB2B8078A8DCA44B9C6C9
          4CCA1403FAF59AC4A989D77313DADE974F1F9693C8D7DFF3A9D8DC8BF3F8E19C
          50D2F1BF7C3C1CF24DD7C63A21BDE08B0BBE39EA0689FEEA3604392893C4B08A
          BE6BF1588B889377D946DAE44421DC5856E5FC369BC79AC45700C5A2A2579F9A
          9589728D23FDB489DE790A2709127A9D8F3F2925912A166342637DB5D3A71DE8
          607D047ABCFFA69F0EA9333A19818EC677E21532F1B2159288AF9232F10477B2
          490C51B4AD8EEA39A6A9D2F9E2148E4FA7FC6CB8B6AFEA9120B1B04F4C35DA01
          4CE81214E5DC3919D7372D1377EBA1739EB635599168D9C9254FC6D30BB5B477
          4636EAB33E74D682C83A03D4331963AAAB42D74406C5D8659A5EFB9321CF398C
          49341EBFA3388922828E82B249043C6A9D834D00965D55472396814201712F58
          FB13E58F0D12EF048A8DCBC43A518C64223982E13CEB385DA1CCEE7D379A9F98
          4FA2E97DF9F8E2EF518D5D8D8862F7FFE10760A1D8C4D1CE5AEBF88BE2EF8A44
          92DA2A123E799C4BA23FC25A8FC209D106D85FF4E71A60C0835147D5F726F12E
          A0D8BC4CAC11C558261E737908E3D3FC0321E8FD5299687AA79A6F451B5241E7
          E88B219D291625469B07C7818976740489CAA045613A4A04C5F36C12298976C1
          20C7D404D45E9AF6319F8E030DB9F8239B478AC4747BEC89A28CDE56F8867255
          F9027DB5E49E0790897B98D0A9DA0A99081D742E24D5B338E9815821B0648A5F
          16893C1AB7388263AA53787532131B52C524DA44815A721135D5542A4824B4DB
          029B32917B6996C695994522A12EBC1EA881A750ACB7280D10958CC694757012
          C93FDD62A72EBB451EC502E869FEF552623175CD8F0E40E21E286EFCDA84ED4C
          15FBC45BCDE9B7C3990D04E870D4265924226487313AD9E5264116BB7871E462
          41229832129173ECA1F524B196D20A4984B84FC48DEC38CD14F799180464C944
          BCB04EAEBB0BD3EB8A3DAAF63B4212417328966051FA8AD2C0A5AF97118B1BD7
          1C4426CA364E6652D29F28569902184FACF2355F637F782686059FEA9A41A2E2
          0E3E111F1EF83C2A833778FA3EB96C09122F282791A2E4529565179E8624F2E5
          56F18DF81F2DAA8E98E2BD4DE2937728B57D4FD76C7426ACA91DBC88EB2322F1
          15477143CE1C4426CA364E66D23A833ED9DA7B2075AC6685AD4FF195F70053A0
          DAB396D8F3DED4A6A316A67E9F9318C7945D1DCC8EEE3312A7C58BE399D9B36D
          3B131EAC139D4CCDDEEEBD727CC424BEE22826AF69864458649FC9266C3D129A
          5D1D4F780F096209953AFCFEE4C74C268E8244AA3F801DB1F5F2E36F6A63DD53
          072D6D7E45DACB331EBE6606C7A9403B41979ED28B7FA08E8A02F0004F1B6C4F
          BDA6331E811B98A6DCE63F85C78AC46D76F643B1405994A2347DB636A988FEB0
          2112657F59A0028ACA3B0F5DA28FC5A6A4423F4C7A47844277EC9C28F4F1B7E7
          4983B7FD258FAE4DE1A377C904809E6642CBB6103D519E5E00174FD25B92768C
          1620019EE4574AEC99AAB5B69E8F89C463475D9037E4A665171E6B122BA3588B
          092D3FE052178AB429999871D3FD4D68BEF5CF6AD5FD83ADBCCC9A7EACB05C8F
          596268598B7F86719C45BEC2F4D963C8371B7FC0579AB2ECF0C1B307A9323EE0
          63821F3EC8A88BD87D282457DDEABDA13B3A19A3735B1D333D712F1D911F0912
          77ECA16F02C57D4CE8066522680045F1FE61AC06864B4F08DA2E85A2505EF26D
          84E83A15AEF2C0C4874D011EF959D70D9D29E0861B713D455EBC5876344DB9C2
          C7F5D9CE194F96F93DB339F7F3E61C1AC546656203286E7D840431D8F87FB0AC
          B8522D203FE9222B6513454A3C783D500267768ADB75937807506C5626368262
          3227C390FD8F6E7786874791C944C35110B1B84C54AA8FEF6D1E69126B46B1E0
          FA5D50CC2EAE1A8A0DCBC40A764B694A66DB55846B27162551F4AF4EEC25B378
          7C7AA67CF868CF36DD2271D3F7060E83A2BC099D8FA2ACDDD20C89BF56F58755
          9274C328E6B398449190CBE351C7F755A3878A8B93383248CC973635A328E9E8
          499DDD17C58648AC2CE34B926E058A592C26B723082CC464E249A02BA8A4B8F2
          238BC4F45397344223284A19EB3BA1081BD1137FADFAC39424DD7A1421703DBE
          D138DF69DC64BD33D80FC54C120B50CCBAD9CB8522694826DE351429DF1775D6
          160E21047B4A894BAFF4C82671EBA965C4E24E28CA519A3E997191348A8DC9C4
          C2A7D91D86028781747135A3C859A43E636F619101F72B5DAF7744DBB9657348
          DC7AFEDA7AE8C6509435A19B9389854FB3070C996D5F9B58DC0D45E87A816352
          7D66F20968C9C93DBB366D1E89CDA15881C55D502C158B8DCAC4CA3FACB2A403
          A0B893097D61BB1A5130989E0B389243813BB66D2E89AF2C8ACDCAC4BB82E285
          EDA9576713C0E7838B1D249154C50A0E41E29F95AA57D2284A75038DA158D043
          AF4E362C136F2F8A7BF4D0DB280E2F1E2E1D154721E9606CB19416977F842496
          AB57D226F421502CF2735250F21E9A968992CF299F922F066E124500BFBDECCF
          41709AB258CA8ACB3D1889FF97FA6712559740B194C5C64CE82A28362E13F32A
          56DC363B99D09585ACC4ABC949DA62F111C196053B246DB1941597770812FF59
          A920015B7248AEE3CC2DAE3913BA0CC5E665A2EC83CA26ECE6CDA928167731A1
          3F08F8A2029AB95369E5165E9378075014670F2113EF088AC3281E40550B29F3
          08499450AF40E1CBCFCF945BDC8DA0C84E1F4426DE1114C1D6EC59B9F2B28E98
          4429148B2C85D4C9FDEC9626513C10894DA058E4BB922F6F170B7E2714ABB1B8
          22B13E140B5C29A0E4F2DA4CE8822A9046A2916C93D888097D6328E69AD0A02E
          16D7241608B3C67AE802E157873727F32AE5F70F44E2AB886283625190F83F24
          D1A90D45A9D63E3C8A079389AF512CB9D5E61192B8F1902F95542C53E5B7AF3A
          9C4C7CD5502CE8A16B403126F1E650CC274ECA6E29702E65D7A12199080B6A97
          5DFB43D92D6515AB9AD4108A2B12930FF972A198168B252836241361A9F47905
          4CE826515C935801C59ABD3945C449FB73A4516C4A2682F2372EF9CBBA9B2826
          487C2950CCEF6A64516C442692BFBB0AF8BAE3734A26BCBA282649DC78485A5C
          9E0C8AB598D0B54BC5466422F9F52A8A4DC9C348A564B67DC5E26E158A1B2496
          A158A02CDE32140B4CE86664E2AF033914253D02A01C9302DF95747135A3B817
          8B9B24969AD005D2A6316F8E3C8A056271FDB5319958E9275CFC3025294562A0
          6287BF138B8D7873D22426A5CB01502CB8BEAA2029D39FE2EFCDC9C4DD50AC59
          593C088A4DF4D0DB24BEEA283628135FA3B8078A1924BEE228362913EB46B114
          AB8A764BA9165B31A92C708E7C71D9242634ABB29F511DDE9CFA50CCAF4EA20E
          8DCAC4BB866249E09C0AC5659358412C1618ADA973BBA0B89BDD92A5CA2712FE
          1BD22489759BD06586C32D447137167348AC8862592BEC8EA21CA5E993B96291
          02C569623F96248955349BE287914A2AF05D4997771B50CC23F1554511F897DE
          E867D000F51D5B2456506C4A1E462AE915413197C457144567F4D9DF739B26F1
          B554DC014541E2FF98DB667228A6DB235F17D993C57D5144D6F873F8B769E324
          EE84629946589094D9F62F99091D9258F64A4B3D518742714F13DA9E7C0F2ABF
          7A0012EB46B18258DC19C53D7E0975A0189158378A451D40895F22334B1D282A
          6431FB8C6AE02024EE86E2EE30DC308A35787362120F88A2CCF33680A242C60E
          07F14024BE46B1228A2B12CB5EE9AD958A056DBA710D995C20C8773A3C108945
          56DAAD4551E6D5E424551BFBDB2E6E4D62E92BADC3842ED3161B33A1913B8D40
          3C1C893B79737687A1AA097DB3286E95972471A71E7AEBF94B1AA1CC70C9B593
          F74211F9DF621C86B1FEFEE6C148ACBB873E84097D63286E9078BB50DC57594C
          DC08B95F7DA6A228A2D5E164A264BBD58762B6EFAAECA2AA37C94DD90BC54D12
          5F1A142B494504ACABE72B100F4CE21D41717FA99822F1202816E94F2597EF22
          1501985F7F0E95F8A4FFEBEE5F4E0F4862BD2896A6DC42A928C7629AC4723146
          8B0BCC6F8F747EA9D6CE177EF2DE9CB9702346874FBFF18B8667406455E26026
          F44B86E2BABC2D12CBC5586D28CA7542B9C449F5D00092E97B91D1CC0F1FDEFB
          F326E6E2FC4615CB56E669EAEDA1EBF3E6D4DD43AF8ADB26B15C8CBD4C28A2E0
          F24902444CDFEEFC9326E627FE4625278BCCD31C4C59AC0FC530694714A5497C
          4951F4BF05D7205212DC3FEDFC7E4324BE4611EC83A220F17FAAEAA07B6950B4
          5FACBD371CC47B6F69E0874D9158C5DF27F3342FA109BD078A2189D5BC22A014
          C59ABD39F9D52B7E79687195309A29F1E9171AC08DAC1EF88D82075D27BD46B1
          E09A90C4CA28666568CE9B5354BDDC244466B3CFE05A22FA847CBF0580F78F1A
          211196FDB02AFC84F31F4E26A5A8EDABA15D338AC52CC6245671D0DD2E6F4E5E
          12F2C74335E1BD81BF757AA2B2B48664222C95F1157EC2F90F2793521F8ABB4B
          E5EA28AE496C18C5434B45E4266D156634DF330784A7342513CBD58D97502A1E
          10C5E19AC45A50DC7AFEDAEC968A28A66C15FAF69919263426136551BC2352B1
          AAB2982451B20DD6AAF701502CB8BEF0ED2D26DF839B46732B7A3BFE8F1A23B1
          54C657E94DF2BF972714B67D6D28D66BB76C9028D90674F34F7E05A5502C72B6
          155F9F8F22BCB413037C0C44F2456B55E766BC382BEA651EA62E144BB1AA8662
          65C36517B19887E2268975A3286742EF8C624EF32AFE37922AA24F09F9B245E2
          4C5E9332B1B85DD6297705C50A8B0A04897F2EF5AED3676F018A99525199BFF8
          2C9A15CB0F1F06C3734456991A9689AF51DC4892978A218945ACE4B3760B50CC
          6ADEE5D57335E1CEA66F1F1D9344A6A0398B25FB91B39FE6E542710F5D55562A
          5E104162F55690B65BB61ABEA4B892E7A5C5498ACFE780A9495BE50D73237BE3
          3251F2696AF3E69449AC8A267455B1B80B8A592CAE486C10C5F48BC9CF2FD33C
          85282AFE6FA3848A487D4285AD9238DC86F5C4AC27CEAEB294EBA1B8D5E49232
          DBFE103D741514D724BE3428E6B388C0F2EBE72A49DA2A8FCE74B299991C4026
          3682E21EDADA8DA15841594C90F8D2A388F0F52CE145E4E32ADD63940211F88D
          EB89594F9C5DE3571F4579A998247127140BDABC2A8AFB2A8BE4D2DDF022D2EF
          BED9265B590F23130F8D6259D2ED978A1B2456D6984B504C3F7FA9C65CF07A4A
          DA909DD81C68A6AC6BFE819E91F3403251F2612AA2B83B0C378C62B9092D48FC
          9F652CFD02D6F2FBD5C3A1882693EFC14D1571A066653D944C2C6C97B2E45D58
          944751CA9F73006FCE068C2189724EA712EDAE366FCE0E2822F2959B70DEF0F5
          2AED8182B3B21E4C2682D7286E2495A018912885E2AD958A08581B3D33A1C1FD
          F31EC099376A4626FE6659E3544DBE7328C624CAE9117B2A8B34F37B6E7152A5
          89633A4EC478E03D33FD21CAAB773332F1374B7FA7054F539BB258338A1595C5
          FD505C91D8208AE9F2F64371FB7272653F83EB619500DE33CF10CDB9A62999B8
          EBD3C8B81E6A4351AEEF2B2B6F270B3ED7848E515C9398F38BA9C384CE178B7B
          0892F813B2BE85204C8EEFDD3FEDAA24B7DE4DC9C4F2C629789C8399D0398556
          43BB661443161324DE088A656650D9E3427039FF1E84ABBE98F5CCF7DFEA0092
          5FEFE664E26B14CB2B968F6292C4974F2A42E05C3D492C9B623D73303C574951
          BD1B9489AF512CAF582E8A1B24EE8162F221A51AB51EBB65FEE233752D10F914
          B0416735BE97ADE4362913EF0E8A3BDDBED06EE124D2BF28D163E5ED9683A208
          F1789158D00C4840E80F8CB27A372A13F3EA5C22E32B781E329364136EDC6E11
          49D92886249655ADA2092DD7A87B9AD0CC54F95D61AA5010B2E8C37B86987953
          5CEF6665625E9D6550BC0B26743E8A3424F1E5431191CBF933D6338B74286CE6
          0727C79014174C0F20130B502C7BD97719C598C4970C45049C17CC5451A31820
          900694921FB449F67D36CAA48DC40AFB4D58F64A5FA39848CA40714562B6F6BA
          3B8A528D5A8262FEDB218BCBE7B140E420127ACF7C23391531BF79BD6664222C
          7DA552764BC1959997EF6E38DC3614D724961ACED5BC3935DA2D5B29C8BB7AC4
          04E23A170DEEBDD1CDADDEE6F5A4299958138A59190A6CDC1B36A17797CA6916
          132496F6CBB7C59B83665F3F0F4D157E40EE4424BFDF8224EF469B9793DF0F60
          432496BDD2DD512C807C77142B8AC5AA2896A5A450DC20B11614131E89265044
          C0FBDAE3BE9B884340287DBB37E05FF3AB974C6992C452E9226542D7D643BF54
          286E9278FB514464F6E2330835903055EEFDB576E6EDB25BB751126F442ABE1A
          280A127F2A6D38CBB501DDFC935F3F2914936883E0CA5E0BC4C8547933EFFA4C
          2C9A25B1FC95527040144BB1AA68B754355C2AD82D2189F23E1CC93658357701
          AAEB4FF2285A7FF5D95A430462C2C3175DB9EAC51F9B26510AC5C399D0B71BC5
          048C1189A58614CD2BBA961E5A0A4508F05F310D911D6B53E59E7ECE4D952A28
          364E62F92B95118B2528CADB2D65985434A14B658BF4DD5328C624CAA3982E7C
          5F14B7DE4B4E7E44C6E3A4C9CCE421BD7F7A82CA4755363F364FE26B142B552C
          427145E2EE2896B6B60C8A656F0F12F785BFA9216242FEC0901955D9FC780012
          5FA358A962218A6B124BA9ABAAA6D48A22995D8A382371528082FBE7FDCCE2B6
          AEDE4C3A048932327E47BBA5B2274322A954F44895B7278A49126F0EC5747B6C
          E50FFEEA0982AB4115EEBB218FCF8CBCF20A596C86C4BF2F63B667370EC84BAE
          8A622D62B109144B4BE2286E90580145A91F24DDFC5354C1221415FF6AF63D48
          D620F255A4A7472AC92DAE08C586489431DBB7D26F058AF96D7F50143749BC8D
          282A60F2D5F3B540847C6676407FAF434941710528E28648DC09C5D297777750
          4C91D8088A053FFF521415EC5CB99FC1C4B41BA6213E383941A4B8B87C141B23
          713714CBD4AB3B83629AC4BA512C138B65DE1C31B8A726DCC61806C337F44C0E
          81148ACD9158378A157A1390FB552AA54839AA6888EC6CB70CD324EEE1CDD949
          2C169BD0DE6F41A4C0158890FB10CFFB50E679F3506C90C4CA28D6D243CBCBC5
          9D4CE8AA68EF7AF7E1244D62397515FB86B21E3A555E4243F4BEB23F4B582A3C
          E00D1F544144AA7972506C92C44201D5580F5D1B8AA5EF5BAABC1DEF9E45E2AD
          4051017E38A6122709D7CD8337FB0A961224200FC566497C8DE2AE771724FE2C
          FF496E0245FE47C1CBDF85EB852A80FBB2E93DF3AFF1487452EA557616DA3889
          454D52B3B2F8F2A15894129228D77A8744D11FF12023494B85F2C1BD9C4693A9
          7D7CA27112EB46514AC7AECD6E91B3084A5276B1E01F8724163C49A949558737
          67B33825985CB28E595983C807F7063D35A3BCF2D25249CD9328D798598D53F0
          38378C624529BB038A2B12E5141C19B1586A2596D41D81E9FFF77CC36226945B
          2A9D7568CE0A286E65225F364FE2C1506CA487AE28162B7A73F292D624DE1214
          11987FE39B7FC8A37FAD35441EFFABAFE08CEC3BA07810126F038ABB4BC51B41
          3141E26D401111FBCA7AA6126D9D23A0F4C1C98986338BDB0145F8C52148AC6A
          439768BE77402A26492C7A926A2896FEF273EA8EC964F459C273C34EB18EB9F5
          965A525CD9D3263F1F8844B9C64C9DAB60D94A157C2814EB50163748BC611415
          3CDB541045C74CBFE8A1A25F9D54F3243E1E8AC49D50DCD76E9146B134E5E028
          6E9228DB7A19D5AC8AE25606054CBF01D58D2115DE31F7073AC0A046140F46E2
          8DA0F8F29AD029126F0C4505CCFFEBF73687F6B82B5B7BAB8771C143ED80E2E1
          487C15516C4E2AA649DC0345A936C84651C1163354520A2226F40F3B141716B7
          038A0724B111140BAECC2CF966A5A27CFE2D1265ADBE5D51CC34A1BDD9E5F34D
          0E31B354DEEAA3A2E29327651E37FAD81089B0E0694B1B53F2610A3234826276
          87D7108A192416FD94ABA158C062E249157C951A51E1432A0FFAA7ADA29F665E
          9B153DAEF8DC048930F8FBB0B07AF9D5C9CABE0B8AB7D78496CC9F49E221508C
          93549F73B869307305F10D1EB99D96149F382DA591F04FCD9128A72A95BD52A9
          87A90BC5524A0F876236898742110177347AAE26A73A700F62407F7002F89E2A
          4DA0D82089AF51DC03C51C120F822224FEF577619A434CEFFD9BFD753044990E
          BA128ACD90F8DB997BC09436497EFEB297775B51AC6A43AF52F2482C50703255
          9DAA28F2D381F58D348798AF0E3851B6CAAB11C58648A405FA6ACD284A99D075
          A0B89337A7AA588C1304893FAFD67E65DE1CA95640247464270D15D62D3343C5
          C82CAE963E8D1FB88119109CC44280F2ED9632A3AEA0B8BA4CE89D50AC4F2C46
          092189557FCA54FA64F6778482C9EFA60654F888CA3BAD37DA59FB8353509320
          E1474332717D8B126995F57099F9775216F3BB8F9D502C100335A3F83B489078
          501411F0AFD2FA2137987FEBCB3F4C6C0FDE148ACDC9C4D728963F527EEE98C4
          C3A18888330D39A4EB38AC18B19E798343D0188ACDC9C4DB8E62659B779DD42C
          8A3C6545E2C150F4F852A9481CC661D2B9E3E687A65274771914A5DE5E9332B1
          0A8ACD79737642B12CA971140589BFD845D72EAD5AD695C8BF7AF11C2964051D
          1F9AE01C7ED1D3258C41294152D60D3429135737A90BC50AE64466C9B70CC582
          571392B893D9978945112B10595FCF9E29DC4E8993A0E0F0FED9590B90B25F51
          5D28364D627D2896E91B726F4D1A467914B3DFB75471B9177C2324B179141540
          E65FDBCFC271BD30010A3B2578703E68050494FEBC6B42B1A1DE193481E2EE52
          B1A0E89D95C566A5624CA29CDA51508BE26E5BC17829E67D29EB983690D92998
          DC7F6BB08A2E7218149B91891915CBB8C92B28152B1797935D90F8BFAD6F5387
          DD92914EACAF9D4F55B26993F01988BFD7D113779641715F41421B2231A36275
          99D0A5624CAADDCAEE547CA39D50AC62B784248226515400BE0E8753C06A125F
          A81FD2CF8F8CCDE6CC79A65C73600741D21C897228CA35A65449F23792375CE4
          E56FCD284624D68DE2EA3302C8FE7AFC2C1CD68B4E46F6F2FD374E0C909C3820
          8F6299C65C88E2F71B23F1465094EB4D6A5316E51C252509592763129B411131
          33E5C5F259389CB2E250F8B1EFBF75AE92CD193707928A0D92787751DC5F2AAE
          484CDCA52E1411F117574EDA4C01623CE587479BF1890F28159B2471FBDDDF15
          14F7968A6B1213CF2365F3941BCE7816A987C98371788FCF73287AC892BAD3CC
          EF99D9B3921A2571BB62151BB366140BE4D6EE28668B813D4DE82489157BE842
          1415605F5D3EDBE4108AF9870FCCF3B60A495EF13282643F141B21F11B05AE83
          8A6231DFE49617567205EF6A4237D2436F90B8BBB298B296913FFB2BFF53A830
          33659500C57C6CC6619F19D365EC94FC8CF642B11912C16B14F7437193C43A50
          4400DB93EF3EFC94AB87EB7428CC9477FA6FB6C3F9363788624324BE46713F14
          5324D680A2EF4CC422A9CD8C2B7399E694947EC832E542C684CE7E90A6483C08
          8A652FFBE545314D6299115BD67AD8FACA7AB6B176599C158145DA6A51495B0F
          29A32C96A098F9761A23F1A651BC0D26F4EE286E9158EA4FC97F1208BCCBAF9E
          736B24652E7333E5ACABA52E2D65A721BBA5191261BAC5F633A177473133C3E1
          50AC2C65E3D3DB24EE8622028A7FFD95C3E77C6DAB870F3A6FF41020726DD038
          8A0D91086A46311FA85D502C807C7714D37A7BC955C5286690581D45A61492A5
          B052F89CAF6432A628B8FFC6A08508C9BC32B7F806516C8AC4DB8D622352B14E
          14B3484CB69C9C7EE359E3291FD3031B718A30C2E8DEC73F8AF7F2916E838651
          6C8CC4AD16DB45592C7BA552267445A97830BBA508C56C12CB50DC6CAFE0FA1B
          0F3F23303D6C4231BD7F7ADADE0C1823D706D2B797423125AD9A23714B2C3661
          B71474562577BA052816BCCF1C124B7BE8F83402D7FF9A1BCB9B637A423DFCAD
          2F3F3F329192721F4AB6C1EACE65BF0429137AE3419A2431BF3A35A358C19C90
          2AB894B8DC848A28E6BED03C1265504488CCAE46CF55B2E9B4090753DE79FA7B
          C789C529BBA328D5435741B15112F3F5A75B86A2BCB25826E16A423197C43214
          1510D8D7DF7C288CE5CD14260EF183F62FF5859592FB4A4A2BDD188ACD92F8D2
          A078DBA4E26F7312FFF7825AE7B41FF5ED311F4AD9C210306B99FEF0448DE6C0
          16F4546575AB8662B61997555CC324E6BF9E1A519452166F562A565516BF0105
          89A52E8354B2C78C143EB28C53200A2B6560A23200A57E90D22816580A198DD6
          3489059282E657AFA209BDBBDD922F117647B1C84A932D6F456299CB6095AC40
          7F124DB449E5C69469875F1C99EAA613FBD6A018656A9CC4F24EEB96A2B81B8B
          650E03C9E2D624CAA0A820E04D5E589FA68D14104E7178477FE3D8005B4EECFD
          502C508A7643B17912CB55790914A564FC2B846282C432141100EE6C3251F848
          CAA60B5BF8B083FB6FBCD5429864DCEA56A17838125FA358A5B8248945760B23
          CFF766BFF3707B9E8DE0903EE8BDD5E543CB65D455D5984B2CF8F44D64FAB4CF
          0F4062B92AFF1AC554D2068945CD135C8B58225BCAA1D00E3FFE83BEAA6C9591
          894565E34D5E2C4AA27818128B2CFA5A51AC60D966174DF39364130ADA5E1AC5
          4D12332F8410FA238621A330C34861BDF2C9495743806C97918DC54E3D74FEEF
          3F5D5CC9DB3B188975DB2D65BFD3FC64B976CBAF844442A11828AB5E78A4494C
          5D86F88ECBE32B1149641B43EEC2FEE4F74EE399361965D4A72CD687E2A1483C
          9C09FD4AA0B8456222919928C4BE1E2F9FC11CE5903223C54404E73FC96D948A
          DF3B1489AFA562F955EB946D12D789D8B3AF26CFD5ED593600033EFFF5F4CD0E
          CA08CFBEF93DBB3E1535E632BB255D5EA1C6DC0889BF5B64EEE5B7808CB258A6
          FF97288B8745B1F47DE7969741629488E762760304DB1CF25EB977D65591CC93
          E4D487965F99D99C72281669CC0D915880554514E51A53AAA47586D21B49998F
          12379273946C2764918820F1C75FDB99BA21E0136DF8484A4741F9F1D9411514
          2B9AD05551DCBAA031122BA22867D9963C4CE6136766A80F457963BD0A8A82C4
          FF639D0D2110382FBEF56E36865C39FC1DF37870A44182734A2CAC451D284ABA
          25728B6F8EC49710C5822E747714CBDE77E6351189E21BEF6CBDF9F4DBEF668D
          E64503290FFA6FF555521A133BB716B7402A3648E24B886223527117146312F9
          371238B3B1F3E9F6542F106378FC4B5D44496EA9521E0829BBA5EC9596DCBE10
          C5264994F3B4E45734BF054A502C33A177928A3BB1586AA5E55C13938808B65E
          88D579046471C84CE5E3414745A04AEB9552B70B8A5282A408C546492CA8D89E
          2896BD521914EB33A16B4691A57012C9BFA04E34C306648943CAA461FBAC6F68
          205C0D702B5094128B99C5374B6241C50E81E2BE3DF4CDA1C849D47EEFBB0F3F
          C9369479FCD7E09D4FBE60E27063B69794DA915B8B9B45B169125FA3582006F2
          AFF96D08FF6FA82919DEEB5037C4EF7CFC07838DE1BC971EC5C6497C8DE22E52
          9191F8D6CF72317CD0FEA59E967F9B7D5A8F167ECAAF765514B7CDB8E6499442
          31DD300743B1E0CACC926B968A791731127FE91719F348F8CCD713D6272B5917
          AD6E53D101512A0C0F62421F80C4AA26F4DE8D99F7C41532E443BE3B8A55C462
          0689DC7DFD0E3E3AEBEACC5426256D5ACD0151238A52B7CF6C8E4390B8138AFB
          34A64441D94D925F9BB2A72949AA8A628A44BE4814FF8ED97DE3D84004E46EA6
          578662C1A3D481A2FC2F21AB390E426241BBEC8962E92BCD97AF994D2255F001
          504C92185A284F3FFFFFD97B132FB9913BCF2F22002432B38A75B2D94DB25B3D
          7E6FFF16AF77C77E4FABF11C1ACDA8353ABBD52DA90F1EC59B6CDE64B375CFF4
          683CEB9DF13EEF7BFE1FBCDE1DEFDADECBDE5D8FCF37AF3D9278F441B2EECC44
          0288308E3C70C4F18B48202B592C485D4C2080387EF8E01BBF5F20001C991F06
          CAF2E63EA328D643222ED6E400453D1487248628BE89B2D67A71C9C50C625345
          DC22E955A681A22C84AE8B44388A1257BE3214355C3850C6B5A3989298B88637
          EE2DCEB9045C8B4A50E46D85A1982919228B99D5DA48D4B55B69A7CA5004C9E2
          8C85D0F128CE4B7F11ACDDBCB778A81105CA94BB9BD2A47AF653A0A8218B2621
          F4DDDA48AC0F45C9093147511C7CABCA54D4AE9802423119D97E7FE5F0BC8529
          6342182A46510920F8941AA0582389FB00458922D48BE277E31910FF0C0F2314
          3D5D7A6650CCD9A34E12F704C58AE3963D423121F1BF07D442E2573C0B286676
          AD9544FDDE84DB6E950F87F606456518244E529CF9328946284A82357314E1A7
          1414428F4F4CCD2456124243500485D0D3435195A442F12D5620B16A144197B2
          398AE392C128D642E2DB4CF3EC4D0B45A3107A2F502C93B8EF51AC8944DDB377
          8062FE1787C467164550DCC26A2371021F9BDBEECA50848713DCAC418D51A5A8
          51E49138018A206791CFDA64718B068AB5913889DDB8ED66A26390F818B17174
          93754F83BCA052B755CC9E4BE2B318424B7AE87CFB6B24711A281A85D04A7620
          97B0AA35F20459089DFC1490A86BD30C0655A068E473C962C54C7E7592A86BB7
          7D88A286FEE67F8A48DCBF28D25A49DC03142775166704452189FB17C5DBB592
          380D142526318A5B408E4D15284AA2349690F84F15B580A3681642AB02674808
          0D47B16612A711424B4C521F8AA0D3A04A12B7F6CD84C48A6A316A8F2E8A9AB2
          A88A12E5C5D74DE284714B2D28AA4268C9255C470FCDABEE8044A991E42D17B4
          C7D8C1A9E494CAAEACDA499C34842E1DAFD7439BA358610F0D774B87BF6212E9
          FFA030122FB90A14CD55711214EB27714F50AC4215F712C584C47F068AD3C091
          C38CABE21448D4F6B18BBDE364AA08724835D2A782624A226CC8601FA0186F9D
          0689B2CE726F519C5E08AD89E28044C9D9334151D26A5D14355954941E6FAC87
          4449C3602C163128A03C3328D615428F4804A108AA850A06711E2A00E1B2283B
          7B3591A883851E8A4621F43387E298C4FD82A2B2F4BA483C405159BB624AB685
          191267014555675D852ADEAA8BC41A5114130234667E93921D855B55078A5912
          2BAC8502863D45B13E1275B0105FC27C7E4191ADA24C4546D963AA8818144985
          82BE9B2511E61CEBC62D9ABE761528660A2E27D749E2A4288A436860C7899094
          1889590AC74C1DC53C895344517C622A41717CDE4AC9B59258490F2D682D1845
          99B53865C0D3EB44B140E2F38062BD246AA0A8746C8A3BED6B148B24CE1A8AE3
          DFE62816D26B21F11D90710E54919B90FC2D9108634717454D5F9B29B6C29D45
          4EE9F59008BB4EB5EDC639BE121425C138B70EDCDC2A0DA1392402D9811895C1
          B3139B4FB151D2543E8A35912839F9D340D148168DE216DDBE1194C2B824CE04
          8A2A2D3447B1361261D5830889024565C7A928B3681C8484D95586A22A897149
          DCDF28D647E2018A13F4D06F7049DC5F28163CDF1A493C40D15C15052442D901
          18D53C8456062BE0539A2BBD4E12AB43511542578622C085939654158A221211
          304ED343513384D69545D5294DD36B2511669C2AE2166564AB28B3681CDD6449
          CE4C9A9D204942222C4EAB01C55A7AE8716BEA25D10C45A5DDB8EDD693457314
          2B71D3E40908BD2E2171CF50345745480F5D33897B8CE29EA8621528BE412524
          1AA12836CF8CA862DD241EA8223241F10D222351524B1318AA43D1DCE762F593
          6816B7282F616EC695C52D2A762A4351949290F8CF15F14E6528C2C81667AFEA
          B655364B1A330512AB43D12884D629336F1CA499AC19BCCA52521255A17725B5
          50A028C9A30A1447254F85C4BD4651C32B186F9C0604E2A40189CF018A436B4F
          87C4031475511C9238E328F2BD6E23559C1289CF0D8A92866AA13822517D98C2
          3906C3C01024BBE26A65710B9D12893586D0A5E321CEA2024555086D84A20E8B
          09897F05A9852E8AAA101A14F69987D0C2ECF1F5299108BB4E41F52E716082A2
          EC5C29721AA7541742179352124117C43E41D1BA3A35122BECA1670145909B66
          8CE280C4E708C5296A22CC38CF8E2AD68A6244E23FC57F05A845B5284AD0AF19
          4564BD3F45120F54118C624C22F9E7E3CDAAC354EC80436818DA924632E92F49
          F9D3D444E829D2ED4D78EDD61D8FA80D45B3107AA489D26214D5D4AE05936607
          0BA14D51AC4713DF15E608330EBC3761E2E3F5426889EDA7E2A61552329A88CC
          5104458982F64E1DC55A34F15D34218AF0DE647FA1384ACA69E273A18A356922
          3A40713214F39A38812A4A6050D91412B7C0A315258A756822FE1E9A0E8AE2B8
          058E22C8599C3A8A054D9C368A46BEF66428D6A289098930D7BCE2B885899324
          1949AC35DA3861F0AA8B62511327A8C504286AF62A9385D0B568E2F76197B0C2
          38DA76E31C5F098AA0D6A8FA32BD10BAA48993A038DE5A0B8AFCEC7551AC4713
          BF0FEC4D14C6A90D458949CC51AC246218269535718651AC46156BD2C4194771
          E65591A38948C922CCB90318D55C15CD9DC5DA341166369569F64215410EA9AA
          0EDCCC3450E4692202DA54C50EC4A80C9E9D387B059F85F5DA341169C822EC1A
          539845D26E955AC9CBD4684C151143B2BC81799A282D065C0B388AA0304892BD
          AADBCEAED6A889687A28162DC6C449929C6609451189D5A00831AA0A45491E66
          28D6A989FB1045B388411F452189FB16C57A35F1F942B14A554C48FC1F41BE08
          77873D4691D76055E9F56A22F012E6EEA379F60A05CD982AF22B26DE3D2511E6
          167377D00DA11528D61FB7903AE66C6749D440516C1C263B4A54D084710B487A
          5575E09704807140A2592D6081C6AC85D0756BA2FA128618672F503412A4AA50
          1C9288948488ABF16CA1486AF613150D811B07C2E23E423143E2738222AB5F13
          0F5451A79D83254B22A8A9DCF42A50CC789D55A0283CA5F822AE9F44A07BA568
          D8FE524545C49023D108C5CA42E8CCC9330FA11571359A1A891AB238198A458B
          8142689D5809D2980A20C893B8C7286ACAA2923AEEC6E0EA744884D94DD1B0FA
          7A684D14416E9A927959DF582011D401C077984514A7A58907280AABC35D4F48
          FC17126214CD51EC3083284E4D130F50145687B79E92881428C242689573AC19
          B7807C6D555F5CDE588F26FEC0DCBDE2364C13C51207C5E3CD83C0C23655638C
          83D70189D5D4E29940B11E4DFCC10442A26A188CC569A168268BFC9832BB3E22
          B1925A548622B0C317662FE9B66BD2C449FA3455C38C502C1E3F33280AE47F4C
          A2AA16E6E2BC1728F25B1EFFAA4B1327329BA261CF038A19129F13146BD3C489
          CCA668D87380629644258AB262A4EDD50DA11528C24268018AEC727D24AA5B23
          B61B6F9F097C6CDEF1CAC81621E9B9D2688C827A4E99391295213408454D5954
          BA57D5A288502DB3C27EA0B2DAA421B4C625CCB735581655109807AF52F94F48
          FC97DC8BB25A14419D103F27C8A5CC143F331B6BEC9D018D91D98DB3932E8AE2
          105A72EE2AEEA1CD20484944CF3E8AFCEC791BEB2551E6244DE82CCE0C8A2A59
          3482E0F594C4E70845BFBED859D298031455ED1C92A83A8FF5D6A24614CBD758
          2D9AF80E9304BAE3CD15A308F2058C50448AE6809C45D559CBA58F48D440D138
          8406FA43858D20B40BEB7C654F7ED5A389EF30E5C9835DC2D26699A16814424B
          227A554EDC3A281B9A90F83F31E10E13D8544F168D4268C98911F7D03569229A
          18459071F602C5A9B8692989682F500419D51C456E73586D9A2873CFA066131F
          5F318AD5F5D0D5A13820F17942B11E4D44F5A2388963C3CB78F6501C92284111
          D654935AEC098AB4967B2CEF20188AF0B865421495DA22B435A84C8DC600511C
          91583E0C123D4D8A22C4A8999C400E0E37FBCCC65A9E327D675808E812AE1845
          90FE3271922423080446C16B29E3318965234D86A2C4E64628C27B157EF6A35F
          17EAD2C47215274451DCB04A9C45DE51BA28825AA31290E4578EC4E703C51A49
          84A3A8F4B1150DDB7F28E6497C1E500C6BF313795534776C140D63B2A34405D5
          86A2EAC202A05820511345909FA074EE00D73753E5A711B7D4A989D5A028397E
          0A2856ED2C0283D7228912AFDBDCA6CA5AA84C31DE36398AF56A22925CCC30BB
          C08D0361717A284E1ABC7EAD592051160042AE3AEE0E55A098296932146BD1C4
          770B85487AD8CCC629A038BD107A4214CB24EE7714EBD1C4779118C5BD55C567
          05450E893257673FA058932696CFD664EE152850AE0D459D32792DE6EE202D88
          47E29EA00809A13335538641C2EC83BA34D10C452316278B5B60286A94096E8C
          AC202E89D2FE05E0166BD7827BBC42484C6591D5A689CF0C8AB0B8456C4C2377
          4375D604242A2F23935AA83C12CD1E1AE4E094B3AF511351E96CD786A2040B50
          B725BE6624394DD81A398A2212F72F8A756A229A1E8A13AAE2ECA1282451ADE8
          D05254B59C328AB49659612312675515251E97118A461183CC2B4D48FC9F4146
          AAA21655A328F65A85D9D7AC89BA284E2F842E79EB0594A781A22462782D2111
          76BD2A6A212B667C904AC62021B4024579085D3B8955C72D5340D12884AE3878
          1D9008BB5E2B415125631014B315D345B17E12F72284D6B884F9675111D982CA
          5464344EE7250F497C7E50F46B8D9D8BE54D0F45B8632346712F553121F17F51
          D4826F08500700ADE6F450A4F56BE2812A1A409092A8AAC5145084F943FC9CB4
          42687C760A244AC2813D46511C424BCE9D49DCA20BC18044E52985F7D0B382A2
          E8C4442406AC7E1275436898DD14C601DB6D1A286A06AF2312AB45D128849E00
          458D5E655A248A7BE8594051724241282AAF2C486B72E963129F1714A746E26C
          ABE2CCA19821711650140B4765284E8FC40355D481204BA22AB285A3A8AFCDEA
          F6558262B43E4512754368A0AB8FF606456D16F522861C8992536A12424BEA01
          6307625406CF2E5DAF8944AC2C5D1229087732328EEE25CCCBB81259D442314F
          A20A45FE45390328EA98AF2612D542523C31E6674F611C088A658B31719230A7
          0A512C90F8CCAAA2068A7591A88DE2DEAAE2ACA19890F8AF183F517C18B41613
          A30831AA0AC5C2D6EA4964FF3121F140150165F08E4EFEA62496EB03BA5E2743
          1118A7558E622D249EA42A3B705B3C218A62E318C52D75A0080E5E072472EA03
          315215B1204848144665AAE2B21BEB2191C12E2CC65BE7EFAFE84DB8C74B4E88
          5137A7C7A21104C3824624EE1D8A153A8B20186A2311AEF113A20832CE5EA038
          899B3626715FA8220486FA489C0514F756152740F1AB6312CD509C509BF74015
          EB2111CD0A8ACFAA2AFE616B4C22AC1632AF1BD454557E908C15ED9566572789
          3A1A5F857BA5300E9C4589B64C09C53C89A0E849E675D78622248406C2501389
          19BB0872175FE746B22846B93214659703DC2B8035A64822BC16B38862A6CEE2
          FC6A2351557A7D28EE85B3A889A2D24DFB8398C47F6D7441CC368AE2E4FA48DC
          B7284E4315BFD28E4934D366017FC2C8764654B14612F72D8A5350C501895285
          83184981222C845639C79A718B20BB3A4954952EB9CEF7018AA0D6881A9390F8
          6F140A0732D2843DF4F450AC95C45C3B14670F8222F012961B07C4A2B89B3342
          511B82944455673B0D146532066939BFA4F20E78AD5612B5511487C00AB308B2
          83A480502C56AC661407243E4728D64DE2FE51C5E9A2382451E5F7558122CCA6
          75A3583B8913A8E204665318674214950103775D0BC511892AAC80D72BA0AB31
          895B240191B262851DEA2751567AB1CE7014278C5B342E61B1B3A80AC24AABC2
          53594E189358358AB0AB0E58CD896C9A4F9F0689AAA8694F50845FC27C5B572B
          8BA5840C89CACE1666A499429153F1A990A84451D3599C0914556E1A771D8C62
          96C409509C59552C576F3A246AA0F8ECA862AD28E648548720201FB42E1441AE
          393FA74CFA9448CC16BCB7AA28C1626F51CCA7E449941A8581B3AD2216AC18C5
          F10E5323317BDE20AD51580D78092B8CA36D37CEF1201495CD29E65424D14816
          755104D91424241A261DEE304512355104994D62B7BD45519BC5424E25126707
          454D59549EBCC10EF590789A29AC3D0D148BBE27D738B38A6299C4D941B11E55
          AC8B4495B50F5094180771499C206EE1C76926CE22E8EC818C5A54C5DA48AC18
          C5497A13CEE14CF01B99A1588DB3986D0C8FC429A228366AC5288EAB571F89AA
          4B4E29240C5589A2C438BA8E0DF778B1AD2165961AC325511ACC296A01EFA12B
          411162D43C8A3592A864077261491AC7DF499E1D3F09DE434F01C5F48F80C47D
          8B62B4D448E2ACA128368E91B358078AA3D68848DCC728D649E2018AC6AA9890
          F86F017E1F084589AB638222304E03A398FE532B8966CEA2241C30BF8415C661
          B2A3840549222C40C63287342511540B50DCA289A20C6A45BA51DC12FF533389
          2A76401A3F218A20E3D486A2992C7E792E21B13E142795C5EA51AC9BC4A9A0A8
          BA848DE216B1C24D01C52189669DAD268AB0AB4E951F2463190CB5936884A2C4
          59DC5B14CB051554B5221447243E37284E81C4FDA58A5342714CA299DFA7F0CF
          954651E4C4AD033F3740DC926E3C5D3F8966AA28312EC8CC62E3D48662852174
          964423BF4F534AF718C578EB344854CA98AA8786A3A88CF7E4C6A92F6ED12833
          5E7E773E43A2AEC2C17B689517A5B8BCE1EE95C412C38DF590A8E5AA8A1B2BEC
          F8F6018AC5C6E5973C89669D2DE4A02A5054760330186A22511745D595B5AF51
          E4EC5E20F13940B136120F509495AE2CB448A299DF073212C4599C028AF591A8
          7D4A41CEA2E212364751D2596A4260846231E9770E154834F3FB2A435169D389
          51AC9144D83965A5BFC263244204308B203B484A75C12B18450E894658CD0C8A
          CA10BA56123564B16214412CEE058AB21392FDCD23B13E14555E8F2CAA94B657
          03C57A493C4051D69AD26AE67742E2BFD3F5B579E6795650AC99C4031465AD29
          AD8E7FA7246A877D3CF3486A21A9BBAAA98A3A289AC759AD87C4359350742F50
          847696D28A9905AFF23207246AD442E2F755228BA62842E3969A48D455974C3B
          544222B9980166E16727B08DBADE9304AFDCF5E1CF1189F05A081AA5E838A780
          22284AAC8DC4095004B58641F23341117A09E736568FE298C4D9425162D30951
          AC8D446D9F2B73DEAA40117609CB8DA3E1A6892130433143E27382627D243E67
          28F2C3206314B32456528B69A00872AF448DA991C44942D12AE2963D431114BC
          32F196F8478EC44A6A01F46284C468D8544F1607ABB592380B284E1AB7D486A2
          CC242C21B1F1AF18605F702D74518435159EAC80A15E1227F0B92A41D1581625
          5DBFAE9B06694DB93A2989E83942B16612EB43511AB40A7792E42789EA00F5AE
          1AC5DF5A4C48DCAF2872AC5D3789CF2D8A458834511C92A8EBE0282E88EAE296
          49512C19B5261231BF31E0530A09C2CA944D16B7D487A22A78E56C1891581D8A
          AA5A5486A2869064165A1389D20B53BC3EDAA8A1F190B80586A29838A3B845E6
          D60A331A6C18936884A2AE2C8AFB17E05527CF8E5FE5C20E27EB2271421425AD
          3141517505F38F9F028A02BC32243E2F28D647E2018A13A09825F13941B14612
          670C45188B6014CD3C2E288A3912F7044590B3A8F27A40676FB0D449E2545014
          5FCC1A7633895B247EDFE428E6499C4A2D2417B5D1E50D179274A99544591027
          5C2DB613A4F10C94DF14502C17C4C449E28C8B24EAD642A5709A28C23A00551D
          E4CDA9974498DCAB644CC5A2A43702DB6DC650FC5291C4FD8F62CD241EA0888C
          502C93B8EF51AC85C4738C6FB79946319354058A92762BFD0D2E89534151E675
          431C52551D24CDA98B444D145597E89451DC8B103AB73121F15F4BAE57B0AF2D
          5138909120B2A83229E8ECD5466275286A5C58B5A128D6CB7A504C494413A2A8
          52B8CA5054C6828AF6C6BFEA23511745653B01AD51A108BB84B9C7EB557C5214
          07243E33282A4DAA3E7935927880A2398A4312655DC74CA138B92AD649A2E0E4
          9977747A284E7209F3769A3062D0427144A2068A9AB5981E8A206791D54022FB
          EB21892A14B5D50582623597306F9F09518407AF59122B41518215B0EB10CB87
          22276E1D3819D74C62853DF4F4501457CF04453359CC9028EB86F70245D855A7
          A84339E39A488403A8DB43CF0A8A13BB69F2D6E4487C2E50AC8BC40314331B0D
          50CC9358492D24A70454F59A51AC8DC429A358F46366064543554C48FC372023
          816B213B252023D58A627D24EA78880063C251945DCC10B3C82A2A6C8DB8E266
          C16B4A22AC2C780F2DB17E55282A6D2A3A7B3592A8A4CEFC9456D143C32E6145
          E54C5004B9695F5A4848845DAF55388BB0EB558122C8A68223EB24514716F70A
          4589DDAA45513362F8D24B2989CF0F8AB456128BDE9BA4350728E6961189CF0D
          8A3593F86CAB22FF4232ADB7168ABFF5E290445961E6611F3F63E1414A2151B5
          0750D07BF59238E3281A3B8B9AF1961282E241634D841A09C2A2398ABA718BD8
          A8C2E4BA495435C1E8944A83B0DC4F06C90F84221C0249C5C4ED2E1C94D5C40A
          5154D5622F51AC9D4495B2EBA2983D6F62BB15F794DBAD621481AE001327E535
          713A28EEB52AD64F22DFFAE6AAF85CA098D7C4E74215A740E2FE51C58A835709
          8A054D94163659DC0242B164A4C950E4DABC16122F50B14514CEA266DC024151
          19B7CC0C8AE3F5A2264A0B9B0C45580F2DBEA8416E3120BD1E1299E4C45485A2
          B237E15AD0E81286548FC98E1216244291A389338BE20436CD26D744229A1E8A
          E233CEB5A0D1250CAB1EA0E65014799AF82CA2A8A18A75917880229A0445AE26
          82BC012314C56E42F1A80A55B1905F6D241EA0882414483CAEE42F5F13618E29
          884595DF0792398551F550AC8F446920CCA41B654772ED226195B793C9253C0D
          14C749024D14594ED13C138513DB5CD05C480720CBAE4E1265265188215C16A7
          8622F04A015C4480BE514C6265CEA244E12A4311E42C0E926B25712A284A5AFB
          ECA22821B15A55AC19450D55AC97C403140D51FCD28B62122BAB850A4550AF5E
          992AD64CE25EA32876C4671BC57F20D1C40A515461053212246E519A94D54EE2
          0428168F559A05228B0A148176E3EDA417B72850FCE251198995D5627A282A6D
          CA6A27511BC5094EA9660F3DC125ACA89C0904B99CE59A389D5A4C19C5776B27
          11C6A2398A59762A435162B7A9A09890F86FF7E282D833559C06891214675615
          F718C52F26244E4F9B2558C11C6A88D7236FCD54489CC4599C4155E42BB941BD
          C528FE17C71312278E9E6A43B1ECC50082416963A643220C4598DC2BD8992E8A
          9306AFC52A0F7F2624FE3BB59054580B89F52B91455563A644E22428428CA942
          511C42C3225B50EDC5AD9164C777D35212017D9ABA28702D24D69F068AEF4C89
          44208ACA1046D44E5D679141F2DBBB886140E22CA0382555B4BE5F0B89C818C5
          7DAD8A70148724C251949455852AC2BC18008AC2D6D4A3894A1824F586388BAA
          8EEE9957C511891A28C2CCAB308F042BC8F5AA4051D29AE004A98544250C8575
          5D1455A7B48AB845C562B528E6F31B9308AFC55EA05861085D9326225D142B09
          A1AB46716A6E5A09C50C894A4701D275CC3E8A75F9898AD62AEA7D80E27F9E21
          71AA2892E81F1C1381318AFE0985F6CAE754018AB568E245100C927A3FF728E6
          489C004519165CACA84FFF6233F9F91DDB2216C1C3DDAA45B19C548F265E84C1
          2031A32A9851642FF1AD0AAEE9CCA098AF739E441D6771121443FF474B4F17C8
          76FC295A76886D90C6D7E61C751D8C42E852523D9A886030945739218CD12965
          E21D18774FB9DD60C12B1C026580542451258B15A048E82DB6D8B3C83246C98B
          13085B673468595F3934ECA36B45B12E4D94DB0E241F55F4D010144121340CC5
          EA22861289CA1E1AA2CE121409EDFD90B8D6119BB2CCC7B9EDEE93B0D1FBBE33
          0D146BD3441D14357AE8E704C532891A289AA822D9FC69F3489393BBF5A0BBF0
          D576FD28D6A489181E3994560F50645C12EB55C5DE0F9B879BFC5CFB9FE0375D
          AAAC43C1480A14CB50D7A389385BE7BD5245E525ACB0203F3B84E4F999748DE5
          827824D68922B91B1E7770718F74037E64ED9EF6D575107BDD109BD6A6893384
          226F075D142B095E21351FD4984BA2B2162009E6B2187C14BE9CC85EE41AB2F5
          64F332627369A76CFD7AF7E4D055547674C63D746D9AA84451D2432B500485D0
          0A148D42E869A0986EFB4D3E8935A148FCBBE4B81B6DC7BDC7413BE26113A145
          84772CE770BA756BEBD4E8302314D5CE658D9A38098A3CEF5B17C5AC5D2A4351
          4C41B5288A48AC0745ECFF59F70B218EFA61CFB7DF749DF8460B0AFBBD8FFCE6
          9146742EAD8FE7BF4D00B75B2642B1464DDC97AA3825148524D682A2D5BD3B77
          2CFEF76FBD7368F41656462CEF4EF30BD13ABEDF591B9328AD83D8D551A058AB
          2666EB0C4251C345AC42154BD9E93936EAFCE44D1097C45212FFD7DA6A5148B0
          B6FE213D1A6DF537774F675E07CC08BD8D8FB518C20FACEF38B478BC2E8A6216
          933FC69AC8E2C82A330A3A580A24664A02C52DC6281A85D07B8222E422622989
          F5D5229F60FD948647637F70F32B2BB91753B39DBF5C6C32C43EB1BED1A43273
          49AA07914566AE8951B5E2B83EF528B24B9144DD107ACA288AAFF38A21909C10
          5E76BF792C21714A1784F55316BE84107988AD37F32476FF6B7A2C12C34FECAF
          B5786257258A469AC8D8C6BC1FCF1E6A068D822A964854C1F06CA158899B06A8
          F990C4E9A03826F1B5C5FCCBFA3B0989E891FD8773DC465487227EDB88C43E26
          3D8482B93EC18581F93289FB0BC55A54B19CDF88C4A9D4C2FE8940130724C69A
          D82C67A7E8E8F450444624F6188D804318130C205115C4EAA2A8D9D1A9426899
          232EF7B1F94B25288E499C86368FFDC4EDB3591209DDFE6F16327E22EFF8CA50
          FC81C9732C11898D5E4CA287DB00129530405884A1A86247336E51A28DA4F999
          A39821D190451D14EDCD7F181E8BD6BCEDDD3341664F826E0C63E7372C2A381E
          543BC5E51D6F32D5C484C4308491A884C1BC879E6D148D43E81C8993CAA21245
          BB773B1D4FFC65EF8CC386238A04E1EE9DF62BE978E299CC78A2098A4AB7071B
          C5CE231219039258098A30B9DF1728E649AC1B45CBFFD3CEABC37B2CE1E25731
          418886E1478ED73CE2A2E41ECB1B880AAD5F098A6C324D646C59193B972B7680
          A2322921F17F5305F2120EB46A6105B7F0CBF11D66E63FF6DB74339D36B0B4E3
          D82F629CDE773E8D64D617DB148CA2FD660D24B2DFE2905849080DF33C24D92B
          2EE1423D55D9D587624AA2327AAA0A45446FCC2773719885FD20D984116D382C
          8CCFA4F5ABEE2922CE0E1CB748519C5013E7B7560A490989BFADAA98398ACA10
          4691BDE212E6EF33FD107A40627D281692ACDBC1CBE9FC44868B77CEF023D239
          4D552108E87A955467324DA473D82A24A524AAAF11050C927A9BF6D02CF36F65
          3D745D280E49AC1045493518B276FE51E7C5063787C879C4DF77A912AB09519C
          4C13C524AA1D1B088A2A01D4741633255781A2B91EA9EB3D22B14A146557BAB5
          F563F7483B28B95538FCB4B7F08DE4E1817A519C581371E1CEF390C403142742
          714C6285B590773AC19F517F359E263B1A382418FB9F054EF7A4DA28C2530A46
          71624D149258358A9584D075A008A24017C52C89B05A48AA013152F483DE5E0A
          7A365961692FDD274F29ED07CDF6B72D61410014A121B49126322FBDDB87988C
          445990BA6F50AC2C782DACE64884D5624214A3B019F91FED1C7ACA9630DA4687
          10639BA441E75FB768716F1314D5678FAF8914C917B661592A4D141A87E5FFC8
          EC26AE37776F4008AD42B158487DC1AB180F5624712A28C611741437878197BE
          1867F18F1CCB462864E5BDEB4091A7890C7B7688648BDF5BE8C4239E4A12671B
          4599DD463FEB435126980512A780E2F03CE2E1C3A50C8D5D4656A82AD72893A1
          C8D34416F5BE0D698FED0549BD71382F8C9DA5763346917BF27451CC963C5514
          619E47B25A2411560B493D54B5F039C78C7B4682ACFCEE12BF8FEDFC57E8F5C2
          3D60008A5C4D641B980C463979FF1B8D7C0AEFB1FC36E29559AC1ADC5954F9BB
          0C746461EB5EA00892FB78F9FB4512653B67374250E4D4A2F3730F4916F7DB87
          2405E52BD6FF51235CFC76A15355A3C8D7C48DA4D365BC7B76835D9224D1FCC4
          1C89CAB3A719B768A2A83C6B0014270DA10D504C48FCF7506E4B8D52D5A3B013
          0E6E2DF8E92965B9FF06DA439DDD93B28272197B3F6AFBE1E9905BBAA4571769
          2226096CA900E6FF9FC862BAB4A383D5244E18C496D6A78B62B18A461068F7D0
          2989600985D542783C09EEE057B05878AC8FF17B041A42873FEB61E73D4EA021
          4751A9894510497A5852EB968F5DACEA9D01763B40B1943220714A28EA922840
          317DD89386489095D8D589E3F6B7047E22618942A3BC8F986E1BEC35E7F7964A
          6572497C0E509C3C78CDFD1C92381D14B549E4A3E8FDC56B4EF82307D1EFB816
          C8A1CED646A089CC0D907CB1DD9DB99DA5D243A60312B1260C15A3088A5B58E9
          AFB4B8E9A2382251BCB3512DF8F6D2271171B0F2FF5160B39DB93EA69DC67B54
          6C73FE79E49288BB968F0581F3501C1D6B73AEFCB4F388445D182466E5AF722C
          AA8B621D21342C7855A33826117641826BC1B517A1D7E38825EDF378FFB7774F
          96482C5D9FBFA05EB7E1CFC5B3057BA76436E7B68072EFB1505F759305118730
          C4B98A4624EAC200924578BF0C17655004CFB8EBDCDD21282AAFB10C89534011
          B3DD9FF7D0A2E8804DD46CBF21C868940709EF62B7E336C3EE5CA7E17CCDD546
          F17BDC67FB7A48B9B851FD3DE4F2FDC4CC5BEBA4563B4051909425711AAA8808
          11DFE3C58C85C2F60E13121277B1EDEE3AED7EE36B2EA19A287E3F9DCBA0BDB0
          F8669F5F7E1D4986C40314D5F971575981C4FA508499B77FEF3BEE9CCA7C24EC
          FCA51F44916EAFD1F29C6F3A98228991CA2D68BC6E4822453EED2EA27E933B8A
          937B6B9DDC6CBA714B1D28CAFCFC427E5342314F22D0639EB81664B04E334956
          78935A73DD5312F30C537EB11529A1B38BDABBC169A43CA5C53A1868623C09C7
          EBCEFBBD45B685976524EE098AE2E8D22884D644D12C782DAEB322899A289AD4
          82A0FE6DA71F05AACBDBDF9B470345B3D04F372C9774AD1356A854B8ED7F12E0
          8DC6F7FC5FCC6DBF5B4812DB7CF84B531323CFB01951B8D8EB91792F2094FFBC
          F398C44A6030471154BE2E8AA0BE715214FF5E91C4BA5124F4CAE1A0E3C44339
          2C686F2EBD61D318CE9F62DA3FDC241FE39844158A04F9A1E546100F8770B450
          046B22439E8BBDA8470E83EE22DB4D6683854A120F505467C74B299358378A3F
          5B6FB847D20169ABF3B9B3B34608EDFCDCF55F68B2783C3121518162D8FB8824
          AF14DB7EB309EAE8B275806962129EC48E61DC25F782E1670545EF8060BF0BF4
          87B81513FBE0BC0DFB14450E8946710BB416E492D53A3A8E3EADFBDBD6F960E3
          4F1CF75898BC677B40A2F4EC915BD44E9E54658DDE7B994F0981BC1806D4448A
          922E39A2108FE73F4849D4445115C49AC72D2055360FA12B0E5E87AB3C127551
          D46191FC74E7C5CC9964F62F7BA73E9CF35F1A88E488449979823BED78326180
          49D85B63D92448ED1C9526C6E189BF1B53C8BCA07043484AA25110BBB7288242
          E8E9A0C825511B458924151A457F4A8F678713F1236BD36ABE3C50B60C89C293
          47E847CCF7908D7AD8729C6F3AB932003D34136B62E4182297C51462EF50E418
          1682E47855F0AEB094442314C51507A1A8EEAC15D92B7A137E15151D3E24BB62
          0A9FC4DA50643FDB3A3E70ED30A271D4E23DA1C3CFF831F6A9B57D465E1043F1
          DBE1DDCE4287B137FFC26F7CB53D9A7A004451A48949901C5118C66335497892
          DD29FE1C3A9BC3DBAE1D72C7137F17646D49C59E7B140524D684220E6F90A3F1
          8BB449678331BCD20EA2A86570FF0C930741A3F7B6AD2828F94E81BBBBD8B17B
          98341A7FE466666D890FCAFE1568228DC7ADE3B19A98C2D2796476739B369B9B
          2DE2160FCC927880A2318A2212B54368108A783017073FF2FA2B687D217809E3
          745601B3BA8F9DDE9B2DCEECC4C282E9CE5FF63BD86A5144C2EE5AB9620A2F46
          A089DEEE7CE0CDEFF2270AD1F9BE3D9889C3FF0AC688C40950149F5CEE06A6DA
          AA87E29E87D062128DE216452D70783B21D1FA78FE5B518CF2110D5F1ADCAFF5
          9E38BDF61B0474F6FC9F78AECFAC060EBB8D93F97B7D8A539A5491AB891EDE75
          028C0413D65A2C74C74F2516963C89DA2174C66E0A1824D94350545D0A55A008
          67B1543909895587D06C4C626F7BEB4A18F5B357DA2FA731F3FD5E88D76C44D5
          D68B45CBEB35EDEE9FF4D1F2C67B96CA5EA5DAF13491E12EA32C7B58EC175AEE
          0E9A8F9F72462D82FBAE08D3228907281AC9E27F2621B17A551C90C8BCEDAD8B
          8C92E07A4A62EFA9DD197EC45465BD9086D422284C1E47B5CA7B2951E469E2F0
          399664498213DBDDA12DDB0A77713CBED422A5AFB08C97128907289AA01891F8
          57E4DFAB8F523612520BC62591D9BFDA7D67015141C685F5BBC1D893C42BBFBB
          C48A7BA950549018D7C7C59B11857DE2E075E6B29444C6FF3C3AE291F87CA308
          1D4729EC9468E27F60EAA3948DCC6C1566477C0E89E42159BF841913E73CDE40
          E84DA791C856B2DA5B78BD0CB002452A21918D426437F50A9F9A91A81BB764CC
          56318AA04B418162D1B9AB24782D1D9D68E27F907B77A2557D5924C1AD3289D6
          AF3A17C4152C6EB8E72D62CFA2FD3984761BACB3C69B79200DA1EDD7C524D279
          CF6B21E28C82135312B561189F3D050CB2EC993C59513AEC4A285236198A99DF
          A926A2AA5114E49721F12A63985D6CBE1293D8BD9AAA55FC2102FED1E30DFD3F
          DF7482A64336A28DC475BED1E0ED244351AA89ED7E33EE943D3418E434267102
          1441B2A840D1AC8756F4267CDB5685E24013A7846244227B3522913DE826AA43
          5AC72212EFDB9BC31DEC37E7F9478F3610827ECAFABB2B27A87569AEEFFC514B
          7C22F82695692263F3DB2E73ACCD56FCF894875C433F5161A7BD4551E956ED0D
          8A434DD44051DA8FCADB33201191EED3E40D2478293ABFB8BB41878F72DA9DD3
          E9D8B6AC83FE13E67B8113C9630B3BDFB125AE12D7A454113BC737F5369B031A
          CD351199C1B0C7AA28776C04B6AD06C59126221D164D511C921875ACC93A4DEF
          AF8CDC32F2311E3E652A43F146CB6261FC16C6DEC21B144950E456EFBB4C3E8A
          33889F775CDBDA5CDC1A8EE21890585F102BC97E1A2816ABA81F30708E1F6B22
          F838617BB98DCA2D2312058BF5313E3D1CCE9174D03798E5C47D7C7FF12B8784
          4611A2F8267764BB63E55F2791D29819D93620F1D94591B7832E8A2A160BC767
          35B1421405B518442CC242B2240A59248876FEA41FFD5ED97EDB917415229372
          3431BDDB17E6E6DFC42345515495A8767CB72FFEBCB3CBAB7A42E2EF2943DEBD
          4511E41F2850340AA1C128E634B17614131205B76FE3254F2217C51051820846
          E1E00E4BC96E4A14DFE4CF80B093A9B12146B89C48596318C620FE0C88DF838D
          7F480C5AACF3B385E2E4AA98D7C4BA5124C1F58560050997A7F6EE194C253933
          B4F1E77D6C1D5A4F52F0F2C61A925C9F7C93723511C5B37116C3C09BF7781321
          72614C216D48A29A1D3D18942A5B589D5955144395CDAEA0893A28AA2E095E2D
          D8E5566F11A1CDC5F8FFE5657395BD859904724C3FDA6CF458D34ADF00EA2DBC
          2E370AEF72785334673BDA9A3C35104F51E44C77486EC0B86EE90E7442E29725
          B1A2B039AA4BB88A10DABC7455F18CBBCEDD1D82E2DF2D6862DD28527A75F4FB
          E42891C6DF78BE6B3BDECAC6B99831098AB7FDC5DE5C40B6E39543EB8D9345F3
          29CC85C49A88929732A2F18459DEC7C32DFE37EFD99791098A95F4D0F068A58A
          105AD2E598A0384EFABB454D941E56018A24D3B90D3DC2D8EDDBF991BFD4238D
          EE29C29B71385EFAF7AC37C39F0F9CC4F0ED66662F208A6FCA9EA84A9E718E9F
          B41F3C448071EE584C291390083A79FB0BC5E24E13A158D6C4BA55B1B0034684
          F63FEA788B5D67B58DA288051746B60B476382FB1F04CBDB6FB71C14309A9B00
          014351AC89C3233C3478EFC3E0C1AA318DC267FBBE8C64CEDD018A6AA8789A68
          16B798A08819A3FE2F76828508C3164D63675C1ED92E1CDFBFDB207EB0BA3DFF
          6DABB013BF360573BD097ADE99A1DCC3A603BF514AE2812A9A85D069124F1301
          87F157852C0AB30BAEBAC162CF5E6D329A7C6A7C4CA20472FAA7D42398F6FDE6
          37E60B0F60098EC9252935315756EA36C60FE027DF329292A8E35E296CAD0862
          7551141BD32884167739E628F235B1F21EBA9C40080D7ED6E9390DB26ADBE120
          38C89128CEB8FB23C75BDC6D60D6E89E2C7CA94062FDE12A4C1387C70D8298E1
          4B49247EA2CAE6D506B1E6B208BA14CC436853374DA089D53B8B993412395EC1
          253758D86D909576F645D9F497D629429519DB846EFFDCED3B4B8F7BE78ACF02
          AA51D4D24494B88D991735EDC849D4397B0A5B3F67288A34B16A14599FA41D69
          A485F4921D695AD7B696DA598E486723E858E7B0DA7ADD1F2D3D59EE58040DC6
          13F325892B96AEEA68E2E8E83888F1626974F84FDE7F79BCABD87A07284AECFE
          9F8A34B14A14A38DDE87A8FD567C5F37FCE39D434F9722D7B095FBEE3D0E3FA3
          7ED366DF25EA8CE9874D2F8A55423F74DF68CBDBCB43515713B31944410CFF1E
          CB97F3FB1DA028D85D6CF8D7B048132B45917C18EE06EC2A45BD1F35A338D9B1
          19CDDDC5C0BDCFBACDF6B76D4B66A2E1EFFEDD26E9FBAB1BDF77AD52410A14E3
          3FA6248A96228946281A05B12014D5218C227B61042F0EA1255196D0F2118922
          4D443A2C2A6A61DD633EEB86D7FBD717C22376160446E2A8193FB0BED54A5F52
          A8863CF83058DE9EFFB68DB9AF8E978C2BA436E5F7CECA8F600C97D2048E1289
          B386A2522115D98BA3303D14E521B49CC4CA508C480C8F3CECAD356EE4E6E290
          DE138A0FBB51847ABF7305895E12563264806C3BEAE76143062514793365B167
          033E83112F4A3F5161737314C53AA3CC1E82A2247B786B203DB480A984C4FF28
          06AE221463125FEA7DEE85EE70A62CB3773758E8B7B71783E33426F162FEA55F
          B2F65A48F6663B058AFD1F70E76C3337B021FF13DE7786DA7C6651AC42152740
          312511D58DA2758F864799FF08D3844466779FD2B0B9E17897C8E54329899740
          46D23E7BA5E399E0E90142244D1D2ECAF14488CD35E3968CA3A680A1B05E852A
          664BAE17C5018912E22A895B48F766EB0B017E64595B3189F8613774A300C58E
          FCB3F77924D68822533FC7225E54F758647500B4A662149571CB1EA028647144
          62CD28D29FACB78E914F2C929048EE3B84BDD540946649841929FE610D7BF250
          1F453A25122B8C5B661BC5B208336976829CC624EA1007694951153FDC705F7C
          3A201177D76317D17EB74DE8C50C89302311FF23FC34DE80DDF6F7425D14FDEF
          4D89C4AA5104796B92EC551EA4AAB60014737EA53CBF524286C4BA51DCF9B30E
          6EA4BD338A9F725EA7FDB9AD863F4F3324825024375B3D2B19F171BBA7B55511
          7F47E427CA0C303C18EC2772EBC06BDCBE42710255CC9258338A28F8F913EC86
          C7DD5175EDCE13BFD5758F26A338974A8FDC8BB2F66FCD251FE9418476CF89AB
          573A6FE96F8126B2050F0116770B163B674B54B2038601140689B33747315BB2
          24C6E6ED0455C51C8946286A84D0FEFBABE8E9DCE136A58337C912843B682E9E
          703522518922A13F67BE83769045E73CE73B0D71F5F828F234317EB42F44A0C5
          0A8A2FDA9690089531300C70675115381B398B75A29827510338598AB81694FE
          0C071D77B51D66F688EFB13CF27CDBBB6253C654A788D01B836F0F2C867EE31B
          2D49F5B83D344F13930F9522D0E220D57D674E1D94320686C1286EA90E457173
          4A670D80622EA5486225B228AB05092FBAF11C6D72247B8F39EEA8C3A0BD8DCF
          D8D2E359AA89FD5DE4341CD6B3ED376C6149888F225F1393D93690C5E53FEF2C
          2411C8CE018A25128D545107454430EB7C102CF62CB2D40E33E795F49E86BBD6
          05F9F1F1EACE0FDD3E5EF423EFD2F7CFCAABC741911ACE80181C527EFA3421F1
          F715663B5045955DCA249AA9A2D84DE11D137570FDEB518C6025B372C627D7FA
          18AF11F91355D12ABDD76FF84B5B0D447BE47C88A42595511468A27AA1A3BAE7
          979444A56D2A534549103B3D14793BE8A298DF8943E234508CB7B2FEEDA5C867
          8CBAE9D10CB13189D2610E9FD9C4FFC50E0ADF7685D31979D64B17FEF758A81F
          B980483CA648FD5DB48842ABEF62DE0C88DF571B67B651D41CCDA92E6E19A6F0
          48AC0645258B0485E1157BE989DDB0569B297E1912258787770FEDFA672DC428
          C87E4545E26962B4A587197238A00D76E859DB8B512E3B0BA5F7D78D489C1445
          CDF11465872FCE9EC99321A5578862FA974B229218D5084551AD2DCCC2EEDDA5
          27CB91D31847305912458DC0AC7FC7B283B92DFB9D2666A1B8CCFCC67102F77B
          2C5EE8ECDA6E0C1AFF73173D161F85E3C7ADB190442314154EB1607750875F5C
          55F4CB7B8BA288C429A1889247E9838BAEBFD4B1C90A7E608D49143622FC6833
          C285FAC1EAC68986A6A78FB89A188F6C5BF104708C49534222C2A26F997E4512
          4870EA20AAF3F4557166501492380D1447E68C23983FEEF46CA7D13DCB7DA22A
          7FB4FFA7D1BE0D8243A77B8682511CA6F0DFB3BDB01BBFEAD66A3091265AB817
          93388F8B8F2CA424A2BD4011E62CC2A315902DE1C56BA12826516254784AA9BD
          34B85A3A68153D41676C4282ABF6E2EB0DC1F1859CFB7719691EFEBC7311E62B
          6639E068620FDBAC13EFD0662212318E498CF620B8E0490E48949D9C4CC5543A
          5647DC52358AE39241AD81A12821D1084579DF40E88FD66D6E7C4AE7D79BDDEB
          81AA51839DFF38D544D65B7C8B225D14399A1873D68D7FB4D42496F618913889
          2CEE2D8AA2CE478D22481655B16BB2F5AB1212AB4731923DDC5EE21D45D8D3B0
          D13BD1A0E2EC46BFE8074D8F2016B6D79BED37E1F61B5A8FA78969DF2BD5449B
          267B44FD77E1C6F39844188AB03E0DD0184979E628168FAD044531E9E3AD5212
          2B471107F927AA325F4B66983CE892536A14E3D8D9B16973D37E730133AA2CB3
          643D9E2632DA8091884814D3E46FB464483C405154881A45398955A348FC1B92
          6F0FE047D6EE4565078D91FF617F7923BE41CDC4AFE496A8225713533A23126D
          2C27913A3212918C3555B25EDCA24051C2A2268ACAF108CDB84550DB84C4FF5D
          231C5627485A4282EBB2AF60D04F3AE7892CBBE417459412120F8C5F5BFDA65B
          DE4961BDE0BB3C126314B9F1C8700F30892014356571D2F11471F67C40F602C5
          94441DACD409E29690E07D72BCC98AE77A0806EE6DE1EF4BF3C3F4963FF233B7
          F13C7983F70549B979BE6D4A6212D3A8495475D126282A65B16214E1AA0CD178
          108A7F9892382D14E98FD71B65D5C398BC98CC11CBDD63E11D8FE9CFE351ED01
          CBACBF982111683DB9262AFD440089CF168AEACE5A5E3CDCDD60D2FC86244E0B
          C5F0273B9C69067341F082134F98BDDFBDC82571783C66B77BE98CC443DBE810
          DBC2E724979AC07ADF96F889E291EDC1280E88C403148B0701547144A2118A26
          710B291F855137F9D233C20F762EF3491CA39C26C77F09215839C5BBB4507EC4
          D248396BF4961117C56EAA9A8AD859687970F2B385E2B8E48955714CE2D450E4
          1C45E835963E914FBED7A0EAEC58FF1768132DA2AF3709925E6ABCF10D9E260E
          47B6199D138CBC33B69394251BD92E153C59083DB5D11C80DF282F9FC993F955
          2CEC9F21716A3D743989D01FB14537D2B74FACEFBA4C951DFE09A69D180BEA35
          CECAE7D572AA472577FBE271A6857E2B7E59D378F8DA43A8E13536AC249491DD
          EDE3943C03A3391293A86451F352980CC51C897B8622A11756169A0A12C71DF4
          0D271EF5A3F1D30317D5F36A8B1B389A983CEF9CF2459A7D7B07B548FCEC54B4
          F811BA5D341F784E5250FCE47DF16B6F0212A786A2C6788A247B6567ADC81E8C
          A228FB3C897B856286C4B75CAA2A69E7CF833072D51CD4B33AE7092E9C5295F5
          B824E2EEE8D32ECC6A6EBB8839C3341F61EF506FF0C00D16CD4FE490084251D3
          59DCC7281648DC231433BDB38CC4E4204C7FB6E5EE2E7618990FFDC637DBB878
          0A14D6E391188962403AC3159CA40F1E1A0C62FCC6DF376D470E2394C43AE296
          FD8B629144B3B8054E29BFE571C4F277822462F94123445221C1ECA75BF1F3CE
          04D376BFF17A83F3DA45E9D9E393889F36FB24BF25FFEFA0A25E9BFF1CCB1F28
          7D38BD644D16E0E32992EC95218CA2B6E0109A9B7D89C4AA512C0527BCA16876
          76293CCE92519C2B5628CF2E2291F63BD86AA56F2321DC926417008FC43838DE
          C296A481E9B174A17C0F2625511D4EE8251B8DA798A0A813C228B28784D0A536
          0F7F9549AC17C5FE75CEA4B075B6D45F8DFB3CF2ABDE6512AA4A0A6E2E58DB7E
          1454B046778DF24B92F4477C1259DF56A248D91C739980C4031465CD51A3C821
          B1461431FD61D8E78CD79195F4F524D6C7F83CA2AAB3C7B67FF276F3163B8437
          9DC28446088A221251DFDE58D895BCBA8ECE6D2DF19EB71A92383B28829CC559
          439147627D28E2F00A79D52A0F5D93F4E97BDCDB246F23E0D9A321B56C899144
          280A488CBA7DBAE1F6E38F8CF3BE328ED8DC4EC35BE2813A22517D8A349361EE
          467EA351DCA289A2F29A3341914BA2DA729A49C3041C5E93CE0A7BD4BD487855
          2DEC76C57EA7E57FE83382CF58A02B3DBB2A2211254FD7CF07DEBC17A00C8EF1
          FD44DBDD71ED9D3987AB986312274011E85E296CFDACA058DC29FE2522B16214
          07497212A3C879E74A76A45A905DFFD6E22676C206A14EE72C0399379BA998C4
          08BAF8D3A5A18F7077384F83A256FC44FE668B38987F473A43A2218B9001908A
          C75324D9732F665D14793B30C1AEE90F2189B5A01891987F7A20B3E0F0136777
          AD917B1C80971DA13F8962E7467F9E466E67EF9C051C281AAD4A4844F11BC39A
          F1B74B5172177A7133FEDB42C441D8E3BC252C5D72241EA0688AA298C43A508C
          FC44DC5EE69D51B6CE82AE75C12E3C76CFC92E2291F53B6E332436F51AAFBB40
          F38ED6A5240EF649DE60E78EDE63E72284C5FBE749DCB72882E216058A126791
          494804F87DBA49989DB316B7394987D0FAEAC619CEB3CEE5EC1212ED4DA7D1B5
          DBFDC6B75B50F30ED79524EA2E05124516606862143561301FCD3147D13C84FE
          031989134527FC241AF46FC6BFF0F07FC39B18E76C9B9F53393FFFFA1CC62C64
          F1DB8DDFB279FBC850AC87C4AF32E119CB6E364151E9F972F7178B7065A33992
          EC0D50949358038A827885651FD4E35775BCDC687B84F69637E9A2F516BF5089
          90503E89C0CFF6B982F1C4AF4AA7EC8E371AA1681EC4827A686EF6E628AAAE84
          A2F40E566312F15FCBCDA39B944BC085460923E7B4EA949353B120D2BFC9D80A
          7BAB7FD79AFF9EA036622C42EE9B3CA917C528AD384E91FE892268FE9B3CBFCA
          D0018AB9ADBA282624FE1F130CCCC813E80F3B73DBDE8D7152185C9638FFE882
          CD7B356709C5788885D2788E22C88BC9277D933B2BCC0A46B4755B5DD1AF961D
          F267407C95A10314F35B212866764A494420AC34928629FE95A6E5CFBF3D1A7F
          6667DB9ECC476B76AFF23202D501882215CC94C5C32F48C6EEABF057BB4FB8F3
          13BF5AAAA8298AB09327681CC76E7B8262A66445F9A326277EE25F4BB29C60CC
          265AD656E8CBBFDE7D7F383883C3CB0BC18AF8A0F50E395F7CA20A32FEA13452
          36E99B7C12894CAB878BF0FD89031241284ECA6215284A58E41B543384D64431
          FA3BD24488C2692525296BABF4D8FD9DAB191289E46E5F3C03E26CE9D9BEAA51
          FCA64813917A117EB76F48A2124555734C6471D2F11471F6FCD6802F051D1433
          24D681E2DA0A9B98C4F2C989BDC430FED01E823F4F35FE592F89B383222BFD55
          1CB4B7287E254362D52846499A24D25FF3482C9D1CFAB34E1F35BA97AEACA62F
          FED44351D43B83BE342E2411558B22ECECC10B9A7D14BF32F21321E6D14EE290
          78B49D3B20FE26E9E88B2C91269EC35454C4F03872256CD9CCB3DA1BCC392BB1
          9CC07A7C12995B7E4B59B6968327AA0024C24268A563BE4F50945C77F932729A
          A8368F66528944762F0C8A928857465FF18B34F11C0985850C0A0AAEB5E31546
          E73AFD0B4462B9E26AFA5B348A23695E6F388556422230D6CC6CAC14456541A0
          C0058E22FC5200BA1B4512AB45B14862E438360A4F0FAC2F7AF6B161B2F537F8
          42D43B4BB53EB9EFECA05D3BBEDBD7F86E2393CCAF4DD192DFE48E6CFB82574F
          20D49D0F1AA3A74C85B133AF24B1719E29140158CAB307C9628944731439D3F7
          58F0418144340A0C58FC06C433ADA667BF38186E24BDCF7757DE91D69A0D48EC
          A2C50EA6737D6744225C15BFA971B7AFE92573677787BE2D9B8B42252189CF01
          8A46AA0842F1CB24EB2742CC234A62F46C793B59A60512470B66C18F71D87FA1
          35981B6BF51E7B214EE76CCB55F1D2B2EF1DEA581DD4C29D8B2497CCAF681E10
          3E89E5D2707C0B707E3BEA98878F54C74F1010FE3D96D772FE83BC3A998D2621
          B4398AAAFC24D9D7AF8ABF5FD244D3B865ADDDE76CB68EB50424D2F3ADA67FB8
          99462B8C74D7BB74E90723AEA428BEEF34E2A7B310EEDA67693E597074360948
          62FCD69D5EDF197D6D35E630FA9F5BDA6F48A2268A33339A23015AD51ACD4B41
          5A7AAC8945124D50C4FE55CC7BF3E04A337CC42111B333ED56FF707B70DF1877
          9FF616D95B8EAAA4F4ECE01FE3CD0689BAFE56EFDD06121C23BED201243284A3
          6E797BB1178E3C0E3ADF77FB84F724CB88C492B521B2388DD11CF8788A247BD0
          3536018A3C4D344111FBD7AD97F9890F8B24E288C3C3B46F1D1F84D1D8FBDCA3
          F8828398EC7A1B6F64A8F7E1A175841AFE199B972E37929244E6B92C96C39177
          88A37879A7D1EC1397F1E66E8F493442711ACE62D528F2FD46403B251ACFF113
          A5D611A5E0F04AF17D31C3A5EF5FCD8D566376F670D81F05CC24F20F0372C966
          458990A04806D224FB5081C848721219F2A2286531E2B08347EEE1FC66B3D977
          B1E78A9FA87A6D5CC6018A92868893F99AA88F22A6670E3FE527ADB2133873EA
          23FFD0ED3B230E3BEBBD70E95DCC6B99CAA6AAEAF18D242331D2BCE449D3C6CE
          38C2B79A9B8722F79009EF0C65499C6D14416190247B50C34C555144A24108CD
          C48299396AAD11B69C63E1204E093F8D38FCBE2DC8DEDCD3979857AA891187EE
          B85B8E237A3FEA965DE92DE91C89A5DA4D01C5E20E4628EA86D0BABEAAF24A48
          48FC3F4197893201CB1CE6C19FB3B6EB1C198C1F32FB7E2FC4FD5B851C257147
          7623A47A3C148524465EAAD7881CC460C4219DDB3A247ADE7EBCE4492C997B32
          1481EC806180F7D04A01348E5BB8E92C2511A6D8FA29D139F57FB819DC1C26E1
          F0875BC79B43F7EBD37EDF596BC63DB7D808FC9248FA464386A8EC93197CF30A
          4864C3687910A5206AC56F979D133D6F3F5E8A246AA258C9680E1C062367711A
          28FE1E4948AC03C5C8E30F7ED8E9D9F3D6BB64503E0E2FDBAF0C23D23852299E
          64C7BB8EA428A54BEFB683D01CDAF54F37B55114901873381AC4C68CCEEDB8AE
          384AC92E25120F5034417148A22E8A2ACB454AB746DC60D1B38F7CB2737DF052
          26969D1586BB1B0C0DE6E50F9F3945D6F615D5DB8A2345FC7063B1431025B4D9
          3D2FFB7A0BEF78C62791B20D77208711AC7673B3E9CDB93D541EC72E2B6499C4
          E2D93E40B1649672FA88C48A510CCF392CC6D066F8D79D6BC3D783E120333F31
          BEF14C934F088C5E41637F8CCF2BDF568C826BAE1DE51122127897A9A412DCE3
          297F2ECEF83DDB2C96C3CD39479031FFD9BED70A190AEB50B1B36882A26A3C45
          957D252896761893080BA9D449915F15AE357DAB61ADB668A4829F76ED0BA387
          95E845D59CED2189C246C66F87EF7BC8423E220DE77BB6282FD1F1F88FE473B6
          E9FC661389308CAA587A85228F445D1465231CF264B9532CDA5F3A9E22585545
          D37AA59776C89058018A38F60DCFB67A76C35A71AC4869D6C37EE8F46E8DD235
          481435327E3B7CBFB3D0612CC0EDC6EB4D6166021B29499C4B079DF0F0FFF9FF
          36F9B3C25EE3973E83288E055617454D59547A22F91DB2244E8862FCF8F16967
          E989EDD8AB4920413FF1FC55F64EE6759B3189475BE2FCC25F5A1912798ED690
          44E6D85EA2890E2478CAEEA3223179454AF2929474303BFE3BFE8F5206237176
          51345745FE09A908C51C8913398B2C3C6F4718BAD6118B5A818F5BF4A1FDF426
          C99D744CEFD140128C32BB73112BAFB70B4BFD1E26CD105961EF322C8ECFECA3
          2251BA08E76CBFC6D95933847ECE55B140A2398AECF491D0B356DB8C61DC7D12
          B8BBCDE30FC809BB78E8E9863327CE0D6DF76EF0B3CFFE0CEEF49A3E736D44ED
          9D2B21F04A19EBF2D44814A3A88C6C9166B249E4000BC90BABF585D045124D51
          8CDF8CF892638724FC2CECB7ED0D9FCCBFCC2311B178225829E0C551481A45DB
          0B5BF80AC008DEB50B76EFC34368B7FD9605AB5EE6D7144994F4D0C6282AD9A9
          228496B058058A9992C7E925120D518C6785BDC27A4FC2E6FAEA867FD3C26B73
          AFDC27EF95BD385CCE2F8A7368FFC738ECDAA44B2E15CAE2090921F1CD154AA3
          7F55E31F652371498C477124998C96DFFFC7735B1A241AA168349AB3C728F23D
          484963C6250F7728936886624262F0D0F13AB7AD3B27A3337D362691A389C5FC
          A2689B9DB597824E237230C9C7F802C04D097E86D3793FAB1B97B451E491188F
          6C7B0D088A51ECBCCC1DC5C1AA335E6ACDBE42D15C15873B704804562D9F9092
          F8C8E9B51FDF2471E8A920717014A3E1A528CE711AE9B459EB6FF025CC94285E
          6B251F75C1CC5BFC81F2E4158DC42711D18DC510A9170B09C613B1F28C975A63
          822228D07826559147A2368A514A44223966E1DE937ED36B7F7E1B0F34D16152
          14E9396729E839ABEDA8B38DCF6F4AA2AC2DF1CFFE4F431CF8D18F431BCE79A4
          8BA280C441AAE7CAFECF9D0C9190F8758A2A42B10E5954560CD40F72B2170461
          E04B21533A97446048954B616770CB7ED18A107912BA167BE7E28044C141F19D
          98B3AEBFE4592B8E3D02C38A7AE774928DB060168F27FABDC564D3938B8EC29A
          65CB894884F4CD69CD0B4B4A225388956608AD1C9B52B033C9788AF028700F6D
          82A280446D6F91217AB6E5590DFB8885C2CFA8DFEABAC7EEEF24C389E5A025EA
          BC4F35969E0CEEC46412BCFBE412E69DD2EC4E31893B2B27131162CA0BBB5C71
          A1261A2E0312250019A128F786745154566CAF501CFD1192A88F2241C13D1C47
          1E4B2D6A3F5876AC47D656FF36C1F9371647149E7E612738D471ACD526CDCCC9
          274104B01FDE50B684753EF2FBEDAD58DE56D8DBD964188A621299F46B17A2D4
          21892A17EE004549F14C42A26E0F9DF860889E69B991E397F4B8BDA7BD7065C3
          67B7B21FD23D73B8E32D7623D7307FAF85F49E04EED6D2E7B744E564D6C3CB73
          C9AD9B41C492D90184223F764EDF4642C413B4857B8C4854BA70A05833B3715A
          28AAE45C91BD803FB0AF9AFE9190688262BC04E75B3DC72551373D701A1FDF1C
          7F0DFC8C6D454976E6FD60C9821F7517D8E3EB4452D07095502F8A58C2E431FF
          A0713EBF0304452E891EDE26F187D1F81F898CFD002F7E1337A187C2262F76FE
          BA2A147D56518484D0EA1046917DFCE77725246AF6D0F8EEC944A910A3B1F025
          3E23B582E0D3F67BC3A74C31BD888FB77363C851EF1DE2F813E3971BC5ACF92D
          21F487E388E542A3B0030045C1C8B6D361C86EE2C197C4A99FDC081A2960AFC1
          B6E2CF4AB67DCC7D2FCE8044D5A8486528CE4208CDA7CEA8878EFECA49D44091
          D1B336F2D38E389E9573EA051CCFCA5969D187BBF19CEDE4A06456D858744867
          230CAC179A0CE1FB9DEBE57CB92D4948DC59391D8FFE3156FABCB31A453E891D
          CB8AFE6D919444D6B7BD6E0B213B6CA5AE6C0FDBAC134FCF15BC2B6C48627528
          3E53A33915A0A820118C220E3F083BF3DDDDBB83B478625578268AA61DCBF7AF
          119621313DD556073FA5FDB92DBB458FD398C46BEA8206ABE79703BFB915FF1A
          452C991D9428F2EF3B332BBA42587B40628FD14687E168C7253C2271178BDF5A
          F77506A8C3018A92EC7F2726F1FF028E7F4836E2E0AA75F433BC71272352D189
          A3A71A4B68E3DA7064664822639FD1B0B9E178372C76E69098447E4BE8E59655
          8E5846E9AAC6486640644864341E80A22512053320BE5EECB4847653BA578564
          058A9ACEA2F21AA90245235F35251138FE21D91893F885CE468EC474092C347A
          70654822F9B5EDB5A33839BE45764E4622B725F812B5D2182817B18CF797B746
          8344147248E4DE77FE7AC9FA7A28EE71DC52358AE26B4C98FDEF040989DA2816
          B78E482C85A599A9016C48227ED80B9CDEED581C1524725BE2FF6C33FDF4F2E2
          771BDC03A4AD1190187F8F05A48902124BD6570C5B149B3703284E1A4283AE31
          51F64312D5ED956F1D9328C3008D7A67FF49E807CDF6DB0E3A3B2F259163C973
          2F3C6974EF24C431D1EBE1257DDA6424CE6F15BF6C3422B168FD670BC5F1255C
          C5688E3E8A191227427140E2FA3DDEFC85D1161C8E9FA822BD27613F58DD6E87
          0A128BCCD3F3CBFDCE4A3262247AAD88AC31E86B5C1217764124D2396C15F21B
          93F86CA3B8C7AAF8DB191295CEB164634CE22BDD4D7222DE9815AAB3E8D6F861
          3E4C3FD83ADE1ABDA615C713BC1DFBA86814875B3A66E79683DEE2E3D5E8F793
          4BB6787F517635920842B19834198A2AE6F95957E12C2AA9D343F177FC0C8913
          A09890D8F9D423998F88A7AF75C08DF6C9F13D9635DB692CB7D9E00E0B237157
          1D8F6CDFEFBC6F414539B83C8FC26456D87AE382FED91390D84140128B8F1964
          4984C72D70142B19CD81470E46718B268ABCEC739A286BB0A26A0989CC7BCAD9
          C9F7AE8D3FFFC4D61CB6D06DAC16DE67837B9F3BF6867F130BCACF6D0EAE3413
          6A31F3EC73FA42C221B1D70092889882440D14356571C2D19C994731AF89C818
          C58444FE9B411EEEDCB0325FC140C9BCC49EB5DACECE91269D0D1AC5308DDE4D
          75F9F4CA10A5D58DCBFA7DDA24242A35B14614277416F704458DD19CA2269AA2
          9890887A3C4DF4FC6BB94FE2C5F702D7DCF87525B9D9890C59BD27D6F6556105
          32028C93A1213C889D354F9E19890D06D3C403140D55B1A48986280EFCC4F426
          5C7E596127399D2E3BDD608B9EB56ADB192CAC8FD96548F9FD9FED90B95D3AFF
          F90D498D457D9A9444C61AF1787B86C47E724B25B9EF8CC49AF80D095555A0A8
          EAA1330409AD064711969D387B9310BAAC8966A339E928CE263999EBA1D3197D
          9C17E1240D2D3EC5923CC722217144FDD9C35BF1634DD4ED766E52854DCB2932
          122DD24BBEE646BA231207BB6C34E30D121225585582A2180E45B251082D29AD
          A6109AA3894621F47064FB2E2BEF2F6A101EBEC1A4612FB5929D6212B1F0037A
          C39CE865C7A1212536EED917683685BB7B31494262248A3B6EDA9EC64EE43930
          CB4B2B865177219E8A2325511345DD10DA1845892CAA2A56EF684E6E9DA78926
          2866EEB100734A4F78EC33266F75B2C8118B91FF0F5FC44C710C3ABBE2F70317
          21B78FBB97A55FB5E2A2282071377D1F131B8C5006832943C35D06DF086282F1
          C46F086D6E82A2D287439AC95AE329BA282A2F2750E95C4D3440514462797F9C
          4D61C9F4311C9E49C269823AE40A62726B63F621EB77CF7E74F2EEFAA1BEF33D
          575C12E2A3C81F4F1C4A1DCEE786F35909EF3B7F43714A0E505495CED7447D14
          891FDF63E19008CB293AB9F13BB99737C855F931F1C07944E2AE7591911B2DCF
          F94183494BE2A0C82331F34E59E912F1CA9FB3FD0DC9AB70E171CB8CA108CB4F
          D16E68E9024D9435989B8083F7F99A58D89F9DE63C27B28A9E207A0BB3357CD9
          B114A54749FD1F07CCDD8C7A4E977AEFABCE5E19030E89912806A483D44BD439
          078C4FA2D2EFD38C5BB4A23040F2DEA2C8BFDAB2EB224D449A28E2F06ED861F6
          EE074C7640041B69701F59A2E1BCF5F856D64794B07865AE4FE26E9AED5AEF33
          A59014CF0E9744DCA58D0E9194992E2D1FF3BFAAFB8DF1D78F840A57098A75C8
          622528F2DAAD0C6632AB624DD455C5E0DE26F26F11E901C90C08D640E8BFFB62
          23F71FEAE3F5D05BFCFCB63A828C7AF2FE8D7EFCCAF7F90D72D12E980A80228F
          C4F8BD38AEBB43A49FBC6074DEF3964A635263125558558762C5B2A8AC18C85B
          E4642F5009DE91124DD455454CC42F9C19FAFFF442F24455FE8DC1C3BDFA9FB5
          3FBFAD3A11F1735BE8F093A847478F6FE0B2DDD528F2498C1F23DD5E649EA8C9
          C84578F3D0F001ABEC9221F100C5E22F388A5212B5E216464FF377BD4546EFD1
          4A4814BFF1BDF739BB282F250A5742B4EDF4561FDFA21A672F674D3E89F18472
          AF914CF1112C8ED57709E7439259128D509484D0E628AAD881A0982DC8144541
          6BCA47CA4984A388E9A9179E20B4C8D9737BE9141E3DDB179168093325DDCDF5
          9BB2522277F4824BAD5EABB1732D14EDA842F16B22E98EEF09C948447CD72347
          A252E120710828845676597A282A2B56318AA54B2121F1FFD61CB3E124E1E032
          76D1F27A69AFE575DFBB1E8702F1EE3189C75B9C3C079367AD8FF1C5FC3DEA22
          F0E1C5A665EFBA5E90CCE1DF4E3EAE56DC55E1E98B4954062CE2F7E27CA330F0
          6882226CD883BF3F38D938845676F8C2EC6128FE97098960E08429F1288E6856
          D86E3A2B2C41E10CB10929ED4788753CD6B878EA7661B6447E0DB32B733E232B
          4F93F748B066F73C6F57398A124D542DA9B01736164954291CACC7DD4F2882E4
          7E40E2C428E2F03C6E0EE6691776F2164E90514BE2374544DA175A910E66FE3B
          B4D93A1625E387E5D7D01656CFB45B3D3B22319EF55D201188A28CC46C8B3849
          38EABEF96F68CA92788062290180E290443314B3259C6C1DE2EFB3EDDDCEEECD
          EDE1D8F9F499BF4FAC27B74B69F9557AEEF053B7E97593E758AED8825D854665
          0A4D1CE835E1A5F8B4BB88FAC52F1B95493443B19834198A4A5780975C4908AD
          A24ED0598F48D40B947905A4BE2066840DBFF094BCCE0363ACCC09B3D3AB0B4D
          C627B17410FDE1CE7CFA7A3B26DE556CB3D724118BBF1B055D91486FA2396714
          27C737C76944E17CD05D645BFC37BEE749340BA135517CA64673D4286648546A
          BD2229D73F65470A95A16042E2A2CBB8BD33E7A8B376702DBCCAD80A7B87802E
          C8DCC6D744A338DEAEDB238792CB096DBBF6CE52724D455DB2BFBB18C6147A41
          7C69B54577FBCAF590585F22DA5AAD99CA684EA662B5A1982371421493495E11
          84774F23902796398EAD39C7A2981A3FD8B9CEBDE596DBB67624B01FBBB48169
          D7BACAB4517C4D3CB2BDB03BFAE4AFD5ECBB41747130AF115148E6230AE3B410
          48A23A1AAE0CC56A9DC5A9A0C84BCF9338198A98F5CFDB0E8AA7F53FBE4D7450
          C4EC12FE4F220F0DFFBA770D2B9A8AD9D9E57E97D0B908DCD0BB0A334236994F
          22F5F2379E31C2FE42E0463AD99FDF1D3C3823F9465589C40314CB2952140B24
          4E8462F8C1C662C74EDE35E237BA773572C2F45EE7B88D18F9185F129494E1FD
          1EEB771BCDC0B2A9E73CBDA58D228FC4A86BC6B853A08990DE9CBDE564C79C34
          489C00C5590CA13315AB04C5D20E45122718CE09DF0F9BCB73C9CF7FF2C5CFBB
          E11DD0C3CBC982D9F9D0B508894EFE09D5519126AEF477B1E576F1BCEFFCC0D5
          8D5BF82432B661973AD8396AE541D4229173DE983829BFD32CA238AE98F9688E
          A46125124D51C4F47278AC45E3D73AC48F22B147BBE107088C223A456C67EE29
          722E589232068BF7FE5CFCD834A36DAF9B0CE368A1C827B11F34BAA53D2DAF45
          C32C62510C2DF8BEF3B7B86D55C92228269E0C45203B20188D7B6848085326D1
          0C4584DE5B0D5F22DE930890E48E097D185CD1F015E3AF4832165A1852FAD596
          47C2EE0A5A5FB4DEE5E727397B3C12E3B71BBB347B443ADDB08D863D76128A31
          DBDD6910CC27F100C5C950E490688422A6B7775F6C3FF4FAAEBFB8B914062FE1
          4F76C27BA1563EE9941D75E9F87483B195C737D61A28107CBE45D6F57048EC35
          D2B7D64581CB1CDEA688A0792F4CAA330CA52308A384966D6D2E7167CA7E0B1D
          A038198A3C124D50C4C125FB55FF97D6FB774E3144DEB30EBDF829DEB81732ED
          8C804994A2F3E81A113FD9278E0DB92432963CEF8C68C38BEFA174E7B7173A39
          0ADD08C216F7732D23128D5084C1C5CA47977657D95AC5CE1EA3C825D180131C
          5C499E63F92079017618AF6CAE479A681E00C992CE384BC9AC9F46F786F02811
          8A5C12B14D6337317E07440A1BDD6083EE9ACE6D359B318448362BEC5BC28A57
          8C627D71CB9EA038FEFD5B7C12B5094A49FC254D9E63C1F4A23320D14CFC14C7
          5C9CF7E36F8CC7EF0ABB203E4A70F2F82462DC63C9970596D32D1E0EDC6EBC17
          65733B730E2223EFB1B4644894B12856B82A502C85DCE06441640BA8986608AD
          405144A22E4009890FB64624DAFFF28B0312AB461131FF4A8BD0784A2B0B1A97
          4046C8B59C4722B31212C7CF90C65F024AC2F856DF6E78AEEC7B7E39120F5034
          455148A2264012122B57C5B32B7E6FF171F2F3AA2D3D8AE75E4949C4A44862B8
          6031E9735605120F5094E5C1C41BC524EA013424F15EEC5C1548AC1645CCCEAC
          F83B2B2734DD94B10DC02426CFDFD00582B448D444B1BA107A7A28662A06390B
          FCEC8B5A2921510BA021891FC693A98B24CA3B5BCD14CCD656FC06D98E7F87FE
          4DC531E5BE419B444D4D345438C8411262C61B4D50348A5B80680BB32F6C9491
          A8C3E23076BE137FA10FD3ABD6BFF8E2D6D68D84C4D1F481ECEEF80E3A199F41
          1ABFD30E0F3E3E092C3EBC907E5537FEBADE05D5412523D44FA299C269F26B8C
          A292C52A5004F9ECF9C6C849840B564CE22B9DC7FDF9746DA7752C78E4CD27A7
          7083DCC8BFFF2B02F3E40B9D3E5BC0E9AD8B4DB2BCEDDDB07953B5F8655F6EA7
          8F25D356AF4CA20A451589C36DCE90C4FCE37E2EFF79E76F89CA2C6E3D4051D0
          9884C4FF47B7872C27252432B23B586DD894D9BBF1874711F9AC7763F82DD3C1
          81A79BBEE5108297717C3B83AD5316B4B6709F3365825FFC6992042A56B8F898
          F75A6E398AF2D8B9377C73A76F0F492CCED02916C721F10045A48D624AA2B6B3
          564A4A7A67FEBEBFEEDC4CDFF83E480E2FCEFBF6714A936F64A40BC19DF5BEBF
          74024BCBC86FA6E9C45C2D1BC4BFA5E3896C6E3403C36B24AF6C6AF7DDDCB35F
          9B730DD1DD3E75C5A785A299B3C877480115AB04C52FA5241A8EA78C7FE2F01C
          76F960F4164F9271ADF18939E61EA7A5B692F0537BF73267CE04CF7F3CDBEA27
          79D9BD5BDA1EB384C4E4C69E37FC5F90DE6CB1E337347AEEF0BF2DFE5775BF85
          35CF5EB96286C7F00F509E3585DDF44268188A721647244E8A220B2E3AFC9D7C
          FFEE787F1CBECF5E6A72073AAC871D76158222BED4EE272FD7619E7D51190B16
          D7296F2E4E1FE36452183738194116A9B8687EE2B7B0AE90942D889467BC9C31
          A81078B2298ADA3174F9D798C4895531F310DFF77F1CABDC600F9615407C6661
          A121E854F143629DA6D24292E5B4D58E03EE3EB25957F4B53F09167FC8D7C42E
          022C3212670D4595C735632866489C144558CA5A3B795504B382F81D88687D39
          798D7AFA4D52EB97AD13CAAC92916D1BED46FDF9A17EFCF400ACF8F13A97C474
          0684729192386B283E5BAA9825B162143949989D4C9E6B46CC5B0F82798A3611
          5AC478C7B18FC4828A7B9B4F6FAB728A49EC77A9C35880DB1189D0671446EB7C
          1219E495B20A1261674FE5F7410EDA0B149505811C25218A3912270BA173FD13
          4E82DBB887CE51442F5ABF11443D6BEF93F90D7F9014ADDACC7D31FE6638FD25
          7E9F5B54B67F8F49EC20DB71365DAB73D5D2A873BA8147E2607EA272C1C2A707
          38CF76234385935C5ADC68C5044525F412038A0B82C8A2A8DD79122741919DC0
          37870F2561F65ECB5F8C9CF84DA77B2F732809CEB58E47FF5A7FEB5DB587E4C6
          FF9E705AAFA44F995E573D651AF989B61D36DCF8B314BD85134CA7CEC9062E89
          1BD8418025B03D2C25D1A8879E31143559D44551D0EE0289C628627AD25AA2DE
          EE87C9E84A78E769CBC6CB689DFADECAC9B16C91FEF9B963D1FEFE265ECBD280
          D1EDADF4C9FBDDEB44651DC42E2E6D04EE5C87F8348C47713451E490183F76EF
          C75F0056FD1F21276C72C713B1A8CC671AC529AAE23F2890688A220E2FDA479E
          12722621F166485F0EA3BE9921EBBEB57D734CE2BB2BF46894FE08AFE73E6615
          FB8F8BCDE46D24A72CA62A9E9DC1F4363B737833B866E9D699714954BCC333BB
          94DFE7199118E2318935C62D9A288242E89951C5128966E10923DE87DE517F63
          3D9915169E9D7B25249D0DB4D20AECFB3BEF3786BB917757C38844F2702B2C7C
          A4E0E40A3B46E33734BDE728E3A6D3479E347A7718E324A96BCCF82422A498E7
          303A9C77DF39C4AF4BBE9A6014B7888FE2B6DB1CC5EA9CC5C942680E89462892
          B7AD85173FDD0E3E8C67E2445DADCB3E7136D121FF48238A42AE0E7D3FFCDE80
          C4EDA040A2FFC18844055651C4B21CC5CE7768AE3E601485241A2F0312B50740
          540AA787E2F44268C9FE903048943D8F441314C9BBCBF4E8C3DDEB56EC32DEE9
          BE821E58D6097CDA6EBE4AEF776E0E7DBF912696481C6B6283A92C777AD5F716
          1F27EF4F7CDFC927416CC02731FDEA802B1146D11E23122745B1785D29CE7831
          EBD94651E92C72493440D17A6765A175DF3D85E300796DFE38F91B7A2B8A9DDF
          5DA5C71E58271BC3F763A624E247F16306B99C4EAED2A3A99F683395E5C20B73
          38FD4840605D55D7B968023E895E3C2D48F8567734F024A39D1CAE9FF8BA6464
          06415104ABE27E44914FA23E8AD63BCEF1D6FDE0FDE827F13E088FF6369FDC8B
          775E9B7BF961A73F7C2F0979D79A4F62E78DF50FB23860767A25797FE2839D54
          3FA5960B2FB98348C5B32FE6930055E693E8D9BD98436BFCC6D87497B102761B
          61CC6233E0CCC5199278A08AE6280A48D4467140E295F84EC97B8DE3AD07DBC9
          E7AAF0E9D6173A0FFB7787240EC7133FC65770A617C6C1879D57E3F1C4FBDD1B
          58EE66C78A79AF33B71E7FE76079DBBBA9AA5829854F6297391D86ECE6E8EE79
          E12DC7F11CEEB86D6D9FF705C911897C4224D553F87DA040A4B6D11C494C28AE
          98E9688E8844DDE11CEB9DD84F6C9CB01966B7765F9CFB5537B9214C6E765FED
          3EE8DF1D4CDA26E165FC6A88A3EEB943BA1F8C6ED5D2B5C33BEE8B38251460B9
          D383892F04D1DBAA8A955278240EDF8BC3DA242591F577E7E3FEBF19B8694C3D
          B81F883177647B4CA2F6D953291C04AE2A46732431313F59716169C62D888949
          D49345EB07D6C24B9F6C853F0A4978C17905FFB2B516EF3426313906B353C9BB
          63A39825F0E73606F76A1749C73EDC8A25D1DB58BF23334C9A105EF7DCCE1D46
          4E1D7ED2BC8015152B2530FEC876C72219127B8CBA5177ED6EB5071F8C1C9218
          860A12271192624DC507897D0110EE7CE3EC2D8ABF8985246AA148BC7BDE51EF
          917515E377C8A1A3F497F846D2BFAD45BDF383FE07781886D033F32F2709A4F7
          744027C2CBAC9DCEC5F975E71A51158F113DD7F056CE50B276C8EB5EB514152B
          25F0494CBF349E2191D12FFFB75148C496C624EE62D10C882C897B8CE233AB8A
          3212757A681C9E6D1CB71E751637106D1D23DE26391BC345CF44118BF5F8C391
          25F07976BC51CA6C208E9F5A5B37A9B88CC1D63567A1EF2DB2CDC50DAB6197E6
          EE282F1F30892C995AA94FE2ECAAA2F23ADD4B14E524EAA0E8DD0D8F21EF4988
          C9CB817D7FF76A23BE511BDC66C71E90B5D1F70418F63FECAD36B939E2DE27EC
          B225398DE95EA75ED86CAE3E0923626D1276AF09DE6F2DAEB388C4E4F9290889
          CB92D8B95C07F0D993F87D534051229BE68DD10AA11312FF5FED419B7202A667
          F0F126B5A26082A24F3A0B6BF136766275D1BDDF1D3C51951C854FD8EE8B0E67
          00193FEA5AE71A4A0DC1278F6C452426F3C0C33EB956DE43D19889495C2964CA
          21715214EB08A1657070EBC0CD0EACF1DA28A624EA8F1F7212C28B73FE6A9B31
          DC59EF92CBC9ED6376C26E911EC97D4F809D3812895A2BFF94000E3F0B1A9D4B
          36E0BCC5531F1AFDF871A7E5DDEE35DECB90E58D1190B8B00B23711E178BE491
          B8BF5094B4465531F868CE80C42A50C4E1296BB14330F343727D10788477F153
          B7F3417E477A6763B167E1E47167943CF0CC68D0B23EFF20521CEEE7F28ACBA5
          C0EEA6770B19A4A5F9A4C948A4730212D17E46D15C15E1280E49AC4415310DD6
          0E6F06F4DEF841B7F8F5D9C5CF3745A9271A4B4F967670FA1CE73CDD72E31EFC
          D40B1DDFBF03289D0DEE7D802B964D62FC99B2701271E1761F9FC43D4651194E
          48EC5699B30846315E1F916884E2240751BA8693273819BA137FFCE9ACDB771A
          4EE77DD883C3E615A3021293B71B4F4022A74CA14619299C26BF15A328115CA3
          B8A564923189D59CF1FCD72299F0A8CCA370D1A90E4FB5DD9EB3EAF41FE1ABB2
          133A41C5C635FCFD0948444C42A2068A2A21E11E5D198A462174DD28FEFD3189
          159CF1182A7A121F469B8BE809BD6311812397E9BC31F5EFE1A0D3B0569A1459
          7FC323911741E3C19D610314BF624462832935B122142B1BCDA91A454D8DD744
          314BE2A42862E4AFB5FA87C876EAC41DA2DB8DEE4D4758CDE8BCB2F0B4B31463
          B8D44AF6129058DE748AAC3EB966432B965B549AD847F15B474624AEF4E2B791
          206FF875022989CF0D8A35A8628E4433C76B94424FBE403D6BC549E7FF63DF7F
          1ABAE4F16DC18329D1F93B1363E8AEB683619F2E22B150FCA9065B409BCB9FBF
          B0E9DFD6BF7C649A6861928087369A0312E70673713D1A7FC44AA18995A358C4
          AA121441CEE2D455B140E24421F4DAA160A51DAF8C025B1C7CE26C5DE7A1C8E8
          69872DF6EC7860918E9ED064BF149198DB7A256812D66761B84C4E32DD3ACB34
          3192BCBE9DBE5E7B1747D566EDFEE07E5018347608526AE2DEA06814422BB545
          D3591487DCA0EC4A241AA388D94D161E0FACDE539A9EE7E88C2DB5A8F5D0DA4A
          DEE785FD33AB9FA7CFA0621A9C69B9B16B68DBD9CFE2599DC71D7A4775FD6076
          6AC5F71121CC3FE47593814BBD3A7F453C8A13AB62AA8928F94615A273C35DD2
          75D178227B13748AF484A4B4932A9AE0769EA042E0C9262882C2A01289C6CEA2
          7F76FE65F4D077375776E36082CCADB3A59E73143FD80EE3D9DBF4EEA6D3D8B9
          4158B8D6F2963AB6B5D20A3214E2F0B33068DA8F6F11857992F76CF73B78B1C3
          E669DF797A47B7CE3C4D1CDEED1BACE1EC1068BC365A17DDED636FC24ED164A3
          39701461CEE22CA038DA5A26D14C1531BDB5FB62FB81BDDBBD47C8F7A32D3F41
          94BE3717B48E918FD9358C824BEC58FBBEBDD56F84B663655CC3C1F1FDC7CE16
          EE7F100F892BCC939018F59DD6FC6ED0E85C27F28A7192BE229E29AB5CE2B7CE
          F2E6E244245687E2F3A58AC3AD1C128D5024BD7BDEF1EE43967D0C39EA86D7C8
          D1D683DD9B167AD7697D21409F906E3B7CD16263CD89DF061FC7D10F766E38C3
          211F55F9C1857618F5CE8D6D37F0AF6BD799A789F10B1409E8C538ADE8580189
          535145B8B328ABCE78E3ECA0C823D104C5B7B1B570F4D1CE5537BF43B876E878
          FC6C1F0AEFD0E065DAFFD4B38EB686BB308248F7095A8D1FA5BADFBD8999AA90
          4112BE38E79365FC94D1DD95530C764C66F90A8F441605CB2146AA857898F72D
          D3944423148D144EE24A5786A2D1688E0A45494DB8241AB0F83659A1C7EE0757
          0B9BC9C9D6171E74FAF15B9ACEB357097DD4B15F1D9E49D2590FFBC12A0D8ED3
          0289AAE283CB6C61071DA2F6E39BF97B3A903A733531F9E8BD4B655F978EFD02
          E22D61DE1BDF0724D687222C842E2529AEED990AA105246AA3F8B6B5B2D0FE95
          7FA39048CEE1DFE83CEC7F109DC6B3ECEF84BD271189F1A08ED57D1A06ED0DB7
          FDF9DD33732FA724C28B2791D6E2D527F42E86BD92249FC4D3C4B87FDE75FBF3
          BBE2EF513134B7D3F0E6DC524286C4E9A128398A6F92991FCD1191A88BE2DB96
          733C22F166C1EDB7CEE2DFE8C6CFB1D0307E80C57BB8B01593881FF69BF646FF
          030B337A7ABEAC898AE24F915514F5EAE809BD8D11F4A0E1C2D7C45815BD464F
          F68EE3166BF65DCEE70EB224CE2E8A33AF8A421235511C68229F44EF1E09CFD8
          2FB6D0838ECD6212C9AF77ADFEDD6496345BE392282B9E5EEE0FBE7DBB19DE86
          1E344EE26B224A06007C71004D9043B86F71CA91281B3FD14451E9F755A68AD3
          885B3215E3278B49D44371E0275E2B24E19BDD573B0FFAF78877BE7D8CF51FF8
          36894964ECD3C0DDC2118CC95B2278244ACA0F2F38C92D388CFAF3A728EC9871
          924813877B815E19965D0A24CA86F234436895C2817ADC99425122C27F4F4CA2
          168A71ECFCE227BB379CFC496651DFFB909C74F1DBABE151FC60F7E69DED2462
          6156E03F8DE29566E7F6591189C2F2D95AAB1FFDB31CF471E706861D934912F8
          89E93FDA1C96499C0A8AAAC8761A21B42E8A725994918894D7CA7889C7138FFA
          9BF8B39F8C3F8C8609BDB1F5B2FB60F79685DF59A12FE107D6D317B65F1D069F
          CCEE3CA5FDB9AE7B4C40A202AB7BEB0B7DFB84AD750C126A62F22230C90B9AC4
          4B8944188AF091C59945517334478EA28244308A383CD3386EDFB7B7A39E78B8
          4778B2D50E8F91BF655731EE5C9C3BC6FC4F59FBE99C75643C2502879FA17815
          DFEFC4EFD16130A5A0A793CF501ED96A944954A3C8D544CA423FEAF24B6F6802
          886499C4E706C52A555145225C15835BE171F4A0E73769FA3DD34DEBD013D73D
          861EE2A71FC60FE693632D747F3744F1CCB1D516CB0F23E387F6AE476F13C8F3
          54885E485172DCD0BB5E4E56A0C8D7442F74766DE4EE2C8CC60B0BAF68122F1C
          1205EC1457E131B449DCC2E56482105A1C136BB6865F6F2589EA0AA60BA66BF8
          788B91CE53369A8BB3DCA6A8F78024838CE1E5B045EDF53B517CFA431C7AF672
          3BCCE84DD4533FF15B5BD8BF03F0FBC20BAE95EC96BDC702AB729C24B9EF3C9A
          B31DA1B9BB18461AB9C919402C2C3C1281281AC9221C45388B3380A29A44288A
          889E9F0B5E0E59FCE97014F774F1F9B6EE77C99564E62CEE5F60CB6C2D797E25
          5873D882671D6E8E035F46483CB3B6C3EEA84B67E7D34F5A61B77B832F595214
          7924A66F68C274F4AE30DC655113BC66BFB7ACEA9FB9241AF6D0A09199DA5054
          768055A1C8231F402234868E046DDD76C98A9DC4CF18FBC153EA05E4FAE05524
          98F9C4C2C3DFE1A966B0D075C891DC5071EF11BD0108A1298BDF30718B5877D0
          49FE9332B22AFFFFED9DC973DDC87DC7BB01BC858FABA4F12679BC55E56F4862
          C7766267BBE5E4C49E7F20A98A48898B2871348AC7335A488A1AD9D25C5C3E26
          E5837DCF3D5539A5F21FB82A635B23CDD8D248E2F63600DD41036FC1D22BD00D
          BEAD45918FDD68A081FEF0DBFDFBA1172A89AF7162ADB080C4B66581B7FEDD87
          794994F41FCAD71ECD3E280D458E6C6A42518644691481BBFF7AE9C40E551163
          E4CF1FAF0C163606B14DAC4250A1BF59C5CB6DDB5A69F8B1D903B7B357CB44F8
          3B6F1C0E7E717769A8B08B0C7F24B1421369AE8948FA45489CA1A882A21489F2
          9DC540AFDC1B2126CB9FE1DD0A6464EC2963209307D06B07CA5841E114023A89
          99989BFED0625E6C9DDE173C9E54E08C94D54CA23914D350EA40316BA7D3CE27
          7AD6323DDF61C162C99224CACA623F22B69F3D374F7094BB5377EDAAB3D2083A
          7F0E9DC47487F466C30A2F72FE55A0BC2D6F9F7B894CFCB5A7A591C8F1B86943
          51E8EFD38CA2A22C8A0A364897255109C5FE8C2A893C908CA7756F44734D3F0F
          7E07EF00C4BF44388FA583AAF3A7B5AE55B54E5BF7A0E822C950A226024EEDE7
          1712FA89F3B4EAD4E335A3282B8BD2248A0B184E1A88C22300A2190464160848
          0DDD0A2A1B83FEEEE341DF7287CCA6F36D6BFE33C7EE9CDF119920649F826ECB
          7DB8BBB3BDD46EDDB501FB2532B5CC8C7E62725D1C7D24CA797F1585849A5B91
          5F29335D743AA9FB9443519E4451010365CB2684B57A3F3E1B6EEB0D70DA78B1
          EB84AD37445BF39D9566602B780BAFEA8DCF9CE5E70F80E08F2ED0C40B5DE7E4
          36863FF16ACEB60DB1F0C925036396A92912F5A1A85715470D450512B90584FE
          96B308C375C0488DF6FE87DF8F5676869D467F67CEC2DD86F3E2203CDF35AB5E
          F9AF1F92A98056F345E5B83F359AAF8AEEAD795475C0ABE52E8EC6D72AA148EB
          276656235126F1B25419C645158516AA01145548E4D538746FD95F707EFD03F2
          EF57FF18FE073FF815FCC1AFC13FBC68EFF6D7948598ECD50260EB0F0D22A078
          EB1CFA821D4DBCC7167CD6C13FE9AF83CC6591CC6321160B728EEF0A1E1C2549
          6685267512E5CA208F6219DE1C0EEF794CE8FC1A4FFE2B91C82920ECFE5BE54D
          FA30D367A77B0312D18EF30D3F50C0DF616223FB3B8DAFF8B1233FB58FF610EF
          4ABDC86B55B47C02C0C2D1CA96C53B9C9A44EB27EA20F14C504C63A528A50550
          54944541C1B03289CC0242FF1EEAF4A74A9DAFD9CFFCC191B5D67B831D24BDFD
          D625B203D06FF07E60B5EC1E27F721B09F3487AFEF38770AF135CB01CB9FDDB5
          A5E703C60257130749B84F622375B6CC16927D12C56D1AF598B345B1B4165A58
          B0BF572491EDA6F3F64FA24F567BF1A2FFC41D389F179E7FD0FF68B96F37C8BE
          7D9DA3570F006C7FD0B91415C58AD6C6213B031D0CAEC0BB5318BDC6113E524A
          12AF9F0890BFD28DA2AA4790908897BAC943E93B4846248E238A52C78BCA2073
          37A20B2993C869A0A31F6B0F6F562F750E5FFA8FFADBAC0CFD2C56E76DB28324
          6CBF7EF501B6C8E85992EE345F820BE16808FBFFF01DC0973935970D2D89BB42
          935D3F8C4628B6969AA1317D34973CD4F1EBB4F9CE9715CAC06671C454917D3B
          B9EC1676E79F7C532751F4B42DF7162111FEF1A7D94CD6D5F328DA55D77F88ED
          DBC717C9902BFB89D39E3F9CFB2259EBF8497B5738ED59F0784449ACF7CEBDB1
          9183A4686846EA4868BBD49D81F06528A8BB524C688E96E532A14B4331F89E83
          44C1D386DE8F9D2C895126B83ED869FC21B6B66B6F904AED1C1DDDF37F0CBFE1
          41009F9E26976862DE2A63C577194ADF628FC5110688108B4420D9D3A716531B
          8AEC3264D811FCC58BFEB244D00BEE3373A13C24F29F3683C4482FAFF649BC5D
          03F896FD258B0CD73E7DBF8E362F44FB3BDB3BC9D5161997C26402C1BE25D99E
          2512A8EF9D61C7AFB439B7D50FACDDD222124DA028655248A198491A2D14FF2E
          0F89DCA76DB9741249A6018941EB0CBCFBDD2F9361D1BF776F43DC39C0D19EF7
          C39DD5989782FE8D375E2E01705C6DEE655C2C6214A92B34617C6489DC354048
          E20C4585FB4CC5E52391573EC82231C863B5F7C37E22B158E0556731800F74FF
          30F736C6EE3EBE8800FED4BE26B161DAEECB067981885DD7BB2F75ABF1045A3F
          91F80F6D782A6E9F4524968CA2AADDA288A294092DEACCCB541089CA4B22C784
          F6DEA9D249246E9A9BF381ED0CD06FF13EBC8D17C36EE233B28053974962F64A
          FECD39D86D00D8AAB80B94792C22EB9A31F3BE655B27421485248A2A8FE31938
          0B14A56451AF3787258BB949CC9EEF4AEFE7A31B0189AF5F0D5E9E3C1AD6BBE5
          EEB72F0675667D6C9F2CFB3ED9E919FFC1FEEC21C66D56EB9CB912C4D7CEBB95
          661B80CF1D569B77281BF7F19F1CAD9F4802EA54DBED65615FF108F249549045
          0E7152768B48E1A4D82AD642EB4311FC6D6E12D3E773AFF77CD9B6BB70B1F5C9
          D2EB7E827777303D0EA21B0EB191C96A24C03E1FBEAEF8E4F84E1DE38D0BCB75
          62B19CECDA02950B48BCD06DDDDE0E2EB4E256B62AE292A552582B3441D4692D
          FB40106CAF4AF527A696CF9BA1A88A62011213E783FE5638BA8B04FBF315E763
          6FF012BADEBAD3F7CC40B4F1C6523D7C7EBDD72A007E5CBF56C178F3C2E21CCE
          7A716857C25B17DC4ABB155CC7AEB4EE501B541E8AD47E6294D601752058E3D8
          42F4F513E324CE50149E98727C1112E3670C7A87CE577BAB166304B1D51F1386
          E193E67E6C7FE7EB7389410FB0F5C9E20D0BE07B477F42FC8949CF36A3E4E866
          CDF21AE0B8627796B63955C448E0AED0942364493C3B14D3F9C708C582240ECE
          48487C631EFCF2AD5FBE354C0C3E075FBF6FED0D49841BE7D09762C5B03E0EDA
          E340E76EC1AF22F2B64F663F1678CDAA93A9F7A8BBF4FC3EEB09319F9CF54FE6
          4994AB3D6A4115ED161156EC4C657873A4ECB35E284AE2C037E26FDA2BC7D423
          7C6B2FA6736807368628C24FECA33D0C2CFF46FD2B88D8D44B37A058E5F076DD
          0B7E3DFFBA7B5F58B06C60B4CE385CA3A9C6762AB619E93412B5A028A78B2285
          93814B873787E32AA427A77E2F4CE2E084FEA6158DD38E363009373109BFF07E
          7C1525E8DE5C74EDCF3B6494226CBF685BEF05C63244EF34BA9675EEE5F1FB35
          D185C8292DB0BB85C99B62CCE9D6B19EDC26CD760EAC15F263CE625EBF7F440D
          8A2C96D8D567284AA3589CC46103BDD6EB18465F8F56E1A32076ED5166CAD3C6
          E750DB0AB7BFE87AE7AE47B672B826C4C942F33614D41EC6C806D7AAC4649E3F
          6DAC57D98F877522AA2676E0B115505DEFAC30D637C11DD42606CB22632C0EE3
          65CFB8A0C86947A9D7A0DF4D11143590183B218C9148566765F5C7BCED4A651E
          9C369E0F265B911CBE7723FC9D5B7BE87EB37188ED4A7889EAF13DD5F954006F
          D1DE3BB7C8DEA5C37571406F9DE3C168C4FE4EE3811043813F31797561EDD10E
          6227E5EAF7A9A158C06E2982A20E12251F77323E5A3B47F57481781E1CCDC336
          01D6050EEADCE31F4E4BA28D0AEB4D1618901880F73AD4486B0E0F761A6F8268
          10B72489B242423B48BE7B358CA44AE988A1C8F9C3D243A22A0CFD3572940DDF
          2069FF043956F5D8060BA7739DE65D1B285E9DAA89E9159ADA18559BA480A93D
          EF9924AEE5B73AA9C7E44191839554932BEA2CCA39A7302B817AEAE1AF9A4854
          4731671EE0BD53AB379D16B6175F22A75EDD0E274E2B9D49668526B2E7FD8F7E
          0902C4D22432DE3BAF157080508F993A147591581A8A9B76A3E954DBD871DAD0
          AA469AA876A6CDA77224463B8D67493C47B358D68AF8E2A8C74C1B8ADA482C0B
          45F796ED2DB7BAE79187022E3AF7D4CFC4993D5088C47C28B26B3F9709CDC14A
          C6EE3686A2F80F4B1F89F91A5BF54C9BD5E593C5D76EC3AB42CFF507EF58E44F
          B429B156189BC48523EAFECE6BCC42E4475192D2546C1E14E91792B28DA4EF56
          84A24612CB429140022DE25274BB07D6603F68E913C9ACD0C42491B5E7FD1AF5
          52B128CD28E652386D280AEF867325D6CDE824B1241421DAAE75EE3910760F4E
          3A08EEDA8A27A26BA21C89000B489CA1981745AD249684A27BCB42DE0364DD7B
          790E1DE1EABB8A28CAAC46C2D3C4F4BEBA4912D92DD30CC5586CF666F492980F
          38351421DE3AEF36FD0F7CFB3A599F01DAAFF765D62419A66C4AAC15C6D34401
          89A380A2A209AD8AA25467518062A6E7AB9B44F326341929DB6DFA0F7D7B7BC9
          033EAE9EDC95DAA37C906258138BDA2DE650E400C494D27C1E01A1005392FF46
          3789C65184B8F3C0EB2C3D07D0AADB1D6FE978E5BADCCED0FD847C9A58C55C4D
          BC221292F24C6891C2C9643A0314F593685E15F1FE49C5F730AC586DA759597E
          7E2079AA5E0A5713FB4904C490C4F3EDE890DE7B67C4247112503C4B553440A2
          7914B79C5AF8BAB96B9F7E8079F5464DD8E4AD1556AD856B8359A7F55013E761
          D78A8640B6EA08F1499C0414CF50154D9068DE84F60E9A01304E7BDFC2EAA7E2
          6822C0B65B0BB3C3EA49F8F6EF682E3A14762A64FF222E89800B533FB20C1445
          0AA7CF84D687A211124DA348063E624C90C0A25BA52471FC8960784218AD568F
          1DAF7FD1289DE14FBC32383DB70C0650CCA5708C32A4924486A0C023A066429B
          21D1AC37076FCFCD871F4E1B9B55AC8C22672C0E09DC2D8D98EF9DAF0C4EC52F
          C359A1286742679204EEB1FC9EC56CC14C91185D00A22BF4D48BCFC0CF78C5E3
          2679EF79E17C7B88AB277B4855150FFE973A5216CBAD15C61AB33DBCCF8942B1
          A02A8AFC46F14FC6480C2FB076E92356F2D79FFE8C954B507280EE1F56887259
          96DFDEC3C23FBA74026D4695EC5A6141E3EC613E8993856279AA688E44728155
          D29D8B4DF60B67B7445F309C6FC52B203BC1DF0EFB70F35EB5B96B89EF34197C
          DABA388128A26A5388226E74ADB974649A44191425E59F499C148A69AC322796
          FA4B91B99B5CB2983AB14112830BAC32E7B833499441315AC6E46A6DD175A2C5
          78440D40227693BE42530BD502739903230668A16365269966499412928228CA
          99D0228593FA4B290945932402703907896293066F5917821F87FE9C75BA6B09
          1F522AA02D2A891877AA9DCE02E8B02E5E0327B55AB7969D844A21515B0B6D0E
          4591655B3A8A2348A21045F46EFD34F861D956C77E4FE221A5E2189A48D60AAB
          FAC0ADB0FE013BE01033D680B8C2BCF20C453914CD92B88AF29028BA29FFE0C4
          21402077E98F1FF01B424A244313A383793D45563295C482B53785281A26B1CB
          9AD20C2CF838B76771B34ABCCBFEF2F3FB962813A519DE7C8AF5AFD07455C1D2
          8D45CAA0C8234E064651BF4F265309DE9CBF3649225E63920891F3A1F2F20DBD
          AC6469091CBEF44050982713C9D644993BA2E86244A28AD3251629F5D7581045
          91C229FA800A380430330580EF5B263511FC335313F1D76E6071D1B361B3BED8
          FFF80A03EB9E304F26F287BC55EB060994D5450263A68E5CFA6E695795FC7FB1
          D83C284A262523CB40319767B117675413C1DAC527ACC5BC30AE3E92EDB50F03
          C4B7EA03EB1682AEF313655564B7CE241206E50D8C136025D40F07267500216A
          2DFB7697BA42D355A08E627E559414CC64EC88A36858132F339795837EF511BF
          E8B4940489C073EDBB5098271DFBE07F589A18B2167440835EE8E1DC6071A6C0
          5C4620A4D06D2FE313FA7BE7ABD4EBCF5451EA6EC338B39AB88A5D9B5134E857
          1E736E8B9500BD6B31A9DAB7A054AE44DC064313917B5A0B50EB2DE879B878D2
          5BC02EC0F074D9F73A0B1D0F5AACD548AE32AEAEA57BC53FB13C8A1CAC74A028
          E99CC2F404B324728C6708E163FE6D711220F011B26CC8BC2D5EDC06CBB38DBA
          150F0E168F9A3F5AF16AA1C3BBDDB6088524018A48CC85622E16CB4051D584CE
          8D62106798C4B58BBF651ACF5FBB2EB82D5602F4B7EDA513B0889CE707501945
          96EDFCB2566DC2F8E9105EF2AA5DA753C5A7906018762385249E098AF2DE1C0E
          5632990CA2689A44C4B4532393857B5B2CB3E5FA42376C38511B1D081BE34C1C
          CD760E774B6B2647804368B5E79DA30A8A2D732B41E224A258862A7EDF2C8941
          F32CEE28CA943D1ED08D39D89DC7B063BB0BD725F3C4E236644785E179641FC1
          44F9654854E9D20DE3461B457A19646C23E9BBFD9E59DB39B09E3D8B512E0B0E
          49544011E28D0BEE290EC4F09DF94EF39E2D95291E4525B1EB555B990CD80735
          3FC1A714892AC40CA372D92D7294A6624B4051E810C8A69BD644CE20088C7F2E
          BA295A12C49B17BAF58DEB3FBB42764BBBEE48658AC521FA3ADBCD1A8A1F154D
          5AB1C1104418E4726A2755ABCEF1E230AE2E40B180092D675DA723299934A228
          258B9974E39AC8B39EADC4200849CF62A88955EB050076C56EED42A94CF1C81F
          D2E7B1448D339A3F417300B496DB7E68439348B209118110CD39F6E15C8DF58E
          857B759916FA6C51CCE5CD298062FA00E39AC816450861F4EA39B1212DA7E883
          DFF64E1CE40258811DE77DD94CC3484AEBDC5BCF9D10377F0242123B95FE106E
          6CD7E031AA576CE2ED86D9F78054126728AAAAA2714DE48862603D07DF1F0F8A
          C4297A220D6E38B5DE6E697F7CA8BA3510669088DAA113311CC656039DFA4BDC
          6BAED1C261BD1E42D8A9518785D149CC67B7C87811CCA1C8010873F3D08F5753
          45F39AC813C52E99D2521FD0288B2270776A8B00BC76F76D45B33B08FE168D44
          085BD11E17BD7779B80BAD16390AE1A56E0DF0B6206790A81B457D768B48E1D4
          BC39F99C53D9645D9AB81A7E7F4C4DE2882222652113E841649046C367A93A17
          7B0AEECE3D3B40B8EF76516CA0293B48B6B10DDB383E87B45DC547A1593ED775
          6A983B849645220F8BB3455184953E135A01454D9AB87AE9A3C0880D974BA804
          D59620125D416C5184648BDDA89AFBBA83EB8F7D5AC50FCEE1BF3B075ED59B07
          0E400A0E9041587FCA263140314922464BDC69568047622E6F8EE6167A6C50D4
          A2896B18BB4EE422092CDA00C8AF7F1CA771953920D0F2929046FB4EC25F5049
          1C941AED1F5580DF785D6BDDABF01E3723499AC4700DF84224E643713A555187
          26E235B2B7A233AC5E88021CBFFEF100C6CB2EA37DEE8B622AF217776F70CA0E
          E07AD064562D8C6AEDE603CE93A027A14D45126D9C9F4415F322165996DDA288
          6226A9D8CD244FA74313031289E3AD9A50B280C600C60FA35F2EB30687450B66
          26039BC461FB85B7AAD8AE596E6347A8239924394DACFB5A481C7114554D6845
          14A59C53BD641D9AB886DB18430B5B30F1620F8200C64A288C6B179FD0DB6722
          8A08A7E39824F68A0DB17B0B2F77ED739FC2F7F94F829224D2C46883E7CE9044
          AB13DFF39931CB745D829D4C442E21C1CCDC6781A296BB09BFE9D2C4A01A0314
          9D541587C2F8F471C0EAA5DF32963AC428DD3E4338F7C51BEC8B055FD76CE262
          C6DEBCFDE2209EC0BDDD41E069A2D55EE945B94E9FC4147B19874E44A28C8C65
          228AA1C8234E8737879D4B238A83F369D3C4E0A79D4591704574710DB35C3969
          A34544228163FFA88AFDB923A7753F3EFE411245AA26066A4848F471B5D28FF3
          2A6448046EB8C937DBB657A5BD775E976A513311C650D4A18AE5A2A84F1341F8
          26398B62C8E2874CAF62B67D0E48FC296F1143ECBF5BC7CEF3FBC4A598384C12
          C575268964E1CE6164D4ED4D4401503BA2EFAABB0E34A228EA5E69534561BF4F
          C6D8D184A24E4D0CA7205396D68400BEF9F431CB80CEB4CF2189CC9263DFB7D1
          F5FB61CBE9613B39284C86459A2612C5EE0F0AEBAF6A06224325B1D019648E0A
          5BE75F3E972C9E058AE9FC5826931614357971FA551B741669ABBC06AA5709CC
          0C391423125925DFB4978F7621997D6FDD79B5D4BA43BB69E6ED86619DF9B64F
          1CF824EA46514E6599C449B5D042859369A17598D0DFD3AA892C5524F16F3E65
          A018B4DE89AE628F446AC921D85EEAD677D0B50B2F1EAC3790EDEE516F9AFD38
          58FD4407E92071C4504C278D348A7FA5B39F48021B45AF025C685193125DC53E
          89B4920724C27AEDEDABCE92737DA3812BAD7DFA4DB31F0743137BA3C2444144
          E20CC5DC28EAD644368A417B5A8197A87E456CC7511C9048297A44E2CDF5AA53
          DDD96A60A7BD4F391BE776014313FBBB60888290C4F24CE85C28E6EBF7A919DE
          3951D44162421319CE1C1282CE180C6A8DD24293AEE200C5188999A2C7487C7B
          9341A2A8F6D6E93B8D57C8F88DC19E17ACE0B8221247CB9BA3E0CFD18662BE3F
          2CFD9A18A2486D8503ED83C46EA1A4417F88629CC474D143129BB76F3956EDB3
          077B470C12B930D0341120D7F1815460FB13C55757F0FFC562CF02C574C14A40
          F12F75F7134168405B2CE721FC70F5D2133FC36280E100C52489C9B213122F3D
          EFDA55883AB8E2A0269D442E0CEBB499F708B852F75AC9BE64C990980BC55CDE
          1C3943591A450E56E651D441625A13D95D4532C9F9C33522401916870D749AC4
          78D921D838E7853FC3C8CE12EB650CBBF67CFA5A6198B9C07632D4E8EB27AE27
          4FC6CEAF5715270845139A187515E9134C02B3E543B2709393593C71D0406748
          4C1CD9BD159D38743DD7FAA3C258774D09FBCF4CAC299B2451B72A4AB5D06781
          623A496442677A01C3604413A3AE22FD3D33C6D5C7206231DD05845DB25A2C85
          C4C4438DD6C183D842C13FEEA6158CF8750189E1F9791357528146628928CABD
          559131A1450A2793293F8A663491D73E075D4540E6BDE04C1B8D6D8FC82285C4
          545F311EAF50E551606B6270B24E0B2C47A68B7D08E62B50305C3B0C54125558
          C4FC5CE5A1285238457EE56CA37E30A4891C51245DC5F0C32AFEF2474918C9DB
          16882C9C25511D38F6935867ED82D1395DF05AD622C9165CFF18CD3927F3352C
          649141E228A02849692AB604142929863491F5023A3C3C6C9F4920F35F80E347
          93FBA234BB0B31F805CA56BF3614199A8871C73E5E3A0D77348DE84378FE68D1
          AF41118A2C1267282AA1684A1379A218B5CFBD102A23F0414400C6E1306FAA33
          925D002514599A18AE9F983E96B64F5F3A3049D4876201135ACEA4494732FB7D
          E650D4A489BD2A44C34B48896218D6889DF2E58F002003017D32C85B75473FA5
          14AA26B27690C40DEC8B50649398CF6E192D140B9AD09CE353295A34313C6BBB
          1E7E816845A3A06E61D59711C5DE291EADF68BC6DE32288F2C662B665D65575D
          327B40604773485429980C8AF9DC396C9F651E85534551D66ED14162C862E21A
          EDD0F7CCF229A645313CC3A3FE370010B367A60345BA26C6D74F4C0C490BD780
          E07615F9244E1E8A522DAE148A89243D24124D1B7C1A5C8939E11EDB1951143E
          9EFC49E92ED93A7DFD44BBBFE9459836F0DF20BF21305A04244E1E8AFA54319E
          A489C46C20ED2D6B6563B2551A2FAF5114699A185B3FD1A91F1325B716DBBD79
          2C08AF4890B8A143AECB40B1A08F5BA48AAA76CB30C91889E422FFC259AFEE31
          37A7E6A4C41FE83A77FDC46A672EB0E311A8B66BA761E9FD250FD7012744246A
          B1EDA5BC3952681BF3E67064B1188A2649E4AC57D7F76E33431E3B592E134D13
          FBB30788A9DC5B3316757AC67403CA91A8C9CD84F99904AEC5324C684E0B9D4E
          12DC4C82F7B32111585040A23914F13A67BEB30FCFF596D80E7E39B2C80BA006
          C272246A72334D2B8A66498C2F879398C28CF1CF45994DA148D5C4CCFA89415C
          13DBB61A8933140BA068B49FB8D6CDDB5164173D77D2A09325B5421321B1DE55
          255193C7939F67BC5094BA1BF2CDA826AE5E62EE95062D21898650E46A625112
          4B419163BF8AB2976042E74231F86E9644ECB1F78F1475148176147B8F4F4E13
          71A74FA2ACC552B460D488822872C44FCA841661C59739D135E391D82889E032
          8B44099385F37872279114654D84B0AB40E20CC59C287ED7AC2632371AC75FBB
          21730603288A34B1B7586207F448F4F14A37B6802263FDC48DC43572158C1521
          55D9ECD38D0B8A4649E46E95263659B80F28778DF36DE7F6FC20F234B49D315A
          EA26864054A873FB3612D7C85530664431BB451EC57CFD3EA94C123733FA24EA
          718D0CC3DE33F6AA7568E1703806ACB51CBE64993B4A0C0B737CEABE7D1B89A8
          9132A139E2278F220F2B66F194BC396340A266CF228BC4F01D0B06C3D512BD68
          5A55B880A2E7445F9ED3E9EF1D340814124701458E2C4A519A8ECD8322FD1EE8
          879B257135B90858FCB32F4FA25E1469240ED74FA44CF98F47BDF51F88BE1A49
          8AC4198ACA287EE78C3451CAA128783CFC1456124F138581B942539AC4114751
          92D264AC5914CD92B88A98ADB3AD42A24E14F79EB177901406791247CCC7AD80
          62AE7E5F7114C7431381A68A25814162C1F513B3246AF240699345CD28CA9BD0
          92289E9526CABD64113E1E41122D814A62F5F59254EB2CDD4FCC5B62ED284AF9
          0FA551E4605514C512341126174D0FD7500748AD7566DF2A3F8992B0471FB38D
          97A40A010FA56CE7FC259E5A140D6B62B7E714F1EDE8FF30BCF95495444D2852
          49849D82EB2752499C3214A5DEB7300BF31D6C74A7F1557AE9485D2A83A8A962
          F78CAC15B6C14AD5616B9581A2BC099D0B455AA6E4D186490C6756AD0D676962
          F8680D804740BCDA0CFB41144C2A9944CD28D27361E9D32958E779144E514AE3
          1FBF8B0C93A83914AF5733246EE62958AE167A1450642B5C7E148D6BA2EE50B8
          5E0D9198AB6063AB8A06501C374D2C5EAFA648D4E7F1A4274DBA2A8E9D2616EE
          2C1A235193A5CC4C904151EA0FD5188A59F7772A13FD42D1E7F1D3C4A2356E8E
          C4B1415181C55C0A27932983E2186A62C11A3748A26E1415FC7FB1B812501429
          5C1E7EC751138BD5B84912672882DC288EA52616AA71A3249688222DD338A338
          9E9A58A4C6CD92C8BBBE0E148BBE703166421746714C3511E467D138897A5CD9
          EC84114551CE84CE240D3E7F7B6C49CC8BA27912471BC533F6E630511C631273
          A2B86B9EC4198A39501C671273A2B8669EC471419173E6D2511C6B1273556B19
          9A0854B0CA93478022C7C19CCEC4264ECA8466F7FB387F0EE9D2851FC79BC45C
          D55A862602CD289AB35BE451E4408FD9F9A532918F634E2250AFF19234717C50
          648B9F3C8A74B495501C7F12956BBC244D9CA1A886E20490A858E3A569E20C45
          6167319E67124854B4544BD3C41137A1A55094345C28FD3E611952497F310924
          2AD578899A78D6286A31A1E5FD39C5509C0C12951AC2123551AD601249F2FEBF
          58EC59A028EFCDE9274D3C8999945235116846717C545119C5492151A162CBD5
          44DDAAC8C622178A72D6493114396588A1383924CAD69E194DDCD2A270B9920A
          CAA2D40B3E6914E9C5117873C26F1344A26CED19D1C42D4DFDBE3C99442866D4
          4A36BFAA092D40919F699248947BDA863451970992276964504C8B9F0A8A1345
          A2DCD336A489331407B1B950FCD6449128F5B48D91A8A9DF97271316E51A7D14
          278C4499A76D8E44EDC08D008ACAEFFE52C46573637A9E492351FCB88DF513A5
          AEAE9894CB84E6102203BD6614B39F3035D3E491287CDC2635517C75C5A4F250
          E438264B4171124914C06098C4198AF9BC39DF9C4412F9309826D1B4A1CC4E90
          42B1600B5D1045767F753249E4D69E71128DBF5561A6885034D1595434A19945
          98541239309440E228A0984B1635DB2DF43C74599C5812D94F7BB504120DFB6C
          D829238622BD55A7A238B924329F762924CE545115C5092691F5B4CB21F1EC9C
          DCA2777F6785A2C06E996412194FBB241247F735B4B4095D2A8A134D22FDF994
          4562899D4545144B33A1052826324D3689D407541E89A65DD99C24CCCF238DA2
          7CD39FCB9B138B989158388424E26BB29717268D962A164451A48AC388492791
          F280CC90B8CDA971C98215C993CF6E294315335DC254FEFEAF934F62E6011922
          912B0A52052B94C79C09ADA0B772FA4B47710A484C3F1F6324EA43514FA69141
          312D8BE9FCE1F7692031F57CCC9178D6289AF2E6A8B8CFD9B22840712A484C3E
          1E83244E168A92BC6942713A484C3C1E93244E168A72768B2614A784C4F8AD1B
          2591D76917154C439E33712CCABF70A14A690FC5A9217178E766499C5C13DA18
          8AD1A73F9F1A1207776E9A447A458C2B8A1C55CD8322BD38E4D31491D8BF73F3
          24CE50CC81E23491D8BBF312481C2F14B30DA76C7E55139A87E2549118DD7919
          246A43B19CB7D0A5A198B690629FA68BC4F0CE4B21519545C3946251AEBC28E6
          6BA169A7FBB3E92291DC7949244E0B8AAAEFFE522DF4E0C3B49118DC795924CE
          50544271EA48046BA82C12F57516B5983458904B1A45856EA882DD327D2482CB
          A5913886284A9E4FFA4D8E3C8A5348E2EAC7A591A8FAEECF30A52214B5BCFBCB
          EBCD9942124BD4C4198AF2DE9CE923B1C47E2209331425519C3E12CBD544A03A
          2242338AB94CE83341710A4934D24FDC56C5248F67A63C14E5FE52B49AD07F3A
          7D241AD1C46D654C46F6DDDF19A1387D249AE9276EAB5332433171A1E923D194
          26CE500485509C4212CDF413C9A76941D1888F7B0A4934A689401D20C36F5538
          49989FA77C137AFA4834D64F0C4319B2A819C5A22DB4FC89D92CE26924D1A826
          CE500479519C2A1261F824827EE2B77592183CC61889A072B6F778CA4E423952
          D8284AE551403120F13F177F53CA331A95F0AF4FBF09B59EF0BFBFE5EF5851C5
          5888FB4FDB252166FDEB2781EC97F630B82A487DCB13DEC4FF0FAFBB4E7903E6
          54D70000000049454E44AE426082}
        HightQuality = False
        Transparent = False
        TransparentColor = clWhite
      end
      object Memo1: TfrxMemoView
        AllowVectorExport = True
        Left = 113.283550000000000000
        Top = 17.811070000000000000
        Width = 18.897650000000000000
        Height = 298.582870000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBCarteirinha."CLI_CARTEIRA"]')
        ParentFont = False
        Rotation = 90
        Formats = <
          item
          end
          item
          end>
      end
      object Memo2: TfrxMemoView
        AllowVectorExport = True
        Left = 135.960730000000000000
        Top = 17.811070000000000000
        Width = 18.897650000000000000
        Height = 298.582870000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBCarteirinha."CLI_RSOCIAL_NOME"]')
        ParentFont = False
        Rotation = 90
      end
      object Memo3: TfrxMemoView
        AllowVectorExport = True
        Left = 159.417440000000000000
        Top = 17.811070000000000000
        Width = 18.897650000000000000
        Height = 298.582870000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBCarteirinha."CLI_NOME_EMPRESA"]')
        ParentFont = False
        Rotation = 90
      end
      object Memo4: TfrxMemoView
        AllowVectorExport = True
        Left = 179.315090000000000000
        Top = 17.811070000000000000
        Width = 22.677180000000000000
        Height = 298.582870000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBCarteirinha."CLI_DT_CADASTRO"]')
        ParentFont = False
        Rotation = 90
      end
    end
  end
end
