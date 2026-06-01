inherited FrmMovMovimentoConta: TFrmMovMovimentoConta
  Caption = 'Movimentos de Contas'
  ClientWidth = 1084
  OnClose = FormClose
  ExplicitWidth = 1100
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1084
    ExplicitWidth = 1084
    inherited pnlControles: TPanel
      Width = 1074
      ExplicitWidth = 1074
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
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnCancelar: TcxButton
        Left = 308
        LookAndFeel.SkinName = ''
        ExplicitLeft = 308
      end
      inherited btnImprimir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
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
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1074
      ExplicitWidth = 1074
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 12
        Width = 12
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 971
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 298
        Width = 298
      end
      inherited btnConfigura: TcxButton
        Left = 1031
        LookAndFeel.SkinName = ''
      end
      inherited btnFiltrar: TcxButton
        Left = 991
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 991
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1074
      Height = 383
      ExplicitWidth = 1074
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMMovimentoConta.dsLISTA_MOVIMENTO_CONTA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'MOV_VALOR'
            Column = cxgrdCadastroDBTableView1MOV_VALOR
          end
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'MOV_ID'
            Column = cxgrdCadastroDBTableView1MOV_STATUS
          end>
        object cxgrdCadastroDBTableView1MOV_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'AGENDADO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'COMPENSADO'
              ImageIndex = 1
              Value = 'P'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 2
              Value = 'C'
            end>
          Properties.ShowDescriptions = False
          Width = 46
        end
        object cxgrdCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_DT_EMISSAO'
          Width = 83
        end
        object cxgrdCadastroDBTableView1MOV_ID: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_ID'
        end
        object cxgrdCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_HISTORICO'
          Width = 318
        end
        object cxgrdCadastroDBTableView1MOV_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_VALOR'
          Styles.Content = cxstylCor3
          Width = 85
        end
        object cxgrdCadastroDBTableView1MOV_CONTA_DEBITO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_CONTA_DEBITO'
          Width = 79
        end
        object cxgrdCadastroDBTableView1PLC_CODIGO_DB: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_CODIGO_DB'
        end
        object cxgrdCadastroDBTableView1PLC_DESCRICAO_DB: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_DESCRICAO_DB'
          Width = 199
        end
        object cxgrdCadastroDBTableView1MOV_CONTA_CREDITO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_CONTA_CREDITO'
          Width = 78
        end
        object cxgrdCadastroDBTableView1PLC_CODIGO_CR: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_CODIGO_CR'
          Width = 107
        end
        object cxgrdCadastroDBTableView1PLC_DESCRICAO_CR: TcxGridDBColumn
          DataBinding.FieldName = 'PLC_DESCRICAO_CR'
          Width = 210
        end
        object cxgrdCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_DT_COMPENSADO'
          Width = 95
        end
        object cxgrdCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_DT_AGENDADO'
          Width = 98
        end
        object cxgrdCadastroDBTableView1MOV_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_DT_LANCAMENTO'
        end
        object cxgrdCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_USUARIO'
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 225
        end
        object cxgrdCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_ORIGEM'
          Width = 135
        end
        object cxgrdCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn
          DataBinding.FieldName = 'MOV_ID_ORIGEM'
          Width = 74
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 1074
      inherited acttb1: TActionToolBar
        Width = 1072
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 434
      Width = 1074
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1084
    Caption = 'Movimentos de Contas'
    ExplicitWidth = 1084
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.439940231480000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
    DesignInfo = 12583088
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 176
    Top = 256
  end
end
