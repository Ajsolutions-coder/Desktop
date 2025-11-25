inherited FrmCadProdMarca: TFrmCadProdMarca
  Caption = 'Cadastro de Marca de Produtos'
  ClientWidth = 628
  ExplicitTop = -81
  ExplicitWidth = 644
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 628
    ExplicitWidth = 628
    inherited pnlControles: TPanel
      Width = 618
      ExplicitWidth = 618
      inherited btnFiltrar: TBitBtn
        Left = 657
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 657
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 6
        ExplicitLeft = 6
      end
      inherited btnIncluir: TBitBtn
        Left = 107
        ExplicitLeft = 107
      end
      inherited btnAlterar: TBitBtn
        Left = 208
        ExplicitLeft = 208
      end
      inherited btnExcluir: TBitBtn
        Left = 309
        ExplicitLeft = 309
      end
      inherited btnCancelar: TBitBtn
        Left = 562
        Enabled = False
        Visible = False
        ExplicitLeft = 562
      end
      inherited btnImprimir: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnSair: TBitBtn
        Left = 511
        ExplicitLeft = 511
      end
      inherited btnOpcoes: TcxButton
        Left = 410
        ExplicitLeft = 410
      end
    end
    inherited pnlFiltro: TPanel
      Width = 618
      ExplicitWidth = 618
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited chkTodaParte: TcxCheckBox [3]
        Left = 521
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 521
        ExplicitHeight = 21
      end
      inherited edtFiltro: TcxTextEdit [4]
        Left = 142
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitLeft = 142
        ExplicitWidth = 374
        Width = 374
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 618
      ExplicitWidth = 618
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
      Width = 618
      Caption = 'Cadastro de Marcas de Produtos'
      ExplicitWidth = 618
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42348.557717557880000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
