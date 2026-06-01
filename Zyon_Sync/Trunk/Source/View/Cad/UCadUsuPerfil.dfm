inherited frmCadUsuPerfil: TfrmCadUsuPerfil
  Caption = 'Cadastro de Perfil de Usu'#225'rio'
  ClientWidth = 684
  OnClose = FormClose
  ExplicitWidth = 690
  ExplicitHeight = 620
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 684
    ExplicitWidth = 684
    inherited pnlControles: TPanel
      Width = 674
      ExplicitWidth = 674
      inherited btnFiltrar: TBitBtn
        Left = 623
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 623
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 85
        ExplicitLeft = 85
      end
      inherited btnIncluir: TBitBtn
        Left = 186
        ExplicitLeft = 186
      end
      inherited btnAlterar: TBitBtn
        Left = 287
        ExplicitLeft = 287
      end
      inherited btnExcluir: TBitBtn
        Left = 388
        ExplicitLeft = 388
      end
      inherited btnCancelar: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnImprimir: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnSair: TBitBtn
        Left = 489
        ExplicitLeft = 489
      end
    end
    inherited pnlFiltro: TPanel
      Width = 674
      ExplicitWidth = 674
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
        ExplicitWidth = 432
        Width = 432
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 584
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 584
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 674
      ExplicitWidth = 674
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
      Width = 674
      Caption = 'Cadastro de Perfil de Usu'#225'rio'
      ExplicitWidth = 674
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
