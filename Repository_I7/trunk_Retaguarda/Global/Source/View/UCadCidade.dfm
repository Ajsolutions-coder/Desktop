inherited FrmCadCidade: TFrmCadCidade
  Caption = 'Cidade'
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
      inherited btnFiltrar: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        TabOrder = 8
        ExplicitLeft = 610
      end
      inherited btnIncluir: TcxButton
        Left = 106
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        Left = 207
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        Left = 5
        LookAndFeel.SkinName = ''
        TabOrder = 0
      end
      inherited btnExcluir: TcxButton
        Left = 308
        LookAndFeel.SkinName = ''
        TabOrder = 3
      end
      inherited btnCancelar: TcxButton
        Left = 616
        Top = 6
        Align = alNone
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 7
        Visible = False
        ExplicitLeft = 616
        ExplicitTop = 6
      end
      inherited btnImprimir: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        TabOrder = 4
        ExplicitLeft = 409
      end
      inherited btnSair: TcxButton
        Left = 509
        LookAndFeel.SkinName = ''
        TabOrder = 5
        ExplicitLeft = 509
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
        ExplicitWidth = 694
        Width = 694
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 627
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 627
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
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
    Caption = 'Cadastro de Cidades'
    ExplicitWidth = 724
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
  inherited tmrPesquisa: TTimer
    OnTimer = nil
  end
end
