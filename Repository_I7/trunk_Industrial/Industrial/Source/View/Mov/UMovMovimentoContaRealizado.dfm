inherited FrmMovMovimentoContaRealizado: TFrmMovMovimentoContaRealizado
  Caption = 'Sistema de Gest'#227'o Ind'#250'strial'
  ClientWidth = 1137
  OnClose = FormClose
  ExplicitWidth = 1153
  ExplicitHeight = 545
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1137
    inherited pnlControles: TPanel
      Width = 1127
      inherited btnFiltrar: TBitBtn
        OnClick = btnFiltrarClick
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1127
      ExplicitTop = 42
      ExplicitWidth = 1127
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMMovContaRealizado.dsLISTA_MOVIMENTO_CONTA_REALIZADO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'MOVR_SEQUENCIA'
            Column = cxgrdCadastroDBTableView1MOVR_SEQUENCIA
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'VALOR'
            Column = cxgrdCadastroDBTableView1VALOR
          end>
        object cxgrdCadastroDBTableView1MOVR_MOVIMENTO_CONTA: TcxGridDBColumn
          DataBinding.FieldName = 'MOVR_MOVIMENTO_CONTA'
        end
        object cxgrdCadastroDBTableView1MOVR_SEQUENCIA: TcxGridDBColumn
          DataBinding.FieldName = 'MOVR_SEQUENCIA'
        end
        object cxgrdCadastroDBTableView1MOVR_DT_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'MOVR_DT_EMISSAO'
          Width = 87
        end
        object cxgrdCadastroDBTableView1MOVR_TIPO_MOV: TcxGridDBColumn
          DataBinding.FieldName = 'MOVR_TIPO_MOV'
          Width = 90
        end
        object cxgrdCadastroDBTableView1VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'VALOR'
        end
        object cxgrdCadastroDBTableView1MOVR_PLANO_CONTAS: TcxGridDBColumn
          DataBinding.FieldName = 'MOVR_PLANO_CONTAS'
          Width = 73
        end
        object cxgrdCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_CODIGO'
          Visible = False
          Width = 86
        end
        object cxgrdCadastroDBTableView1PLC_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_DESCRICAO'
          Width = 208
        end
        object cxgrdCadastroDBTableView1MOVR_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'MOVR_DT_LANCAMENTO'
          Visible = False
          Width = 141
        end
        object cxgrdCadastroDBTableView1MOVR_ORIGEM: TcxGridDBColumn
          DataBinding.FieldName = 'MOVR_ORIGEM'
          Width = 102
        end
        object cxgrdCadastroDBTableView1MOVR_ID_ORIGEM: TcxGridDBColumn
          DataBinding.FieldName = 'MOVR_ID_ORIGEM'
          Width = 75
        end
        object cxgrdCadastroDBTableView1MOVR_DOC_ORIGEM: TcxGridDBColumn
          DataBinding.FieldName = 'MOVR_DOC_ORIGEM'
          Width = 86
        end
        object cxgrdCadastroDBTableView1MOVR_DOC_ID_ORIGEM: TcxGridDBColumn
          DataBinding.FieldName = 'MOVR_DOC_ID_ORIGEM'
          Width = 68
        end
        object cxgrdCadastroDBTableView1DOCUMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'DOCUMENTO'
          Width = 103
        end
        object cxgrdCadastroDBTableView1COD_PESSOA: TcxGridDBColumn
          DataBinding.FieldName = 'COD_PESSOA'
          Width = 81
        end
        object cxgrdCadastroDBTableView1RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'RSOCIAL_NOME'
          Width = 201
        end
        object cxgrdCadastroDBTableView1DT_VENCIMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'DT_VENCIMENTO'
          Visible = False
          Width = 97
        end
        object cxgrdCadastroDBTableView1DT_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'DT_EMISSAO'
          Visible = False
          Width = 84
        end
        object cxgrdCadastroDBTableView1MCR_SISTEMA: TcxGridDBColumn
          DataBinding.FieldName = 'MCR_SISTEMA'
          Width = 42
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 1127
      Caption = 'Movimentos Contas Realizados'
    end
    inherited pnlLegenda: TPanel
      Width = 1127
      inherited grpLegenda: TGroupBox
        Width = 1117
        Visible = False
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43227.450815381950000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
