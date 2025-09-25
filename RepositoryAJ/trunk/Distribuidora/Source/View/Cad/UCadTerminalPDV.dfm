inherited FrmCadTerminalPDV: TFrmCadTerminalPDV
  Caption = 'Terminais PDV'
  OnClose = FormClose
  TextHeight = 13
  inherited pnlDados: TPanel
    ExplicitWidth = 1151
    inherited pnlControles: TPanel
      ExplicitTop = 485
      ExplicitWidth = 1141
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
        LookAndFeel.SkinName = ''
      end
      inherited btnImprimir: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1055
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 973
      end
    end
    inherited cxgrdCadastro: TcxGrid
      ExplicitWidth = 1141
      ExplicitHeight = 407
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMTerminalPDV.dsLISTA_TERMINAL_PDV
        object cxgrdCadastroDBTableView1TPDV_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TPDV_ID'
          Width = 67
        end
        object cxgrdCadastroDBTableView1TPDV_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'TPDV_NOME'
          Width = 222
        end
        object cxgrdCadastroDBTableView1TPDV_IP: TcxGridDBColumn
          DataBinding.FieldName = 'TPDV_IP'
          Width = 178
        end
        object cxgrdCadastroDBTableView1TPDV_CAMINHO: TcxGridDBColumn
          DataBinding.FieldName = 'TPDV_CAMINHO'
          Width = 254
        end
      end
    end
    inherited pnlButoon: TPanel
      ExplicitTop = 458
      ExplicitWidth = 1141
    end
  end
  inherited pnlTitulo: TPanel
    Caption = 'Cadastro de Terminais PDV'
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419362835650000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
