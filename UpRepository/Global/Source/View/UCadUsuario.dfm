inherited FrmCadUsuario: TFrmCadUsuario
  ClientWidth = 861
  OnClose = FormClose
  ExplicitWidth = 877
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 861
    ExplicitWidth = 861
    inherited pnlControles: TPanel
      inherited btnCancelar: TBitBtn
        Width = 100
        Align = alNone
        Enabled = False
        TabOrder = 6
        Visible = False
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
      Width = 851
      Caption = 'Cadastro de Usu'#225'rios'
      ExplicitWidth = 851
    end
    inherited pnlGrid: TPanel
      Width = 721
      ExplicitWidth = 721
      inherited pnlFiltro: TPanel
        Width = 719
        ExplicitWidth = 719
        inherited lbl1: TLabel
          Left = 643
          ExplicitLeft = 643
        end
        inherited cbbFiltro: TcxComboBox
          ParentFont = False
          Properties.Items.Strings = (
            'NOME'
            'PERFIL'
            'C'#211'DIGO')
          Style.IsFontAssigned = True
          Text = 'NOME'
        end
        inherited edtFiltro: TcxTextEdit
          Properties.OnChange = edtFiltroPropertiesChange
          OnKeyPress = edtFiltroKeyPress
          ExplicitWidth = 503
          Width = 503
        end
        inherited cbbTodaParte: TcxComboBox
          Left = 643
          Properties.OnChange = cbbTodaPartePropertiesChange
          ExplicitLeft = 643
        end
      end
      inherited cxgrdCadastro: TcxGrid
        Width = 719
        ExplicitWidth = 719
        inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
          DataController.DataSource = DMUsuario.dsLISTA_USUARIO
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              FieldName = 'USU_ID'
              Column = cxgrdCadastroDBTableView1USU_ID
            end>
          object cxgrdCadastroDBTableView1USU_ID: TcxGridDBColumn
            DataBinding.FieldName = 'USU_ID'
          end
          object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
            DataBinding.FieldName = 'USU_NOME'
            Width = 309
          end
          object cxgrdCadastroDBTableView1UPL_DESCRICAO: TcxGridDBColumn
            DataBinding.FieldName = 'UPL_DESCRICAO'
            Width = 309
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 352
    PixelsPerInch = 96
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 136
    Top = 352
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 232
    Top = 352
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419372546300000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
end
