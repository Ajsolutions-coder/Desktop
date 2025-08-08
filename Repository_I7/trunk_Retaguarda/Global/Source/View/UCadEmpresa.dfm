inherited FrmCadEmpresa: TFrmCadEmpresa
  Caption = 'Empresa'
  ClientWidth = 924
  ExplicitWidth = 940
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 924
    ExplicitWidth = 924
    inherited pnlControles: TPanel
      Width = 914
      ExplicitWidth = 914
      inherited btnOpcoes: TcxButton
        Left = 611
        TabOrder = 4
        ExplicitLeft = 607
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 0
        ExplicitLeft = 102
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 1
        ExplicitLeft = 203
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 2
        ExplicitLeft = 304
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 3
        ExplicitLeft = 405
      end
      inherited btnCancelar: TcxButton
        Left = 812
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 7
        Visible = False
        ExplicitLeft = 909
      end
      inherited btnImprimir: TcxButton
        Left = 510
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 8
        Visible = False
        ExplicitLeft = 506
      end
      inherited btnSair: TcxButton
        Left = 711
        LookAndFeel.SkinName = ''
        TabOrder = 5
        ExplicitLeft = 808
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 6
        ExplicitTop = -21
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
        Style.IsFontAssigned = True
        ExplicitLeft = 815
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 914
      ExplicitTop = 56
      ExplicitWidth = 914
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMEmpresa.dsLISTA_EMPRESA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'EMP_ID'
            Column = cxgrdCadastroDBTableView1EMP_ID
          end>
        object cxgrdbclmnCadastroDBTableView1Column1: TcxGridDBColumn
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
        object cxgrdCadastroDBTableView1EMP_FANTASIA: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_FANTASIA'
          Width = 316
        end
        object cxgrdCadastroDBTableView1EMP_RAZAO_SOCIAL: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_RAZAO_SOCIAL'
          Width = 248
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
          Visible = False
        end
        object cxgrdCadastroDBTableView1EMP_COMPLEMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_COMPLEMENTO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1EMP_NUMERO: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_NUMERO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1EMP_BAIRRO: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_BAIRRO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1EMP_CIDADE: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_CIDADE'
          Visible = False
        end
        object cxgrdCadastroDBTableView1EMP_CEP: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_CEP'
          Visible = False
        end
        object cxgrdCadastroDBTableView1EMP_TELEFONE: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_TELEFONE'
          Visible = False
        end
        object cxgrdCadastroDBTableView1EMP_FAX: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_FAX'
          Visible = False
        end
        object cxgrdCadastroDBTableView1EMP_CELULAR: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_CELULAR'
          Visible = False
        end
        object cxgrdCadastroDBTableView1EMP_EMAIL: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_EMAIL'
          Visible = False
        end
        object cxgrdCadastroDBTableView1EMP_CONTATO: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_CONTATO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1EMP_DT_INSTITUICAO: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_DT_INSTITUICAO'
          Visible = False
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
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42366.664704293980000000
      AssignedFormatValues = []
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
