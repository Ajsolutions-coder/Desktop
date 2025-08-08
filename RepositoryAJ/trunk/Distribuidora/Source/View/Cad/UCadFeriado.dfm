inherited frmCadFeriado: TfrmCadFeriado
  Caption = 'Sistema de Gest'#227'o - Cadastros'
  ClientHeight = 495
  OnClose = FormClose
  ExplicitHeight = 534
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 454
    ExplicitHeight = 454
    inherited pnlControles: TPanel
      Top = 341
      ExplicitTop = 362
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
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 284
      ExplicitHeight = 306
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
      Top = 401
      ExplicitTop = 422
    end
    inherited pgbStatus: TcxProgressBar
      Top = 428
      ExplicitHeight = 21
    end
  end
  inherited pnlTitulo: TPanel
    Caption = 'Cadastro de Feriados'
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
