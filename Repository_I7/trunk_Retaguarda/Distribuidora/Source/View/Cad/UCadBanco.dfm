inherited FrmCadBanco: TFrmCadBanco
  Caption = 'Bancos'
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
      inherited btnFiltrar: TcxButton
        Left = 711
        LookAndFeel.SkinName = ''
        ExplicitLeft = 711
      end
      inherited btnIncluir: TcxButton
        Left = 106
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        Left = 207
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        Left = 5
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        Left = 308
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 812
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 812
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
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 515
        Width = 515
      end
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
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
  inherited pnlTitulo: TPanel
    Caption = 'Cadastro de Bancos'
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
