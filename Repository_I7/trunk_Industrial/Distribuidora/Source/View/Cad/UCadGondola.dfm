inherited FrmCadGondola: TFrmCadGondola
  Caption = 'Sistema de Gest'#227'o Comercial'
  ClientWidth = 994
  OnClose = FormClose
  ExplicitTop = -100
  ExplicitWidth = 1000
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 994
    ExplicitWidth = 994
    inherited pnlControles: TPanel
      Width = 984
      ExplicitWidth = 984
      inherited btnFiltrar: TBitBtn
        Left = 795
        Enabled = False
        Visible = False
        ExplicitLeft = 795
      end
      inherited btnVisualizar: TBitBtn
        Left = 139
        ExplicitLeft = 139
      end
      inherited btnIncluir: TBitBtn
        Left = 240
        ExplicitLeft = 240
      end
      inherited btnAlterar: TBitBtn
        Left = 341
        ExplicitLeft = 341
      end
      inherited btnExcluir: TBitBtn
        Left = 442
        ExplicitLeft = 442
      end
      inherited btnCancelar: TBitBtn
        Left = 694
        Enabled = False
        Visible = False
        ExplicitLeft = 694
      end
      inherited btnImprimir: TBitBtn
        Left = 543
        OnClick = btnImprimirClick
        ExplicitLeft = 543
      end
      inherited btnSair: TBitBtn
        Left = 745
        ExplicitLeft = 745
      end
      inherited btnOpcoes: TcxButton
        Left = 644
        ExplicitLeft = 644
      end
    end
    inherited pnlFiltro: TPanel
      Width = 984
      ExplicitWidth = 984
      inherited lb2: TLabel
        Left = 175
        ExplicitLeft = 175
      end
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
        Left = 175
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitLeft = 175
        ExplicitWidth = 720
        Width = 720
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 896
        State = cbsChecked
        Style.IsFontAssigned = True
        ExplicitLeft = 896
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 984
      ExplicitTop = 97
      ExplicitWidth = 984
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
    inherited pnlTitulo: TPanel
      Width = 984
      Caption = 'Impress'#227'o de G'#244'ndola'
      ExplicitWidth = 984
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42684.453987997690000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
