inherited FrmCadFamilia: TFrmCadFamilia
  Caption = 'Sistema de Gest'#227'o - Ind'#250'strial'
  ClientHeight = 511
  ClientWidth = 634
  OnClose = FormClose
  ExplicitWidth = 650
  ExplicitHeight = 550
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 634
    Height = 511
    inherited pnlControles: TPanel
      Top = 446
      Width = 624
      ExplicitTop = 542
      inherited btnFiltrar: TBitBtn
        Left = 922
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 922
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 8
        Top = 6
        ExplicitLeft = 8
        ExplicitTop = 6
      end
      inherited btnIncluir: TBitBtn
        Left = 109
        Top = 6
        ExplicitLeft = 109
        ExplicitTop = 6
      end
      inherited btnAlterar: TBitBtn
        Left = 210
        Top = 6
        ExplicitLeft = 210
        ExplicitTop = 6
      end
      inherited btnExcluir: TBitBtn
        Left = 311
        Top = 6
        ExplicitLeft = 311
        ExplicitTop = 6
      end
      inherited btnCancelar: TBitBtn
        Left = 922
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 922
        ExplicitTop = 6
      end
      inherited btnImprimir: TBitBtn
        Left = 922
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 922
        ExplicitTop = 6
      end
      inherited btnSair: TBitBtn
        Left = 513
        Top = 6
        ExplicitLeft = 513
        ExplicitTop = 6
      end
      inherited btnOpcoes: TcxButton
        Left = 412
        Top = 6
        ExplicitLeft = 412
        ExplicitTop = 6
      end
    end
    inherited pnlFiltro: TPanel
      Width = 624
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        Width = 380
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 529
        Properties.OnEditValueChanged = chkTodaPartePropertiesEditValueChanged
        Style.IsFontAssigned = True
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 624
      Height = 349
      ExplicitTop = 96
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMFamilia.dsLISTA_FAMILIA
        object cxgrdCadastroDBTableView1FAM_ID: TcxGridDBColumn
          DataBinding.FieldName = 'FAM_ID'
          Width = 68
        end
        object cxgrdCadastroDBTableView1FAM_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'FAM_DESCRICAO'
          Width = 524
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 624
      Caption = 'Cadastro de Fam'#237'lia de Produtos'
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43180.405053032410000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
