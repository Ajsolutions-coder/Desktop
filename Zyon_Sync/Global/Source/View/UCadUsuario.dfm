inherited FrmCadUsuario: TFrmCadUsuario
  ClientWidth = 861
  StyleElements = [seFont, seClient, seBorder]
  OnClose = FormClose
  ExplicitWidth = 877
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 861
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 861
    inherited pnlControles: TPanel
      Width = 851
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
      Width = 851
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 851
      inherited lb2: TLabel
        StyleElements = [seFont, seClient, seBorder]
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 0
        Width = 0
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 748
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 75
        Width = 75
      end
      inherited btnConfigura: TcxButton
        Left = 808
        LookAndFeel.SkinName = ''
      end
      inherited btnFiltrar: TcxButton
        Left = 768
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 851
    end
    inherited pnlButoon: TPanel
      Width = 851
      StyleElements = [seFont, seClient, seBorder]
    end
    inherited pgbStatus: TcxProgressBar
      Width = 851
    end
  end
  inherited pnlTitulo: TPanel
    Width = 861
    Caption = 'Cadastro de Usu'#225'rios'
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 851
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 352
    PixelsPerInch = 96
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 232
    Top = 352
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419372546300000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 136
    Top = 352
  end
end
