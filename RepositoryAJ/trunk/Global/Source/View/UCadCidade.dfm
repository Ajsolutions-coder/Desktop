inherited FrmCadCidade: TFrmCadCidade
  Caption = 'Cidade'
  ClientHeight = 599
  ClientWidth = 918
  OnClose = FormClose
  ExplicitWidth = 930
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 918
    Height = 558
    ExplicitWidth = 914
    inherited pnlControles: TPanel
      Top = 493
      Width = 908
      ExplicitWidth = 904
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
      Width = 908
      ExplicitWidth = 904
      inherited lb1: TLabel
        Left = 27
        ExplicitLeft = 29
      end
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'NOME'
          'ESTADO'
          'C'#211'DIGO MUNICIPIO')
        Text = 'NOME'
        ExplicitWidth = 410
        Width = 414
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 694
        Width = 694
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 559
        Width = 563
      end
      inherited btnFiltrar: TcxButton
        Left = 744
        LookAndFeel.SkinName = ''
        ExplicitLeft = 740
      end
      inherited btnConfigura: TcxButton
        Left = 826
        LookAndFeel.SkinName = ''
        ExplicitLeft = 822
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 908
      Height = 385
      ExplicitWidth = 904
      ExplicitHeight = 384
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
      Top = 466
      Width = 908
      ExplicitWidth = 904
      inherited acttb1: TActionToolBar
        Width = 906
        ExplicitWidth = 902
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 442
      ExplicitTop = 441
      ExplicitWidth = 904
      ExplicitHeight = 24
      Width = 908
    end
  end
  inherited pnlTitulo: TPanel
    Width = 918
    Caption = 'Cadastro de Cidades'
    ExplicitWidth = 914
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
