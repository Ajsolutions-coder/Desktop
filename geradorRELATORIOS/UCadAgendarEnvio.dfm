inherited FrmCadAgendarEnvio: TFrmCadAgendarEnvio
  Caption = 'Agendamento Envio Relat'#243'rios'
  ClientHeight = 480
  OnClose = FormClose
  ExplicitHeight = 509
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 480
    ExplicitHeight = 480
    inherited pnlButoon: TPanel
      Top = 397
      ExplicitTop = 397
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 346
      ExplicitHeight = 346
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMAgendarEnvio.dsLISTA_AGENDAR_ENVIO
        object cxgrdCadastroDBTableView1AGD_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'AGD_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 1
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 2
              Value = 'I'
            end>
          Properties.ShowDescriptions = False
          Width = 59
        end
        object cxgrdCadastroDBTableView1AGD_ID: TcxGridDBColumn
          DataBinding.FieldName = 'AGD_ID'
        end
        object cxgrdCadastroDBTableView1AGD_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'AGD_DESCRICAO'
          Width = 345
        end
        object cxgrdCadastroDBTableView1AGD_TIPO_ENVIO: TcxGridDBColumn
          DataBinding.FieldName = 'AGD_TIPO_ENVIO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'DI'#193'RIO'
              ImageIndex = 0
              Value = 'D'
            end
            item
              Description = 'SEMANAL'
              Value = 'S'
            end
            item
              Description = 'MENSAL'
              Value = 'M'
            end
            item
              Description = 'ANUAL'
              Value = 'A'
            end>
          Width = 104
        end
        object cxgrdCadastroDBTableView1QUANDO_ENVIAR: TcxGridDBColumn
          DataBinding.FieldName = 'QUANDO_ENVIAR'
        end
        object cxgrdCadastroDBTableView1AGD_DIA: TcxGridDBColumn
          DataBinding.FieldName = 'AGD_DIA'
          Visible = False
          Width = 44
        end
        object cxgrdCadastroDBTableView1AGD_HORA: TcxGridDBColumn
          DataBinding.FieldName = 'AGD_HORA'
          Visible = False
          Width = 84
        end
        object cxgrdCadastroDBTableView1AGD_DATA: TcxGridDBColumn
          DataBinding.FieldName = 'AGD_DATA'
          Visible = False
          Width = 79
        end
        object cxgrdCadastroDBTableView1AGD_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'AGD_DT_LANCAMENTO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1AGD_ASSUNTO: TcxGridDBColumn
          DataBinding.FieldName = 'AGD_ASSUNTO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1AGD_DESTINATARIOS: TcxGridDBColumn
          DataBinding.FieldName = 'AGD_DESTINATARIOS'
          Visible = False
          Width = 79
        end
        object cxgrdCadastroDBTableView1AGD_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'AGD_USUARIO'
          Visible = False
        end
      end
    end
    inherited pnlControles: TPanel
      Top = 424
      ExplicitTop = 424
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
        OnClick = btnImprimirClick
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnOpcoes: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited pmOpcoes: TPopupMenu
    inherited ImpressoporEmail1: TMenuItem
      OnClick = ImpressoporEmail1Click
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43277.505430138890000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
