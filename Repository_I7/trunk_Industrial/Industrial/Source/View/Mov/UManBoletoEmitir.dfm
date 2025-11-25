inherited FrmManBoletoEmitir: TFrmManBoletoEmitir
  Caption = 'Emitir Boleto'
  ClientHeight = 214
  ClientWidth = 596
  ExplicitWidth = 602
  ExplicitHeight = 243
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 168
    Width = 596
    ExplicitTop = 168
    ExplicitWidth = 596
    inherited btnFechar: TBitBtn
      Left = 463
      ExplicitLeft = 463
    end
    inherited btnCancelar: TBitBtn
      Left = 338
      ExplicitLeft = 338
    end
    inherited btnConfirmar: TBitBtn
      Left = 463
      ExplicitLeft = 463
    end
  end
  inherited pnlDados: TPanel
    Width = 596
    Height = 168
    ExplicitWidth = 596
    ExplicitHeight = 168
    inherited pgcManutencao: TPageControl
      Width = 592
      Height = 164
      ExplicitWidth = 592
      ExplicitHeight = 164
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 584
        ExplicitHeight = 136
        inherited pnlDadosPrincipais: TPanel
          Width = 584
          Height = 136
          ExplicitWidth = 584
          ExplicitHeight = 136
          object grp2: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 574
            Height = 57
            Align = alTop
            Caption = '| Op'#231#245'es de Conta |'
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
              AlignWithMargins = True
              Left = 8
              Top = 18
              Align = alClient
              Alignment = alCenterCenter
              ParentFont = False
              Properties.Columns = 33
              Properties.Items = <
                item
                  Caption = 'Utilizar Conta da Forma de Pagamento'
                end
                item
                  Caption = 'Informar a Conta que o Boleto ser'#225' emitido'
                end>
              Properties.OnChange = rdgrpOpcoesPropertiesChange
              ItemIndex = 0
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clNavy
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 31
              Width = 558
            end
          end
          object grpDadosConta: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 68
            Width = 574
            Height = 62
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Dados Conta Banc'#225'ria|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            DesignSize = (
              574
              62)
            object Label6: TLabel
              Left = 160
              Top = 15
              Width = 38
              Height = 13
              Caption = 'Ag'#234'ncia'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 80
              Top = 15
              Width = 59
              Height = 13
              Caption = 'N'#186' da Conta'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 240
              Top = 15
              Width = 29
              Height = 13
              Caption = 'Banco'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 8
              Top = 15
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
            object Label3: TLabel
              Left = 458
              Top = 15
              Width = 45
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Conv'#234'nio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtBanco: TcxTextEdit
              Left = 240
              Top = 31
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
              TabOrder = 1
              Width = 212
            end
            object edtAgencia: TcxTextEdit
              Left = 160
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 2
              Width = 74
            end
            object edtConta: TcxTextEdit
              Left = 80
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              Width = 74
            end
            object edtConvenio: TcxTextEdit
              Left = 458
              Top = 31
              Anchors = [akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 4
              Width = 109
            end
            object edtConfBoleto: TJvComboEdit
              Left = 8
              Top = 31
              Width = 66
              Height = 21
              Alignment = taCenter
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
              TabOrder = 0
              Text = ''
              OnButtonClick = edtConfBoletoButtonClick
              OnExit = edtConfBoletoExit
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 104
    Top = 392
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 64
    Top = 384
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 384
    PixelsPerInch = 96
  end
end
