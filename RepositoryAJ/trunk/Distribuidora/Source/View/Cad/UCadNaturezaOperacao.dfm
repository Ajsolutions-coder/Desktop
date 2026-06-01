inherited FrmCadNaturezaOperacao: TFrmCadNaturezaOperacao
  Caption = 'Natureza de Opera'#231#227'o'
  ClientHeight = 476
  ClientWidth = 986
  OnClose = FormClose
  ExplicitWidth = 1002
  ExplicitHeight = 515
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 986
    Height = 435
    ExplicitWidth = 986
    ExplicitHeight = 435
    inherited pnlControles: TPanel
      Top = 346
      Width = 976
      ExplicitTop = 346
      ExplicitWidth = 976
      object bvl1: TBevel [0]
        Left = 150
        Top = 1
        Width = 2
        Height = 56
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 245
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 346
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 144
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 447
      end
      inherited btnCancelar: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 749
      end
      inherited btnImprimir: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 850
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        ExplicitLeft = 548
      end
      inherited btnSair: TcxButton
        Left = 509
        LookAndFeel.SkinName = ''
        TabOrder = 8
        ExplicitLeft = 648
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
        TabOrder = 7
      end
    end
    inherited pnlFiltro: TPanel
      Width = 976
      ExplicitWidth = 976
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'DESCRI'#199#195'O NFE'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
        ExplicitWidth = 105
        Width = 105
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 762
        Width = 762
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
        ExplicitLeft = 1030
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnConfigura: TcxButton
        Left = 933
        LookAndFeel.SkinName = ''
        ExplicitLeft = 933
      end
      inherited btnFiltrar: TcxButton
        Left = 893
        LookAndFeel.SkinName = ''
        ExplicitLeft = 893
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 976
      Height = 268
      ExplicitWidth = 976
      ExplicitHeight = 268
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMNaturezaOperacao.dsLISTA_NAT_OP
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'NOP_ID'
            Column = cxgrdCadastroDBTableView1NOP_STATUS
          end>
        object cxgrdCadastroDBTableView1NOP_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilImagens
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 30
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 31
              Value = 'I'
            end>
          Properties.PopupAlignment = taCenter
          Properties.ShowDescriptions = False
          Width = 47
        end
        object cxgrdCadastroDBTableView1NOP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_ID'
          Width = 54
        end
        object cxgrdCadastroDBTableView1NOP_TIPO: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_TIPO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'ENTRADA'
              ImageIndex = 0
              Value = 'E'
            end
            item
              Description = 'SA'#205'DA'
              Value = 'S'
            end>
          Properties.PopupAlignment = taCenter
          Width = 79
        end
        object cxgrdCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_DESCRICAO'
          Width = 253
        end
        object cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_DESCRICAO_NF'
          Width = 260
        end
        object cxgrdCadastroDBTableView1NOP_CFOP: TcxGridDBColumn
          Caption = 'CFOP Padr'#227'o'
          DataBinding.FieldName = 'NOP_CFOP'
          Width = 76
        end
        object cxgrdCadastroDBTableView1NOP_CFOP_GRUPO: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_CFOP_GRUPO'
        end
        object cxgrdCadastroDBTableView1CFOPG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CFOPG_DESCRICAO'
          Width = 181
        end
        object cxgrdCadastroDBTableView1NOP_EMITIR_RECEBER: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_EMITIR_RECEBER'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'EMITIR'
              ImageIndex = 0
              Value = 'E'
            end
            item
              Description = 'RECEBER'
              Value = 'R'
            end>
          Width = 82
        end
        object cxgrdCadastroDBTableView1NOP_DESTINATARIO_REMETENTE: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_DESTINATARIO_REMETENTE'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'FORNECEDOR'
              ImageIndex = 0
              Value = 'F'
            end
            item
              Description = 'CLIENTE'
              Value = 'C'
            end>
          Width = 127
        end
        object cxgrdCadastroDBTableView1NOP_CST: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_CST'
          Visible = False
          Width = 25
        end
        object cxgrdCadastroDBTableView1NOP_GERA_FINANCEIRO: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_GERA_FINANCEIRO'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 85
        end
        object cxgrdCadastroDBTableView1NOP_MOVIMENTA_ESTOQUE: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_MOVIMENTA_ESTOQUE'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 100
        end
        object cxgrdCadastroDBTableView1NOP_MENSAGEM: TcxGridDBColumn
          Caption = 'Mensagem Padr'#227'o'
          DataBinding.FieldName = 'NOP_MENSAGEM'
        end
        object cxgrdCadastroDBTableView1NOP_CONTA_CREDITO_AVISTA: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_CONTA_CREDITO_AVISTA'
          Visible = False
          Width = 109
        end
        object cxgrdCadastroDBTableView1NOP_CONTA_CREDITO_APRAZO: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_CONTA_CREDITO_APRAZO'
          Visible = False
          Width = 112
        end
        object cxgrdCadastroDBTableView1NOP_CONTA_CREDITO_CARTAO: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_CONTA_CREDITO_CARTAO'
          Visible = False
          Width = 109
        end
        object cxgrdCadastroDBTableView1NOP_CONTA_DEBITO_AVISTA: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_CONTA_DEBITO_AVISTA'
          Visible = False
          Width = 116
        end
        object cxgrdCadastroDBTableView1NOP_CONTA_DEBITO_APRAZO: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_CONTA_DEBITO_APRAZO'
          Visible = False
          Width = 108
        end
        object cxgrdCadastroDBTableView1NOP_CONTA_DEBITO_CARTAO: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_CONTA_DEBITO_CARTAO'
          Visible = False
          Width = 105
        end
        object cxgrdCadastroDBTableView1NOP_CALCULA_ICMS: TcxGridDBColumn
          Caption = 'Calcular ICMS'
          DataBinding.FieldName = 'NOP_CALCULA_ICMS'
          Visible = False
          Width = 109
        end
        object cxgrdCadastroDBTableView1NOP_PADRAO: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_PADRAO'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 40
        end
        object cxgrdCadastroDBTableView1NOP_EXPORTAR: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_EXPORTAR'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 48
        end
        object cxgrdCadastroDBTableView1NOP_ALIQ_CREDITO_ICMS: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_ALIQ_CREDITO_ICMS'
          Visible = False
        end
        object cxgrdCadastroDBTableView1NOP_PEDIR_LIBERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_PEDIR_LIBERACAO'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 93
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 319
      Width = 976
      ExplicitTop = 319
      ExplicitWidth = 976
      inherited acttb1: TActionToolBar
        Width = 974
        ActionManager = actnmngrLegenda
        ExplicitWidth = 974
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 406
      ExplicitTop = 406
      ExplicitWidth = 976
      ExplicitHeight = 24
      Width = 976
    end
  end
  inherited pnlTitulo: TPanel
    Width = 986
    Caption = 'Cadastro de Natureza de Opera'#231#227'o'
    ExplicitWidth = 986
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 240
    Top = 224
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42461.649704409720000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited tmrPesquisa: TTimer
    OnTimer = nil
  end
  object actnmngrLegenda: TActionManager
    ActionBars = <
      item
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = actAtivo
                Caption = '&Ativo'
                ImageIndex = 1
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = actAtivo
                Caption = '&Ativo'
                ImageIndex = 1
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilImagens
    Left = 752
    Top = 352
    StyleName = 'Platform Default'
    object actAtivo: TAction
      Category = 'Legenda'
      Caption = 'Ativo'
      ImageIndex = 30
      OnExecute = actAtivoExecute
    end
    object actInativo: TAction
      Category = 'Legenda'
      Caption = 'Inativo'
      ImageIndex = 31
      OnExecute = actInativoExecute
    end
  end
end
