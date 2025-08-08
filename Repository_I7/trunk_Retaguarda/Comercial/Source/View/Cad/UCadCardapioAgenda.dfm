inherited frmCadCardapioAgenda: TfrmCadCardapioAgenda
  Caption = 'Cadastro Agenda Card'#225'pio'
  ClientHeight = 542
  ExplicitWidth = 1064
  ExplicitHeight = 581
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 542
    inherited pnlControles: TPanel
      Top = 477
      inherited btnFiltrar: TBitBtn
        Top = 74
        Enabled = False
        Visible = False
        ExplicitTop = 74
      end
      inherited btnVisualizar: TBitBtn
        Left = 216
        ExplicitLeft = 216
      end
      inherited btnIncluir: TBitBtn
        Left = 317
        ExplicitLeft = 317
      end
      inherited btnAlterar: TBitBtn
        Left = 418
        ExplicitLeft = 418
      end
      inherited btnExcluir: TBitBtn
        Left = 519
        ExplicitLeft = 519
      end
      inherited btnCancelar: TBitBtn
        Top = 74
        Enabled = False
        Visible = False
        ExplicitTop = 74
      end
      inherited btnImprimir: TBitBtn
        Top = 74
        Enabled = False
        Visible = False
        ExplicitTop = 74
      end
      inherited btnSair: TBitBtn
        Left = 721
        ExplicitLeft = 721
      end
      inherited btnOpcoes: TcxButton
        Left = 620
        ExplicitLeft = 620
      end
    end
    inherited pnlFiltro: TPanel
      inherited chkTodaParte: TcxCheckBox
        Style.IsFontAssigned = True
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 380
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMCardapioAgenda.dsLISTA_CARDAPIO
        object gridItensDBTableViewCadastroDBTableView1CDPA_ID: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_ID'
          Width = 50
        end
        object gridItensDBTableViewCadastroDBTableView1CDPA_HORA_INICIAL: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_HORA_INICIAL'
          Width = 70
        end
        object gridItensDBTableViewCadastroDBTableView1CDPA_HORA_FINAL: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_HORA_FINAL'
          Width = 70
        end
        object gridItensDBTableViewCadastroDBTableView1CDPA_SEGUNDA: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_SEGUNDA'
          Width = 30
        end
        object gridItensDBTableViewCadastroDBTableView1CDPA_TERCA: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_TERCA'
          Width = 30
        end
        object gridItensDBTableViewCadastroDBTableView1CDPA_QUARTA: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_QUARTA'
          Width = 30
        end
        object gridItensDBTableViewCadastroDBTableView1CDPA_QUINTA: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_QUINTA'
          Width = 30
        end
        object gridItensDBTableViewCadastroDBTableView1CDPA_SEXTA: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_SEXTA'
          Width = 30
        end
        object gridItensDBTableViewCadastroDBTableView1CDPA_SABADO: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_SABADO'
          Width = 30
        end
        object gridItensDBTableViewCadastroDBTableView1CDPA_DOMINGO: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_DOMINGO'
          Width = 30
        end
        object gridItensDBTableViewCadastroDBTableView1CDPA_FERIADO: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_FERIADO'
          Width = 45
        end
        object gridItensDBTableViewCadastroDBTableView1CDPA_GRUPO: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_GRUPO'
          Width = 42
        end
        object gridItensDBTableViewCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PGRU_DESCRICAO'
          Width = 183
        end
        object gridItensDBTableViewCadastroDBTableView1CDPA_PRODUTO: TcxGridDBColumn
          DataBinding.FieldName = 'CDPA_PRODUTO'
        end
        object gridItensDBTableViewCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_DESCRICAO'
          Width = 265
        end
      end
    end
    inherited pnlTitulo: TPanel
      Caption = 'Cadastro Agenda Card'#225'pio'
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited pmOpcoes: TPopupMenu
    Left = 352
    Top = 328
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43326.428019560180000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
    DesignInfo = 17826032
  end
end
