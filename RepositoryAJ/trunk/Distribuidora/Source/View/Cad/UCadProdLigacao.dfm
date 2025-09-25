inherited FrmCadProdLigacao: TFrmCadProdLigacao
  ClientWidth = 649
  OnClose = FormClose
  ExplicitWidth = 661
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 649
    ExplicitWidth = 649
    inherited pnlControles: TPanel
      Width = 639
      ExplicitWidth = 639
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
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnImprimir: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 639
      ExplicitWidth = 635
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'Descri'#231#227'o'
          'C'#243'digo'
          'Pre'#231'o Venda')
        Text = 'Descri'#231#227'o'
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 401
        Width = 401
      end
      inherited btnConfigura: TcxButton
        Left = 596
        LookAndFeel.SkinName = ''
        ExplicitLeft = 557
      end
      inherited btnFiltrar: TcxButton
        Left = 556
        LookAndFeel.SkinName = ''
        ExplicitLeft = 475
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 639
      ExplicitWidth = 639
      ExplicitHeight = 407
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMProdLigacao.dsLISTA_LIGACAO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'PLIG_ID'
            Column = cxgrdCadastroDBTableView1PLIG_ID
          end>
        object cxgrdCadastroDBTableView1PLIG_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PLIG_ID'
        end
        object cxgrdCadastroDBTableView1PLIG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PLIG_DESCRICAO'
          Width = 423
        end
        object cxgrdCadastroDBTableView1PLIG_PRECO_VENDA: TcxGridDBColumn
          DataBinding.FieldName = 'PLIG_PRECO_VENDA'
          Styles.Content = cxstylCor3
          Width = 122
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 639
      ExplicitWidth = 639
    end
  end
  inherited pnlTitulo: TPanel
    Width = 649
    Caption = 'Cadastro de Liga'#231#245'es entre Produtos'
    ExplicitWidth = 649
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419302453700000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
