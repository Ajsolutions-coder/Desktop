inherited FrmCadComplemento: TFrmCadComplemento
  Caption = 'Complementos'
  ClientHeight = 410
  ClientWidth = 830
  OnClose = FormClose
  ExplicitWidth = 846
  ExplicitHeight = 449
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 830
    Height = 369
    ExplicitWidth = 830
    ExplicitHeight = 369
    inherited pnlControles: TPanel
      Top = 283
      Width = 820
      ExplicitLeft = 0
      ExplicitTop = 310
      ExplicitWidth = 824
      object bvl1: TBevel [0]
        Left = 208
        Top = 2
        Width = 2
        Height = 55
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 311
        ExplicitTop = 42
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 406
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 198
        ExplicitTop = 18
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 507
      end
      inherited btnCancelar: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 910
      end
      inherited btnImprimir: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 809
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        ExplicitLeft = 608
      end
      inherited btnSair: TcxButton
        Left = 509
        LookAndFeel.SkinName = ''
        ExplicitLeft = 708
      end
    end
    inherited pnlFiltro: TPanel
      Width = 820
      ExplicitWidth = 820
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O')
        Text = 'DESCRI'#199#195'O'
        ExplicitWidth = 216
        Width = 216
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 804
        Width = 804
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 365
        Width = 365
      end
      inherited btnFiltrar: TcxButton
        Left = 656
        LookAndFeel.SkinName = ''
        ExplicitLeft = 922
        ExplicitTop = 21
      end
      inherited btnConfigura: TcxButton
        Left = 738
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 820
      Height = 199
      ExplicitWidth = 824
      ExplicitHeight = 222
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMComplemento.dsLISTA_COMPLEMENTO
        object cxgrdCadastroDBTableView1COM_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'COM_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilImagens
          Properties.Items = <
            item
              Description = 'ADICIONAR'
              ImageIndex = 18
              Value = 'A'
            end
            item
              Description = 'RETIRAR'
              ImageIndex = 19
              Value = 'R'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 31
              Value = 'I'
            end>
          Properties.ShowDescriptions = False
          Width = 52
        end
        object cxgrdCadastroDBTableView1COM_ID: TcxGridDBColumn
          DataBinding.FieldName = 'COM_ID'
          Width = 68
        end
        object cxgrdCadastroDBTableView1COM_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'COM_DESCRICAO'
          Width = 485
        end
        object cxgrdCadastroDBTableView1COM_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'COM_VALOR'
          Styles.Content = cxstylCor3
          Width = 92
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 256
      Width = 820
      ExplicitTop = 256
      ExplicitWidth = 820
      inherited acttb1: TActionToolBar
        Width = 818
        ActionManager = actmgrLegenda
        ExplicitWidth = 818
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 343
      ExplicitWidth = 1141
      Width = 820
    end
  end
  inherited pnlTitulo: TPanel
    Width = 830
    Caption = 'Cadastro de Complementos de Produtos'
    ExplicitWidth = 834
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited cxGridPopupMenu1: TcxGridPopupMenu
    Left = 792
    Top = 216
  end
  inherited pmOpcoes: TPopupMenu
    Left = 784
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 808
    Top = 184
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42922.381806597220000000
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
                Action = actRetirar
                Caption = '&Retirar'
                ImageIndex = 1
              end
              item
                Action = actAdicionar
                Caption = '&Adicionar'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actRetirar
            Caption = '&Retirar'
            ImageIndex = 1
          end
          item
            Action = actAdicionar
            Caption = '&Adicionar'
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
                Action = actRetirar
                Caption = '&Retirar'
                ImageIndex = 1
              end
              item
                Action = actAdicionar
                Caption = '&Adicionar'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actRetirar
            Caption = '&Retirar'
            ImageIndex = 1
          end
          item
            Action = actAdicionar
            Caption = '&Adicionar'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actRetirar
            Caption = '&Retirar'
            ImageIndex = 1
          end
          item
            Action = actAdicionar
            Caption = '&Adicionar'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actRetirar
            Caption = '&Retirar'
            ImageIndex = 1
          end
          item
            Action = actAdicionar
            Caption = '&Adicionar'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actRetirar
            Caption = '&Retirar'
            ImageIndex = 30
          end
          item
            Action = actAdicionar
            Caption = '&Adicionar'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actAdicionar
            Caption = '&Adicionar'
            ImageIndex = 32
          end
          item
            Action = actRetirar
            Caption = '&Retirar'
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
            Action = actAdicionar
            Caption = '&Adicionar'
            ImageIndex = 32
          end
          item
            Action = actRetirar
            Caption = '&Retirar'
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
            Action = actAdicionar
            Caption = '&Adicionar'
            ImageIndex = 32
          end
          item
            Action = actRetirar
            Caption = '&Retirar'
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
            Action = actAdicionar
            Caption = '&Adicionar'
            ImageIndex = 32
          end
          item
            Action = actRetirar
            Caption = '&Retirar'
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
            Action = actAdicionar
            Caption = '&Adicionar'
            ImageIndex = 18
          end
          item
            Action = actRetirar
            Caption = '&Retirar'
            ImageIndex = 19
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilImagens
    Left = 584
    Top = 176
    StyleName = 'Platform Default'
    object actAdicionar: TAction
      Category = 'Legenda'
      Caption = 'Adicionar'
      ImageIndex = 18
      OnExecute = actAdicionarExecute
    end
    object actRetirar: TAction
      Category = 'Legenda'
      Caption = 'Retirar'
      ImageIndex = 19
      OnExecute = actRetirarExecute
    end
    object actInativo: TAction
      Category = 'Legenda'
      Caption = 'Inativo'
      ImageIndex = 31
      OnExecute = actInativoExecute
    end
  end
end
