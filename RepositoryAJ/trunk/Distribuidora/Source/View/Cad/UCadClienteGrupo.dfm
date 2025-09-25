inherited frmCadClienteGrupo: TfrmCadClienteGrupo
  Caption = 'Grupo de Clientes'
  ClientHeight = 439
  ClientWidth = 706
  OnClose = FormClose
  ExplicitWidth = 718
  ExplicitHeight = 477
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 706
    Height = 398
    ExplicitWidth = 702
    ExplicitHeight = 397
    inherited pnlControles: TPanel
      Top = 333
      Width = 696
      ExplicitTop = 332
      ExplicitWidth = 692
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
      Width = 696
      ExplicitWidth = 692
      inherited lb1: TLabel
        Left = 10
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
        Left = 1030
        ExplicitLeft = 1026
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnConfigura: TcxButton
        Left = 653
        LookAndFeel.SkinName = ''
        ExplicitLeft = 649
      end
      inherited btnFiltrar: TcxButton
        Left = 613
        LookAndFeel.SkinName = ''
        ExplicitLeft = 609
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 696
      Height = 255
      ExplicitWidth = 692
      ExplicitHeight = 254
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
      Top = 306
      Width = 696
      ExplicitTop = 305
      ExplicitWidth = 692
      inherited acttb1: TActionToolBar
        Width = 694
        ExplicitWidth = 690
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 706
    Caption = 'Cadastro de Grupo de Clientes'
    ExplicitWidth = 702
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
