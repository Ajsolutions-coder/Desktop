inherited frmCadDevolucaoMotivo: TfrmCadDevolucaoMotivo
  Caption = 'Sistema de Gest'#227'o - Cadastro'
  ClientHeight = 470
  ClientWidth = 1143
  OnClose = FormClose
  ExplicitWidth = 1155
  ExplicitHeight = 508
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1143
    Height = 429
    ExplicitWidth = 1139
    ExplicitHeight = 428
    inherited pnlControles: TPanel
      Top = 364
      Width = 1133
      ExplicitTop = 336
      ExplicitWidth = 1129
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
        Left = 510
        LookAndFeel.SkinName = ''
        ExplicitLeft = 510
      end
      inherited btnCancelar: TcxButton
        Left = 308
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 308
      end
      inherited btnImprimir: TcxButton
        Left = 409
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 409
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1133
      ExplicitWidth = 1129
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O')
        Text = 'DESCRI'#199#195'O'
        ExplicitWidth = 204
        Width = 208
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
        ExplicitLeft = 1026
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 353
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 1090
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1086
      end
      inherited btnFiltrar: TcxButton
        Left = 1050
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1046
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1133
      Height = 286
      ExplicitWidth = 1129
      ExplicitHeight = 285
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMDevolucaoMotivo.dsLISTA_DEVOLUCAO_MOTIVO
        object cxgrdCadastroDBTableView1DEVM_ID: TcxGridDBColumn
          DataBinding.FieldName = 'DEVM_ID'
        end
        object cxgrdCadastroDBTableView1DEVM_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DEVM_DESCRICAO'
          Width = 519
        end
        object cxgrdCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_CODIGO'
          Width = 168
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 337
      Width = 1133
      ExplicitTop = 343
      ExplicitWidth = 1133
      inherited acttb1: TActionToolBar
        Width = 1131
        ExplicitLeft = 15
        ExplicitTop = -5
        ExplicitWidth = 1131
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1143
    Caption = 'Cadastro de Motivo de Devolu'#231#227'o'
    ExplicitWidth = 1139
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42578.326937326390000000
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
