inherited FrmCadUsuPerfil: TFrmCadUsuPerfil
  Caption = 'Perfil de Usu'#225'rio'
  ClientWidth = 685
  OnClose = FormClose
  ExplicitWidth = 701
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 685
    ExplicitWidth = 685
    inherited pnlControles: TPanel
      Width = 675
      ExplicitWidth = 675
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 2
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 0
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 7
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnImprimir: TcxButton
        Left = 509
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 6
        Visible = False
        ExplicitLeft = 509
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        TabOrder = 4
        ExplicitLeft = 409
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        TabOrder = 5
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      Width = 675
      ExplicitLeft = 5
      ExplicitTop = 5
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
        ExplicitWidth = 433
        Width = 433
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 585
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 585
        ExplicitHeight = 0
      end
      inherited btnFiltrar: TcxButton
        Left = 511
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 592
      end
      inherited btnConfigura: TcxButton
        Left = 593
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 632
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 675
      Height = 389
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
    inherited pnlButoon: TPanel
      Width = 675
      ExplicitWidth = 675
      inherited acttb1: TActionToolBar
        Width = 673
        ExplicitWidth = 673
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 446
      Style.IsFontAssigned = True
      ExplicitWidth = 675
      ExplicitHeight = 21
      Width = 675
    end
  end
  inherited pnlTitulo: TPanel
    Width = 685
    Caption = 'Cadastro de Perfil de Usu'#225'rio'
    ExplicitWidth = 685
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419377754630000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
