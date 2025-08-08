inherited FrmCadAgencia: TFrmCadAgencia
  Caption = 'Sistema de Gest'#227'o - Financeiro'
  ClientHeight = 471
  OnClose = FormClose
  ExplicitWidth = 1064
  ExplicitHeight = 500
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 471
    ExplicitHeight = 471
    inherited pnlControles: TPanel
      Top = 406
      ExplicitTop = 406
      ExplicitWidth = 1048
      inherited btnFiltrar: TBitBtn
        Top = 70
        Enabled = False
        Visible = False
        ExplicitTop = 70
      end
      inherited btnVisualizar: TBitBtn
        Left = 221
        ExplicitLeft = 221
      end
      inherited btnIncluir: TBitBtn
        Left = 322
        ExplicitLeft = 322
      end
      inherited btnAlterar: TBitBtn
        Left = 423
        ExplicitLeft = 423
      end
      inherited btnExcluir: TBitBtn
        Left = 524
        ExplicitLeft = 524
      end
      inherited btnCancelar: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnImprimir: TBitBtn
        Top = 67
        Enabled = False
        Visible = False
        ExplicitTop = 67
      end
      inherited btnSair: TBitBtn
        Left = 726
        ExplicitLeft = 726
      end
      inherited btnOpcoes: TcxButton
        Left = 625
        ExplicitLeft = 625
      end
    end
    inherited pnlFiltro: TPanel
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'Nome Ag'#234'ncia'
          'C'#243'digo Ag'#234'ncia'
          'Nome Banco'
          'C'#243'digo Banco')
        Text = 'Nome Ag'#234'ncia'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
      end
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 953
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 309
      ExplicitTop = 97
      ExplicitHeight = 309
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
    inherited pnlTitulo: TPanel
      Caption = 'Cadastro de Ag'#234'ncias Banc'#225'rias'
      ExplicitWidth = 1048
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42578.337821562500000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
