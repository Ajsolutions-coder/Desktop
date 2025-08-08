inherited FrmCadUnidadeMedida: TFrmCadUnidadeMedida
  Caption = 'Unidade de Medida'
  ClientHeight = 514
  ClientWidth = 626
  OnClose = FormClose
  ExplicitWidth = 642
  ExplicitHeight = 553
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 626
    Height = 473
    ExplicitWidth = 626
    ExplicitHeight = 473
    inherited pnlControles: TPanel
      Top = 408
      Width = 616
      ExplicitLeft = 4
      ExplicitTop = 439
      ExplicitWidth = 624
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
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 616
      ExplicitWidth = 616
      inherited cbbFiltro: TcxComboBox
        ParentFont = False
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'SIGLA')
        Text = 'DESCRI'#199#195'O'
        ExplicitWidth = 212
        Width = 212
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 387
        Width = 387
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 361
        Width = 361
      end
      inherited btnFiltrar: TcxButton
        Left = 452
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
      inherited btnConfigura: TcxButton
        Left = 534
        LookAndFeel.SkinName = ''
        ExplicitLeft = 538
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 616
      Height = 303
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
      Top = 360
      Width = 616
      ExplicitTop = 443
      ExplicitWidth = 624
      inherited acttb1: TActionToolBar
        Width = 622
        ExplicitWidth = 622
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 387
      ExplicitTop = 388
      ExplicitWidth = 620
      Width = 616
    end
  end
  inherited pnlTitulo: TPanel
    Width = 626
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
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419369340280000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
