inherited FrmCadClienteRede: TFrmCadClienteRede
  Caption = 'Cliente Rede'
  ClientHeight = 441
  ClientWidth = 714
  OnClose = FormClose
  ExplicitWidth = 730
  ExplicitHeight = 480
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 714
    Height = 400
    ExplicitWidth = 714
    ExplicitHeight = 400
    inherited pnlControles: TPanel
      Top = 335
      Width = 704
      ExplicitLeft = 4
      ExplicitTop = 348
      ExplicitWidth = 704
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
      end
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
      Width = 704
      ExplicitWidth = 704
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CODIGO'
          'DESCRICAO')
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 684
        Width = 684
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 609
        Style.IsFontAssigned = True
        ExplicitLeft = 609
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 704
      Height = 252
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
      Top = 308
      Width = 704
      ExplicitTop = 368
      ExplicitWidth = 704
      inherited acttb1: TActionToolBar
        Width = 702
        ExplicitLeft = 4
        ExplicitTop = -7
        ExplicitWidth = 702
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 714
    Caption = 'Cadastro Cliente Rede'
    ExplicitWidth = 714
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43615.629460462980000000
      AssignedFormatValues = []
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
