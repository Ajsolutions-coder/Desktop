inherited FrmCadBanco: TFrmCadBanco
  Caption = 'Sistema de Gest'#227'o - Financeiro'
  OnClose = FormClose
  ExplicitWidth = 1064
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
      ExplicitWidth = 1048
      inherited btnFiltrar: TBitBtn
        Left = 687
        Top = 57
        Enabled = False
        Visible = False
        ExplicitLeft = 687
        ExplicitTop = 57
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
        Left = 674
        Top = 59
        Enabled = False
        Visible = False
        ExplicitLeft = 674
        ExplicitTop = 59
      end
      inherited btnImprimir: TBitBtn
        Top = 61
        Enabled = False
        Visible = False
        ExplicitTop = 61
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
      inherited lb2: TLabel
        Left = 152
        ExplicitLeft = 152
      end
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'NOME BANCO'
          'NOME INSTITUI'#199#195'O'
          'C'#211'DIGO BANCO')
        Text = 'NOME BANCO'
        ExplicitWidth = 131
        Width = 131
      end
      inherited edtFiltro: TcxTextEdit
        Left = 152
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitLeft = 152
        ExplicitWidth = 515
        Width = 515
      end
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 953
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      ExplicitTop = 97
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
    inherited pnlTitulo: TPanel
      Caption = 'Cadastro de Bancos'
      ExplicitWidth = 1048
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42706.392342754630000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
