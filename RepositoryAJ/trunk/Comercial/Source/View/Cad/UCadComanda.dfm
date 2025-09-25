inherited FrmCadComanda: TFrmCadComanda
  Caption = 'Comandas'
  ClientHeight = 598
  ClientWidth = 675
  OnClose = FormClose
  ExplicitWidth = 691
  ExplicitHeight = 637
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 675
    Height = 557
    ExplicitWidth = 675
    ExplicitHeight = 557
    inherited pnlControles: TPanel
      Top = 492
      Width = 665
      ExplicitTop = 493
      ExplicitWidth = 669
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
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
      end
      inherited btnImprimir: TcxButton
        Left = 812
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 812
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        ExplicitLeft = 409
      end
      inherited btnSair: TcxButton
        Left = 509
        LookAndFeel.SkinName = ''
        ExplicitLeft = 509
      end
    end
    inherited pnlFiltro: TPanel
      Width = 665
      ExplicitWidth = 665
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'N'#218'MERO'
          'GAR'#199'ON')
        Text = 'N'#218'MERO'
        ExplicitWidth = 208
        Width = 208
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 649
        Width = 649
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 357
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 622
        LookAndFeel.SkinName = ''
        ExplicitLeft = 587
      end
      inherited btnFiltrar: TcxButton
        Left = 582
        LookAndFeel.SkinName = ''
        ExplicitLeft = 711
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 665
      Height = 414
      ExplicitWidth = 669
      ExplicitHeight = 388
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMComanda.dsLISTA_COMANDA
        object cxgrdCadastroDBTableView1COM_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'COM_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilImagens
          Properties.Items = <
            item
              Description = 'LIVRE'
              ImageIndex = 0
              Value = 'L'
            end
            item
              Description = 'FECHADA'
              ImageIndex = 4
              Value = 'F'
            end
            item
              Description = 'INATIVA'
              ImageIndex = 2
              Value = 'I'
            end
            item
              Description = 'CONSUMINDO'
              ImageIndex = 1
              Value = 'C'
            end
            item
              Description = 'OCIOSA'
              ImageIndex = 6
              Value = 'O'
            end
            item
              Description = 'RESERVADA'
              ImageIndex = 17
              Value = 'R'
            end
            item
              Description = 'ABERTA'
              ImageIndex = 5
              Value = 'A'
            end>
          Properties.ShowDescriptions = False
          Width = 57
        end
        object cxgrdCadastroDBTableView1COM_ID: TcxGridDBColumn
          DataBinding.FieldName = 'COM_ID'
        end
        object cxgrdCadastroDBTableView1COM_NUMERO: TcxGridDBColumn
          DataBinding.FieldName = 'COM_NUMERO'
          Width = 85
        end
        object cxgrdCadastroDBTableView1ORC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_ID'
          Width = 77
        end
        object cxgrdCadastroDBTableView1ORC_VALOR_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'ORC_VALOR_TOTAL'
          Styles.Content = cxstylCor3
          Width = 99
        end
        object cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'VDR_RSOCIAL_NOME'
          Width = 255
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 465
      Width = 665
      ExplicitTop = 465
      ExplicitWidth = 665
      inherited acttb1: TActionToolBar
        Width = 663
        ActionManager = actmgrLegenda
        ExplicitWidth = 663
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 675
    Caption = 'Cadastro de Comandas'
    ExplicitWidth = 679
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 176
    Top = 320
    PixelsPerInch = 96
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 176
    Top = 408
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42921.579315000000000000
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
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 176
    Top = 360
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
                Action = actLivre
                Caption = '&Livre'
                ImageIndex = 1
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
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
                Action = actLivre
                Caption = '&Livre'
                ImageIndex = 1
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 30
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 30
          end
          item
            Action = actAberta
            Caption = '&Aberta'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 30
          end
          item
            Action = actAberta
            Caption = '&Aberta'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 30
          end
          item
            Action = actAberta
            Caption = '&Aberta'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 30
          end
          item
            Action = actAberta
            Caption = '&Aberta'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 0
          end
          item
            Action = actAberta
            Caption = '&Aberta'
            ImageIndex = 5
          end
          item
            Action = actConsumindo
            Caption = '&Consumindo'
            ImageIndex = 1
          end
          item
            Action = actFechada
            Caption = '&Fechada'
            ImageIndex = 4
          end
          item
            Action = actReservada
            Caption = '&Reservada'
            ImageIndex = 17
          end
          item
            Action = actOciosa
            Caption = '&Ociosa'
            ImageIndex = 6
          end
          item
            Action = actInativa
            Caption = '&Inativa'
            ImageIndex = 2
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilImagens
    Left = 523
    Top = 200
    StyleName = 'Platform Default'
    object actLivre: TAction
      Category = 'Legenda'
      Caption = 'Livre'
      ImageIndex = 0
      OnExecute = actLivreExecute
    end
    object actAberta: TAction
      Category = 'Legenda'
      Caption = 'Aberta'
      ImageIndex = 5
      OnExecute = actAbertaExecute
    end
    object actConsumindo: TAction
      Category = 'Legenda'
      Caption = 'Consumindo'
      ImageIndex = 1
      OnExecute = actConsumindoExecute
    end
    object actFechada: TAction
      Category = 'Legenda'
      Caption = 'Fechada'
      ImageIndex = 4
      OnExecute = actFechadaExecute
    end
    object actReservada: TAction
      Category = 'Legenda'
      Caption = 'Reservada'
      ImageIndex = 17
      OnExecute = actReservadaExecute
    end
    object actOciosa: TAction
      Category = 'Legenda'
      Caption = 'Ociosa'
      ImageIndex = 6
      OnExecute = actOciosaExecute
    end
    object actInativa: TAction
      Category = 'Legenda'
      Caption = 'Inativa'
      ImageIndex = 2
      OnExecute = actInativaExecute
    end
  end
end
