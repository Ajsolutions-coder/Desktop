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
        ExplicitLeft = 862
        ExplicitTop = 6
      end
      inherited btnOpcoes: TcxButton
        Left = 625
        ExplicitLeft = 625
      end
      inherited btnVisualizar: TcxButton
        Left = 221
        LookAndFeel.SkinName = ''
        ExplicitLeft = 221
      end
      inherited btnIncluir: TcxButton
        Left = 322
        LookAndFeel.SkinName = ''
        ExplicitLeft = 322
      end
      inherited btnAlterar: TcxButton
        Left = 423
        LookAndFeel.SkinName = ''
        ExplicitLeft = 423
      end
      inherited btnExcluir: TcxButton
        Left = 524
        LookAndFeel.SkinName = ''
        ExplicitLeft = 524
      end
      inherited btnCancelar: TcxButton
        Left = 862
        Top = 6
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 862
        ExplicitTop = 6
      end
      inherited btnImprimir: TcxButton
        Left = 862
        Top = 6
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 862
        ExplicitTop = 6
      end
      inherited btnSair: TcxButton
        Left = 726
        LookAndFeel.SkinName = ''
        ExplicitLeft = 726
      end
    end
    inherited pnlFiltro: TPanel
      ExplicitTop = 5
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'GRUPO'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 953
      end
      inherited edtPesquisa: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar1: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 397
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
    inherited pnlButoon: TPanel
      Top = 453
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419310324080000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
