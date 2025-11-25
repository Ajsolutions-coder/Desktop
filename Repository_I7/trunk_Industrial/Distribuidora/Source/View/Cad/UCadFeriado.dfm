inherited frmCadFeriado: TfrmCadFeriado
  Caption = 'Sistema de Gest'#227'o - Cadastros'
  ClientHeight = 495
  OnClose = FormClose
  ExplicitWidth = 1064
  ExplicitHeight = 524
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 495
    ExplicitHeight = 495
    inherited pnlControles: TPanel
      Top = 430
      ExplicitTop = 430
      ExplicitWidth = 1048
      inherited btnFiltrar: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnVisualizar: TBitBtn
        Left = 140
        ExplicitLeft = 140
      end
      inherited btnIncluir: TBitBtn
        Left = 241
        ExplicitLeft = 241
      end
      inherited btnAlterar: TBitBtn
        Left = 342
        ExplicitLeft = 342
      end
      inherited btnExcluir: TBitBtn
        Left = 443
        ExplicitLeft = 443
      end
      inherited btnCancelar: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnImprimir: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnSair: TBitBtn
        Left = 645
        ExplicitLeft = 645
      end
      inherited btnOpcoes: TcxButton
        Left = 544
        ExplicitLeft = 544
      end
    end
    inherited pnlFiltro: TPanel
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
      end
      inherited chkTodaParte: TcxCheckBox
        State = cbsChecked
        Style.IsFontAssigned = True
        ExplicitLeft = 953
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 333
      ExplicitTop = 97
      ExplicitHeight = 333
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
    inherited pnlTitulo: TPanel
      Caption = 'Cadastro de Feriados'
      ExplicitWidth = 1048
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42431.594565868060000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
