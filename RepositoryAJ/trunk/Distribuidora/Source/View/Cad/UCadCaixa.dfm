inherited frmCadCaixa: TfrmCadCaixa
  Caption = 'Sistema de Gest'#227'o - Comercial'
  ClientHeight = 477
  ClientWidth = 890
  OnClose = FormClose
  ExplicitWidth = 906
  ExplicitHeight = 516
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 890
    Height = 436
    ExplicitWidth = 890
    ExplicitHeight = 436
    inherited pnlControles: TPanel
      Top = 323
      Width = 880
      ExplicitTop = 345
      ExplicitWidth = 884
      object bvl1: TBevel [0]
        Left = 106
        Top = 1
        Width = 2
        Height = 56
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
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 880
      ExplicitWidth = 880
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O')
        Text = 'DESCRI'#199#195'O'
        ExplicitWidth = 208
        Width = 208
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 640
        Width = 640
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
        ExplicitLeft = 1030
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 357
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 837
        LookAndFeel.SkinName = ''
        ExplicitLeft = 802
      end
      inherited btnFiltrar: TcxButton
        Left = 797
        LookAndFeel.SkinName = ''
        ExplicitLeft = 5
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 880
      Height = 272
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
      Top = 383
      Width = 880
      ExplicitTop = 405
      ExplicitWidth = 884
      inherited acttb1: TActionToolBar
        Width = 882
        ExplicitWidth = 882
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 410
      Width = 880
    end
  end
  inherited pnlTitulo: TPanel
    Width = 890
    Caption = 'Cadastro de Conta Caixa'
    ExplicitWidth = 894
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 128
    Top = 208
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42328.557400266200000000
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
end
