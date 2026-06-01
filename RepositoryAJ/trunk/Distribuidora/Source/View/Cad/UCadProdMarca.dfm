inherited FrmCadProdMarca: TFrmCadProdMarca
  Caption = 'Marca'
  ClientWidth = 628
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 644
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 628
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 628
    inherited pnlControles: TPanel
      Width = 618
      StyleElements = [seFont, seClient, seBorder]
      ExplicitTop = 485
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
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 618
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 618
      inherited lb2: TLabel
        StyleElements = [seFont, seClient, seBorder]
      end
      inherited edtFiltro: TcxTextEdit [1]
        Left = 142
        ExplicitLeft = 142
        ExplicitWidth = 374
        Width = 374
      end
      inherited edtPesquisaRapida: TcxTextEdit [2]
      end
      inherited btnConfigura: TcxButton [3]
        Left = 575
        LookAndFeel.SkinName = ''
        ExplicitLeft = 575
      end
      inherited cbbFiltro: TcxComboBox [4]
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited btnFiltrar: TcxButton [5]
        Left = 535
        LookAndFeel.SkinName = ''
        ExplicitLeft = 535
      end
      inherited chkTodaParte: TcxCheckBox [6]
        ExplicitLeft = 1038
        ExplicitWidth = 77
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 618
      Height = 383
      ExplicitWidth = 618
      ExplicitHeight = 386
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
      StyleElements = [seFont, seClient, seBorder]
      ExplicitTop = 458
      ExplicitWidth = 618
      inherited acttb1: TActionToolBar
        Width = 616
        ExplicitWidth = 616
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 434
      ExplicitWidth = 618
      ExplicitHeight = 24
      Width = 618
    end
  end
  inherited pnlTitulo: TPanel
    Width = 628
    Caption = 'Cadastro de Marcas de Produtos'
    StyleElements = [seFont, seClient, seBorder]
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
