inherited FrmCadCFOP: TFrmCadCFOP
  Caption = 'CFOP'
  ClientWidth = 994
  OnClose = FormClose
  ExplicitWidth = 1010
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 994
    ExplicitWidth = 994
    inherited pnlControles: TPanel
      Width = 984
      ExplicitWidth = 984
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
      end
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
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnImprimir: TcxButton
        Left = 812
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 812
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      Width = 984
      ExplicitWidth = 984
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 964
        Width = 964
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 889
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 889
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 984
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
      ExplicitWidth = 984
      inherited acttb1: TActionToolBar
        Width = 982
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 994
    Caption = 'Cadastro de CFOP'
    ExplicitWidth = 994
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419158958340000000
      AssignedFormatValues = []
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
