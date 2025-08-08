inherited FrmMovCascalhoMovimento: TFrmMovCascalhoMovimento
  Caption = 'Movimenta'#231#227'o de Cascalho'
  ClientHeight = 494
  OnClose = FormClose
  ExplicitWidth = 970
  ExplicitHeight = 533
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 494
    ExplicitHeight = 494
    inherited pnlControles: TPanel
      Top = 429
      ExplicitTop = 429
      inherited btnFiltrar: TBitBtn
        Left = 65
        ExplicitLeft = 65
      end
      inherited btnVisualizar: TBitBtn
        Left = 167
        ExplicitLeft = 167
      end
      inherited btnIncluir: TBitBtn
        Left = 269
        ExplicitLeft = 269
      end
      inherited btnAlterar: TBitBtn
        Left = 371
        ExplicitLeft = 371
      end
      inherited btnExcluir: TBitBtn
        Top = 75
        Enabled = False
        Visible = False
        ExplicitTop = 75
      end
      inherited btnCancelar: TBitBtn
        Left = 473
        ExplicitLeft = 473
      end
      inherited btnImprimir: TBitBtn
        Left = 575
        ExplicitLeft = 575
      end
      inherited btnSair: TBitBtn
        Left = 777
        ExplicitLeft = 777
      end
      inherited btnOpcoes: TcxButton
        Left = 677
        ExplicitLeft = 677
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 327
      ExplicitHeight = 327
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMCascalhoMovimento.dsLISTA_CASCALHOMovimento
        object cxgrdCadastroDBTableView1CASMOV_ID: TcxGridDBColumn
          Caption = 'C'#243'digo'
          DataBinding.FieldName = 'CASMOV_ID'
          Width = 48
        end
        object cxgrdCadastroDBTableView1CASMOV_NUMERO_CONTROLE: TcxGridDBColumn
          Caption = 'N'#186' Ctrl'
          DataBinding.FieldName = 'CASMOV_NUMERO_CONTROLE'
          Width = 48
        end
        object cxgrdCadastroDBTableView1CASMOV_EMISSAO: TcxGridDBColumn
          Caption = 'Emiss'#227'o'
          DataBinding.FieldName = 'CASMOV_EMISSAO'
          Width = 88
        end
        object cxgrdCadastroDBTableView1CASMOV_CLIENTE: TcxGridDBColumn
          Caption = 'Cliente'
          DataBinding.FieldName = 'CASMOV_CLIENTE'
          Width = 48
        end
        object cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
          Caption = 'Descri'#231#227'o Cliente'
          DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
          Width = 320
        end
        object cxgrdCadastroDBTableView1CASMOV_OBRA: TcxGridDBColumn
          Caption = 'Obra'
          DataBinding.FieldName = 'CASMOV_OBRA'
          Width = 35
        end
        object cxgrdCadastroDBTableView1OBR_ENDERECO: TcxGridDBColumn
          Caption = 'Descri'#231#227'o da Obra'
          DataBinding.FieldName = 'OBR_ENDERECO'
          Width = 320
        end
      end
    end
    inherited pnlLegenda: TPanel
      Top = 373
      ExplicitTop = 373
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43463.399891423610000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
