inherited FrmCadProdMarca: TFrmCadProdMarca
  ClientWidth = 628
  ExplicitWidth = 644
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 628
    ExplicitWidth = 628
    inherited pnlControles: TPanel
      Width = 618
      ExplicitWidth = 618
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnImprimir: TcxButton
        Left = 509
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 509
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        ExplicitLeft = 409
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      Width = 618
      ExplicitWidth = 618
      inherited edtFiltro: TcxTextEdit [3]
        Left = 142
        ExplicitLeft = 142
        ExplicitWidth = 374
        Width = 374
      end
      inherited edtPesquisaRapida: TcxTextEdit [4]
      end
      inherited cbbFiltro: TcxComboBox [5]
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited btnFiltrar: TcxButton
        Left = 454
        LookAndFeel.SkinName = ''
        ExplicitLeft = 657
        ExplicitTop = 6
      end
      inherited btnConfigura: TcxButton
        Left = 536
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 618
      Height = 388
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
      ExplicitWidth = 618
    end
    inherited pgbStatus: TcxProgressBar
      Top = 445
      ExplicitHeight = 21
      Width = 618
    end
  end
  inherited pnlTitulo: TPanel
    Width = 628
    Caption = 'Cadastro de Marcas de Produtos'
    ExplicitWidth = 628
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42348.557717557880000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
