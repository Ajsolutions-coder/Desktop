inherited FrmCadPecasCliente: TFrmCadPecasCliente
  ClientHeight = 670
  ClientWidth = 1190
  OnClose = FormClose
  ExplicitWidth = 1202
  ExplicitHeight = 708
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1190
    Height = 629
    ExplicitWidth = 1186
    ExplicitHeight = 628
    inherited pnlControles: TPanel
      Top = 564
      Width = 1180
      ExplicitTop = 563
      ExplicitWidth = 1176
      object bvl1: TBevel [0]
        Left = 107
        Top = 1
        Width = 2
        Height = 56
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 203
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 304
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 102
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 405
      end
      inherited btnCancelar: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 707
      end
      inherited btnImprimir: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 808
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 607
      end
      inherited btnSair: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
        TabOrder = 8
        ExplicitLeft = 506
      end
      inherited btn1: TBitBtn
        TabOrder = 7
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1180
      ExplicitWidth = 1176
      DesignSize = (
        1180
        46)
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO'
          'NR DE S'#201'RIE'
          'NOME CLIENTE'
          'DESCRI'#199#195'O PRODUTO')
        Text = 'DESCRI'#199#195'O'
        ExplicitWidth = 132
        Width = 136
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
        ExplicitLeft = 1026
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 353
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 1137
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 1133
      end
      inherited btnFiltrar: TcxButton
        Left = 1097
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1093
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1180
      Height = 486
      ExplicitWidth = 1176
      ExplicitHeight = 485
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMPecaCliente.dsLISTA_PECA_CLIENTE
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'PCA_ID'
            Column = cxgrdCadastroDBTableView1PCA_ID
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'PCA_ID'
            Column = cxgrdCadastroDBTableView1PCA_ID
          end>
        object cxgrdCadastroDBTableView1PCA_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'PCA_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 2
              Value = 'I'
            end>
          Properties.ShowDescriptions = False
          Width = 48
        end
        object cxgrdCadastroDBTableView1PCA_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PCA_ID'
        end
        object cxgrdCadastroDBTableView1PCA_SEQUENCIA: TcxGridDBColumn
          DataBinding.FieldName = 'PCA_SEQUENCIA'
        end
        object cxgrdCadastroDBTableView1PCA_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PCA_DESCRICAO'
          Width = 270
        end
        object cxgrdCadastroDBTableView1PCA_PRODUTO: TcxGridDBColumn
          DataBinding.FieldName = 'PCA_PRODUTO'
        end
        object cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_DESCRICAO'
          Width = 197
        end
        object cxgrdCadastroDBTableView1PCA_CLIENTE: TcxGridDBColumn
          DataBinding.FieldName = 'PCA_CLIENTE'
        end
        object cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
          Width = 224
        end
        object cxgrdCadastroDBTableView1PCA_NUMERO_SERIE: TcxGridDBColumn
          DataBinding.FieldName = 'PCA_NUMERO_SERIE'
          Width = 123
        end
        object cxgrdCadastroDBTableView1PCA_QTE_OCORRENCIAS: TcxGridDBColumn
          DataBinding.FieldName = 'PCA_QTE_OCORRENCIAS'
          Width = 96
        end
        object cxgrdCadastroDBTableView1PCA_NUMERO_MAX: TcxGridDBColumn
          DataBinding.FieldName = 'PCA_NUMERO_MAX'
          Width = 109
        end
        object cxgrdCadastroDBTableView1PCA_DT_PRIMEIRA_OC: TcxGridDBColumn
          DataBinding.FieldName = 'PCA_DT_PRIMEIRA_OC'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PCA_DT_ULT_OC: TcxGridDBColumn
          DataBinding.FieldName = 'PCA_DT_ULT_OC'
          Width = 120
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 537
      Width = 1180
      ExplicitTop = 536
      ExplicitWidth = 1176
      inherited acttb1: TActionToolBar
        Width = 1178
        ExplicitWidth = 1174
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1190
    Caption = 'Cadastro de Pe'#231'as por Cliente'
    ExplicitWidth = 1186
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42482.627758333340000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
