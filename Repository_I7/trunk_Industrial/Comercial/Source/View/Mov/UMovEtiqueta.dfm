inherited FrmMovEtiqueta: TFrmMovEtiqueta
  Caption = ''
  ClientWidth = 830
  OnClose = FormClose
  ExplicitWidth = 846
  ExplicitHeight = 545
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 830
    ExplicitWidth = 830
    inherited pnlControles: TPanel
      Width = 820
      Color = 13565951
      ParentBackground = False
      ExplicitWidth = 820
      inherited btnVisualizar: TBitBtn
        Left = 125
        ExplicitLeft = 125
      end
      inherited btnIncluir: TBitBtn
        Left = 242
        ExplicitLeft = 242
      end
      inherited btnAlterar: TBitBtn
        Left = 360
        ExplicitLeft = 360
      end
      inherited btnExcluir: TBitBtn
        Top = 90
        ExplicitTop = 90
      end
      inherited btnCancelar: TBitBtn
        Left = 478
        ExplicitLeft = 478
      end
      inherited btnImprimir: TBitBtn
        Left = 596
        Caption = 'Etiquetas [F8]'
        ExplicitLeft = 596
      end
      inherited btnSair: TBitBtn
        Left = 714
        Width = 99
        ExplicitLeft = 714
        ExplicitWidth = 99
      end
      inherited btnOpcoes: TcxButton
        Left = 713
        Top = 90
        Height = 51
        ExplicitLeft = 713
        ExplicitTop = 90
        ExplicitHeight = 51
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 820
      ExplicitWidth = 820
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMEtiqueta.dsLISTA_ETIQUETA
        object cxgrdbclmnCadastroDBTableView1ETIQ_ID: TcxGridDBColumn
          Caption = 'N'#250'mero'
          DataBinding.FieldName = 'ETIQ_ID'
        end
        object cxgrdbclmnCadastroDBTableView1ETIQ_EMISSAO: TcxGridDBColumn
          Caption = 'Emiss'#227'o'
          DataBinding.FieldName = 'ETIQ_EMISSAO'
          Width = 90
        end
        object cxgrdbclmnCadastroDBTableView1ETIQ_QUANTIDADE: TcxGridDBColumn
          Caption = 'Qtde'
          DataBinding.FieldName = 'ETIQ_QUANTIDADE'
          Width = 45
        end
        object cxgrdbclmnCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
          Caption = 'Descri'#231#227'o Produto'
          DataBinding.FieldName = 'PRD_DESCRICAO'
          Width = 420
        end
        object cxgrdbclmnCadastroDBTableView1ETIQ_PONTOS: TcxGridDBColumn
          Caption = 'Pontos'
          DataBinding.FieldName = 'ETIQ_PONTOS'
          Width = 50
        end
        object cxgrdbclmnCadastroDBTableView1COST_NOME: TcxGridDBColumn
          Caption = 'Costureiro'
          DataBinding.FieldName = 'COST_NOME'
          Width = 119
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 820
      Caption = 'Movimenta'#231#227'o de Etiquetas.'
      Color = 13565951
      ParentBackground = False
      ExplicitWidth = 820
      object btn1: TBitBtn
        Left = 709
        Top = 4
        Width = 102
        Height = 31
        Caption = 'Relat'#243'rio'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        Layout = blGlyphTop
        NumGlyphs = 2
        ParentFont = False
        Spacing = 2
        TabOrder = 0
        OnClick = btn1Click
      end
    end
    inherited pnlLegenda: TPanel
      Width = 820
      ExplicitWidth = 820
      inherited grpLegenda: TGroupBox
        Width = 810
        ExplicitWidth = 810
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43510.518644479170000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
