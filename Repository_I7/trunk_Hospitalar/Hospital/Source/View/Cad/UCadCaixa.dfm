inherited frmCadCaixa: TfrmCadCaixa
  Caption = 'Contas Caixas'
  ClientHeight = 478
  ClientWidth = 894
  OnClose = FormClose
  ExplicitWidth = 910
  ExplicitHeight = 517
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 894
    Height = 437
    ExplicitWidth = 894
    ExplicitHeight = 437
    inherited pnlControles: TPanel
      Top = 372
      Width = 884
      ExplicitLeft = 2
      ExplicitTop = 385
      ExplicitWidth = 884
      object bvl1: TBevel [0]
        Left = 106
        Top = 1
        Width = 2
        Height = 56
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 405
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 506
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 304
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 314
        ExplicitTop = 6
      end
      inherited btnCancelar: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        ExplicitLeft = 394
        ExplicitTop = 1
      end
      inherited btnImprimir: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        ExplicitLeft = 453
        ExplicitTop = 1
      end
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 708
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 8
        ExplicitLeft = 808
      end
      inherited btn1: TBitBtn
        TabOrder = 7
      end
    end
    inherited pnlFiltro: TPanel
      Width = 884
      ExplicitWidth = 884
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O')
        Text = 'DESCRI'#199#195'O'
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 789
        Style.IsFontAssigned = True
        ExplicitLeft = 789
      end
      inherited btnFiltrar: TcxButton
        Left = 801
        LookAndFeel.SkinName = ''
        ExplicitLeft = 801
      end
      inherited btnConfigura: TcxButton
        Left = 841
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 841
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 884
      Height = 294
      ExplicitWidth = 884
      ExplicitHeight = 294
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMCaixa.dsLISTA_CAIXA
        object cxgrdCadastroDBTableView1CAX_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'CAX_STATUS'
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
          Width = 47
        end
        object cxgrdbclmnCadastroDBTableView1CAX_ID: TcxGridDBColumn
          DataBinding.FieldName = 'CAX_ID'
        end
        object cxgrdbclmnCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CAX_DESCRICAO'
          Width = 352
        end
        object cxgrdCadastroDBTableView1CAX_TIPO: TcxGridDBColumn
          DataBinding.FieldName = 'CAX_TIPO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'PRIVADO'
              ImageIndex = 0
              Value = 'P'
            end
            item
              Description = 'PUBLICO'
              Value = 'B'
            end>
          Width = 115
        end
        object cxgrdbclmnCadastroDBTableView1CAX_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'CAX_USUARIO'
        end
        object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 208
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 345
      Width = 884
      ExplicitTop = 405
      ExplicitWidth = 884
      inherited acttb1: TActionToolBar
        Width = 882
        ActionManager = actmgrLegenda
        ColorMap.DisabledFontColor = 7171437
        ExplicitLeft = -5
        ExplicitTop = -15
        ExplicitWidth = 882
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 894
    ExplicitWidth = 894
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 128
    Top = 208
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42328.557400266200000000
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
            Action = act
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
                Action = act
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
            Action = act
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = act3
            Caption = '&Inativo'
            ImageIndex = 31
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilImagens
    Left = 632
    Top = 200
    StyleName = 'Platform Default'
    object act: TAction
      Category = 'Legenda'
      Caption = 'Ativo'
      ImageIndex = 30
      OnExecute = actExecute
    end
    object act3: TAction
      Category = 'Legenda'
      Caption = 'Inativo'
      ImageIndex = 31
      OnExecute = act3Execute
    end
  end
end
