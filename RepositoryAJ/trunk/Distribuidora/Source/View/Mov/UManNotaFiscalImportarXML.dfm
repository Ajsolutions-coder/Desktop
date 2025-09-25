inherited FrmManNotaFiscalImportarXML: TFrmManNotaFiscalImportarXML
  Caption = 'Importa'#231#227'o XML'#39's'
  ClientHeight = 678
  ClientWidth = 1356
  OnClose = FormClose
  ExplicitWidth = 1368
  ExplicitHeight = 716
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 618
    Width = 1356
    ExplicitTop = 617
    ExplicitWidth = 1352
    object lbl2: TLabel [0]
      Left = 2
      Top = 2
      Width = 455
      Height = 56
      Align = alLeft
      Alignment = taCenter
      AutoSize = False
      Caption = 
        'Antes de importar o xml, verificar se a DESCRI'#199#195'O DA NATUREZA DE' +
        ' OPERA'#199#195'O '#233' a mesma que est'#225' no XML.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
      Visible = False
      WordWrap = True
      ExplicitHeight = 42
    end
    inherited btnCancelar: TcxButton
      AlignWithMargins = True
      Left = 1036
      Top = 5
      Height = 50
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1032
      ExplicitTop = 5
      ExplicitHeight = 50
    end
    inherited btnConfirmar: TcxButton
      AlignWithMargins = True
      Left = 1143
      Top = 5
      Height = 50
      Caption = 'Importar [F12]'
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1139
      ExplicitTop = 5
      ExplicitHeight = 50
    end
    inherited btnFechar: TcxButton
      AlignWithMargins = True
      Left = 1250
      Top = 5
      Height = 50
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1246
      ExplicitTop = 5
      ExplicitHeight = 50
    end
  end
  inherited pnlDados: TPanel
    Width = 1356
    Height = 618
    ExplicitWidth = 1352
    ExplicitHeight = 617
    inherited pgcManutencao: TPageControl
      Width = 1352
      Height = 614
      ExplicitWidth = 1348
      ExplicitHeight = 613
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1344
        ExplicitHeight = 586
        inherited pnlDadosPrincipais: TPanel
          Width = 1344
          Height = 586
          ExplicitWidth = 1340
          ExplicitHeight = 585
          object Panel2: TPanel
            Left = 2
            Top = 2
            Width = 1340
            Height = 46
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'c'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            ExplicitWidth = 1336
            object lbl1: TLabel
              Left = 54
              Top = 5
              Width = 78
              Height = 13
              Caption = 'Pesquisa R'#225'pida'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 285
              Top = 5
              Width = 56
              Height = 13
              Caption = 'Pasta XML'#39's'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object GroupBox2: TGroupBox
              AlignWithMargins = True
              Left = 10
              Top = 8
              Width = 33
              Height = 33
              Margins.Left = 8
              Margins.Top = 6
              Align = alLeft
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object chkSelecionarXml: TcxCheckBox
                Left = 6
                Top = 6
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkSelecionarXmlPropertiesEditValueChanged
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 0
              end
            end
            object edtPesquisa: TcxTextEdit
              Left = 54
              Top = 19
              Properties.CharCase = ecUpperCase
              Properties.LookupItemsSorted = True
              TabOrder = 1
              TextHint = 'Digite valor para pesquisar (Ctrl + P)'
              Width = 224
            end
            object edtPastaXML: TcxButtonEdit
              Left = 285
              Top = 19
              AutoSize = False
              Properties.Buttons = <
                item
                  Default = True
                  Glyph.SourceDPI = 96
                  Glyph.Data = {
                    424D360400000000000036000000280000001000000010000000010020000000
                    000000000000C40E0000C40E00000000000000000000000000090000000E0000
                    0010000000100000001000000010000000100000001100000011000000110000
                    0011000000100000000B00000003000000000000000017417CCA2159A8FF225B
                    AAFF225AAAFF2159A9FF2158A9FF2057A8FF2057A7FF2055A7FF1F55A7FF1F54
                    A6FF1E53A6FF1E52A4FF1A458DE303080F2900000002225DA8FF2F6BB0FF579A
                    D3FF71BEECFF46A6E4FF44A3E4FF41A1E3FF3FA0E2FF3C9EE2FF3B9CE1FF389B
                    E0FF369AE0FF3498DFFF2875C1FF0F284E8B000000082868B1FF4884BFFF4489
                    C7FF9CD8F5FF63B9EBFF55B0E8FF52AEE8FF4EACE7FF4CA9E6FF49A8E5FF47A6
                    E4FF44A4E4FF41A2E3FF3991D7FF1B4787D50000000D2C6FB7FF6CA7D2FF3C86
                    C4FFA0D4EFFF94D5F4FF66BDEEFF63BBEDFF60B9EBFF5DB6EBFF5BB5EAFF57B2
                    EAFF55B0E9FF51AEE7FF4FABE7FF2967B4FF040B142F2F75BCFF8FC7E6FF4D9C
                    D0FF7FBCE2FFC3EEFCFF78CAF2FF74C8F1FF72C5F0FF6FC4F0FF6DC2EFFF69C0
                    EEFF66BDEEFF63BBEDFF60B9EBFF408ACAFF112C4E81327CBFFFAFE3F5FF71C1
                    E6FF56A3D6FFD2F5FDFFD4F6FEFFD2F4FEFFCDF3FDFFC8F1FDFFC2EEFCFFBCEB
                    FBFFB5E7FAFFADE3F9FFA5DFF8FF82C0E6FF1E5189CB3582C4FFC7F5FEFF92DE
                    F4FF7B93A8FF4CA0D6FF4A9DD5FF489CD4FF479AD2FF4698D2FF4596D1FF4394
                    CFFF4292CEFF2D73BAFF2D72B9FF2C71B8FF2765A7EA3688C8FFCDF7FEFFA1E6
                    F7FFBA8573FFFFFFFFFFFCF9F7FFFCF9F7FFFCF9F6FFFBF9F6FFFCF8F6FFFBF8
                    F6FFFFFFFFFFB17B68FF0000001C0000000A00000007398ECBFFD0F8FEFFAAEA
                    F8FFBC8A78FFFFFFFFFFCAA497FFC9A396FFC9A395FFC8A294FFC7A293FFC7A0
                    92FFFFFFFFFFB47F6DFF0000001000000000000000003B92CEFFD3F9FEFFB2EE
                    F9FFBF8E7DFFFFFFFFFFFDFBF9FFFDFAF8FFFCFBF8FFFCFAF8FFFCFAF8FFFCFA
                    F7FFFFFFFFFFB78471FF0000000C00000000000000003D97D1FFE2FCFEFFDEF8
                    FAFFC39381FFFFFFFFFFCCA99CFFCCA89BFFCBA79AFFCBA699FFCAA698FFCAA5
                    98FFFFFFFFFFBB8776FF0000000700000000000000002E739DBF3E9AD3FF3D97
                    D1FFC69785FFFFFFFFFFFCF9F6FFFCF9F5FFFBF9F5FFFBF7F4FFFBF8F4FFFAF7
                    F3FFFFFFFFFFBE8C7BFF00000005000000000000000000000002000000030000
                    0005C99B8AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFC1907FFF00000003000000000000000000000000000000000000
                    0001977669BECB9E8DFFCA9D8CFFC99C8BFFC89B89FFC89A88FFC79987FFC697
                    86FFC59785FF916E61BF00000002000000000000000000000000000000000000
                    0000000000010000000100000001000000010000000100000001000000020000
                    00020000000200000001000000000000000000000000}
                  Kind = bkGlyph
                end>
              TabOrder = 2
              OnClick = edtPastaXMLClick
              Height = 21
              Width = 788
            end
          end
          object cxgrdXMLs: TcxGrid
            Left = 2
            Top = 48
            Width = 1340
            Height = 536
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 1336
            ExplicitHeight = 535
            object cxgrdbtblvwXML: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              OnCustomDrawCell = cxgrdbtblvwXMLCustomDrawCell
              DataController.DataSource = DMNotaFiscalImportarXML.dsLISTAR_XMLS
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'XML_CHAVE_ACESSO'
                  Column = cxgrdbtblvwXMLXML_CHAVE_ACESSO
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'XML_VALOR_TOTAL'
                  Column = cxgrdbtblvwXMLXML_VALOR_TOTAL
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbtblvwXMLXML_SELECIONADO: TcxGridDBColumn
                DataBinding.FieldName = 'XML_SELECIONADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 35
              end
              object cxgrdbtblvwXMLXML_CHAVE_ACESSO: TcxGridDBColumn
                DataBinding.FieldName = 'XML_CHAVE_ACESSO'
                Options.Editing = False
                Width = 273
              end
              object cxgrdbtblvwXMLXML_NAT_OP: TcxGridDBColumn
                DataBinding.FieldName = 'XML_NAT_OP'
                Options.Editing = False
                Width = 208
              end
              object cxgrdbtblvwXMLNAT_OP: TcxGridDBColumn
                DataBinding.FieldName = 'NAT_OP'
                Options.Editing = False
              end
              object cxgrdbtblvwXMLXML_MODELO: TcxGridDBColumn
                DataBinding.FieldName = 'XML_MODELO'
                Options.Editing = False
                Width = 49
              end
              object cxgrdbtblvwXMLXML_SERIE: TcxGridDBColumn
                DataBinding.FieldName = 'XML_SERIE'
                Options.Editing = False
                Width = 45
              end
              object cxgrdbtblvwXMLXML_NUMERO: TcxGridDBColumn
                DataBinding.FieldName = 'XML_NUMERO'
                Options.Editing = False
                Width = 70
              end
              object cxgrdbtblvwXMLXML_VALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'XML_VALOR_TOTAL'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 87
              end
              object cxgrdbtblvwXMLDEST_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_NOME'
                Options.Editing = False
                Width = 289
              end
              object cxgrdbtblvwXMLDEST_CNPJ_CPF: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_CNPJ_CPF'
                Options.Editing = False
                Width = 127
              end
              object cxgrdbtblvwXMLEMI_CID_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_CID_NOME'
                Options.Editing = False
                Width = 157
              end
              object cxgrdbtblvwXMLEMI_UF: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_UF'
                Options.Editing = False
                Width = 31
              end
              object cxgrdbtblvwXMLXML_AMBIENTE: TcxGridDBColumn
                DataBinding.FieldName = 'XML_AMBIENTE'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = '1 - PRODU'#199#195'O'
                    ImageIndex = 0
                    Value = '1'
                  end
                  item
                    Description = '2 - HOMOLOGA'#199#195'O'
                    Value = '2'
                  end>
                Options.Editing = False
                Width = 98
              end
              object cxgrdbtblvwXMLXML_VOLUME: TcxGridDBColumn
                DataBinding.FieldName = 'XML_VOLUME'
                Options.Editing = False
              end
              object cxgrdbtblvwXMLXML_DT_SAIDA: TcxGridDBColumn
                DataBinding.FieldName = 'XML_DT_SAIDA'
                Options.Editing = False
              end
              object cxgrdbtblvwXMLXML_CAMINHO_XML: TcxGridDBColumn
                DataBinding.FieldName = 'XML_CAMINHO_XML'
                Options.Editing = False
              end
              object cxgrdbtblvwXMLXML_PESO_BRUTO: TcxGridDBColumn
                DataBinding.FieldName = 'XML_PESO_BRUTO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLXML_XML: TcxGridDBColumn
                DataBinding.FieldName = 'XML_XML'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLEMI_CNPJ_CPF: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_CNPJ_CPF'
                Options.Editing = False
                Width = 115
              end
              object cxgrdbtblvwXMLXML_TIPO_FRETE: TcxGridDBColumn
                DataBinding.FieldName = 'XML_TIPO_FRETE'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLEMI_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_NOME'
                Options.Editing = False
                Width = 304
              end
              object cxgrdbtblvwXMLEMI_FANTASIA: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_FANTASIA'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLEMI_IE: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_IE'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLEMI_ENDERECO: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_ENDERECO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLEMI_NUMERO: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_NUMERO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLEMI_COMPLEMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_COMPLEMENTO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLEMI_BAIRRO: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_BAIRRO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLEMI_CID_COD_MUNICIPIO: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_CID_COD_MUNICIPIO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLEMI_CEP: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_CEP'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLEMI_EMAIL: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_EMAIL'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLEMI_TELEFONE: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_TELEFONE'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLEMI_CIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'EMI_CIDADE'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_FANTASIA: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_FANTASIA'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_IE_RG: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_IE_RG'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_ENDERECO: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_ENDERECO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_NUMERO: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_NUMERO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_COMPLEMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_COMPLEMENTO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_BAIRRO: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_BAIRRO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_CID_COD_MUNICIPIO: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_CID_COD_MUNICIPIO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_CEP: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_CEP'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_UF: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_UF'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_EMAIL: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_EMAIL'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_TELEFONE: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_TELEFONE'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_CIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_CIDADE'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLDEST_CID_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_CID_NOME'
                Visible = False
                Options.Editing = False
              end
              object cxgrdbtblvwXMLPROD_PREDOMINANTE: TcxGridDBColumn
                DataBinding.FieldName = 'PROD_PREDOMINANTE'
                Visible = False
                Options.Editing = False
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxgrdbtblvwXML
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  object jvsdPastaXml: TJvSelectDirectory
    Left = 592
    Top = 288
  end
end
