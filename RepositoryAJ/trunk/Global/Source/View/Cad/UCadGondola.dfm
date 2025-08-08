inherited FrmCadGondola: TFrmCadGondola
  Caption = 'G'#244'ndola'
  ClientHeight = 599
  ClientWidth = 998
  OnClose = FormClose
  ExplicitWidth = 1010
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 998
    Height = 558
    ExplicitWidth = 998
    ExplicitHeight = 558
    inherited pnlControles: TPanel
      Top = 493
      Width = 988
      ExplicitWidth = 988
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
      Width = 988
      ExplicitWidth = 988
      inherited cbbFiltro: TcxComboBox
        Left = 13
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O'
          'USU'#193'RIO')
        Text = 'DESCRI'#199#195'O'
        ExplicitLeft = 13
        ExplicitWidth = 158
        Width = 158
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 724
        Width = 724
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar: TcxButton
        Left = 824
        LookAndFeel.SkinName = ''
        ExplicitLeft = 711
      end
      inherited btnConfigura: TcxButton
        Left = 906
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 988
      Height = 388
      ExplicitWidth = 988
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
      Top = 466
      Width = 988
      ExplicitWidth = 988
      inherited acttb1: TActionToolBar
        Width = 986
        ExplicitWidth = 986
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 445
      ExplicitWidth = 1141
      Width = 988
    end
  end
  inherited pnlTitulo: TPanel
    Width = 998
    Caption = 'Impress'#227'o de G'#244'ndola'
    ExplicitWidth = 998
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited pmOpcoes: TPopupMenu
    object mniN1: TMenuItem
      Caption = '-'
    end
    object mniEtiquetadeRoupas1: TMenuItem
      Caption = '[F9] - Etiqueta de Roupas'
      OnClick = mniEtiquetadeRoupas1Click
    end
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
