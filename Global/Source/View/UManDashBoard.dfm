inherited FrmManDashboard: TFrmManDashboard
  Caption = 'Manuten'#231#227'o Dashboard'
  ClientHeight = 226
  ClientWidth = 334
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 350
  ExplicitHeight = 265
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 334
    Height = 226
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 334
    ExplicitHeight = 226
    inherited pgcManutencao: TPageControl
      Width = 330
      Height = 186
      ExplicitWidth = 330
      ExplicitHeight = 186
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 322
        ExplicitHeight = 157
        inherited pnlDadosPrincipais: TPanel
          Width = 322
          Height = 157
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 322
          ExplicitHeight = 157
          object dxLayoutControl1: TdxLayoutControl
            Left = 2
            Top = 2
            Width = 318
            Height = 153
            Align = alClient
            TabOrder = 0
            LayoutLookAndFeel = dxLayoutCxLookAndFeel1
            RedrawOnResize = False
            OptionsItem.AllowFloatingGroups = True
            OptionsItem.FocusControlOnItemCaptionClick = True
            OptionsItem.ShowLockedGroupChildren = False
            OptionsItem.ShowQuickCustomizationToolbar = False
            OptionsItem.SizableHorz = True
            OptionsItem.SizableVert = True
            object dbcbbDSH_TIPO_FILTRO_REC: TJvDBComboBox
              Left = 102
              Top = 10
              Width = 110
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'DSH_TIPO_FILTRO_REC'
              DataSource = DMDashBoard.dsTB_DASH_BOARD
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'DIAS'
                'MESES')
              ParentFont = False
              TabOrder = 0
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'D'
                'M')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbchkDSH_PADRAO: TcxDBCheckBox
              Left = 10
              Top = 95
              AutoSize = False
              Caption = 'Dashboard Padr'#227'o'
              DataBinding.DataField = 'DSH_PADRAO'
              DataBinding.DataSource = DMDashBoard.dsTB_DASH_BOARD
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.HotTrack = False
              Style.TextColor = clDefault
              Style.TextStyle = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 6
              OnExit = dbchkDSH_PADRAOExit
              Height = 22
              Width = 298
            end
            object DSH_VALOR_FILTRO_RECDSH_VALOR_FILTRO_REC: TcxDBCalcEdit
              Left = 218
              Top = 10
              AutoSize = False
              DataBinding.DataField = 'DSH_VALOR_FILTRO_REC'
              DataBinding.DataSource = DMDashBoard.dsTB_DASH_BOARD
              Properties.ButtonGlyph.SourceDPI = 96
              Properties.ButtonGlyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000001974455874536F6674776172650041646F626520496D616765526561
                647971C9653C0000001F744558745469746C650043616C63756C6174696F6E3B
                43616C63756C6174696F6E733BF443BC3C000001FE49444154785E9592CF6B13
                5110C7BF9B6C543C08E2C183D7A48A170F8AE0A569AAA7C67AF32F10515210A1
                08ED59C49FA752D083770F828762C14BDA18F1EA4D68936AD3BA5643526DD676
                DB8664C637B3FBB2293988C3BE7DEFB3F366E63BC33A2F5F7F2A2592C92CFED3
                BADD4EF9E6F5F397DD7ADDCF4E17B26030D418B1290E1A11E3FECCC23080842B
                C0CC785CAE87011C47D240B80326C6C4C5E312A31F5CD9E5585D6FE1D2991338
                9C7270249594BB885E7A396877B1BFDFC5C7CF0DB0494064134419BC8D2D548E
                1D02096BD0807E55E479BEFA285640DAFFABC2B9B01EDB38213B993EBE722A4A
                4EEA7089C26A73C50AAC5D1B3D8DB985E51E5FCD0DA13E3FD9E393F967205270
                120CD21E7FFC6C61DC046E985658A47EDFC2782E836FDE6F2DBE59ABE06C7A17
                CDD52530707088B27C3FC0D31725C0F29F004F9EBF074533DAF177F0EECD52E8
                EC9F01111900266FD97F8975DDBB1DB123C4B830558C7CCA7AB20A14DF2EC633
                C88F0C61BED4CF99033C369206132B248859616DFD17F2A6E7D5B54D006CF6A6
                B998C1D75A53ABADD41A18CBA651FDD290C2FD33606DC1DF0EF06876D10AD419
                3C9C2D1A94CBC0766B170F6684211CB7200A644D1572B1C3F0F4C428180E4233
                7C47187014D92A60B7BABC52BE71D71BD68FEAB64E076CCFF2F47291748E4E3B
                F800A023114701A46C72DDFF6D0CA00D60EF2F70DB422AC97AB57F0000000049
                454E44AE426082}
              Style.HotTrack = False
              TabOrder = 1
              Height = 22
              Width = 90
            end
            object DSH_VALOR_FILTRO_RECDSH_VALOR_FILTRO_FAT: TcxDBCalcEdit
              Left = 218
              Top = 67
              AutoSize = False
              DataBinding.DataField = 'DSH_VALOR_FILTRO_FAT'
              DataBinding.DataSource = DMDashBoard.dsTB_DASH_BOARD
              Properties.ButtonGlyph.SourceDPI = 96
              Properties.ButtonGlyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000001974455874536F6674776172650041646F626520496D616765526561
                647971C9653C0000001F744558745469746C650043616C63756C6174696F6E3B
                43616C63756C6174696F6E733BF443BC3C000001FE49444154785E9592CF6B13
                5110C7BF9B6C543C08E2C183D7A48A170F8AE0A569AAA7C67AF32F10515210A1
                08ED59C49FA752D083770F828762C14BDA18F1EA4D68936AD3BA5643526DD676
                DB8664C637B3FBB2293988C3BE7DEFB3F366E63BC33A2F5F7F2A2592C92CFED3
                BADD4EF9E6F5F397DD7ADDCF4E17B26030D418B1290E1A11E3FECCC23080842B
                C0CC785CAE87011C47D240B80326C6C4C5E312A31F5CD9E5585D6FE1D2991338
                9C7270249594BB885E7A396877B1BFDFC5C7CF0DB0494064134419BC8D2D548E
                1D02096BD0807E55E479BEFA285640DAFFABC2B9B01EDB38213B993EBE722A4A
                4EEA7089C26A73C50AAC5D1B3D8DB985E51E5FCD0DA13E3FD9E393F967205270
                120CD21E7FFC6C61DC046E985658A47EDFC2782E836FDE6F2DBE59ABE06C7A17
                CDD52530707088B27C3FC0D31725C0F29F004F9EBF074533DAF177F0EECD52E8
                EC9F01111900266FD97F8975DDBB1DB123C4B830558C7CCA7AB20A14DF2EC633
                C88F0C61BED4CF99033C369206132B248859616DFD17F2A6E7D5B54D006CF6A6
                B998C1D75A53ABADD41A18CBA651FDD290C2FD33606DC1DF0EF06876D10AD419
                3C9C2D1A94CBC0766B170F6684211CB7200A644D1572B1C3F0F4C428180E4233
                7C47187014D92A60B7BABC52BE71D71BD68FEAB64E076CCFF2F47291748E4E3B
                F800A023114701A46C72DDFF6D0CA00D60EF2F70DB422AC97AB57F0000000049
                454E44AE426082}
              Style.HotTrack = False
              TabOrder = 5
              Height = 22
              Width = 90
            end
            object DSH_VALOR_FILTRO_RECDSH_VALOR_FILTRO_PAG: TcxDBCalcEdit
              Left = 219
              Top = 38
              AutoSize = False
              DataBinding.DataField = 'DSH_VALOR_FILTRO_PAG'
              DataBinding.DataSource = DMDashBoard.dsTB_DASH_BOARD
              Properties.ButtonGlyph.SourceDPI = 96
              Properties.ButtonGlyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000001974455874536F6674776172650041646F626520496D616765526561
                647971C9653C0000001F744558745469746C650043616C63756C6174696F6E3B
                43616C63756C6174696F6E733BF443BC3C000001FE49444154785E9592CF6B13
                5110C7BF9B6C543C08E2C183D7A48A170F8AE0A569AAA7C67AF32F10515210A1
                08ED59C49FA752D083770F828762C14BDA18F1EA4D68936AD3BA5643526DD676
                DB8664C637B3FBB2293988C3BE7DEFB3F366E63BC33A2F5F7F2A2592C92CFED3
                BADD4EF9E6F5F397DD7ADDCF4E17B26030D418B1290E1A11E3FECCC23080842B
                C0CC785CAE87011C47D240B80326C6C4C5E312A31F5CD9E5585D6FE1D2991338
                9C7270249594BB885E7A396877B1BFDFC5C7CF0DB0494064134419BC8D2D548E
                1D02096BD0807E55E479BEFA285640DAFFABC2B9B01EDB38213B993EBE722A4A
                4EEA7089C26A73C50AAC5D1B3D8DB985E51E5FCD0DA13E3FD9E393F967205270
                120CD21E7FFC6C61DC046E985658A47EDFC2782E836FDE6F2DBE59ABE06C7A17
                CDD52530707088B27C3FC0D31725C0F29F004F9EBF074533DAF177F0EECD52E8
                EC9F01111900266FD97F8975DDBB1DB123C4B830558C7CCA7AB20A14DF2EC633
                C88F0C61BED4CF99033C369206132B248859616DFD17F2A6E7D5B54D006CF6A6
                B998C1D75A53ABADD41A18CBA651FDD290C2FD33606DC1DF0EF06876D10AD419
                3C9C2D1A94CBC0766B170F6684211CB7200A644D1572B1C3F0F4C428180E4233
                7C47187014D92A60B7BABC52BE71D71BD68FEAB64E076CCFF2F47291748E4E3B
                F800A023114701A46C72DDFF6D0CA00D60EF2F70DB422AC97AB57F0000000049
                454E44AE426082}
              Style.HotTrack = False
              TabOrder = 3
              Height = 23
              Width = 89
            end
            object dbcbbDSH_TIPO_FILTRO_FAT: TJvDBComboBox
              Left = 102
              Top = 67
              Width = 110
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'DSH_TIPO_FILTRO_FAT'
              DataSource = DMDashBoard.dsTB_DASH_BOARD
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'DIAS'
                'MESES')
              ParentFont = False
              TabOrder = 4
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'D'
                'M')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbDSH_TIPO_FILTRO_PAG: TJvDBComboBox
              Left = 102
              Top = 38
              Width = 111
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'DSH_TIPO_FILTRO_PAG'
              DataSource = DMDashBoard.dsTB_DASH_BOARD
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'DIAS'
                'MESES')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'D'
                'M')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbchkDSH_ABERTO: TcxDBCheckBox
              Left = 10
              Top = 123
              AutoSize = False
              Caption = 'Dashboard aberto'
              DataBinding.DataField = 'DSH_ABERTO'
              DataBinding.DataSource = DMDashBoard.dsTB_DASH_BOARD
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.HotTrack = False
              Style.TextColor = clDefault
              Style.TextStyle = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 7
              Height = 21
              Width = 298
            end
            object dxLayoutControl1Group_Root: TdxLayoutGroup
              AlignHorz = ahClient
              AlignVert = avClient
              CaptionOptions.Visible = False
              Hidden = True
              ShowBorder = False
              TabbedOptions.Options = [pcoAlwaysShowGoDialogButton, pcoGradient, pcoGradientClientArea, pcoRedrawOnResize, pcoUsePageColorForTab]
              UseIndent = False
              Index = -1
            end
            object dxLayoutControl1Item8: TdxLayoutItem
              Parent = dxLayoutGroup1
              AlignHorz = ahClient
              AlignVert = avTop
              SizeOptions.Width = 187
              CaptionOptions.Text = 'Contas '#224' receber:'
              Control = dbcbbDSH_TIPO_FILTRO_REC
              ControlOptions.OriginalHeight = 21
              ControlOptions.OriginalWidth = 94
              ControlOptions.ShowBorder = False
              Index = 0
            end
            object dxLayoutControl1Item12: TdxLayoutItem
              Parent = dxLayoutGroup4
              AlignVert = avClient
              CaptionOptions.Visible = False
              Control = dbchkDSH_PADRAO
              ControlOptions.OriginalHeight = 21
              ControlOptions.OriginalWidth = 127
              ControlOptions.ShowBorder = False
              Index = 3
            end
            object dxLayoutGroup1: TdxLayoutGroup
              Parent = dxLayoutGroup4
              AlignHorz = ahClient
              AlignVert = avClient
              CaptionOptions.Text = 'New Group'
              ItemIndex = 1
              LayoutDirection = ldHorizontal
              ShowBorder = False
              Index = 0
            end
            object dxLayoutItem1: TdxLayoutItem
              Parent = dxLayoutGroup1
              AlignVert = avClient
              SizeOptions.Width = 90
              Control = DSH_VALOR_FILTRO_RECDSH_VALOR_FILTRO_REC
              ControlOptions.OriginalHeight = 21
              ControlOptions.OriginalWidth = 90
              ControlOptions.ShowBorder = False
              Index = 1
            end
            object dxLayoutItem10: TdxLayoutItem
              Parent = dxLayoutGroup2
              AlignVert = avClient
              CaptionOptions.Visible = False
              Control = DSH_VALOR_FILTRO_RECDSH_VALOR_FILTRO_PAG
              ControlOptions.OriginalHeight = 21
              ControlOptions.OriginalWidth = 89
              ControlOptions.ShowBorder = False
              Index = 1
            end
            object dxLayoutItem9: TdxLayoutItem
              Parent = dxLayoutGroup3
              AlignVert = avClient
              CaptionOptions.Visible = False
              Control = DSH_VALOR_FILTRO_RECDSH_VALOR_FILTRO_FAT
              ControlOptions.OriginalHeight = 21
              ControlOptions.OriginalWidth = 90
              ControlOptions.ShowBorder = False
              Index = 1
            end
            object dxLayoutItem2: TdxLayoutItem
              Parent = dxLayoutGroup3
              AlignHorz = ahClient
              AlignVert = avTop
              CaptionOptions.Text = 'Faturamento:'
              Control = dbcbbDSH_TIPO_FILTRO_FAT
              ControlOptions.OriginalHeight = 21
              ControlOptions.OriginalWidth = 95
              ControlOptions.ShowBorder = False
              Index = 0
            end
            object dxLayoutItem3: TdxLayoutItem
              Parent = dxLayoutGroup2
              AlignHorz = ahClient
              AlignVert = avTop
              SizeOptions.Width = 189
              CaptionOptions.Text = 'Contas '#224' pagar: '
              Control = dbcbbDSH_TIPO_FILTRO_PAG
              ControlOptions.OriginalHeight = 21
              ControlOptions.OriginalWidth = 95
              ControlOptions.ShowBorder = False
              Index = 0
            end
            object dxLayoutGroup2: TdxLayoutGroup
              Parent = dxLayoutGroup4
              AlignHorz = ahClient
              AlignVert = avClient
              CaptionOptions.Text = 'New Group'
              CaptionOptions.Visible = False
              ItemIndex = 1
              LayoutDirection = ldHorizontal
              ShowBorder = False
              Index = 1
            end
            object dxLayoutGroup3: TdxLayoutGroup
              Parent = dxLayoutGroup4
              AlignHorz = ahClient
              AlignVert = avClient
              CaptionOptions.Text = 'New Group'
              CaptionOptions.Visible = False
              ItemIndex = 1
              LayoutDirection = ldHorizontal
              ShowBorder = False
              Index = 2
            end
            object dxLayoutGroup4: TdxLayoutGroup
              Parent = dxLayoutControl1Group_Root
              AlignHorz = ahClient
              AlignVert = avClient
              CaptionOptions.Text = 'New Group'
              CaptionOptions.Visible = False
              ItemIndex = 4
              ShowBorder = False
              Index = 0
            end
            object dxLayoutItem4: TdxLayoutItem
              Parent = dxLayoutGroup4
              CaptionOptions.Visible = False
              Control = dbchkDSH_ABERTO
              ControlOptions.OriginalHeight = 21
              ControlOptions.OriginalWidth = 122
              ControlOptions.ShowBorder = False
              Index = 4
            end
          end
        end
      end
      inherited tsCamposPersonalizados: TTabSheet
        ExplicitWidth = 322
        ExplicitHeight = 157
        inherited pnlCamposPers: TPanel
          StyleElements = [seFont, seClient, seBorder]
          inherited pnlControleCamposPersLayout: TPanel
            StyleElements = [seFont, seClient, seBorder]
          end
        end
      end
      inherited tsFotosPadrao: TTabSheet
        ExplicitWidth = 322
        ExplicitHeight = 157
        inherited pnlFotosPadrao: TPanel
          StyleElements = [seFont, seClient, seBorder]
          inherited pnlControleFotoPadrao: TPanel
            StyleElements = [seFont, seClient, seBorder]
          end
          inherited pnlFotosPadrao1: TPanel
            StyleElements = [seFont, seClient, seBorder]
          end
        end
      end
    end
    inherited pnlControles: TPanel
      Top = 188
      Width = 330
      StyleElements = [seFont, seClient, seBorder]
      ExplicitTop = 188
      ExplicitWidth = 330
      inherited btnCancelar: TcxButton
        Left = -169
        LookAndFeel.SkinName = ''
        ExplicitLeft = -169
      end
      inherited btnSalvar: TcxButton
        Left = -45
        LookAndFeel.SkinName = ''
        ExplicitLeft = -45
      end
      inherited btnConfirmar: TcxButton
        Left = 79
        LookAndFeel.SkinName = ''
        ExplicitLeft = 79
      end
      inherited btnFechar: TcxButton
        Left = 203
        LookAndFeel.SkinName = ''
        ExplicitLeft = 203
      end
      inherited btnProximo: TcxButton
        Left = -293
        LookAndFeel.SkinName = ''
        ExplicitLeft = -293
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 1120
    Top = 304
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 1120
    Top = 352
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 1120
    Top = 408
    PixelsPerInch = 96
  end
  inherited dxlytlkndflstCamposPersonalizados: TdxLayoutLookAndFeelList
    inherited dxlytstndrdlkndflCamposPersonalizados: TdxLayoutStandardLookAndFeel
      PixelsPerInch = 96
    end
  end
  object dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList
    object dxLayoutCxLookAndFeel1: TdxLayoutCxLookAndFeel
      PixelsPerInch = 96
    end
  end
end
