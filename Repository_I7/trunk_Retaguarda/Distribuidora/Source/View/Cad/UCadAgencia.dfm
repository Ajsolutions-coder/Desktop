inherited FrmCadAgencia: TFrmCadAgencia
  Caption = 'Ag'#234'ncia Banc'#225'rias'
  ClientHeight = 471
  OnClose = FormClose
  ExplicitHeight = 510
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 430
    ExplicitHeight = 430
    inherited pnlControles: TPanel
      Top = 365
      ExplicitTop = 386
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
      end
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
        Left = 509
        LookAndFeel.SkinName = ''
        ExplicitLeft = 509
      end
      inherited btnCancelar: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
      end
      inherited btnImprimir: TcxButton
        Left = 812
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 812
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        ExplicitLeft = 409
      end
      inherited btnSair: TcxButton
        Left = 711
        LookAndFeel.SkinName = ''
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
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 282
      ExplicitHeight = 282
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
      Top = 338
      ExplicitTop = 398
    end
  end
  inherited pnlTitulo: TPanel
    Caption = 'Cadastro de Ag'#234'ncias Banc'#225'rias'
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
