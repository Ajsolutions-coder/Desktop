inherited FrmCadCFOP: TFrmCadCFOP
  Caption = 'CFOP'
  ClientWidth = 994
  StyleElements = [seFont, seClient, seBorder]
  OnClose = FormClose
  ExplicitWidth = 1010
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 994
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 994
    inherited pnlControles: TPanel
      Width = 984
      StyleElements = [seFont, seClient, seBorder]
      ExplicitTop = 485
      ExplicitWidth = 984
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
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 984
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 984
      inherited lb2: TLabel
        StyleElements = [seFont, seClient, seBorder]
      end
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 655
        Width = 655
      end
      inherited chkTodaParte: TcxCheckBox
        ExplicitLeft = 1038
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnConfigura: TcxButton
        Left = 941
        LookAndFeel.SkinName = ''
        ExplicitLeft = 941
      end
      inherited btnFiltrar: TcxButton
        Left = 901
        LookAndFeel.SkinName = ''
        ExplicitLeft = 901
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 984
      Height = 383
      ExplicitWidth = 984
      ExplicitHeight = 383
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
      StyleElements = [seFont, seClient, seBorder]
      ExplicitTop = 458
      ExplicitWidth = 984
      inherited acttb1: TActionToolBar
        Width = 982
        ExplicitWidth = 982
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 434
      ExplicitTop = 434
      ExplicitWidth = 984
      ExplicitHeight = 24
      Width = 984
    end
  end
  inherited pnlTitulo: TPanel
    Width = 994
    Caption = 'Cadastro de CFOP'
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 994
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
