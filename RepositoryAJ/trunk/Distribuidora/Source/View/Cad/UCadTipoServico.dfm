inherited FrmCadTipoServico: TFrmCadTipoServico
  Caption = 'Tipo de Servi'#231'o'
  OnClose = FormClose
  TextHeight = 13
  inherited pnlDados: TPanel
    ExplicitWidth = 1151
    inherited pnlControles: TPanel
      ExplicitTop = 485
      ExplicitWidth = 1141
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
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnSair: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
        ExplicitLeft = 409
      end
    end
    inherited pnlFiltro: TPanel
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1055
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 973
      end
    end
    inherited cxgrdCadastro: TcxGrid
      ExplicitWidth = 1141
      ExplicitHeight = 407
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMTipoServico.dsLISTA_TIPO_SERVICO
        object cxgrdCadastroDBTableView1TPS_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TPS_ID'
          Width = 96
        end
        object cxgrdCadastroDBTableView1TPS_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'TPS_DESCRICAO'
          Width = 609
        end
      end
    end
    inherited pnlButoon: TPanel
      ExplicitTop = 458
      ExplicitWidth = 1141
    end
  end
  inherited pnlTitulo: TPanel
    Caption = 'Cadastro de Tipos de Servi'#231'os'
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42482.583628750000000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
