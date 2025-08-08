inherited frmCadSequencial: TfrmCadSequencial
  Caption = 'Sequencial'
  ClientWidth = 729
  OnClose = FormClose
  ExplicitWidth = 745
  ExplicitHeight = 639
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 729
    inherited pnlControles: TPanel
      Width = 719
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
        Align = alNone
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnImprimir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
      end
      inherited btnOpcoes: TcxButton
        Left = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 719
      inherited lb1: TLabel
        Left = -5
      end
      inherited cbbFiltro: TcxComboBox
        Width = 0
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 624
        Style.IsFontAssigned = True
        ExplicitLeft = 1054
        ExplicitHeight = 21
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Width = 0
      end
      inherited btnFiltrar: TcxButton
        Left = 555
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 985
        ExplicitTop = 0
      end
      inherited btnConfigura: TcxButton
        Left = 637
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 1067
        ExplicitTop = 0
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 719
      ExplicitTop = 57
      ExplicitHeight = 410
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMSequencial.dsLISTA_SEQUENCIAL
        object cxgrdbclmnCadastroDBTableView1SEQ_TABELA: TcxGridDBColumn
          DataBinding.FieldName = 'SEQ_TABELA'
          Width = 548
        end
        object cxgrdbclmnCadastroDBTableView1SEQ_SEQUENCIAL: TcxGridDBColumn
          DataBinding.FieldName = 'SEQ_SEQUENCIAL'
          Width = 133
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 719
      inherited acttb1: TActionToolBar
        Width = 717
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 729
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 45545.850801643520000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited fdqryTB_FILTROS: TFDQuery
    Left = 648
  end
end
