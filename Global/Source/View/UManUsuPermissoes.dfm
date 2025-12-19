inherited FrmManUsuPermissoes: TFrmManUsuPermissoes
  Caption = 'Manuten'#231#227'o de Permiss'#245'es do Usu'#225'rio'
  ClientHeight = 465
  ClientWidth = 676
  ExplicitWidth = 688
  ExplicitHeight = 503
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 405
    Width = 676
    ExplicitTop = 404
    ExplicitWidth = 672
    inherited btnCancelar: TcxButton
      Left = 472
      LookAndFeel.SkinName = ''
      ExplicitLeft = 367
    end
    inherited btnConfirmar: TcxButton
      Left = 573
      LookAndFeel.SkinName = ''
      ExplicitLeft = 468
    end
    inherited btnFechar: TcxButton
      Left = 371
      LookAndFeel.SkinName = ''
      ExplicitLeft = 205
      ExplicitTop = 0
    end
  end
  inherited pnlDados: TPanel
    Width = 676
    Height = 405
    ExplicitWidth = 672
    ExplicitHeight = 404
    inherited pgcManutencao: TPageControl
      Width = 672
      Height = 401
      ExplicitWidth = 668
      ExplicitHeight = 400
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Permiss'#245'es do usu'#225'rio'
        ExplicitWidth = 664
        ExplicitHeight = 373
        inherited pnlDadosPrincipais: TPanel
          Width = 664
          Height = 373
          ExplicitWidth = 660
          ExplicitHeight = 372
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 660
            Height = 96
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            ExplicitWidth = 656
            object Label1: TLabel
              Left = 15
              Top = 6
              Width = 72
              Height = 13
              Caption = 'C'#243'digo Usu'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 15
              Top = 48
              Width = 41
              Height = 13
              Caption = 'Empresa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbNomeUsuario: TLabel
              Left = 140
              Top = 22
              Width = 501
              Height = 21
              AutoSize = False
              Color = clWhite
              ParentColor = False
              Transparent = False
              Layout = tlCenter
            end
            object dbedtUPER_USUARIO: TcxDBTextEdit
              Left = 15
              Top = 22
              DataBinding.DataField = 'UPER_USUARIO'
              DataBinding.DataSource = DMUsuario.dsTB_USU_PERMISSOES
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
              Width = 114
            end
            object dbcbbUPER_EMPRESA: TcxDBLookupComboBox
              Left = 15
              Top = 64
              DataBinding.DataField = 'UPER_EMPRESA'
              DataBinding.DataSource = DMUsuario.dsTB_USU_PERMISSOES
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'EMP_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'EMP_FANTASIA'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMEmpresa.dsLISTA_EMPRESA
              TabOrder = 1
              Width = 626
            end
          end
          object pnlControlePermissoes: TPanel
            Left = 2
            Top = 98
            Width = 660
            Height = 37
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Formul'#225'rios'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentBackground = False
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 656
            DesignSize = (
              660
              37)
            object btnIncluir: TBitBtn
              Left = 6
              Top = 3
              Width = 106
              Height = 30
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
              TabOrder = 0
              OnClick = btnIncluirClick
            end
            object btnExcluir: TBitBtn
              Left = 118
              Top = 3
              Width = 106
              Height = 30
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
              TabOrder = 1
              OnClick = btnExcluirClick
            end
            object btnDesmarcar: TBitBtn
              Left = 623
              Top = 6
              Width = 25
              Height = 25
              Hint = 'Desmarcar Todos'
              Anchors = [akTop, akRight]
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
              TabOrder = 4
              OnClick = btnDesmarcarClick
              ExplicitLeft = 619
            end
            object btnMarcar: TBitBtn
              Left = 592
              Top = 6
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
              TabOrder = 3
              OnClick = btnMarcarClick
              ExplicitLeft = 588
            end
            object btnImportarPerfil: TBitBtn
              Left = 412
              Top = 3
              Width = 167
              Height = 30
              Caption = 'Importar do Perfil [F9]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0001000000050000000500000002000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000010000
                0009301E136729170D6700000009000000010000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000040C08
                052B936241F2804F31F20B06042C000000040000000000000000000000000000
                00000000000000000000000000000000000000000000000000010000000E6542
                2ABACFA87DFFC69B6DFF573320BB0000000F0000000100000000000000000000
                000000000000000000000000000000000000000000010000000733211669B589
                63FFE8C691FFE8C48EFFA57651FF2C1A106B0000000800000001000000000000
                000000000000000000000000000000000000000000030D0906269B6A4BF2E7CB
                9FFFEACB98FFE9C792FFE1BE8BFF895939F20B07042900000004000000000000
                000000000000000000000000000000000000000000086B4932B7D9BE9FFFF5E5
                C9FFF2DCB8FFECCF9FFFEFD6ABFFD2B392FF5E3B25B90000000A000000000000
                00000000000000000000000000000000000000000009B68B67FFB38863FFA16E
                4AFFF2DDB8FFEED5A8FF9F6A47FFA77753FFA57551FF0000000B000000000000
                000000000000000000000000000000000000000000020000000A06040320AB7D
                5AFFF1DDB6FFEAD0A7FFA2724EFA000000170000000B00000003000000000000
                00010000000400000007000000050000000200000002000000073F2A1B77BF9A
                78FFF1DCB4FFDEC29CFF936849E00000000A0000000000000000000000010000
                00064B312089AB7D59FA3D25157F100906290F0905273B251878A07555F9DABE
                9AFFF1DFB8FFCDAC88FF5C422F93000000060000000000000000000000034D34
                2288B89273FFE3CCA8FFB38C68FF946342FF936241FFB28A68FFD8BC96FFF3E1
                BBFFE0C8A6FFB28967F5130E0A2600000002000000000000000000000004B589
                65FCE4CFB4FFF7ECD2FFF6E8CAFFF4E5C1FFF3E4BEFFF3E4C0FFF5E7C7FFE2CC
                ADFFC59E7BFF4030226400000004000000000000000000000000000000013529
                1E4DBA9572F3D7BB9BFFE7D4BAFFF3E7D0FFF3E7D0FFE7D4B9FFD5B898FFB892
                6EF53F3022600000000400000001000000000000000000000000000000000000
                00010E0B08165F493583947254C9BD916AFCBE926AFF957253CC624B368A0F0C
                091B000000030000000000000000000000000000000000000000000000000000
                0000000000000000000100000002000000030000000400000003000000020000
                0001000000000000000000000000000000000000000000000000}
              ParentFont = False
              TabOrder = 2
              OnClick = btnImportarPerfilClick
            end
          end
          object cxgrdPermissoes: TcxGrid
            Left = 2
            Top = 135
            Width = 660
            Height = 236
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            ExplicitWidth = 656
            ExplicitHeight = 235
            object cxgrdPermissoesDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMUsuario.dsTB_USU_PERMISSOES
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'UPER_FORMULARIO'
                  Column = cxgrdPermissoesDBTableView1UPER_FORMULARIO
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracDelayed
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              Styles.Selection = cxstylCorSel
              object cxgrdPermissoesDBTableView1UPER_FORMULARIO: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_FORMULARIO'
                Options.Editing = False
                Width = 81
              end
              object cxgrdPermissoesDBTableView1FORM_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'FORM_DESCRICAO'
                Options.Editing = False
                Width = 362
              end
              object cxgrdPermissoesDBTableView1UPER_INCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_INCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 42
              end
              object cxgrdPermissoesDBTableView1UPER_ALTERAR: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_ALTERAR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 42
              end
              object cxgrdPermissoesDBTableView1UPER_EXCLUIR: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_EXCLUIR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 43
              end
              object cxgrdPermissoesDBTableView1UPER_CANCELAR: TcxGridDBColumn
                DataBinding.FieldName = 'UPER_CANCELAR'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 50
              end
            end
            object cxgrdPermissoesLevel1: TcxGridLevel
              GridView = cxgrdPermissoesDBTableView1
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 568
    Top = 0
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 488
    Top = 0
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 408
    Top = 0
    PixelsPerInch = 96
  end
end
