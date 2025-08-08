inherited frmMovInventarioTekSystem: TfrmMovInventarioTekSystem
  Caption = 'Sistema de Gest'#227'o - Documentos Fiscais'
  ClientHeight = 611
  ClientWidth = 1084
  OnClose = FormClose
  ExplicitWidth = 1100
  ExplicitHeight = 650
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1084
    Height = 570
    ExplicitWidth = 1084
    ExplicitHeight = 570
    inherited pnlControles: TPanel
      Top = 505
      Width = 1074
      ExplicitTop = 505
      ExplicitWidth = 1074
      inherited btnFiltrar: TBitBtn
        Top = 60
        Enabled = False
        Visible = False
        ExplicitTop = 60
      end
      inherited btnVisualizar: TBitBtn
        Left = 333
        ExplicitLeft = 333
      end
      inherited btnIncluir: TBitBtn
        Left = 436
        ExplicitLeft = 436
      end
      inherited btnAlterar: TBitBtn
        Top = 60
        Enabled = False
        Visible = False
        ExplicitTop = 60
      end
      inherited btnExcluir: TBitBtn
        Top = 60
        Enabled = False
        Visible = False
        ExplicitTop = 60
      end
      inherited btnCancelar: TBitBtn
        Top = 60
        Enabled = False
        Visible = False
        ExplicitTop = 60
      end
      inherited btnImprimir: TBitBtn
        Top = 60
        Enabled = False
        Visible = False
        ExplicitTop = 60
      end
      inherited btnSair: TBitBtn
        Left = 640
        ExplicitLeft = 640
      end
      inherited btnOpcoes: TcxButton
        Left = 539
        ExplicitLeft = 539
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1074
      Height = 444
      ExplicitWidth = 1074
      ExplicitHeight = 444
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMInventarioTekSystem.dsLISTA_INVENTARIO_TK
        object cxgrdbclmnCadastroDBTableView1ETS_ID: TcxGridDBColumn
          DataBinding.FieldName = 'ETS_ID'
        end
        object cxgrdbclmnCadastroDBTableView1ETS_DATA_INICIAL: TcxGridDBColumn
          Caption = 'Data do Estoque'
          DataBinding.FieldName = 'ETS_DATA_INICIAL'
          Width = 101
        end
        object cxgrdCadastroDBTableView1ETS_TIPO: TcxGridDBColumn
          Caption = 'Tipo Produto'
          DataBinding.FieldName = 'ETS_TIPO'
          Width = 102
        end
        object cxgrdbclmnCadastroDBTableView1ETS_DATA_GERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'ETS_DATA_GERACAO'
          Width = 110
        end
        object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 148
        end
        object cxgrdbclmnCadastroDBTableView1ETS_CAMINHO: TcxGridDBColumn
          DataBinding.FieldName = 'ETS_CAMINHO'
          Width = 512
        end
      end
    end
    inherited pnlLegenda: TPanel
      Top = 449
      Width = 1074
      ExplicitTop = 449
      ExplicitWidth = 1074
      inherited grpLegenda: TGroupBox
        Width = 1064
        ExplicitWidth = 1064
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1084
    Caption = 'Movimento de Exporta'#231#227'o de Arquivos de Invent'#225'rio'
    ExplicitWidth = 1084
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.439908275460000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
