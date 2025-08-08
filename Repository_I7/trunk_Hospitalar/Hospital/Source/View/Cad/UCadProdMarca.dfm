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
        ExplicitLeft = 657
        ExplicitTop = 6
      end
      inherited btnOpcoes: TcxButton
        Left = 410
        ExplicitLeft = 410
      end
      inherited btnVisualizar: TcxButton
        Left = 6
        LookAndFeel.SkinName = ''
        ExplicitLeft = 6
      end
      inherited btnIncluir: TcxButton
        Left = 107
        LookAndFeel.SkinName = ''
        ExplicitLeft = 107
      end
      inherited btnAlterar: TcxButton
        Left = 208
        LookAndFeel.SkinName = ''
        ExplicitLeft = 208
      end
      inherited btnExcluir: TcxButton
        Left = 309
        LookAndFeel.SkinName = ''
        ExplicitLeft = 309
      end
      inherited btnCancelar: TcxButton
        Left = 562
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 562
      end
      inherited btnImprimir: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnSair: TcxButton
        Left = 511
        LookAndFeel.SkinName = ''
        ExplicitLeft = 511
      end
    end
    inherited pnlFiltro: TPanel
      Width = 618
      ExplicitTop = 5
      ExplicitWidth = 618
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 521
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 521
      end
      inherited edtPesquisa: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar1: TcxButton
        Left = 576
        LookAndFeel.SkinName = ''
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
    inherited pnlButoon: TPanel
      Width = 618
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
