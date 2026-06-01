inherited frmMovInventario: TfrmMovInventario
  Caption = 'Invent'#225'rio'
  ClientHeight = 604
  OnClose = FormClose
  ExplicitHeight = 643
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 563
    ExplicitHeight = 563
    inherited pnlControles: TPanel
      Top = 498
      ExplicitTop = 498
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
        Left = 409
        LookAndFeel.SkinName = ''
        ExplicitLeft = 409
      end
      inherited btnCancelar: TcxButton
        Left = 308
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnFiltrar: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 396
      ExplicitHeight = 396
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        OnFocusedRecordChanged = cxgrdCadastroDBTableView1FocusedRecordChanged
        DataController.DataSource = DMInventario.dsLISTA_INVENTARIO
        object cxgrdCadastroDBTableView1INV_STATUS: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'INV_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'DIGITADO'
              ImageIndex = 0
              Value = 'D'
            end
            item
              Description = 'FINALIZADO'
              ImageIndex = 1
              Value = 'F'
            end>
          Properties.ShowDescriptions = False
          Width = 46
        end
        object cxgrdCadastroDBTableView1INV_ID: TcxGridDBColumn
          DataBinding.FieldName = 'INV_ID'
          Width = 56
        end
        object cxgrdCadastroDBTableView1INV_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'INV_DT_LANCAMENTO'
          Width = 193
        end
        object cxgrdCadastroDBTableView1INV_DATA: TcxGridDBColumn
          DataBinding.FieldName = 'INV_DATA'
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object cxgrdCadastroDBTableView1INV_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'INV_VALOR'
          HeaderAlignmentHorz = taRightJustify
          Styles.Content = cxstylCor3
          Width = 93
        end
        object cxgrdCadastroDBTableView1INV_QUAL_ESTOQUE: TcxGridDBColumn
          DataBinding.FieldName = 'INV_QUAL_ESTOQUE'
          Width = 70
        end
        object cxgrdCadastroDBTableView1INV_PERC_ESTOQUE: TcxGridDBColumn
          DataBinding.FieldName = 'INV_PERC_ESTOQUE'
          HeaderAlignmentHorz = taRightJustify
          Width = 78
        end
        object gridItensDBTableView1INV_PERC_PRECO: TcxGridDBColumn
          Caption = '(%) Unit'#225'rio'
          DataBinding.FieldName = 'INV_PERC_PRECO'
          HeaderAlignmentHorz = taRightJustify
          Width = 78
        end
        object cxgrdCadastroDBTableView1INV_QUAL_PRECO: TcxGridDBColumn
          DataBinding.FieldName = 'INV_QUAL_PRECO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'CUSTO'
              ImageIndex = 0
              Value = 'C'
            end
            item
              Description = 'VENDA'
              Value = 'V'
            end>
          HeaderAlignmentHorz = taRightJustify
          Width = 50
        end
        object cxgrdCadastroDBTableView1INV_GERAR_ACERTO: TcxGridDBColumn
          Caption = 'Acerto'
          DataBinding.FieldName = 'INV_GERAR_ACERTO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              Value = 'N'
            end>
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 113
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 471
    end
    inherited pgbStatus: TcxProgressBar
      Top = 447
    end
  end
  inherited pnlTitulo: TPanel
    Caption = 'Movimenta'#231#227'o do Invent'#225'rio'
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
    inherited cxstylCor3: TcxStyle
      Font.Color = clBlack
    end
  end
  inherited pmOpcoes: TPopupMenu
    Left = 144
    Top = 128
    object N1: TMenuItem
      Caption = '-'
    end
    object FinalizarInventrio1: TMenuItem
      Caption = 'Finalizar Invent'#225'rio'
      ImageIndex = 9
      OnClick = FinalizarInventrio1Click
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42795.615000636570000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
    DesignInfo = 8388656
  end
end
