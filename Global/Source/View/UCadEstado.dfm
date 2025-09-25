inherited frmCadEstado: TfrmCadEstado
  Caption = 'Cadastro de Estado'
  ClientHeight = 520
  ClientWidth = 741
  OnClose = FormClose
  ExplicitTop = -9
  ExplicitWidth = 747
  ExplicitHeight = 549
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 741
    Height = 520
    ExplicitWidth = 741
    ExplicitHeight = 520
    inherited pnlControles: TPanel
      Top = 455
      Width = 731
      ExplicitTop = 455
      ExplicitWidth = 731
      inherited btnFiltrar: TBitBtn
        Top = 73
        Enabled = False
        Visible = False
        ExplicitTop = 73
      end
      inherited btnVisualizar: TBitBtn
        Left = 114
        ExplicitLeft = 114
      end
      inherited btnIncluir: TBitBtn
        Left = 215
        ExplicitLeft = 215
      end
      inherited btnAlterar: TBitBtn
        Left = 316
        ExplicitLeft = 316
      end
      inherited btnExcluir: TBitBtn
        Left = 417
        Top = 73
        Enabled = False
        Visible = False
        ExplicitLeft = 417
        ExplicitTop = 73
      end
      inherited btnCancelar: TBitBtn
        Top = 78
        Enabled = False
        Visible = False
        ExplicitTop = 78
      end
      inherited btnImprimir: TBitBtn
        Top = 78
        Enabled = False
        Visible = False
        ExplicitTop = 78
      end
      inherited btnSair: TBitBtn
        Left = 518
        ExplicitLeft = 518
      end
      inherited btnOpcoes: TcxButton
        Left = 417
        ExplicitLeft = 417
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
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 487
        Width = 487
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 636
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 636
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 731
      Height = 358
      ExplicitTop = 97
      ExplicitWidth = 731
      ExplicitHeight = 358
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
    inherited pnlTitulo: TPanel
      Width = 731
      Caption = 'Cadastro de Estado'
      ExplicitWidth = 731
    end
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
