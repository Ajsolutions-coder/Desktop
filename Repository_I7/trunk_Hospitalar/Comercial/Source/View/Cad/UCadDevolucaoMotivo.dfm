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
      Top = 406
      ExplicitTop = 406
      ExplicitWidth = 1048
      inherited btnFiltrar: TBitBtn
        Left = 494
        Top = 70
        Enabled = False
        Visible = False
        ExplicitLeft = 494
        ExplicitTop = 70
      end
      inherited btnVisualizar: TBitBtn
        Left = 221
        ExplicitLeft = 221
      end
      inherited btnIncluir: TBitBtn
        Left = 322
        ExplicitLeft = 322
      end
      inherited btnAlterar: TBitBtn
        Left = 423
        ExplicitLeft = 423
      end
      inherited btnExcluir: TBitBtn
        Left = 524
        ExplicitLeft = 524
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
        Left = 726
        ExplicitLeft = 726
      end
      inherited btnOpcoes: TcxButton
        Left = 625
        ExplicitLeft = 625
      end
    end
    inherited pnlFiltro: TPanel
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
      end
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 953
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 309
      ExplicitTop = 97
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
      Caption = 'Cadastro de Motivo de Devolu'#231#227'o'
      ExplicitWidth = 1048
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42578.326937326390000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
