inherited FrmCadUsuario: TFrmCadUsuario
  Caption = 'Usu'#225'rios'
  ClientHeight = 472
  ClientWidth = 724
  OnClose = FormClose
  ExplicitWidth = 740
  ExplicitHeight = 511
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 724
    Height = 431
    ExplicitWidth = 724
    ExplicitHeight = 431
    inherited pnlControles: TPanel
      Top = 345
      Width = 714
      ExplicitTop = 366
      ExplicitWidth = 714
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 2
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 0
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 6
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnImprimir: TcxButton
        Left = 509
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 7
        Visible = False
        ExplicitLeft = 509
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        TabOrder = 4
        ExplicitLeft = 409
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        TabOrder = 5
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      Width = 714
      ExplicitLeft = 5
      ExplicitTop = 5
      ExplicitWidth = 714
      inherited cbbFiltro: TcxComboBox
        ParentFont = False
        Properties.Items.Strings = (
          'NOME'
          'PERFIL'
          'C'#211'DIGO')
        Style.IsFontAssigned = True
        Text = 'NOME'
      end
      inherited edtFiltro: TcxTextEdit
        OnKeyPress = edtFiltroKeyPress
        ExplicitWidth = 469
        Width = 469
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 617
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 617
      end
      inherited btnFiltrar: TcxButton
        Left = 550
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 550
      end
      inherited btnConfigura: TcxButton
        Left = 632
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 632
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 714
      Height = 261
      ExplicitWidth = 714
      ExplicitHeight = 282
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMUsuario.dsLISTA_USUARIO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'USU_ID'
            Column = cxgrdCadastroDBTableView1USU_ID
          end>
        object cxgrdCadastroDBTableView1USU_STATUS: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'USU_STATUS'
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
          Properties.ShowDescriptions = False
          Width = 43
        end
        object cxgrdCadastroDBTableView1USU_ID: TcxGridDBColumn
          DataBinding.FieldName = 'USU_ID'
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 309
        end
        object cxgrdCadastroDBTableView1UPL_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'UPL_DESCRICAO'
          Width = 263
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 318
      Width = 714
      ExplicitTop = 339
      ExplicitWidth = 714
      inherited acttb1: TActionToolBar
        Width = 712
        ActionManager = actmgrLegenda
        ColorMap.DisabledFontColor = 7171437
        ExplicitWidth = 712
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 405
      Style.IsFontAssigned = True
      ExplicitWidth = 714
      ExplicitHeight = 21
      Width = 714
    end
  end
  inherited pnlTitulo: TPanel
    Width = 724
    Caption = 'Cadastro de Usu'#225'rios'
    ExplicitWidth = 724
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 352
    PixelsPerInch = 96
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 136
    Top = 352
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 232
    Top = 352
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419372546300000000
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
    Left = 600
    Top = 312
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
