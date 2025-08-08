inherited FrmCadNumeracaoControleComanda: TFrmCadNumeracaoControleComanda
  ClientWidth = 703
  OnClose = FormClose
  ExplicitWidth = 719
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 703
    ExplicitWidth = 703
    inherited pnlControles: TPanel
      Width = 693
      ExplicitWidth = 693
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
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 693
      ExplicitWidth = 693
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 449
        Width = 449
      end
      inherited btnFiltrar: TcxButton
        Left = 529
        LookAndFeel.SkinName = ''
        ExplicitLeft = -16
        ExplicitTop = 79
      end
      inherited btnConfigura: TcxButton
        Left = 611
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 693
      Height = 388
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
    inherited pnlButoon: TPanel
      Width = 693
      ExplicitWidth = 693
    end
    inherited pgbStatus: TcxProgressBar
      Top = 445
      ExplicitHeight = 21
      Width = 693
    end
  end
  inherited pnlTitulo: TPanel
    Width = 703
    ExplicitWidth = 703
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43626.558279479170000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
