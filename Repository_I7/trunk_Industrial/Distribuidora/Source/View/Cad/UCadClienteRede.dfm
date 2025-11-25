inherited FrmCadClienteRede: TFrmCadClienteRede
  Caption = 'Cadastro de Redes'
  ClientHeight = 441
  ClientWidth = 714
  OnClose = FormClose
  ExplicitWidth = 730
  ExplicitHeight = 480
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 714
    Height = 441
    ExplicitWidth = 714
    ExplicitHeight = 441
    inherited pnlControles: TPanel
      Top = 376
      Width = 704
      ExplicitTop = 376
      ExplicitWidth = 704
      inherited btnFiltrar: TBitBtn
        Top = 69
        ExplicitTop = 69
      end
      inherited btnVisualizar: TBitBtn
        Left = 47
        ExplicitLeft = 47
      end
      inherited btnIncluir: TBitBtn
        Left = 148
        ExplicitLeft = 148
      end
      inherited btnAlterar: TBitBtn
        Left = 249
        ExplicitLeft = 249
      end
      inherited btnExcluir: TBitBtn
        Left = 350
        ExplicitLeft = 350
      end
      inherited btnCancelar: TBitBtn
        Top = 68
        ExplicitTop = 68
      end
      inherited btnImprimir: TBitBtn
        Top = 68
        ExplicitTop = 68
      end
      inherited btnSair: TBitBtn
        Left = 552
        ExplicitLeft = 552
      end
      inherited btnOpcoes: TcxButton
        Left = 446
        Top = 6
        ExplicitLeft = 446
        ExplicitTop = 6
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
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 460
        Width = 460
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 609
        Style.IsFontAssigned = True
        ExplicitLeft = 609
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 704
      Height = 279
      ExplicitWidth = 704
      ExplicitHeight = 279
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
    inherited pnlTitulo: TPanel
      Width = 704
      ExplicitWidth = 704
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43615.629460462970000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
