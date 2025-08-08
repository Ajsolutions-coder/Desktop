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
    ExplicitWidth = 654
    inherited pnlControles: TPanel
      Width = 639
      ExplicitWidth = 644
      inherited btnFiltrar: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnVisualizar: TBitBtn
        Left = 17
        ExplicitLeft = 17
      end
      inherited btnIncluir: TBitBtn
        Left = 118
        ExplicitLeft = 118
      end
      inherited btnAlterar: TBitBtn
        Left = 219
        ExplicitLeft = 219
      end
      inherited btnExcluir: TBitBtn
        Left = 320
        ExplicitLeft = 320
      end
      inherited btnCancelar: TBitBtn
        Enabled = False
        TabOrder = 6
        Visible = False
      end
      inherited btnImprimir: TBitBtn
        Enabled = False
        TabOrder = 8
        Visible = False
      end
      inherited btnSair: TBitBtn
        Left = 522
        TabOrder = 7
        ExplicitLeft = 522
      end
      inherited btnOpcoes: TcxButton
        Left = 421
        TabOrder = 5
        ExplicitLeft = 421
      end
    end
    inherited pnlFiltro: TPanel
      Width = 639
      ExplicitWidth = 644
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'Descri'#231#227'o'
          'C'#243'digo'
          'Pre'#231'o Venda')
        Text = 'Descri'#231#227'o'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 401
        Width = 401
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 544
        Style.IsFontAssigned = True
        ExplicitLeft = 549
        ExplicitHeight = 21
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
    inherited pnlTitulo: TPanel
      Width = 639
      Caption = 'Cadastro de Liga'#231#245'es entre Produtos'
      ExplicitWidth = 644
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
