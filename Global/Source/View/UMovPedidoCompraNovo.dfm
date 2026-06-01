inherited FrmMovPedidoCompraNovo: TFrmMovPedidoCompraNovo
  Caption = 'Pedido de Compra'
  ClientHeight = 611
  ClientWidth = 1306
  ExplicitWidth = 1322
  ExplicitHeight = 650
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1306
    Height = 570
    ExplicitWidth = 1306
    ExplicitHeight = 570
    inherited pnlControles: TPanel
      Top = 505
      Width = 1296
      ExplicitTop = 505
      ExplicitWidth = 1296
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
        Left = 611
        LookAndFeel.SkinName = ''
        TabOrder = 6
        ExplicitLeft = 611
      end
      inherited btnImprimir: TcxButton
        Left = 712
        LookAndFeel.SkinName = ''
        TabOrder = 7
        OnClick = btnImprimirClick
        ExplicitLeft = 712
      end
      inherited btnOpcoes: TcxButton
        Left = 813
        LookAndFeel.SkinName = ''
        LookAndFeel.SkinName = ''
        TabOrder = 10
        ExplicitLeft = 813
      end
      inherited btnSair: TcxButton
        Left = 913
        LookAndFeel.SkinName = ''
        TabOrder = 9
        ExplicitLeft = 913
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
      object btnEnviar: TcxButton
        Left = 409
        Top = 2
        Width = 101
        Height = 53
        Align = alLeft
        Caption = 'Enviar [F7]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = 'UserSkin'
        OptionsImage.ImageIndex = 111
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 4
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnEnviarClick
      end
      object btnReceber: TcxButton
        Left = 510
        Top = 2
        Width = 101
        Height = 53
        Align = alLeft
        Caption = 'Receber [F9]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = 'UserSkin'
        OptionsImage.ImageIndex = 112
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 5
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnReceberClick
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1296
      ExplicitWidth = 1296
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 234
        Width = 234
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1193
        ExplicitLeft = 1193
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 520
        Width = 520
      end
      inherited btnConfigura: TcxButton
        Left = 1253
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1253
      end
      inherited btnFiltrar: TcxButton
        Left = 1213
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1213
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1296
      Height = 403
      ExplicitWidth = 1296
      ExplicitHeight = 403
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        OnFocusedRecordChanged = cxgrdCadastroDBTableView1FocusedRecordChanged
        DataController.DataSource = DMPedidoCompra.dsLISTA_PEDIDO_COMPRA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'PDC_ID'
            Column = cxgrdCadastroDBTableView1PDC_STATUS
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'PDC_VALOR_PEDIDO'
            Column = cxgrdCadastroDBTableView1PDC_VALOR_PEDIDO
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'PDC_VALOR_RECEBIDO'
            Column = cxgrdCadastroDBTableView1PDC_VALOR_RECEBIDO
          end>
        object cxgrdCadastroDBTableView1PDC_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ABERTO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'RECEBIDO'
              ImageIndex = 1
              Value = 'R'
            end
            item
              Description = 'COLETANDO'
              ImageIndex = 3
              Value = 'L'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 2
              Value = 'C'
            end
            item
              Description = 'ENVIADO'
              ImageIndex = 4
              Value = 'E'
            end
            item
              Description = 'COTA'#199#195'O'
              ImageIndex = 5
              Value = 'T'
            end
            item
              Description = 'TRANSFERIDO'
              ImageIndex = 6
              Value = 'D'
            end>
          Properties.ShowDescriptions = False
          Options.Editing = False
          Width = 44
        end
        object cxgrdCadastroDBTableView1PDC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_ID'
          Options.Editing = False
          Width = 71
        end
        object cxgrdCadastroDBTableView1PDC_COTACAO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_COTACAO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1PDC_DT_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_DT_EMISSAO'
          Options.Editing = False
          Width = 78
        end
        object cxgrdCadastroDBTableView1PDC_DT_ENVIO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_DT_ENVIO'
          Options.Editing = False
          Width = 73
        end
        object cxgrdCadastroDBTableView1PDC_DT_RECEBIMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_DT_RECEBIMENTO'
          Options.Editing = False
          Width = 90
        end
        object cxgrdCadastroDBTableView1PDC_VALOR_PEDIDO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_VALOR_PEDIDO'
          DataBinding.IsNullValueType = True
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 76
        end
        object cxgrdCadastroDBTableView1PDC_VALOR_RECEBIDO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_VALOR_RECEBIDO'
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 94
        end
        object cxgrdCadastroDBTableView1PDC_SITUACAO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_SITUACAO'
          DataBinding.IsNullValueType = True
        end
        object cxgrdCadastroDBTableView1SIT_COR: TcxGridDBColumn
          Caption = 'Cor da Situa'#231#227'o'
          DataBinding.FieldName = 'SIT_COR'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxColorComboBoxProperties'
          Properties.CustomColors = <>
          Properties.ShowDescriptions = False
          Width = 85
        end
        object cxgrdCadastroDBTableView1SIT_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'SIT_DESCRICAO'
          DataBinding.IsNullValueType = True
          Width = 190
        end
        object cxgrdCadastroDBTableView1PDC_FORNECEDOR: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_FORNECEDOR'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PES_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'PES_RSOCIAL_NOME'
          DataBinding.IsNullValueType = True
          Options.Editing = False
          Width = 141
        end
        object cxgrdCadastroDBTableView1PDC_NATUREZA_OPERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_NATUREZA_OPERACAO'
          DataBinding.IsNullValueType = True
          Options.Editing = False
          Width = 86
        end
        object cxgrdCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'NOP_DESCRICAO'
          DataBinding.IsNullValueType = True
          Options.Editing = False
          Width = 176
        end
        object cxgrdCadastroDBTableView1PDC_VALOR_DESCONTO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_VALOR_DESCONTO'
          Options.Editing = False
          Width = 94
        end
        object cxgrdCadastroDBTableView1PDC_VALOR_FRETE: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_VALOR_FRETE'
          Options.Editing = False
          Width = 90
        end
        object cxgrdCadastroDBTableView1PDC_VALOR_DESPESAS: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_VALOR_DESPESAS'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PDC_VALOR_IPI: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_VALOR_IPI'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PDC_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_DT_LANCAMENTO'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PDC_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_USUARIO'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PDC_PEDIDO_FORN: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_PEDIDO_FORN'
          DataBinding.IsNullValueType = True
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PDC_PESO_BRUTO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_PESO_BRUTO'
          DataBinding.IsNullValueType = True
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PDC_PESO_LIQUIDO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_PESO_LIQUIDO'
          DataBinding.IsNullValueType = True
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PDC_METRAGEM_CUBICA: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_METRAGEM_CUBICA'
          DataBinding.IsNullValueType = True
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PDC_VOLUME: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_VOLUME'
          DataBinding.IsNullValueType = True
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PDC_DESMEMBRAR: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_DESMEMBRAR'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Options.Editing = False
          Width = 88
        end
        object cxgrdCadastroDBTableView1PDC_LOTE_PRODUCAO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_LOTE_PRODUCAO'
          DataBinding.IsNullValueType = True
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PDC_OBSERVACAO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_OBSERVACAO'
          DataBinding.IsNullValueType = True
          Width = 338
        end
        object cxgrdCadastroDBTableView1PDC_DT_ENTREGA: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_DT_ENTREGA'
          DataBinding.IsNullValueType = True
        end
        object cxgrdCadastroDBTableView1PDC_ENVIADO_EMAIL: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_ENVIADO_EMAIL'
          DataBinding.IsNullValueType = True
        end
        object cxgrdCadastroDBTableView1PDC_TIPO_FRETE: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_TIPO_FRETE'
          DataBinding.IsNullValueType = True
        end
        object cxgrdCadastroDBTableView1PDC_RESPONSAVEL_PEDIDO: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_RESPONSAVEL_PEDIDO'
          DataBinding.IsNullValueType = True
        end
        object cxgrdCadastroDBTableView1PES_EMAIL: TcxGridDBColumn
          Caption = 'Email Fornecedor'
          DataBinding.FieldName = 'PES_EMAIL'
          DataBinding.IsNullValueType = True
          Width = 279
        end
        object cxgrdCadastroDBTableView1PDC_EMPRESA: TcxGridDBColumn
          DataBinding.FieldName = 'PDC_EMPRESA'
          Visible = False
          VisibleForCustomization = False
        end
        object cxgrdbclmnCadastroDBTableView1PES_BAIRRO: TcxGridDBColumn
          Caption = 'Bairro'
          DataBinding.FieldName = 'PES_BAIRRO'
          DataBinding.IsNullValueType = True
          Width = 209
        end
        object cxgrdbclmnCadastroDBTablePES_CIDADE: TcxGridDBColumn
          Caption = 'Cidade'
          DataBinding.FieldName = 'CID_NOME'
          DataBinding.IsNullValueType = True
          Width = 100
        end
        object cxgrdbclmnCadastroDBTablePES_ESTADO: TcxGridDBColumn
          Caption = 'Estado'
          DataBinding.FieldName = 'EST_SIGLA'
          DataBinding.IsNullValueType = True
          Width = 40
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 478
      Width = 1296
      ExplicitTop = 478
      ExplicitWidth = 1296
      inherited acttb1: TActionToolBar
        Width = 1294
        ExplicitWidth = 1294
      end
      object ActionToolBar1: TActionToolBar
        Left = 1
        Top = 1
        Width = 1294
        Height = 25
        ActionManager = ActionManager1
        Align = alClient
        Caption = 'ActionToolBar1'
        Color = clMenuBar
        ColorMap.DisabledFontColor = 10461087
        ColorMap.HighlightColor = clWhite
        ColorMap.BtnSelectedFont = clBlack
        ColorMap.UnusedColor = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Spacing = 0
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 454
      ExplicitTop = 454
      ExplicitWidth = 1296
      ExplicitHeight = 24
      Width = 1296
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1306
    ExplicitWidth = 1306
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited pmOpcoes: TPopupMenu
    object N1: TMenuItem [0]
      Caption = '-'
    end
    object ImpressaoporWhatsApp: TMenuItem [1]
      Caption = 'Enviar Impress'#227'o por WhatsApp'
      ImageIndex = 78
      OnClick = ImpressaoporWhatsAppClick
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 1096
    Top = 400
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42685.681950057870000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  object ActionManager1: TActionManager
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
                Action = actRecebido
                Caption = '&Recebido'
                ImageIndex = 1
              end
              item
                Action = actCancelados
                Caption = '&Cancelado'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actRecebido
            Caption = '&Recebido'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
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
                Action = actRecebido
                Caption = '&Recebido'
                ImageIndex = 1
              end
              item
                Action = actCancelados
                Caption = '&Cancelado'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actRecebido
            Caption = '&Recebido'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actCotacao
            Caption = 'C&ota'#231#227'o'
            ImageIndex = 3
          end
          item
            Action = actRecebido
            Caption = '&Recebido'
            ImageIndex = 1
          end
          item
            Action = actEnviado
            Caption = '&Enviado'
            ImageIndex = 4
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actCotacao
            Caption = 'C&ota'#231#227'o'
            ImageIndex = 3
          end
          item
            Action = actRecebido
            Caption = '&Recebido'
            ImageIndex = 1
          end
          item
            Action = actEnviado
            Caption = '&Enviado'
            ImageIndex = 4
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actCotacao
            Caption = 'C&ota'#231#227'o'
            ImageIndex = 3
          end
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actEnviado
            Caption = '&Enviado'
            ImageIndex = 4
          end
          item
            Action = actRecebido
            Caption = '&Recebido'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actEnviado
            Caption = '&Enviado'
            ImageIndex = 4
          end
          item
            Action = actColetando
            Caption = 'Co&letando'
            ImageIndex = 3
          end
          item
            Action = actRecebido
            Caption = '&Recebido'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end
          item
            Action = actTransferido
            Caption = '&Transferido'
            ImageIndex = 6
          end>
        ActionBar = ActionToolBar1
      end>
    Images = DMBase.ilCirculosStatus
    Left = 720
    Top = 120
    StyleName = 'Platform Default'
    object actRecebido: TAction
      Category = 'Legenda'
      Caption = 'Recebido'
      ImageIndex = 1
      OnExecute = actRecebidoExecute
    end
    object actCancelados: TAction
      Category = 'Legenda'
      Caption = 'Cancelado'
      ImageIndex = 2
      OnExecute = actCanceladosExecute
    end
    object actAberto: TAction
      Category = 'Legenda'
      Caption = 'Aberto'
      ImageIndex = 0
      OnExecute = actAbertoExecute
    end
    object actCotacao: TAction
      Category = 'Legenda'
      Caption = 'Cota'#231#227'o'
      ImageIndex = 5
      OnExecute = actCotacaoExecute
    end
    object actEnviado: TAction
      Category = 'Legenda'
      Caption = 'Enviado'
      ImageIndex = 4
      OnExecute = actEnviadoExecute
    end
    object actColetando: TAction
      Category = 'Legenda'
      Caption = 'Coletando'
      ImageIndex = 3
      OnExecute = actColetandoExecute
    end
    object actTransferido: TAction
      Category = 'Legenda'
      Caption = 'Transferido'
      ImageIndex = 6
      OnExecute = actTransferidoExecute
    end
  end
  object flsvdlgPEDIDO: TFileSaveDialog
    FavoriteLinks = <>
    FileTypes = <>
    Options = []
    Left = 448
    Top = 288
  end
  object dlgOpen1: TOpenDialog
    Left = 608
    Top = 224
  end
end
