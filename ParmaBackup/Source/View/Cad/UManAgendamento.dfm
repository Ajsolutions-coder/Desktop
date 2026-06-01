inherited frmManAgendamento: TfrmManAgendamento
  Caption = ''
  ClientHeight = 450
  ClientWidth = 384
  ExplicitWidth = 390
  ExplicitHeight = 479
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 404
    Width = 384
    ExplicitTop = 361
    ExplicitWidth = 374
    inherited btnFechar: TBitBtn
      Left = 108
      ExplicitLeft = 98
    end
    inherited btnCancelar: TBitBtn
      Left = -29
      ExplicitLeft = -39
    end
    inherited btnConfirmar: TBitBtn
      Left = 245
      ExplicitLeft = 235
    end
  end
  inherited pnlDados: TPanel
    Top = 48
    Width = 384
    Height = 356
    ExplicitTop = 48
    ExplicitWidth = 374
    ExplicitHeight = 313
    inherited pgcManutencao: TPageControl
      Width = 380
      Height = 352
      ExplicitWidth = 370
      ExplicitHeight = 309
      inherited tsDadosPrincipais: TTabSheet
        inherited pnlDadosPrincipais: TPanel
          Width = 372
          Height = 324
          ExplicitWidth = 362
          ExplicitHeight = 281
          object grp1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 73
            Width = 160
            Height = 242
            Caption = '| Dias do Backup |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object chckAGE_DOMINGO: TcxDBCheckBox
              Left = 10
              Top = 25
              AutoSize = False
              Caption = 'Domingo'
              DataBinding.DataField = 'AGE_DOMINGO'
              DataBinding.DataSource = DMBackup.dsTB_AGENDA_DIA
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 0
              Height = 27
              Width = 144
            end
            object chckAGE_SEGUNDA: TcxDBCheckBox
              Left = 10
              Top = 55
              AutoSize = False
              Caption = 'Segunda-Feira'
              DataBinding.DataField = 'AGE_SEGUNDA'
              DataBinding.DataSource = DMBackup.dsTB_AGENDA_DIA
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 1
              Height = 27
              Width = 144
            end
            object chckAGE_TERCA: TcxDBCheckBox
              Left = 10
              Top = 85
              AutoSize = False
              Caption = 'Ter'#231'a-Feira'
              DataBinding.DataField = 'AGE_TERCA'
              DataBinding.DataSource = DMBackup.dsTB_AGENDA_DIA
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 2
              Height = 27
              Width = 144
            end
            object chckAGE_QUARTA: TcxDBCheckBox
              Left = 10
              Top = 115
              AutoSize = False
              Caption = 'Quarta-Feira'
              DataBinding.DataField = 'AGE_QUARTA'
              DataBinding.DataSource = DMBackup.dsTB_AGENDA_DIA
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 3
              Height = 27
              Width = 144
            end
            object chckAGE_QUINTA: TcxDBCheckBox
              Left = 10
              Top = 145
              AutoSize = False
              Caption = 'Quinta-Feira'
              DataBinding.DataField = 'AGE_QUINTA'
              DataBinding.DataSource = DMBackup.dsTB_AGENDA_DIA
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 4
              Height = 27
              Width = 144
            end
            object chckAGE_SEXTA: TcxDBCheckBox
              Left = 10
              Top = 175
              AutoSize = False
              Caption = 'Sexta-Feira'
              DataBinding.DataField = 'AGE_SEXTA'
              DataBinding.DataSource = DMBackup.dsTB_AGENDA_DIA
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 5
              Height = 27
              Width = 144
            end
            object chckAGE_SABADO: TcxDBCheckBox
              Left = 10
              Top = 205
              AutoSize = False
              Caption = 'S'#225'bado'
              DataBinding.DataField = 'AGE_SABADO'
              DataBinding.DataSource = DMBackup.dsTB_AGENDA_DIA
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 6
              Height = 27
              Width = 144
            end
          end
          object cxgrdCadastro: TcxGrid
            AlignWithMargins = True
            Left = 171
            Top = 11
            Width = 190
            Height = 303
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdbtblvwView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataSource = DMBackup.dsLISTA_AGENDA_HORA
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'CLI_STATUS'
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.HideSelection = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              Styles.Selection = cxstylCorSel
              object cxgrdbclmnCadastroDBTableView1HOR_HORA: TcxGridDBColumn
                DataBinding.FieldName = 'HOR_HORA'
                Width = 149
              end
            end
            object cxgrdlvlLevel1: TcxGridLevel
              GridView = cxgrdbtblvwView1
            end
          end
          object grp2: TGroupBox
            Left = 5
            Top = 5
            Width = 160
            Height = 62
            Caption = '| Hor'#225'rio Backup |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object btnIncluirRegistro: TBitBtn
              Left = 99
              Top = 31
              Width = 25
              Height = 21
              Hint = 'Incluir registro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              OnClick = btnIncluirRegistroClick
            end
            object btnExcluirRegistro: TBitBtn
              Left = 125
              Top = 31
              Width = 25
              Height = 21
              Hint = 'Deletar registro selecionado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000C40E0000C40E00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF00009A00009AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00009A0000
                9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                00009A174AFD103BF400009AFF00FFFF00FFFF00FFFF00FF00009A002CF80031
                FE00009AFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A2A2A26B6B6BFF00FFFF
                00FFFF00FFFF00FF6B6B6B9999999999996B6B6BFF00FFFF00FFFF00FFFF00FF
                00009A1A47F81A4CFF103BF400009AFF00FFFF00FF00009A002CF60031FE002C
                F600009AFF00FFFF00FFFF00FFFF00FF6B6B6BA2A2A2A9A9A9A2A2A26B6B6BFF
                00FFFF00FF6B6B6B9999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FF
                FF00FF00009A1C47F61A4CFF103BF400009A00009A002CF80031FE002CF60000
                9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9A9A9A2A2A26B
                6B6B6B6B6B9999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF00009A1D48F61D50FF103DFB0031FE0031FE002CF600009AFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA2A2A2A9A9A9A2
                A2A2A2A2A29999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF00009A1A4CFF1342FF103DFB0733F600009AFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9
                A9A9A2A2A29999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF00009A214CF81A4CFF1A47F81342FF00009AFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9
                A9A9A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF00009A2E5BF92E5BF9214CF8214CF81D50FF1D48F600009AFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1
                B1B1A9A9A9B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF00009A3664FA386BFF2E5BF900009A00009A2550F41D50FF2550F40000
                9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1BEBEBEA9A9A96B
                6B6B6B6B6BA9A9A9B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                00009A4071FA4071FA325DF100009AFF00FFFF00FF00009A2550F42659FF214C
                F800009AFF00FFFF00FFFF00FFFF00FF6B6B6BBEBEBEBEBEBEA9A9A96B6B6BFF
                00FFFF00FF6B6B6BA2A2A2B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FF
                00009A497AFC3B66F300009AFF00FFFF00FFFF00FFFF00FF00009A2550F41D50
                FF00009AFF00FFFF00FFFF00FFFF00FF6B6B6BBEBEBEB1B1B16B6B6BFF00FFFF
                00FFFF00FFFF00FF6B6B6BA9A9A9B1B1B16B6B6BFF00FFFF00FFFF00FFFF00FF
                FF00FF00009A00009AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00009A0000
                9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 2
              OnClick = btnExcluirRegistroClick
            end
            object edtHora: TcxTimeEdit
              Left = 10
              Top = 28
              EditValue = 0
              ParentFont = False
              Properties.TimeFormat = tfHourMin
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 88
            end
          end
        end
      end
    end
  end
  object pnlTopo: TPanel [2]
    Left = 0
    Top = 0
    Width = 384
    Height = 48
    Align = alTop
    Caption = 'Agendamento'
    Color = clCream
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -24
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 2
    ExplicitWidth = 374
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 309
    Top = 343
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 193
    Top = 326
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 559
    Top = 343
    PixelsPerInch = 96
  end
end
