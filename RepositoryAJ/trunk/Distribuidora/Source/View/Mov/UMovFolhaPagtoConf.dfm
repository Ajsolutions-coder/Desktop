inherited FrmMovFolhaPagtoConf: TFrmMovFolhaPagtoConf
  Caption = 'Sistema de Gest'#227'o - Departamento Pessoal'
  ClientWidth = 946
  OnClose = FormClose
  ExplicitWidth = 958
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 946
    inherited pnlControles: TPanel
      inherited btnFiltrar: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnVisualizar: TBitBtn
        Left = 177
        ExplicitLeft = 177
      end
      inherited btnIncluir: TBitBtn
        Left = 280
        ExplicitLeft = 280
      end
      inherited btnAlterar: TBitBtn
        Left = 383
        ExplicitLeft = 383
      end
      inherited btnExcluir: TBitBtn
        Left = 486
        ExplicitLeft = 486
      end
      inherited btnCancelar: TBitBtn
        Left = 18
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 18
        ExplicitTop = 6
      end
      inherited btnImprimir: TBitBtn
        Left = 33
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 33
        ExplicitTop = 6
      end
      inherited btnSair: TBitBtn
        Left = 690
        ExplicitLeft = 690
      end
      inherited btnOpcoes: TcxButton
        Left = 589
        ExplicitLeft = 589
      end
    end
    inherited cxgrdCadastro: TcxGrid
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMFolhaPagamento.dsLISTA_FOLHA_PAG_CONF
        object cxgrdCadastroDBTableView1FLC_PADRAO: TcxGridDBColumn
          DataBinding.FieldName = 'FLC_PADRAO'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 53
        end
        object cxgrdCadastroDBTableView1FLC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'FLC_ID'
          Width = 49
        end
        object cxgrdCadastroDBTableView1FLC_BANCO: TcxGridDBColumn
          DataBinding.FieldName = 'FLC_BANCO'
        end
        object cxgrdCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn
          DataBinding.FieldName = 'BCO_NOME_BANCO'
          Width = 159
        end
        object cxgrdCadastroDBTableView1FLC_CONTA: TcxGridDBColumn
          DataBinding.FieldName = 'FLC_CONTA'
          Width = 66
        end
        object cxgrdCadastroDBTableView1FLC_CONTA_DIG: TcxGridDBColumn
          DataBinding.FieldName = 'FLC_CONTA_DIG'
          Width = 26
        end
        object cxgrdCadastroDBTableView1FLC_AGENCIA: TcxGridDBColumn
          DataBinding.FieldName = 'FLC_AGENCIA'
          Width = 71
        end
        object cxgrdCadastroDBTableView1FLC_AGENCIA_DIG: TcxGridDBColumn
          DataBinding.FieldName = 'FLC_AGENCIA_DIG'
        end
        object cxgrdCadastroDBTableView1FLC_CONVENIO: TcxGridDBColumn
          DataBinding.FieldName = 'FLC_CONVENIO'
          Width = 97
        end
        object cxgrdCadastroDBTableView1FLC_EMP_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'FLC_EMP_NOME'
          Width = 229
        end
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 946
    Caption = 'Configura'#231#245'es de Folhas de Pagamentos'
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.439900509250000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
