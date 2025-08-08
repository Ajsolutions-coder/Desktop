inherited frmCadRegiao: TfrmCadRegiao
  Caption = 'Sistema de Gest'#227'o - Comercial'
  ClientWidth = 714
  OnClose = FormClose
  ExplicitWidth = 730
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 714
    ExplicitWidth = 714
    inherited pnlControles: TPanel
      Width = 704
      ExplicitWidth = 704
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
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnImprimir: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 704
      ExplicitWidth = 704
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 460
        Width = 460
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar: TcxButton
        Left = 540
        LookAndFeel.SkinName = ''
        ExplicitLeft = 45
        ExplicitTop = 70
      end
      inherited btnConfigura: TcxButton
        Left = 622
        LookAndFeel.SkinName = ''
        ExplicitLeft = 661
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 704
      Height = 388
      ExplicitWidth = 704
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMRegiao.dsLISTA_REGIAO
        object cxgrdbclmnCadastroDBTableView1REG_ID: TcxGridDBColumn
          DataBinding.FieldName = 'REG_ID'
        end
        object cxgrdbclmnCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'REG_DESCRICAO'
          Width = 603
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 704
      ExplicitWidth = 704
    end
    inherited pgbStatus: TcxProgressBar
      Top = 445
      ExplicitHeight = 21
      Width = 704
    end
  end
  inherited pnlTitulo: TPanel
    Width = 714
    Caption = 'Cadastro de Regi'#227'o'
    ExplicitWidth = 714
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419336307870000000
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
