inherited frmCadSetorMov: TfrmCadSetorMov
  Caption = 'Cadastro de Setor de Movimenta'#231#227'o'
  ClientHeight = 455
  ClientWidth = 633
  OnClose = FormClose
  ExplicitWidth = 649
  ExplicitHeight = 494
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 633
    Height = 414
    ExplicitWidth = 633
    ExplicitHeight = 414
    inherited pnlControles: TPanel
      Top = 301
      Width = 623
      ExplicitTop = 322
      ExplicitWidth = 623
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
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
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
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 409
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      Width = 623
      ExplicitWidth = 623
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 379
        Width = 379
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar: TcxButton
        Left = 459
        LookAndFeel.SkinName = ''
        ExplicitTop = 77
      end
      inherited btnConfigura: TcxButton
        Left = 541
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 623
      Height = 244
      ExplicitWidth = 623
      ExplicitHeight = 266
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMSetorMov.dsLISTA_SETOR_MOV
        object cxgrdbclmnCadastroDBTableView1TIPM_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'TIPM_STATUS'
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
          Width = 41
        end
        object cxgrdbclmnCadastroDBTableView1TIPM_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TIPM_ID'
        end
        object cxgrdbclmnCadastroDBTableView1TIPM_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'TIPM_DESCRICAO'
          Width = 480
        end
        object cxgrdbclmnTIPM_PRECO_USAR: TcxGridDBColumn
          DataBinding.FieldName = 'TIPM_PRECO_USAR'
          Visible = False
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 361
      Width = 623
      ExplicitTop = 382
      ExplicitWidth = 623
    end
    inherited pgbStatus: TcxProgressBar
      Top = 388
      ExplicitHeight = 21
      Width = 623
    end
  end
  inherited pnlTitulo: TPanel
    Width = 633
    Caption = 'Cadastro de Setor de Movimenta'#231#227'o'
    ExplicitWidth = 633
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited pmOpcoes: TPopupMenu
    Left = 176
    Top = 304
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 44664.669137129630000000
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
