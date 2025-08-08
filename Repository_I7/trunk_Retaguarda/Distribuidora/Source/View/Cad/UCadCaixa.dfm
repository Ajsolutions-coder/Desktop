inherited frmCadCaixa: TfrmCadCaixa
  Caption = 'Sistema de Gest'#227'o - Comercial'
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
      Top = 345
      Width = 884
      ExplicitTop = 345
      ExplicitWidth = 884
      object bvl1: TBevel [0]
        Left = 106
        Top = 1
        Width = 2
        Height = 56
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 5
      end
      inherited btnIncluir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
        ExplicitLeft = 409
      end
      inherited btnAlterar: TcxButton
        Left = 510
        LookAndFeel.SkinName = ''
        ExplicitLeft = 510
      end
      inherited btnVisualizar: TcxButton
        Left = 308
        LookAndFeel.SkinName = ''
        ExplicitLeft = 308
      end
      inherited btnExcluir: TcxButton
        Left = 611
        LookAndFeel.SkinName = ''
        ExplicitLeft = 611
      end
      inherited btnCancelar: TcxButton
        Left = 106
        Enabled = False
        LookAndFeel.SkinName = ''
        ExplicitLeft = 106
      end
      inherited btnImprimir: TcxButton
        Left = 207
        Enabled = False
        LookAndFeel.SkinName = ''
        ExplicitLeft = 207
      end
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 712
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 812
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
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 640
        Width = 640
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 789
        Style.IsFontAssigned = True
        ExplicitLeft = 789
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 884
      Height = 289
      ExplicitTop = 56
      ExplicitWidth = 884
      ExplicitHeight = 289
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMCaixa.dsLISTA_CAIXA
        object cxgrdCadastroDBTableView1CAX_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'CAX_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 2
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
      Top = 405
      Width = 884
      ExplicitTop = 405
      ExplicitWidth = 884
      inherited acttb1: TActionToolBar
        Width = 882
        ExplicitWidth = 882
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 894
    Caption = 'Cadastro de Conta Caixa'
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
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited tmrPesquisa: TTimer
    OnTimer = nil
  end
end
