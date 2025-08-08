inherited FrmCadCFOP: TFrmCadCFOP
  Caption = 'CFOP'
  ClientWidth = 994
  OnClose = FormClose
  ExplicitWidth = 1006
  ExplicitHeight = 636
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 994
    ExplicitWidth = 990
    inherited pnlControles: TPanel
      Width = 984
      ExplicitWidth = 980
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
      end
      inherited btnImprimir: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        ExplicitLeft = 409
      end
      inherited btnSair: TcxButton
        Left = 509
        LookAndFeel.SkinName = ''
        ExplicitLeft = 509
      end
    end
    inherited pnlFiltro: TPanel
      Width = 984
      ExplicitWidth = 980
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
        ExplicitWidth = 216
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 964
        Width = 964
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 365
      end
      inherited btnFiltrar: TcxButton
        Left = 820
        LookAndFeel.SkinName = ''
        ExplicitLeft = 816
      end
      inherited btnConfigura: TcxButton
        Left = 902
        LookAndFeel.SkinName = ''
        ExplicitLeft = 898
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 984
      Height = 384
      ExplicitWidth = 984
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMCFOP.dsLISTA_CFOP
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'CFOP_CODIGO'
            Column = cxgrdCadastroDBTableView1CFOP_CODIGO
          end>
        object cxgrdCadastroDBTableView1CFOP_CODIGO: TcxGridDBColumn
          DataBinding.FieldName = 'CFOP_CODIGO'
          Width = 62
        end
        object cxgrdCadastroDBTableView1CFOP_ENTRADA_SAIDA: TcxGridDBColumn
          DataBinding.FieldName = 'CFOP_ENTRADA_SAIDA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'ENTRADA'
              ImageIndex = 0
              Value = 'E'
            end
            item
              Description = 'SA'#205'DA'
              Value = 'S'
            end>
          Properties.PopupAlignment = taCenter
          Width = 109
        end
        object cxgrdCadastroDBTableView1CFOP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CFOP_DESCRICAO'
          Width = 532
        end
        object cxgrdCadastroDBTableView1CFOP_GRUPO: TcxGridDBColumn
          DataBinding.FieldName = 'CFOP_GRUPO'
          Width = 52
        end
        object cxgrdCadastroDBTableView1CFOPG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CFOPG_DESCRICAO'
          Width = 194
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 984
      ExplicitWidth = 980
      inherited acttb1: TActionToolBar
        Width = 982
        ExplicitWidth = 978
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 441
      ExplicitWidth = 984
      Width = 984
    end
  end
  inherited pnlTitulo: TPanel
    Width = 994
    Caption = 'Cadastro de CFOP'
    ExplicitWidth = 990
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419158958340000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited tmrPesquisa: TTimer
    OnTimer = nil
  end
end
