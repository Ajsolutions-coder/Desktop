inherited FrmCadUsuPerfil: TFrmCadUsuPerfil
  Caption = 'Cadastro de Perfil de Usu'#225'rio'
  ClientWidth = 685
  OnClose = FormClose
  ExplicitTop = -89
  ExplicitWidth = 691
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 685
    ExplicitWidth = 685
    inherited pnlControles: TPanel
      Width = 675
      ExplicitWidth = 675
      inherited btnFiltrar: TBitBtn
        Left = 623
        Top = 75
        Enabled = False
        TabOrder = 8
        Visible = False
        ExplicitLeft = 623
        ExplicitTop = 75
      end
      inherited btnVisualizar: TBitBtn
        Left = 35
        Top = 6
        TabOrder = 0
        ExplicitLeft = 35
        ExplicitTop = 6
      end
      inherited btnIncluir: TBitBtn
        Left = 136
        Top = 6
        TabOrder = 1
        ExplicitLeft = 136
        ExplicitTop = 6
      end
      inherited btnAlterar: TBitBtn
        Left = 237
        Top = 6
        TabOrder = 2
        ExplicitLeft = 237
        ExplicitTop = 6
      end
      inherited btnExcluir: TBitBtn
        Left = 338
        Top = 6
        TabOrder = 3
        ExplicitLeft = 338
        ExplicitTop = 6
      end
      inherited btnCancelar: TBitBtn
        Left = 621
        Top = 69
        Enabled = False
        TabOrder = 7
        Visible = False
        ExplicitLeft = 621
        ExplicitTop = 69
      end
      inherited btnImprimir: TBitBtn
        Top = 68
        Enabled = False
        Visible = False
        ExplicitTop = 68
      end
      inherited btnSair: TBitBtn
        Left = 540
        Top = 6
        TabOrder = 5
        ExplicitLeft = 540
        ExplicitTop = 6
      end
      inherited btnOpcoes: TcxButton
        Left = 439
        Top = 6
        TabOrder = 4
        ExplicitLeft = 439
        ExplicitTop = 6
      end
    end
    inherited pnlFiltro: TPanel
      Width = 675
      ExplicitWidth = 675
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'PERFIL'
          'FORMUL'#193'RIO'
          'C'#211'DIGO PERFIL'
          'C'#211'DIGO FORMUL'#193'RIO')
        Text = 'PERFIL'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 433
        Width = 433
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 585
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 585
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 675
      ExplicitWidth = 675
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMUsuarioPerfil.dsLISTA_USU_PERFIL
        object cxgrdCadastroDBTableView1PERFIL: TcxGridDBColumn
          DataBinding.FieldName = 'PERFIL'
          Visible = False
          GroupIndex = 0
          Options.IncSearch = False
          Width = 370
        end
        object cxgrdCadastroDBTableView1UPLF_FORMULARIO: TcxGridDBColumn
          DataBinding.FieldName = 'UPLF_FORMULARIO'
        end
        object cxgrdCadastroDBTableView1FORM_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'FORM_DESCRICAO'
          Width = 363
        end
        object cxgrdCadastroDBTableView1UPLF_INCLUIR: TcxGridDBColumn
          DataBinding.FieldName = 'UPLF_INCLUIR'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 44
        end
        object cxgrdCadastroDBTableView1UPLF_ALTERAR: TcxGridDBColumn
          DataBinding.FieldName = 'UPLF_ALTERAR'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 52
        end
        object cxgrdCadastroDBTableView1UPLF_EXCLUIR: TcxGridDBColumn
          DataBinding.FieldName = 'UPLF_EXCLUIR'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 48
        end
        object cxgrdCadastroDBTableView1UPLF_CANCELAR: TcxGridDBColumn
          DataBinding.FieldName = 'UPLF_CANCELAR'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 49
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 675
      Caption = 'Cadastro de Perfil de Usu'#225'rio'
      ExplicitWidth = 675
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419377754630000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
