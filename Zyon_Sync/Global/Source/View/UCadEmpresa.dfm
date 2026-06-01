inherited FrmCadEmpresa: TFrmCadEmpresa
  ClientWidth = 1019
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1035
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1019
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1019
    inherited pnlControles: TPanel
      Width = 1009
      StyleElements = [seFont, seClient, seBorder]
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitTop = 52
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitTop = 102
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitTop = 152
      end
      inherited btnCancelar: TcxButton
        Width = 100
        Align = alNone
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 6
        Visible = False
        ExplicitWidth = 100
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 7
      end
      inherited btnOpcoes: TcxButton
        Top = 202
        TabOrder = 4
        ExplicitTop = 202
      end
      inherited btnSair: TcxButton
        Top = 252
        LookAndFeel.SkinName = ''
        TabOrder = 5
        ExplicitTop = 252
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1009
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 1009
      inherited lb2: TLabel
        StyleElements = [seFont, seClient, seBorder]
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 0
        Width = 0
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 906
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 233
        Width = 233
      end
      inherited btnConfigura: TcxButton
        Left = 966
        LookAndFeel.SkinName = ''
      end
      inherited btnFiltrar: TcxButton
        Left = 926
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1009
    end
    inherited pnlButoon: TPanel
      Width = 1009
      StyleElements = [seFont, seClient, seBorder]
    end
    inherited pgbStatus: TcxProgressBar
      Width = 1009
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1019
    Caption = 'Cadastro de Empresas'
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1009
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited cxGridPopupMenu1: TcxGridPopupMenu
    Left = 328
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42366.664704293980000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
