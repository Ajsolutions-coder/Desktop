inherited FrmCadImpressora: TFrmCadImpressora
  Caption = 'Impressoras'
  ClientHeight = 597
  ExplicitHeight = 636
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 556
    ExplicitHeight = 556
    inherited pnlControles: TPanel
      Top = 491
      ExplicitTop = 492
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
        ExplicitLeft = 711
      end
      inherited btnImprimir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
        OnClick = btnImprimirClick
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        LookAndFeel.SkinName = ''
        LookAndFeel.SkinName = ''
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 216
        Width = 216
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 365
        Width = 365
      end
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1059
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 977
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 413
      ExplicitWidth = 1141
      ExplicitHeight = 387
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMImpressora.dsLISTA_IMPRESSORA
        object cxgrdCadastroDBTableView1IMP_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'IMP_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 1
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
        object cxgrdCadastroDBTableView1IMP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'IMP_ID'
          Width = 72
        end
        object cxgrdCadastroDBTableView1IMP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'IMP_DESCRICAO'
          Width = 205
        end
        object cxgrdCadastroDBTableView1IMP_CAMINHO: TcxGridDBColumn
          DataBinding.FieldName = 'IMP_CAMINHO'
          Width = 371
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 464
      ExplicitTop = 464
      ExplicitWidth = 1137
      inherited acttb1: TActionToolBar
        Width = 1135
        ActionManager = actmgrLegenda
        ExplicitWidth = 1135
      end
    end
  end
  inherited pnlTitulo: TPanel
    ExplicitWidth = 1151
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43718.773821712970000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  object actmgrLegenda: TActionManager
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
                Action = Action3
                Caption = '&Ativo'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Inativo'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = Action3
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = act3
            Caption = '&Inativo'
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
                Action = Action3
                Caption = '&Ativo'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Inativo'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = Action3
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = act3
            Caption = '&Inativo'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = Action3
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = act3
            Caption = '&Inativo'
            ImageIndex = 2
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilCirculosStatus
    Left = 752
    Top = 352
    StyleName = 'Platform Default'
    object Action3: TAction
      Category = 'Legenda'
      Caption = 'Ativo'
      ImageIndex = 1
      OnExecute = Action3Execute
    end
    object act3: TAction
      Category = 'Legenda'
      Caption = 'Inativo'
      ImageIndex = 2
      OnExecute = act3Execute
    end
  end
end
