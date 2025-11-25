inherited FrmCadNCMGrupoTrib: TFrmCadNCMGrupoTrib
  Caption = 'Sistema de Gest'#227'o - Fiscal'
  OnClose = FormClose
  ExplicitTop = -84
  ExplicitWidth = 1064
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
      ExplicitWidth = 1048
      inherited btnFiltrar: TBitBtn
        Top = 73
        Enabled = False
        Visible = False
        ExplicitTop = 73
      end
      inherited btnVisualizar: TBitBtn
        Left = 221
        ExplicitLeft = 221
      end
      inherited btnIncluir: TBitBtn
        Left = 322
        ExplicitLeft = 322
      end
      inherited btnAlterar: TBitBtn
        Left = 423
        ExplicitLeft = 423
      end
      inherited btnExcluir: TBitBtn
        Left = 524
        ExplicitLeft = 524
      end
      inherited btnCancelar: TBitBtn
        Left = 668
        Top = 69
        Enabled = False
        Visible = False
        ExplicitLeft = 668
        ExplicitTop = 69
      end
      inherited btnImprimir: TBitBtn
        Top = 69
        Enabled = False
        Visible = False
        ExplicitTop = 69
      end
      inherited btnSair: TBitBtn
        Left = 726
        ExplicitLeft = 726
      end
      inherited btnOpcoes: TcxButton
        Left = 625
        ExplicitLeft = 625
      end
    end
    inherited pnlFiltro: TPanel
      inherited chkTodaParte: TcxCheckBox
        Style.IsFontAssigned = True
        ExplicitLeft = 953
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      ExplicitTop = 97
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
      ExplicitWidth = 1048
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.590532870370000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
