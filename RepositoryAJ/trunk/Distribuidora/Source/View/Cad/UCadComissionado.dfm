inherited FrmCadComissionado: TFrmCadComissionado
  Caption = ' Comissionados'
  ClientWidth = 1147
  OnClose = FormClose
  ExplicitWidth = 1163
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1147
    ExplicitWidth = 1147
    inherited pnlControles: TPanel
      Width = 1137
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
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 812
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1137
      ExplicitWidth = 1137
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 216
        Width = 216
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 365
        Width = 365
      end
      inherited btnFiltrar: TcxButton
        Left = 973
        LookAndFeel.SkinName = ''
      end
      inherited btnConfigura: TcxButton
        Left = 1055
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1137
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMComissionado.dsLISTA_COMISSIONADO
        object cxgrdCadastroDBTableView1COM_ID: TcxGridDBColumn
          DataBinding.FieldName = 'COM_ID'
          Width = 111
        end
        object cxgrdCadastroDBTableView1COM_NOME_DESC: TcxGridDBColumn
          DataBinding.FieldName = 'COM_NOME_DESC'
          Width = 612
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 1137
    end
    inherited pgbStatus: TcxProgressBar
      ExplicitWidth = 1141
      Width = 1137
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1147
    Caption = 'Cadastro de Comissionados'
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42366.360745381940000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited tmrPesquisa: TTimer
    OnTimer = nil
  end
end
