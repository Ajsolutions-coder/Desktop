inherited FrmCadBanco: TFrmCadBanco
  Caption = 'Bancos'
  ClientHeight = 598
  ClientWidth = 1143
  OnClose = FormClose
  ExplicitWidth = 1159
  ExplicitHeight = 637
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1143
    Height = 557
    ExplicitWidth = 1143
    ExplicitHeight = 557
    inherited pnlControles: TPanel
      Top = 492
      Width = 1133
      ExplicitTop = 492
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
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnImprimir: TcxButton
        Left = 409
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1133
      ExplicitWidth = 1133
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'NOME BANCO'
          'NOME INSTITUI'#199#195'O'
          'C'#211'DIGO BANCO')
        Text = 'NOME BANCO'
        ExplicitWidth = 127
        Width = 127
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 515
        Width = 515
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 357
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 1090
        LookAndFeel.SkinName = ''
      end
      inherited btnFiltrar: TcxButton
        Left = 1050
        LookAndFeel.SkinName = ''
        ExplicitLeft = 973
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1133
      Height = 414
      ExplicitHeight = 385
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMBanco.dsLISTA_BANCO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'BCO_CODIGO_BANCO'
            Column = cxgrdCadastroDBTableView1BCO_CODIGO_BANCO
          end>
        object cxgrdCadastroDBTableView1BCO_CODIGO_BANCO: TcxGridDBColumn
          DataBinding.FieldName = 'BCO_CODIGO_BANCO'
          Width = 82
        end
        object cxgrdCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn
          DataBinding.FieldName = 'BCO_NOME_BANCO'
          Width = 343
        end
        object cxgrdCadastroDBTableView1BCO_NOME_INSTITUICAO: TcxGridDBColumn
          DataBinding.FieldName = 'BCO_NOME_INSTITUICAO'
          Width = 325
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 465
      Width = 1133
      ExplicitTop = 466
      inherited acttb1: TActionToolBar
        Width = 1139
        ExplicitWidth = 1139
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1143
    Caption = 'Cadastro de Bancos'
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42706.392342754630000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
