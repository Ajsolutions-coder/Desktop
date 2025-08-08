inherited frmSuprimentoSangria: TfrmSuprimentoSangria
  Caption = 'Manuten'#231#227'o de Valores'
  ClientHeight = 311
  ClientWidth = 726
  ExplicitWidth = 732
  ExplicitHeight = 340
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 265
    Width = 726
    ExplicitTop = 265
    ExplicitWidth = 726
    object lbl7: TLabel [0]
      Left = 82
      Top = 15
      Width = 76
      Height = 16
      Anchors = [akTop, akRight]
      Caption = 'Menu Fiscal'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
    end
    object lbl6: TLabel [1]
      Left = 12
      Top = 15
      Width = 64
      Height = 16
      Anchors = [akTop, akRight]
      Caption = '[Ctrl+F12]:'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
    end
    inherited btnFechar: TBitBtn
      Left = 594
      ExplicitLeft = 594
    end
    inherited btnConfirmar: TBitBtn
      Left = 593
      ExplicitLeft = 593
    end
    inherited btnCancelar: TBitBtn
      Left = 467
      ExplicitLeft = 467
    end
  end
  inherited pnlDados: TPanel
    Width = 726
    Height = 265
    ExplicitWidth = 726
    ExplicitHeight = 265
    inherited pgcManutencao: TPageControl
      Width = 722
      Height = 261
      ActivePage = nil
      ExplicitWidth = 722
      ExplicitHeight = 261
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 714
        ExplicitHeight = 179
        inherited pnlDadosPrincipais: TPanel
          Width = 714
          Height = 251
          ExplicitWidth = 714
          ExplicitHeight = 179
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 710
            Height = 62
            Align = alTop
            TabOrder = 0
            object lblDescricao: TLabel
              Left = 1
              Top = 1
              Width = 435
              Height = 45
              Align = alClient
              Alignment = taCenter
              Caption = 'Tipo Totalizador N'#227'o Fiscal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -37
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
              WordWrap = True
            end
          end
          object pnlValor: TPanel
            Left = 2
            Top = 64
            Width = 710
            Height = 113
            Align = alTop
            TabOrder = 1
            object lbl1: TLabel
              Left = 10
              Top = 3
              Width = 149
              Height = 35
              Caption = 'Tipo Moeda'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -29
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 464
              Top = 3
              Width = 108
              Height = 35
              Caption = 'Valor R$'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -29
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtValor: TcxCalcEdit
              Left = 464
              Top = 41
              EditValue = '0'
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.ButtonGlyph.Data = {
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
              Properties.DisplayFormat = ',0.00;(-,0.00)'
              Properties.Precision = 15
              Properties.UseLeftAlignmentOnEditing = False
              Properties.UseThousandSeparator = True
              Style.BorderColor = clYellow
              Style.Color = clWhite
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWhite
              Style.Font.Height = -48
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlack
              Style.ButtonTransparency = ebtNone
              Style.IsFontAssigned = True
              TabOrder = 1
              OnExit = edtValorExit
              Width = 236
            end
            object cbbMoeda: TcxLookupComboBox
              Left = 10
              Top = 41
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'ECFF_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'ECFF_DESCRICAO'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListOptions.SyncMode = True
              Properties.ListSource = DMCupomFiscal.dsPESQUISA_FORMA_PGTO
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clDefault
              Style.Font.Height = -48
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 448
            end
          end
          object pnlDescricao: TPanel
            Left = 2
            Top = 177
            Width = 710
            Height = 72
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 2
            ExplicitLeft = 12
            ExplicitTop = 145
            object grpDescricao: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 696
              Height = 58
              Align = alClient
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitLeft = 264
              ExplicitTop = -16
              ExplicitWidth = 185
              ExplicitHeight = 105
              object edtDescricao: TEdit
                Left = 10
                Top = 25
                Width = 676
                Height = 24
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
