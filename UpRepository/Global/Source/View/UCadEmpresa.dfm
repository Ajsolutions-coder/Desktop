inherited FrmCadEmpresa: TFrmCadEmpresa
  ClientWidth = 1019
  ExplicitWidth = 1035
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1019
    ExplicitWidth = 1019
    inherited pnlControles: TPanel
      inherited btnVisualizar: TBitBtn
        ExplicitLeft = 5
      end
      inherited btnIncluir: TBitBtn
        ExplicitTop = 52
      end
      inherited btnAlterar: TBitBtn
        ExplicitTop = 102
      end
      inherited btnExcluir: TBitBtn
        ExplicitTop = 152
      end
      inherited btnCancelar: TBitBtn
        Width = 100
        Align = alNone
        Enabled = False
        TabOrder = 6
        Visible = False
        ExplicitWidth = 100
      end
      inherited btnSair: TBitBtn
        Top = 252
        TabOrder = 5
        ExplicitTop = 252
      end
      inherited btnOpcoes: TcxButton
        Top = 202
        TabOrder = 4
        ExplicitTop = 202
      end
    end
    inherited pnlTitulo: TPanel
      Width = 1009
      Caption = 'Cadastro de Empresas'
      ExplicitWidth = 1009
    end
    inherited pnlGrid: TPanel
      Width = 879
      ExplicitWidth = 879
      inherited pnlFiltro: TPanel
        Width = 877
        ExplicitWidth = 877
        inherited lbl1: TLabel
          Left = 801
          ExplicitLeft = 801
        end
        inherited cbbFiltro: TcxComboBox
          Properties.Items.Strings = (
            'NOME FANTASIA'
            'RAZ'#195'O SOCIAL'
            'CNPJ')
          Text = 'NOME FANTASIA'
        end
        inherited edtFiltro: TcxTextEdit
          Properties.OnChange = edtFiltroPropertiesChange
          ExplicitWidth = 661
          Width = 661
        end
        inherited cbbTodaParte: TcxComboBox
          Left = 801
          Properties.OnChange = cbbTodaPartePropertiesChange
          ExplicitLeft = 801
        end
      end
      inherited cxgrdCadastro: TcxGrid
        Width = 877
        ExplicitWidth = 877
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
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited cxGridPopupMenu1: TcxGridPopupMenu
    Left = 328
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42366.664704293980000000
      BuiltInReportLink = True
    end
  end
end
