inherited frmCadSetorMov: TfrmCadSetorMov
  Caption = 'Cadastro de Setor de Movimenta'#231#227'o'
  ClientHeight = 455
  ClientWidth = 633
  OnClose = FormClose
  ExplicitWidth = 649
  ExplicitHeight = 494
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 633
    Height = 455
    ExplicitWidth = 633
    ExplicitHeight = 455
    inherited pnlControles: TPanel
      Top = 390
      Width = 623
      ExplicitTop = 390
      ExplicitWidth = 623
      inherited btnFiltrar: TBitBtn
        Top = 77
        Enabled = False
        Visible = False
        ExplicitTop = 77
      end
      inherited btnVisualizar: TBitBtn
        Left = 59
        ExplicitLeft = 59
      end
      inherited btnIncluir: TBitBtn
        Left = 160
        ExplicitLeft = 160
      end
      inherited btnAlterar: TBitBtn
        Left = 261
        ExplicitLeft = 261
      end
      inherited btnExcluir: TBitBtn
        Left = 311
        Top = 75
        Enabled = False
        Visible = False
        ExplicitLeft = 311
        ExplicitTop = 75
      end
      inherited btnCancelar: TBitBtn
        Top = 77
        Enabled = False
        Visible = False
        ExplicitTop = 77
      end
      inherited btnImprimir: TBitBtn
        Top = 77
        Enabled = False
        Visible = False
        ExplicitTop = 77
      end
      inherited btnSair: TBitBtn
        Left = 463
        ExplicitLeft = 463
      end
      inherited btnOpcoes: TcxButton
        Left = 362
        ExplicitLeft = 362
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
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 379
        Width = 379
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 528
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 528
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 623
      Height = 293
      ExplicitWidth = 623
      ExplicitHeight = 293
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
    inherited pnlTitulo: TPanel
      Width = 623
      Caption = 'Cadastro de Setor de Movimenta'#231#227'o'
      ExplicitWidth = 623
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited pmOpcoes: TPopupMenu
    Left = 176
    Top = 304
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 44664.669137129630000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
