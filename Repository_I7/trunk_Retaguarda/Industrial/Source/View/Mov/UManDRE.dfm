inherited FrmManDRE: TFrmManDRE
  Caption = 'DRE- Demonstrativo de Resultados do Exerc'#237'cio'
  ClientHeight = 569
  ClientWidth = 1035
  ExplicitWidth = 1041
  ExplicitHeight = 598
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 529
    Width = 1035
    Height = 40
    ExplicitTop = 529
    ExplicitWidth = 1035
    ExplicitHeight = 40
    inherited btnFechar: TBitBtn
      AlignWithMargins = True
      Left = 908
      Top = 5
      Align = alRight
      ExplicitLeft = 908
      ExplicitTop = 5
    end
    inherited btnCancelar: TBitBtn
      AlignWithMargins = True
      Left = 652
      Top = 5
      Align = alRight
      ExplicitLeft = 652
      ExplicitTop = 5
    end
    inherited btnConfirmar: TBitBtn
      AlignWithMargins = True
      Left = 780
      Top = 5
      Align = alRight
      ExplicitLeft = 780
      ExplicitTop = 5
    end
  end
  inherited pnlDados: TPanel
    Width = 1035
    Height = 529
    ExplicitWidth = 1035
    ExplicitHeight = 529
    inherited pgcManutencao: TPageControl
      Width = 1031
      Height = 525
      ExplicitWidth = 1031
      ExplicitHeight = 525
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1023
        ExplicitHeight = 497
        inherited pnlDadosPrincipais: TPanel
          Width = 1023
          Height = 497
          ExplicitWidth = 1023
          ExplicitHeight = 497
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1019
            Height = 49
            Margins.Top = 0
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlFiltro'
            ShowCaption = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 8
              Top = 5
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 215
              Top = 5
              Width = 31
              Height = 13
              Caption = 'Status'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl9: TLabel
              Left = 329
              Top = 5
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Color = clBtnFace
              FocusControl = dbedtDRE_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 115
              Top = 5
              Width = 79
              Height = 13
              Caption = 'Data de Emiss'#227'o'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label23: TLabel
              Left = 701
              Top = 5
              Width = 56
              Height = 13
              Caption = 'Data  Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label25: TLabel
              Left = 801
              Top = 5
              Width = 48
              Height = 13
              Caption = 'Data Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtDRE_ID: TcxDBTextEdit
              Left = 8
              Top = 21
              DataBinding.DataField = 'DRE_ID'
              DataBinding.DataSource = DMDRE.dsTB_DRE
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              Width = 101
            end
            object dbcbbDRE_STATUS: TJvDBComboBox
              Left = 215
              Top = 21
              Width = 108
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'DRE_STATUS'
              DataSource = DMDRE.dsTB_DRE
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ATIVO'
                'CANCELADO')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'C')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtDRE_DESCRICAO: TcxDBTextEdit
              Left = 329
              Top = 21
              DataBinding.DataField = 'DRE_DESCRICAO'
              DataBinding.DataSource = DMDRE.dsTB_DRE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 3
              Width = 366
            end
            object dbedtDRE_DT_EMISSAO: TJvDBDateEdit
              Left = 115
              Top = 21
              Width = 94
              Height = 21
              DataField = 'DRE_DT_EMISSAO'
              DataSource = DMDRE.dsTB_DRE
              ReadOnly = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 1
              DisabledTextColor = clDefault
            end
            object btnCalcular: TBitBtn
              AlignWithMargins = True
              Left = 901
              Top = 5
              Width = 113
              Height = 39
              Align = alRight
              Caption = 'Calcular [F1]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                B60D0000424DB60D000000000000360000002800000030000000180000000100
                180000000000800D0000120B0000120B00000000000000000000FFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFC2C2C29F9F9F9F9F9F9F9F9F9F9F9F9F9F9F
                9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9B9B9BBABABAFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDA8542BC3E04C24105C34F0ECB
                5F1DD17332DA894CE1A06BE9BA90F3D5BAFCF2E8FFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE0E0E0A3A3
                A3A9A9A9A3A3A3A1A1A1A8A8A8A5A5A59F9F9FA5A5A5A8A8A8A2A2A2A2A2A2A8
                A8A8A4A4A4A0A0A0A8A8A8959595C7C7C7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFC33F04D9853BFF822AFF7F26F7711BEF6413E25B0EDA5009CF4906C73F
                03BE3801CF3F03CF4A08D35913D86C25E0803CE2975AEDB88BFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD2D2D2BFBFBFC1C1C19F9F9FA0A0A0B4B4B4ABABAB
                A0A0A0A9A9A9B5B5B59F9F9FA0A0A0B9B9B9A5A5A5999999B2B2B2A2A2A2A1A1
                A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC94205DC8E43FF8229FB791DE2
                8F41EB8F3EE98838FF7920FF7113FF7315FF7318FF7118FF6D16FF6410F5590B
                E85108DC4B06AC3000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD4D4D4BFBF
                BFB9B9B9B7B7B7C1C1C1A7A7A7AEAEAECCCCCCB0B0B0A6A6A6BFBFBFBCBCBC9C
                9C9CBABABAF3F3F39E9E9E9B9B9BA5A5A5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFCA4405E0944DFF862CEB6713EDFFFFE8F1FFA2ADBCFF7C1CD1AD82DCE0
                E0B2AFA5E9802FE07C29C18C59C5864DE67C2DFF6C13B13200FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD3D3D3BCBCBCDFDFDF9D9D9D909090DADADABEBEBE
                858585B8B8B8DDDDDD9494949B9B9BC8C8C8B1B1B1D3D3D39C9C9C9E9E9EA5A5
                A5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCE4405E49B57FF8930E4671ADC
                BAA2EBD7BEAAAAA5FF7716DEBA9EFFFFFFB9C8E0E47B2AE29244BAC1D1A2AAB7
                C38C54FF6B13B13300FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD3D3D3C6C6
                C6BCBCBCA7A7A7B3B3B3A2A2A2A5A5A5C1C1C1A5A5A5A2A2A2B1B1B1ADADADA2
                A2A2B3B3B3CFCFCFA2A2A2A2A2A2A5A5A5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFD04605E8A563FF8C33FF862BF17E21F5771BFF7E1AFF8026E45E10ED6C
                17ED791DFD7318F19E51F1F9FFCED1D9D99454FF6C15B23400FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD3D3D3C1C1C1E8E8E8B1B1B1A8A8A8E0E0E0CACACA
                A0A0A0C6C6C6E2E2E2ABABABAEAEAEE6E6E6BFBFBF9C9C9CD8D8D8ACACACA4A4
                A4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD34606EBB070FF8F38EF7018E2
                F1FFDAE6F39AA6B4FF8826D7A064DED1B9B7A895E98531E99752FFFFFFEFF5FF
                E69B52FF6F17B93601FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2C6C6
                C6D7D7D7A5A5A5A7A7A7C2C2C2B5B5B5AAAAAAB3B3B3C4C4C4A7A7A7A7A7A7C5
                C5C5AFAFAFAAAAAABCBCBCABABABA3A3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFD54806EFBA7FFF923BDE661AF3FFFFF3FFFFA5B0BEFF7F1DE0BA9DFFFF
                FFB9C8DEE4832FDE9157FFFFFFF9FFFFEB9B4FFF731AB93700FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD2D2D2C9C9C9D7D7D7B8B8B8C0C0C0BFBFBFBCBCBC
                C8C8C8BCBCBCC0C0C0BEBEBEBDBDBDC1C1C1BBBBBBC7C7C7C2C2C2ABABABA3A3
                A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD54806F5C78FFF953CFF943AE4
                5D0DF36F12FD7F1DFF882EDC6921EB7E2AE6802AFB7E21DC6B26E48C4BE99851
                ED7B23FF771FBE3901FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2C5C5
                C5FAFAFAABABAB9D9D9DF1F1F1D0D0D0919191CACACAF5F5F5A1A1A1A6A6A6F9
                F9F9C3C3C3929292DFDFDFB2B2B2A2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFDB4B06F9D3A2FF9841F37B1FD3DAE0D5CFCAA2A09AFF8F32D9974EDEC0
                95BCA282ED8B3AE87F29E4A666D59B5FE0883DFF7C20BE3B01FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD2D2D2CFCFCFCFCFCFA5A5A5B2B2B2AEAEAEAAAAAA
                BEBEBEA9A9A9AEAEAEAFAFAFACACACAFAFAFA9A9A9BDBDBDAEAEAEACACACA2A2
                A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB4A07FFE2B7FF9B44E06F20FD
                FFFFF9FFFFA6B0C0FF8926E2BC9BFFFFFFB7C5DAE48838DE9558FFFFFFCCDAEF
                C58F57FF7E23C53C02FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2C7C7
                C7FFFFFFB7B7B7AAAAAAF9F9F9DBDBDB9E9E9ED4D4D4FDFDFDADADADB3B3B3FF
                FFFFCDCDCD9F9F9FE8E8E8B4B4B4A2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFDF4D07FFE9C5FFA047F7913FE48237F38E36EF8C32FF9135D77534ED91
                44E08E3CF9852AD76F2CE89754DE9246E47F2BFF8228C73D03FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD2D2D2CFCFCFDFDFDFA6A6A6ACACACC0C0C0B5B5B5
                B3B3B3B2B2B2C1C1C1ABABABAAAAAAC4C4C4AFAFAFB2B2B2BBBBBBB0B0B0A2A2
                A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDF5007FFEBC8FFA24CFF9D3D85
                5440915D4C8E5D51FFA241DA7924D57E31D18038FB8F38F17B21E27B25E47E2D
                F38330FF862BC93E04FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2CECE
                CEE8E8E8BCBCBCBFBFBFD4D4D4CACACAC3C3C3C7C7C7D5D5D5BDBDBDBCBCBCD4
                D4D4C5C5C5C3C3C3D1D1D1B1B1B1A1A1A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFE45008FFF1CFFFA652FF88270419EB071ADA0005A0FFAB3A88684C7B83
                914D5763D18039A86B377B869758636F91693DFF892FCC4104FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD2D2D2CBCBCBFBFBFBAEAEAEA4A4A4EFEFEFD1D1D1
                9B9B9BC9C9C9FCFCFCB8B8B8BDBDBDFBFBFBC2C2C29C9C9CDBDBDBB6B6B6A1A1
                A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE65308FFF1D9FFAA55EF822E0D
                189B131F97090B6BFFA5368C593B9A836D6F5F47DE7E2CA65D2F9D8977796951
                A8692BFF8E32CE4304FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2D3D3
                D3D6D6D6A0A0A0ACACACB1B1B1AAAAAAB8B8B8A9A9A9B0B0B0A6A6A6A3A3A3B2
                B2B2A7A7A7B7B7B7B0B0B0B0B0B0A1A1A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFE95309FFF7DEFFAB58FFB25DFFAA4AFFAB45FFAB44FFA24CFF9741FF94
                38FF9438FF953CFF8F37FF882FFF892CFF892FFF8C35D14304FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD2D2D2CACACAFFFFFFDFDEDFD6D5D6FFFFFFF7F5F6
                D0CED0F4F3F4FFFFFFCBC9CBCECDCEFFFFFFF1EFF0D3D1D3FFFEFFB4B4B4A1A1
                A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEB550AFFF7E6FFB25FC59E3571
                B95178BC587EC05C80C06186C5648CC86994CF6F9BD177A3D97CADDE85B7E68F
                C5EB98FF9E49D34505FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2CBCB
                CBADAEADA6AAA6A9ADA99EA39FA0A5A0A5A9A59DA29E989D98A1A6A1A2A9A396
                9D97989F9997A0989EA09EB2B1B2A2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFEF590AFFFBEFFFB5677179120CB03417B43A20BA4328C04C33C7543DCE
                5D4BD76759DE7167E67B78ED8886F3929AFB9EFFA04AD54505FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD2D2D2C6C4C6939E94BFDFC3B9D7BDB6D6BAB3D4B7
                B0D3B4ADD1B1A8CFADAAD3AF87AA8B78997C7FA384749B78758677AEABADA2A2
                A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1590BFFFBF3FFBA6C646B140F
                B73819B73D21BE4529C54D33CE573CD16247D96B54E27461E67E6DEF8978F18F
                83F597FFA34FDB4706FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2C6C4
                C6A0A9A1CEECD2C8E5CBC5E3C9C2E2C6C0E1C3BDDFC1BADEBEBEE5C387A58B73
                8D767F9B82729076839385AEABADA2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFF55C0BFFFFFDFFC17356460C18771928731835711846741A597B1C6B82
                20808923958E24AA9426BC9826CAA234D5B44EFFA650DB4B06FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD2D2D2C5C4C59EA89FD1F0D6CBE9CEC8E7CCC5E6CA
                C2E4C7BFE3C4BCE2C1BFE7C492B4967F9F838CAD907FA283829384AEAAADA2A2
                A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF75D0CFFFFFFFFCA80F5AA67FF
                A662FFAA62FFAB5DFFA858FFA04DFF9742FF8C38FF8332FB7C2AF77522F16D1C
                ED6817EB6314DE4C07FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD9D9D9D0D0
                D0A3A6A39CA59E9DA59E9CA49C9AA29B98A199969F97939D95919B92909B928E
                9A908C988E869387919591B3B2B3A0A0A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFB9648F76312F76411F66513F36817F56E1BF57524F27B2CF38335F38B
                3FF3924CF39C57F5A566F5AF73F5B783F7C295F7CDA6F9E0C7FFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFE3E3E3D4D4D4F5F5F5F2F0F2F2F1F2F2F1F2F3F1F2
                F3F1F2F3F1F3F3F1F3F3F1F3F3F1F3F4F1F3F4F1F3F4F1F3F8F7F8AFAFAFADAD
                ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F8F8E0E0
                E0D3D3D3D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2
                D2D2D2D2D2D2D2D2D5D5D5CACACAE9E9E9FFFFFFFFFFFFFFFFFF}
              NumGlyphs = 2
              ParentFont = False
              TabOrder = 6
              OnClick = btnCalcularClick
            end
            object dbedtDRE_DT_INICIAL: TJvDBDateEdit
              Left = 701
              Top = 21
              Width = 94
              Height = 21
              DataField = 'DRE_DT_INICIAL'
              DataSource = DMDRE.dsTB_DRE
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 4
              DisabledTextColor = clDefault
            end
            object dbedtDRE_DT_FINAL: TJvDBDateEdit
              Left = 801
              Top = 21
              Width = 94
              Height = 21
              DataField = 'DRE_DT_FINAL'
              DataSource = DMDRE.dsTB_DRE
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 5
              DisabledTextColor = clDefault
            end
          end
          object cxDBTreeList1: TcxDBTreeList
            Left = 2
            Top = 97
            Width = 1019
            Height = 365
            Align = alClient
            Bands = <
              item
              end>
            DataController.DataSource = DMDRE.dsLISTA_DRE_CONTAS
            DataController.ImageIndexField = 'PLC_CODIGO'
            DataController.ParentField = 'PLC_PAI'
            DataController.KeyField = 'PLC_CODIGO'
            DataController.StateIndexField = 'PLC_CODIGO'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.NextPage.Visible = True
            Navigator.Buttons.Insert.Visible = False
            Navigator.Buttons.Append.Visible = False
            Navigator.Buttons.Delete.Visible = False
            Navigator.Buttons.Edit.Visible = False
            Navigator.Buttons.Post.Visible = False
            Navigator.Buttons.Cancel.Visible = False
            Navigator.Buttons.Refresh.Visible = True
            Navigator.Buttons.SaveBookmark.Visible = False
            Navigator.Buttons.GotoBookmark.Visible = False
            Navigator.InfoPanel.DisplayMask = '[RecordIndex] de [RecordCount]'
            Navigator.InfoPanel.Visible = True
            Navigator.Visible = True
            OptionsBehavior.ExpandOnIncSearch = True
            OptionsBehavior.IncSearch = True
            OptionsData.Editing = False
            OptionsData.Deleting = False
            OptionsSelection.CellSelect = False
            OptionsView.ColumnAutoWidth = True
            OptionsView.Indicator = True
            OptionsView.TreeLineStyle = tllsSolid
            ParentFont = False
            PopupMenus.ColumnHeaderMenu.UseBuiltInMenu = True
            PopupMenus.FooterMenu.UseBuiltInMenu = True
            PopupMenus.GroupFooterMenu.UseBuiltInMenu = True
            Preview.Visible = True
            RootValue = -1
            Styles.Content = cxstylCor1
            Styles.Selection = cxstylCorSel
            Styles.ContentEven = cxstylCor2
            TabOrder = 2
            OnDblClick = cxDBTreeList1DblClick
            object cxDBTreeList1PLC_CODIGO: TcxDBTreeListColumn
              DataBinding.FieldName = 'PLC_CODIGO'
              Width = 198
              Position.ColIndex = 0
              Position.RowIndex = 0
              Position.BandIndex = 0
              Summary.FooterSummaryItems = <>
              Summary.GroupFooterSummaryItems = <>
            end
            object cxDBTreeList1PLC_DESCRICAO: TcxDBTreeListColumn
              DataBinding.FieldName = 'PLC_DESCRICAO'
              Width = 351
              Position.ColIndex = 1
              Position.RowIndex = 0
              Position.BandIndex = 0
              Summary.FooterSummaryItems = <>
              Summary.GroupFooterSummaryItems = <>
            end
            object cxDBTreeList1DREC_SALDO_PERIODO: TcxDBTreeListColumn
              Styles.Content = cxstylCor3
              DataBinding.FieldName = 'DREC_SALDO_PERIODO'
              Width = 147
              Position.ColIndex = 4
              Position.RowIndex = 0
              Position.BandIndex = 0
              Summary.FooterSummaryItems = <>
              Summary.GroupFooterSummaryItems = <>
            end
            object cxDBTreeList1DREC_SALDO_TOTAL: TcxDBTreeListColumn
              Styles.Content = cxstylCor3
              DataBinding.FieldName = 'DREC_SALDO_TOTAL'
              Width = 140
              Position.ColIndex = 5
              Position.RowIndex = 0
              Position.BandIndex = 0
              Summary.FooterSummaryItems = <>
              Summary.GroupFooterSummaryItems = <>
            end
            object cxDBTreeList1DREC_CONTA: TcxDBTreeListColumn
              DataBinding.FieldName = 'DREC_CONTA'
              Width = 54
              Position.ColIndex = 2
              Position.RowIndex = 0
              Position.BandIndex = 0
              Summary.FooterSummaryItems = <>
              Summary.GroupFooterSummaryItems = <>
            end
            object cxDBTreeList1PLC_TIPO_CONTA: TcxDBTreeListColumn
              DataBinding.FieldName = 'PLC_TIPO_CONTA'
              Width = 115
              Position.ColIndex = 3
              Position.RowIndex = 0
              Position.BandIndex = 0
              Summary.FooterSummaryItems = <>
              Summary.GroupFooterSummaryItems = <>
            end
          end
          object pnlResultado: TPanel
            Left = 2
            Top = 462
            Width = 1019
            Height = 33
            Margins.Top = 0
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlFiltro'
            ShowCaption = False
            TabOrder = 3
            object Label10: TLabel
              Left = 121
              Top = 9
              Width = 78
              Height = 13
              Caption = 'Total Receita:'
              FocusControl = dbedtDRE_RESULTADO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label11: TLabel
              Left = 657
              Top = 9
              Width = 60
              Height = 13
              Caption = 'Resultado:'
              FocusControl = dbedtDRE_VALOR_RECEITA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label1: TLabel
              Left = 383
              Top = 9
              Width = 89
              Height = 13
              Caption = 'Total Despesas:'
              FocusControl = dbedtDRE_RESULTADO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dbedtDRE_RESULTADO: TcxDBCurrencyEdit
              Left = 723
              Top = 6
              DataBinding.DataField = 'DRE_RESULTADO'
              DataBinding.DataSource = DMDRE.dsTB_DRE
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 142
            end
            object dbedtDRE_VALOR_RECEITA: TcxDBCurrencyEdit
              Left = 205
              Top = 6
              DataBinding.DataField = 'DRE_VALOR_RECEITA'
              DataBinding.DataSource = DMDRE.dsTB_DRE
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlue
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 142
            end
            object dbedtDRE_VALOR_DESPESA: TcxDBCurrencyEdit
              Left = 478
              Top = 6
              DataBinding.DataField = 'DRE_VALOR_DESPESA'
              DataBinding.DataSource = DMDRE.dsTB_DRE
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clRed
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 142
            end
          end
          object pnlFiltros: TPanel
            Left = 2
            Top = 51
            Width = 1019
            Height = 46
            Margins.Top = 0
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlFiltro'
            ShowCaption = False
            TabOrder = 1
            object grpPesquisa: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 2
              Width = 564
              Height = 39
              Margins.Top = 0
              Align = alLeft
              Caption = '| Pesquisa R'#225'pida |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                564
                39)
              object edtFiltro: TcxTextEdit
                Left = 6
                Top = 14
                Anchors = [akLeft, akTop, akRight]
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.OnChange = edtFiltroPropertiesChange
                TabOrder = 0
                Width = 552
              end
            end
            object GroupBox1: TGroupBox
              AlignWithMargins = True
              Left = 575
              Top = 2
              Width = 439
              Height = 39
              Margins.Top = 0
              Align = alClient
              Caption = '| Exibir |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object chkReceita: TcxCheckBox
                Left = 2
                Top = 15
                Align = alLeft
                AutoSize = False
                Caption = 'Receitas'
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkReceitaPropertiesEditValueChanged
                State = cbsChecked
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Height = 22
                Width = 82
              end
              object chkDespesas: TcxCheckBox
                Left = 84
                Top = 15
                Align = alLeft
                Caption = 'Despesas'
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkDespesasPropertiesEditValueChanged
                State = cbsChecked
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 1
                Width = 88
              end
              object chkAtivo: TcxCheckBox
                Left = 172
                Top = 15
                Align = alLeft
                Caption = 'Ativos'
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkAtivoPropertiesEditValueChanged
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 2
                Width = 75
              end
              object chkPassivo: TcxCheckBox
                Left = 247
                Top = 15
                Align = alLeft
                Caption = 'Passivos'
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkPassivoPropertiesEditValueChanged
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 3
                Width = 82
              end
              object chkZerados: TcxCheckBox
                Left = 329
                Top = 15
                Align = alLeft
                Caption = 'Mostrar Zerados'
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkZeradosPropertiesEditValueChanged
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 4
                Width = 121
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 40
    Top = 328
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
