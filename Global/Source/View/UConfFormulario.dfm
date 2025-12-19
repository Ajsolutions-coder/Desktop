object frmConfFormulario: TfrmConfFormulario
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Configura'#231#245'es - Formul'#225'rios do Sistema'
  ClientHeight = 466
  ClientWidth = 684
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 13
  object pnlTitulo: TPanel
    Left = 0
    Top = 0
    Width = 684
    Height = 41
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Caption = 'Formul'#225'rios do Sistema'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 680
    DesignSize = (
      684
      41)
    object btnDesmarcar: TBitBtn
      Left = 648
      Top = 9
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
      TabOrder = 1
      OnClick = btnDesmarcarClick
      ExplicitLeft = 644
    end
    object btnMarcar: TBitBtn
      Left = 617
      Top = 9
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
      TabOrder = 0
      OnClick = btnMarcarClick
      ExplicitLeft = 613
    end
  end
  object pnlControles: TPanel
    Left = 0
    Top = 400
    Width = 684
    Height = 66
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    ShowCaption = False
    TabOrder = 2
    ExplicitTop = 399
    ExplicitWidth = 680
    object btnCancelar: TcxButton
      Left = 480
      Top = 2
      Width = 101
      Height = 62
      Align = alRight
      Caption = 'Cancelar [ESC]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 58
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnCancelarClick
      ExplicitLeft = 540
      ExplicitHeight = 56
    end
    object btnGravar: TcxButton
      Left = 581
      Top = 2
      Width = 101
      Height = 62
      Align = alRight
      Caption = 'Confirmar [F12]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 63
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnGravarClick
      ExplicitLeft = 641
      ExplicitHeight = 56
    end
    object btnAtualizar: TcxButton
      Left = 379
      Top = 2
      Width = 101
      Height = 62
      Align = alRight
      Caption = 'Atualizar [F3]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 9
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAtualizarClick
      ExplicitLeft = 540
      ExplicitHeight = 56
    end
  end
  object cxgrdFormulario: TcxGrid
    Left = 0
    Top = 41
    Width = 684
    Height = 359
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 680
    ExplicitHeight = 358
    object cxgrdFormularioDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = DMFormulario.dsTB_FORMULARIO
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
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
      object cxgrdFormularioDBTableView1FORM_ID: TcxGridDBColumn
        DataBinding.FieldName = 'FORM_ID'
        Options.Editing = False
        Width = 68
      end
      object cxgrdFormularioDBTableView1FORM_DESCRICAO: TcxGridDBColumn
        DataBinding.FieldName = 'FORM_DESCRICAO'
        Options.Editing = False
        Width = 301
      end
      object cxgrdFormularioDBTableView1FORM_ACAO: TcxGridDBColumn
        DataBinding.FieldName = 'FORM_ACAO'
        Options.Editing = False
        Width = 216
      end
      object cxgrdFormularioDBTableView1FORM_HABILITAR: TcxGridDBColumn
        DataBinding.FieldName = 'FORM_HABILITAR'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.ImmediatePost = True
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'S'
        Properties.ValueUnchecked = 'N'
        Width = 59
      end
    end
    object cxgrdFormularioLevel1: TcxGridLevel
      GridView = cxgrdFormularioDBTableView1
    end
  end
  object ACBrEnterTab: TACBrEnterTab
    EnterAsTab = True
    Left = 136
    Top = 314
  end
  object cxstylrpstryCores: TcxStyleRepository
    Left = 48
    Top = 314
    PixelsPerInch = 96
    object cxstylCor1: TcxStyle
      AssignedValues = [svColor]
      Color = clWindow
    end
    object cxstylCor2: TcxStyle
      AssignedValues = [svColor]
      Color = clGradientInactiveCaption
    end
    object cxstylCor3: TcxStyle
    end
  end
  object ApplicationEvents: TApplicationEvents
    Left = 232
    Top = 314
  end
end
