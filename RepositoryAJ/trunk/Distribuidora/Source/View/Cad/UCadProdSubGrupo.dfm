inherited FrmCadProdSubGrupo: TFrmCadProdSubGrupo
  Caption = 'Sub-Grupo'
  ClientHeight = 544
  ClientWidth = 1143
  StyleElements = [seFont, seClient, seBorder]
  OnClose = FormClose
  ExplicitWidth = 1159
  ExplicitHeight = 583
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1143
    Height = 503
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1143
    ExplicitHeight = 503
    inherited pnlControles: TPanel
      Top = 438
      Width = 1133
      StyleElements = [seFont, seClient, seBorder]
      ExplicitTop = 438
      ExplicitWidth = 1133
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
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
        ExplicitLeft = 409
      end
      inherited btnSair: TcxButton
        Left = 509
        LookAndFeel.SkinName = ''
        ExplicitLeft = 509
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1133
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 1133
      inherited lb2: TLabel
        StyleElements = [seFont, seClient, seBorder]
      end
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'GRUPO'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
        ExplicitWidth = 208
        Width = 208
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
        ExplicitLeft = 1030
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 357
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 1090
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1090
      end
      inherited btnFiltrar: TcxButton
        Left = 1050
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1050
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1133
      Height = 336
      ExplicitWidth = 1133
      ExplicitHeight = 339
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
      Top = 387
      Width = 1133
      StyleElements = [seFont, seClient, seBorder]
      ExplicitTop = 390
      ExplicitWidth = 1133
      inherited acttb1: TActionToolBar
        Width = 1131
        ExplicitWidth = 1131
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 414
      ExplicitTop = 417
      ExplicitWidth = 1133
      ExplicitHeight = 24
      Width = 1133
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1143
    Caption = 'Cadastro de Sub Grupo de Produtos'
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1143
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419310324080000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
