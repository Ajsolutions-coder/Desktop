inherited FrmManNCMGrupo: TFrmManNCMGrupo
  Caption = 'Manuten'#231#227'o de Grupos de Tributa'#231#245'es'
  ClientHeight = 524
  ClientWidth = 1238
  ExplicitWidth = 1250
  ExplicitHeight = 562
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 464
    Width = 1238
    ExplicitTop = 463
    ExplicitWidth = 1234
    inherited btnCancelar: TcxButton
      Left = 933
      LookAndFeel.SkinName = ''
      ExplicitLeft = 929
    end
    inherited btnConfirmar: TcxButton
      Left = 1034
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1030
    end
    inherited btnFechar: TcxButton
      Left = 1135
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1131
    end
  end
  inherited pnlDados: TPanel
    Width = 1238
    Height = 464
    ExplicitWidth = 1234
    ExplicitHeight = 463
    inherited pgcManutencao: TPageControl
      Width = 1234
      Height = 460
      ExplicitWidth = 1230
      ExplicitHeight = 459
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1226
        ExplicitHeight = 432
        inherited pnlDadosPrincipais: TPanel
          Width = 1226
          Height = 432
          ExplicitWidth = 1222
          ExplicitHeight = 431
          object grp1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 57
            Width = 1216
            Height = 370
            Align = alClient
            Caption = '| Tributos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 1212
            ExplicitHeight = 369
            object pnl13: TPanel
              Left = 2
              Top = 326
              Width = 1212
              Height = 42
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
              TabOrder = 0
              ExplicitTop = 325
              ExplicitWidth = 1208
              DesignSize = (
                1212
                42)
              object btnVisualizarTributo: TBitBtn
                Left = 10
                Top = 6
                Width = 112
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Visualizar [F4]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36040000424D3604000000000000360000002800000010000000100000000100
                  2000000000000004000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  000000000000000000020000000E0B14308329448DFB1D2F58A5000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000020000000E0D1937883C6DB2FF5BB1F9FF325196F4000000000000
                  00000000000100000004000000090000000D0000000F0000000F0000000C0000
                  00070000000E0F1D3C864A7CBCFF73C4FFFF467CC3FF17254485000000000000
                  0002000000081C130F465A3B31BC7C5043F87F5244FF7B4E42FA57382FC11E14
                  1059112142875686C2FF88D0FFFF5186C7FF142343880000000F000000010302
                  02104A332C91946B5DFDC6ACA1FFE4D1C6FFEDDDD2FFE2D0C5FFC0A599FF855C
                  50FF6E6B7EFF98D4F8FF5B8ECBFF152545840000000D00000002000000076046
                  3DA6B39288FFE9DAD0FFDAC0A1FFCBA87AFFC49B66FFCCAA7EFFDCC2A5FFE5D2
                  C6FF9A766AFF736A77FF162747850000000E00000002000000002A201D4AAE88
                  7CFFEFE6DFFFCDA67CFFCDA26BFFE3C28CFFEDD5A2FFE7CD9EFFD3B182FFD0AE
                  88FFE7D5CAFF885F53FF25181464000000070000000000000000755B53ACDFCE
                  C9FFDDC1A8FFC99865FFE8BE83FFE9C388FFEDCA97FFEFD3A7FFF2D9B0FFD5B1
                  87FFDBBEA6FFC5ACA2FF5A3D33C10000000C0000000000000000A9877CE9F8F4
                  F2FFC79873FFDEAB77FFEFCDABFFF0D0B1FFEDC9A1FFECC69AFFEFCFA9FFE9C9
                  A4FFC89B77FFE6D6CEFF7C5448F10000000F0000000000000000C09C90FFFDFD
                  FCFFBE875FFFEDCFB9FFF5DFD2FFF2D6C1FFF1CFB4FFEDC6A4FFECC19BFFEFC8
                  A6FFC08B67FFF1E6DFFF8B6154FF0000000F0000000000000000AF9186E6F9F5
                  F4FFC69474FFE8CDC3FFF9E8E4FFF6DED2FFF3D4C2FFF0CBB2FFEBB78EFFE5B7
                  92FFC59172FFEBDFD9FF866055EE0000000D0000000000000000876F68B0E7D9
                  D4FFE2C6B7FFC89072FFFAEFF2FFF9E7E4FFF6DDD3FFF1C8B2FFEBAF88FFC98E
                  6CFFDCBBAAFFD3C0B7FF6B4F46BC00000009000000000000000026201E36CCAF
                  A7FAFBF8F7FFCF9F88FFC78E72FFE9CDC6FFEDC7B5FFDD9F79FFC88865FFCE9D
                  84FFF5EFEBFFB39387FF2A201D52000000040000000000000000000000036454
                  4F84D9C2BAFFFDFBFAFFE2C6B8FFCB977EFFC08163FFCB977DFFE0C4B4FFFAF6
                  F5FFC9B0A7FF6B564EA700000009000000010000000000000000000000000202
                  020762534D81CEB2A9FAEADDD8FFF9F5F4FFFFFFFFFFF9F5F4FFE9DCD7FFC8AC
                  A2FC62504B900404031000000002000000000000000000000000000000000000
                  000000000003241F1D3486726BADB69B91E6CCADA1FFB99C92E988736CB22822
                  1F3E000000060000000100000000000000000000000000000000}
                ParentFont = False
                Spacing = 2
                TabOrder = 0
                OnClick = btnVisualizarTributoClick
              end
              object btnIncluirTributo: TBitBtn
                Left = 118
                Top = 3
                Width = 112
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Incluir [F2]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36040000424D3604000000000000360000002800000010000000100000000100
                  2000000000000004000000000000000000000000000000000000000000000000
                  0000000000020000000A170D0738542D1894814626D193502AEA924F2AE87F45
                  25D0522C17931209053000000009000000010000000000000000000000000000
                  00030201011159311B97A96239FAC58957FFD6A36DFFDDAF75FFDDAF74FFD6A4
                  6BFFC58956FFA46137F53C2112730000000F0000000300000000000000020201
                  0110744226B9BC7C4DFFDDAE77FFDEB076FFE2B782FFE3BB87FFE3BC86FFE1B7
                  82FFDEAF74FFDBAB72FFBD7E4EFF6F3E24B50000001000000002000000085C36
                  2095BE8053FFE0B37CFFDFB076FFDEB177FFB78254FFAA7144FFAB7245FFBC88
                  59FFDFB279FFDFB277FFDEB077FFC08253FF55321D920000000A190F0932B070
                  47FADFB27DFFDFB27AFFE0B37BFFE0B57DFFA56B3FFFF5EFEAFFF8F3EEFFAB72
                  45FFE2B67EFFE0B47CFFE0B47BFFDEB079FFB3734AFB130B072F613C2795CD9B
                  6FFFE2B780FFE5BD89FFE7C291FFE8C393FFA56B3FFFF1E6DEFFF9F5F1FFAA71
                  44FFE8C494FFE8C393FFE5BF8CFFE1B77FFFD09C6EFF5434218B935E3DD2DCB3
                  83FFE3B781FFBA8659FFA97043FFAB7245FFAC7346FFF5EDE6FFFAF6F3FFAD75
                  47FFB0784AFFB17A4BFFC29162FFE4B983FFDEB17EFF8E5B3BD0B0744CF2E3BF
                  8FFFE4BB84FFA56B3FFFF3EBE6FFFAF6F3FFF6EFE8FFF7F0EAFFFBF7F5FFFAF7
                  F4FFFAF7F3FFFAF6F2FFAB7245FFE5BD87FFE5BE8BFFAB714CEEAE764FECE9C9
                  A0FFE5BE89FFA56B3FFFE0D2CAFFE1D3CCFFE3D5CFFFF2EAE4FFF8F3EFFFEADF
                  D9FFE6DAD4FFE9DED9FFAA7144FFE7C08CFFEACA9DFFAE764FEE9A6A49D0E9CD
                  ACFFEAC796FFB78456FFA56B3FFFA56B3FFFA56B3FFFF1EAE5FFFAF6F3FFA56B
                  3FFFA56B3FFFA56B3FFFB78457FFEACA99FFEBD1ADFF996A49D46E4E3697DDBB
                  9DFFEED3A9FFEECFA2FFEED2A5FFF0D6A9FFA56B3FFFF0EAE7FFFDFCFBFFA56B
                  3FFFF1D6AAFFF0D5A8FFEED2A5FFEFD4A7FFE0C2A2FF6246318F1C140E2BC794
                  6CFCF5E8CCFFEFD6ABFFF1D8AEFFF2DAB0FFA56B3FFFDECFC9FFDFD1CBFFA56B
                  3FFFF3DCB2FFF1DBB0FFF1D8ADFFF7EACDFFC69470FA1A120D2E000000036F52
                  3C92D7B08CFFF8EFD3FFF3E0B9FFF3DFB7FFB98A5FFFA56B3FFFA56B3FFFBA8A
                  5FFFF4E1B9FFF4E2BDFFFAF1D5FFD9B390FF664B368C00000006000000010202
                  0107906C4EB8D9B38FFFF7EDD3FFF8EED0FFF7EBC9FFF6E8C4FFF6E8C5FFF7EC
                  CAFFF8EED0FFF4E8CDFFD7AF8BFF88664AB30202010B00000001000000000000
                  00010202010770543F8FCFA078FCE2C4A2FFEBD7B8FFF4E9CDFFF4EACEFFECD8
                  B9FFE3C5A3FFC59973F24C392A67000000060000000100000000000000000000
                  000000000001000000022019122C6C543E89A47E5FCCC59770F1C19570EEA47E
                  60CD6C543F8B16110D2200000003000000010000000000000000}
                ParentFont = False
                Spacing = 2
                TabOrder = 1
                OnClick = btnIncluirTributoClick
              end
              object btnAlterarTributo: TBitBtn
                Left = 236
                Top = 6
                Width = 112
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Alterar [F3]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36040000424D3604000000000000360000002800000010000000100000000100
                  2000000000000004000000000000000000000000000000000000000000000000
                  00000000000000000000000000000000001F421C11FF30140DEC190A06B30304
                  075F0000001B0000000500000000000000000000000000000000000000000000
                  00000000000000000000000000000000001E663C2BE7B9C7D2FF7889A2FF2441
                  82FF051033AF0000002100000005000000000000000000000000000000000000
                  0002000000090000000E0000000F0000002041261BAE879AB2FFC8E3F5FF1F66
                  B6FF2B6BA8FF051236AD0000001F000000040000000000000000000000000000
                  00088C6657C0C38C7AFFC38C79FFCBA395FFA89894FF488BC3FFDEFEFDFF51B4
                  E3FF1F68B7FF3173AEFF061538AA0000001C0000000400000000000000000000
                  000CC5917EFFFDFBFAFFFCF8F6FFFAF7F5FFECEAE9FF7CA3BFFF479FD2FFDEFE
                  FDFF59BFE9FF216BB9FF367BB3FF07173AA70000001A00000004000000000000
                  000CC79481FFFEFBFAFFF9F0EAFFF8F0EAFFF7F0EBFFE8E4E1FF7EA4BFFF4BA5
                  D5FFDEFEFDFF61CAEFFF246FBCFF3B83B9FF081A3DA300000018000000000000
                  000BC99786FFFEFCFBFFF9F2EDFFF9F2EDFFF9F0EBFFF8F2EDFFEBE7E5FF82A7
                  C2FF4EAAD7FFDEFEFDFF68D4F4FF2875BEFF3F8BBEFF091B3F9E000000000000
                  000ACB9C8BFFFEFDFCFFFAF3EFFFFAF4EEFFFAF3EEFFFAF1ECFFF8F2EEFFEDE9
                  E7FF85ABC7FF51AEDAFFDEFEFDFF6EDDF8FF2C7BC2FF18448BFF000000000000
                  0009CFA08DFFFEFEFDFFFBF5F1FFFBF5F0FFFBF4F0FFFAF3EFFFFAF3EFFFF8F4
                  EFFFEFECE9FF89AECAFF54B1DCFFDEFEFDFF4FA6D4FF102C4E93000000000000
                  0009D0A393FFFEFEFDFFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
                  EFFFFAF6F1FFF3EFEDFF83A0B8FF357FBCFF173A598F0000000C000000000000
                  0008D3A897FFFEFEFEFFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
                  F1FFFBF5F0FFFAF6F3FFE2CCC4FF000000160000000600000001000000000000
                  0007D3AB9AFFFFFEFEFFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
                  F3FFFCF6F2FFFBF6F1FFD1A494FF0000000C0000000000000000000000000000
                  0006D8AE9DFFFFFFFEFFFDF9F7FFFDF9F7FFFCF8F7FFFCF8F6FFFCF7F5FFFBF7
                  F5FFFBF7F4FFFCF7F3FFD3A897FF0000000B0000000000000000000000000000
                  0006D8B0A0FFFFFFFFFFFDFAF9FFFDFAF8FFFDFAF8FFFDF9F7FFFCF8F7FFFBF8
                  F6FFFBF7F6FFFCF7F5FFD4AC9BFF0000000A0000000000000000000000000000
                  0005D9B3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFEFEFFFEFEFEFFFFFE
                  FEFFFEFEFEFFFEFEFEFFD7AE9EFF000000090000000000000000000000000000
                  0003A3867AC0DBB5A5FFDAB5A4FFDAB5A4FFDAB4A4FFD9B3A3FFD9B3A3FFD9B3
                  A2FFD9B2A2FFD8B2A2FFA08377C2000000060000000000000000}
                ParentFont = False
                Spacing = 2
                TabOrder = 2
                OnClick = btnAlterarTributoClick
              end
              object btnExcluirTributo: TBitBtn
                Left = 349
                Top = 6
                Width = 112
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Excluir [F10]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36040000424D3604000000000000360000002800000010000000100000000100
                  2000000000000004000000000000000000000000000000000000000000000000
                  0000000000000000000200000007000000070000000400000007000000070000
                  0004000000070000000700000002000000000000000000000000000000000000
                  000000000000352A288A614D4AFF6B5955FF7A6865FF786865FF756460FF705D
                  5AFF604D49FF5B4743FF33272687000000000000000000000000000000000000
                  0000000000005C4843EAAE9E95FFB5A69EFF9C887DFFBEB1AAFFBAACA5FF957F
                  74FFB2A39AFFA99990FF574540E3000000000000000000000000000000000000
                  00000000000068524CFFD9CBC3FFD1C6BFFF9E8B81FFDFD3CDFFD5CAC3FF9682
                  77FFD9CBC3FFCCC0B8FF67514BFF000000000000000000000000000000000000
                  0000000000006A5550FFD9CBC3FFD1C6BFFFA18E83FFDFD3CDFFD4CAC3FF9A86
                  7BFFD9CBC3FFCCC0B8FF69544FFF000000000000000000000000000000000000
                  0000000000006E5953FFD9CBC3FFD1C6BEFFA49188FFDED3CCFFD4C9C3FF9D89
                  7FFFD9CBC3FFCCC0B8FF6D5852FF000000000000000000000000000000000000
                  000000000000725C56FFD8CBC3FFD1C5BEFFA6958BFFDED3CCFFD4C9C2FFA08D
                  83FFD8CBC3FFCCC0B8FF715B55FF000000000000000000000000000000010000
                  000100000003755F58FFD5C7BFFFCDC1BBFFA6968DFFDACFC8FFD0C5BFFFA190
                  86FFD5C7BFFFC8BCB5FF745E57FF000000030000000100000001000000010000
                  00030101010874605AFFCDC0B9FFC5BAB3FFA6958DFFD3C8C1FFC8BEB8FFA08F
                  85FFCCBFB7FFC0B5AEFF735F59FF010101090101010400000001000000010101
                  01060202020E76625BFFC1B6AFFFBAAFA9FFA3948DFFC6BBB5FFBDB3ADFF9E8F
                  87FFC0B4ADFFB6ABA4FF76625BFF0202020F0101010600000002000000010101
                  010669514BFF6A524CFF6B534DFF6E5751FF725B56FF735D57FF725B56FF6E57
                  51FF6B534DFF6A524CFF69514BFF69514BFF0101010600000002000000010000
                  00036B544DFFAB9588FFB29D91FFBFAEA4FFCEC0B9FFD3C8C1FFCEC0B9FFBFAE
                  A4FFB29D91FFAB9588FFAA9386FF6B544DFF0000000300000001000000000000
                  000141332E97907E78FFB0A39FFFC5BBB8FFD2CAC8FFD6D0CDFFD2CAC8FFC7BE
                  BBFFBAAFABFFAA9D98FF8D7A73FF40322E950000000100000000000000000000
                  00000000000055433EC46F5852FF8D7971FF8E7A72FF715B55FF715A54FF8D79
                  71FF8C7870FF6E5751FF55433EC4000000000000000000000000000000000000
                  0000000000000000000001010101725B55FF453836900C0C0C0C0B0B0B0B4236
                  348C725B55FF0000000000000000000000000000000000000000000000000000
                  00000000000000000000010101015A4844C4887570FF8F7D78FF8E7D78FF8976
                  71FF594743C40000000000000000000000000000000000000000}
                ParentFont = False
                Spacing = 2
                TabOrder = 3
                OnClick = btnExcluirTributoClick
              end
            end
            object cxgrdTributos: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 18
              Width = 1206
              Height = 305
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              ExplicitWidth = 1202
              ExplicitHeight = 304
              object cxgrdbtblvw4: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMNCMGrupo.dsLISTA_NCM_TRIBUTO
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'PRDG_GRADE'
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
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
                object cxgrdbclmncxgrdbtblvw4EST_SIGLA: TcxGridDBColumn
                  DataBinding.FieldName = 'EST_SIGLA'
                  Width = 28
                end
                object cxgrdbtblvw4NCMT_ICMS_CST: TcxGridDBColumn
                  DataBinding.FieldName = 'NCMT_ICMS_CST'
                  Width = 34
                end
                object cxgrdbtblvw4NCMT_ICMS_CSOSN: TcxGridDBColumn
                  DataBinding.FieldName = 'NCMT_ICMS_CSOSN'
                  Width = 50
                end
                object cxgrdbtblvw4NCMT_CFOP: TcxGridDBColumn
                  DataBinding.FieldName = 'NCMT_CFOP'
                  Width = 46
                end
                object cxgrdbtblvw4CFOPG_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'CFOPG_DESCRICAO'
                  Width = 104
                end
                object cxgrdbtblvw4NCMT_TIPO_DEST: TcxGridDBColumn
                  DataBinding.FieldName = 'NCMT_TIPO_DEST'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.ImmediatePost = True
                  Properties.Items = <
                    item
                      Description = 'TODOS'
                      ImageIndex = 0
                      Value = 'T'
                    end
                    item
                      Description = 'CONSUMIDOR FINAL'
                      Value = 'C'
                    end
                    item
                      Description = 'SIMPLES NACIONAL'
                      Value = 'S'
                    end
                    item
                      Description = 'MICRO EMPREENDEDOR'
                      Value = 'M'
                    end
                    item
                      Description = 'INDUSTRIA'
                      Value = 'I'
                    end>
                  Width = 142
                end
                object cxgrdbtblvw4NCMT_TIPO_PROD: TcxGridDBColumn
                  DataBinding.FieldName = 'NCMT_TIPO_PROD'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.ImmediatePost = True
                  Properties.Items = <
                    item
                      Description = 'TODOS'
                      ImageIndex = 0
                      Value = 'T'
                    end
                    item
                      Description = 'INDUSTRIALIZADOS'
                      Value = 'I'
                    end
                    item
                      Description = 'COMERCIALIZADOS'
                      Value = 'C'
                    end>
                  Width = 116
                end
                object cxgrdbclmncxgrdbtblvw4NCMT_ICMS_ALIQ: TcxGridDBColumn
                  DataBinding.FieldName = 'NCMT_ICMS_ALIQ'
                  Styles.Content = cxstylCor3
                  Width = 81
                end
                object cxgrdbclmncxgrdbtblvw4NCMT_ICMS_RED_BC: TcxGridDBColumn
                  DataBinding.FieldName = 'NCMT_ICMS_RED_BC'
                  Styles.Content = cxstylCor3
                  Width = 83
                end
                object cxgrdbclmncxgrdbtblvw4NCMT_ICMS_ST_ALIQ: TcxGridDBColumn
                  DataBinding.FieldName = 'NCMT_ICMS_ST_ALIQ'
                  Styles.Content = cxstylCor3
                  Width = 71
                end
                object cxgrdbclmncxgrdbtblvw4NCMT_ICMS_ST_MVA: TcxGridDBColumn
                  DataBinding.FieldName = 'NCMT_ICMS_ST_MVA'
                  Styles.Content = cxstylCor3
                  Width = 54
                end
                object cxgrdbclmncxgrdbtblvw4NCMT_ICMS_ST_RED_BC: TcxGridDBColumn
                  DataBinding.FieldName = 'NCMT_ICMS_ST_RED_BC'
                  Styles.Content = cxstylCor3
                  Width = 74
                end
                object cxgrdbtblvw4NCMT_FCP_ALIQ: TcxGridDBColumn
                  DataBinding.FieldName = 'NCMT_FCP_ALIQ'
                  Width = 61
                end
                object cxgrdbtblvw4NCMT_MSG_FISCAL: TcxGridDBColumn
                  DataBinding.FieldName = 'NCMT_MSG_FISCAL'
                end
                object cxgrdbtblvw4NMSG_MENSAGEM: TcxGridDBColumn
                  DataBinding.FieldName = 'NMSG_MENSAGEM'
                  Width = 211
                end
              end
              object cxgrdlvl5: TcxGridLevel
                GridView = cxgrdbtblvw4
              end
            end
          end
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1222
            Height = 52
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 1
            ExplicitWidth = 1218
            DesignSize = (
              1222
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
            object Label2: TLabel
              Left = 112
              Top = 8
              Width = 27
              Height = 13
              Caption = 'Nome'
              FocusControl = dbedtNCMG_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl34: TLabel
              Left = 567
              Top = 8
              Width = 22
              Height = 13
              Caption = 'NCM'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnAlterarNCM: TSpeedButton
              Left = 688
              Top = 24
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                00000000000000000000000000000000001F421C11FF30140DEC190A06B30304
                075F0000001B0000000500000000000000000000000000000000000000000000
                00000000000000000000000000000000001E663C2BE7B9C7D2FF7889A2FF2441
                82FF051033AF0000002100000005000000000000000000000000000000000000
                0002000000090000000E0000000F0000002041261BAE879AB2FFC8E3F5FF1F66
                B6FF2B6BA8FF051236AD0000001F000000040000000000000000000000000000
                00088C6657C0C38C7AFFC38C79FFCBA395FFA89894FF488BC3FFDEFEFDFF51B4
                E3FF1F68B7FF3173AEFF061538AA0000001C0000000400000000000000000000
                000CC5917EFFFDFBFAFFFCF8F6FFFAF7F5FFECEAE9FF7CA3BFFF479FD2FFDEFE
                FDFF59BFE9FF216BB9FF367BB3FF07173AA70000001A00000004000000000000
                000CC79481FFFEFBFAFFF9F0EAFFF8F0EAFFF7F0EBFFE8E4E1FF7EA4BFFF4BA5
                D5FFDEFEFDFF61CAEFFF246FBCFF3B83B9FF081A3DA300000018000000000000
                000BC99786FFFEFCFBFFF9F2EDFFF9F2EDFFF9F0EBFFF8F2EDFFEBE7E5FF82A7
                C2FF4EAAD7FFDEFEFDFF68D4F4FF2875BEFF3F8BBEFF091B3F9E000000000000
                000ACB9C8BFFFEFDFCFFFAF3EFFFFAF4EEFFFAF3EEFFFAF1ECFFF8F2EEFFEDE9
                E7FF85ABC7FF51AEDAFFDEFEFDFF6EDDF8FF2C7BC2FF18448BFF000000000000
                0009CFA08DFFFEFEFDFFFBF5F1FFFBF5F0FFFBF4F0FFFAF3EFFFFAF3EFFFF8F4
                EFFFEFECE9FF89AECAFF54B1DCFFDEFEFDFF4FA6D4FF102C4E93000000000000
                0009D0A393FFFEFEFDFFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
                EFFFFAF6F1FFF3EFEDFF83A0B8FF357FBCFF173A598F0000000C000000000000
                0008D3A897FFFEFEFEFFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
                F1FFFBF5F0FFFAF6F3FFE2CCC4FF000000160000000600000001000000000000
                0007D3AB9AFFFFFEFEFFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
                F3FFFCF6F2FFFBF6F1FFD1A494FF0000000C0000000000000000000000000000
                0006D8AE9DFFFFFFFEFFFDF9F7FFFDF9F7FFFCF8F7FFFCF8F6FFFCF7F5FFFBF7
                F5FFFBF7F4FFFCF7F3FFD3A897FF0000000B0000000000000000000000000000
                0006D8B0A0FFFFFFFFFFFDFAF9FFFDFAF8FFFDFAF8FFFDF9F7FFFCF8F7FFFBF8
                F6FFFBF7F6FFFCF7F5FFD4AC9BFF0000000A0000000000000000000000000000
                0005D9B3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFEFEFFFEFEFEFFFFFE
                FEFFFEFEFEFFFEFEFEFFD7AE9EFF000000090000000000000000000000000000
                0003A3867AC0DBB5A5FFDAB5A4FFDAB5A4FFDAB4A4FFD9B3A3FFD9B3A3FFD9B3
                A2FFD9B2A2FFD8B2A2FFA08377C2000000060000000000000000}
              ParentFont = False
              OnClick = btnAlterarNCMClick
            end
            object btnIncluirNCM: TSpeedButton
              Left = 662
              Top = 24
              Width = 25
              Height = 21
              Hint = 'Incluir Cliente'
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                0000000000020000000A170D0738542D1894814626D193502AEA924F2AE87F45
                25D0522C17931209053000000009000000010000000000000000000000000000
                00030201011159311B97A96239FAC58957FFD6A36DFFDDAF75FFDDAF74FFD6A4
                6BFFC58956FFA46137F53C2112730000000F0000000300000000000000020201
                0110744226B9BC7C4DFFDDAE77FFDEB076FFE2B782FFE3BB87FFE3BC86FFE1B7
                82FFDEAF74FFDBAB72FFBD7E4EFF6F3E24B50000001000000002000000085C36
                2095BE8053FFE0B37CFFDFB076FFDEB177FFB78254FFAA7144FFAB7245FFBC88
                59FFDFB279FFDFB277FFDEB077FFC08253FF55321D920000000A190F0932B070
                47FADFB27DFFDFB27AFFE0B37BFFE0B57DFFA56B3FFFF5EFEAFFF8F3EEFFAB72
                45FFE2B67EFFE0B47CFFE0B47BFFDEB079FFB3734AFB130B072F613C2795CD9B
                6FFFE2B780FFE5BD89FFE7C291FFE8C393FFA56B3FFFF1E6DEFFF9F5F1FFAA71
                44FFE8C494FFE8C393FFE5BF8CFFE1B77FFFD09C6EFF5434218B935E3DD2DCB3
                83FFE3B781FFBA8659FFA97043FFAB7245FFAC7346FFF5EDE6FFFAF6F3FFAD75
                47FFB0784AFFB17A4BFFC29162FFE4B983FFDEB17EFF8E5B3BD0B0744CF2E3BF
                8FFFE4BB84FFA56B3FFFF3EBE6FFFAF6F3FFF6EFE8FFF7F0EAFFFBF7F5FFFAF7
                F4FFFAF7F3FFFAF6F2FFAB7245FFE5BD87FFE5BE8BFFAB714CEEAE764FECE9C9
                A0FFE5BE89FFA56B3FFFE0D2CAFFE1D3CCFFE3D5CFFFF2EAE4FFF8F3EFFFEADF
                D9FFE6DAD4FFE9DED9FFAA7144FFE7C08CFFEACA9DFFAE764FEE9A6A49D0E9CD
                ACFFEAC796FFB78456FFA56B3FFFA56B3FFFA56B3FFFF1EAE5FFFAF6F3FFA56B
                3FFFA56B3FFFA56B3FFFB78457FFEACA99FFEBD1ADFF996A49D46E4E3697DDBB
                9DFFEED3A9FFEECFA2FFEED2A5FFF0D6A9FFA56B3FFFF0EAE7FFFDFCFBFFA56B
                3FFFF1D6AAFFF0D5A8FFEED2A5FFEFD4A7FFE0C2A2FF6246318F1C140E2BC794
                6CFCF5E8CCFFEFD6ABFFF1D8AEFFF2DAB0FFA56B3FFFDECFC9FFDFD1CBFFA56B
                3FFFF3DCB2FFF1DBB0FFF1D8ADFFF7EACDFFC69470FA1A120D2E000000036F52
                3C92D7B08CFFF8EFD3FFF3E0B9FFF3DFB7FFB98A5FFFA56B3FFFA56B3FFFBA8A
                5FFFF4E1B9FFF4E2BDFFFAF1D5FFD9B390FF664B368C00000006000000010202
                0107906C4EB8D9B38FFFF7EDD3FFF8EED0FFF7EBC9FFF6E8C4FFF6E8C5FFF7EC
                CAFFF8EED0FFF4E8CDFFD7AF8BFF88664AB30202010B00000001000000000000
                00010202010770543F8FCFA078FCE2C4A2FFEBD7B8FFF4E9CDFFF4EACEFFECD8
                B9FFE3C5A3FFC59973F24C392A67000000060000000100000000000000000000
                000000000001000000022019122C6C543E89A47E5FCCC59770F1C19570EEA47E
                60CD6C543F8B16110D2200000003000000010000000000000000}
              OnClick = btnIncluirNCMClick
            end
            object Label3: TLabel
              Left = 716
              Top = 8
              Width = 71
              Height = 13
              Caption = 'Descri'#231#227'o NCM'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtNCMG_DESCRICAO: TcxDBTextEdit
              Left = 112
              Top = 24
              DataBinding.DataField = 'NCMG_DESCRICAO'
              DataBinding.DataSource = DMNCMGrupo.dsTB_NCM_GRUPO_TRIB
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 0
              Width = 449
            end
            object dbedtNCMG_ID: TcxDBTextEdit
              Left = 10
              Top = 24
              DataBinding.DataField = 'NCMG_ID'
              DataBinding.DataSource = DMNCMGrupo.dsTB_NCM_GRUPO_TRIB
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
              TabOrder = 1
              Width = 96
            end
            object dbedtNCMG_NCM: TJvDBComboEdit
              Left = 567
              Top = 24
              Width = 94
              Height = 21
              DataField = 'NCMG_NCM'
              DataSource = DMNCMGrupo.dsTB_NCM_GRUPO_TRIB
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
              TabOrder = 2
              OnButtonClick = dbedtNCMG_NCMButtonClick
              OnExit = dbedtNCMG_NCMExit
            end
            object edtDescricaoNCM: TcxTextEdit
              Left = 716
              Top = 24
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
              TabOrder = 3
              ExplicitWidth = 491
              Width = 495
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 288
    Top = 512
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 488
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 488
    PixelsPerInch = 96
  end
end
