inherited FrmCadProdGrupo: TFrmCadProdGrupo
  Caption = 'Grupo'
  ClientWidth = 714
  StyleElements = [seFont, seClient, seBorder]
  OnActivate = nil
  OnClose = FormClose
  ExplicitWidth = 730
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 714
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 714
    inherited pnlControles: TPanel
      Width = 704
      StyleElements = [seFont, seClient, seBorder]
      ExplicitTop = 485
      ExplicitWidth = 704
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
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnImprimir: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 704
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 704
      inherited lb2: TLabel
        StyleElements = [seFont, seClient, seBorder]
      end
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 462
        Width = 462
      end
      inherited chkTodaParte: TcxCheckBox
        ExplicitLeft = 1038
        ExplicitWidth = 77
      end
      inherited btnConfigura: TcxButton
        Left = 661
        LookAndFeel.SkinName = ''
        ExplicitLeft = 661
      end
      inherited btnFiltrar: TcxButton
        Left = 621
        LookAndFeel.SkinName = ''
        ExplicitLeft = 621
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 704
      Height = 383
      ExplicitWidth = 704
      ExplicitHeight = 386
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMProdGrupo.dsLISTA_GRUPO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'PGRU_ID'
            Column = cxgrdCadastroDBTableView1PGRU_ID
          end>
        object cxgrdCadastroDBTableView1PGRU_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PGRU_ID'
        end
        object cxgrdCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PGRU_DESCRICAO'
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 704
      StyleElements = [seFont, seClient, seBorder]
      ExplicitTop = 458
      ExplicitWidth = 704
      inherited acttb1: TActionToolBar
        Width = 702
        ExplicitWidth = 702
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 434
      ExplicitWidth = 704
      ExplicitHeight = 24
      Width = 704
    end
  end
  inherited pnlTitulo: TPanel
    Width = 714
    Caption = 'Cadastro de Grupo de Produtos'
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 714
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42366.434354537040000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
