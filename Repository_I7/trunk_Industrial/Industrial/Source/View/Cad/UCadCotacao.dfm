inherited FrmCadCotacao: TFrmCadCotacao
  Caption = 'Sistema de Gest'#227'o Industrial'
  ClientHeight = 611
  ClientWidth = 734
  OnClose = FormClose
  ExplicitWidth = 750
  ExplicitHeight = 650
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 734
    Height = 611
    inherited pnlControles: TPanel
      Top = 546
      Width = 724
      inherited btnFiltrar: TBitBtn
        Left = 866
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 866
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 4
        ExplicitLeft = 4
      end
      inherited btnIncluir: TBitBtn
        Left = 105
        ExplicitLeft = 105
      end
      inherited btnAlterar: TBitBtn
        Left = 206
        ExplicitLeft = 206
      end
      inherited btnExcluir: TBitBtn
        Left = 307
        ExplicitLeft = 307
      end
      inherited btnCancelar: TBitBtn
        Left = 866
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 866
        ExplicitTop = 6
      end
      inherited btnImprimir: TBitBtn
        Left = 408
        ExplicitLeft = 408
      end
      inherited btnSair: TBitBtn
        Left = 610
        ExplicitLeft = 610
      end
      inherited btnOpcoes: TcxButton
        Left = 509
        ExplicitLeft = 509
      end
    end
    inherited pnlFiltro: TPanel
      Width = 724
      inherited cbbFiltro: TcxComboBox
        Left = 16
        Top = 24
        Properties.Items.Strings = (
          'DATA'
          'C'#211'DIGO')
        Text = 'DATA'
        ExplicitLeft = 16
        ExplicitTop = 24
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        Width = 480
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 629
        Style.IsFontAssigned = True
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 724
      Height = 449
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMCotacao.dsLISTA_COTACAO
        object cxgrdCadastroDBTableView1CTC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'CTC_ID'
          Width = 72
        end
        object cxgrdCadastroDBTableView1CTC_DATA: TcxGridDBColumn
          DataBinding.FieldName = 'CTC_DATA'
          Width = 95
        end
        object cxgrdCadastroDBTableView1CTC_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'CTC_VALOR'
          Styles.Content = cxstylCor3
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 724
      Caption = 'Cadastro de Cota'#231#227'o Dollar'
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43521.412164965280000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
