inherited frmCadDevolucaoMotivo: TfrmCadDevolucaoMotivo
  Caption = 'Sistema de Gest'#227'o - Cadastro'
  ClientHeight = 471
  OnClose = FormClose
  ExplicitWidth = 1064
  ExplicitHeight = 500
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 471
    ExplicitHeight = 471
    inherited pnlControles: TPanel
      Top = 379
      ExplicitTop = 406
      ExplicitWidth = 1048
      inherited btnFiltrar: TBitBtn
        Left = 494
        Top = 70
        ExplicitLeft = 494
        ExplicitTop = 70
      end
      inherited btnOpcoes: TcxButton
        Left = 625
        ExplicitLeft = 625
      end
      inherited btnVisualizar: TcxButton
        Left = 221
        LookAndFeel.SkinName = ''
        ExplicitLeft = 221
      end
      inherited btnIncluir: TcxButton
        Left = 322
        LookAndFeel.SkinName = ''
        ExplicitLeft = 322
      end
      inherited btnAlterar: TcxButton
        Left = 423
        LookAndFeel.SkinName = ''
        ExplicitLeft = 423
      end
      inherited btnExcluir: TcxButton
        Left = 524
        LookAndFeel.SkinName = ''
        ExplicitLeft = 524
      end
      inherited btnCancelar: TcxButton
        Top = 70
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitTop = 70
      end
      inherited btnImprimir: TcxButton
        Left = 494
        Top = 70
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 494
        ExplicitTop = 70
      end
      inherited btnSair: TcxButton
        Left = 726
        LookAndFeel.SkinName = ''
        ExplicitLeft = 726
      end
    end
    inherited pnlFiltro: TPanel
      ExplicitTop = 5
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O')
        Text = 'DESCRI'#199#195'O'
      end
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 953
      end
      inherited edtPesquisa: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar1: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 323
      ExplicitHeight = 309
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
      Top = 439
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42578.326937326390000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
