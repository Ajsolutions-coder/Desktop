inherited frmCadUsuario: TfrmCadUsuario
  Caption = 'Cadastro de Usu'#225'rio'
  ClientHeight = 472
  ClientWidth = 724
  OnClose = FormClose
  ExplicitWidth = 730
  ExplicitHeight = 501
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 724
    Height = 472
    ExplicitWidth = 724
    ExplicitHeight = 472
    inherited pnlControles: TPanel
      Top = 407
      Width = 714
      ExplicitTop = 407
      ExplicitWidth = 714
      inherited btnFiltrar: TBitBtn
        Left = 550
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 550
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 105
        ExplicitLeft = 105
      end
      inherited btnIncluir: TBitBtn
        Left = 206
        ExplicitLeft = 206
      end
      inherited btnAlterar: TBitBtn
        Left = 307
        ExplicitLeft = 307
      end
      inherited btnExcluir: TBitBtn
        Left = 408
        ExplicitLeft = 408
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
        Left = 509
        ExplicitLeft = 509
      end
    end
    inherited pnlFiltro: TPanel
      Width = 714
      ExplicitWidth = 714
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
        Left = 145
        Properties.OnChange = edtFiltroPropertiesChange
        OnKeyPress = edtFiltroKeyPress
        ExplicitLeft = 145
        ExplicitWidth = 469
        Width = 469
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 617
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 617
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 714
      Height = 310
      ExplicitWidth = 714
      ExplicitHeight = 310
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
    inherited pnlTitulo: TPanel
      Width = 714
      Caption = 'Cadastro de Usu'#225'rios'
      ExplicitWidth = 714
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
end
