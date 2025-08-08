inherited FrmCadCidade: TFrmCadCidade
  Caption = 'Cidades '
  ClientWidth = 724
  OnClose = FormClose
  ExplicitWidth = 740
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 724
    ExplicitWidth = 724
    inherited pnlControles: TPanel
      Width = 714
      ExplicitWidth = 714
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 1
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 2
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 0
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 7
        Visible = False
      end
      inherited btnImprimir: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 6
        Visible = False
        ExplicitLeft = 610
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        TabOrder = 4
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 5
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
      inherited chkTodaParte: TcxCheckBox
        Left = 627
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 627
      end
      inherited btnFiltrar: TcxButton
        Left = 631
        LookAndFeel.SkinName = ''
        ExplicitLeft = 631
      end
      inherited btnConfigura: TcxButton
        Left = 671
        LookAndFeel.SkinName = ''
        Visible = False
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
    inherited pnlButoon: TPanel
      Width = 714
      ExplicitWidth = 714
      inherited acttb1: TActionToolBar
        Width = 712
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 724
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42346.389238761570000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
