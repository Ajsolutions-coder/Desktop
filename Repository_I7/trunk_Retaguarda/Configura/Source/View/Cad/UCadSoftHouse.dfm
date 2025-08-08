inherited frmCadSoftHouse: TfrmCadSoftHouse
  Caption = 'Configura'#231#227'o de ECF - Cadastros.'
  ClientHeight = 391
  ClientWidth = 714
  OnClose = FormClose
  ExplicitWidth = 720
  ExplicitHeight = 420
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 714
    Height = 391
    ExplicitLeft = -160
    ExplicitTop = -8
    ExplicitWidth = 714
    ExplicitHeight = 391
    inherited pnlControles: TPanel
      Top = 326
      Width = 704
      ExplicitTop = 326
      ExplicitWidth = 704
      inherited btnFiltrar: TBitBtn
        Top = 74
        Enabled = False
        Visible = False
        ExplicitTop = 74
      end
      inherited btnVisualizar: TBitBtn
        Left = 50
        ExplicitLeft = 50
      end
      inherited btnIncluir: TBitBtn
        Left = 151
        ExplicitLeft = 151
      end
      inherited btnAlterar: TBitBtn
        Left = 252
        ExplicitLeft = 252
      end
      inherited btnExcluir: TBitBtn
        Left = 353
        ExplicitLeft = 353
      end
      inherited btnCancelar: TBitBtn
        Top = 74
        Enabled = False
        Visible = False
        ExplicitTop = 74
      end
      inherited btnImprimir: TBitBtn
        Top = 74
        Enabled = False
        Visible = False
        ExplicitTop = 74
      end
      inherited btnSair: TBitBtn
        Left = 555
        ExplicitLeft = 555
      end
      inherited btnOpcoes: TcxButton
        Left = 454
        ExplicitLeft = 454
      end
    end
    inherited pnlFiltro: TPanel
      Width = 704
      ExplicitWidth = 704
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'RAZ'#195'O SOCIAL'
          'C'#211'DIGO')
        Text = 'RAZ'#195'O SOCIAL'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 460
        Width = 460
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 609
        State = cbsChecked
        Style.IsFontAssigned = True
        ExplicitLeft = 609
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 704
      Height = 229
      ExplicitWidth = 704
      ExplicitHeight = 229
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMSoftHouse.dsLISTA_SOFTHOUSE
        object cxgrdbclmnCadastroDBTableView1SFT_ID: TcxGridDBColumn
          DataBinding.FieldName = 'SFT_ID'
        end
        object cxgrdbclmnCadastroDBTableView1SFT_RAZAO_SOCIAL: TcxGridDBColumn
          DataBinding.FieldName = 'SFT_RAZAO_SOCIAL'
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 704
      Caption = 'Cadastro de Soft House'
      ExplicitWidth = 704
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42832.667219201390000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
