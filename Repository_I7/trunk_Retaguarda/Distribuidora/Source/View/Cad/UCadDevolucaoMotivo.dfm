inherited frmCadDevolucaoMotivo: TfrmCadDevolucaoMotivo
  Caption = 'Sistema de Gest'#227'o - Cadastro'
  ClientHeight = 471
  OnClose = FormClose
  ExplicitHeight = 510
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 430
    ExplicitHeight = 430
    inherited pnlControles: TPanel
      Top = 338
      ExplicitTop = 338
      inherited btnFiltrar: TBitBtn
        Left = 494
        Top = 70
        ExplicitLeft = 494
        ExplicitTop = 70
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 308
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
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O')
        Text = 'DESCRI'#199#195'O'
      end
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 282
      ExplicitHeight = 282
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
      Top = 398
    end
  end
  inherited pnlTitulo: TPanel
    Caption = 'Cadastro de Motivo de Devolu'#231#227'o'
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
  inherited tmrPesquisa: TTimer
    OnTimer = nil
  end
end
