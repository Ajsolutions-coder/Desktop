inherited frmCadClienteGrupo: TfrmCadClienteGrupo
  Caption = 'Grupo de Clientes'
  ClientHeight = 441
  ClientWidth = 714
  OnClose = FormClose
  ExplicitWidth = 730
  ExplicitHeight = 480
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 714
    Height = 400
    ExplicitWidth = 714
    ExplicitHeight = 400
    inherited pnlControles: TPanel
      Top = 335
      Width = 704
      ExplicitLeft = 18
      ExplicitTop = 348
      ExplicitWidth = 704
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
      end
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
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnOpcoes: TcxButton
        Left = 611
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 704
      ExplicitWidth = 704
      inherited lb1: TLabel
        Left = 13
        ExplicitLeft = 13
      end
      inherited cbbFiltro: TcxComboBox
        Left = 13
        Properties.Items.Strings = (
          'CODIGO'
          'DESCRICAO')
        Text = 'DESCRICAO'
        ExplicitLeft = 13
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 684
        Width = 684
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 606
        Style.IsFontAssigned = True
        ExplicitLeft = 606
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 704
      Height = 252
      ExplicitWidth = 704
      ExplicitHeight = 252
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMClienteGrupo.dsLISTA_CLIENTE_GRUPO
        object cxgrdbclmnCadastroDBTableView1CLIG_ID: TcxGridDBColumn
          DataBinding.FieldName = 'CLIG_ID'
        end
        object cxgrdbclmnCadastroDBTableView1CLIG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CLIG_DESCRICAO'
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 308
      Width = 704
      ExplicitTop = 368
      ExplicitWidth = 704
      inherited acttb1: TActionToolBar
        Width = 702
        ExplicitLeft = 3
        ExplicitWidth = 702
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 714
    Caption = 'Cadastro de Grupo de Clientes'
    ExplicitWidth = 714
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419178726850000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited tmrPesquisa: TTimer
    OnTimer = nil
  end
end
