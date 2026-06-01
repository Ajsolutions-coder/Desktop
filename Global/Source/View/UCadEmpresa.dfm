inherited FrmCadEmpresa: TFrmCadEmpresa
  Caption = 'Empresa'
  ClientWidth = 924
  ExplicitWidth = 940
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 924
    ExplicitWidth = 924
    inherited pnlControles: TPanel
      Width = 914
      ExplicitWidth = 914
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 1
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 2
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 0
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 7
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnImprimir: TcxButton
        Left = 409
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 6
        Visible = False
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        TabOrder = 4
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        TabOrder = 5
        ExplicitLeft = 610
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 914
      ExplicitWidth = 914
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'NOME FANTASIA'
          'RAZ'#195'O SOCIAL'
          'CNPJ')
        Text = 'NOME FANTASIA'
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 894
        Width = 894
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 815
        Properties.OnChange = chkTodaPartePropertiesChange
        ExplicitLeft = 815
      end
      inherited btnConfigura: TcxButton
        Left = 871
        LookAndFeel.SkinName = ''
        ExplicitLeft = 871
      end
      inherited btnFiltrar: TcxButton
        Left = 831
        LookAndFeel.SkinName = ''
        ExplicitLeft = 831
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 914
      Margins.Left = 0
      ExplicitLeft = 4
      ExplicitTop = 49
      ExplicitWidth = 914
      ExplicitHeight = 383
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMEmpresa.dsLISTA_EMPRESA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'EMP_ID'
            Column = cxgrdCadastroDBTableView1EMP_ID
          end>
        object cxgrdCadastroDBTableView1EMP_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 2
              Value = 'I'
            end>
          Properties.ShowDescriptions = False
          Width = 41
        end
        object cxgrdCadastroDBTableView1EMP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_ID'
          Width = 66
        end
        object cxgrdCadastroDBTableView1EMP_RAZAO_SOCIAL: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_RAZAO_SOCIAL'
          Width = 248
        end
        object cxgrdCadastroDBTableView1EMP_FANTASIA: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_FANTASIA'
          Width = 316
        end
        object cxgrdCadastroDBTableView1EMP_CNPJ: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_CNPJ'
          Width = 106
        end
        object cxgrdCadastroDBTableView1EMP_IE: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_IE'
          Width = 104
        end
        object cxgrdCadastroDBTableView1EMP_DEMO: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_DEMO'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Visible = False
        end
        object cxgrdCadastroDBTableView1EMP_ENDERECO: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_ENDERECO'
        end
        object cxgrdCadastroDBTableView1EMP_NUMERO: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_NUMERO'
        end
        object cxgrdCadastroDBTableView1EMP_COMPLEMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_COMPLEMENTO'
        end
        object cxgrdCadastroDBTableView1EMP_BAIRRO: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_BAIRRO'
        end
        object cxgrdCadastroDBTableView1EMP_CIDADE: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_CIDADE'
          Visible = False
        end
        object cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'CID_NOME'
          Width = 301
        end
        object cxgrdCadastroDBTableView1EMP_CEP: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_CEP'
          Width = 91
        end
        object cxgrdCadastroDBTableView1EMP_TELEFONE: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_TELEFONE'
        end
        object cxgrdCadastroDBTableView1EMP_FAX: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_FAX'
        end
        object cxgrdCadastroDBTableView1EMP_CELULAR: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_CELULAR'
        end
        object cxgrdCadastroDBTableView1EMP_EMAIL: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_EMAIL'
        end
        object cxgrdCadastroDBTableView1EMP_CONTATO: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_CONTATO'
        end
        object cxgrdCadastroDBTableView1EMP_DT_INSTITUICAO: TcxGridDBColumn
          Caption = 'Data Instiuti'#231#227'o'
          DataBinding.FieldName = 'EMP_DT_INSTITUICAO'
          Width = 82
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 914
      ExplicitWidth = 914
      inherited acttb1: TActionToolBar
        Width = 912
        ExplicitWidth = 912
      end
    end
    inherited pgbStatus: TcxProgressBar
      ExplicitTop = 434
      ExplicitWidth = 914
      Width = 914
    end
  end
  inherited pnlTitulo: TPanel
    Width = 924
    Caption = 'Cadastro de Empresas'
    ExplicitWidth = 924
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited cxGridPopupMenu1: TcxGridPopupMenu
    Left = 328
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42366.664704293980000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited tmrPesquisa: TTimer
    OnTimer = nil
  end
end
