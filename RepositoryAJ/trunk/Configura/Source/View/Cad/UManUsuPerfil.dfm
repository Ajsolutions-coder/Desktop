inherited frmManUsuPerfil: TfrmManUsuPerfil
  Caption = 'Manuten'#231#227'o de Perfil de Usu'#225'rios'
  ClientHeight = 448
  ClientWidth = 655
  ExplicitWidth = 661
  ExplicitHeight = 477
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 402
    Width = 655
    ExplicitTop = 402
    ExplicitWidth = 655
    inherited btnFechar: TBitBtn
      Left = 523
      ExplicitLeft = 523
    end
    inherited btnCancelar: TBitBtn
      Left = 399
      ExplicitLeft = 399
    end
    inherited btnConfirmar: TBitBtn
      Left = 522
      ExplicitLeft = 522
    end
  end
  inherited pnlDados: TPanel
    Width = 655
    Height = 402
    ExplicitWidth = 655
    ExplicitHeight = 402
    inherited pgcManutencao: TPageControl
      Width = 651
      Height = 398
      ExplicitWidth = 651
      ExplicitHeight = 398
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Perfil Usu'#225'rio'
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 643
        ExplicitHeight = 370
        inherited pnlDadosPrincipais: TPanel
          Width = 643
          Height = 370
          ExplicitWidth = 643
          ExplicitHeight = 370
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 639
            Height = 62
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 0
            object Label1: TLabel
              Left = 14
              Top = 7
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
            end
            object Label2: TLabel
              Left = 146
              Top = 8
              Width = 88
              Height = 13
              Caption = 'Descri'#231#227'o do Perfil'
              FocusControl = dbedtUPL_DESCRICAO
            end
            object dbedtUPL_DESCRICAO: TcxDBTextEdit
              Left = 146
              Top = 24
              DataBinding.DataField = 'UPL_DESCRICAO'
              DataBinding.DataSource = DMUsuarioPerfil.dsTB_USU_PERFIL
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 1
              Width = 472
            end
            object dbedtUPL_ID: TcxDBTextEdit
              Left = 14
              Top = 24
              DataBinding.DataField = 'UPL_ID'
              DataBinding.DataSource = DMUsuarioPerfil.dsTB_USU_PERFIL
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
              Width = 121
            end
          end
          object pnlControlePermissoes: TPanel
            Left = 2
            Top = 64
            Width = 639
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
              639
              37)
            object btnIncluir: TBitBtn
              Left = 18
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
              Left = 600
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
              TabOrder = 2
              OnClick = btnDesmarcarClick
            end
            object btnMarcar: TBitBtn
              Left = 569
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
          end
          object cxgrdPermissoes: TcxGrid
            Left = 2
            Top = 101
            Width = 639
            Height = 267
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
              DataController.DataSource = DMUsuarioPerfil.dsTB_USU_PERFIL_FORM
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'UPER_FORMULARIO'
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
              object cxgrdPermissoesDBTableView1UPLF_FORMULARIO: TcxGridDBColumn
                DataBinding.FieldName = 'UPLF_FORMULARIO'
                Options.Editing = False
                Width = 84
              end
              object cxgrdPermissoesDBTableView1FORM_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'FORM_DESCRICAO'
                Options.Editing = False
                Width = 308
              end
              object cxgrdPermissoesDBTableView1UPLF_INCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'UPLF_INCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 53
              end
              object cxgrdPermissoesDBTableView1UPLF_EXCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'UPLF_EXCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 50
              end
              object cxgrdPermissoesDBTableView1UPLF_ALTERAR: TcxGridDBColumn
                DataBinding.FieldName = 'UPLF_ALTERAR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 54
              end
              object cxgrdPermissoesDBTableView1UPLF_CANCELAR: TcxGridDBColumn
                DataBinding.FieldName = 'UPLF_CANCELAR'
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
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
