inherited FrmCadSituacao: TFrmCadSituacao
  Caption = 'Situa'#231#245'es'
  ClientHeight = 537
  ExplicitHeight = 576
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 496
    ExplicitHeight = 496
    inherited pnlControles: TPanel
      Top = 431
      ExplicitTop = 431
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
        Visible = False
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
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 329
      ExplicitHeight = 332
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMSituacao.dsLISTA_SITUACAO
        object cxgrdCadastroDBTableView1SIT_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'SIT_STATUS'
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
          Width = 50
        end
        object cxgrdCadastroDBTableView1SIT_ID: TcxGridDBColumn
          DataBinding.FieldName = 'SIT_ID'
          Width = 64
        end
        object cxgrdCadastroDBTableView1SIT_COR: TcxGridDBColumn
          DataBinding.FieldName = 'SIT_COR'
          PropertiesClassName = 'TcxColorComboBoxProperties'
          Properties.CustomColors = <>
          Properties.ShowDescriptions = False
          Width = 58
        end
        object cxgrdCadastroDBTableView1SIT_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'SIT_DESCRICAO'
          Width = 247
        end
        object cxgrdCadastroDBTableView1SIT_PEDIDO_COMPRA: TcxGridDBColumn
          Caption = 'Utilizar Ped. Compra'
          DataBinding.FieldName = 'SIT_PEDIDO_COMPRA'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 103
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 404
      ExplicitTop = 404
      inherited acttb1: TActionToolBar
        ActionManager = actmgrLegenda
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 380
      ExplicitTop = 383
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43385.410621620370000000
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
