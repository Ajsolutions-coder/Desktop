inherited frmCadClienteGrupo: TfrmCadClienteGrupo
  Caption = 'Grupo de Clientes'
  ClientHeight = 440
  ClientWidth = 710
  OnClose = FormClose
  ExplicitWidth = 726
  ExplicitHeight = 479
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 710
    Height = 399
    ExplicitWidth = 710
    ExplicitHeight = 399
    inherited pnlControles: TPanel
      Top = 313
      Width = 700
      ExplicitLeft = 18
      ExplicitTop = 348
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
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 700
      ExplicitWidth = 700
      inherited lb1: TLabel
        Left = 12
        ExplicitLeft = 13
      end
      inherited cbbFiltro: TcxComboBox
        Left = 13
        Properties.Items.Strings = (
          'CODIGO'
          'DESCRICAO')
        Text = 'DESCRICAO'
        ExplicitLeft = 13
        ExplicitWidth = 216
        Width = 216
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 684
        Width = 684
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 365
        Width = 365
      end
      inherited btnFiltrar: TcxButton
        Left = 536
        LookAndFeel.SkinName = ''
      end
      inherited btnConfigura: TcxButton
        Left = 618
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 700
      Height = 229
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
      Top = 286
      Width = 700
      ExplicitTop = 368
      ExplicitWidth = 704
      inherited acttb1: TActionToolBar
        Width = 702
        ExplicitLeft = 3
        ExplicitWidth = 702
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 373
      ExplicitWidth = 1141
      Width = 700
    end
  end
  inherited pnlTitulo: TPanel
    Width = 710
    Caption = 'Cadastro de Grupo de Clientes'
    ExplicitWidth = 714
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419178726850000000
      PixelsPerInch = 96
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
