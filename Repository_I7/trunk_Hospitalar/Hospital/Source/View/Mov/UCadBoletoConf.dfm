inherited FrmCadBoletoConf: TFrmCadBoletoConf
  Caption = 'Configura'#231#227'o Boletos'
  ClientWidth = 1024
  ExplicitWidth = 1040
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1024
    ExplicitWidth = 1024
    inherited pnlControles: TPanel
      Width = 1014
      ExplicitWidth = 1014
      inherited btnIncluir: TcxButton
        Left = 207
        LookAndFeel.SkinName = ''
        ExplicitLeft = 207
      end
      inherited btnAlterar: TcxButton
        Left = 308
        LookAndFeel.SkinName = ''
        ExplicitLeft = 308
      end
      inherited btnVisualizar: TcxButton
        Left = 106
        LookAndFeel.SkinName = ''
        ExplicitLeft = 106
      end
      inherited btnExcluir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
        ExplicitLeft = 409
      end
      inherited btnCancelar: TcxButton
        Left = 5
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 5
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1014
      ExplicitWidth = 1014
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 770
        Width = 770
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 919
        Style.IsFontAssigned = True
        ExplicitLeft = 919
      end
      inherited btnFiltrar: TcxButton
        Left = 850
        Enabled = False
        LookAndFeel.SkinName = ''
        WordWrap = True
        ExplicitLeft = 850
      end
      inherited btnConfigura: TcxButton
        Left = 932
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 932
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1014
      ExplicitWidth = 1014
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMBoleto.dsLISTA_BOLETO_CONF
        object cxgrdCadastroDBTableView1BOLC_PADRAO: TcxGridDBColumn
          DataBinding.FieldName = 'BOLC_PADRAO'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 51
        end
        object cxgrdCadastroDBTableView1BOLC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'BOLC_ID'
          Width = 55
        end
        object cxgrdCadastroDBTableView1BOLC_CEDENTE_CONVENIO: TcxGridDBColumn
          DataBinding.FieldName = 'BOLC_CEDENTE_CONVENIO'
          Width = 85
        end
        object cxgrdCadastroDBTableView1BOLC_CARTEIRA: TcxGridDBColumn
          DataBinding.FieldName = 'BOLC_CARTEIRA'
          Width = 51
        end
        object cxgrdCadastroDBTableView1AGENCIA: TcxGridDBColumn
          DataBinding.FieldName = 'AGENCIA'
          Width = 67
        end
        object cxgrdCadastroDBTableView1CONTA: TcxGridDBColumn
          DataBinding.FieldName = 'CONTA'
          Width = 74
        end
        object cxgrdCadastroDBTableView1BOLC_BANCO: TcxGridDBColumn
          DataBinding.FieldName = 'BOLC_BANCO'
          Width = 50
        end
        object cxgrdCadastroDBTableView1BOLC_BANCO_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'BOLC_BANCO_NOME'
          Width = 229
        end
        object cxgrdCadastroDBTableView1BOLC_CEDENTE_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'BOLC_CEDENTE_NOME'
          Width = 213
        end
        object cxgrdCadastroDBTableView1BOLC_CEDENTE_CNPJ_CPF: TcxGridDBColumn
          DataBinding.FieldName = 'BOLC_CEDENTE_CNPJ_CPF'
          Width = 107
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 1014
      ExplicitWidth = 1014
      inherited acttb1: TActionToolBar
        Width = 1012
        ExplicitWidth = 1012
      end
    end
    inherited pgbStatus: TcxProgressBar
      Style.IsFontAssigned = True
      Width = 1014
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1024
    Caption = 'Configura'#231#245'es de Boletos Banc'#225'rios'
    ExplicitWidth = 1024
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42642.569564594910000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
