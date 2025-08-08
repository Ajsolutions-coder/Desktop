inherited frmCadTipoApto: TfrmCadTipoApto
  ClientHeight = 461
  ClientWidth = 634
  OnClose = FormClose
  ExplicitWidth = 650
  ExplicitHeight = 500
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 634
    Height = 420
    ExplicitWidth = 634
    ExplicitHeight = 420
    inherited pnlControles: TPanel
      Top = 328
      Width = 624
      ExplicitTop = 328
      ExplicitWidth = 624
      inherited btnFiltrar: TBitBtn
        Top = 81
        ExplicitTop = 81
      end
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 510
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnImprimir: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 624
      ExplicitWidth = 624
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CODIGO'
          'DESCRICAO'
          'ABREVIATURA')
        Text = 'DESCRICAO'
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 380
        Width = 380
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 529
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 529
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 624
      Height = 272
      ExplicitWidth = 624
      ExplicitHeight = 272
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMTipoApto.dsLISTA_TIPO_APTO
        object gridItensDBTableViewCadastroDBTableView1TAP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_ID'
        end
        object gridItensDBTableViewCadastroDBTableView1TAP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_DESCRICAO'
          Width = 404
        end
        object gridItensDBTableViewCadastroDBTableView1TAP_ABREV: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_ABREV'
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 388
      Width = 624
    end
  end
  inherited pnlTitulo: TPanel
    Width = 634
    Caption = 'Cadastro Tipo de Apartamento'
    ExplicitWidth = 634
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43344.405645879640000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
