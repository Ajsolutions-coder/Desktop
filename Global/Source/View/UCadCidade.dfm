inherited FrmCadCidade: TFrmCadCidade
  Caption = 'Cidade'
  ClientWidth = 724
  OnClose = FormClose
  ExplicitWidth = 736
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 724
    ExplicitWidth = 720
    inherited pnlControles: TPanel
      Width = 714
      ExplicitWidth = 710
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 2
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 0
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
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
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 6
        Visible = False
        ExplicitLeft = 610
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
      ExplicitWidth = 710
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
        ExplicitLeft = 623
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnConfigura: TcxButton
        Left = 671
        LookAndFeel.SkinName = ''
        ExplicitLeft = 667
      end
      inherited btnFiltrar: TcxButton
        Left = 631
        LookAndFeel.SkinName = ''
        ExplicitLeft = 627
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 714
      ExplicitWidth = 710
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
      ExplicitWidth = 710
      inherited acttb1: TActionToolBar
        Width = 712
        ExplicitWidth = 708
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 724
    Caption = 'Cadastro de Cidades'
    ExplicitWidth = 720
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42346.389238761570000000
      PixelsPerInch = 96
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
