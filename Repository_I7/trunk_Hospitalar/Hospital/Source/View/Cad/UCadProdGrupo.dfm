inherited FrmCadProdGrupo: TFrmCadProdGrupo
  Caption = 'Cadastro de Grupo de Produtos'
  ClientWidth = 714
  OnClose = FormClose
  ExplicitTop = -81
  ExplicitWidth = 730
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 714
    ExplicitWidth = 714
    inherited pnlControles: TPanel
      Width = 704
      ExplicitWidth = 704
      inherited btnFiltrar: TBitBtn
        Left = 655
        Top = 6
        ExplicitLeft = 655
        ExplicitTop = 6
      end
      inherited btnOpcoes: TcxButton
        Left = 454
        ExplicitLeft = 454
      end
      inherited btnVisualizar: TcxButton
        Left = 50
        LookAndFeel.SkinName = ''
        ExplicitLeft = 50
      end
      inherited btnIncluir: TcxButton
        Left = 151
        LookAndFeel.SkinName = ''
        ExplicitLeft = 151
      end
      inherited btnAlterar: TcxButton
        Left = 252
        LookAndFeel.SkinName = ''
        ExplicitLeft = 252
      end
      inherited btnExcluir: TcxButton
        Left = 353
        LookAndFeel.SkinName = ''
        ExplicitLeft = 353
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
        Left = 555
        LookAndFeel.SkinName = ''
        ExplicitLeft = 555
      end
    end
    inherited pnlFiltro: TPanel
      Width = 704
      ExplicitTop = 5
      ExplicitWidth = 704
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 606
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 606
      end
      inherited edtPesquisa: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar1: TcxButton
        Left = 662
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 704
      ExplicitWidth = 704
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
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42366.434354537040000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
