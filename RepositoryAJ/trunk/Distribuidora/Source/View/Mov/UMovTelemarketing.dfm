inherited FrmMovTelemarketing: TFrmMovTelemarketing
  Caption = 'Manuten'#231#227'o de Telemarketing'
  ClientWidth = 1149
  OnClose = FormClose
  ExplicitWidth = 1161
  ExplicitHeight = 542
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1149
    ExplicitWidth = 1145
    inherited pnlControles: TPanel
      Top = 398
      Width = 1139
      ExplicitWidth = 1139
      inherited btnFiltrar: TBitBtn
        Left = 103
        OnClick = btnFiltrarClick
        ExplicitLeft = 103
      end
      inherited btnVisualizar: TBitBtn
        Left = 206
        ExplicitLeft = 206
      end
      inherited btnIncluir: TBitBtn
        Left = 309
        ExplicitLeft = 309
      end
      inherited btnAlterar: TBitBtn
        Left = 412
        ExplicitLeft = 412
      end
      inherited btnExcluir: TBitBtn
        Left = 515
        ExplicitLeft = 515
      end
      inherited btnCancelar: TBitBtn
        Left = 618
        ExplicitLeft = 618
      end
      inherited btnImprimir: TBitBtn
        Left = 721
        ExplicitLeft = 721
      end
      inherited btnSair: TBitBtn
        Left = 925
        ExplicitLeft = 925
      end
      inherited btnOpcoes: TcxButton
        Left = 824
        ExplicitLeft = 824
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1139
      Height = 337
      ExplicitWidth = 1139
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMTelemarketing.dsLISTA_TELEMARKETING
        object cxgrdbclmnCadastroDBTableView1TMK_ID: TcxGridDBColumn
          Caption = 'N'#218'MERO'
          DataBinding.FieldName = 'TMK_ID'
        end
        object cxgrdbclmnCadastroDBTableView1TMK_EMISSAO: TcxGridDBColumn
          Caption = 'EMISS'#195'O'
          DataBinding.FieldName = 'TMK_EMISSAO'
          Width = 84
        end
        object cxgrdbclmnCadastroDBTableView1TMK_HORA: TcxGridDBColumn
          Caption = 'HORA'
          DataBinding.FieldName = 'TMK_HORA'
        end
        object cxgrdbclmnCadastroDBTableView1TMK_CLIENTE: TcxGridDBColumn
          Caption = 'CLIENTE'
          DataBinding.FieldName = 'TMK_CLIENTE'
        end
        object cxgrdbclmnCadastroDBTableView1CLI_FANTASIA_APELIDO: TcxGridDBColumn
          Caption = 'FANTASIA'
          DataBinding.FieldName = 'CLI_FANTASIA_APELIDO'
          Width = 231
        end
        object cxgrdbclmnCadastroDBTableView1TMK_OBSERVACAO: TcxGridDBColumn
          Caption = 'OBS'
          DataBinding.FieldName = 'TMK_OBSERVACAO'
          Width = 300
        end
        object cxgrdbclmnCadastroDBTableView1TMK_MENSAGEM_ALERTA: TcxGridDBColumn
          Caption = 'ALERTA'
          DataBinding.FieldName = 'TMK_MENSAGEM_ALERTA'
          Width = 300
        end
      end
    end
    inherited pnlLegenda: TPanel
      Top = 342
      Width = 1139
      ExplicitWidth = 1139
      inherited grpLegenda: TGroupBox
        Width = 1129
        ExplicitWidth = 1125
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1149
    ExplicitWidth = 1145
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43620.430244201390000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
