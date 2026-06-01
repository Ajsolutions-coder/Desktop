inherited FrmManUsuPermissoes: TFrmManUsuPermissoes
  Caption = 'Manuten'#231#227'o de Permiss'#245'es do Usu'#225'rio'
  ClientHeight = 465
  ClientWidth = 676
  ExplicitWidth = 682
  ExplicitHeight = 494
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 419
    Width = 676
    ExplicitTop = 419
    ExplicitWidth = 676
    inherited btnFechar: TBitBtn
      Left = 544
      ExplicitLeft = 544
    end
    inherited btnCancelar: TBitBtn
      Left = 420
      ExplicitLeft = 420
    end
    inherited btnConfirmar: TBitBtn
      Left = 543
      ExplicitLeft = 543
    end
  end
  inherited pnlDados: TPanel
    Width = 676
    Height = 419
    ExplicitWidth = 676
    ExplicitHeight = 419
    inherited pgcManutencao: TPageControl
      Width = 672
      Height = 415
      ExplicitWidth = 672
      ExplicitHeight = 415
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Permiss'#245'es do usu'#225'rio'
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 664
        ExplicitHeight = 387
        inherited pnlDadosPrincipais: TPanel
          Width = 664
          Height = 387
          ExplicitWidth = 664
          ExplicitHeight = 387
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 660
            Height = 96
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            object Label1: TLabel
              Left = 15
              Top = 6
              Width = 72
              Height = 13
              Caption = 'C'#243'digo Usu'#225'rio'
            end
            object Label2: TLabel
              Left = 15
              Top = 48
              Width = 41
              Height = 13
              Caption = 'Empresa'
            end
            object lbNomeUsuario: TLabel
              Left = 140
              Top = 22
              Width = 501
              Height = 21
              AutoSize = False
              Color = clWhite
              ParentColor = False
              Transparent = False
              Layout = tlCenter
            end
            object dbedtUPER_USUARIO: TcxDBTextEdit
              Left = 15
              Top = 22
              DataBinding.DataField = 'UPER_USUARIO'
              DataBinding.DataSource = DMUsuario.dsTB_USU_PERMISSOES
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 114
            end
            object dbcbbUPER_EMPRESA: TcxDBLookupComboBox
              Left = 15
              Top = 64
              DataBinding.DataField = 'UPER_EMPRESA'
              DataBinding.DataSource = DMUsuario.dsTB_USU_PERMISSOES
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'EMP_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'EMP_FANTASIA'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMEmpresa.dsLISTA_EMPRESA
              TabOrder = 1
              Width = 626
            end
          end
          object pnlControlePermissoes: TPanel
            Left = 2
            Top = 98
            Width = 660
            Height = 37
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Formul'#225'rios'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentBackground = False
            ParentFont = False
            TabOrder = 1
            DesignSize = (
              660
              37)
            object btnIncluir: TBitBtn
              Left = 15
              Top = 6
              Width = 75
              Height = 25
              Caption = 'Incluir [F2]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              OnClick = btnIncluirClick
            end
            object btnExcluir: TBitBtn
              Left = 99
              Top = 6
              Width = 75
              Height = 25
              Caption = 'Excluir [F10]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              OnClick = btnExcluirClick
            end
            object btnDesmarcar: TBitBtn
              Left = 616
              Top = 6
              Width = 25
              Height = 25
              Hint = 'Desmarcar Todos'
              Anchors = [akTop, akRight]
              Cancel = True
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
              TabOrder = 4
              OnClick = btnDesmarcarClick
            end
            object btnMarcar: TBitBtn
              Left = 585
              Top = 6
              Width = 25
              Height = 25
              Hint = 'Marcar Todos'
              Anchors = [akTop, akRight]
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
              TabOrder = 3
              OnClick = btnMarcarClick
            end
            object btnImportarPerfil: TBitBtn
              Left = 427
              Top = 6
              Width = 152
              Height = 25
              Caption = 'Importar do Perfil [F9]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              OnClick = btnImportarPerfilClick
            end
          end
          object cxgrdPermissoes: TcxGrid
            Left = 2
            Top = 135
            Width = 660
            Height = 250
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            object cxgrdPermissoesDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMUsuario.dsTB_USU_PERMISSOES
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'UPER_FORMULARIO'
                  Column = cxgrdPermissoesDBTableView1UPER_FORMULARIO
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdPermissoesDBTableView1UPER_FORMULARIO: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_FORMULARIO'
                Options.Editing = False
                Width = 81
              end
              object cxgrdPermissoesDBTableView1FORM_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'FORM_DESCRICAO'
                Options.Editing = False
                Width = 362
              end
              object cxgrdPermissoesDBTableView1UPER_INCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_INCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 42
              end
              object cxgrdPermissoesDBTableView1UPER_ALTERAR: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_ALTERAR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 42
              end
              object cxgrdPermissoesDBTableView1UPER_EXCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_EXCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 43
              end
              object cxgrdPermissoesDBTableView1UPER_CANCELAR: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_CANCELAR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 50
              end
            end
            object cxgrdPermissoesLevel1: TcxGridLevel
              GridView = cxgrdPermissoesDBTableView1
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 568
    Top = 0
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 488
    Top = 0
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 408
    Top = 0
    PixelsPerInch = 96
  end
end
