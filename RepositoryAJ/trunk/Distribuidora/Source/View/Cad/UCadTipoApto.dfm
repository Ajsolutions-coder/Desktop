inherited frmCadTipoApto: TfrmCadTipoApto
  Caption = 'Tipo Apartamento'
  ClientHeight = 460
  ClientWidth = 630
  OnClose = FormClose
  ExplicitWidth = 646
  ExplicitHeight = 499
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 630
    Height = 419
    ExplicitWidth = 630
    ExplicitHeight = 419
    inherited pnlControles: TPanel
      Top = 327
      Width = 620
      ExplicitTop = 306
      ExplicitWidth = 620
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
    end
    inherited pnlFiltro: TPanel
      Width = 620
      ExplicitWidth = 620
      inherited lb1: TLabel
        Left = 13
        ExplicitLeft = 14
      end
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CODIGO'
          'DESCRICAO'
          'ABREVIATURA')
        Text = 'DESCRICAO'
        ExplicitWidth = 208
        Width = 208
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 380
        Width = 380
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 357
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 577
        LookAndFeel.SkinName = ''
        ExplicitLeft = 538
      end
      inherited btnFiltrar: TcxButton
        Left = 537
        LookAndFeel.SkinName = ''
        ExplicitLeft = 456
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 620
      Height = 276
      ExplicitWidth = 620
      ExplicitHeight = 249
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
      Top = 387
      Width = 620
      ExplicitTop = 366
      ExplicitWidth = 620
      inherited acttb1: TActionToolBar
        Width = 622
        ExplicitWidth = 618
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 630
    Caption = 'Cadastro Tipo de Apartamento'
    ExplicitWidth = 630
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
