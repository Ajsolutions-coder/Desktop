inherited frmMovBorderoCobrancaEmpresa: TfrmMovBorderoCobrancaEmpresa
  Caption = 'Border'#244' de Cobran'#231'a Empresa'
  ClientWidth = 943
  OnClose = FormClose
  ExplicitWidth = 959
  ExplicitHeight = 639
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 943
    ExplicitWidth = 943
    inherited pnlControles: TPanel
      Width = 933
      ExplicitWidth = 933
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        Left = 308
        LookAndFeel.SkinName = ''
        ExplicitLeft = 308
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        Left = 207
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 207
      end
      inherited btnCancelar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
        OnClick = btnImprimirClick
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 933
      ExplicitWidth = 933
      inherited lb1: TLabel
        Left = 5
        ExplicitLeft = 5
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 16
        Width = 16
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 838
        Style.IsFontAssigned = True
        ExplicitLeft = 838
        ExplicitHeight = 21
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 165
        Width = 165
      end
      inherited btnFiltrar: TcxButton
        Left = 769
        LookAndFeel.SkinName = ''
        Visible = False
        OnClick = btnFiltrarClick
        ExplicitLeft = 769
      end
      inherited btnConfigura: TcxButton
        Left = 851
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 857
        ExplicitTop = 1
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 933
      ExplicitWidth = 933
      ExplicitHeight = 386
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMBorderoCobranca.dsLISTA_BORDERO_COB_E
        object cxgrdCadastroDBTableView1BDC_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'BDC_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ABERTO'
              ImageIndex = 0
              Value = 'D'
            end
            item
              Description = 'FINALIZADO'
              ImageIndex = 1
              Value = 'F'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 2
              Value = 'C'
            end
            item
              Description = 'BOLETO'
              ImageIndex = 3
              Value = 'B'
            end
            item
              Description = 'GERADO'
              ImageIndex = 6
              Value = 'G'
            end>
          Properties.ShowDescriptions = False
          Width = 49
        end
        object cxgrdCadastroDBTableView1BDC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'BDC_ID'
          Width = 71
        end
        object cxgrdCadastroDBTableView1BDC_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'BDC_DT_LANCAMENTO'
          Width = 211
        end
        object cxgrdbclmnCadastroDBTableView1BDC_DT_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'BDC_DT_EMISSAO'
          Width = 80
        end
        object cxgrdbclmnCadastroDBTableView1BDC_DT_FINAL: TcxGridDBColumn
          DataBinding.FieldName = 'BDC_DT_FINAL'
          Width = 80
        end
        object cxgrdCadastroDBTableView1USU_LOGIN: TcxGridDBColumn
          DataBinding.FieldName = 'USU_LOGIN'
          Width = 410
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 933
      ExplicitWidth = 933
      inherited acttb1: TActionToolBar
        Width = 931
        ActionManager = actmgrLegenda
        ExplicitWidth = 931
      end
    end
    inherited pgbStatus: TcxProgressBar
      Style.IsFontAssigned = True
      ExplicitTop = 443
      ExplicitWidth = 933
      ExplicitHeight = 24
      Width = 933
    end
  end
  inherited pnlTitulo: TPanel
    Width = 943
    Caption = 'Movimenta'#231#227'o de Border'#244' de Cobran'#231'a Empresa'
    ExplicitWidth = 943
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.440300173610000000
      AssignedFormatValues = []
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
                Action = act
                Caption = '&Digitado'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Cancelado'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Digitado'
            ImageIndex = 1
          end
          item
            Action = act3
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
                Action = act
                Caption = '&Digitado'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Cancelado'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Digitado'
            ImageIndex = 30
          end
          item
            Action = act3
            Caption = '&Cancelado'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Digitado'
            ImageIndex = 0
          end
          item
            Action = act_Finalizado
            Caption = '&Finalizado'
            ImageIndex = 1
          end
          item
            Action = act3
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilImagens
    Left = 808
    Top = 344
    StyleName = 'Platform Default'
    object act: TAction
      Category = 'Legenda'
      Caption = 'Digitado'
      ImageIndex = 0
      OnExecute = actExecute
    end
    object act3: TAction
      Category = 'Legenda'
      Caption = 'Cancelado'
      ImageIndex = 2
      OnExecute = act3Execute
    end
    object act_Finalizado: TAction
      Category = 'Legenda'
      Caption = 'Finalizado'
      ImageIndex = 1
      OnExecute = act_FinalizadoExecute
    end
  end
end
