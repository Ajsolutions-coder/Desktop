inherited FrmCadClienteRede: TFrmCadClienteRede
  Caption = 'Cliente Rede'
  ClientHeight = 440
  ClientWidth = 710
  OnClose = FormClose
  ExplicitWidth = 726
  ExplicitHeight = 479
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 710
    Height = 399
    ExplicitWidth = 710
    ExplicitHeight = 399
    inherited pnlControles: TPanel
      Top = 313
      Width = 700
      ExplicitLeft = 4
      ExplicitTop = 348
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
        LookAndFeel.SkinName = ''
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 712
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 700
      ExplicitWidth = 700
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CODIGO'
          'DESCRICAO')
        ExplicitWidth = 216
        Width = 216
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 684
        Width = 684
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 365
        Width = 365
      end
      inherited btnFiltrar: TcxButton
        Left = 536
        LookAndFeel.SkinName = ''
      end
      inherited btnConfigura: TcxButton
        Left = 618
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 700
      Height = 229
      ExplicitWidth = 704
      ExplicitHeight = 252
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMClienteRede.dsLISTA_CLIENTE_REDE
        object cxgrdbclmnCadastroDBTableView1CLIR_ID: TcxGridDBColumn
          Caption = 'C'#211'DIGO'
          DataBinding.FieldName = 'CLIR_ID'
        end
        object cxgrdbclmnCadastroDBTableView1CLIR_DESCRICAO: TcxGridDBColumn
          Caption = 'DESCRI'#199#195'O DA REDE'
          DataBinding.FieldName = 'CLIR_DESCRICAO'
          Width = 598
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 286
      Width = 700
      ExplicitTop = 368
      ExplicitWidth = 704
      inherited acttb1: TActionToolBar
        Width = 702
        ExplicitLeft = 4
        ExplicitTop = -7
        ExplicitWidth = 702
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 373
      ExplicitWidth = 1141
      Width = 700
    end
  end
  inherited pnlTitulo: TPanel
    Width = 710
    Caption = 'Cadastro Cliente Rede'
    ExplicitWidth = 714
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43615.629460462980000000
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
