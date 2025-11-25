inherited FrmCadTipoServico: TFrmCadTipoServico
  Caption = 'Listagem de Tipos de Servi'#231'os'
  OnClose = FormClose
  ExplicitWidth = 800
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
      inherited btnFiltrar: TBitBtn
        Left = 8
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 8
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 139
        ExplicitLeft = 139
      end
      inherited btnIncluir: TBitBtn
        Left = 240
        ExplicitLeft = 240
      end
      inherited btnAlterar: TBitBtn
        Left = 341
        ExplicitLeft = 341
      end
      inherited btnExcluir: TBitBtn
        Left = 442
        ExplicitLeft = 442
      end
      inherited btnCancelar: TBitBtn
        Left = 668
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 668
        ExplicitTop = 6
      end
      inherited btnImprimir: TBitBtn
        Left = 650
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 650
        ExplicitTop = 6
      end
      inherited btnSair: TBitBtn
        Left = 544
        ExplicitLeft = 544
      end
    end
    inherited pnlFiltro: TPanel
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
      end
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
      end
    end
    inherited cxgrdCadastro: TcxGrid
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
      Caption = 'Cadastro de Tipos de Servi'#231'os'
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42482.583628750000000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
