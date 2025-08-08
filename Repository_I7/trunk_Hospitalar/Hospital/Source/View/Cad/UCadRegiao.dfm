inherited frmCadRegiao: TfrmCadRegiao
  Caption = 'Regi'#227'o'
  ClientWidth = 714
  OnClose = FormClose
  ExplicitWidth = 730
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 714
    ExplicitWidth = 714
    inherited pnlControles: TPanel
      Width = 704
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
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 704
      ExplicitWidth = 704
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 609
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 609
      end
      inherited btnFiltrar: TcxButton
        Left = 621
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 621
      end
      inherited btnConfigura: TcxButton
        Left = 661
        LookAndFeel.SkinName = ''
        Visible = False
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 704
      ExplicitWidth = 704
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMRegiao.dsLISTA_REGIAO
        object cxgrdbclmnCadastroDBTableView1REG_ID: TcxGridDBColumn
          DataBinding.FieldName = 'REG_ID'
        end
        object cxgrdbclmnCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'REG_DESCRICAO'
          Width = 603
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 704
      ExplicitWidth = 704
      inherited acttb1: TActionToolBar
        Width = 702
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 714
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419336307870000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
