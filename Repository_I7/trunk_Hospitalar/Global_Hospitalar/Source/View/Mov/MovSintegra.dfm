inherited FrmMovSintegra: TFrmMovSintegra
  Caption = 'Sistema de Gest'#227'o - Documentos Fiscais'
  ClientWidth = 808
  OnClose = FormClose
  ExplicitWidth = 814
  ExplicitHeight = 545
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 808
    ExplicitWidth = 808
    inherited pnlControles: TPanel
      Width = 804
      ExplicitWidth = 804
      inherited btnFiltrar: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnVisualizar: TBitBtn
        Left = 139
        ExplicitLeft = 139
      end
      inherited btnIncluir: TBitBtn
        Left = 246
        ExplicitLeft = 246
      end
      inherited btnAlterar: TBitBtn
        Left = 353
        ExplicitLeft = 353
      end
      inherited btnExcluir: TBitBtn
        Left = 459
        ExplicitLeft = 459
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
        Left = 565
        ExplicitLeft = 565
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 804
      ExplicitWidth = 804
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'SIN_MES; SIN_ANO'
            Column = cxgrdCadastroDBTableView1SIN_MES
          end>
        object cxgrdCadastroDBTableView1SIN_MES: TcxGridDBColumn
          DataBinding.FieldName = 'SIN_MES'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taLeftJustify
          Properties.Items = <
            item
              Description = 'JANEIRO'
              ImageIndex = 0
              Value = '1'
            end
            item
              Description = 'FEVEREIRO'
              Value = '2'
            end
            item
              Description = 'MAR'#199'O'
              Value = '3'
            end
            item
              Description = 'ABRIL'
              Value = '4'
            end
            item
              Description = 'MAIO'
              Value = '5'
            end
            item
              Description = 'JUNHO'
              Value = '6'
            end
            item
              Description = 'JULHO'
              Value = '7'
            end
            item
              Description = 'AGOSTO'
              Value = '8'
            end
            item
              Description = 'SETEMBRO'
              Value = '9'
            end
            item
              Description = 'OUTUBRO'
              Value = '10'
            end
            item
              Description = 'NOVEMBRO'
              Value = '11'
            end
            item
              Description = 'DEZEMBRO'
              Value = '12'
            end>
          Width = 98
        end
        object cxgrdCadastroDBTableView1SIN_ANO: TcxGridDBColumn
          DataBinding.FieldName = 'SIN_ANO'
        end
        object cxgrdCadastroDBTableView1SIN_DT_GERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'SIN_DT_GERACAO'
        end
        object cxgrdCadastroDBTableView1SIN_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'SIN_DT_LANCAMENTO'
          Width = 133
        end
        object cxgrdCadastroDBTableView1SIN_DT_INICIO: TcxGridDBColumn
          DataBinding.FieldName = 'SIN_DT_INICIO'
        end
        object cxgrdCadastroDBTableView1SIN_DT_FIM: TcxGridDBColumn
          DataBinding.FieldName = 'SIN_DT_FIM'
        end
        object cxgrdCadastroDBTableView1SIN_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'SIN_USUARIO'
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 219
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 804
      Caption = 'Movimenta'#231#227'o Sintegra'
      ExplicitWidth = 804
    end
    inherited pnlLegenda: TPanel
      Width = 804
      Enabled = False
      Visible = False
      ExplicitWidth = 804
      inherited grpLegenda: TGroupBox
        Width = 800
        Visible = False
        ExplicitWidth = 800
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43690.406818402780000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
