inherited frmCadClienteGrupo: TfrmCadClienteGrupo
  Caption = 'Sistema de Gest'#227'o - Cadastros'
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
      Top = 308
      Width = 704
      ExplicitTop = 308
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
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 510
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
      inherited chkTodaParte: TcxCheckBox
        Left = 606
        Style.IsFontAssigned = True
        ExplicitLeft = 606
      end
      inherited btnFiltrar: TcxButton
        Left = 621
        LookAndFeel.SkinName = ''
      end
      inherited btnConfigura: TcxButton
        Left = 661
        LookAndFeel.SkinName = ''
        Visible = False
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 704
      Height = 257
      ExplicitWidth = 704
      ExplicitHeight = 257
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
      Top = 368
      Width = 704
      ExplicitTop = 368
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
      ReportDocument.CreationDate = 42790.419178726850000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
