inherited frmCadMsgSistema: TfrmCadMsgSistema
  ClientHeight = 494
  ClientWidth = 833
  ExplicitWidth = 845
  ExplicitHeight = 532
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 833
    Height = 453
    ExplicitLeft = 136
    ExplicitTop = -63
    ExplicitWidth = 833
    ExplicitHeight = 453
    inherited pnlControles: TPanel
      Top = 388
      Width = 823
      ExplicitTop = 360
      ExplicitWidth = 819
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 205
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 306
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 104
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 407
      end
      inherited btnCancelar: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 709
      end
      inherited btnImprimir: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 810
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        ExplicitLeft = 508
      end
      inherited btnSair: TcxButton
        Left = 509
        LookAndFeel.SkinName = ''
        ExplicitLeft = 608
      end
    end
    inherited pnlFiltro: TPanel
      Width = 823
      Visible = False
      ExplicitWidth = 819
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'MENSAGEM'
          'STATUS'
          'TIPO SISTEMA')
        Text = 'STATUS'
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 583
        Width = 583
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 728
        ExplicitLeft = 724
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnConfigura: TcxButton
        Left = 740
        LookAndFeel.SkinName = ''
        ExplicitLeft = 736
      end
      inherited btnFiltrar: TcxButton
        Left = 780
        LookAndFeel.SkinName = ''
        ExplicitLeft = 776
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 823
      Height = 310
      ExplicitWidth = 819
      ExplicitHeight = 309
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMLicencas.dsLISTA_MSG_SISTEMA
        OptionsData.Editing = True
        OptionsSelection.CellSelect = True
        object gridItensDBTableViewCadastroDBTableView1MSG_SELECIONADO: TcxGridDBColumn
          DataBinding.FieldName = 'MSG_SELECIONADO'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.ImmediatePost = True
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 27
        end
        object cxgrdCadastroDBTableView1MSG_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'MSG_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 2
              Value = 'I'
            end>
          Properties.ShowDescriptions = False
          Options.Editing = False
          Width = 40
        end
        object cxgrdCadastroDBTableView1MSG_ID: TcxGridDBColumn
          DataBinding.FieldName = 'MSG_ID'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1MSG_TIPO_SISTEMA: TcxGridDBColumn
          DataBinding.FieldName = 'MSG_TIPO_SISTEMA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'COMERCIAL'
              ImageIndex = 0
              Value = 'C'
            end
            item
              Description = 'INDUSTRIAL'
              Value = 'I'
            end
            item
              Description = 'DISTIBUIDORA'
              Value = 'D'
            end
            item
              Description = 'HOTEL'
              Value = 'H'
            end
            item
              Description = 'TODOS'
              Value = 'T'
            end>
          Options.Editing = False
          Width = 99
        end
        object cxgrdCadastroDBTableView1MSG_DT_INICIAL: TcxGridDBColumn
          DataBinding.FieldName = 'MSG_DT_INICIAL'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1MSG_DT_FINAL: TcxGridDBColumn
          DataBinding.FieldName = 'MSG_DT_FINAL'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1MSG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'MSG_DESCRICAO'
          Options.Editing = False
          Width = 306
        end
        object gridItensDBTableViewCadastroDBTableView1Column1: TcxGridDBColumn
          DataBinding.FieldName = 'REV_NOME'
          Width = 129
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 361
      Width = 823
      ExplicitLeft = 0
      ExplicitTop = 367
      ExplicitWidth = 823
      inherited acttb1: TActionToolBar
        Width = 821
        ExplicitWidth = 817
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 833
    Caption = 'Cadastro de Mensagens'
    ExplicitWidth = 829
    object grpMarcar: TGroupBox
      AlignWithMargins = True
      Left = 5
      Top = 2
      Width = 78
      Height = 37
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
      TabOrder = 0
      object btnDesmarcar: TBitBtn
        Left = 40
        Top = 13
        Width = 25
        Height = 21
        Hint = 'Desmarcar Todos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333333333000033338833333333333333333F333333333333
          0000333911833333983333333388F333333F3333000033391118333911833333
          38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
          911118111118333338F3338F833338F3000033333911111111833333338F3338
          3333F8330000333333911111183333333338F333333F83330000333333311111
          8333333333338F3333383333000033333339111183333333333338F333833333
          00003333339111118333333333333833338F3333000033333911181118333333
          33338333338F333300003333911183911183333333383338F338F33300003333
          9118333911183333338F33838F338F33000033333913333391113333338FF833
          38F338F300003333333333333919333333388333338FFF830000333333333333
          3333333333333333333888330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = btnDesmarcarClick
      end
      object btnMarcar: TBitBtn
        Left = 12
        Top = 13
        Width = 25
        Height = 21
        Hint = 'Marcar Todos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333330000333333333333333333333333F33333333333
          00003333344333333333333333388F3333333333000033334224333333333333
          338338F3333333330000333422224333333333333833338F3333333300003342
          222224333333333383333338F3333333000034222A22224333333338F338F333
          8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
          33333338F83338F338F33333000033A33333A222433333338333338F338F3333
          0000333333333A222433333333333338F338F33300003333333333A222433333
          333333338F338F33000033333333333A222433333333333338F338F300003333
          33333333A222433333333333338F338F00003333333333333A22433333333333
          3338F38F000033333333333333A223333333333333338F830000333333333333
          333A333333333333333338330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = btnMarcarClick
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43644.611064166670000000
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
