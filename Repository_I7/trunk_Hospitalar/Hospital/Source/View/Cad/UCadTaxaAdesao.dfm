inherited frmCadTaxaAdesao: TfrmCadTaxaAdesao
  Caption = 'Taxa Ades'#227'o'
  ClientWidth = 694
  ExplicitWidth = 706
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 694
    ExplicitWidth = 1147
    ExplicitHeight = 556
    inherited pnlControles: TPanel
      Width = 684
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        Align = alNone
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnVisualizar: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnExcluir: TcxButton
        Align = alNone
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnCancelar: TcxButton
        Align = alNone
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnImprimir: TcxButton
        Left = 207
        LookAndFeel.SkinName = ''
        OnClick = btnImprimirClick
      end
      inherited btnOpcoes: TcxButton
        Left = 308
      end
      inherited btnSair: TcxButton
        Left = 408
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 684
      ExplicitWidth = 1137
      inherited lb1: TLabel
        Left = -7
      end
      inherited cbbFiltro: TcxComboBox
        Width = 0
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 581
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Width = 0
      end
      inherited btnFiltrar: TcxButton
        Left = 520
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnConfigura: TcxButton
        Left = 602
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 527
        ExplicitTop = 1
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 684
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMRecebimento.dsLISTA_ADESAO
        object cxgrdbclmnCadastroDBTableView1REC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'REC_ID'
        end
        object cxgrdbclmnCadastroDBTableView1REC_DT_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'REC_DT_EMISSAO'
          Width = 74
        end
        object cxgrdbclmnCadastroDBTableView1REC_DOCUMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'REC_DOCUMENTO'
        end
        object cxgrdbclmnCadastroDBTableView1REC_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'REC_VALOR'
        end
        object cxgrdbclmnCadastroDBTableView1REC_OBSERVACAO: TcxGridDBColumn
          Caption = 'Hist'#243'rico'
          DataBinding.FieldName = 'REC_OBSERVACAO'
          Width = 268
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 684
      inherited acttb1: TActionToolBar
        Width = 682
      end
    end
    inherited pgbStatus: TcxProgressBar
      Width = 684
    end
  end
  inherited pnlTitulo: TPanel
    Width = 694
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 45943.641830763890000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
