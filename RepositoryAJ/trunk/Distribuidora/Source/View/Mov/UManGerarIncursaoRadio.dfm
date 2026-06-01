inherited frmManGerarIncursaoRadio: TfrmManGerarIncursaoRadio
  BorderIcons = [biMaximize]
  Caption = 'Montagem de Incurs'#227'o'
  ClientHeight = 629
  ClientWidth = 983
  OnClose = FormClose
  OnResize = FormResize
  ExplicitWidth = 999
  ExplicitHeight = 668
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 569
    Width = 983
    ExplicitTop = 569
    ExplicitWidth = 983
    inherited btnCancelar: TcxButton
      Left = 779
      LookAndFeel.SkinName = ''
      ExplicitLeft = 779
    end
    inherited btnConfirmar: TcxButton
      Left = 678
      LookAndFeel.SkinName = ''
      ExplicitLeft = 678
    end
    inherited btnFechar: TcxButton
      Left = 880
      LookAndFeel.SkinName = ''
      ExplicitLeft = 880
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
    object btnGerarGrade: TcxButton
      Left = 577
      Top = 2
      Width = 101
      Height = 56
      Align = alRight
      Caption = 'Gerar Grades'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 56
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnGerarGradeClick
    end
  end
  inherited pnlDados: TPanel
    Width = 983
    Height = 569
    ExplicitWidth = 983
    ExplicitHeight = 569
    inherited pgcManutencao: TcxPageControl
      Width = 979
      Height = 565
      OnChange = pgcManutencaoChange
      ExplicitWidth = 979
      ExplicitHeight = 565
      ClientRectBottom = 565
      ClientRectRight = 979
      inherited tsDadosPrincipais: TcxTabSheet
        ExplicitWidth = 971
        ExplicitHeight = 537
        inherited pnlDadosPrincipais: TPanel
          Width = 979
          Height = 541
          ExplicitWidth = 971
          ExplicitHeight = 537
          object pnlCliente: TPanel
            Left = 2
            Top = 2
            Width = 975
            Height = 68
            Align = alTop
            TabOrder = 0
            ExplicitWidth = 967
            object grpCliente: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 649
              Height = 60
              Align = alLeft
              Caption = '| Escolha o Cliente |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                649
                60)
              object btnIncluirCliente: TSpeedButton
                Left = 95
                Top = 29
                Width = 25
                Height = 21
                Hint = 'Incluir Cliente'
                ImageIndex = 42
                Images = DMBase.ilOpcoes
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                NumGlyphs = 2
                ParentFont = False
                OnClick = btnIncluirClienteClick
              end
              object btnEditarCliente: TSpeedButton
                Left = 121
                Top = 29
                Width = 25
                Height = 21
                Hint = 'Editar Cliente'
                ImageIndex = 30
                Images = DMBase.ilOpcoes
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                NumGlyphs = 2
                ParentFont = False
                OnClick = btnEditarClienteClick
              end
              object edtNomeCliente: TcxTextEdit
                Left = 152
                Top = 29
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 0
                Width = 487
              end
              object edtCodigoCliente: TJvComboEdit
                Left = 10
                Top = 29
                Width = 84
                Height = 21
                Glyph.Data = {
                  36080000424D3608000000000000360000002800000020000000100000000100
                  200000000000000800000000000000000000000000000000000000000000314B
                  62FFAC7D7EFF0000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000007777
                  77FFBDBDBDFF0000000000000000000000000000000000000000000000000000
                  00000000000000000000000000000000000000000000000000005084B2FF0F6F
                  E1FF325F8CFFB87E7AFF00000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000ABABABFF9797
                  97FF8B8B8BFFC1C1C1FF00000000000000000000000000000000000000000000
                  000000000000000000000000000000000000000000000000000032A0FEFF37A1
                  FFFF106FE2FF325F8BFFB67D79FF000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000B8B8B8FFBCBC
                  BCFF989898FF8A8A8AFFC0C0C0FF000000000000000000000000000000000000
                  00000000000000000000000000000000000000000000000000000000000037A4
                  FEFF379FFFFF0E6DDEFF355F89FFBB7F79FF0000000000000000000000000000
                  000000000000000000000000000000000000000000000000000000000000BBBB
                  BBFFBCBCBCFF959595FF8B8B8BFFC2C2C2FF0000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  000037A4FEFF359EFFFF0F6FDEFF35608BFFA67B7FFF00000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000BBBBBBFFBABABAFF969696FF8C8C8CFFBABABAFF00000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  00000000000038A5FEFF329DFFFF156DCEFF444F5BFF000000009C6B65FFAF88
                  7BFFAF887EFFAA8075FF00000000000000000000000000000000000000000000
                  000000000000BCBCBCFFB9B9B9FF949494FF7E7E7EFF00000000979797FFAAAA
                  AAFFABABABFFA5A5A5FF00000000000000000000000000000000000000000000
                  000000000000000000003BABFFFFA1CAE7FFAD8679FFA98373FFE0CFB1FFFFFF
                  DAFFFFFFDDFFFCF8CFFFCCB29FFFA1746BFF0000000000000000000000000000
                  00000000000000000000BEBEBEFFD1D1D1FFA8A8A8FFA3A3A3FFD4D4D4FFF1F1
                  F1FFF2F2F2FFEBEBEBFFC5C5C5FF9D9D9DFF0000000000000000000000000000
                  000000000000000000000000000000000000C0917DFFFCE9ACFFFFFFCCFFFFFF
                  CFFFFFFFD0FFFFFFDEFFFFFFFAFFE3D3D1FF996965FF00000000000000000000
                  000000000000000000000000000000000000B1B1B1FFDDDDDDFFEBEBEBFFECEC
                  ECFFEDEDEDFFF2F2F2FFFDFDFDFFE3E3E3FF969696FF00000000000000000000
                  000000000000000000000000000000000000B08978FFFAD192FFFEF4C2FFFFFF
                  D0FFFFFFDAFFFFFFF6FFFFFFFCFFFFFFFCFFB69384FF00000000000000000000
                  000000000000000000000000000000000000A9A9A9FFD1D1D1FFE7E7E7FFEDED
                  EDFFF1F1F1FFFBFBFBFFFEFEFEFFFEFEFEFFB1B1B1FF00000000000000000000
                  0000000000000000000000000000B08978FFFEDA97FFEDB478FFFBEEBBFFFFFF
                  D3FFFFFFDCFFFFFFF4FFFFFFF4FFFFFFE2FFE9DDBCFFA67B73FF000000000000
                  0000000000000000000000000000A9A9A9FFD5D5D5FFC1C1C1FFE3E3E3FFEEEE
                  EEFFF1F1F1FFFBFBFBFFFBFBFBFFF4F4F4FFDCDCDCFFA2A2A2FF000000000000
                  0000000000000000000000000000B18A78FFFFDE99FFE9A167FFF4D199FFFEFC
                  CCFFFFFFD5FFFFFFDAFFFFFFDCFFFFFFD7FFEFE6C5FFA97E75FF000000000000
                  0000000000000000000000000000A9A9A9FFD6D6D6FFB7B7B7FFD2D2D2FFEBEB
                  EBFFEFEFEFFFF1F1F1FFF1F1F1FFEFEFEFFFE2E2E2FFA4A4A4FF000000000000
                  0000000000000000000000000000AA7F73FFFAE0A4FFF0B778FFEEBA7BFFF6DD
                  A6FFFEFBCCFFFFFFD3FFFFFFD1FFFFFFD7FFD9C5A7FFA3756CFF000000000000
                  0000000000000000000000000000A4A4A4FFD9D9D9FFC2C2C2FFC3C3C3FFD8D8
                  D8FFEBEBEBFFEEEEEEFFEDEDEDFFEFEFEFFFCECECEFF9E9E9EFF000000000000
                  000000000000000000000000000000000000CEB293FFFFFEDDFFF4D1A5FFEEBA
                  7BFFF2C78FFFF8E1ABFFFCF0BAFFFCFACAFFA3776FFF00000000000000000000
                  000000000000000000000000000000000000C1C1C1FFF2F2F2FFD7D7D7FFC3C3
                  C3FFCDCDCDFFDBDBDBFFE3E3E3FFE9E9E9FF9F9F9FFF00000000000000000000
                  000000000000000000000000000000000000A1746BFFE1D4D3FFFFFEEEFFF7CC
                  8CFFF0B473FFF7C788FFFCE3A5FFC2A088FFA5776CFF00000000000000000000
                  0000000000000000000000000000000000009D9D9DFFE2E2E2FFF8F8F8FFCECE
                  CEFFC0C0C0FFCCCCCCFFDADADAFFB7B7B7FF9F9F9FFF00000000000000000000
                  00000000000000000000000000000000000000000000986865FFBA9587FFEAD7
                  A4FFEAD59EFFE0C097FFA5776CFFA5776CFF0000000000000000000000000000
                  00000000000000000000000000000000000000000000969696FFB3B3B3FFD3D3
                  D3FFD0D0D0FFC9C9C9FF9F9F9FFF9F9F9FFF0000000000000000000000000000
                  000000000000000000000000000000000000000000000000000000000000A77E
                  70FFA98073FFA4786EFF00000000000000000000000000000000000000000000
                  000000000000000000000000000000000000000000000000000000000000A2A2
                  A2FFA3A3A3FF9F9F9FFF00000000000000000000000000000000}
                NumGlyphs = 2
                TabOrder = 1
                Text = ''
                OnButtonClick = edtCodigoClienteButtonClick
                OnExit = edtCodigoClienteExit
                OnKeyDown = edtCodigoClienteKeyDown
              end
            end
            object grpJingle: TGroupBox
              AlignWithMargins = True
              Left = 756
              Top = 4
              Width = 72
              Height = 60
              Align = alLeft
              Caption = '| Jingle |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object edtJingle: TJvCalcEdit
                Left = 10
                Top = 29
                Width = 52
                Height = 21
                ShowButton = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = False
              end
            end
            object grpTipo: TGroupBox
              AlignWithMargins = True
              Left = 659
              Top = 4
              Width = 91
              Height = 60
              Align = alLeft
              Caption = '| Tipo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cbbTipo: TJvComboBox
                Left = 10
                Top = 29
                Width = 71
                Height = 21
                TabOrder = 0
                Text = ''
                OnChange = cbbTipoChange
                Items.Strings = (
                  'JINGLE'
                  'LER')
              end
            end
            object grpInicio: TGroupBox
              AlignWithMargins = True
              Left = 834
              Top = 4
              Width = 137
              Height = 60
              Align = alClient
              Caption = '| Data Inicial |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              ExplicitWidth = 129
              DesignSize = (
                137
                60)
              object edtDataInicial: TJvDateEdit
                Left = 10
                Top = 29
                Width = 109
                Height = 21
                Anchors = [akLeft, akTop, akRight]
                ShowNullDate = False
                TabOrder = 0
              end
            end
          end
          object cxgrd: TcxGrid
            Left = 2
            Top = 138
            Width = 584
            Height = 401
            Align = alLeft
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -21
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitHeight = 397
            object cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = dsIncursao
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsView.GroupByBox = False
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              Styles.Selection = cxstylCorSel
              object cxgrdbclmnGrid1DBTableView1HORA_BASE: TcxGridDBColumn
                Caption = 'Horas'
                DataBinding.FieldName = 'HORA_BASE'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
              end
              object cxgrdbclmnGrid1DBTableView1H00_MARCADO: TcxGridDBColumn
                Caption = '00'
                DataBinding.FieldName = 'H00_MARCADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taCenter
                Properties.NullStyle = nssUnchecked
                HeaderAlignmentHorz = taCenter
              end
              object cxgrdbclmnGrid1DBTableView1H15_MARCADO: TcxGridDBColumn
                Caption = '15'
                DataBinding.FieldName = 'H15_MARCADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taCenter
                Properties.NullStyle = nssUnchecked
                HeaderAlignmentHorz = taCenter
              end
              object cxgrdbclmnGrid1DBTableView1H30_MARCADO: TcxGridDBColumn
                Caption = '30'
                DataBinding.FieldName = 'H30_MARCADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taCenter
                Properties.NullStyle = nssUnchecked
                HeaderAlignmentHorz = taCenter
              end
              object cxgrdbclmnGrid1DBTableView1H45_MARCADO: TcxGridDBColumn
                Caption = '45'
                DataBinding.FieldName = 'H45_MARCADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taCenter
                Properties.NullStyle = nssUnchecked
                HeaderAlignmentHorz = taCenter
              end
            end
            object cxgrdlvlGrid1Level1: TcxGridLevel
              GridView = cxgrdbtblvwGrid1DBTableView1
            end
          end
          object pnl1: TPanel
            Left = 2
            Top = 70
            Width = 975
            Height = 68
            Align = alTop
            TabOrder = 2
            ExplicitWidth = 967
            object chk1: TcxCheckGroup
              AlignWithMargins = True
              Left = 4
              Top = 4
              Align = alClient
              Caption = '| Informe o dia da semana |'
              ParentFont = False
              Properties.Columns = 5
              Properties.Items = <
                item
                  Caption = 'Domingo'
                end
                item
                  Caption = 'Segunda-Feira'
                end
                item
                  Caption = 'Ter'#231'a-Feira'
                end
                item
                  Caption = 'Quarta-Feira'
                end
                item
                  Caption = 'Quinta-Feira'
                end
                item
                  Caption = 'Sexta-Feira'
                end
                item
                  Caption = 'S'#225'bado'
                end>
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = True
              Style.IsFontAssigned = True
              TabOrder = 0
              ExplicitWidth = 648
              Height = 60
              Width = 656
            end
            object btnGerar: TcxButton
              AlignWithMargins = True
              Left = 870
              Top = 4
              Width = 101
              Height = 60
              Align = alRight
              Caption = 'Gerar'
              LookAndFeel.NativeStyle = True
              LookAndFeel.SkinName = ''
              OptionsImage.ImageIndex = 29
              OptionsImage.Images = DMBase.ilControles
              OptionsImage.Layout = blGlyphTop
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnGerarClick
              ExplicitLeft = 862
            end
            object grpHorario: TGroupBox
              AlignWithMargins = True
              Left = 666
              Top = 4
              Width = 120
              Height = 60
              Align = alRight
              Caption = '| Hor'#225'rio |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              TabStop = True
              ExplicitLeft = 658
              object lbl1: TLabel
                Left = 10
                Top = 17
                Width = 25
                Height = 13
                Caption = 'In'#237'cio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 63
                Top = 17
                Width = 16
                Height = 13
                Caption = 'Fim'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtInicio: TcxTimeEdit
                Left = 10
                Top = 33
                Properties.Alignment.Horz = taCenter
                Properties.SpinButtons.Visible = False
                Properties.TimeFormat = tfHourMin
                StyleDisabled.Color = clWhite
                StyleDisabled.TextColor = clBlack
                TabOrder = 0
                Width = 47
              end
              object edtFim: TcxTimeEdit
                Left = 63
                Top = 33
                Properties.Alignment.Horz = taCenter
                Properties.SpinButtons.Visible = False
                Properties.TimeFormat = tfHourMin
                StyleDisabled.Color = clWhite
                StyleDisabled.TextColor = clBlack
                TabOrder = 1
                Width = 47
              end
            end
            object grpDias: TGroupBox
              AlignWithMargins = True
              Left = 792
              Top = 4
              Width = 72
              Height = 60
              Align = alRight
              Caption = '| Dias |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              ExplicitLeft = 784
              object edtDias: TJvSpinEdit
                Left = 10
                Top = 29
                Width = 52
                Height = 21
                Decimal = 0
                TabOrder = 0
              end
            end
          end
          object cxGrid1: TcxGrid
            Left = 586
            Top = 138
            Width = 391
            Height = 401
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -21
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            ExplicitWidth = 383
            ExplicitHeight = 397
            object cxGridDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = dsIncursao1
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsView.GroupByBox = False
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              Styles.Selection = cxstylCorSel
              object cxGridDBColumn1: TcxGridDBColumn
                Caption = 'Horas'
                DataBinding.FieldName = 'HORA_BASE'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
              end
              object cxGridDBColumn2: TcxGridDBColumn
                Caption = '00'
                DataBinding.FieldName = 'H00_MARCADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taCenter
                Properties.NullStyle = nssUnchecked
                HeaderAlignmentHorz = taCenter
              end
              object cxGridDBColumn3: TcxGridDBColumn
                Caption = '15'
                DataBinding.FieldName = 'H15_MARCADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taCenter
                Properties.NullStyle = nssUnchecked
                HeaderAlignmentHorz = taCenter
              end
              object cxGridDBColumn4: TcxGridDBColumn
                Caption = '30'
                DataBinding.FieldName = 'H30_MARCADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taCenter
                Properties.NullStyle = nssUnchecked
                HeaderAlignmentHorz = taCenter
              end
              object cxGridDBColumn5: TcxGridDBColumn
                Caption = '45'
                DataBinding.FieldName = 'H45_MARCADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taCenter
                Properties.NullStyle = nssUnchecked
                HeaderAlignmentHorz = taCenter
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
        end
      end
    end
    object tsGerados: TTabSheet
      Caption = 'Gerados'
      ImageIndex = 1
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxgrdItens: TcxGrid
        Left = 0
        Top = 0
        Width = 971
        Height = 493
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = '3'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object cxgrdbtblvwItens: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = DMGerarIncursaoRadio.dsLISTA_INCURSAO_RADIO
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              FieldName = 'CARGI_SEQUENCIA'
            end
            item
              Format = ',0.00'
              Kind = skSum
              FieldName = 'PEV_VOLUME'
            end
            item
              Format = ',0.00'
              Kind = skSum
              FieldName = 'PEV_PESO_BRUTO'
            end
            item
              Format = ',0.00'
              Kind = skSum
              FieldName = 'PEV_PESO_LIQUIDO'
            end
            item
              Format = ',0.00'
              Kind = skSum
              FieldName = 'PEV_VALOR_TOTAL'
            end>
          DataController.Summary.SummaryGroups = <>
          FilterRow.InfoText = 'Clique aqui para definir filtro'
          FilterRow.Visible = True
          FilterRow.ApplyChanges = fracDelayed
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.DataRowSizing = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          Styles.Content = cxstylCor1
          Styles.ContentEven = cxstylCor2
          object cxgrdbclmnItensGRM_ID: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'GRM_ID'
          end
          object cxgrdbclmnItensGRM_DATA_EXEC: TcxGridDBColumn
            Caption = 'Data Inser'#231#227'o'
            DataBinding.FieldName = 'GRM_DATA_EXEC'
            Width = 81
          end
          object cxgrdbclmnItensGRM_HORA_EXEC: TcxGridDBColumn
            Caption = 'Hora Inser'#231#227'o'
            DataBinding.FieldName = 'GRM_HORA_EXEC'
            Width = 74
          end
          object cxgrdbclmnItensGRM_DIA_SEMANA: TcxGridDBColumn
            DataBinding.FieldName = 'GRM_DIA_SEMANA'
            Width = 113
          end
          object cxgrdbclmnItensGRM_CLIENTE: TcxGridDBColumn
            Caption = 'C'#243'd. Cliente'
            DataBinding.FieldName = 'GRM_CLIENTE'
            Width = 70
          end
          object cxgrdbclmnItensCLI_RSOCIAL_NOME: TcxGridDBColumn
            Caption = 'Raz'#227'o Social Cliente'
            DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
            Width = 264
          end
          object cxgrdbclmnItensGRM_TIPO: TcxGridDBColumn
            Caption = 'Tipo'
            DataBinding.FieldName = 'GRM_TIPO'
            Width = 48
          end
          object cxgrdbclmnItensGRM_JINGLE: TcxGridDBColumn
            Caption = 'Jingle'
            DataBinding.FieldName = 'GRM_JINGLE'
            Width = 33
          end
          object cxgrdbclmnItensGRM_INTERVALO: TcxGridDBColumn
            Caption = 'Intervalo'
            DataBinding.FieldName = 'GRM_INTERVALO'
          end
          object cxgrdbclmnItensGRM_DIAS: TcxGridDBColumn
            Caption = 'Dias'
            DataBinding.FieldName = 'GRM_DIAS'
          end
          object cxgrdbclmnItensGRM_DT_MONTAGEM: TcxGridDBColumn
            Caption = 'Data da Montagem'
            DataBinding.FieldName = 'GRM_DT_MONTAGEM'
          end
        end
        object cxgrdlvl1: TcxGridLevel
          GridView = cxgrdbtblvwItens
        end
      end
      object pnlControlesItens: TPanel
        Left = 0
        Top = 493
        Width = 971
        Height = 44
        Align = alBottom
        Caption = 'pnlControlesItens'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ShowCaption = False
        TabOrder = 1
        object btnAlterarItem: TcxButton
          AlignWithMargins = True
          Left = 4
          Top = 4
          Width = 149
          Height = 36
          Align = alLeft
          Caption = 'Excluir Todos [F3]'
          LookAndFeel.NativeStyle = True
          LookAndFeel.SkinName = ''
          OptionsImage.ImageIndex = 2
          OptionsImage.Images = DMBase.ilControles
          TabOrder = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          OnClick = btnAlterarItemClick
        end
        object btnExcluirItem: TcxButton
          AlignWithMargins = True
          Left = 159
          Top = 4
          Width = 149
          Height = 36
          Align = alLeft
          Caption = 'Excluir [F10]'
          LookAndFeel.NativeStyle = True
          LookAndFeel.SkinName = ''
          OptionsImage.ImageIndex = 7
          OptionsImage.Images = DMBase.ilControles
          TabOrder = 1
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 384
    Top = 448
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 312
    Top = 488
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 504
    Top = 472
    PixelsPerInch = 96
  end
  object fdmtbIncursao: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 576
    Top = 256
    object fdqryIncursaoHORA_BASE: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'HORA_BASE'
    end
    object fdqryIncursaoH00_HORA: TTimeField
      FieldKind = fkInternalCalc
      FieldName = 'H00_HORA'
    end
    object fdqryIncursaoH15_HORA: TTimeField
      FieldKind = fkInternalCalc
      FieldName = 'H15_HORA'
    end
    object fdqryIncursaoH30_HORA: TTimeField
      FieldKind = fkInternalCalc
      FieldName = 'H30_HORA'
    end
    object fdqryIncursaoH45_HORA: TTimeField
      FieldKind = fkInternalCalc
      FieldName = 'H45_HORA'
    end
    object fdqryIncursaoH00_MARCADO: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'H00_MARCADO'
    end
    object fdqryIncursaoH15_MARCADO: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'H15_MARCADO'
    end
    object fdqryIncursaoH30_MARCADO: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'H30_MARCADO'
    end
    object fdqryIncursaoH45_MARCADO: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'H45_MARCADO'
    end
  end
  object dsIncursao: TDataSource
    DataSet = fdmtbIncursao
    Left = 576
    Top = 320
  end
  object fdmtbIncursao1: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 768
    Top = 256
    object IntegerField1: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'HORA_BASE'
    end
    object TimeField1: TTimeField
      FieldKind = fkInternalCalc
      FieldName = 'H00_HORA'
    end
    object TimeField2: TTimeField
      FieldKind = fkInternalCalc
      FieldName = 'H15_HORA'
    end
    object TimeField3: TTimeField
      FieldKind = fkInternalCalc
      FieldName = 'H30_HORA'
    end
    object TimeField4: TTimeField
      FieldKind = fkInternalCalc
      FieldName = 'H45_HORA'
    end
    object BooleanField1: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'H00_MARCADO'
    end
    object BooleanField2: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'H15_MARCADO'
    end
    object BooleanField3: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'H30_MARCADO'
    end
    object BooleanField4: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'H45_MARCADO'
    end
  end
  object dsIncursao1: TDataSource
    DataSet = fdmtbIncursao1
    Left = 760
    Top = 312
  end
end
