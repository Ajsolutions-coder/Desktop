inherited FrmMovCotacao: TFrmMovCotacao
  Caption = 'Cota'#231#245'es'
  ClientHeight = 594
  ClientWidth = 1132
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1148
  ExplicitHeight = 633
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1132
    Height = 553
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1132
    ExplicitHeight = 553
    inherited pnlControles: TPanel
      Top = 488
      Width = 1122
      StyleElements = [seFont, seClient, seBorder]
      ExplicitTop = 488
      ExplicitWidth = 1122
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
        LookAndFeel.SkinName = ''
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
        OnClick = btnImprimirClick
      end
      inherited btnOpcoes: TcxButton
        LookAndFeel.SkinName = ''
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
      Width = 1122
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 1122
      DesignSize = (
        1122
        46)
      inherited lb2: TLabel
        StyleElements = [seFont, seClient, seBorder]
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 201
        Width = 201
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1034
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 350
        Width = 350
      end
      inherited btnConfigura: TcxButton
        Left = 1079
        LookAndFeel.SkinName = ''
        OnClick = btnConfiguraClick
        ExplicitLeft = 1079
      end
      inherited btnFiltrar: TcxButton
        Left = 1039
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1039
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1122
      ExplicitWidth = 1122
      ExplicitHeight = 386
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMCotacao.dsLISTA_COTACAO
        object cxgrdCadastroDBTableView1COT_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'COT_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'DIGITANDO'
              ImageIndex = 24
              Value = 'D'
            end
            item
              Description = 'ABERTO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 2
              Value = 'C'
            end
            item
              Description = 'FINALIZADO'
              ImageIndex = 1
              Value = 'F'
            end>
          Properties.ShowDescriptions = False
          Width = 46
        end
        object cxgrdCadastroDBTableView1COT_ID: TcxGridDBColumn
          DataBinding.FieldName = 'COT_ID'
        end
        object cxgrdCadastroDBTableView1COT_EMPRESA: TcxGridDBColumn
          DataBinding.FieldName = 'COT_EMPRESA'
          Visible = False
          VisibleForCustomization = False
        end
        object cxgrdCadastroDBTableView1COT_DT_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'COT_DT_EMISSAO'
          Width = 90
        end
        object cxgrdCadastroDBTableView1COT_VALOR_CUSTO: TcxGridDBColumn
          DataBinding.FieldName = 'COT_VALOR_CUSTO'
        end
        object cxgrdCadastroDBTableView1COT_DT_LIMITE: TcxGridDBColumn
          DataBinding.FieldName = 'COT_DT_LIMITE'
          Width = 90
        end
        object cxgrdCadastroDBTableView1COT_DT_FECHAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'COT_DT_FECHAMENTO'
          Width = 96
        end
        object cxgrdCadastroDBTableView1COT_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'COT_USUARIO'
          Visible = False
          VisibleForCustomization = False
        end
        object cxgrdbclmnCadastroDBTableView1COT_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'COT_DT_LANCAMENTO'
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 461
      Width = 1122
      StyleElements = [seFont, seClient, seBorder]
      ExplicitTop = 461
      ExplicitWidth = 1122
      inherited acttb1: TActionToolBar
        Width = 1120
        ActionManager = ActionManager1
        ExplicitWidth = 1120
      end
    end
    inherited pgbStatus: TcxProgressBar
      Width = 1122
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1132
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1132
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited pmOpcoes: TPopupMenu
    object mntmControledeImpresses1: TMenuItem [0]
      Caption = 'Controle de Impress'#245'es'
    end
    object mntmN1: TMenuItem [2]
      Caption = '-'
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 44708.639674652780000000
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
                Caption = '&Finalizado'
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
            Caption = '&Finalizado'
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
                Caption = '&Finalizado'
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
            Caption = '&Finalizado'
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
            Action = actRecebido
            Caption = '&Finalizado'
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
            Action = actRecebido
            Caption = '&Finalizado'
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
            Action = actEnviado
            Caption = '&Enviado'
            ImageIndex = 4
          end
          item
            Action = actRecebido
            Caption = '&Finalizado'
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
            Action = actRecebido
            Caption = '&Finalizado'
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
            Action = actDigitado
            Caption = '&Digitando'
            ImageIndex = 24
          end
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actRecebido
            Caption = '&Finalizado'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilCirculosStatus
    Left = 664
    Top = 248
    StyleName = 'Platform Default'
    object actRecebido: TAction
      Category = 'Legenda'
      Caption = 'Finalizado'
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
    object actEnviado: TAction
      Category = 'Legenda'
      Caption = 'Enviado'
      ImageIndex = 4
      OnExecute = actEnviadoExecute
    end
    object actDigitado: TAction
      Category = 'Legenda'
      Caption = 'Digitando'
      ImageIndex = 24
      OnExecute = actDigitadoExecute
    end
  end
end
