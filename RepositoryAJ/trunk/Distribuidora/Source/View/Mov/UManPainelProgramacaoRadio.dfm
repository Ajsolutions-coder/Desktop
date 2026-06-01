inherited FrmManPainelProgramacaoRadio: TFrmManPainelProgramacaoRadio
  BorderIcons = [biMaximize]
  Caption = 'Painel de Programa'#231#227'o'
  ClientHeight = 806
  ClientWidth = 1514
  OnResize = FormResize
  ExplicitWidth = 1530
  ExplicitHeight = 845
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 746
    Width = 1514
    ExplicitTop = 746
    ExplicitWidth = 1514
    inherited btnCancelar: TcxButton
      Left = 1310
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1310
    end
    inherited btnConfirmar: TcxButton
      Left = 1209
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1209
    end
    inherited btnFechar: TcxButton
      Left = 1411
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1411
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 1514
    Height = 746
    ExplicitWidth = 1514
    ExplicitHeight = 746
    inherited pgcManutencao: TPageControl
      Width = 1510
      Height = 742
      ExplicitWidth = 1510
      ExplicitHeight = 742
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1502
        ExplicitHeight = 714
        inherited pnlDadosPrincipais: TPanel
          Width = 1502
          Height = 714
          ExplicitWidth = 1502
          ExplicitHeight = 714
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 327
            Height = 710
            Align = alLeft
            TabOrder = 0
            object lblHorario: TLabel
              AlignWithMargins = True
              Left = 4
              Top = 673
              Width = 319
              Height = 33
              Align = alBottom
              Alignment = taCenter
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -27
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitWidth = 8
            end
            object grp11: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 319
              Height = 269
              Align = alTop
              Caption = '| Dados Programa'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object pnl1: TPanel
                Left = 2
                Top = 15
                Width = 315
                Height = 252
                Align = alClient
                BevelOuter = bvNone
                TabOrder = 0
                object pnlFotoPrograma: TPanel
                  AlignWithMargins = True
                  Left = 3
                  Top = 3
                  Width = 309
                  Height = 175
                  Align = alTop
                  BevelOuter = bvNone
                  Color = clWhite
                  ParentBackground = False
                  ShowCaption = False
                  TabOrder = 0
                  object imgGRR_LOGOMARCA: TcxDBImage
                    AlignWithMargins = True
                    Left = 3
                    Top = 3
                    Align = alClient
                    DataBinding.DataField = 'GRR_LOGOMARCA'
                    DataBinding.DataSource = DMProgramasRadio.dsTB_PROGRAMAS_GRADE
                    Properties.Caption = 'Logomarca do Programa'
                    Properties.CustomFilter = '*.*'
                    Properties.FitMode = ifmStretch
                    Properties.GraphicClassName = 'TdxPNGImage'
                    ShowHint = True
                    TabOrder = 0
                    Transparent = True
                    ZoomingOptions.ShowZoomTrackBar = True
                    Height = 169
                    Width = 303
                  end
                end
                object dblbl1: TcxDBLabel
                  AlignWithMargins = True
                  Left = 3
                  Top = 184
                  Align = alTop
                  ParentFont = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -16
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  TabOrder = 1
                  Height = 26
                  Width = 309
                end
                object dblbl2: TcxDBLabel
                  AlignWithMargins = True
                  Left = 3
                  Top = 216
                  Align = alTop
                  ParentFont = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -16
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  TabOrder = 2
                  Height = 26
                  Width = 309
                end
              end
            end
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 279
              Width = 319
              Height = 234
              Align = alTop
              Caption = '| Dados do Apresentador |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object pnlFotoApresentador: TPanel
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 309
                Height = 175
                Align = alTop
                BevelOuter = bvNone
                Color = clWhite
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object imgPRD_IMAGEM: TcxDBImage
                  AlignWithMargins = True
                  Left = 3
                  Top = 3
                  Align = alClient
                  DataBinding.DataField = 'GRR_LOGOMARCA'
                  DataBinding.DataSource = DMProgramasRadio.dsTB_PROGRAMAS_GRADE
                  Properties.Caption = 'Logomarca do Programa'
                  Properties.CustomFilter = '*.*'
                  Properties.FitMode = ifmStretch
                  Properties.GraphicClassName = 'TdxPNGImage'
                  ShowHint = True
                  TabOrder = 0
                  Transparent = True
                  ZoomingOptions.ShowZoomTrackBar = True
                  Height = 169
                  Width = 303
                end
              end
              object dblbl3: TcxDBLabel
                AlignWithMargins = True
                Left = 5
                Top = 199
                Align = alTop
                ParentFont = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 1
                Height = 26
                Width = 309
              end
            end
            object cxDBLabel1: TcxDBLabel
              AlignWithMargins = True
              Left = 4
              Top = 519
              Align = alTop
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 2
              Height = 26
              Width = 319
            end
            object cxDBLabel2: TcxDBLabel
              AlignWithMargins = True
              Left = 4
              Top = 551
              Align = alTop
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 3
              Height = 26
              Width = 319
            end
          end
          object pnlGrid: TPanel
            Left = 329
            Top = 2
            Width = 1171
            Height = 710
            Align = alClient
            TabOrder = 1
            object cxgrdHorario: TcxGrid
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 1163
              Height = 240
              Align = alTop
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwHorarioDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMAgencia.dsLISTA_AGENCIA
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'BCA_CODIGO_AGENCIA, BCA_CODIGO_BANCO'
                    Column = cxgrdbclmnCadastroDBTableView1BCA_CODIGO_AGENCIA
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Clique aqui para definir filtro'
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracImmediately
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.HideSelection = True
                OptionsView.CellAutoHeight = True
                OptionsView.Footer = True
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                Styles.Selection = cxstylCorSel
                object cxgrdbclmnCadastroDBTableView1BCA_CODIGO_AGENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'BCA_CODIGO_AGENCIA'
                end
                object cxgrdbclmnCadastroDBTableView1BCA_NOME_AGENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'BCA_NOME_AGENCIA'
                  Width = 302
                end
                object cxgrdbclmnCadastroDBTableView1BCA_CODIGO_BANCO: TcxGridDBColumn
                  DataBinding.FieldName = 'BCA_CODIGO_BANCO'
                  Width = 88
                end
                object cxgrdbclmnCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn
                  DataBinding.FieldName = 'BCO_NOME_BANCO'
                  Width = 270
                end
              end
              object cxgrdlvlHorarioLevel1: TcxGridLevel
                GridView = cxgrdbtblvwHorarioDBTableView1
              end
            end
            object cxgrdHorario1: TcxGrid
              AlignWithMargins = True
              Left = 4
              Top = 250
              Width = 1163
              Height = 240
              Align = alTop
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              object cxgrdbtblvwHorarioDBTableView11: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMAgencia.dsLISTA_AGENCIA
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'BCA_CODIGO_AGENCIA, BCA_CODIGO_BANCO'
                    Column = cxgrdbclmn
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Clique aqui para definir filtro'
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracImmediately
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.HideSelection = True
                OptionsView.CellAutoHeight = True
                OptionsView.Footer = True
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                Styles.Selection = cxstylCorSel
                object cxgrdbclmn: TcxGridDBColumn
                  DataBinding.FieldName = 'BCA_CODIGO_AGENCIA'
                end
                object cxgrdbclmn1: TcxGridDBColumn
                  DataBinding.FieldName = 'BCA_NOME_AGENCIA'
                  Width = 302
                end
                object cxgrdbclmn2: TcxGridDBColumn
                  DataBinding.FieldName = 'BCA_CODIGO_BANCO'
                  Width = 88
                end
                object cxgrdbclmn3: TcxGridDBColumn
                  DataBinding.FieldName = 'BCO_NOME_BANCO'
                  Width = 270
                end
              end
              object cxgrdlvlHorarioLevel11: TcxGridLevel
                GridView = cxgrdbtblvwHorarioDBTableView11
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 720
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 200
    Top = 696
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 136
    Top = 720
    PixelsPerInch = 96
  end
  object tmrHorario: TTimer
    Left = 1015
    Top = 620
  end
end
