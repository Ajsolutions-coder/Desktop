inherited FrmCadGondola: TFrmCadGondola
  Caption = 'G'#244'ndola'
  ClientWidth = 998
  OnClose = FormClose
  ExplicitWidth = 1014
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 998
    ExplicitWidth = 998
    inherited pnlControles: TPanel
      Width = 988
      ExplicitWidth = 988
      inherited btnIncluir: TcxButton
        Left = 193
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        Left = 294
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        Left = 92
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        Left = 395
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 697
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
      end
      inherited btnImprimir: TcxButton
        Left = 496
        LookAndFeel.SkinName = ''
        OnClick = btnImprimirClick
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 597
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 798
        LookAndFeel.SkinName = ''
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
      object grpMarcar: TGroupBox
        AlignWithMargins = True
        Left = 8
        Top = 2
        Width = 81
        Height = 53
        Margins.Top = 0
        Margins.Bottom = 0
        Align = alLeft
        Caption = ' Selecionar '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 9
        ExplicitHeight = 60
        object btnMarcar: TcxButton
          Left = 9
          Top = 20
          Width = 28
          Height = 25
          Hint = 'Marcar Todos'
          OptionsImage.ImageIndex = 30
          OptionsImage.Images = DMBase.ilImagens
          TabOrder = 0
          OnClick = btnMarcarClick
        end
        object btnDesmarcar: TcxButton
          Left = 43
          Top = 20
          Width = 28
          Height = 25
          Hint = 'Desmarcar Todos'
          OptionsImage.ImageIndex = 31
          OptionsImage.Images = DMBase.ilImagens
          TabOrder = 1
          OnClick = btnDesmarcarClick
        end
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
      inherited chkTodaParte: TcxCheckBox
        Left = 900
        ExplicitLeft = 900
        ExplicitWidth = 77
      end
      inherited btnConfigura: TcxButton
        Left = 945
        LookAndFeel.SkinName = ''
        ExplicitLeft = 945
      end
      inherited btnFiltrar: TcxButton
        Left = 905
        LookAndFeel.SkinName = ''
        ExplicitLeft = 905
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 988
      Height = 383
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
      ExplicitWidth = 988
      inherited acttb1: TActionToolBar
        Width = 986
        ExplicitWidth = 986
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 434
      ExplicitWidth = 988
      ExplicitHeight = 24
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
