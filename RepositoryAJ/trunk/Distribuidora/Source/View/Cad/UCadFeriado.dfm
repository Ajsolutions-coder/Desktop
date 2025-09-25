inherited frmCadFeriado: TfrmCadFeriado
  Caption = 'Sistema de Gest'#227'o - Cadastros'
  ClientHeight = 494
  ClientWidth = 1143
  OnClose = FormClose
  ExplicitWidth = 1155
  ExplicitHeight = 532
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1143
    Height = 453
    ExplicitWidth = 1139
    ExplicitHeight = 452
    inherited pnlControles: TPanel
      Top = 388
      Width = 1133
      ExplicitLeft = 10
      ExplicitTop = 401
      ExplicitWidth = 1133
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
        Left = 409
        LookAndFeel.SkinName = ''
        ExplicitLeft = 409
      end
      inherited btnCancelar: TcxButton
        Left = 308
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 308
      end
      inherited btnImprimir: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1133
      ExplicitWidth = 1129
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O')
        Text = 'DESCRI'#199#195'O'
        ExplicitWidth = 204
        Width = 208
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
        ExplicitLeft = 1026
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 353
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 1090
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1086
      end
      inherited btnFiltrar: TcxButton
        Left = 1050
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1046
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1133
      Height = 310
      ExplicitWidth = 1129
      ExplicitHeight = 309
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMFeriado.dsLISTA_FERIADOS
        object cxgrdCadastroDBTableView1FER_ID: TcxGridDBColumn
          DataBinding.FieldName = 'FER_ID'
          Width = 50
        end
        object cxgrdCadastroDBTableView1FER_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'FER_DESCRICAO'
          Width = 412
        end
        object cxgrdCadastroDBTableView1FER_DIA: TcxGridDBColumn
          DataBinding.FieldName = 'FER_DIA'
          Width = 36
        end
        object cxgrdCadastroDBTableView1FER_MES: TcxGridDBColumn
          DataBinding.FieldName = 'FER_MES'
          Width = 36
        end
        object cxgrdCadastroDBTableView1FER_ANO: TcxGridDBColumn
          DataBinding.FieldName = 'FER_ANO'
          Width = 48
        end
        object cxgrdCadastroDBTableView1FER_REPETIR_ANOS: TcxGridDBColumn
          DataBinding.FieldName = 'FER_REPETIR_ANOS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'N'#195'O'
              Value = 'N'
            end>
          Width = 55
        end
        object cxgrdCadastroDBTableView1FER_TIPO: TcxGridDBColumn
          DataBinding.FieldName = 'FER_TIPO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'ESTADUAL'
              ImageIndex = 0
              Value = 'E'
            end
            item
              Description = 'FACULTATIVO'
              Value = 'F'
            end
            item
              Description = 'MUNICIPAL'
              Value = 'M'
            end
            item
              Description = 'NACIONAL'
              Value = 'N'
            end>
          Width = 111
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 361
      Width = 1133
      ExplicitTop = 420
      ExplicitWidth = 1129
      inherited acttb1: TActionToolBar
        Width = 1131
        ExplicitWidth = 1127
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1143
    Caption = 'Cadastro de Feriados'
    ExplicitWidth = 1139
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42431.594565868060000000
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
