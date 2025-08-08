inherited FrmCadTipoServico: TFrmCadTipoServico
  Caption = 'Listagem de Tipos de Servi'#231'os'
  ClientWidth = 752
  OnClose = FormClose
  ExplicitTop = -89
  ExplicitWidth = 758
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 752
    inherited pnlControles: TPanel
      Width = 742
      ExplicitWidth = 1048
      inherited btnFiltrar: TBitBtn
        Left = 8
        Top = 69
        Enabled = False
        Visible = False
        ExplicitLeft = 8
        ExplicitTop = 69
      end
      inherited btnVisualizar: TBitBtn
        Left = 69
        ExplicitLeft = 69
      end
      inherited btnIncluir: TBitBtn
        Left = 170
        ExplicitLeft = 170
      end
      inherited btnAlterar: TBitBtn
        Left = 271
        ExplicitLeft = 271
      end
      inherited btnExcluir: TBitBtn
        Left = 372
        ExplicitLeft = 372
      end
      inherited btnCancelar: TBitBtn
        Left = 668
        Top = 74
        Enabled = False
        Visible = False
        ExplicitLeft = 668
        ExplicitTop = 74
      end
      inherited btnImprimir: TBitBtn
        Left = 650
        Top = 71
        Enabled = False
        Visible = False
        ExplicitLeft = 650
        ExplicitTop = 71
      end
      inherited btnSair: TBitBtn
        Left = 574
        ExplicitLeft = 574
      end
      inherited btnOpcoes: TcxButton
        Left = 473
        ExplicitLeft = 473
      end
    end
    inherited pnlFiltro: TPanel
      Width = 742
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        Width = 498
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 647
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 953
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 742
      ExplicitTop = 97
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMTipoServico.dsLISTA_TIPO_SERVICO
        object cxgrdCadastroDBTableView1TPS_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TPS_ID'
          Width = 96
        end
        object cxgrdCadastroDBTableView1TPS_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'TPS_DESCRICAO'
          Width = 609
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 742
      Caption = 'Cadastro de Tipos de Servi'#231'os'
      ExplicitWidth = 1048
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42482.583628750000000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
