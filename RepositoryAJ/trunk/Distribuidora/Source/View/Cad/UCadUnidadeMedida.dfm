inherited FrmCadUnidadeMedida: TFrmCadUnidadeMedida
  Caption = 'Unidade de Medida'
  ClientHeight = 513
  ClientWidth = 622
  ExplicitWidth = 638
  ExplicitHeight = 552
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 622
    Height = 472
    ExplicitWidth = 622
    ExplicitHeight = 472
    inherited pnlControles: TPanel
      Top = 407
      Width = 612
      ExplicitTop = 407
      ExplicitWidth = 612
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
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 612
      ExplicitWidth = 612
      inherited cbbFiltro: TcxComboBox
        ParentFont = False
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'SIGLA')
        Text = 'DESCRI'#199#195'O'
        ExplicitWidth = 208
        Width = 208
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 387
        Width = 387
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
        ExplicitLeft = 1030
        ExplicitWidth = 121
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 357
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 569
        LookAndFeel.SkinName = ''
        ExplicitLeft = 569
      end
      inherited btnFiltrar: TcxButton
        Left = 529
        LookAndFeel.SkinName = ''
        ExplicitLeft = 529
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 612
      Height = 308
      ExplicitWidth = 612
      ExplicitHeight = 308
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
      Top = 359
      Width = 612
      ExplicitTop = 359
      ExplicitWidth = 612
      inherited acttb1: TActionToolBar
        Width = 610
        ExplicitWidth = 610
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 386
      ExplicitTop = 386
      ExplicitWidth = 612
      ExplicitHeight = 21
      Width = 612
    end
  end
  inherited pnlTitulo: TPanel
    Width = 622
    Caption = 'Cadastro de Unidades de Medida'
    ExplicitWidth = 622
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 576
    Top = 208
    PixelsPerInch = 96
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
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 568
    Top = 304
  end
end
