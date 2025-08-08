inherited FrmCadNCMGrupoTrib: TFrmCadNCMGrupoTrib
  Caption = 'Sistema de Gest'#227'o - Fiscal'
  OnClose = FormClose
  ExplicitTop = -100
  ExplicitWidth = 1064
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
      ExplicitWidth = 1048
      inherited btnOpcoes: TcxButton
        Left = 544
        ExplicitLeft = 544
      end
      inherited btnVisualizar: TcxButton
        Left = 140
        LookAndFeel.SkinName = ''
        ExplicitLeft = 140
      end
      inherited btnIncluir: TcxButton
        Left = 241
        LookAndFeel.SkinName = ''
        ExplicitLeft = 241
      end
      inherited btnAlterar: TcxButton
        Left = 342
        LookAndFeel.SkinName = ''
        ExplicitLeft = 342
      end
      inherited btnExcluir: TcxButton
        Left = 443
        LookAndFeel.SkinName = ''
        ExplicitLeft = 443
      end
      inherited btnCancelar: TcxButton
        Left = 668
        Top = 6
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 668
        ExplicitTop = 6
      end
      inherited btnImprimir: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnSair: TcxButton
        Left = 645
        LookAndFeel.SkinName = ''
        ExplicitLeft = 645
      end
    end
    inherited pnlFiltro: TPanel
      ExplicitTop = 5
      inherited chkTodaParte: TcxCheckBox
        Style.IsFontAssigned = True
        ExplicitLeft = 953
      end
      inherited edtPesquisa: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar1: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMNCMGrupo.dsLISTA_NCM_GRUPO_TRIB
        object cxgrdCadastroDBTableView1NCMG_ID: TcxGridDBColumn
          DataBinding.FieldName = 'NCMG_ID'
        end
        object cxgrdCadastroDBTableView1NCMG_NCM: TcxGridDBColumn
          DataBinding.FieldName = 'NCMG_NCM'
          Width = 73
        end
        object cxgrdCadastroDBTableView1NCMG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'NCMG_DESCRICAO'
          Width = 591
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419278067130000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
