inherited frmCadEstado: TfrmCadEstado
  Caption = 'Cadastro de Estado'
  ClientHeight = 519
  ClientWidth = 737
  OnClose = FormClose
  ExplicitWidth = 749
  ExplicitHeight = 557
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 737
    Height = 478
    ExplicitWidth = 733
    ExplicitHeight = 477
    inherited pnlControles: TPanel
      Top = 413
      Width = 727
      ExplicitLeft = 20
      ExplicitTop = 418
      ExplicitWidth = 727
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
      Width = 727
      ExplicitWidth = 723
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'NOME'
          'CODIGO'
          'SIGLA'
          'REGIAO')
        Text = 'NOME'
        ExplicitWidth = 204
        Width = 208
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 487
        Width = 487
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
        ExplicitLeft = 1026
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 353
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 684
        LookAndFeel.SkinName = ''
        ExplicitLeft = 680
      end
      inherited btnFiltrar: TcxButton
        Left = 644
        LookAndFeel.SkinName = ''
        ExplicitLeft = 640
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 727
      Height = 335
      ExplicitWidth = 723
      ExplicitHeight = 334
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
      Top = 386
      Width = 727
      ExplicitTop = 445
      ExplicitWidth = 723
      inherited acttb1: TActionToolBar
        Width = 725
        ExplicitWidth = 721
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 737
    Caption = 'Cadastro de Estado'
    ExplicitWidth = 733
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 80
    Top = 352
    PixelsPerInch = 96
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
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42549.654815254630000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited tmrPesquisa: TTimer
    OnTimer = nil
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 176
    Top = 352
  end
end
