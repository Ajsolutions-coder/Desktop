inherited FrmCadCidade: TFrmCadCidade
  Caption = 'Cadastro de Cidades '
  ClientWidth = 724
  OnClose = FormClose
  ExplicitWidth = 730
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 724
    ExplicitWidth = 724
    inherited pnlControles: TPanel
      Width = 714
      ExplicitWidth = 714
      inherited btnFiltrar: TBitBtn
        Left = 560
        Top = 70
        Enabled = False
        TabOrder = 8
        Visible = False
        ExplicitLeft = 560
        ExplicitTop = 70
      end
      inherited btnVisualizar: TBitBtn
        Left = 54
        TabOrder = 0
        ExplicitLeft = 54
      end
      inherited btnIncluir: TBitBtn
        Left = 155
        TabOrder = 1
        ExplicitLeft = 155
      end
      inherited btnAlterar: TBitBtn
        Left = 256
        TabOrder = 2
        ExplicitLeft = 256
      end
      inherited btnExcluir: TBitBtn
        Left = 357
        TabOrder = 3
        ExplicitLeft = 357
      end
      inherited btnCancelar: TBitBtn
        Top = 69
        Enabled = False
        TabOrder = 7
        Visible = False
        ExplicitTop = 69
      end
      inherited btnImprimir: TBitBtn
        Top = 63
        Enabled = False
        Visible = False
        ExplicitTop = 63
      end
      inherited btnSair: TBitBtn
        Left = 559
        TabOrder = 5
        ExplicitLeft = 559
      end
      inherited btnOpcoes: TcxButton
        Left = 458
        TabOrder = 4
        ExplicitLeft = 458
      end
    end
    inherited pnlFiltro: TPanel
      Width = 714
      ExplicitWidth = 714
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'NOME'
          'ESTADO'
          'C'#211'DIGO MUNICIPIO')
        Text = 'NOME'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 479
        Width = 479
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 627
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 627
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 714
      ExplicitWidth = 714
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMCidade.dsLISTA_CIDADE
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'CID_ID'
            Column = cxgrdCadastroDBTableView1CID_ID
          end>
        object cxgrdCadastroDBTableView1CID_ID: TcxGridDBColumn
          DataBinding.FieldName = 'CID_ID'
        end
        object cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'CID_NOME'
          Width = 486
        end
        object cxgrdCadastroDBTableView1CID_CODIGO_MUNICIPIO: TcxGridDBColumn
          DataBinding.FieldName = 'CID_CODIGO_MUNICIPIO'
          Width = 93
        end
        object cxgrdCadastroDBTableView1CID_CEP: TcxGridDBColumn
          DataBinding.FieldName = 'CID_CEP'
          Width = 83
        end
        object cxgrdCadastroDBTableView1EST_SIGLA: TcxGridDBColumn
          DataBinding.FieldName = 'EST_SIGLA'
          Width = 28
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 714
      Caption = 'Cadastro de Cidades'
      ExplicitWidth = 714
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42346.389238761570000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
