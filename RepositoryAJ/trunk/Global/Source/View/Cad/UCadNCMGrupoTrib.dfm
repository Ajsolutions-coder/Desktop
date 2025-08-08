inherited FrmCadNCMGrupoTrib: TFrmCadNCMGrupoTrib
  ClientHeight = 599
  OnClose = FormClose
  ExplicitWidth = 1163
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 558
    ExplicitHeight = 558
    inherited pnlControles: TPanel
      Top = 493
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
        Left = 409
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 388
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
    inherited pnlButoon: TPanel
      Top = 466
    end
    inherited pgbStatus: TcxProgressBar
      Top = 445
      ExplicitWidth = 1141
    end
  end
  inherited pnlTitulo: TPanel
    Caption = 'Cadastro de Grupos de Tributa'#231#245'es'
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419278067130000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
