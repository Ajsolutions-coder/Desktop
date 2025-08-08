inherited FrmCadUnidadeMedida: TFrmCadUnidadeMedida
  Caption = 'Unidade de Medida'
  ClientHeight = 516
  ClientWidth = 634
  OnClose = FormClose
  ExplicitWidth = 650
  ExplicitHeight = 555
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 634
    Height = 475
    ExplicitWidth = 634
    ExplicitHeight = 475
    inherited pnlControles: TPanel
      Top = 410
      Width = 624
      ExplicitLeft = 4
      ExplicitTop = 439
      ExplicitWidth = 624
      inherited btnFiltrar: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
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
        Left = 509
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 509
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
        ExplicitWidth = 387
        Width = 387
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 534
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 534
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 624
      Height = 327
      ExplicitWidth = 624
      ExplicitHeight = 327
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
    inherited pnlButoon: TPanel
      Top = 383
      Width = 624
      ExplicitTop = 443
      ExplicitWidth = 624
      inherited acttb1: TActionToolBar
        Width = 622
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 634
    Caption = 'Cadastro de Unidades de Medida'
    ExplicitWidth = 634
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
