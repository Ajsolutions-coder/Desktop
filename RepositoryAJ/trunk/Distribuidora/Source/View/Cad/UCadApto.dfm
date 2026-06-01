inherited frmCadApto: TfrmCadApto
  Caption = 'Apartamento'
  ClientHeight = 484
  ClientWidth = 1147
  OnClose = FormClose
  ExplicitWidth = 1163
  ExplicitHeight = 523
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1147
    Height = 443
    ExplicitWidth = 672
    ExplicitHeight = 443
    inherited pnlControles: TPanel
      Top = 354
      Width = 1137
      ExplicitTop = 354
      ExplicitWidth = 662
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
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnImprimir: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1137
      ExplicitWidth = 662
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'N'#186' APTO'
          'DESCRICAO')
        Text = 'DESCRICAO'
        ExplicitWidth = 208
        Width = 683
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 430
        Width = 430
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1505
        ExplicitLeft = 1030
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 357
        Width = 832
      end
      inherited btnConfigura: TcxButton
        Left = 1094
        LookAndFeel.SkinName = ''
        ExplicitLeft = 619
      end
      inherited btnFiltrar: TcxButton
        Left = 1054
        LookAndFeel.SkinName = ''
        ExplicitLeft = 579
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1137
      Height = 276
      ExplicitWidth = 662
      ExplicitHeight = 276
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMApto.dsLISTA_APTO
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = gridItensDBTableViewCadastroDBTableView1AP_ID
          end>
        object gridItensDBTableViewCadastroDBTableView1AP_STATUS: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'AP_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'LIVRE'
              ImageIndex = 0
              Value = 'L'
            end
            item
              Description = 'OCUPADO'
              ImageIndex = 1
              Value = 'O'
            end
            item
              Description = 'MANUTEN'#199#195'O'
              ImageIndex = 2
              Value = 'M'
            end>
          Properties.ShowDescriptions = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 44
        end
        object gridItensDBTableViewCadastroDBTableView1AP_ID: TcxGridDBColumn
          Caption = 'N'#186' Apto'
          DataBinding.FieldName = 'AP_ID'
        end
        object gridItensDBTableViewCadastroDBTableView1AP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'AP_DESCRICAO'
          Visible = False
          Width = 233
        end
        object gridItensDBTableViewCadastroDBTableView1AP_TIPO_AP: TcxGridDBColumn
          DataBinding.FieldName = 'AP_TIPO_AP'
          Width = 48
        end
        object gridItensDBTableViewCadastroDBTableView1TAP_DESCRICAO: TcxGridDBColumn
          Caption = 'Descri'#231#227'o Tipo'
          DataBinding.FieldName = 'TAP_DESCRICAO'
          Width = 263
        end
        object gridItensDBTableViewCadastroDBTableView1TAP_ABREV: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_ABREV'
          Width = 112
        end
        object gridItensDBTableViewCadastroDBTableView1AP_VALOR_DIARIA: TcxGridDBColumn
          DataBinding.FieldName = 'AP_VALOR_DIARIA'
          Visible = False
          Width = 71
        end
        object gridItensDBTableViewCadastroDBTableView1AP_RAMAL: TcxGridDBColumn
          DataBinding.FieldName = 'AP_RAMAL'
          Width = 48
        end
        object gridItensDBTableView1CadastroDBTableView1AP_OCUPACAO: TcxGridDBColumn
          Caption = 'Lota'#231#227'o'
          DataBinding.FieldName = 'AP_OCUPACAO'
          Width = 49
        end
        object gridItensDBTableView1CadastroDBTableView1AP_BLOCO: TcxGridDBColumn
          DataBinding.FieldName = 'AP_BLOCO'
          Visible = False
          Width = 39
        end
        object gridItensDBTableView1CadastroDBTableView1BLOCO_DESCRICAO: TcxGridDBColumn
          Caption = 'Bloco Descri'#231#227'o (Andar)'
          DataBinding.FieldName = 'BLOCO_DESCRICAO'
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 327
      Width = 1137
      ExplicitTop = 327
      ExplicitWidth = 662
      inherited acttb1: TActionToolBar
        Width = 1135
        ActionManager = actmgrLegenda
        ExplicitWidth = 660
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 414
      ExplicitTop = 414
      ExplicitWidth = 662
      ExplicitHeight = 24
      Width = 1137
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1147
    Caption = 'Cadastro de Apartamento'
    ExplicitWidth = 672
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 494
    PixelsPerInch = 96
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 494
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43346.344276655080000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited tmrPesquisa: TTimer
    Left = 472
    Top = 264
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 494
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
                Action = actOcupado
                Caption = '&Ocupado'
                ImageIndex = 1
              end
              item
                Action = actLivre
                Caption = '&Livre'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actOcupado
            Caption = '&Ocupado'
            ImageIndex = 1
          end
          item
            Action = actLivre
            Caption = '&Livre'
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
                Action = actOcupado
                Caption = '&Ocupado'
                ImageIndex = 1
              end
              item
                Action = actLivre
                Caption = '&Livre'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actOcupado
            Caption = '&Ocupado'
            ImageIndex = 1
          end
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actOcupado
            Caption = '&Ocupado'
            ImageIndex = 1
          end
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actOcupado
            Caption = '&Ocupado'
            ImageIndex = 1
          end
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actOcupado
            Caption = '&Ocupado'
            ImageIndex = 30
          end
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 32
          end
          item
            Action = actOcupado
            Caption = '&Ocupado'
            ImageIndex = 30
          end
          item
            Action = actManutencao
            Caption = '&Manuten'#231#227'o'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 32
          end
          item
            Action = actOcupado
            Caption = '&Ocupado'
            ImageIndex = 30
          end
          item
            Action = actManutencao
            Caption = '&Manuten'#231#227'o'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 32
          end
          item
            Action = actOcupado
            Caption = '&Ocupado'
            ImageIndex = 30
          end
          item
            Action = actManutencao
            Caption = '&Manuten'#231#227'o'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actLivre
            Caption = '&Livre'
            ImageIndex = 32
          end
          item
            Action = actOcupado
            Caption = '&Ocupado'
            ImageIndex = 30
          end
          item
            Action = actManutencao
            Caption = '&Manuten'#231#227'o'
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
            Action = actOcupado
            Caption = '&Ocupado'
            ImageIndex = 1
          end
          item
            Action = actManutencao
            Caption = '&Manuten'#231#227'o'
            ImageIndex = 2
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilImagens
    Left = 528
    Top = 192
    StyleName = 'Platform Default'
    object actLivre: TAction
      Category = 'Legenda'
      Caption = 'Livre'
      ImageIndex = 0
      OnExecute = actLivreExecute
    end
    object actOcupado: TAction
      Category = 'Legenda'
      Caption = 'Ocupado'
      ImageIndex = 1
      OnExecute = actOcupadoExecute
    end
    object actManutencao: TAction
      Category = 'Legenda'
      Caption = 'Manuten'#231#227'o'
      ImageIndex = 2
      OnExecute = actManutencaoExecute
    end
  end
end
