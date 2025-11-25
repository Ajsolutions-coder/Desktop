inherited FrmMovSpedPisCofins: TFrmMovSpedPisCofins
  Caption = 'Sistema de Gest'#227'o - Documentos Fiscais'
  ClientHeight = 561
  ClientWidth = 964
  OnClose = FormClose
  ExplicitWidth = 980
  ExplicitHeight = 600
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 964
    Height = 561
    ExplicitWidth = 964
    ExplicitHeight = 561
    inherited pnlControles: TPanel
      Top = 496
      Width = 954
      ExplicitTop = 496
      ExplicitWidth = 954
      inherited btnFiltrar: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnVisualizar: TBitBtn
        Left = 169
        ExplicitLeft = 169
      end
      inherited btnIncluir: TBitBtn
        Left = 272
        ExplicitLeft = 272
      end
      inherited btnAlterar: TBitBtn
        Left = 375
        ExplicitLeft = 375
      end
      inherited btnExcluir: TBitBtn
        Left = 478
        ExplicitLeft = 478
      end
      inherited btnCancelar: TBitBtn
        Top = 73
        Enabled = False
        Visible = False
        ExplicitTop = 73
      end
      inherited btnImprimir: TBitBtn
        Top = 73
        Enabled = False
        Visible = False
        ExplicitTop = 73
      end
      inherited btnSair: TBitBtn
        Left = 682
        ExplicitLeft = 682
      end
      inherited btnOpcoes: TcxButton
        Left = 581
        ExplicitLeft = 581
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 954
      Height = 394
      ExplicitTop = 46
      ExplicitWidth = 954
      ExplicitHeight = 394
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMSpedPisCofins.dsLISTA_SPED_PIS_COFINS
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'SPPC_ID'
            Column = cxgrdCadastroDBTableView1SPPC_MES
          end>
        object cxgrdCadastroDBTableView1SPPC_MES: TcxGridDBColumn
          DataBinding.FieldName = 'SPPC_MES'
          Width = 102
        end
        object cxgrdCadastroDBTableView1SPPC_ANO: TcxGridDBColumn
          DataBinding.FieldName = 'SPPC_ANO'
          Width = 64
        end
        object cxgrdCadastroDBTableView1SPPC_DT_GERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'SPPC_DT_GERACAO'
          Width = 70
        end
        object cxgrdCadastroDBTableView1SPPC_DT_LANCAMENTO: TcxGridDBColumn
          Caption = 'Data Hora Lan'#231'amento'
          DataBinding.FieldName = 'SPPC_DT_LANCAMENTO'
          Width = 127
        end
        object cxgrdCadastroDBTableView1SPPC_DT_INICIO: TcxGridDBColumn
          DataBinding.FieldName = 'SPPC_DT_INICIO'
          Width = 64
        end
        object cxgrdCadastroDBTableView1SPPC_DT_FIM: TcxGridDBColumn
          DataBinding.FieldName = 'SPPC_DT_FIM'
          Width = 64
        end
        object cxgrdCadastroDBTableView1SPPC_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'SPPC_USUARIO'
          Width = 64
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 361
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 954
      Caption = 'Movimenta'#231#227'o Sped PIS COFINS'
      ExplicitWidth = 954
    end
    inherited pnlLegenda: TPanel
      Top = 440
      Width = 954
      ExplicitTop = 440
      ExplicitWidth = 954
      inherited grpLegenda: TGroupBox
        Width = 944
        ExplicitWidth = 944
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.622879756940000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
