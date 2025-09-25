inherited frmCadOcorrencia: TfrmCadOcorrencia
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 241
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 342
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 140
      end
      inherited btnExcluir: TcxButton
        Left = 510
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 645
      end
      inherited btnCancelar: TcxButton
        Left = 308
        LookAndFeel.SkinName = ''
        ExplicitLeft = 443
      end
      inherited btnImprimir: TcxButton
        Left = 409
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 544
      end
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 746
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 8
        ExplicitLeft = 846
      end
      inherited btn1: TBitBtn
        TabOrder = 7
      end
    end
    inherited pnlFiltro: TPanel
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMOcorrencia.dsLISTA_OCORRENCIA
        object cxgrdCadastroDBTableView1OCO_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'OCO_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 2
              Value = 'I'
            end>
          Properties.ShowDescriptions = False
          Width = 51
        end
        object cxgrdCadastroDBTableView1OCO_ID: TcxGridDBColumn
          DataBinding.FieldName = 'OCO_ID'
        end
        object cxgrdCadastroDBTableView1OCO_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'OCO_DESCRICAO'
          Width = 416
        end
        object cxgrdCadastroDBTableView1OCO_TIPO: TcxGridDBColumn
          DataBinding.FieldName = 'OCO_TIPO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'CR'#201'DITO'
              ImageIndex = 0
              Value = 'C'
            end
            item
              Description = 'D'#201'BITO'
              Value = 'D'
            end>
          Width = 89
        end
        object cxgrdCadastroDBTableView1OCO_FATOR: TcxGridDBColumn
          DataBinding.FieldName = 'OCO_FATOR'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'R$'
              ImageIndex = 0
              Value = 'D'
            end
            item
              Description = '%'
              Value = 'P'
            end>
          Width = 45
        end
        object cxgrdCadastroDBTableView1OCO_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'OCO_VALOR'
          Width = 81
        end
      end
    end
  end
  inherited pnlTitulo: TPanel
    Caption = 'Cadastro de Ocorr'#234'ncias'
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42419.377864062500000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
