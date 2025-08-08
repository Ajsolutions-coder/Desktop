inherited FrmCadProdLigacao: TFrmCadProdLigacao
  Caption = 'Sistema de Gest'#227'o - Comercial'
  ClientWidth = 654
  OnClose = FormClose
  ExplicitTop = -72
  ExplicitWidth = 660
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 654
    ExplicitWidth = 654
    inherited pnlControles: TPanel
      Width = 644
      ExplicitWidth = 644
      inherited btnFiltrar: TBitBtn
        Top = 79
        Enabled = False
        Visible = False
        ExplicitTop = 79
      end
      inherited btnVisualizar: TBitBtn
        Left = 20
        ExplicitLeft = 20
      end
      inherited btnIncluir: TBitBtn
        Left = 121
        ExplicitLeft = 121
      end
      inherited btnAlterar: TBitBtn
        Left = 222
        ExplicitLeft = 222
      end
      inherited btnExcluir: TBitBtn
        Left = 323
        ExplicitLeft = 323
      end
      inherited btnCancelar: TBitBtn
        Top = 78
        Enabled = False
        Visible = False
        ExplicitTop = 78
      end
      inherited btnImprimir: TBitBtn
        Top = 78
        Enabled = False
        Visible = False
        ExplicitTop = 78
      end
      inherited btnSair: TBitBtn
        Left = 525
        ExplicitLeft = 525
      end
      inherited btnOpcoes: TcxButton
        Left = 424
        ExplicitLeft = 424
      end
    end
    inherited pnlFiltro: TPanel
      Width = 644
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
        ExplicitWidth = 406
        Width = 406
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 549
        Style.IsFontAssigned = True
        ExplicitLeft = 549
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 644
      ExplicitTop = 97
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
      Width = 644
      Caption = 'Cadastro de Liga'#231#245'es entre Produtos'
      ExplicitWidth = 644
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.590602175930000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
