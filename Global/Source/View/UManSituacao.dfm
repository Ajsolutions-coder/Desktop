inherited FrmManSituacao: TFrmManSituacao
  Caption = 'Manuten'#231#227'o de Situa'#231#227'o'
  ClientHeight = 327
  ClientWidth = 481
  ExplicitWidth = 497
  ExplicitHeight = 366
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 267
    Width = 481
    ExplicitTop = 267
    ExplicitWidth = 481
    inherited btnCancelar: TcxButton
      Left = 176
      LookAndFeel.SkinName = ''
      ExplicitLeft = 176
    end
    inherited btnConfirmar: TcxButton
      Left = 277
      LookAndFeel.SkinName = ''
      ExplicitLeft = 277
    end
    inherited btnFechar: TcxButton
      Left = 378
      LookAndFeel.SkinName = ''
      ExplicitLeft = 378
    end
    inherited btn1: TBitBtn
      Left = 56
      Top = 6
      DoubleBuffered = True
      ExplicitLeft = 56
      ExplicitTop = 6
    end
  end
  inherited pnlDados: TPanel
    Width = 481
    Height = 267
    ExplicitWidth = 481
    ExplicitHeight = 267
    inherited pgcManutencao: TPageControl
      Width = 477
      Height = 263
      ExplicitWidth = 477
      ExplicitHeight = 263
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 469
        ExplicitHeight = 235
        inherited pnlDadosPrincipais: TPanel
          Width = 469
          Height = 235
          ExplicitWidth = 469
          ExplicitHeight = 235
          object grpObservacao: TGroupBox
            AlignWithMargins = True
            Left = 190
            Top = 97
            Width = 274
            Height = 133
            Align = alClient
            Caption = 'Mensagem WhatsApp'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object dbmmoSIT_OBSERVACAO: TcxDBMemo
              AlignWithMargins = True
              Left = 5
              Top = 15
              Margins.Top = 0
              Align = alClient
              DataBinding.DataField = 'SIT_OBSERVACAO'
              DataBinding.DataSource = DMSituacao.dsTB_SITUACAO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ScrollBars = ssVertical
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 113
              Width = 264
            end
          end
          object pnlTopo: TPanel
            Left = 2
            Top = 2
            Width = 465
            Height = 92
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlTopo'
            ShowCaption = False
            TabOrder = 0
            object Label1: TLabel
              Left = 8
              Top = 8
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
            object Label2: TLabel
              Left = 225
              Top = 8
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Color = clBtnFace
              FocusControl = dbedtSIT_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label3: TLabel
              Left = 107
              Top = 50
              Width = 99
              Height = 13
              Caption = 'Descri'#231#227'o Impress'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 8
              Top = 50
              Width = 50
              Height = 13
              Caption = 'Impress'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label21: TLabel
              Left = 107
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
            object Label8: TLabel
              Left = 331
              Top = 50
              Width = 76
              Height = 13
              Caption = 'Cor da Situa'#231#227'o'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object btnAlterarSubgrupo: TSpeedButton
              Left = 437
              Top = 66
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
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
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
              NumGlyphs = 2
              ParentFont = False
              OnClick = btnAlterarSubgrupoClick
            end
            object dbedtSIT_ID: TcxDBTextEdit
              Left = 8
              Top = 24
              DataBinding.DataField = 'SIT_ID'
              DataBinding.DataSource = DMSituacao.dsTB_SITUACAO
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
              Width = 93
            end
            object dbedtSIT_DESCRICAO: TcxDBTextEdit
              Left = 225
              Top = 24
              DataBinding.DataField = 'SIT_DESCRICAO'
              DataBinding.DataSource = DMSituacao.dsTB_SITUACAO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Color = clWhite
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 1
              Width = 232
            end
            object dbedtSIT_ARQUIVO_IMP: TJvDBComboEdit
              Left = 8
              Top = 66
              Width = 93
              Height = 21
              DataField = 'SIT_ARQUIVO_IMP'
              DataSource = DMSituacao.dsTB_SITUACAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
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
              TabOrder = 2
              OnButtonClick = dbedtSIT_ARQUIVO_IMPButtonClick
              OnExit = dbedtSIT_ARQUIVO_IMPExit
            end
            object edtRelatorio: TcxTextEdit
              Left = 107
              Top = 66
              AutoSize = False
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taLeftJustify
              Properties.CharCase = ecUpperCase
              Properties.HideSelection = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = []
              TabOrder = 3
              Height = 21
              Width = 214
            end
            object dbcbbSIT_STATUS: TJvDBComboBox
              Left = 107
              Top = 24
              Width = 112
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'SIT_STATUS'
              DataSource = DMSituacao.dsTB_SITUACAO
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
              TabOrder = 4
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbcSIT_COR: TcxDBColorComboBox
              Left = 327
              Top = 66
              DataBinding.DataField = 'SIT_COR'
              DataBinding.DataSource = DMSituacao.dsTB_SITUACAO
              Properties.ColorDialogShowFull = True
              Properties.ColorDialogType = cxcdtAdvanced
              Properties.CustomColors = <>
              Properties.MaxMRUColors = 255
              Properties.ShowDescriptions = False
              TabOrder = 5
              Width = 112
            end
          end
          object pnl1: TPanel
            Left = 2
            Top = 94
            Width = 185
            Height = 139
            Align = alLeft
            TabOrder = 2
            object pnl2: TPanel
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 177
              Height = 61
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 0
              object grp1: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 171
                Height = 55
                Align = alClient
                Caption = 'Utilizar em'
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
                TabOrder = 0
                object chckSIT_PEDIDO_COMPRA: TcxDBCheckBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 21
                  Margins.Left = 0
                  Margins.Right = 0
                  Align = alTop
                  Caption = 'Pedido de Compra'
                  DataBinding.DataField = 'SIT_PEDIDO_COMPRA'
                  DataBinding.DataSource = DMSituacao.dsTB_SITUACAO
                  ParentFont = False
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.TransparentBorder = False
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clBtnText
                  TabOrder = 0
                end
              end
            end
            object chckSIT_WHATSUP: TcxDBCheckBox
              AlignWithMargins = True
              Left = 12
              Top = 71
              Margins.Left = 0
              Margins.Right = 0
              Caption = 'Enviar situa'#231#227'o Whatsapp'
              DataBinding.DataField = 'SIT_WHATSUP'
              DataBinding.DataSource = DMSituacao.dsTB_SITUACAO
              ParentFont = False
              Properties.MultiLine = True
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 1
              Width = 145
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 64
    Top = 320
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 136
    Top = 336
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 208
    Top = 336
    PixelsPerInch = 96
  end
  object ColorDialog: TColorDialog
    Left = 352
    Top = 29
  end
end
