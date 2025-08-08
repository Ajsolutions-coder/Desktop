inherited FrmCadGondola: TFrmCadGondola
  Caption = 'Sistema de Gest'#227'o Comercial'
  ClientWidth = 998
  OnClose = FormClose
  ExplicitTop = -89
  ExplicitWidth = 1014
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 998
    ExplicitWidth = 998
    inherited pnlControles: TPanel
      Width = 988
      ExplicitWidth = 988
      inherited btnFiltrar: TBitBtn
        Left = 795
        Top = 75
        ExplicitLeft = 795
        ExplicitTop = 75
      end
      inherited btnOpcoes: TcxButton
        Left = 646
        ExplicitLeft = 646
      end
      inherited btnVisualizar: TcxButton
        Left = 141
        LookAndFeel.SkinName = ''
        ExplicitLeft = 141
      end
      inherited btnIncluir: TcxButton
        Left = 242
        LookAndFeel.SkinName = ''
        ExplicitLeft = 242
      end
      inherited btnAlterar: TcxButton
        Left = 343
        LookAndFeel.SkinName = ''
        ExplicitLeft = 343
      end
      inherited btnExcluir: TcxButton
        Left = 444
        LookAndFeel.SkinName = ''
        ExplicitLeft = 444
      end
      inherited btnCancelar: TcxButton
        Left = 694
        Top = 75
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 694
        ExplicitTop = 75
      end
      inherited btnImprimir: TcxButton
        Left = 545
        LookAndFeel.SkinName = ''
        OnClick = btnImprimirClick
        ExplicitLeft = 545
      end
      inherited btnSair: TcxButton
        Left = 747
        LookAndFeel.SkinName = ''
        ExplicitLeft = 747
      end
    end
    inherited pnlFiltro: TPanel
      Width = 988
      ExplicitTop = 5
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
      inherited chkTodaParte: TcxCheckBox
        Left = 900
        Style.IsFontAssigned = True
        ExplicitLeft = 900
      end
      inherited edtPesquisa: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar1: TcxButton
        Left = 946
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 988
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
      Width = 988
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42684.453987997690000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
