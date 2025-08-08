inherited FrmCadUnidadeMedida: TFrmCadUnidadeMedida
  Caption = 'Sistema de Gest'#227'o - Comercial '
  ClientHeight = 516
  ClientWidth = 635
  OnClose = FormClose
  ExplicitWidth = 651
  ExplicitHeight = 555
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 635
    Height = 516
    ExplicitWidth = 635
    ExplicitHeight = 516
    inherited pnlControles: TPanel
      Top = 451
      Width = 625
      ExplicitTop = 451
      ExplicitWidth = 625
      inherited btnFiltrar: TBitBtn
        Left = 564
        Top = 71
        Enabled = False
        Visible = False
        ExplicitLeft = 564
        ExplicitTop = 71
      end
      inherited btnVisualizar: TBitBtn
        Left = 10
        ExplicitLeft = 10
      end
      inherited btnIncluir: TBitBtn
        Left = 111
        ExplicitLeft = 111
      end
      inherited btnAlterar: TBitBtn
        Left = 212
        ExplicitLeft = 212
      end
      inherited btnExcluir: TBitBtn
        Left = 313
        ExplicitLeft = 313
      end
      inherited btnCancelar: TBitBtn
        Left = 618
        Top = 87
        Enabled = False
        Visible = False
        ExplicitLeft = 618
        ExplicitTop = 87
      end
      inherited btnImprimir: TBitBtn
        Top = 70
        Enabled = False
        Visible = False
        ExplicitTop = 70
      end
      inherited btnSair: TBitBtn
        Left = 515
        ExplicitLeft = 515
      end
      inherited btnOpcoes: TcxButton
        Left = 414
        ExplicitLeft = 414
      end
    end
    inherited pnlFiltro: TPanel
      Width = 625
      ExplicitWidth = 625
      inherited cbbFiltro: TcxComboBox
        ParentFont = False
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'SIGLA')
        Style.IsFontAssigned = True
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 388
        Width = 388
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 535
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 535
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 625
      Height = 354
      ExplicitWidth = 625
      ExplicitHeight = 354
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMUnidadeMedida.dsLISTA_UNIDADE_MEDIDA
        object cxgrdbclmnCadastroDBTableView1UN_SIGLA: TcxGridDBColumn
          DataBinding.FieldName = 'UN_SIGLA'
          Width = 64
        end
        object cxgrdbclmnCadastroDBTableView1UN_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'UN_DESCRICAO'
          Width = 425
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 625
      Caption = 'Cadastro de Unidades de Medida'
      ExplicitWidth = 625
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 96
    Top = 523
    PixelsPerInch = 96
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 522
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 533
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.590710844910000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
