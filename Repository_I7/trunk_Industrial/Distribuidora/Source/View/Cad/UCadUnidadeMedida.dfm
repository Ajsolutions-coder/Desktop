inherited FrmCadUnidadeMedida: TFrmCadUnidadeMedida
  Caption = 'Sistema de Gest'#227'o - Comercial '
  ClientHeight = 516
  ClientWidth = 634
  OnClose = FormClose
  ExplicitWidth = 650
  ExplicitHeight = 555
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 634
    Height = 516
    ExplicitWidth = 634
    ExplicitHeight = 516
    inherited pnlControles: TPanel
      Top = 451
      Width = 624
      ExplicitTop = 451
      ExplicitWidth = 624
      inherited btnFiltrar: TBitBtn
        Left = 564
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 564
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 9
        ExplicitLeft = 9
      end
      inherited btnIncluir: TBitBtn
        Left = 110
        ExplicitLeft = 110
      end
      inherited btnAlterar: TBitBtn
        Left = 211
        ExplicitLeft = 211
      end
      inherited btnExcluir: TBitBtn
        Left = 312
        ExplicitLeft = 312
      end
      inherited btnCancelar: TBitBtn
        Left = 618
        Top = 22
        Enabled = False
        Visible = False
        ExplicitLeft = 618
        ExplicitTop = 22
      end
      inherited btnImprimir: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnSair: TBitBtn
        Left = 514
        ExplicitLeft = 514
      end
      inherited btnOpcoes: TcxButton
        Left = 413
        ExplicitLeft = 413
      end
    end
    inherited pnlFiltro: TPanel
      Width = 624
      ExplicitWidth = 624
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
        ExplicitWidth = 387
        Width = 387
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 534
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 534
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 624
      Height = 354
      ExplicitWidth = 624
      ExplicitHeight = 354
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMUnidadeMedida.dsLISTA_UNIDADE_MEDIDA
        object cxgrdbclmnCadastroDBTableView1UN_SIGLA: TcxGridDBColumn
          DataBinding.FieldName = 'UN_SIGLA'
          Width = 64
        end
        object cxgrdbclmnCadastroDBTableView1UN_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'UN_DESCRICAO'
          Width = 452
        end
        object gridItensDBTableView1UN_FRACIONADO: TcxGridDBColumn
          DataBinding.FieldName = 'UN_FRACIONADO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              Value = 'N'
            end>
          Width = 67
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 624
      Caption = 'Cadastro de Unidades de Medida'
      ExplicitWidth = 624
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 576
    Top = 208
    PixelsPerInch = 96
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 568
    Top = 304
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 568
    Top = 248
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419369340280000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
