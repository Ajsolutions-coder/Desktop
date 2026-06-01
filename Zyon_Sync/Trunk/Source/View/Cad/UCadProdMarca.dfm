inherited FrmCadProdMarca: TFrmCadProdMarca
  ClientWidth = 786
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 802
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 786
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 786
    inherited pnlControles: TPanel
      Width = 776
      StyleElements = [seFont, seClient, seBorder]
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
        Align = alNone
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnOpcoes: TcxButton
        Top = 142
        ExplicitTop = 142
      end
      inherited btnSair: TcxButton
        Top = 177
        LookAndFeel.SkinName = ''
        ExplicitTop = 177
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 776
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 776
      inherited lb2: TLabel
        StyleElements = [seFont, seClient, seBorder]
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 0
        Width = 0
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 673
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 0
        Width = 0
      end
      inherited btnConfigura: TcxButton
        Left = 733
        LookAndFeel.SkinName = ''
      end
      inherited btnFiltrar: TcxButton
        Left = 693
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 776
    end
    inherited pnlButoon: TPanel
      Width = 776
      StyleElements = [seFont, seClient, seBorder]
    end
    inherited pgbStatus: TcxProgressBar
      Width = 776
    end
  end
  inherited pnlTitulo: TPanel
    Width = 786
    Caption = 'Cadastro de Marcas de Produtos'
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 776
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42348.557717557880000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
