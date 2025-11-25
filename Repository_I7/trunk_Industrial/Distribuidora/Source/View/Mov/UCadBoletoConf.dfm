inherited FrmCadBoletoConf: TFrmCadBoletoConf
  Caption = 'Sistema de Gest'#227'o Comercial - Financeiro'
  ClientWidth = 1024
  ExplicitWidth = 1040
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1024
    ExplicitWidth = 1024
    inherited pnlControles: TPanel
      Width = 1014
      ExplicitWidth = 1014
      inherited btnFiltrar: TBitBtn
        Left = 36
        Top = 6
        Enabled = False
        Visible = False
        WordWrap = True
        ExplicitLeft = 36
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 154
        ExplicitLeft = 154
      end
      inherited btnIncluir: TBitBtn
        Left = 255
        ExplicitLeft = 255
      end
      inherited btnAlterar: TBitBtn
        Left = 356
        ExplicitLeft = 356
      end
      inherited btnExcluir: TBitBtn
        Left = 457
        ExplicitLeft = 457
      end
      inherited btnCancelar: TBitBtn
        Left = 48
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 48
        ExplicitTop = 6
      end
      inherited btnImprimir: TBitBtn
        Left = 558
        ExplicitLeft = 558
      end
      inherited btnSair: TBitBtn
        Left = 760
        ExplicitLeft = 760
      end
      inherited btnOpcoes: TcxButton
        Left = 659
        ExplicitLeft = 659
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1014
      Visible = False
      ExplicitWidth = 1014
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 770
        Width = 770
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 919
        Style.IsFontAssigned = True
        ExplicitLeft = 919
        ExplicitHeight = 21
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
        object cxgrdbclmnCadastroDBTableView1BOLC_PADRAO_GERENCIAL: TcxGridDBColumn
          DataBinding.FieldName = 'BOLC_PADRAO_GERENCIAL'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 56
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
    inherited pnlTitulo: TPanel
      Width = 1014
      Caption = 'Configura'#231#245'es de Boletos Banc'#225'rios'
      ExplicitWidth = 1014
    end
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
