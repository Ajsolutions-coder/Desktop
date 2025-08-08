inherited FrmCadProdMarca: TFrmCadProdMarca
  Caption = 'Cadastro de Marca de Produtos'
  ClientWidth = 654
  ExplicitWidth = 670
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 654
    ExplicitWidth = 654
    inherited pnlControles: TPanel
      Width = 644
      ExplicitWidth = 644
      inherited btnFiltrar: TBitBtn
        Left = 657
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 657
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 20
        ExplicitLeft = 20
      end
      inherited btnIncluir: TBitBtn
        Left = 121
        ExplicitLeft = 121
      end
      inherited btnAlterar: TBitBtn
        Left = 222
        ExplicitLeft = 222
      end
      inherited btnExcluir: TBitBtn
        Left = 323
        ExplicitLeft = 323
      end
      inherited btnCancelar: TBitBtn
        Top = 73
        Enabled = False
        Visible = False
        ExplicitTop = 73
      end
      inherited btnImprimir: TBitBtn
        Top = 70
        Enabled = False
        Visible = False
        ExplicitTop = 70
      end
      inherited btnSair: TBitBtn
        Left = 525
        ExplicitLeft = 525
      end
      inherited btnOpcoes: TcxButton
        Left = 424
        ExplicitLeft = 424
      end
    end
    inherited pnlFiltro: TPanel
      Width = 644
      ExplicitWidth = 644
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited chkTodaParte: TcxCheckBox [3]
        Left = 547
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 547
        ExplicitHeight = 21
      end
      inherited edtFiltro: TcxTextEdit [4]
        Left = 142
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitLeft = 142
        ExplicitWidth = 400
        Width = 400
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 644
      ExplicitWidth = 644
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMProdMarca.dsLISTA_MARCA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'PMAR_ID'
            Column = cxgrdCadastroDBTableView1PMAR_ID
          end>
        object cxgrdCadastroDBTableView1PMAR_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PMAR_ID'
          Width = 75
        end
        object cxgrdCadastroDBTableView1PMAR_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PMAR_DESCRICAO'
          Width = 535
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 644
      Caption = 'Cadastro de Marcas de Produtos'
      ExplicitWidth = 644
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42348.557717557880000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
