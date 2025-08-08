inherited FrmCadProdLigacao: TFrmCadProdLigacao
  Caption = 'Sistema de Gest'#227'o - Comercial'
  ClientWidth = 649
  OnClose = FormClose
  ExplicitTop = -100
  ExplicitWidth = 655
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 649
    ExplicitWidth = 649
    inherited pnlControles: TPanel
      Width = 639
      ExplicitWidth = 644
      inherited btnOpcoes: TcxButton
        Left = 421
        ExplicitLeft = 421
      end
      inherited btnVisualizar: TcxButton
        Left = 17
        LookAndFeel.SkinName = ''
        ExplicitLeft = 17
      end
      inherited btnIncluir: TcxButton
        Left = 118
        LookAndFeel.SkinName = ''
        ExplicitLeft = 118
      end
      inherited btnAlterar: TcxButton
        Left = 219
        LookAndFeel.SkinName = ''
        ExplicitLeft = 219
      end
      inherited btnExcluir: TcxButton
        Left = 320
        LookAndFeel.SkinName = ''
        ExplicitLeft = 320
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
      inherited btnSair: TcxButton
        Left = 522
        LookAndFeel.SkinName = ''
        ExplicitLeft = 522
      end
    end
    inherited pnlFiltro: TPanel
      Width = 639
      ExplicitTop = 5
      ExplicitWidth = 639
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'Descri'#231#227'o'
          'C'#243'digo'
          'Pre'#231'o Venda')
        Text = 'Descri'#231#227'o'
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 544
        Style.IsFontAssigned = True
        ExplicitLeft = 549
      end
      inherited edtPesquisa: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar1: TcxButton
        Left = 597
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 639
      ExplicitWidth = 644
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
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419302453700000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
