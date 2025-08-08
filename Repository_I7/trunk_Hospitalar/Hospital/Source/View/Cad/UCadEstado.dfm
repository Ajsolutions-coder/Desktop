inherited frmCadEstado: TfrmCadEstado
  Caption = 'Estado'
  ClientHeight = 520
  ClientWidth = 741
  OnClose = FormClose
  ExplicitWidth = 757
  ExplicitHeight = 559
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 741
    Height = 479
    ExplicitWidth = 741
    ExplicitHeight = 479
    inherited pnlControles: TPanel
      Top = 387
      Width = 731
      ExplicitTop = 387
      ExplicitWidth = 731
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
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 509
      end
      inherited btnCancelar: TcxButton
        Left = 308
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 308
      end
      inherited btnImprimir: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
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
      Width = 731
      ExplicitWidth = 731
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'NOME'
          'CODIGO'
          'SIGLA'
          'REGIAO')
        Text = 'NOME'
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 636
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 636
      end
      inherited btnFiltrar: TcxButton
        Left = 648
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnConfigura: TcxButton
        Left = 688
        LookAndFeel.SkinName = ''
        Visible = False
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 731
      Height = 336
      ExplicitWidth = 731
      ExplicitHeight = 336
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMEstado.dsLISTA_ESTADO
        object cxgrdCadastroDBTableView1EST_ID: TcxGridDBColumn
          DataBinding.FieldName = 'EST_ID'
          Width = 53
        end
        object cxgrdCadastroDBTableView1EST_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'EST_NOME'
        end
        object cxgrdCadastroDBTableView1EST_SIGLA: TcxGridDBColumn
          DataBinding.FieldName = 'EST_SIGLA'
          Width = 40
        end
        object cxgrdCadastroDBTableView1EST_REGIAO: TcxGridDBColumn
          DataBinding.FieldName = 'EST_REGIAO'
          Width = 98
        end
        object cxgrdCadastroDBTableView1EST_ICMS_ALIQ: TcxGridDBColumn
          Caption = 'Al'#237'q. Origem'
          DataBinding.FieldName = 'EST_ICMS_ALIQ'
          Width = 77
        end
        object cxgrdCadastroDBTableView1EST_ICMS_ALIQ_CONS_FINAL: TcxGridDBColumn
          DataBinding.FieldName = 'EST_ICMS_ALIQ_CONS_FINAL'
          Width = 77
        end
        object cxgrdCadastroDBTableView1EST_FCP_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'EST_FCP_ALIQ'
          Width = 50
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 447
      Width = 731
      ExplicitTop = 447
      ExplicitWidth = 731
      inherited acttb1: TActionToolBar
        Width = 729
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 741
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 80
    Top = 352
    PixelsPerInch = 96
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 176
    Top = 352
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 272
    Top = 352
  end
  inherited cxGridPopupMenu1: TcxGridPopupMenu
    Left = 251
    Top = 280
  end
  inherited pmOpcoes: TPopupMenu
    Left = 162
    Top = 280
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 72
    Top = 280
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42549.654815254630000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
