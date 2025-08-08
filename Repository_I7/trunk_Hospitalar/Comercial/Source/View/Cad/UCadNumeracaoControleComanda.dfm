inherited FrmCadNumeracaoControleComanda: TFrmCadNumeracaoControleComanda
  Caption = 'Manuten'#231#227'o Numeracao Controle Comanda'
  ClientWidth = 703
  OnClose = FormClose
  ExplicitWidth = 719
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 703
    ExplicitWidth = 703
    inherited pnlControles: TPanel
      Width = 693
      ExplicitWidth = 693
      inherited btnFiltrar: TBitBtn
        Left = -16
        Top = 79
        ExplicitLeft = -16
        ExplicitTop = 79
      end
      inherited btnVisualizar: TBitBtn
        Left = 47
        ExplicitLeft = 47
      end
      inherited btnIncluir: TBitBtn
        Left = 147
        ExplicitLeft = 147
      end
      inherited btnAlterar: TBitBtn
        Left = 247
        ExplicitLeft = 247
      end
      inherited btnExcluir: TBitBtn
        Left = 347
        ExplicitLeft = 347
      end
      inherited btnCancelar: TBitBtn
        Top = 78
        ExplicitTop = 78
      end
      inherited btnImprimir: TBitBtn
        Top = 78
        ExplicitTop = 78
      end
      inherited btnSair: TBitBtn
        Left = 547
        ExplicitLeft = 547
      end
      inherited btnOpcoes: TcxButton
        Left = 447
        ExplicitLeft = 447
      end
    end
    inherited pnlFiltro: TPanel
      Width = 693
      ExplicitWidth = 693
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 449
        Width = 449
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 598
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 598
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 693
      ExplicitWidth = 693
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMNumeracaoControleComanda.dsLISTA_NUMERACAO_CONTROLE_COMANDA
        object cxgrdbclmnCadastroDBTableView1NCC_ID: TcxGridDBColumn
          Caption = 'N'#250'mero'
          DataBinding.FieldName = 'NCC_ID'
        end
        object cxgrdbclmnCadastroDBTableView1NCC_EMISSAO: TcxGridDBColumn
          Caption = 'Emiss'#227'o'
          DataBinding.FieldName = 'NCC_EMISSAO'
          Width = 114
        end
        object cxgrdbclmnCadastroDBTableView1NCC_VALOR_UM_INI: TcxGridDBColumn
          Caption = 'Bloco 01 /  01'
          DataBinding.FieldName = 'NCC_VALOR_UM_INI'
          Width = 122
        end
        object cxgrdbclmnCadastroDBTableView1NCC_VALOR_UM_FIM: TcxGridDBColumn
          Caption = 'Bloco 01 / 02'
          DataBinding.FieldName = 'NCC_VALOR_UM_FIM'
          Width = 122
        end
        object cxgrdbclmnCadastroDBTableView1NCC_VALOR_DOIS_INI: TcxGridDBColumn
          Caption = 'Bloco 02 / 01'
          DataBinding.FieldName = 'NCC_VALOR_DOIS_INI'
          Width = 122
        end
        object cxgrdbclmnCadastroDBTableView1NCC_VALOR_DOIS_FIM: TcxGridDBColumn
          Caption = 'Bloco 02 / 02'
          DataBinding.FieldName = 'NCC_VALOR_DOIS_FIM'
          Width = 122
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 693
      ExplicitWidth = 693
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43626.558279479170000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
