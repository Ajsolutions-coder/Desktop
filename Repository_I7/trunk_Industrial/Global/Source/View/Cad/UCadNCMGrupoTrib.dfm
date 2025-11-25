inherited FrmCadNCMGrupoTrib: TFrmCadNCMGrupoTrib
  Caption = 'Sistema de Gest'#227'o - Fiscal'
  OnClose = FormClose
  ExplicitWidth = 1064
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
      inherited btnFiltrar: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnVisualizar: TBitBtn
        Left = 140
        ExplicitLeft = 140
      end
      inherited btnIncluir: TBitBtn
        Left = 241
        ExplicitLeft = 241
      end
      inherited btnAlterar: TBitBtn
        Left = 342
        ExplicitLeft = 342
      end
      inherited btnExcluir: TBitBtn
        Left = 443
        ExplicitLeft = 443
      end
      inherited btnCancelar: TBitBtn
        Left = 668
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 668
        ExplicitTop = 6
      end
      inherited btnImprimir: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnSair: TBitBtn
        Left = 645
        ExplicitLeft = 645
      end
      inherited btnOpcoes: TcxButton
        Left = 544
        ExplicitLeft = 544
      end
    end
    inherited pnlFiltro: TPanel
      inherited chkTodaParte: TcxCheckBox
        Style.IsFontAssigned = True
        ExplicitHeight = 21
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
    inherited pnlTitulo: TPanel
      Caption = 'Cadastro de Grupos de Tributa'#231#245'es'
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419278067130000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
