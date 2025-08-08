inherited FrmCadProdSubGrupo: TFrmCadProdSubGrupo
  Caption = 'Cadastro de Sub Grupo de Produtos'
  ClientHeight = 545
  ClientWidth = 795
  OnClose = FormClose
  ExplicitWidth = 811
  ExplicitHeight = 584
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 795
    Height = 545
    ExplicitWidth = 795
    ExplicitHeight = 545
    inherited pnlControles: TPanel
      Top = 480
      Width = 785
      ExplicitTop = 480
      ExplicitWidth = 785
      inherited btnFiltrar: TBitBtn
        Left = 639
        Top = 77
        Enabled = False
        Visible = False
        ExplicitLeft = 639
        ExplicitTop = 77
      end
      inherited btnCancelar: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnImprimir: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnSair: TBitBtn
        Left = 595
        ExplicitLeft = 595
      end
      inherited btnOpcoes: TcxButton
        Left = 494
        ExplicitLeft = 494
      end
    end
    inherited pnlFiltro: TPanel
      Width = 785
      ExplicitWidth = 785
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'GRUPO'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 541
        Width = 541
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 690
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 690
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 785
      Height = 383
      ExplicitWidth = 785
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
      Width = 785
      Caption = 'Cadastro de Sub Grupo de Produtos'
      ExplicitWidth = 785
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.590616342590000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
