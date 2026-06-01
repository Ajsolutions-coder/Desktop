inherited FrmMovHospedagemPeriodo: TFrmMovHospedagemPeriodo
  Caption = 'Movimenta'#231#227'o Hospedagens'
  ClientHeight = 761
  ClientWidth = 1184
  OnClose = FormClose
  ExplicitWidth = 1200
  ExplicitHeight = 800
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1184
    Height = 720
    ExplicitWidth = 1184
    ExplicitHeight = 720
    inherited pnlControles: TPanel
      Top = 661
      Width = 1174
      Height = 54
      ExplicitTop = 661
      ExplicitWidth = 1174
      ExplicitHeight = 54
      inherited btnIncluir: TcxButton
        Height = 47
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        Height = 47
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        Height = 47
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        Height = 47
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 711
        Height = 47
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnImprimir: TcxButton
        Left = 409
        Height = 47
        LookAndFeel.SkinName = ''
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        Height = 47
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        Height = 47
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1174
      ExplicitWidth = 1174
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 112
        Width = 112
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1071
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 398
        Width = 398
      end
      inherited btnConfigura: TcxButton
        Left = 1131
        LookAndFeel.SkinName = ''
      end
      inherited btnFiltrar: TcxButton
        Left = 3
        Align = alLeft
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 3
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1174
      Height = 559
      ExplicitWidth = 1174
      ExplicitHeight = 559
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMHospedagem.dsLISTA_HOSPEDAGEM_PERIODO
        object cxgrdCadastroDBTableView1HOS_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'RESERVADO'
              ImageIndex = 6
              Value = 'R'
            end
            item
              Description = 'OCUPADO'
              ImageIndex = 1
            end
            item
              Description = 'FINALIZADO'
              ImageIndex = 4
              Value = 'F'
            end>
          Properties.ShowDescriptions = False
          Width = 59
        end
        object cxgrdCadastroDBTableView1HOS_ID: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_ID'
          Width = 101
        end
        object cxgrdCadastroDBTableView1HOS_APARTAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_APARTAMENTO'
        end
        object cxgrdCadastroDBTableView1AP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'AP_DESCRICAO'
          Visible = False
          Width = 135
        end
        object cxgrdCadastroDBTableView1TAP_ABREV: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_ABREV'
          Width = 80
        end
        object cxgrdCadastroDBTableView1HOS_DT_INICIO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_INICIO'
          Width = 89
        end
        object cxgrdCadastroDBTableView1HOS_HR_INICIO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_HR_INICIO'
          Width = 101
        end
        object cxgrdCadastroDBTableView1HOS_DT_TERMINO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_TERMINO'
          Width = 89
        end
        object cxgrdCadastroDBTableView1HOS_HR_TERMINO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_HR_TERMINO'
          Width = 95
        end
        object cxgrdCadastroDBTableView1HOS_DT_CHEGADA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_CHEGADA'
          Width = 125
        end
        object cxgrdCadastroDBTableView1HOS_HR_CHEGADA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_HR_CHEGADA'
          Width = 87
        end
        object cxgrdCadastroDBTableView1HOS_DT_SAIDA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_SAIDA'
          Width = 76
        end
        object cxgrdCadastroDBTableView1HOS_HR_SAIDA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_HR_SAIDA'
          Width = 58
        end
        object cxgrdCadastroDBTableView1HOS_CLIENTE: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_CLIENTE'
        end
        object cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
        end
        object cxgrdCadastroDBTableView1HOS_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_LANCAMENTO'
        end
        object cxgrdCadastroDBTableView1HOS_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_USUARIO'
        end
        object cxgrdCadastroDBTableView1HOS_PESSOA_RESERVOU: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_PESSOA_RESERVOU'
        end
        object cxgrdCadastroDBTableView1HOS_TELEFONE_RESERVOU: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_TELEFONE_RESERVOU'
        end
        object cxgrdCadastroDBTableView1HOS_QTDE_HOSPEDE: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_QTDE_HOSPEDE'
          Width = 163
        end
        object cxgrdCadastroDBTableView1TAP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_DESCRICAO'
          Width = 292
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_DIARIA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_DIARIA'
          Styles.Content = cxstylCor3
        end
        object cxgrdCadastroDBTableView1HOS_DESCONTO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DESCONTO'
          Styles.Content = cxstylCor3
        end
        object cxgrdCadastroDBTableView1HOS_TOTAL_DIARIA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_TOTAL_DIARIA'
          Styles.Content = cxstylCor3
        end
        object cxgrdCadastroDBTableView1HOS_TOTAL_PRODUTOS: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_TOTAL_PRODUTOS'
          Styles.Content = cxstylCor3
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_TOTAL'
          Styles.Content = cxstylCor3
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_RECEBER: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_RECEBER'
          Styles.Content = cxstylCor3
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_RECEBIDO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_RECEBIDO'
          Styles.Content = cxstylCor3
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_ACRESCIMO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_ACRESCIMO'
          Styles.Content = cxstylCor3
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_DESCONTO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_DESCONTO'
          Styles.Content = cxstylCor3
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_DIFERENCA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_DIFERENCA'
          Styles.Content = cxstylCor3
        end
        object cxgrdCadastroDBTableView1HOS_CAIXA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_CAIXA'
        end
        object cxgrdCadastroDBTableView1HOS_DIAS: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DIAS'
        end
        object cxgrdCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CAX_DESCRICAO'
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 634
      Width = 1174
      inherited acttb1: TActionToolBar
        Width = 1172
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 610
      Width = 1174
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1184
    Caption = 'Movimenta'#231#227'o Hospedagens'
    ExplicitWidth = 1184
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43452.888367569450000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
