inherited frmMovExportacaoTekSystem: TfrmMovExportacaoTekSystem
  Caption = 'Sistema de Gest'#227'o - Documentos Fiscais'
  ClientHeight = 611
  ClientWidth = 1084
  ExplicitTop = -110
  ExplicitWidth = 1100
  ExplicitHeight = 650
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1084
    Height = 611
    ExplicitWidth = 1084
    ExplicitHeight = 611
    inherited pnlControles: TPanel
      Top = 546
      Width = 1074
      ExplicitTop = 546
      ExplicitWidth = 1074
      inherited btnFiltrar: TBitBtn
        Left = 108
        Top = 71
        Enabled = False
        Visible = False
        ExplicitLeft = 108
        ExplicitTop = 71
      end
      inherited btnVisualizar: TBitBtn
        Left = 333
        ExplicitLeft = 333
      end
      inherited btnIncluir: TBitBtn
        Left = 436
        Caption = 'Exportar [F2]'
        ExplicitLeft = 436
      end
      inherited btnAlterar: TBitBtn
        Left = 116
        Top = 62
        Enabled = False
        Visible = False
        ExplicitLeft = 116
        ExplicitTop = 62
      end
      inherited btnExcluir: TBitBtn
        Left = 108
        Top = 61
        Enabled = False
        Visible = False
        ExplicitLeft = 108
        ExplicitTop = 61
      end
      inherited btnCancelar: TBitBtn
        Left = 640
        Top = 80
        Enabled = False
        Visible = False
        ExplicitLeft = 640
        ExplicitTop = 80
      end
      inherited btnImprimir: TBitBtn
        Top = 71
        Enabled = False
        Visible = False
        ExplicitTop = 71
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
      ExplicitTop = 46
      ExplicitWidth = 1074
      ExplicitHeight = 444
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMExportacaoTekSystem.dsLISTA_EXPORTACAO
        object cxgrdbclmnCadastroDBTableView1ETS_ID: TcxGridDBColumn
          DataBinding.FieldName = 'ETS_ID'
        end
        object cxgrdbclmnCadastroDBTableView1ETS_DATA_INICIAL: TcxGridDBColumn
          DataBinding.FieldName = 'ETS_DATA_INICIAL'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object cxgrdbclmnCadastroDBTableView1ETS_DATA_FINAL: TcxGridDBColumn
          DataBinding.FieldName = 'ETS_DATA_FINAL'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object cxgrdbclmnCadastroDBTableView1ETS_DATA_GERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'ETS_DATA_GERACAO'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 110
        end
        object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 148
        end
        object cxgrdbclmnCadastroDBTableView1ETS_CAMINHO: TcxGridDBColumn
          DataBinding.FieldName = 'ETS_CAMINHO'
          Width = 536
        end
        object cxgrdbclmnCadastroDBTableView1ETS_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'ETS_USUARIO'
          Visible = False
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 1074
      Caption = 'Movimento de Exporta'#231#227'o de Arquivos Notas Fiscais'
      ExplicitWidth = 1074
    end
    inherited pnlLegenda: TPanel
      Top = 490
      Width = 1074
      ExplicitTop = 490
      ExplicitWidth = 1074
      inherited grpLegenda: TGroupBox
        Width = 1064
        ExplicitWidth = 1064
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.439856018520000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
