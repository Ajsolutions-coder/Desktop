inherited FrmCadCFOP: TFrmCadCFOP
  Caption = 'Sistema de Gest'#227'o - Fiscal'
  ClientWidth = 994
  OnClose = FormClose
  ExplicitTop = -100
  ExplicitWidth = 1010
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 994
    ExplicitWidth = 994
    inherited pnlControles: TPanel
      Width = 984
      ExplicitWidth = 984
      inherited btnOpcoes: TcxButton
        Left = 594
        ExplicitLeft = 594
      end
      inherited btnVisualizar: TcxButton
        Left = 190
        LookAndFeel.SkinName = ''
        ExplicitLeft = 190
      end
      inherited btnIncluir: TcxButton
        Left = 291
        LookAndFeel.SkinName = ''
        ExplicitLeft = 291
      end
      inherited btnAlterar: TcxButton
        Left = 392
        LookAndFeel.SkinName = ''
        ExplicitLeft = 392
      end
      inherited btnExcluir: TcxButton
        Left = 493
        LookAndFeel.SkinName = ''
        ExplicitLeft = 493
      end
      inherited btnCancelar: TcxButton
        Left = 802
        Top = 6
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 802
        ExplicitTop = 6
      end
      inherited btnImprimir: TcxButton
        Left = 811
        Top = 6
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 811
        ExplicitTop = 6
      end
      inherited btnSair: TcxButton
        Left = 695
        LookAndFeel.SkinName = ''
        ExplicitLeft = 695
      end
    end
    inherited pnlFiltro: TPanel
      Width = 984
      ExplicitTop = 5
      ExplicitWidth = 984
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 889
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 889
      end
      inherited edtPesquisa: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar1: TcxButton
        Left = 942
        LookAndFeel.SkinName = ''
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
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419158958340000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
