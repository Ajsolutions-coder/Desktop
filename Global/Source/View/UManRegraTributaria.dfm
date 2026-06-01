inherited FrmManRegraTributaria: TFrmManRegraTributaria
  Caption = 'Manuten'#231#227'o Regra Tribut'#225'ria'
  ClientHeight = 686
  ClientWidth = 993
  ExplicitWidth = 1009
  ExplicitHeight = 725
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 626
    Width = 993
    ExplicitTop = 626
    ExplicitWidth = 993
    inherited btnCancelar: TcxButton
      Left = 688
      LookAndFeel.SkinName = ''
      ExplicitLeft = 688
    end
    inherited btnConfirmar: TcxButton
      Left = 789
      LookAndFeel.SkinName = ''
      ExplicitLeft = 789
    end
    inherited btnFechar: TcxButton
      Left = 890
      LookAndFeel.SkinName = ''
      ExplicitLeft = 890
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 993
    Height = 626
    ExplicitWidth = 993
    ExplicitHeight = 626
    inherited pgcManutencao: TPageControl
      Width = 989
      Height = 622
      ExplicitWidth = 989
      ExplicitHeight = 622
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 981
        ExplicitHeight = 594
        inherited pnlDadosPrincipais: TPanel
          Width = 981
          Height = 594
          ExplicitWidth = 981
          ExplicitHeight = 594
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 977
            Height = 52
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlCabecalho'
            ParentColor = True
            ShowCaption = False
            TabOrder = 0
            DesignSize = (
              977
              52)
            object Label1: TLabel
              Left = 10
              Top = 8
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblDescricao: TLabel
              Left = 219
              Top = 8
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedtRTB_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblStatus: TLabel
              Left = 111
              Top = 8
              Width = 31
              Height = 13
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtRTB_DESCRICAO: TcxDBTextEdit
              Left = 219
              Top = 24
              Anchors = [akLeft, akTop, akRight]
              DataBinding.DataField = 'RTB_DESCRICAO'
              DataBinding.DataSource = dsTB_REGRA_TRIBUTARIA
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 2
              Width = 750
            end
            object pnlFiltrosRegras: TPanel
              Left = 111
              Top = 0
              Width = 866
              Height = 52
              Align = alRight
              BevelOuter = bvNone
              Caption = 'pnlFiltrosRegras'
              ShowCaption = False
              TabOrder = 3
              DesignSize = (
                866
                52)
              object lbl1: TLabel
                Left = 0
                Top = 8
                Width = 13
                Height = 13
                Caption = 'UF'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label30: TLabel
                Left = 49
                Top = 8
                Width = 42
                Height = 13
                Caption = 'Nat. Op.'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label36: TLabel
                Left = 178
                Top = 8
                Width = 158
                Height = 13
                Caption = 'Descri'#231#227'o Natureza de Opera'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label37: TLabel
                Left = 560
                Top = 8
                Width = 111
                Height = 13
                Caption = 'Regime do Destinat'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbRTB_ESTADO: TcxDBLookupComboBox
                Left = 0
                Top = 24
                DataBinding.DataField = 'RTB_ESTADO'
                DataBinding.DataSource = dsTB_REGRA_TRIBUTARIA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.KeyFieldNames = 'EST_ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'EST_SIGLA'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = DMEstado.dsPESQUISA_ESTADO
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.HotTrack = False
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 43
              end
              object dbedtRTB_NATUREZA_OPERACAO: TJvDBComboEdit
                Left = 49
                Top = 24
                Width = 76
                Height = 21
                DataField = 'RTB_NATUREZA_OPERACAO'
                DataSource = dsTB_REGRA_TRIBUTARIA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000120B0000120B00000000000000000000FF00FF314B62
                  AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
                  325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
                  106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
                  379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
                  00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
                  9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
                  A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
                  FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
                  DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
                  FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
                  D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
                  F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
                  C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
                  FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
                  DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
                  B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
                  FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
                  D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
                  C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
                  BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
                  F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
                  A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
                  E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
                  6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
                  9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                TabOrder = 1
                OnButtonClick = dbedtRTB_NATUREZA_OPERACAOButtonClick
                OnExit = dbedtRTB_NATUREZA_OPERACAOExit
              end
              object dbcbbRTB_NATUREZA_OPERACAO: TcxDBLookupComboBox
                Left = 178
                Top = 24
                DataBinding.DataField = 'RTB_NATUREZA_OPERACAO'
                DataBinding.DataSource = dsTB_REGRA_TRIBUTARIA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.KeyFieldNames = 'NOP_ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'NOP_DESCRICAO'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListOptions.SyncMode = True
                Properties.ListSource = DMNaturezaOperacao.dsPESQUISA_NAT_OP
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.HotTrack = False
                Style.IsFontAssigned = True
                TabOrder = 2
                Width = 376
              end
              object dbcbbRTB_REGIME_DEST: TJvDBComboBox
                Left = 560
                Top = 24
                Width = 295
                Height = 21
                Style = csOwnerDrawVariable
                DataField = 'RTB_REGIME_DEST'
                DataSource = dsTB_REGRA_TRIBUTARIA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '2'
                Font.Style = []
                Anchors = [akLeft, akTop, akRight]
                ItemHeight = 15
                Items.Strings = (
                  'TODOS'
                  'CONSUMIDOR FINAL'
                  'SIMPLES NACIONAL'
                  'MICRO EMPREENDEDOR'
                  'IND'#218'STRIA'
                  'PRODUTOR RURAL'
                  'ORG'#195'O UNI'#195'O'
                  'ORG'#195'O ESTADUAL'
                  'ORG'#195'O DF'
                  'ORG'#195'O MUNICIPAL'
                  'ZONA FRANCA')
                ParentFont = False
                TabOrder = 3
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'T'
                  'C'
                  'S'
                  'M'
                  'I'
                  'P'
                  'ON'
                  'OE'
                  'OD'
                  'OM'
                  'ZF')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object btnIncluirNat: TcxButton
                Left = 127
                Top = 24
                Width = 23
                Height = 21
                LookAndFeel.NativeStyle = True
                LookAndFeel.SkinName = ''
                OptionsImage.ImageIndex = 42
                OptionsImage.Images = DMBase.ilOpcoes
                SpeedButtonOptions.CanBeFocused = False
                TabOrder = 4
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                OnClick = btnIncluirNatClick
              end
              object btnAlterarNat: TcxButton
                Left = 151
                Top = 24
                Width = 23
                Height = 21
                LookAndFeel.NativeStyle = True
                LookAndFeel.SkinName = ''
                OptionsImage.ImageIndex = 30
                OptionsImage.Images = DMBase.ilOpcoes
                SpeedButtonOptions.CanBeFocused = False
                TabOrder = 5
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                OnClick = btnAlterarNatClick
              end
            end
            object dbedtRTB_ID: TcxDBTextEdit
              Left = 10
              Top = 24
              DataBinding.DataField = 'RTB_ID'
              DataBinding.DataSource = dsTB_REGRA_TRIBUTARIA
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
              Width = 96
            end
            object dbcbbRTB_STATUS: TJvDBComboBox
              Left = 111
              Top = 24
              Width = 103
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'RTB_STATUS'
              DataSource = dsTB_REGRA_TRIBUTARIA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ATIVO'
                'INATIVO')
              ParentFont = False
              TabOrder = 1
              Values.Strings = (
                'A'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object pgcTrib: TPageControl
            Left = 2
            Top = 54
            Width = 977
            Height = 538
            ActivePage = tsTributacaoPadrao
            Align = alClient
            TabOrder = 1
            OnChange = pgcTribChange
            object tsTributacaoPadrao: TTabSheet
              Caption = 'Tributa'#231#227'o Padr'#227'o'
              object pnlTRibPadrao: TPanel
                Left = 0
                Top = 0
                Width = 969
                Height = 510
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlTRibPadrao'
                ParentColor = True
                ShowCaption = False
                TabOrder = 0
                object GroupBox1: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 5
                  Width = 959
                  Height = 211
                  Align = alClient
                  Caption = 'Classifica'#231#227'o Tribut'#225'ria'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  object mmoDescricaoClassTrib: TcxMemo
                    AlignWithMargins = True
                    Left = 5
                    Top = 59
                    Align = alClient
                    Properties.ReadOnly = True
                    Properties.ScrollBars = ssVertical
                    TabOrder = 1
                    Height = 147
                    Width = 949
                  end
                  object pnlCST: TPanel
                    Left = 2
                    Top = 15
                    Width = 955
                    Height = 41
                    Align = alTop
                    BevelOuter = bvNone
                    Caption = 'pnlCST'
                    ShowCaption = False
                    TabOrder = 0
                    DesignSize = (
                      955
                      41)
                    object Label8: TLabel
                      Left = 8
                      Top = 2
                      Width = 50
                      Height = 13
                      Anchors = [akTop, akRight]
                      Caption = 'CClassTrib'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label189: TLabel
                      Left = 108
                      Top = 2
                      Width = 19
                      Height = 13
                      Caption = 'CST'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label190: TLabel
                      Left = 181
                      Top = 2
                      Width = 139
                      Height = 13
                      Caption = 'Descri'#231#227'o Situa'#231#227'o Tribut'#225'ria'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object dbedtRTB_CLASS_TRIB: TJvDBComboEdit
                      Left = 8
                      Top = 18
                      Width = 94
                      Height = 21
                      DataField = 'RTB_CLASS_TRIB'
                      DataSource = dsTB_REGRA_TRIBUTARIA
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      Glyph.Data = {
                        36060000424D3606000000000000360000002800000020000000100000000100
                        18000000000000060000120B0000120B00000000000000000000FF00FF314B62
                        AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
                        325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
                        106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
                        379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
                        00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
                        9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
                        A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
                        FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
                        DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
                        FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
                        D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
                        F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
                        C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
                        FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
                        DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
                        B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
                        FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
                        D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
                        C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
                        BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
                        F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
                        A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
                        E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
                        6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
                        9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
                      Anchors = [akTop, akRight]
                      NumGlyphs = 2
                      ParentFont = False
                      TabOrder = 0
                      OnButtonClick = dbedtRTB_CLASS_TRIBButtonClick
                      OnExit = dbedtRTB_CLASS_TRIBExit
                    end
                    object edtCSTDescricao: TcxTextEdit
                      Left = 181
                      Top = 18
                      AutoSize = False
                      Enabled = False
                      ParentFont = False
                      Properties.AutoSelect = False
                      Properties.HideSelection = False
                      StyleDisabled.Color = clWindow
                      StyleDisabled.TextColor = clBackground
                      TabOrder = 1
                      Height = 21
                      Width = 756
                    end
                    object dbedtRTB_CST_CBS_IBS: TcxDBTextEdit
                      Left = 108
                      Top = 18
                      Anchors = [akLeft, akTop, akRight]
                      DataBinding.DataField = 'RTB_CST_CBS_IBS'
                      DataBinding.DataSource = dsTB_REGRA_TRIBUTARIA
                      Enabled = False
                      Properties.Alignment.Horz = taCenter
                      Properties.CharCase = ecUpperCase
                      Properties.ReadOnly = False
                      StyleDisabled.Color = clWhite
                      StyleDisabled.TextColor = clBlack
                      TabOrder = 2
                      Width = 68
                    end
                  end
                end
                object pnlNormal: TPanel
                  Left = 2
                  Top = 219
                  Width = 965
                  Height = 73
                  Align = alBottom
                  BevelOuter = bvNone
                  Caption = 'pnlNormal'
                  ParentColor = True
                  ShowCaption = False
                  TabOrder = 1
                  object pnlCBSIBS: TPanel
                    Left = 0
                    Top = 0
                    Width = 965
                    Height = 73
                    Align = alTop
                    BevelOuter = bvNone
                    Caption = 'pnlCBSIBS'
                    ShowCaption = False
                    TabOrder = 0
                    object grpMonofasico: TGroupBox
                      AlignWithMargins = True
                      Left = 324
                      Top = 0
                      Width = 315
                      Height = 70
                      Margins.Top = 0
                      Align = alLeft
                      Caption = 'IBS Estadual'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 0
                      object Label131: TLabel
                        Left = 10
                        Top = 18
                        Width = 38
                        Height = 13
                        Caption = 'IBS (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label137: TLabel
                        Left = 210
                        Top = 18
                        Width = 77
                        Height = 13
                        Caption = 'Diferimento (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label138: TLabel
                        Left = 110
                        Top = 18
                        Width = 64
                        Height = 13
                        Caption = 'Redu'#231#227'o (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object dbedtRTB_IBS_UF_ALIQ: TJvDBCalcEdit
                        Left = 10
                        Top = 34
                        Width = 94
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 0
                        DecimalPlacesAlwaysShown = True
                        DataField = 'RTB_IBS_UF_ALIQ'
                        DataSource = dsTB_REGRA_TRIBUTARIA
                      end
                      object dbedtRTB_IBS_UF_DIF: TJvDBCalcEdit
                        Left = 210
                        Top = 34
                        Width = 94
                        Height = 21
                        Hint = 'Percentual diferimento CST 51'
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 2
                        DecimalPlacesAlwaysShown = True
                        DataField = 'RTB_IBS_UF_DIF'
                        DataSource = dsTB_REGRA_TRIBUTARIA
                      end
                      object dbedtRTB_IBS_UF_RED: TJvDBCalcEdit
                        Left = 110
                        Top = 34
                        Width = 94
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 1
                        DecimalPlacesAlwaysShown = True
                        DataField = 'RTB_IBS_UF_RED'
                        DataSource = dsTB_REGRA_TRIBUTARIA
                      end
                    end
                    object GroupBox2: TGroupBox
                      AlignWithMargins = True
                      Left = 645
                      Top = 0
                      Width = 315
                      Height = 70
                      Margins.Top = 0
                      Align = alLeft
                      Caption = 'IBS Municipal'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 1
                      object Label3: TLabel
                        Left = 10
                        Top = 18
                        Width = 38
                        Height = 13
                        Caption = 'IBS (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label6: TLabel
                        Left = 210
                        Top = 18
                        Width = 77
                        Height = 13
                        Caption = 'Diferimento (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label9: TLabel
                        Left = 110
                        Top = 18
                        Width = 64
                        Height = 13
                        Caption = 'Redu'#231#227'o (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object dbedtRTB_IBS_MUN_ALIQ: TJvDBCalcEdit
                        Left = 10
                        Top = 34
                        Width = 94
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 0
                        DecimalPlacesAlwaysShown = True
                        DataField = 'RTB_IBS_MUN_ALIQ'
                        DataSource = dsTB_REGRA_TRIBUTARIA
                      end
                      object dbedtRTB_IBS_MUN_DIF: TJvDBCalcEdit
                        Left = 210
                        Top = 34
                        Width = 94
                        Height = 21
                        Hint = 'Percentual diferimento CST 51'
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 2
                        DecimalPlacesAlwaysShown = True
                        DataField = 'RTB_IBS_MUN_DIF'
                        DataSource = dsTB_REGRA_TRIBUTARIA
                      end
                      object dbedtRTB_IBS_MUN_RED: TJvDBCalcEdit
                        Left = 110
                        Top = 34
                        Width = 94
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 1
                        DecimalPlacesAlwaysShown = True
                        DataField = 'RTB_IBS_MUN_RED'
                        DataSource = dsTB_REGRA_TRIBUTARIA
                      end
                    end
                    object GroupBox8: TGroupBox
                      AlignWithMargins = True
                      Left = 3
                      Top = 0
                      Width = 315
                      Height = 70
                      Margins.Top = 0
                      Align = alLeft
                      Caption = 'CBS'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 2
                      object Label7: TLabel
                        Left = 10
                        Top = 18
                        Width = 41
                        Height = 13
                        Caption = 'CBS (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label13: TLabel
                        Left = 210
                        Top = 18
                        Width = 77
                        Height = 13
                        Caption = 'Diferimento (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label28: TLabel
                        Left = 110
                        Top = 18
                        Width = 64
                        Height = 13
                        Caption = 'Redu'#231#227'o (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object dbedtRTB_CBS_ALIQ: TJvDBCalcEdit
                        Left = 10
                        Top = 34
                        Width = 94
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 0
                        DecimalPlacesAlwaysShown = True
                        DataField = 'RTB_CBS_ALIQ'
                        DataSource = dsTB_REGRA_TRIBUTARIA
                      end
                      object dbedtRTB_CBS_DIF: TJvDBCalcEdit
                        Left = 210
                        Top = 34
                        Width = 94
                        Height = 21
                        Hint = 'Percentual diferimento CST 51'
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 2
                        DecimalPlacesAlwaysShown = True
                        DataField = 'RTB_CBS_DIF'
                        DataSource = dsTB_REGRA_TRIBUTARIA
                      end
                      object dbedtRTB_CBS_RED: TJvDBCalcEdit
                        Left = 110
                        Top = 34
                        Width = 94
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 1
                        DecimalPlacesAlwaysShown = True
                        DataField = 'RTB_CBS_RED'
                        DataSource = dsTB_REGRA_TRIBUTARIA
                      end
                    end
                  end
                end
                object pnlMonofasico: TPanel
                  Left = 2
                  Top = 436
                  Width = 965
                  Height = 72
                  Align = alBottom
                  BevelOuter = bvNone
                  Caption = 'pnlMonofasico'
                  ShowCaption = False
                  TabOrder = 2
                  object GroupBox3: TGroupBox
                    AlignWithMargins = True
                    Left = 423
                    Top = 0
                    Width = 414
                    Height = 69
                    Margins.Top = 0
                    Align = alLeft
                    Caption = 'IBS Monof'#225'sico'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 0
                    object Label11: TLabel
                      Left = 10
                      Top = 18
                      Width = 38
                      Height = 13
                      Caption = 'IBS (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object Label12: TLabel
                      Left = 310
                      Top = 18
                      Width = 77
                      Height = 13
                      Caption = 'Diferimento (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object Label14: TLabel
                      Left = 110
                      Top = 18
                      Width = 68
                      Height = 13
                      Caption = 'Reten'#231#227'o (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object Label15: TLabel
                      Left = 210
                      Top = 18
                      Width = 53
                      Height = 13
                      Caption = 'Retido (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object dbedtRTB_MONO_IBS_ALIQ: TJvDBCalcEdit
                      Left = 10
                      Top = 34
                      Width = 94
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      DecimalPlacesAlwaysShown = True
                      DataField = 'RTB_MONO_IBS_ALIQ'
                      DataSource = dsTB_REGRA_TRIBUTARIA
                    end
                    object dbedtRTB_MONO_IBS_DIF: TJvDBCalcEdit
                      Left = 310
                      Top = 34
                      Width = 94
                      Height = 21
                      Hint = 'Percentual diferimento CST 51'
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 3
                      DecimalPlacesAlwaysShown = True
                      DataField = 'RTB_MONO_IBS_DIF'
                      DataSource = dsTB_REGRA_TRIBUTARIA
                    end
                    object dbedtRTB_MONO_IBS_RETEN: TJvDBCalcEdit
                      Left = 110
                      Top = 34
                      Width = 94
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 1
                      DecimalPlacesAlwaysShown = True
                      DataField = 'RTB_MONO_IBS_RETEN'
                      DataSource = dsTB_REGRA_TRIBUTARIA
                    end
                    object dbedtRTB_MONO_IBS_RET: TJvDBCalcEdit
                      Left = 210
                      Top = 34
                      Width = 94
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 2
                      DecimalPlacesAlwaysShown = True
                      DataField = 'RTB_MONO_IBS_RET'
                      DataSource = dsTB_REGRA_TRIBUTARIA
                    end
                  end
                  object GroupBox6: TGroupBox
                    AlignWithMargins = True
                    Left = 3
                    Top = 0
                    Width = 414
                    Height = 69
                    Margins.Top = 0
                    Align = alLeft
                    Caption = 'CBS Monof'#225'sico'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 1
                    object Label18: TLabel
                      Left = 10
                      Top = 18
                      Width = 41
                      Height = 13
                      Caption = 'CBS (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object Label19: TLabel
                      Left = 310
                      Top = 18
                      Width = 77
                      Height = 13
                      Caption = 'Diferimento (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object Label21: TLabel
                      Left = 110
                      Top = 18
                      Width = 68
                      Height = 13
                      Caption = 'Reten'#231#227'o (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object Label22: TLabel
                      Left = 210
                      Top = 18
                      Width = 53
                      Height = 13
                      Caption = 'Retido (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object dbedtRTB_MONO_CBS_ALIQ: TJvDBCalcEdit
                      Left = 10
                      Top = 34
                      Width = 94
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      DecimalPlacesAlwaysShown = True
                      DataField = 'RTB_MONO_CBS_ALIQ'
                      DataSource = dsTB_REGRA_TRIBUTARIA
                    end
                    object dbedtRTB_MONO_IBS_DIF1: TJvDBCalcEdit
                      Left = 310
                      Top = 34
                      Width = 94
                      Height = 21
                      Hint = 'Percentual diferimento CST 51'
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 3
                      DecimalPlacesAlwaysShown = True
                      DataField = 'RTB_MONO_IBS_DIF'
                      DataSource = dsTB_REGRA_TRIBUTARIA
                    end
                    object dbedtRTB_MONO_CBS_RETEN: TJvDBCalcEdit
                      Left = 110
                      Top = 34
                      Width = 94
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 1
                      DecimalPlacesAlwaysShown = True
                      DataField = 'RTB_MONO_CBS_RETEN'
                      DataSource = dsTB_REGRA_TRIBUTARIA
                    end
                    object dbedtRTB_MONO_CBS_RET: TJvDBCalcEdit
                      Left = 210
                      Top = 34
                      Width = 94
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 2
                      DecimalPlacesAlwaysShown = True
                      DataField = 'RTB_MONO_CBS_RET'
                      DataSource = dsTB_REGRA_TRIBUTARIA
                    end
                  end
                end
                object grpCredPresumido: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 292
                  Width = 959
                  Height = 69
                  Margins.Top = 0
                  Align = alBottom
                  Caption = ' Cr'#233'dito Presumido'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 3
                  DesignSize = (
                    959
                    69)
                  object Label20: TLabel
                    Left = 853
                    Top = 20
                    Width = 41
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'CBS (%)'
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
                    Left = 10
                    Top = 20
                    Width = 123
                    Height = 13
                    Caption = 'C'#243'digo Cr'#233'dito Presumido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label24: TLabel
                    Left = 753
                    Top = 20
                    Width = 38
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'IBS (%)'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object dbedtRTB_CBS_CPRES_ALIQ: TJvDBCalcEdit
                    Left = 853
                    Top = 36
                    Width = 94
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Anchors = [akTop, akRight]
                    ParentFont = False
                    TabOrder = 3
                    DecimalPlacesAlwaysShown = True
                    DataField = 'RTB_CBS_CPRES_ALIQ'
                    DataSource = dsTB_REGRA_TRIBUTARIA
                  end
                  object dbedtRTB_CPRES_COD: TJvDBComboEdit
                    Left = 10
                    Top = 36
                    Width = 66
                    Height = 21
                    DataField = 'RTB_CPRES_COD'
                    DataSource = dsTB_REGRA_TRIBUTARIA
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Glyph.Data = {
                      36060000424D3606000000000000360000002800000020000000100000000100
                      18000000000000060000120B0000120B00000000000000000000FF00FF314B62
                      AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
                      325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
                      106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
                      379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
                      00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
                      9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
                      A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
                      FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
                      DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
                      FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
                      D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
                      F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
                      C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
                      FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
                      DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
                      B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
                      FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
                      D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
                      C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
                      BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
                      F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
                      A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
                      E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
                      6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
                      9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 0
                    OnButtonClick = dbedtRTB_CPRES_CODButtonClick
                    OnExit = dbedtRTB_CPRES_CODExit
                  end
                  object dbcbbRTB_CPRES_COD: TcxDBLookupComboBox
                    Left = 79
                    Top = 36
                    Anchors = [akLeft, akTop, akRight]
                    DataBinding.DataField = 'RTB_CPRES_COD'
                    DataBinding.DataSource = dsTB_REGRA_TRIBUTARIA
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.KeyFieldNames = 'CRP_CODIGO'
                    Properties.ListColumns = <
                      item
                        FieldName = 'CRP_DESCRICAO'
                      end>
                    Properties.ListOptions.ShowHeader = False
                    Properties.ListOptions.SyncMode = True
                    Properties.ListSource = DMCredPresumido.dsPESQUISAR_CRED_PRESUMIDO
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.HotTrack = False
                    Style.IsFontAssigned = True
                    TabOrder = 1
                    Width = 668
                  end
                  object dbedtRTB_IBS_CPRES_ALIQ: TJvDBCalcEdit
                    Left = 753
                    Top = 36
                    Width = 94
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Anchors = [akTop, akRight]
                    ParentFont = False
                    TabOrder = 2
                    DecimalPlacesAlwaysShown = True
                    DataField = 'RTB_IBS_CPRES_ALIQ'
                    DataSource = dsTB_REGRA_TRIBUTARIA
                  end
                end
                object grpTribRegular: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 364
                  Width = 959
                  Height = 69
                  Margins.Top = 0
                  Align = alBottom
                  Caption = 'Tributa'#231#227'o Regular'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 4
                  DesignSize = (
                    959
                    69)
                  object Label10: TLabel
                    Left = 1008
                    Top = 20
                    Width = 41
                    Height = 13
                    Anchors = [akTop]
                    Caption = 'CBS (%)'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    ExplicitLeft = 652
                  end
                  object Label27: TLabel
                    Left = 1142
                    Top = 20
                    Width = 82
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'IBS Estadual (%)'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    ExplicitLeft = 752
                  end
                  object Label29: TLabel
                    Left = 1134
                    Top = 20
                    Width = 84
                    Height = 13
                    Anchors = [akTop]
                    Caption = 'IBS Municipal (%)'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    ExplicitLeft = 852
                  end
                  object Label2: TLabel
                    Left = 10
                    Top = 20
                    Width = 50
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'CClassTrib'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label4: TLabel
                    Left = 110
                    Top = 20
                    Width = 19
                    Height = 13
                    Caption = 'CST'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label5: TLabel
                    Left = 183
                    Top = 20
                    Width = 139
                    Height = 13
                    Caption = 'Descri'#231#227'o Situa'#231#227'o Tribut'#225'ria'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtRTB_REG_CBS_ALIQ: TJvDBCalcEdit
                    Left = 999
                    Top = 36
                    Width = 94
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Anchors = [akTop]
                    ParentFont = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    DataField = 'RTB_REG_CBS_ALIQ'
                    DataSource = dsTB_REGRA_TRIBUTARIA
                  end
                  object dbedtRTB_REG_IBS_UF_ALIQ: TJvDBCalcEdit
                    Left = 1066
                    Top = 36
                    Width = 94
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Anchors = [akTop]
                    ParentFont = False
                    TabOrder = 1
                    DecimalPlacesAlwaysShown = True
                    DataField = 'RTB_REG_IBS_UF_ALIQ'
                    DataSource = dsTB_REGRA_TRIBUTARIA
                  end
                  object dbedtRTB_REG_IBS_UF_ALIQ1: TJvDBCalcEdit
                    Left = 1132
                    Top = 36
                    Width = 94
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Anchors = [akTop]
                    ParentFont = False
                    TabOrder = 2
                    DecimalPlacesAlwaysShown = True
                    DataField = 'RTB_REG_IBS_UF_ALIQ'
                    DataSource = dsTB_REGRA_TRIBUTARIA
                  end
                  object dbedtRTB_REG_CLASS_TRIB: TJvDBComboEdit
                    Left = 10
                    Top = 36
                    Width = 94
                    Height = 21
                    DataField = 'RTB_REG_CLASS_TRIB'
                    DataSource = dsTB_REGRA_TRIBUTARIA
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36060000424D3606000000000000360000002800000020000000100000000100
                      18000000000000060000120B0000120B00000000000000000000FF00FF314B62
                      AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
                      325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
                      106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
                      379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
                      00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
                      9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
                      A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
                      FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
                      DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
                      FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
                      D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
                      F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
                      C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
                      FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
                      DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
                      B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
                      FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
                      D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
                      C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
                      BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
                      F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
                      A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
                      E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
                      6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
                      9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
                    Anchors = [akTop, akRight]
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 3
                    OnButtonClick = dbedtRTB_REG_CLASS_TRIBButtonClick
                    OnExit = dbedtRTB_REG_CLASS_TRIBExit
                  end
                  object edtRegCST: TcxTextEdit
                    Left = 183
                    Top = 36
                    AutoSize = False
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 4
                    Height = 21
                    Width = 756
                  end
                  object dbedtRTB_REG_CST: TcxDBTextEdit
                    Left = 110
                    Top = 36
                    Anchors = [akLeft, akTop, akRight]
                    DataBinding.DataField = 'RTB_REG_CST'
                    DataBinding.DataSource = dsTB_REGRA_TRIBUTARIA
                    Enabled = False
                    Properties.Alignment.Horz = taCenter
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    StyleDisabled.Color = clWhite
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 5
                    Width = 68
                  end
                end
              end
            end
            object tsRegEspecificas: TTabSheet
              Caption = 'Regras Espec'#237'ficas'
              ImageIndex = 1
              object cxgrdRegras: TcxGrid
                Left = 0
                Top = 0
                Width = 969
                Height = 473
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxgrdbtblvw4: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = dsLISTA_REGRAS_ESPECIFICAS
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'PRDG_GRADE'
                    end>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.Visible = True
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
                  object cxgrdbtblvw4RTB_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_ID'
                    DataBinding.IsNullValueType = True
                  end
                  object cxgrdbtblvw4RTB_ESTADO: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_ESTADO'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object cxgrdbtblvw4EST_NOME: TcxGridDBColumn
                    DataBinding.FieldName = 'EST_NOME'
                    DataBinding.IsNullValueType = True
                    Visible = False
                    Width = 238
                  end
                  object cxgrdbtblvw4EST_SIGLA: TcxGridDBColumn
                    DataBinding.FieldName = 'EST_SIGLA'
                    DataBinding.IsNullValueType = True
                    Width = 48
                  end
                  object cxgrdbtblvw4RTB_NATUREZA_OPERACAO: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_NATUREZA_OPERACAO'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object cxgrdbtblvw4NOP_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'NOP_DESCRICAO'
                    DataBinding.IsNullValueType = True
                    Width = 223
                  end
                  object cxgrdbtblvw4RTB_CST_CBS_IBS: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_CST_CBS_IBS'
                    DataBinding.IsNullValueType = True
                    Width = 85
                  end
                  object cxgrdbtblvw4RTB_CLASS_TRIB: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_CLASS_TRIB'
                    DataBinding.IsNullValueType = True
                    Width = 112
                  end
                  object cxgrdbtblvw4RTB_CBS_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_CBS_ALIQ'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_IBS_UF_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IBS_UF_ALIQ'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                    Width = 104
                  end
                  object cxgrdbtblvw4RTB_IBS_MUN_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IBS_MUN_ALIQ'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_IBS_UF_DIF: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IBS_UF_DIF'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_IBS_UF_RED: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IBS_UF_RED'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_IBS_UF_DESON: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IBS_UF_DESON'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_IBS_MUN_DIF: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IBS_MUN_DIF'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_IBS_MUN_RED: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IBS_MUN_RED'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_IBS_MUN_DESON: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IBS_MUN_DESON'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_IBS_CPRES_COD: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IBS_CPRES_COD'
                    DataBinding.IsNullValueType = True
                  end
                  object cxgrdbtblvw4RTB_IBS_CPRES_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IBS_CPRES_ALIQ'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_CBS_DIF: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_CBS_DIF'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_CBS_RED: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_CBS_RED'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_CBS_DESON: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_CBS_DESON'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_CBD_CPRES_COD: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_CBD_CPRES_COD'
                    DataBinding.IsNullValueType = True
                  end
                  object cxgrdbtblvw4RTB_CBS_CPRES_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_CBS_CPRES_ALIQ'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_MONO_CBS_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_MONO_CBS_ALIQ'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_MONO_IBS_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_MONO_IBS_ALIQ'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_MONO_CBS_RETEN: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_MONO_CBS_RETEN'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_MONO_IBS_RETEN: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_MONO_IBS_RETEN'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_MONO_CBS_RET: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_MONO_CBS_RET'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_MONO_IBS_RET: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_MONO_IBS_RET'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_MONO_CBS_DIF: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_MONO_CBS_DIF'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_MONO_IBS_DIF: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_MONO_IBS_DIF'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_REG_CLASS_TRIB: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_REG_CLASS_TRIB'
                    DataBinding.IsNullValueType = True
                  end
                  object cxgrdbtblvw4RTB_REG_CST: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_REG_CST'
                    DataBinding.IsNullValueType = True
                  end
                  object cxgrdbtblvw4RTB_REG_IBS_UF_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_REG_IBS_UF_ALIQ'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_REG_IBS_MUN_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_REG_IBS_MUN_ALIQ'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_REG_CBS_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_REG_CBS_ALIQ'
                    DataBinding.IsNullValueType = True
                    Styles.Content = cxstylCor3
                  end
                  object cxgrdbtblvw4RTB_IS_CST: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IS_CST'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object cxgrdbtblvw4RTB_IS_CLASS_TRIB: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IS_CLASS_TRIB'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object cxgrdbtblvw4RTB_IS_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IS_ALIQ'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object cxgrdbtblvw4RTB_IS_ESP_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_IS_ESP_ALIQ'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object cxgrdbtblvw4RTB_REGRA_TRIBUTARIA: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_REGRA_TRIBUTARIA'
                    DataBinding.IsNullValueType = True
                  end
                  object cxgrdbtblvw4RTB_REGIME_DEST: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_REGIME_DEST'
                    DataBinding.IsNullValueType = True
                  end
                  object cxgrdbtblvw4RTB_ZONA_FRANCA: TcxGridDBColumn
                    DataBinding.FieldName = 'RTB_ZONA_FRANCA'
                    DataBinding.IsNullValueType = True
                  end
                end
                object cxgrdlvl5: TcxGridLevel
                  GridView = cxgrdbtblvw4
                end
              end
              object pnlControleRegras: TPanel
                Left = 0
                Top = 473
                Width = 969
                Height = 37
                Align = alBottom
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnl3'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Padding.Left = 3
                Padding.Right = 3
                Padding.Bottom = 3
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 1
                object btnVisualizarTributo: TcxButton
                  Left = 5
                  Top = 2
                  Width = 124
                  Height = 30
                  Align = alLeft
                  Caption = 'Visualizar [F4]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    424D361200000000000036000000280000003000000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00CCD2E2FFB9BDCFFFD8D1D7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00E7E7E7FFDBDBDBFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00C8D0E1FF285A9FFF2B5899FF626F8DFFABA2AEFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00E5E5E5FF9B9B9BFF979797FF9D9D9DFFC8C8C8FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8D1
                    E3FF285EA5FF5BD3F9FF77DBF4FF26589FFF707B9BFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6
                    E6FF9B9B9BFFADADADFFB0B0B0FF979797FFABABABFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8D2E5FF2963
                    ACFF5BD5FAFF7EE3FAFF45AFF1FF1879DEFF255099FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6E6FF9D9D
                    9DFFAEAEAEFFB2B2B2FFA8A8A8FF9E9E9EFF9A9A9AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D4E7FF2967B4FF5CD5
                    FAFF7FE3FAFF45AFF1FF177FE4FF1F5AADFFC9D4E5FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6E6FF9E9E9EFFAEAE
                    AEFFB2B2B2FFA8A8A8FF9F9F9FFF9B9B9BFFE6E6E6FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D5E9FF296CBAFF5CD5FCFF7FE3
                    FAFF44AFF1FF177FE4FF1F5EB6FFC9D5E9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FF9F9F9FFFAEAEAEFFB2B2
                    B2FFA8A8A8FF9F9F9FFF9C9C9CFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00C9D6EAFF2971C1FF5CD5FCFF7EE3FAFF44AF
                    F1FF177FE4FF1F63BDFFC9D6EAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FFA0A0A0FFAEAEAEFFB2B2B2FFA8A8
                    A8FF9F9F9FFF9D9D9DFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00F7F6F7FFE7E5E6FFE6E5E6FFF4F3F3FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00447DC5FF51C3F4FF7EE3FAFF44AFEFFF177F
                    E4FF1F67C3FFC9D8ECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFF1F1F1FFF1F1F1FFF8F8F8FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00ADADADFFABABABFFB2B2B2FFA8A8A8FF9F9F
                    9FFF9E9E9EFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FDFCFCFFB6B2B6FF6A636CFF483F48FF564950FF534952FF453B45FF5C54
                    5CFFA8A3A8FFF7F7F7FFEFEDF1FFB4C2D5FF2E79C8FF3DA2E9FF1780E4FF1F6C
                    C8FFC9D9EDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FEFEFEFFD5D5D5FFA9A9A9FF929292FF939393FF939393FF909090FFA2A2
                    A2FFCDCDCDFFFAFAFAFFF4F4F4FFCECECEFF9E9E9EFFA6A6A6FF9F9F9FFF9F9F
                    9FFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEE
                    EFFF6C646EFF66574AFFAD9D6FFFFBDCACFFFFE6C4FFFFEECDFFFFF5CCFFC0C8
                    A6FF606263FF483C48FF71647FFF9CA1B6FF91A9BCFF2372CBFF1F70D2FFC9DB
                    F1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5
                    F5FFA8A8A8FF959595FFA4A4A4FFB5B5B5FFB8B8B8FFBABABAFFBABABAFFAEAE
                    AEFF989898FF949494FFA0A0A0FFA9A9A9FFA9A9A9FF9D9D9DFFA0A0A0FFE8E8
                    E8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEEEFFF5D56
                    61FF8E7753FFF2C18FFFFFCFA9FFFFD6B3FFFFE6C9FFFFEDD0FFFFF2D3FFFFF8
                    D8FFFFFCDFFF97ACA6FF453B45FF726374FFC8C1CBFFE0EEFAFFD4E3F5FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5F5FF9E9E
                    9EFF9C9C9CFFB0B0B0FFB4B4B4FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBBBB
                    BBFFBCBCBCFFA8A8A8FF909090FF9B9B9BFFD5D5D5FFF2F2F2FFEDEDEDFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007A737EFF8D73
                    4FFFEAB486FFF5BC91FFF6BD91FFFFD8B6FFFFE8CDFFFFEED2FFFFF3D7FFFFF9
                    E0FFFFFDE9FFFFFEF0FF95AEADFF463C49FFCDC9CDFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AEAEAEFF9B9B
                    9BFFADADADFFB0B0B0FFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                    BCFFBDBDBDFFBEBEBEFFA9A9A9FF909090FFDFDFDFFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9C6CBFF6F5C51FFDAA5
                    74FFEDB489FFE2A97EFFF8BF93FFFFDAB9FFFFE7CDFFFFEED5FFFFF4DAFFFFF9
                    E3FFFFFDEFFFFFFEF7FFFFFEEEFF6B7175FFA5A1A7FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDEFF979797FFA9A9
                    A9FFAEAEAEFFABABABFFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                    BCFFBEBEBEFFBFBFBFFFBEBEBEFF9C9C9CFFCBCBCBFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008F8792FFA07F52FFE1A8
                    7DFFDBA277FFDDA479FFF6BD92FFFFD7B5FFFFE7CEFFFFEDD4FFFFF2DAFFFFF7
                    E1FFFFFAE7FFFFFDEDFFFFFCE7FFCCD6C0FF5D555FFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B7B7B7FF9E9E9EFFABAB
                    ABFFA9A9A9FFAAAAAAFFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                    BCFFBDBDBDFFBEBEBEFFBDBDBDFFB2B2B2FF9F9F9FFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00706471FFC4905DFFDDA4
                    79FFD39A6FFFF8BF94FFFFD0ACFFFFDABCFFFFEBD8FFFFEBD4FFFFEED7FFFFF4
                    DDFFFFF7E1FFFFF8E1FFFFF9DEFFFFFAD7FF5D525FFFF0F0F1FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFA4A4A4FFAAAA
                    AAFFA7A7A7FFB0B0B0FFB4B4B4FFB7B7B7FFBABABAFFBABABAFFBBBBBBFFBCBC
                    BCFFBCBCBCFFBCBCBCFFBCBCBCFFBCBCBCFF969696FFF7F7F7FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007C6A78FFC0895BFFDAA1
                    76FFEFB68BFFDAA176FFE5AC81FFFDC498FFFFDCBDFFFFEFE0FFFFECD5FFFFEE
                    D6FFFFF2DAFFFFF4DAFFFFF3D8FFFFF2CFFF7D7179FFD6D5D8FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFA3A3A3FFA9A9
                    A9FFAEAEAEFFA9A9A9FFACACACFFB2B2B2FFB7B7B7FFBBBBBBFFBABABAFFBABA
                    BAFFBBBBBBFFBBBBBBFFBBBBBBFFBABABAFF9D9D9DFFE7E7E7FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007E7181FFBE8759FFD89F
                    74FFE4AB80FFFFCCA5FFFFE1CBFFFFDBBFFFFFCCA4FFFFDFC3FFFFECDBFFFFE9
                    D1FFFFECD3FFFFEDD3FFFFEDD1FFFFEFCEFF7F767BFFDAD8DBFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA2A2A2FFA8A8
                    A8FFABABABFFB4B4B4FFB8B8B8FFB7B7B7FFB3B3B3FFB8B8B8FFBBBBBBFFBABA
                    BAFFBABABAFFBABABAFFBABABAFFBABABAFF9E9E9EFFE9E9E9FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00827788FFBF8857FFD097
                    6CFFF3BA8FFFFFE1CBFFFFEEE2FFFFF9F5FFFFDABDFFFFCBA3FFFFE6D1FFFFE4
                    CBFFFFE5CBFFFFE7CDFFFFE7CCFFFFECC2FF6A5E6BFFF1F1F2FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFA2A2A2FFA6A6
                    A6FFAFAFAFFFB8B8B8FFBBBBBBFFBEBEBEFFB7B7B7FFB3B3B3FFB9B9B9FFB9B9
                    B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FF999999FFF7F7F7FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A8A0ACFFA68053FFCB92
                    67FFEBB287FFFFD9BBFFFFEADAFFFFF1E7FFFFDEC5FFF1B88DFFFFDBBFFFFFCC
                    A3FFFED3AEFFFFD8B6FFFFDDC0FFD3C594FF796F7CFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0C0FF9F9F9FFFA5A5
                    A5FFADADADFFB6B6B6FFBABABAFFBCBCBCFFB8B8B8FFAFAFAFFFB7B7B7FFB3B3
                    B3FFB5B5B5FFB6B6B6FFB7B7B7FFAEAEAEFFA9A9A9FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDCE0FF8B776FFFBF86
                    56FFD9A075FFFCC398FFFFDCC2FFFFE5D2FFFFCCA5FFFBC297FFFCC398FFECB3
                    88FFF3BA8EFFFFC99EFFFCD1A0FF8C8171FFBCB8BEFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FF9E9E9EFFA2A2
                    A2FFA9A9A9FFB1B1B1FFB7B7B7FFB9B9B9FFB4B4B4FFB1B1B1FFB1B1B1FFADAD
                    ADFFAFAFAFFFB3B3B3FFB3B3B3FF9F9F9FFFD4D4D4FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00ABA4AFFF9D7E
                    5CFFC0885CFFDBA277FFEEB58AFFFBC297FFF6BD92FFEEB58AFFD1986DFFDDA4
                    79FFF1B88DFFF4BE91FFB09F77FF847A89FFFCFDFDFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BFBFBFFF9F9F
                    9FFFA3A3A3FFA9A9A9FFAEAEAEFFB1B1B1FFB0B0B0FFAEAEAEFFA7A7A7FFAAAA
                    AAFFAFAFAFFFB0B0B0FFA5A5A5FFADADADFFFEFEFEFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF9C92
                    9FFFA0825FFFBF8857FFCD9469FFD69D72FFDDA479FFDBA277FFE3AA7FFFEAB1
                    86FFDFAC7BFFAB976FFF857988FFE9E8EBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFFB0B0
                    B0FFA0A0A0FFA2A2A2FFA6A6A6FFA8A8A8FFAAAAAAFFA9A9A9FFABABABFFADAD
                    ADFFABABABFFA4A4A4FFA7A7A7FFF1F1F1FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
                    FAFFB2ABB5FF98867DFFAD875AFFC38C5BFFBC8558FFC28B5DFFCF9967FFBA96
                    68FF958475FF968F9BFFEDECEFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
                    FBFFC1C1C1FFA2A2A2FFA1A1A1FFA3A3A3FFA2A2A2FFA3A3A3FFA6A6A6FFA4A4
                    A4FFA1A1A1FFB3B3B3FFF3F3F3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00E4E0E4FFB7AFBAFF9D91A0FF9F919DFFA1939DFF968B9BFFA69F
                    ABFFD7D3D8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00E8E8E8FFC4C4C4FFACACACFFA6A6A6FFA6A6A6FFA9A9A9FFBBBB
                    BBFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                  OptionsImage.NumGlyphs = 2
                  TabOrder = 0
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnVisualizarTributoClick
                end
                object btnAlterar: TcxButton
                  Left = 253
                  Top = 2
                  Width = 124
                  Height = 30
                  Align = alLeft
                  Caption = 'Alterar [F3]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    424D361200000000000036000000280000003000000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F6FAFFE1DCEBFFD5CC
                    E2FFDDD7E8FFF9F8FBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFEBEBEBFFE2E2
                    E2FFE8E8E8FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F4F7FFA799C3FF7359A0FF7458
                    A1FF795EA3FF9A87BCFFE5E1EFFFFEFDFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F7FFC5C5C5FF9F9F9FFF9E9E
                    9EFFA2A2A2FFBABABAFFEEEEEEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00F8F8F8FFAAA8B2FF7C6C9DFF866AB3FF977B
                    BFFF8D6EB9FF8164B1FF836DB4FFE8E4F2FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00F4F4F4FFB3B3B3FFA0A0A0FFA2A2A2FFA6A6
                    A6FFA4A4A4FFA1A1A1FFABABABFFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FBFBFBFFDEDDDCFFC3C3C3FF939393FF929094FFBAB1
                    CAFFAE99D8FF9277CCFF8067BEFF9B8CCBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00F7F7F7FFC0C0C0FFB0B0B0FFA4A4A4FFA4A4A4FFAFAF
                    AFFFADADADFFA7A7A7FFA3A3A3FFBEBEBEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FAFDFFFFC8D6DEFFBAB9B9FF8C8C8CFF626262FF818182FFCACA
                    CDFFEEECF6FF9A88DBFF836ED4FF7C6BC8FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FDFDFDFFCACACAFFAFAFAFFFA3A3A3FF989898FFA0A0A0FFB2B2
                    B2FFBCBCBCFFAAAAAAFFA5A5A5FFAAAAAAFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00F9FDFFFF83C8F4FF1697F0FF449EE3FF86ACCEFFB1B1B4FFABABAFFF9191
                    94FFBABABEFFA8A6B1FF7D6FD9FF7064D3FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FDFDFDFFCECECEFFA2A2A2FFA9A9A9FFB3B3B3FFACACACFFABABABFFA4A4
                    A4FFAEAEAEFFAAAAAAFFA5A5A5FFA4A4A4FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFD
                    FFFF8CCDF4FF2099EEFF289AF5FF2C9CFCFF3BA3FEFF8EC9FDFFE4EAF4FFAEAE
                    B1FF6C6C6EFF6F6F71FF5D5A8CFF675FDDFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFD
                    FDFFD1D1D1FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7A7FFBABABAFFBABABAFFABAB
                    ABFF9B9B9BFF9B9B9BFF9A9A9AFFA3A3A3FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFDFFFF8BCC
                    F4FF1F99F0FF289AF5FF309DFAFF39A0FEFF41A4FFFF50AFFFFF7DBEEEFFA6A9
                    AEFF5F5F60FF39393AFF3D3D3CFF7472D9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFFD1D1
                    D1FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7A7FFA8A8A8FFACACACFFB2B2B2FFAAAA
                    AAFF979797FF8E8E8EFF8F8F8FFFB0B0B0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008CCDF5FF1F99
                    EFFF289AF5FF319CFAFF399FFEFF42A4FFFF4FAEFEFF59B8FCFF6CC5F8FF6BA9
                    C7FF4B4A4AFF2B2B2BFF5C5C5CFFF7F7FCFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2D2FFA3A3
                    A3FFA4A4A4FFA5A5A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFB2B2B2FFA9A9
                    A9FF929292FF8A8A8AFF9E9E9EFFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008ECEF4FF1E99EEFF279B
                    F5FF309CFAFF389FFEFF43A4FFFF4DADFFFF59B8FAFF64C2F7FF71CCF6FF8DD5
                    F4FF5D7F87FF797978FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2D2FFA3A3A3FFA4A4
                    A4FFA5A5A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFADADADFFAEAEAEFFB8B8
                    B8FF9E9E9EFFB5B5B5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0090CEF4FF1E9AEFFF279BF5FF309D
                    FAFF399FFDFF42A5FFFF4EADFFFF58B7FBFF64C0F7FF70CAF6FF84D6F8FF8CDB
                    FFFFDFEFF7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3D3FFA3A3A3FFA4A4A4FFA5A5
                    A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFACACACFFAEAEAEFFB1B1B1FFB3B3
                    B3FFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF0097D1F6FF1E9AEDFF269BF4FF2F9DFAFF389F
                    FDFF41A4FFFF4DACFFFF57B6FCFF63C0F7FF6FC9F5FF83D6F8FF8FDBFEFFB7E4
                    FFFFFEFFFFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00D6D6D6FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7
                    A7FFA8A8A8FFAAAAAAFFABABABFFACACACFFAEAEAEFFB1B1B1FFB3B3B3FFD6D6
                    D6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF009ED5F6FF1F9BEEFF259BF3FF2E9DF8FF369FFDFF3EA3
                    FFFF49ABFFFF55B4FCFF61BEF9FF6BC8F6FF7CD3F7FF90DCFDFFB1E2FFFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00D8D8D8FFA4A4A4FFA4A4A4FFA5A5A5FFA6A6A6FFA8A8
                    A8FFA9A9A9FFABABABFFACACACFFAEAEAEFFB0B0B0FFB3B3B3FFD0D0D0FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00A3D7F5FF1E99ECFF239AF2FF2C9CF7FF359EFCFF3DA1FFFF48A8
                    FFFF54B2FCFF5FBDF9FF6BC5F6FF7AD0F7FF8DDBFCFFACE1FFFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00DCDCDCFFA5A5A5FFA3A3A3FFA5A5A5FFA6A6A6FFA7A7A7FFA9A9
                    A9FFAAAAAAFFACACACFFADADADFFB0B0B0FFB3B3B3FFCCCCCCFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00C2E6FAFF46B2F1FF30A3F3FF2498F6FF319CFBFF3CA1FFFF46A8FFFF52B0
                    FDFF5EBBF9FF69C5F6FF79D0F6FF8EDAFCFFA8E0FFFFFEFFFFFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00E2E2E2FFAAAAAAFFA5A5A5FFA4A4A4FFA6A6A6FFA7A7A7FFA9A9A9FFAAAA
                    AAFFACACACFFADADADFFAFAFAFFFB3B3B3FFC9C9C9FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D5F1
                    FFFFB0E5FFFFAFE4FDFFA1DDFDFF79C8FDFF42A5FFFF44A5FFFF51B1FDFF5CBB
                    F9FF68C4F6FF79CFF5FF8DDAFDFFA6E0FFFFF9FDFFFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E3E3
                    E3FFB7B7B7FFB6B6B6FFB4B4B4FFAFAFAFFFA8A8A8FFA8A8A8FFAAAAAAFFACAC
                    ACFFADADADFFAFAFAFFFB3B3B3FFC7C7C7FFFCFCFCFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B1E6
                    FFFFC6F0FFFFDCF9FFFFDDFAFFFFC8F0FFFF97D7FFFF5EB8FCFF5BB9F9FF67C4
                    F5FF79D1F7FF8DDAFCFFA4DFFFFFF4FBFFFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C4C4
                    C4FFB9B9B9FFBCBCBCFFBCBCBCFFB9B9B9FFB3B3B3FFACACACFFABABABFFADAD
                    ADFFB0B0B0FFB2B2B2FFC5C5C5FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B4E8
                    FFFFBCEDFFFFD0F6FFFFD6F8FFFFD8F8FFFFC8F2FFFF98DAFEFF6EC8F7FF75CE
                    F5FF8DDBFCFFA1DEFFFFEFF8FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9C9
                    C9FFB8B8B8FFBBBBBBFFBBBBBBFFBBBBBBFFBABABAFFB4B4B4FFAEAEAEFFAFAF
                    AFFFB3B3B3FFC4C4C4FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFFFFA6DB
                    F2FFC0F5FFFFC6F5FFFFC5F2FFFFCAF4FFFFCEF5FFFFBAEDFFFF90DAFBFF8CDB
                    FDFF9DDCFFFFEDF9FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0
                    C0FFB9B9B9FFBABABAFFB9B9B9FFBABABAFFBABABAFFB8B8B8FFB3B3B3FFB3B3
                    B3FFC2C2C2FFF4F4F4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9FAFBFF889B
                    A2FFA2C4CFFFB9ECFAFFBCF2FFFFBBEFFFFFC1F1FFFFBEEFFFFFA1E3FFFF99DB
                    FFFFE8F7FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFFA5A5
                    A5FFAFAFAFFFB7B7B7FFB9B9B9FFB8B8B8FFB9B9B9FFB9B9B9FFB5B5B5FFC1C1
                    C1FFF2F2F2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F6F7F8FF948B
                    87FF787A7AFF95B9C3FFB6F1FFFFB3EEFFFFB3EEFFFFB5EFFFFFA7E2FFFFE4F5
                    FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9F9F9FFA3A3
                    A3FF9E9E9EFFACACACFFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFC1C1C1FFEFEF
                    EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EEF0F0FF8988
                    87FF4B4544FF607479FF95D1E4FFA4EBFFFF99E2FFFF97E1FFFFDBF3FFFFFEFF
                    FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F4F4F4FFA2A2
                    A2FF919191FF9B9B9BFFB0B0B0FFB6B6B6FFB4B4B4FFB4B4B4FFE8E8E8FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D0CFCFFF3939
                    39FF454133FF869297FFD0E9F3FFE4F8FFFFF4FCFFFFFBFEFFFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E4E4E4FF8E8E
                    8EFF9C9C9CFFBEBEBEFFE3E3E3FFEEEEEEFFF8F8F8FFFDFDFDFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8F8FFFBFB
                    FAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FCFCFCFFFDFD
                    FDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                  OptionsImage.NumGlyphs = 2
                  TabOrder = 2
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnAlterarClick
                end
                object btnExcluir: TcxButton
                  Left = 377
                  Top = 2
                  Width = 124
                  Height = 30
                  Align = alLeft
                  Caption = 'Excluir [F10]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    424D361200000000000036000000280000003000000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00E0E0E0FFABABABFFB8B8B8FFC6C6C6FFCECE
                    CEFFCECECEFFCACACAFFC3C3C3FFBABABAFFB0B0B0FFAAAAAAFFE0E0E0FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00EFEFEFFFC9C9C9FFBABABAFFB3B3B3FFB3B3
                    B3FFB3B3B3FFB2B2B2FFB0B0B0FFB0B0B0FFB8B8B8FFC9C9C9FFEFEFEFFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00919191FFEBEBEBFFFCFCFCFFF4F4F4FFECEC
                    ECFFE2E2E2FFDADADAFFD1D1D1FFCACACAFFC5C5C5FFC6C6C6FF8B8B8BFFAEAE
                    AEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFBBBBBBFFBFBFBFFFBDBDBDFFBBBB
                    BBFFB8B8B8FFB7B7B7FFB5B5B5FFB3B3B3FFB1B1B1FFB2B2B2FFA4A4A4FFCBCB
                    CBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FCFCFCFFC0C0C0FFB3B3B3FFA8CEB2FF3DB663FF3DBB69FF44C0
                    74FF97CAACFF61C78BFF47C378FF42BE6FFF4DB770FFA2AEA6FFACACACFF9595
                    95FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FEFEFEFFDBDBDBFFACACACFFAEAEAEFF9C9C9CFF9D9D9DFF9F9F
                    9FFFABABABFFA4A4A4FFA0A0A0FF9E9E9EFF9F9F9FFFA9A9A9FFABABABFFA6A6
                    A6FFD0D0D0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00E6E6E6FFAEAEAEFFE0E0E0FF4FB468FF3AB45CFF39B661FF3FBC
                    6AFF91C3A3FF5CC182FF41BE6EFF3DBA67FF40B363FF5CAE72FFD9D9D9FFA2A2
                    A2FF9F9F9FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00F1F1F1FFB7B7B7FFB8B8B8FF9F9F9FFF9C9C9CFF9C9C9CFF9E9E
                    9EFFA9A9A9FFA3A3A3FF9F9F9FFF9D9D9DFF9C9C9CFFA0A0A0FFB6B6B6FFA8A8
                    A8FFB6B6B6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00BCBCBCFFCACACAFFC7D5CAFF44B15CFF69C280FFB0D9BCFFA6CF
                    B3FFBACABFFFA6C3B0FF6FBD88FF83BE95FF4BB167FF2CA94AFFBCCBBFFFCACA
                    CAFF838383FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00D8D8D8FFB2B2B2FFB3B3B3FF9C9C9CFFA3A3A3FFB0B0B0FFAEAE
                    AEFFB0B0B0FFACACACFFA4A4A4FFA7A7A7FF9D9D9DFF979797FFB0B0B0FFB2B2
                    B2FFA1A1A1FFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00F9F9F9FFA0A0A0FFD4D4D4FF9CC6A3FF30A747FF36AC50FFC7E3CDFFE3E9
                    E4FFE2E2E2FFDADADAFFC9CFCBFFADC4B2FF2DA94AFF27A542FF8ABE93FFD4D4
                    D4FF858585FFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FCFCFCFFBEBEBEFFB5B5B5FFABABABFF989898FF9A9A9AFFB4B4B4FFBABA
                    BAFFB8B8B8FFB7B7B7FFB3B3B3FFAEAEAEFF989898FF979797FFA8A8A8FFB5B5
                    B5FFA1A1A1FFDCDCDCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00DFDFDFFFA8A8A8FFD5D5D5FF96C59DFF2FA441FF2FA645FF43AF59FFE2E8
                    E4FFE2E2E2FFDADADAFFD0D1D0FF51AF65FF24A23DFF23A039FF8ABA91FFD5D5
                    D5FF9B9B9BFFA9A9A9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00EEEEEEFFB6B6B6FFB5B5B5FFAAAAAAFF979797FF989898FF9B9B9BFFB9B9
                    B9FFB8B8B8FFB7B7B7FFB4B4B4FF9E9E9EFF959595FF959595FFA7A7A7FFB5B5
                    B5FFA6A6A6FFCECECEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00C9C9C9FFB9B9B9FFD5D5D5FFC1D6C4FF31A13FFF279F39FFA1D2A9FFEBEB
                    EBFFE2E2E2FFD9D9D9FFD0D0D0FF9ABDA0FF38A248FF2F9F3EFFBBC3BCFFD5D5
                    D5FFB3B3B3FF939393FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00E0E0E0FFB3B3B3FFB5B5B5FFB2B2B2FF969696FF959595FFADADADFFBABA
                    BAFFB8B8B8FFB6B6B6FFB4B4B4FFA9A9A9FF989898FF969696FFAFAFAFFFB5B5
                    B5FFACACACFFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00ABABABFFC8C8C8FFD8D8D8FFD1DDD2FFD0E3D2FFD5EBD8FFA5D2AAFF59B1
                    64FFDDE0DEFFB5CEB9FF43A651FF3BA148FF8EB292FFA3BAA6FFC6C6C6FFD8D8
                    D8FFC7C7C7FF7E7E7EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00CACACAFFB2B2B2FFB6B6B6FFB5B5B5FFB6B6B6FFB8B8B8FFADADADFF9F9F
                    9FFFB7B7B7FFB0B0B0FF9A9A9AFF999999FFA6A6A6FFABABABFFB2B2B2FFB6B6
                    B6FFB1B1B1FFADADADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8
                    F8FFA0A0A0FFD3D3D3FFDADADAFFE6E6E6FFF0F0F0FF64B569FF108F1AFF1191
                    1DFF89BF8EFF8ABD8FFF12911EFF11901CFF309737FFBEC0BEFFC8C8C8FFD9D9
                    D9FFD3D3D3FF888888FFF8F8F8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
                    FBFFB9B9B9FFB4B4B4FFB6B6B6FFB9B9B9FFBCBCBCFFA0A0A0FF8F8F8FFF8F8F
                    8FFFA7A7A7FFA7A7A7FF909090FF8F8F8FFF959595FFAFAFAFFFB2B2B2FFB6B6
                    B6FFB4B4B4FFA7A7A7FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00ECEC
                    ECFFA5A5A5FFD6D6D6FFDCDCDCFFE6E6E6FFF2F2F2FFACD6AEFF08880DFF0B8A
                    11FF1A9020FF28962EFF0B8B12FF0A8A10FF63A365FFACBDACFFCCCCCCFFDADA
                    DAFFD6D6D6FF9D9D9DFFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00F0F0
                    F0FFAFAFAFFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFAFAFAFFF8D8D8DFF8E8E
                    8EFF909090FF949494FF8E8E8EFF8E8E8EFF9E9E9EFFADADADFFB3B3B3FFB6B6
                    B6FFB5B5B5FFA8A8A8FFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDF
                    DFFFB3B3B3FFD7D7D7FFDDDDDDFFE6E6E6FFF3F3F3FFFBFCFBFF4FA64FFF0383
                    04FF038305FF188C19FF1A8C1BFF439A44FFBCBEBCFFC4C4C4FFCECECEFFDADA
                    DAFFD7D7D7FFB3B3B3FFDFDFDFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00E1E1
                    E1FFACACACFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFF9B9B9BFF8C8C
                    8CFF8B8B8BFF909090FF909090FF989898FFAFAFAFFFB1B1B1FFB4B4B4FFB6B6
                    B6FFB5B5B5FFACACACFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3
                    D3FFBCBCBCFFDADADAFFDDDDDDFFE5E5E5FFF4F4F4FFFCFCFCFFF0F2F0FFC9DC
                    C9FFC6D6C6FFC3D1C3FFCACECAFFC8C8C8FFBFBFBFFFC5C5C5FFD1D1D1FFDBDB
                    DBFFDADADAFFBCBCBCFFD3D3D3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2
                    D2FFAFAFAFFFB6B6B6FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFFBCBCBCFFB4B4
                    B4FFB2B2B2FFB2B2B2FFB3B3B3FFB2B2B2FFAFAFAFFFB2B2B2FFB5B5B5FFB6B6
                    B6FFB6B6B6FFAFAFAFFFD2D2D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
                    C8FFC2C2C2FFDEDEDEFFDBDBDBFFE8E8E8FFE2EDE3FFABD5B1FF81C18DFF7BBC
                    89FF59AC6DFF5AAB6FFF79B789FF7EB88CFF9BC2A4FFC8D3CAFFD8D8D8FFDBDB
                    DBFFDEDEDEFFC2C2C2FFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C5C5
                    C5FFB0B0B0FFB7B7B7FFB6B6B6FFBABABAFFB9B9B9FFAEAEAEFFA6A6A6FFA5A5
                    A5FF9E9E9EFF9F9F9FFFA4A4A4FFA5A5A5FFAAAAAAFFB3B3B3FFB6B6B6FFB6B6
                    B6FFB7B7B7FFB0B0B0FFC5C5C5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C1C1
                    C1FFC9C9C9FFE9ECE9FF8BBC90FF50A85AFF359D45FF5CAE69FF5EAE6DFF5DAC
                    6EFF50A465FF4EA364FF59A46CFF5AA36BFF57A068FF459856FF569D63FF94BD
                    99FFE6EAE7FFC9C9C9FFC1C1C1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B9B9
                    B9FFB2B2B2FFBABABAFFA7A7A7FF9C9C9CFF979797FF9E9E9EFF9F9F9FFF9F9F
                    9FFF9C9C9CFF9C9C9CFF9E9E9EFF9E9E9EFF9D9D9DFF999999FF9C9C9CFFA8A8
                    A8FFB9B9B9FFB2B2B2FFB9B9B9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
                    C8FFC6D9C6FF2F9836FF4CA954FF5AAD64FF47A755FF6FB47AFF86B890FF89B3
                    92FF9EB2A3FF95AA9BFF79A083FF6F9B7AFF569665FF368F49FF549B5FFF5097
                    58FF2F8236FFBDCFBEFFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B3B3
                    B3FFB3B3B3FF959595FFA2A2A2FF9E9E9EFF9A9A9AFFA2A2A2FFA6A6A6FFA6A6
                    A6FFA9A9A9FFA7A7A7FFA2A2A2FFA0A0A0FF9C9C9CFF969696FF9B9B9BFF9A9A
                    9AFF939393FFB0B0B0FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D0D9
                    D0FF1C8F21FF51AA57FF69B66FFF9FC7A4FFD5DBD6FFDDDDDDFFD5D5D5FFCBCB
                    CBFFC1C1C1FFB6B6B6FFACACACFFA1A1A1FF989898FF8F9390FF6B8D70FF5797
                    5EFF4B9351FF17731DFFC8D2C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B4B4
                    B4FF919191FF9C9C9CFFA6A6A6FFABABABFFB5B5B5FFB7B7B7FFB5B5B5FFB2B2
                    B2FFB0B0B0FFADADADFFABABABFFA8A8A8FFA6A6A6FFA4A4A4FF9E9E9EFF9B9B
                    9BFF999999FF8D8D8DFFB2B2B2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF0076B3
                    79FF2B9831FF8FC392FFE7E9E7FFDFDFDFFFE2E2E2FFE4E4E4FFDCDCDCFFD4D4
                    D4FFCACACAFFBFBFBFFFB5B5B5FFAAAAAAFFA1A1A1FF999999FF959595FF9393
                    93FF82A785FF2F8234FF649A66FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A2A2
                    A2FF949494FFACACACFFD5D5D5FFB7B7B7FFB8B8B8FFB9B9B9FFB7B7B7FFB5B5
                    B5FFB2B2B2FFAFAFAFFFADADADFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5A5FFA4A4
                    A4FFA3A3A3FF939393FF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00439C
                    46FF38953CFF5A935EFFEAEAEAFFE2E2E2FFE5E5E5FFE8E8E8FFE3E3E3FFDBDB
                    DBFFD2D2D2FFC8C8C8FFBEBEBEFFB3B3B3FFA9A9A9FFA1A1A1FF9B9B9BFF9797
                    97FF5A835EFF3E8242FF307C32FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009898
                    98FF969696FFA0A0A0FFD6D6D6FFB8B8B8FFB9B9B9FFBABABAFFB8B8B8FFB6B6
                    B6FFB4B4B4FFB2B2B2FFAFAFAFFFACACACFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5
                    A5FF9A9A9AFF959595FF929292FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00428D45FF0A640FFF2A7931FFC2D1C4FFE6E6E6FFE9E9E9FFE6E6E6FFE0E0
                    E0FFD8D8D8FFCFCFCFFFC5C5C5FFBABABAFFB0B0B0FFA7A7A7FF8E9A90FF3071
                    39FF125C19FF356F37FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF009C9C9CFF8A8A8AFF919191FFB1B1B1FFB9B9B9FFBABABAFFB9B9B9FFB8B8
                    B8FFB6B6B6FFB3B3B3FFB1B1B1FFAEAEAEFFACACACFFA9A9A9FFA4A4A4FF9292
                    92FF8B8B8BFF989898FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00F4F8F4FF2B772FFF0B6813FF0E6E19FF227D30FF559B61FF84B68EFF99C0
                    A2FFCFD7D1FFCCD0CCFF8CB495FF76A782FF4C915DFF267C38FF166E26FF1465
                    1FFF286A2EFFEFF3EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FAFAFAFF9A9A9AFF8B8B8BFF8C8C8CFF919191FF9C9C9CFFA6A6A6FFAAAA
                    AAFFB4B4B4FFB3B3B3FFA7A7A7FFA2A2A2FF9A9A9AFF929292FF8E8E8EFF8C8C
                    8CFF969696FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF0066A16BFF10701BFF10741FFF127A25FF15802BFF1785
                    30FF198834FF1A8A37FF1B8A37FF1A8635FF197F31FF18772CFF176F27FF5F96
                    67FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00B7B7B7FF8D8D8DFF8D8D8DFF8E8E8EFF909090FF9191
                    91FF919191FF929292FF929292FF919191FF909090FF8F8F8FFF8F8F8FFFB1B1
                    B1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00F4F9F5FF84B88CFF3F944FFF278A3BFF218A
                    39FF198834FF1A8A37FF248F3FFF2A8F43FF439757FF84B78FFFEFF5F0FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFC4C4C4FFA4A4A4FF999999FF9696
                    96FF919191FF929292FF979797FF999999FFA5A5A5FFC4C4C4FFF8F8F8FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                  OptionsImage.NumGlyphs = 2
                  TabOrder = 3
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnExcluirClick
                end
                object btnIncluir: TcxButton
                  Left = 129
                  Top = 2
                  Width = 124
                  Height = 30
                  Align = alLeft
                  Caption = 'Incluir [F2]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    424D361200000000000036000000280000003000000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A471FF58A4
                    71FF58A471FF58A471FF58A471FF58A471FF58A471FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFF9E9E9EFF9E9E
                    9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A370FF85BD9DFF85BD
                    9DFF85BD9DFF85BD9DFF85BD9DFF85BD9DFF56A26EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA7A7A7FFA7A7
                    A7FFA7A7A7FFA7A7A7FFA7A7A7FFA7A7A7FF9D9D9DFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0056A26CFF84D5B1FF5ED0
                    9DFF5ED09DFF5ED09DFF5ED09DFF70C79CFF53A06AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFABABABFFA6A6
                    A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FF9D9D9DFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0053A069FF8CD8B6FF62D1
                    9FFF62D19FFF62D19FFF62D19FFF73C89EFF509E67FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFACACACFFA6A6
                    A6FFA6A6A6FFA6A6A6FFA6A6A6FFA7A7A7FF9C9C9CFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00509D65FF92DBBAFF67D2
                    A2FF67D2A2FF67D2A2FF67D2A2FF75C9A0FF4D9B63FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFADADADFFA7A7
                    A7FFA7A7A7FFA7A7A7FFA7A7A7FFA7A7A7FF9B9B9BFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004D9A60FF97DDBEFF6CD3
                    A5FF6CD3A5FF6CD3A5FF6CD3A5FF7ACBA2FF4A985EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFAEAEAEFFA8A8
                    A8FFA8A8A8FFA8A8A8FFA8A8A8FFA8A8A8FF9A9A9AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0049975CFF99DEC0FF72D5
                    A8FF72D5A8FF72D5A8FF72D5A8FF7FCBA5FF46955AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009B9B9BFFAFAFAFFFA9A9
                    A9FFA9A9A9FFA9A9A9FFA9A9A9FFA9A9A9FF999999FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00459357FF9ADFC0FF78D6
                    ACFF78D6ACFF78D6ACFF78D6ACFF84CDA9FF429155FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A9A9AFFAFAFAFFFAAAA
                    AAFFAAAAAAFFAAAAAAFFAAAAAAFFAAAAAAFF989898FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A370FF56A2
                    6CFF53A069FF509D65FF4D9A60FF49975CFF459357FF3E8E50FF98DEBFFF7ED8
                    B0FF7ED8B0FF7ED8B0FF7ED8B0FF8ACFABFF3E8E50FF429155FF46955AFF4A98
                    5EFF4D9B63FF509E67FF53A06AFF56A26EFF58A471FF9E9E9EFF9E9E9EFF9F9F
                    9FFF9E9E9EFF9D9D9DFF9C9C9CFF9B9B9BFF9A9A9AFF979797FFAFAFAFFFABAB
                    ABFFABABABFFABABABFFABABABFFABABABFF979797FF989898FF999999FF9A9A
                    9AFF9B9B9BFF9C9C9CFF9D9D9DFF9D9D9DFF9E9E9EFF58A471FFA7E6CAFF74CA
                    A0FF72C89DFF74C99FFF78CBA1FF7ECBA4FF82CCA8FF88CFAAFF8ED0ADFF85DA
                    B4FF85DAB4FF85DAB4FF85DAB4FF77C9A0FF72C89DFF74C99FFF78CBA1FF7ECB
                    A4FF82CCA8FF88CFAAFF8ED0ADFF85BD9DFF58A471FF9E9E9EFFB1B1B1FFA7A7
                    A7FFA7A7A7FFA7A7A7FFA8A8A8FFA9A9A9FFA9A9A9FFAAAAAAFFABABABFFACAC
                    ACFFACACACFFACACACFFACACACFFA8A8A8FFA7A7A7FFA7A7A7FFA8A8A8FFA9A9
                    A9FFA9A9A9FFAAAAAAFFABABABFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF8CDC
                    B8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDC
                    B8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDC
                    B8FF8CDCB8FF8CDCB8FF8CDCB8FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFADAD
                    ADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADAD
                    ADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADAD
                    ADFFADADADFFADADADFFADADADFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF93DD
                    BCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DD
                    BCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DD
                    BCFF93DDBCFF93DDBCFF93DDBCFF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAEAE
                    AEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAE
                    AEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAE
                    AEFFAEAEAEFFAEAEAEFFAEAEAEFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF99DF
                    C0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DF
                    C0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DF
                    C0FF99DFC0FF99DFC0FF99DFC0FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAFAF
                    AFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAF
                    AFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAF
                    AFFFAFAFAFFFAFAFAFFFAFAFAFFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFFA0E1
                    C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1
                    C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1
                    C4FFA0E1C4FFA0E1C4FFA0E1C4FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFB0B0
                    B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
                    B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
                    B0FFB0B0B0FFB0B0B0FFB0B0B0FFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF94DD
                    BDFF98DEBFFF9ADFC0FF99DEC0FF97DDBEFF92DBBAFF8CD8B6FF84D5B1FFA7E3
                    C8FFA7E3C8FFA7E3C8FFA7E3C8FF7AD0A6FF9ADFC0FF9ADFC0FF99DEC0FF97DD
                    BEFF92DBBAFF8CD8B6FF84D5B1FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAEAE
                    AEFFAFAFAFFFAFAFAFFFAFAFAFFFAEAEAEFFADADADFFACACACFFABABABFFB1B1
                    B1FFB1B1B1FFB1B1B1FFB1B1B1FFA9A9A9FFAFAFAFFFAFAFAFFFAFAFAFFFAEAE
                    AEFFADADADFFACACACFFABABABFFA7A7A7FF9E9E9EFF58A471FF56A26EFF53A0
                    6AFF509E67FF4D9B63FF4A985EFF46955AFF429155FF3E8E50FF8CD8B6FFADE5
                    CCFFADE5CCFFADE5CCFFADE5CCFF80D1A9FF3E8E50FF459357FF49975CFF4D9A
                    60FF509D65FF53A069FF56A26CFF58A370FF58A471FF9E9E9EFF9D9D9DFF9D9D
                    9DFF9C9C9CFF9B9B9BFF9A9A9AFF999999FF989898FF979797FFACACACFFB2B2
                    B2FFB2B2B2FFB2B2B2FFB2B2B2FFAAAAAAFF979797FF9A9A9AFF9B9B9BFF9C9C
                    9CFF9D9D9DFF9E9E9EFF9F9F9FFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00459357FF92DBBAFFB3E6
                    D0FFB3E6D0FFB3E6D0FFB3E6D0FF87D1ACFF429155FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A9A9AFFADADADFFB3B3
                    B3FFB3B3B3FFB3B3B3FFB3B3B3FFABABABFF989898FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0049975CFF97DDBEFFB9E8
                    D3FFB9E8D3FFB9E8D3FFB9E8D3FF8CD2AEFF46955AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009B9B9BFFAEAEAEFFB4B4
                    B4FFB4B4B4FFB4B4B4FFB4B4B4FFABABABFF999999FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004D9A60FF99DEC0FFBEE9
                    D6FFBEE9D6FFBEE9D6FFBEE9D6FF91D3B1FF4A985EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFAFAFAFFFB5B5
                    B5FFB5B5B5FFB5B5B5FFB5B5B5FFACACACFF9A9A9AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00509D65FF9ADFC0FFC3EA
                    D9FFC3EAD9FFC3EAD9FFC3EAD9FF96D3B2FF4D9B63FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFAFAFAFFFB5B5
                    B5FFB5B5B5FFB5B5B5FFB5B5B5FFACACACFF9B9B9BFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0053A069FF98DEBFFFC7EB
                    DBFFC7EBDBFFC7EBDBFFC7EBDBFF9BD4B5FF509E67FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFAFAFAFFFB6B6
                    B6FFB6B6B6FFB6B6B6FFB6B6B6FFADADADFF9C9C9CFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0056A26CFF94DDBDFFCAEC
                    DDFFCAECDDFFCAECDDFFCAECDDFF9ED5B7FF53A06AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFAEAEAEFFB6B6
                    B6FFB6B6B6FFB6B6B6FFB6B6B6FFAEAEAEFF9D9D9DFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A370FFA7E6CAFFA7E6
                    CAFFA7E6CAFFA7E6CAFFA7E6CAFFA7E6CAFF56A26EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFB1B1B1FFB1B1
                    B1FFB1B1B1FFB1B1B1FFB1B1B1FFB1B1B1FF9D9D9DFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A471FF58A4
                    71FF58A471FF58A471FF58A471FF58A471FF58A471FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFF9E9E9EFF9E9E
                    9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                  OptionsImage.ImageIndex = 0
                  OptionsImage.NumGlyphs = 2
                  TabOrder = 1
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnIncluirClick
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 8
    Top = 776
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 65528
    Top = 776
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 65528
    Top = 768
    PixelsPerInch = 96
  end
  object dsTB_REGRA_TRIBUTARIA: TDataSource
    DataSet = DMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA
    Left = 32
    Top = 632
  end
  object dsLISTA_REGRAS_ESPECIFICAS: TDataSource
    DataSet = DMRegraTributaria.fdqryLISTA_REGRAS_ESPECIFICAS
    Left = 184
    Top = 544
  end
end
