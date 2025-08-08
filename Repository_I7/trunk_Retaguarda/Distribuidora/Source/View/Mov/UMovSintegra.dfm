inherited FrmMovSintegra: TFrmMovSintegra
  Caption = 'Sistema de Gest'#227'o - Documentos Fiscais'
  ClientWidth = 808
  OnClose = FormClose
  ExplicitWidth = 824
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 808
    ExplicitWidth = 808
    inherited pnlControles: TPanel
      Width = 798
      ExplicitWidth = 798
      inherited btnFiltrar: TBitBtn
        Top = 74
        Enabled = False
        Visible = False
        ExplicitTop = 74
      end
      inherited btnVisualizar: TBitBtn
        Left = 40
        ExplicitLeft = 40
      end
      inherited btnIncluir: TBitBtn
        Left = 143
        ExplicitLeft = 143
      end
      inherited btnAlterar: TBitBtn
        Left = 246
        ExplicitLeft = 246
      end
      inherited btnExcluir: TBitBtn
        Left = 349
        ExplicitLeft = 349
      end
      inherited btnCancelar: TBitBtn
        Left = 74
        Top = 74
        Enabled = False
        Visible = False
        ExplicitLeft = 74
        ExplicitTop = 74
      end
      inherited btnImprimir: TBitBtn
        Left = 452
        ExplicitLeft = 452
      end
      inherited btnSair: TBitBtn
        Left = 656
        ExplicitLeft = 656
      end
      inherited btnOpcoes: TcxButton
        Left = 555
        ExplicitLeft = 555
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 798
      ExplicitTop = 46
      ExplicitWidth = 798
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMSintegra.dsLISTA_SINTEGRA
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
        object cxgrdCadastroDBTableView1Column1: TcxGridDBColumn
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 798
      Caption = 'Movimenta'#231#227'o Sintegra'
      ExplicitWidth = 798
    end
    inherited pnlLegenda: TPanel
      Width = 798
      Enabled = False
      Visible = False
      ExplicitWidth = 798
      inherited grpLegenda: TGroupBox
        Width = 788
        Visible = False
        ExplicitWidth = 788
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.440193541670000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
