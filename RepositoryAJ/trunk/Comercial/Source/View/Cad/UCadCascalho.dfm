inherited FrmCadCascalho: TFrmCadCascalho
  Caption = ''
  ClientHeight = 581
  ClientWidth = 614
  OnClose = FormClose
  ExplicitWidth = 630
  ExplicitHeight = 620
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 614
    Height = 581
    ExplicitWidth = 614
    ExplicitHeight = 581
    inherited pnlControles: TPanel
      Top = 516
      Width = 604
      ExplicitTop = 516
      ExplicitWidth = 604
      inherited btnFiltrar: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnVisualizar: TBitBtn
        Left = 202
        Top = 4
        ExplicitLeft = 202
        ExplicitTop = 4
      end
      inherited btnIncluir: TBitBtn
        Left = 2
        Top = 4
        ExplicitLeft = 2
        ExplicitTop = 4
      end
      inherited btnAlterar: TBitBtn
        Left = 102
        Top = 4
        ExplicitLeft = 102
        ExplicitTop = 4
      end
      inherited btnExcluir: TBitBtn
        Left = 402
        Top = 4
        ExplicitLeft = 402
        ExplicitTop = 4
      end
      inherited btnCancelar: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnImprimir: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnSair: TBitBtn
        Left = 502
        Top = 4
        ExplicitLeft = 502
        ExplicitTop = 4
      end
      inherited btnOpcoes: TcxButton
        Left = 302
        Top = 4
        ExplicitLeft = 302
        ExplicitTop = 4
      end
    end
    inherited pnlFiltro: TPanel
      Width = 604
      ExplicitWidth = 604
      inherited lb2: TLabel
        Left = 150
        ExplicitLeft = 150
      end
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O')
      end
      inherited edtFiltro: TcxTextEdit
        Left = 149
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitLeft = 149
        ExplicitWidth = 352
        Width = 352
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 514
        Top = 24
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 514
        ExplicitTop = 24
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 604
      Height = 419
      ExplicitWidth = 604
      ExplicitHeight = 419
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMCascalho.dsLISTA_CASCALHO
        object cxgrdCadastroDBTableView1CAS_CASCALHO_ID: TcxGridDBColumn
          Caption = 'C'#243'digo'
          DataBinding.FieldName = 'CAS_CASCALHO_ID'
          FooterAlignmentHorz = taLeftJustify
          GroupSummaryAlignment = taLeftJustify
          Width = 69
        end
        object cxgrdCadastroDBTableView1CAS_DESCRICAO: TcxGridDBColumn
          Caption = 'Descri'#231#227'o'
          DataBinding.FieldName = 'CAS_DESCRICAO'
          Width = 391
        end
        object cxgrdCadastroDBTableView1CAS_STATUS: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'CAS_STATUS'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          Width = 112
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 604
      Caption = 'Cadastro de Cascalhos'
      ExplicitWidth = 604
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43460.726365833330000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
