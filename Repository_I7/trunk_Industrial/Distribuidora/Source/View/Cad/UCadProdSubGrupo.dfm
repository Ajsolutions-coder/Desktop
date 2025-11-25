inherited FrmCadProdSubGrupo: TFrmCadProdSubGrupo
  Caption = 'Cadastro de Sub Grupo de Produtos'
  ClientHeight = 545
  OnClose = FormClose
  ExplicitTop = -34
  ExplicitWidth = 1064
  ExplicitHeight = 574
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 545
    ExplicitHeight = 545
    inherited pnlControles: TPanel
      Top = 480
      ExplicitTop = 480
      ExplicitWidth = 1048
      inherited btnFiltrar: TBitBtn
        Left = 862
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 862
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 221
        ExplicitLeft = 221
      end
      inherited btnIncluir: TBitBtn
        Left = 322
        ExplicitLeft = 322
      end
      inherited btnAlterar: TBitBtn
        Left = 423
        ExplicitLeft = 423
      end
      inherited btnExcluir: TBitBtn
        Left = 524
        ExplicitLeft = 524
      end
      inherited btnCancelar: TBitBtn
        Left = 862
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 862
        ExplicitTop = 6
      end
      inherited btnImprimir: TBitBtn
        Left = 862
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 862
        ExplicitTop = 6
      end
      inherited btnSair: TBitBtn
        Left = 726
        ExplicitLeft = 726
      end
      inherited btnOpcoes: TcxButton
        Left = 625
        ExplicitLeft = 625
      end
    end
    inherited pnlFiltro: TPanel
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'GRUPO'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
      end
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 953
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 383
      ExplicitTop = 97
      ExplicitHeight = 383
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMProdSubGrupo.dsLISTA_SUB_GRUPO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'PSGR_ID'
            Column = cxgrdCadastroDBTableView1PSGR_ID
          end>
        object cxgrdCadastroDBTableView1PSGR_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PSGR_ID'
        end
        object cxgrdCadastroDBTableView1PSGR_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PSGR_DESCRICAO'
          Width = 350
        end
        object cxgrdCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PGRU_DESCRICAO'
          Width = 337
        end
      end
    end
    inherited pnlTitulo: TPanel
      Caption = 'Cadastro de Sub Grupo de Produtos'
      ExplicitWidth = 1048
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419310324080000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
