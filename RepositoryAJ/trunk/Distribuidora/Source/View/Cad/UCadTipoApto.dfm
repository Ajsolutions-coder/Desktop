inherited frmCadTipoApto: TfrmCadTipoApto
  Caption = 'Tipo Apartamento'
  ClientHeight = 459
  ClientWidth = 626
  OnClose = FormClose
  ExplicitWidth = 642
  ExplicitHeight = 498
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 626
    Height = 418
    ExplicitWidth = 626
    ExplicitHeight = 418
    inherited pnlControles: TPanel
      Top = 329
      Width = 616
      ExplicitTop = 302
      ExplicitWidth = 616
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
      Width = 616
      ExplicitWidth = 616
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CODIGO'
          'DESCRICAO'
          'ABREVIATURA')
        Text = 'DESCRICAO'
        ExplicitWidth = 204
        Width = 204
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 380
        Width = 380
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1026
        ExplicitLeft = 1026
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 353
        Width = 353
      end
      inherited btnConfigura: TcxButton
        Left = 573
        LookAndFeel.SkinName = ''
        ExplicitLeft = 573
      end
      inherited btnFiltrar: TcxButton
        Left = 533
        LookAndFeel.SkinName = ''
        ExplicitLeft = 533
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 616
      Height = 251
      ExplicitWidth = 616
      ExplicitHeight = 251
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMTipoApto.dsLISTA_TIPO_APTO
        object gridItensDBTableViewCadastroDBTableView1TAP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_ID'
        end
        object gridItensDBTableViewCadastroDBTableView1TAP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_DESCRICAO'
          Width = 404
        end
        object gridItensDBTableViewCadastroDBTableView1TAP_ABREV: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_ABREV'
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 302
      Width = 616
      ExplicitTop = 275
      ExplicitWidth = 616
      inherited acttb1: TActionToolBar
        Width = 614
        ExplicitWidth = 614
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 389
      ExplicitTop = 389
      ExplicitWidth = 616
      ExplicitHeight = 24
      Width = 616
    end
  end
  inherited pnlTitulo: TPanel
    Width = 626
    Caption = 'Cadastro Tipo de Apartamento'
    ExplicitWidth = 626
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43344.405645879640000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
