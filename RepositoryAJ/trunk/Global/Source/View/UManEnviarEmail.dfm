inherited FrmManEnviaEmail: TFrmManEnviaEmail
  Caption = 'Enviar e-mail'
  ClientHeight = 526
  ClientWidth = 821
  OnDestroy = FormDestroy
  ExplicitWidth = 833
  ExplicitHeight = 564
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 466
    Width = 821
    ExplicitTop = 359
    ExplicitWidth = 817
    inherited btnCancelar: TcxButton
      Left = 516
      LookAndFeel.SkinName = ''
      ExplicitLeft = 512
    end
    inherited btnConfirmar: TcxButton
      Left = 617
      LookAndFeel.SkinName = ''
      ExplicitLeft = 613
      ExplicitTop = 2
    end
    inherited btnFechar: TcxButton
      Left = 718
      LookAndFeel.SkinName = ''
      ExplicitLeft = 714
    end
  end
  inherited pnlDados: TPanel
    Width = 821
    Height = 466
    ExplicitWidth = 817
    ExplicitHeight = 359
    inherited pgcManutencao: TPageControl
      Width = 817
      Height = 462
      ExplicitWidth = 813
      ExplicitHeight = 355
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 809
        ExplicitHeight = 434
        inherited pnlDadosPrincipais: TPanel
          Width = 809
          Height = 434
          ExplicitWidth = 805
          ExplicitHeight = 327
          object pnlLeft: TPanel
            Left = 2
            Top = 2
            Width = 327
            Height = 430
            Align = alLeft
            BevelOuter = bvNone
            Caption = 'pnlLeft'
            ShowCaption = False
            TabOrder = 0
            ExplicitHeight = 323
            object grp2: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 321
              Height = 58
              Align = alTop
              Caption = '| Op'#231#245'es Envio |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              object rdgrpOpcoes: TcxRadioGroup
                Left = 5
                Top = 15
                Align = alClient
                Alignment = alCenterCenter
                ParentFont = False
                Properties.Columns = 33
                Properties.Items = <
                  item
                    Caption = 'Destinat'#225'rios'
                  end
                  item
                    Caption = 'Contador'
                  end
                  item
                    Caption = 'Informar e-mail'
                  end>
                Properties.OnEditValueChanged = rdgrpOpcoesPropertiesEditValueChanged
                ItemIndex = 0
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TextColor = clNavy
                Style.IsFontAssigned = True
                TabOrder = 0
                Height = 38
                Width = 311
              end
            end
            object grpDestinatario: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 67
              Width = 321
              Height = 360
              Align = alClient
              Caption = '| Destinat'#225'rios |'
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
              TabOrder = 1
              ExplicitHeight = 253
              object btnIncluirDestinatario: TSpeedButton
                Left = 265
                Top = 20
                Width = 25
                Height = 21
                Hint = 'r'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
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
                OnClick = btnIncluirDestinatarioClick
              end
              object btnExcluiDestinatario: TSpeedButton
                Left = 291
                Top = 20
                Width = 25
                Height = 21
                Hint = 'r'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36050000424D3605000000000000360400002800000010000000100000000100
                  0800000000000001000000000000000000000001000000010000FF00FF000000
                  9A00012AF200002CF600002CF8000733F6000031FE000431FE000134FF000C3C
                  FF00123BF100103BF400143EF400103DFB001743F6001B46F6001C47F6001D48
                  F6001342FF001A47F8001847FF00174AFD001A48F9001D4BFF001A4CFF001D50
                  FF00224DF100224CF400204BF800214CF800214EFC002550F4002D59F4002655
                  FA002355FF002659FF002E5BF9002C5FFF00325DF1003B66F3003664FA00386B
                  FF004071FA004274FF00497AFC00000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000010100
                  00000000000101000000000001150B010000000001040601000000000113180B
                  010000010306030100000000000110180B010104060301000000000000000111
                  190D060603010000000000000000000118120D05010000000000000000000001
                  1D181312010000000000000000000124241D1D19110100000000000000012829
                  2401011F191F010000000000012A2A26010000011F231D0100000000012C2701
                  00000000011F1901000000000001010000000000000101000000000000000000
                  0000000000000000000000000000000000000000000000000000}
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                OnClick = btnExcluiDestinatarioClick
              end
              object mmoListaDestinatarios: TcxMemo
                Left = 5
                Top = 22
                Align = alBottom
                Anchors = [akLeft, akTop, akRight, akBottom]
                Enabled = False
                Lines.Strings = (
                  '')
                ParentFont = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clDefault
                TabOrder = 0
                ExplicitHeight = 226
                Height = 333
                Width = 311
              end
              object edtDestinatarioEmail: TcxTextEdit
                Left = 5
                Top = 20
                ParentFont = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 1
                OnKeyDown = edtDestinatarioEmailKeyDown
                Width = 259
              end
            end
          end
          object grpEmail: TGroupBox
            AlignWithMargins = True
            Left = 332
            Top = 5
            Width = 472
            Height = 424
            Align = alClient
            Caption = '| E-mail |'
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
            TabOrder = 1
            ExplicitWidth = 468
            ExplicitHeight = 317
            DesignSize = (
              472
              424)
            object lbl4: TLabel
              Left = 5
              Top = 15
              Width = 39
              Height = 13
              Caption = 'Assunto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 5
              Top = 57
              Width = 51
              Height = 13
              Caption = 'Mensagem'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnPesquisarAssuntos: TSpeedButton
              Left = 426
              Top = 31
              Width = 25
              Height = 21
              Anchors = [akTop, akRight]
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
              ParentShowHint = False
              ShowHint = True
              OnClick = btnPesquisarAssuntosClick
              ExplicitLeft = 442
            end
            object lbl8: TLabel
              Left = 6
              Top = 312
              Width = 72
              Height = 13
              Anchors = [akRight, akBottom]
              Caption = 'Outros Anexos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnAnexar: TSpeedButton
              Left = 404
              Top = 312
              Width = 25
              Height = 21
              Anchors = [akRight, akBottom]
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36050000424D3605000000000000360400002800000010000000100000000100
                0800000000000001000000000000000000000001000000010000FF00FF00811E
                0000892300008D270000922A0000952D0000982F0000993100009C3201009E34
                00009D350400A2360000A63A0000A93B0000AA3C0000AC3E0000AF400000B041
                0000B5440000C14E0000CE5B0300CE5E0700D0610700DD6B0600000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0B0B0B0B000000000000000000000E130C01010B0E0700000000000000071701
                00000000001002000000000000071600000B1106000007000000000000071600
                070E070E06000B000000000000071600110000070E0007000000000000071600
                0E00000E0B000B0000000000000716000E0000100B0007000000000000071600
                0E0000100700060000000000000716000E00000E0B0000000000000000071600
                10000011070000000000000000071600020000110B0000000000000000071600
                0000000E0700000000000000000717000000000E070000000000000000001413
                00000E0E00000000000000000000001104040400000000000000}
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              OnClick = btnAnexarClick
              ExplicitLeft = 416
              ExplicitTop = 242
            end
            object btnExcluirAnexo: TSpeedButton
              Left = 430
              Top = 312
              Width = 25
              Height = 21
              Anchors = [akRight, akBottom]
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36050000424D3605000000000000360400002800000010000000100000000100
                0800000000000001000000000000000000000001000000010000FF00FF000000
                9A00012AF200002CF600002CF8000733F6000031FE000431FE000134FF000C3C
                FF00123BF100103BF400143EF400103DFB001743F6001B46F6001C47F6001D48
                F6001342FF001A47F8001847FF00174AFD001A48F9001D4BFF001A4CFF001D50
                FF00224DF100224CF400204BF800214CF800214EFC002550F4002D59F4002655
                FA002355FF002659FF002E5BF9002C5FFF00325DF1003B66F3003664FA00386B
                FF004071FA004274FF00497AFC00000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000010100
                00000000000101000000000001150B010000000001040601000000000113180B
                010000010306030100000000000110180B010104060301000000000000000111
                190D060603010000000000000000000118120D05010000000000000000000001
                1D181312010000000000000000000124241D1D19110100000000000000012829
                2401011F191F010000000000012A2A26010000011F231D0100000000012C2701
                00000000011F1901000000000001010000000000000101000000000000000000
                0000000000000000000000000000000000000000000000000000}
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              OnClick = btnExcluirAnexoClick
              ExplicitLeft = 442
              ExplicitTop = 242
            end
            object mmoMensagem: TcxMemo
              Left = 5
              Top = 73
              Anchors = [akLeft, akTop, akRight, akBottom]
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Height = 233
              Width = 446
            end
            object cbbAssunto: TcxLookupComboBox
              Left = 5
              Top = 31
              ParentFont = False
              Properties.AutoSelect = False
              Properties.DropDownListStyle = lsEditList
              Properties.HideSelection = False
              Properties.KeyFieldNames = 'MAIL_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'MAIL_ASSUNTO'
                end>
              Properties.ListOptions.RowSelect = False
              Properties.ListOptions.ShowHeader = False
              Properties.ListOptions.SyncMode = True
              Properties.OnEditValueChanged = cbbAssuntoPropertiesEditValueChanged
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 434
            end
            object mmoListaAnexos: TcxMemo
              Left = 5
              Top = 346
              Align = alBottom
              Enabled = False
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clDefault
              TabOrder = 2
              ExplicitTop = 263
              Height = 73
              Width = 462
            end
            object cbJPG: TCheckBox
              Left = 5
              Top = 329
              Width = 462
              Height = 17
              Align = alBottom
              Caption = 'Enviar Relat'#243'rio em Formato JPEG'
              TabOrder = 3
              Visible = False
              ExplicitTop = 246
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 32
    Top = 408
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 32
    Top = 408
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 32
    Top = 392
    PixelsPerInch = 96
  end
  object dlgOpen: TOpenDialog
    Left = 424
    Top = 248
  end
end
