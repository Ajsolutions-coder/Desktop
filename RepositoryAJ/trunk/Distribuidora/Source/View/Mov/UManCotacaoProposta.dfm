inherited FrmManCotacaoProposta: TFrmManCotacaoProposta
  Caption = 'Manuten'#231#227'o Proposta Cota'#231#227'o'
  ClientHeight = 440
  ClientWidth = 791
  ExplicitWidth = 803
  ExplicitHeight = 478
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 380
    Width = 791
    ExplicitTop = 379
    ExplicitWidth = 787
    inherited btnCancelar: TcxButton
      Left = 486
      LookAndFeel.SkinName = ''
      ExplicitLeft = 482
    end
    inherited btnConfirmar: TcxButton
      Left = 587
      LookAndFeel.SkinName = ''
      ExplicitLeft = 583
    end
    inherited btnFechar: TcxButton
      Left = 688
      LookAndFeel.SkinName = ''
      ExplicitLeft = 684
    end
  end
  inherited pnlDados: TPanel
    Width = 791
    Height = 380
    ExplicitWidth = 787
    ExplicitHeight = 379
    inherited pgcManutencao: TPageControl
      Width = 787
      Height = 376
      ExplicitWidth = 783
      ExplicitHeight = 375
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 779
        ExplicitHeight = 348
        inherited pnlDadosPrincipais: TPanel
          Width = 779
          Height = 348
          ExplicitWidth = 775
          ExplicitHeight = 347
          object grpItem: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 769
            Height = 65
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = 'Dados Pedido'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 765
            object lbl3: TLabel
              Left = 91
              Top = 18
              Width = 87
              Height = 13
              Caption = 'Descri'#231#227'o Produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl8: TLabel
              Left = 10
              Top = 18
              Width = 38
              Height = 13
              Caption = 'Produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 407
              Top = 18
              Width = 39
              Height = 13
              Caption = 'Unidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 478
              Top = 18
              Width = 56
              Height = 13
              Caption = 'Quantidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 563
              Top = 18
              Width = 55
              Height = 13
              Caption = 'Pre'#231'o Atual'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 658
              Top = 18
              Width = 50
              Height = 13
              Caption = 'Data limite'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtCodigoProd: TcxTextEdit
              Left = 10
              Top = 34
              Enabled = False
              StyleDisabled.TextColor = clBlack
              TabOrder = 0
              Text = 'edtCodigoProd'
              Width = 75
            end
            object edtDescricaoProd: TcxTextEdit
              Left = 91
              Top = 34
              Enabled = False
              StyleDisabled.TextColor = clBlack
              StyleDisabled.TextStyle = []
              TabOrder = 1
              Text = 'edtCodigoProd'
              Width = 310
            end
            object edtUnidProd: TcxTextEdit
              Left = 407
              Top = 34
              Enabled = False
              StyleDisabled.TextColor = clBlack
              StyleDisabled.TextStyle = []
              TabOrder = 2
              Text = 'edtCodigoProd'
              Width = 64
            end
            object edtQtdeItem: TJvCalcEdit
              Left = 478
              Top = 34
              Width = 79
              Height = 21
              DisplayFormat = ',0.000###'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 3
              DisabledTextColor = clBlack
              DecimalPlacesAlwaysShown = False
            end
            object edtValorItem: TJvCalcEdit
              Left = 563
              Top = 34
              Width = 89
              Height = 21
              DisplayFormat = ',0.00####'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 4
              DisabledTextColor = clBlack
              DecimalPlacesAlwaysShown = False
            end
            object edtDtLimite: TJvDateEdit
              Left = 658
              Top = 34
              Width = 102
              Height = 21
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 5
              DisabledTextColor = clBlack
            end
          end
          object grpObservacao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 174
            Width = 769
            Height = 169
            Margins.Top = 0
            Align = alClient
            Caption = '| Observa'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 2
            ExplicitWidth = 765
            ExplicitHeight = 168
            object dbmmoCOTP_OBSERVACAO: TcxDBMemo
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'COTP_OBSERVACAO'
              DataBinding.DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              ExplicitWidth = 755
              ExplicitHeight = 145
              Height = 146
              Width = 759
            end
          end
          object grpProposta: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 67
            Width = 769
            Height = 107
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = 'Dados Proposta'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 765
            object Label9: TLabel
              Left = 10
              Top = 18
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
            object Label14: TLabel
              Left = 658
              Top = 60
              Width = 70
              Height = 13
              Caption = 'Total Proposta'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 186
              Top = 60
              Width = 73
              Height = 13
              Caption = 'Pre'#231'o Proposta'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label18: TLabel
              Left = 91
              Top = 60
              Width = 56
              Height = 13
              Caption = 'Quantidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl17: TLabel
              Left = 91
              Top = 18
              Width = 55
              Height = 13
              Caption = 'Fornecedor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnAlterarCliente: TSpeedButton
              Left = 207
              Top = 34
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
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
              OnClick = btnAlterarClienteClick
            end
            object btnIncluirCliente: TSpeedButton
              Left = 181
              Top = 34
              Width = 25
              Height = 21
              Hint = 'Incluir Cliente'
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
              OnClick = btnIncluirClienteClick
            end
            object Label4: TLabel
              Left = 233
              Top = 18
              Width = 97
              Height = 13
              Caption = 'Nome / Raz'#227'o Social'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 10
              Top = 60
              Width = 39
              Height = 13
              Caption = 'Unidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl10: TLabel
              Left = 281
              Top = 60
              Width = 79
              Height = 13
              Caption = 'Fator convers'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 380
              Top = 60
              Width = 79
              Height = 13
              Caption = 'Qtde Convers'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 563
              Top = 60
              Width = 67
              Height = 13
              Caption = 'Pre'#231'o Unit'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 468
              Top = 60
              Width = 80
              Height = 13
              Caption = 'Qtde Convertido'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 563
              Top = 18
              Width = 86
              Height = 13
              Caption = 'Dias para entrega'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label12: TLabel
              Left = 658
              Top = 18
              Width = 84
              Height = 13
              Caption = 'Prazo Pagamento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCOTP_ID: TcxDBTextEdit
              Left = 10
              Top = 34
              DataBinding.DataField = 'COTP_ID'
              DataBinding.DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
              Enabled = False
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
              StyleDisabled.TextColor = clBlack
              TabOrder = 0
              Width = 75
            end
            object dbedtCOTP_VALOR_TOTAL: TcxDBTextEdit
              Left = 658
              Top = 76
              DataBinding.DataField = 'COTP_VALOR_TOTAL'
              DataBinding.DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlack
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 11
              Width = 102
            end
            object dbedtCOTP_VALOR_UNITARIO: TJvDBCalcEdit
              Left = 186
              Top = 76
              Width = 89
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 3
              DisplayFormat = ',0.000'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 6
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtCOTP_VALOR_UNITARIOExit
              DataField = 'COTP_VALOR_UNITARIO'
              DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
            end
            object dbedtCOTP_QUANTIDADE: TJvDBCalcEdit
              Left = 91
              Top = 76
              Width = 89
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 3
              DisplayFormat = ',0.000'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 5
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtCOTP_QUANTIDADEExit
              DataField = 'COTP_QUANTIDADE'
              DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
            end
            object dbedtCOTP_FORNECEDOR: TJvDBComboEdit
              Left = 91
              Top = 34
              Width = 89
              Height = 21
              DataField = 'COTP_FORNECEDOR'
              DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 1
              OnButtonClick = dbedtCOTP_FORNECEDORButtonClick
              OnExit = dbedtCOTP_FORNECEDORExit
            end
            object dbedtCOTP_UN: TcxDBTextEdit
              Left = 10
              Top = 76
              DataBinding.DataField = 'COTP_UN'
              DataBinding.DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlack
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 4
              Width = 75
            end
            object dbcbbCOTP_FATOR_CONVERSAO: TJvDBComboBox
              Left = 281
              Top = 76
              Width = 93
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'COTP_FATOR_CONVERSAO'
              DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'MULTIPLICAR'
                'DIVIDIR')
              ParentFont = False
              TabOrder = 7
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'M'
                'D')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnExit = dbcbbCOTP_FATOR_CONVERSAOExit
            end
            object dbedtCOTP_QTDE_CONVERSAO: TJvDBCalcEdit
              Left = 380
              Top = 76
              Width = 82
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 3
              DisplayFormat = ',0.000'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 8
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtCOTP_QTDE_CONVERSAOExit
              DataField = 'COTP_QTDE_CONVERSAO'
              DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
            end
            object dbedtCOTP_VALOR_UNIT_CONVERTIDO: TJvDBCalcEdit
              Left = 563
              Top = 76
              Width = 89
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 3
              DisplayFormat = ',0.000'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 10
              DisabledTextColor = clBlack
              DecimalPlacesAlwaysShown = True
              DataField = 'COTP_VALOR_UNIT_CONVERTIDO'
              DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
            end
            object dbedtCOTP_QTDE_CONVERTIDO: TJvDBCalcEdit
              Left = 468
              Top = 76
              Width = 89
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 3
              DisplayFormat = ',0.000'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 9
              DisabledTextColor = clBlack
              DecimalPlacesAlwaysShown = True
              DataField = 'COTP_QTDE_CONVERTIDO'
              DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
            end
            object dbedtCOTP_DIAS_ENTREGAR: TJvDBCalcEdit
              Left = 563
              Top = 34
              Width = 89
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtCOTP_QUANTIDADEExit
              DataField = 'COTP_DIAS_ENTREGAR'
              DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
            end
            object dbedtCOTP_PRAZO_PAGTO: TJvDBCalcEdit
              Left = 658
              Top = 34
              Width = 102
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtCOTP_QUANTIDADEExit
              DataField = 'COTP_PRAZO_PAGTO'
              DataSource = DMCotacao.dsTB_COTACAO_PROPOSTA
            end
            object edtNomeFornecedor: TcxTextEdit
              Left = 233
              Top = 34
              Enabled = False
              StyleDisabled.Color = clWhite
              StyleDisabled.TextColor = clBlack
              StyleDisabled.TextStyle = []
              TabOrder = 12
              Width = 324
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
