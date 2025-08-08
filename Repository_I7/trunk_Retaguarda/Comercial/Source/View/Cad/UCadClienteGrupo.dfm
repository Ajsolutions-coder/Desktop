inherited frmCadClienteGrupo: TfrmCadClienteGrupo
  Caption = 'Sistema de Gest'#227'o - Cadastros'
  ClientHeight = 441
  ClientWidth = 714
  OnClose = FormClose
  ExplicitWidth = 720
  ExplicitHeight = 470
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 714
    Height = 441
    ExplicitLeft = -88
    ExplicitTop = 8
    ExplicitWidth = 714
    ExplicitHeight = 441
    inherited pnlControles: TPanel
      Top = 376
      Width = 704
      ExplicitTop = 376
      ExplicitWidth = 704
      inherited btnFiltrar: TBitBtn
        Top = 78
        Enabled = False
        Visible = False
        ExplicitTop = 78
      end
      inherited btnVisualizar: TBitBtn
        Left = 50
        ExplicitLeft = 50
      end
      inherited btnIncluir: TBitBtn
        Left = 151
        ExplicitLeft = 151
      end
      inherited btnAlterar: TBitBtn
        Left = 252
        ExplicitLeft = 252
      end
      inherited btnExcluir: TBitBtn
        Left = 353
        ExplicitLeft = 353
      end
      inherited btnCancelar: TBitBtn
        Top = 78
        Enabled = False
        Visible = False
        ExplicitTop = 78
      end
      inherited btnImprimir: TBitBtn
        Top = 78
        Enabled = False
        Visible = False
        ExplicitTop = 78
      end
      inherited btnSair: TBitBtn
        Left = 555
        ExplicitLeft = 555
      end
      inherited btnOpcoes: TcxButton
        Left = 454
        ExplicitLeft = 454
      end
    end
    inherited pnlFiltro: TPanel
      Width = 704
      ExplicitWidth = 704
      inherited lb1: TLabel
        Left = 13
        ExplicitLeft = 13
      end
      inherited lb2: TLabel
        Left = 140
        ExplicitLeft = 140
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
        Left = 140
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitLeft = 140
        ExplicitWidth = 460
        Width = 460
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 606
        State = cbsChecked
        Style.IsFontAssigned = True
        ExplicitLeft = 606
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 704
      Height = 279
      ExplicitTop = 97
      ExplicitWidth = 704
      ExplicitHeight = 279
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
    inherited pnlTitulo: TPanel
      Width = 704
      Caption = 'Cadastro de Grupo de Clientes'
      ExplicitWidth = 704
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.590396145830000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
