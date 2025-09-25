inherited FrmCadNumeracaoControleComanda: TFrmCadNumeracaoControleComanda
  ClientWidth = 703
  OnClose = FormClose
  ExplicitWidth = 715
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 703
    ExplicitWidth = 699
    inherited pnlControles: TPanel
      Width = 693
      ExplicitWidth = 689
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
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 693
      ExplicitWidth = 689
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 449
        Width = 449
      end
      inherited btnConfigura: TcxButton
        Left = 650
        LookAndFeel.SkinName = ''
        ExplicitLeft = 646
      end
      inherited btnFiltrar: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 606
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 693
      ExplicitWidth = 689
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
      ExplicitWidth = 689
      inherited acttb1: TActionToolBar
        Width = 691
        ExplicitWidth = 687
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 703
    ExplicitWidth = 699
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
