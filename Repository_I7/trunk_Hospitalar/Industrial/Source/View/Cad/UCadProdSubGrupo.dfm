inherited FrmCadProdSubGrupo: TFrmCadProdSubGrupo
  Caption = 'Cadastro de Sub Grupo de Produtos'
  ClientHeight = 545
  ClientWidth = 784
  OnClose = FormClose
  ExplicitTop = -20
  ExplicitWidth = 800
  ExplicitHeight = 584
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 784
    Height = 545
    ExplicitWidth = 784
    ExplicitHeight = 545
    inherited pnlControles: TPanel
      Top = 480
      Width = 774
      ExplicitTop = 480
      ExplicitWidth = 774
      inherited btnFiltrar: TBitBtn
        Left = 862
        Top = 6
        Enabled = False
        TabOrder = 7
        Visible = False
        ExplicitLeft = 862
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 71
        TabOrder = 0
        ExplicitLeft = 71
      end
      inherited btnIncluir: TBitBtn
        Left = 172
        TabOrder = 1
        ExplicitLeft = 172
      end
      inherited btnAlterar: TBitBtn
        Left = 273
        TabOrder = 2
        ExplicitLeft = 273
      end
      inherited btnExcluir: TBitBtn
        Left = 374
        TabOrder = 3
        ExplicitLeft = 374
      end
      inherited btnCancelar: TBitBtn
        Left = 862
        Top = 6
        Enabled = False
        TabOrder = 8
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
        Left = 576
        TabOrder = 5
        ExplicitLeft = 576
      end
      inherited btnOpcoes: TcxButton
        Left = 475
        TabOrder = 4
        ExplicitLeft = 475
      end
    end
    inherited pnlFiltro: TPanel
      Width = 774
      ExplicitWidth = 774
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'GRUPO'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 530
        Width = 530
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 679
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 679
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 774
      Height = 383
      ExplicitWidth = 774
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
      Width = 774
      Caption = 'Cadastro de Sub Grupo de Produtos'
      ExplicitWidth = 774
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419310324080000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
