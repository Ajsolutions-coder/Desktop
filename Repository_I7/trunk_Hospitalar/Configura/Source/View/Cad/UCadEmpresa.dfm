inherited frmCadEmpresa: TfrmCadEmpresa
  Caption = 'Cadastro de Empresas'
  ClientWidth = 884
  OnClose = FormClose
  ExplicitWidth = 890
  ExplicitHeight = 620
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 884
    ExplicitWidth = 884
    inherited pnlControles: TPanel
      Width = 874
      ExplicitWidth = 874
      inherited btnFiltrar: TBitBtn
        Left = 639
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 639
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 185
        ExplicitLeft = 185
      end
      inherited btnIncluir: TBitBtn
        Left = 286
        ExplicitLeft = 286
      end
      inherited btnAlterar: TBitBtn
        Left = 387
        ExplicitLeft = 387
      end
      inherited btnExcluir: TBitBtn
        Left = 488
        ExplicitLeft = 488
      end
      inherited btnCancelar: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnImprimir: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnSair: TBitBtn
        Left = 589
        ExplicitLeft = 589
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
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 626
        Width = 626
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 775
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 775
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 874
      ExplicitWidth = 874
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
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
      end
    end
    inherited pnlTitulo: TPanel
      Width = 874
      Caption = 'Cadastro de Empresas'
      ExplicitWidth = 874
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
