inherited FrmCadGondolaNut: TFrmCadGondolaNut
  Caption = 'G'#244'ndola com Valores Nutricional'
  ClientHeight = 598
  ClientWidth = 990
  OnClose = FormClose
  ExplicitWidth = 1006
  ExplicitHeight = 637
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 990
    Height = 557
    ExplicitWidth = 990
    ExplicitHeight = 557
    inherited pnlControles: TPanel
      Top = 492
      Width = 980
      ExplicitTop = 493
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
        Left = 409
        LookAndFeel.SkinName = ''
        OnClick = btnImprimirClick
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 980
      ExplicitWidth = 980
      inherited cbbFiltro: TcxComboBox
        Left = 13
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O'
          'USU'#193'RIO')
        Text = 'DESCRI'#199#195'O'
        ExplicitLeft = 13
        ExplicitWidth = 154
        Width = 154
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 720
        Width = 720
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 357
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 937
        LookAndFeel.SkinName = ''
        ExplicitLeft = 902
      end
      inherited btnFiltrar: TcxButton
        Left = 897
        LookAndFeel.SkinName = ''
        ExplicitLeft = 711
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 980
      Height = 414
      ExplicitWidth = 984
      ExplicitHeight = 388
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMGondola.dsLISTA_GONDOLA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'GDL_EMPRESA'
            Column = cxgrdbclmnCadastroDBTableView1GDL_SELECIONADO
          end>
        OptionsData.Editing = True
        OptionsSelection.CellSelect = True
        object cxgrdbclmnCadastroDBTableView1GDL_SELECIONADO: TcxGridDBColumn
          DataBinding.FieldName = 'GDL_SELECIONADO'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.ImmediatePost = True
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 34
        end
        object cxgrdbclmnCadastroDBTableView1GDL_PRODUTO: TcxGridDBColumn
          DataBinding.FieldName = 'GDL_PRODUTO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Width = 80
        end
        object cxgrdCadastroDBTableView1GDL_CODIGO_BARRAS: TcxGridDBColumn
          DataBinding.FieldName = 'GDL_CODIGO_BARRAS'
          Options.Editing = False
          Width = 113
        end
        object cxgrdCadastroDBTableView1GDL_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'GDL_DESCRICAO'
          Options.Editing = False
          Width = 318
        end
        object cxgrdCadastroDBTableView1GDL_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'GDL_VALOR'
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 80
        end
        object cxgrdCadastroDBTableView1GDL_UN: TcxGridDBColumn
          DataBinding.FieldName = 'GDL_UN'
          Options.Editing = False
          Width = 30
        end
        object cxgrdbclmnCadastroDBTableView1GDL_QUANTIDADE: TcxGridDBColumn
          DataBinding.FieldName = 'GDL_QUANTIDADE'
          Options.Editing = False
          Width = 72
        end
        object cxgrdCadastroDBTableView1GDL_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'GDL_USUARIO'
          Options.Editing = False
        end
        object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Options.Editing = False
          Width = 159
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 465
      Width = 980
      ExplicitTop = 466
      ExplicitWidth = 984
      inherited acttb1: TActionToolBar
        Width = 982
        ExplicitWidth = 982
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 990
    Caption = 'Impress'#227'o de G'#244'ndola com Valores Nutricional'
    ExplicitWidth = 994
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42684.453987997690000000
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
