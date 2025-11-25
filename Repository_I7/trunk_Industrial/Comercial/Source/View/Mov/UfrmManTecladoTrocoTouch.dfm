inherited frmManTecladoTrocoTouch: TfrmManTecladoTrocoTouch
  Caption = 'Libera'#231#227'o Touch'
  ClientHeight = 948
  ClientWidth = 719
  Position = poMainFormCenter
  WindowState = wsMaximized
  OnResize = FormResize
  ExplicitTop = -86
  ExplicitWidth = 725
  ExplicitHeight = 977
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Align = alNone
    Enabled = False
    Visible = False
  end
  inherited pnlDados: TPanel
    Width = 719
    Height = 948
    ExplicitWidth = 719
    ExplicitHeight = 922
    inherited pgcManutencao: TPageControl
      Width = 715
      Height = 944
      ExplicitWidth = 715
      ExplicitHeight = 918
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 707
        ExplicitHeight = 890
        inherited pnlDadosPrincipais: TPanel
          Width = 707
          Height = 916
          ExplicitWidth = 707
          ExplicitHeight = 890
          object pnlNumeros: TPanel
            Left = 2
            Top = 52
            Width = 695
            Height = 853
            BevelOuter = bvNone
            Color = clBlack
            ParentBackground = False
            TabOrder = 0
            object pnl5: TPanel
              Left = 0
              Top = 388
              Width = 695
              Height = 95
              Align = alTop
              BevelOuter = bvNone
              Color = clBlack
              ParentBackground = False
              TabOrder = 0
              object pnlNum8: TPanel
                AlignWithMargins = True
                Left = 234
                Top = 3
                Width = 225
                Height = 89
                Align = alLeft
                Caption = '8'
                Color = 12572159
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -75
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 0
                OnClick = pnlNum8Click
                ExplicitHeight = 74
              end
              object pnlNum9: TPanel
                AlignWithMargins = True
                Left = 465
                Top = 3
                Width = 225
                Height = 89
                Align = alLeft
                Caption = '9'
                Color = 12572159
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -75
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 1
                OnClick = pnlNum9Click
                ExplicitHeight = 74
              end
              object pnlNum7: TPanel
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 225
                Height = 89
                Align = alLeft
                Caption = '7'
                Color = 12572159
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -75
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 2
                OnClick = pnlNum7Click
                ExplicitHeight = 74
              end
            end
            object pnl2: TPanel
              Left = 0
              Top = 483
              Width = 695
              Height = 95
              Align = alTop
              BevelOuter = bvNone
              Color = clBlack
              ParentBackground = False
              TabOrder = 1
              object pnlNum4: TPanel
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 225
                Height = 89
                Align = alLeft
                Caption = '4'
                Color = 12572159
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -75
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 0
                OnClick = pnlNum4Click
                ExplicitHeight = 74
              end
              object pnlNum5: TPanel
                AlignWithMargins = True
                Left = 234
                Top = 3
                Width = 225
                Height = 89
                Align = alLeft
                Caption = '5'
                Color = 12572159
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -75
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 1
                OnClick = pnlNum5Click
                ExplicitHeight = 74
              end
              object pnlNum6: TPanel
                AlignWithMargins = True
                Left = 465
                Top = 3
                Width = 225
                Height = 89
                Align = alLeft
                Caption = '6'
                Color = 12572159
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -75
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 2
                OnClick = pnlNum6Click
                ExplicitHeight = 74
              end
            end
            object pnl3: TPanel
              Left = 0
              Top = 578
              Width = 695
              Height = 95
              Align = alTop
              BevelOuter = bvNone
              Color = clBlack
              ParentBackground = False
              TabOrder = 2
              object pnlNum1: TPanel
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 225
                Height = 89
                Align = alLeft
                Caption = '1'
                Color = 12572159
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -75
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 0
                OnClick = pnlNum1Click
                ExplicitHeight = 74
              end
              object pnlNum2: TPanel
                AlignWithMargins = True
                Left = 234
                Top = 3
                Width = 225
                Height = 89
                Align = alLeft
                Caption = '2'
                Color = 12572159
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -75
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 1
                OnClick = pnlNum2Click
                ExplicitHeight = 74
              end
              object pnlNum3: TPanel
                AlignWithMargins = True
                Left = 465
                Top = 3
                Width = 225
                Height = 89
                Align = alLeft
                Caption = '3'
                Color = 12572159
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -75
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 2
                OnClick = pnlNum3Click
                ExplicitHeight = 74
              end
            end
            object pnl4: TPanel
              Left = 0
              Top = 673
              Width = 695
              Height = 95
              Align = alTop
              BevelOuter = bvNone
              Color = clBlack
              ParentBackground = False
              TabOrder = 3
              object pnlNum0: TPanel
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 225
                Height = 89
                Align = alLeft
                Caption = '0'
                Color = 12572159
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -75
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 0
                OnClick = pnlNum0Click
                ExplicitHeight = 74
              end
              object pnlLimpar: TPanel
                AlignWithMargins = True
                Left = 234
                Top = 3
                Width = 456
                Height = 89
                Align = alLeft
                Caption = 'Limpar'
                Color = 12572159
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -37
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 1
                OnClick = pnlLimparClick
                ExplicitHeight = 74
              end
            end
            object pnl6: TPanel
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 689
              Height = 382
              Align = alTop
              Color = clNone
              ParentBackground = False
              TabOrder = 4
              ExplicitWidth = 468
              object lbl4: TLabel
                Left = 1
                Top = 1
                Width = 687
                Height = 46
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Valor de Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWhite
                Font.Height = -27
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentFont = False
                Transparent = True
                Layout = tlCenter
                ExplicitWidth = 466
              end
              object lbl7: TLabel
                Left = 1
                Top = 109
                Width = 687
                Height = 101
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Total'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWhite
                Font.Height = -27
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentFont = False
                Transparent = True
                Layout = tlBottom
                ExplicitWidth = 466
              end
              object lbl6: TLabel
                Left = 1
                Top = 272
                Width = 687
                Height = 32
                Align = alTop
                Alignment = taCenter
                Caption = 'Troco'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWhite
                Font.Height = -27
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentFont = False
                Transparent = True
                Layout = tlBottom
                ExplicitWidth = 77
              end
              object edtValorFPG: TJvCalcEdit
                Left = 1
                Top = 47
                Width = 687
                Height = 62
                Flat = False
                ParentFlat = False
                ImeMode = imDisable
                Align = alTop
                Alignment = taCenter
                CheckOnExit = True
                Color = clBlack
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWhite
                Font.Height = -45
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  F6060000424DF606000000000000360000002800000018000000180000000100
                  180000000000C0060000EF0A0000EF0A00000000000000000000FFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFDA8542BC3E04C24105C34F0ECB5F1DD17332DA894C
                  E1A06BE9BA90F3D5BAFCF2E8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC33F04D9853BFF822AFF7F26F7
                  711BEF6413E25B0EDA5009CF4906C73F03BE3801CF3F03CF4A08D35913D86C25
                  E0803CE2975AEDB88BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC94205DC8E
                  43FF8229FB791DE28F41EB8F3EE98838FF7920FF7113FF7315FF7318FF7118FF
                  6D16FF6410F5590BE85108DC4B06AC3000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFCA4405E0944DFF862CEB6713EDFFFFE8F1FFA2ADBCFF7C1CD1AD82DCE0
                  E0B2AFA5E9802FE07C29C18C59C5864DE67C2DFF6C13B13200FFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFCE4405E49B57FF8930E4671ADCBAA2EBD7BEAAAAA5
                  FF7716DEBA9EFFFFFFB9C8E0E47B2AE29244BAC1D1A2AAB7C38C54FF6B13B133
                  00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD04605E8A563FF8C33FF862BF1
                  7E21F5771BFF7E1AFF8026E45E10ED6C17ED791DFD7318F19E51F1F9FFCED1D9
                  D99454FF6C15B23400FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD34606EBB0
                  70FF8F38EF7018E2F1FFDAE6F39AA6B4FF8826D7A064DED1B9B7A895E98531E9
                  9752FFFFFFEFF5FFE69B52FF6F17B93601FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFD54806EFBA7FFF923BDE661AF3FFFFF3FFFFA5B0BEFF7F1DE0BA9DFFFF
                  FFB9C8DEE4832FDE9157FFFFFFF9FFFFEB9B4FFF731AB93700FFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFD54806F5C78FFF953CFF943AE45D0DF36F12FD7F1D
                  FF882EDC6921EB7E2AE6802AFB7E21DC6B26E48C4BE99851ED7B23FF771FBE39
                  01FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB4B06F9D3A2FF9841F37B1FD3
                  DAE0D5CFCAA2A09AFF8F32D9974EDEC095BCA282ED8B3AE87F29E4A666D59B5F
                  E0883DFF7C20BE3B01FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB4A07FFE2
                  B7FF9B44E06F20FDFFFFF9FFFFA6B0C0FF8926E2BC9BFFFFFFB7C5DAE48838DE
                  9558FFFFFFCCDAEFC58F57FF7E23C53C02FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFDF4D07FFE9C5FFA047F7913FE48237F38E36EF8C32FF9135D77534ED91
                  44E08E3CF9852AD76F2CE89754DE9246E47F2BFF8228C73D03FFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFDF5007FFEBC8FFA24CFF9D3D855440915D4C8E5D51
                  FFA241DA7924D57E31D18038FB8F38F17B21E27B25E47E2DF38330FF862BC93E
                  04FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE45008FFF1CFFFA652FF882704
                  19EB071ADA0005A0FFAB3A88684C7B83914D5763D18039A86B377B869758636F
                  91693DFF892FCC4104FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE65308FFF1
                  D9FFAA55EF822E0D189B131F97090B6BFFA5368C593B9A836D6F5F47DE7E2CA6
                  5D2F9D8977796951A8692BFF8E32CE4304FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFE95309FFF7DEFFAB58FFB25DFFAA4AFFAB45FFAB44FFA24CFF9741FF94
                  38FF9438FF953CFF8F37FF882FFF892CFF892FFF8C35D14304FFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFEB550AFFF7E6FFB25FC59E3571B95178BC587EC05C
                  80C06186C5648CC86994CF6F9BD177A3D97CADDE85B7E68FC5EB98FF9E49D345
                  05FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEF590AFFFBEFFFB5677179120C
                  B03417B43A20BA4328C04C33C7543DCE5D4BD76759DE7167E67B78ED8886F392
                  9AFB9EFFA04AD54505FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1590BFFFB
                  F3FFBA6C646B140FB73819B73D21BE4529C54D33CE573CD16247D96B54E27461
                  E67E6DEF8978F18F83F597FFA34FDB4706FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFF55C0BFFFFFDFFC17356460C18771928731835711846741A597B1C6B82
                  20808923958E24AA9426BC9826CAA234D5B44EFFA650DB4B06FFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFF75D0CFFFFFFFFCA80F5AA67FFA662FFAA62FFAB5D
                  FFA858FFA04DFF9742FF8C38FF8332FB7C2AF77522F16D1CED6817EB6314DE4C
                  07FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB9648F76312F76411F66513F3
                  6817F56E1BF57524F27B2CF38335F38B3FF3924CF39C57F5A566F5AF73F5B783
                  F7C295F7CDA6F9E0C7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
                ImageKind = ikCustom
                ButtonWidth = 30
                ParentFont = False
                TabOrder = 0
                ZeroEmpty = False
                DisabledTextColor = clBlack
                DecimalPlacesAlwaysShown = True
                ExplicitWidth = 466
              end
              object edtdbFC_VALOR_TOTAL: TcxDBCurrencyEdit
                Left = 1
                Top = 210
                Align = alTop
                DataBinding.DataField = 'FC_VALOR_TOTAL'
                DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taRightJustify
                Properties.DisplayFormat = ',0.00'
                Properties.EditFormat = ',0.00'
                Properties.ReadOnly = True
                Style.Color = clBlack
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -45
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TextStyle = [fsBold]
                Style.IsFontAssigned = True
                StyleDisabled.Color = clBlack
                StyleDisabled.TextColor = clWhite
                TabOrder = 1
                ExplicitWidth = 466
                Width = 687
              end
              object dbedtFC_VALOR_TROCO: TcxDBCurrencyEdit
                Left = 1
                Top = 304
                Align = alTop
                DataBinding.DataField = 'FC_VALOR_TROCO'
                DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taRightJustify
                Properties.DisplayFormat = ',0.00'
                Properties.EditFormat = ',0.00'
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -45
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TextColor = clRed
                Style.TextStyle = [fsBold]
                Style.IsFontAssigned = True
                StyleDisabled.Color = clBlack
                StyleDisabled.TextColor = clWhite
                TabOrder = 2
                ExplicitWidth = 466
                Width = 687
              end
            end
            object btnIncluir: TBitBtn
              AlignWithMargins = True
              Left = 351
              Top = 771
              Width = 342
              Height = 79
              Align = alLeft
              Caption = 'Sem Troco'
              Font.Charset = ANSI_CHARSET
              Font.Color = clNavy
              Font.Height = -32
              Font.Name = 'Arial Narrow'
              Font.Style = [fsBold]
              Layout = blGlyphTop
              NumGlyphs = 2
              ParentFont = False
              Spacing = 0
              TabOrder = 5
              WordWrap = True
              OnClick = btnIncluirClick
              ExplicitTop = 711
              ExplicitHeight = 123
            end
            object btnIncluir1: TBitBtn
              AlignWithMargins = True
              Left = 3
              Top = 771
              Width = 342
              Height = 79
              Align = alLeft
              Caption = 'Confirmar'
              Font.Charset = ANSI_CHARSET
              Font.Color = clNavy
              Font.Height = -32
              Font.Name = 'Arial Narrow'
              Font.Style = [fsBold]
              Layout = blGlyphTop
              NumGlyphs = 2
              ParentFont = False
              Spacing = 0
              TabOrder = 6
              OnClick = btnIncluirClick
              ExplicitTop = 711
              ExplicitHeight = 123
            end
          end
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 703
            Height = 44
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 1
            object lblTitulo: TLabel
              Left = 0
              Top = 0
              Width = 703
              Height = 37
              Align = alTop
              Alignment = taCenter
              Caption = 'Troco para quanto?'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -32
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              Transparent = True
              ExplicitWidth = 298
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    EnterAsTab = False
    Left = 16
    Top = 599
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 599
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 32
    Top = 608
    PixelsPerInch = 96
  end
end
