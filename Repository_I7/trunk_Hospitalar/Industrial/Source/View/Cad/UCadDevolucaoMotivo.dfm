inherited frmCadDevolucaoMotivo: TfrmCadDevolucaoMotivo
  Caption = 'Sistema de Gest'#227'o - Cadastro'
  ClientHeight = 471
  ClientWidth = 784
  OnClose = FormClose
  ExplicitWidth = 800
  ExplicitHeight = 510
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 784
    Height = 471
    ExplicitHeight = 471
    inherited pnlControles: TPanel
      Top = 406
      Width = 774
      ExplicitTop = 406
      inherited btnFiltrar: TBitBtn
        Left = 494
        Top = 70
        Enabled = False
        Visible = False
        ExplicitLeft = 494
        ExplicitTop = 70
      end
      inherited btnVisualizar: TBitBtn
        Left = 85
        ExplicitLeft = 85
      end
      inherited btnIncluir: TBitBtn
        Left = 186
        ExplicitLeft = 186
      end
      inherited btnAlterar: TBitBtn
        Left = 287
        ExplicitLeft = 287
      end
      inherited btnExcluir: TBitBtn
        Left = 388
        ExplicitLeft = 388
      end
      inherited btnCancelar: TBitBtn
        Top = 70
        Enabled = False
        Visible = False
        ExplicitTop = 70
      end
      inherited btnImprimir: TBitBtn
        Left = 494
        Top = 70
        Enabled = False
        Visible = False
        ExplicitLeft = 494
        ExplicitTop = 70
      end
      inherited btnSair: TBitBtn
        Left = 590
        ExplicitLeft = 590
      end
      inherited btnOpcoes: TcxButton
        Left = 489
        ExplicitLeft = 489
      end
    end
    inherited pnlFiltro: TPanel
      Width = 774
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        Width = 530
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 679
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 774
      Height = 309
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
    inherited pnlTitulo: TPanel
      Width = 774
      Caption = 'Cadastro de Motivo de Devolu'#231#227'o'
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
