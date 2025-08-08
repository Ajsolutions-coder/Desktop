inherited FrmCadCostureiro: TFrmCadCostureiro
  Caption = 'Cadastro de Costureiros'
  ClientHeight = 459
  ClientWidth = 627
  OnClose = FormClose
  ExplicitWidth = 643
  ExplicitHeight = 498
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 627
    Height = 459
    ExplicitWidth = 500
    ExplicitHeight = 459
    inherited pnlControles: TPanel
      Top = 394
      Width = 617
      Color = 13565951
      ParentBackground = False
      ExplicitTop = 394
      ExplicitWidth = 490
      inherited btnFiltrar: TBitBtn
        Top = 64
        ExplicitTop = 64
      end
      inherited btnVisualizar: TBitBtn
        Left = 205
        ExplicitLeft = 205
      end
      inherited btnIncluir: TBitBtn
        Left = 3
        ExplicitLeft = 3
      end
      inherited btnAlterar: TBitBtn
        Left = 104
        ExplicitLeft = 104
      end
      inherited btnExcluir: TBitBtn
        Left = 407
        ExplicitLeft = 407
      end
      inherited btnCancelar: TBitBtn
        Top = 64
        ExplicitTop = 64
      end
      inherited btnImprimir: TBitBtn
        Top = 64
        ExplicitTop = 64
      end
      inherited btnSair: TBitBtn
        Left = 508
        ExplicitLeft = 508
      end
      inherited btnOpcoes: TcxButton
        Left = 306
        ExplicitLeft = 306
      end
    end
    inherited pnlFiltro: TPanel
      Top = 5
      Width = 617
      Color = 13565951
      ExplicitTop = 40
      ExplicitWidth = 617
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 246
        Width = 373
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 522
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 395
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Top = 56
      Width = 617
      Height = 338
      ExplicitWidth = 490
      ExplicitHeight = 297
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMCostureiro.dsLISTA_COSTUREIRO
        object cxgrdbclmnCadastroDBTableView1COST_ID: TcxGridDBColumn
          Caption = 'C'#243'digo'
          DataBinding.FieldName = 'COST_ID'
        end
        object cxgrdbclmnCadastroDBTableView1COST_NOME: TcxGridDBColumn
          Caption = 'Nome'
          DataBinding.FieldName = 'COST_NOME'
          Width = 273
        end
        object cxgrdbclmnCadastroDBTableView1COST_LOCAL: TcxGridDBColumn
          Caption = 'Localiza'#231#227'o'
          DataBinding.FieldName = 'COST_LOCAL'
        end
      end
    end
    inherited pnlTitulo: TPanel
      Left = 10
      Top = 455
      Width = 617
      Height = 20
      Align = alNone
      ExplicitLeft = 10
      ExplicitTop = 455
      ExplicitWidth = 617
      ExplicitHeight = 20
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43511.707047118060000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
