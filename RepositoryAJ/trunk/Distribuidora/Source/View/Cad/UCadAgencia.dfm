inherited FrmCadAgencia: TFrmCadAgencia
  Caption = 'Ag'#234'ncia Banc'#225'rias'
  ClientHeight = 469
  ClientWidth = 1143
  OnClose = FormClose
  ExplicitWidth = 1159
  ExplicitHeight = 508
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1143
    Height = 428
    ExplicitWidth = 1143
    ExplicitHeight = 428
    inherited pnlControles: TPanel
      Top = 339
      Width = 1133
      ExplicitTop = 339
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
        Left = 408
        LookAndFeel.SkinName = ''
        ExplicitLeft = 408
      end
      inherited btnCancelar: TcxButton
        Left = 509
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 509
      end
      inherited btnImprimir: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnOpcoes: TcxButton
        Left = 308
        ExplicitLeft = 308
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1133
      ExplicitWidth = 1133
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'Nome Ag'#234'ncia'
          'C'#243'digo Ag'#234'ncia'
          'Nome Banco'
          'C'#243'digo Banco')
        Text = 'Nome Ag'#234'ncia'
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
        ExplicitLeft = 1030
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
      Height = 261
      ExplicitWidth = 1133
      ExplicitHeight = 261
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMAgencia.dsLISTA_AGENCIA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'BCA_CODIGO_AGENCIA, BCA_CODIGO_BANCO'
            Column = cxgrdCadastroDBTableView1BCA_CODIGO_AGENCIA
          end>
        object cxgrdCadastroDBTableView1BCA_CODIGO_AGENCIA: TcxGridDBColumn
          DataBinding.FieldName = 'BCA_CODIGO_AGENCIA'
        end
        object cxgrdCadastroDBTableView1BCA_NOME_AGENCIA: TcxGridDBColumn
          DataBinding.FieldName = 'BCA_NOME_AGENCIA'
          Width = 302
        end
        object cxgrdCadastroDBTableView1BCA_CODIGO_BANCO: TcxGridDBColumn
          DataBinding.FieldName = 'BCA_CODIGO_BANCO'
          Width = 88
        end
        object cxgrdCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn
          DataBinding.FieldName = 'BCO_NOME_BANCO'
          Width = 270
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 312
      Width = 1133
      ExplicitTop = 312
      ExplicitWidth = 1133
      inherited acttb1: TActionToolBar
        Width = 1131
        ExplicitWidth = 1131
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 399
      Width = 1133
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1143
    Caption = 'Cadastro de Ag'#234'ncias Banc'#225'rias'
    ExplicitWidth = 1143
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42578.337821562500000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
