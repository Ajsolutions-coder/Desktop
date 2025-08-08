inherited FrmManBorderoFolhaPagSelColaborador: TFrmManBorderoFolhaPagSelColaborador
  Caption = 'Selecionar Colaboradores para Gerar Folha de Pagamento'
  ClientWidth = 923
  OnClose = FormClose
  ExplicitWidth = 929
  ExplicitHeight = 469
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Width = 923
    ExplicitWidth = 923
    inherited btnFechar: TBitBtn
      Left = 791
      ExplicitLeft = 791
    end
    inherited btnCancelar: TBitBtn
      Left = 662
      ExplicitLeft = 662
    end
    inherited btnConfirmar: TBitBtn
      Left = 790
      Caption = 'Gerar [F12]'
      ExplicitLeft = 790
    end
  end
  inherited pnlDados: TPanel
    Width = 923
    ExplicitWidth = 923
    inherited pgcManutencao: TPageControl
      Width = 919
      ExplicitWidth = 919
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 911
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 911
          ExplicitWidth = 911
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 907
            Height = 46
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 0
            object grpMarcar: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 2
              Width = 78
              Height = 39
              Margins.Top = 0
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
                Left = 39
                Top = 16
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
                Top = 16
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
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 48
            Width = 907
            Height = 312
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataSource = DMBorderoFolhaPagto.dtsLISTA_COLABORADOR
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              Styles.Selection = cxstylCorSel
              object cxgrdCadastroDBTableView1COL_SELECIONADO: TcxGridDBColumn
                DataBinding.FieldName = 'COL_SELECIONADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 32
              end
              object cxgrdCadastroDBTableView1COL_ID: TcxGridDBColumn
                DataBinding.FieldName = 'COL_ID'
                Options.Editing = False
                Width = 69
              end
              object cxgrdCadastroDBTableView1COL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'COL_NOME'
                Options.Editing = False
                Width = 324
              end
              object cxgrdCadastroDBTableView1COL_DT_NASCIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'COL_DT_NASCIMENTO'
                Options.Editing = False
                Width = 114
              end
              object cxgrdCadastroDBTableView1COL_PROFISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'COL_PROFISSAO'
                Options.Editing = False
                Width = 165
              end
              object cxgrdCadastroDBTableView1COL_SALARIO_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'COL_SALARIO_VALOR'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 112
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdCadastroDBTableView1
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 40
    Top = 424
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 80
    Top = 424
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 112
    Top = 424
    PixelsPerInch = 96
  end
end
