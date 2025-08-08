inherited FrmCadBanco: TFrmCadBanco
  Caption = 'Banco'
  OnClose = FormClose
  ExplicitWidth = 320
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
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
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'NOME BANCO'
          'NOME INSTITUI'#199#195'O'
          'C'#211'DIGO BANCO')
        Text = 'NOME BANCO'
        ExplicitWidth = 131
        Width = 131
      end
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitHeight = 0
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
        Visible = False
      end
    end
    inherited cxgrdCadastro: TcxGrid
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
