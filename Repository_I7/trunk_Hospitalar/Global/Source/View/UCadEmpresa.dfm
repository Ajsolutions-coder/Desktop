inherited FrmCadEmpresa: TFrmCadEmpresa
  Caption = 'Empresa'
  ClientWidth = 884
  ExplicitWidth = 900
  ExplicitHeight = 639
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 884
    ExplicitWidth = 884
    inherited pnlControles: TPanel
      Width = 874
      ExplicitTop = 388
      ExplicitWidth = 874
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
    end
    inherited pnlFiltro: TPanel
      Width = 874
      ExplicitWidth = 874
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'NOME FANTASIA'
          'RAZ'#195'O SOCIAL'
          'CNPJ')
        Text = 'NOME FANTASIA'
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 775
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 775
        ExplicitHeight = 21
      end
      inherited btnFiltrar: TcxButton
        Left = 710
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 710
      end
      inherited btnConfigura: TcxButton
        Left = 792
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 792
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 874
      Height = 386
      ExplicitTop = 52
      ExplicitWidth = 874
      ExplicitHeight = 386
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMEmpresa.dsLISTA_EMPRESA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'EMP_ID'
            Column = cxgrdCadastroDBTableView1EMP_ID
          end>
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
      Width = 874
      ExplicitWidth = 874
      inherited acttb1: TActionToolBar
        Width = 872
        ExplicitWidth = 872
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 443
      Style.IsFontAssigned = True
      ExplicitWidth = 874
      ExplicitHeight = 24
      Width = 874
    end
  end
  inherited pnlTitulo: TPanel
    Width = 884
    ExplicitWidth = 884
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
end
