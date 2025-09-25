inherited frmCadSeguradora: TfrmCadSeguradora
  Caption = 'Seguradora'
  ClientHeight = 470
  ClientWidth = 948
  ExplicitWidth = 964
  ExplicitHeight = 509
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 948
    Height = 429
    ExplicitWidth = 948
    ExplicitHeight = 429
    inherited pnlControles: TPanel
      Top = 337
      Width = 938
      ExplicitTop = 338
      ExplicitWidth = 942
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 203
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 304
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 102
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 405
      end
      inherited btnCancelar: TcxButton
        Left = 510
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 607
      end
      inherited btnImprimir: TcxButton
        Left = 409
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 708
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 808
      end
    end
    inherited pnlFiltro: TPanel
      Width = 938
      ExplicitWidth = 938
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'NOME'
          'C'#211'DIGO')
        ExplicitWidth = 208
        Width = 208
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 922
        Width = 922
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
        Left = 895
        LookAndFeel.SkinName = ''
        ExplicitLeft = 860
      end
      inherited btnFiltrar: TcxButton
        Left = 855
        LookAndFeel.SkinName = ''
        ExplicitLeft = 595
        ExplicitTop = 100
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 938
      Height = 286
      ExplicitWidth = 942
      ExplicitHeight = 282
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMSeguradora.dsLISTA_SEGURADORA
        object cxgrdCadastroDBTableView1SEG_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'SEG_STATUS'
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
        object cxgrdCadastroDBTableView1SEG_ID: TcxGridDBColumn
          DataBinding.FieldName = 'SEG_ID'
        end
        object cxgrdCadastroDBTableView1SEG_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'SEG_NOME'
          Width = 391
        end
        object cxgrdCadastroDBTableView1SEG_CNPJ: TcxGridDBColumn
          DataBinding.FieldName = 'SEG_CNPJ'
          Width = 134
        end
        object cxgrdCadastroDBTableView1SEG_APOLICE: TcxGridDBColumn
          DataBinding.FieldName = 'SEG_APOLICE'
          Width = 119
        end
        object cxgrdCadastroDBTableView1SEG_AVERBACAO: TcxGridDBColumn
          DataBinding.FieldName = 'SEG_AVERBACAO'
          Width = 76
        end
        object cxgrdCadastroDBTableView1SEG_PRINCIPAL: TcxGridDBColumn
          DataBinding.FieldName = 'SEG_PRINCIPAL'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 53
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 397
      Width = 938
      ExplicitTop = 398
      ExplicitWidth = 942
    end
  end
  inherited pnlTitulo: TPanel
    Width = 948
    Caption = 'Cadastro de Seguradora'
    ExplicitWidth = 952
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 176
    Top = 240
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43019.546366620370000000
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
