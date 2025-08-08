inherited FrmCadUsuPerfil: TFrmCadUsuPerfil
  ClientWidth = 817
  OnClose = FormClose
  ExplicitWidth = 833
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 817
    ExplicitWidth = 817
    inherited pnlControles: TPanel
      inherited btnCancelar: TBitBtn
        Top = 568
        Width = 100
        Align = alNone
        Enabled = False
        TabOrder = 6
        Visible = False
        ExplicitTop = 568
        ExplicitWidth = 100
      end
      inherited btnSair: TBitBtn
        Top = 252
        TabOrder = 5
        ExplicitTop = 252
      end
      inherited btnOpcoes: TcxButton
        Top = 202
        TabOrder = 4
        ExplicitTop = 202
      end
    end
    inherited pnlTitulo: TPanel
      Width = 807
      Caption = 'Cadastro de Perfil de Usu'#225'rio'
      ExplicitWidth = 807
    end
    inherited pnlGrid: TPanel
      Width = 677
      ExplicitWidth = 677
      inherited pnlFiltro: TPanel
        Width = 675
        ExplicitWidth = 675
        inherited lbl1: TLabel
          Left = 599
          ExplicitLeft = 599
        end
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
          ExplicitWidth = 459
          Width = 459
        end
        inherited cbbTodaParte: TcxComboBox
          Left = 599
          Properties.OnChange = cbbTodaPartePropertiesChange
          ExplicitLeft = 599
        end
      end
      inherited cxgrdCadastro: TcxGrid
        Width = 675
        ExplicitWidth = 675
        inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
          DataController.DataSource = DMUsuarioPerfil.dsLISTA_USU_PERFIL
          DataController.Summary.FooterSummaryItems = <
            item
              Kind = skCount
              Column = cxgrdCadastroDBTableView1UPLF_FORMULARIO
            end>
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
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419377754630000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
end
