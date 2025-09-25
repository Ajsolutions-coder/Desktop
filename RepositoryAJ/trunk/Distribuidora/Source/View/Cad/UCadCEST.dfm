inherited FrmCadCEST: TFrmCadCEST
  Caption = 'CEST'
  OnClose = FormClose
  TextHeight = 13
  inherited pnlDados: TPanel
    ExplicitWidth = 1151
    inherited pnlControles: TPanel
      ExplicitWidth = 1141
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 1
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 2
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 0
      end
      inherited btnExcluir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
        TabOrder = 4
        ExplicitLeft = 409
      end
      inherited btnCancelar: TcxButton
        Left = 812
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 3
        Visible = False
        ExplicitLeft = 812
      end
      inherited btnImprimir: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        TabOrder = 7
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        TabOrder = 6
        ExplicitLeft = 610
      end
      object btnAtualizarNCM: TcxButton
        Left = 308
        Top = 2
        Width = 101
        Height = 53
        Align = alLeft
        Caption = 'Att Produto [F9]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 2
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 9
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnAtualizarNCMClick
      end
    end
    inherited pnlFiltro: TPanel
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'CEST'
          'NCM'
          '')
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 519
        Width = 519
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1055
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 750
        ExplicitTop = 6
      end
    end
    inherited cxgrdCadastro: TcxGrid
      ExplicitWidth = 1141
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMCEST.dsLISTA_CEST
        object cxgrdbclmnCadastroDBTableView1CEST_CODIGO: TcxGridDBColumn
          DataBinding.FieldName = 'CEST_CODIGO'
          Width = 74
        end
        object cxgrdbclmnCadastroDBTableView1CEST_NCM: TcxGridDBColumn
          DataBinding.FieldName = 'CEST_NCM'
          Width = 83
        end
        object cxgrdbclmnCadastroDBTableView1CEST_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CEST_DESCRICAO'
          Width = 596
        end
      end
    end
    inherited pnlButoon: TPanel
      ExplicitWidth = 1141
    end
    object pgbStatus: TcxProgressBar
      Left = 0
      Top = 0
      TabOrder = 4
      Width = 1137
    end
  end
  inherited pnlTitulo: TPanel
    Caption = 'Cadastro de CEST - C'#243'digo de Especifica'#231#227'o de ST'
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42416.687106967590000000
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
