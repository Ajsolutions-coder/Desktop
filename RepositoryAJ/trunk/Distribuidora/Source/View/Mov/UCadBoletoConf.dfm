inherited FrmCadBoletoConf: TFrmCadBoletoConf
  Caption = 'Boletos Banc'#225'rios'
  ClientHeight = 598
  ClientWidth = 1020
  ExplicitWidth = 1036
  ExplicitHeight = 637
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1020
    Height = 557
    ExplicitWidth = 1020
    ExplicitHeight = 557
    inherited pnlControles: TPanel
      Top = 492
      Width = 1010
      ExplicitTop = 492
      ExplicitWidth = 1010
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
        Left = 409
        LookAndFeel.SkinName = ''
        ExplicitLeft = 409
      end
      inherited btnCancelar: TcxButton
        Left = 308
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 308
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1010
      Visible = False
      ExplicitWidth = 1010
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 208
        Width = 208
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 770
        Width = 770
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
        ExplicitLeft = 1030
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 357
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 967
        LookAndFeel.SkinName = ''
        ExplicitLeft = 967
      end
      inherited btnFiltrar: TcxButton
        Left = 927
        LookAndFeel.SkinName = ''
        WordWrap = True
        ExplicitLeft = 927
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1010
      Height = 390
      ExplicitWidth = 1010
      ExplicitHeight = 390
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
      Top = 465
      Width = 1010
      ExplicitTop = 465
      ExplicitWidth = 1010
      inherited acttb1: TActionToolBar
        Width = 1008
        ExplicitWidth = 1008
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 441
      ExplicitTop = 441
      ExplicitWidth = 1010
      ExplicitHeight = 24
      Width = 1010
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1020
    Caption = 'Configura'#231#245'es de Boletos Banc'#225'rios'
    ExplicitWidth = 1020
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42642.569564594910000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
