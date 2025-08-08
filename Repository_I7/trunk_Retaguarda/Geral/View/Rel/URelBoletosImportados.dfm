inherited FrmRelBoletosImportados: TFrmRelBoletosImportados
  Caption = 'Relat'#243'rio Boletos Processados'
  ClientHeight = 289
  ClientWidth = 596
  ExplicitWidth = 612
  ExplicitHeight = 328
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 229
    Width = 596
    ExplicitTop = 244
    ExplicitWidth = 600
    inherited btnCancelar: TBitBtn
      Left = 341
      ExplicitLeft = 341
    end
    inherited btnConfirmar: TBitBtn
      Left = 467
      OnClick = btnConfirmarClick
      ExplicitLeft = 467
    end
  end
  inherited pnlDados: TPanel
    Width = 596
    Height = 229
    ExplicitWidth = 600
    ExplicitHeight = 244
    inherited pgcManutencao: TPageControl
      Width = 596
      Height = 226
      ExplicitWidth = 596
      ExplicitHeight = 240
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 588
        ExplicitHeight = 198
        inherited pnlFiltros: TPanel
          Width = 588
          Height = 198
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 588
          ExplicitHeight = 212
          object pnl2: TPanel
            Left = 5
            Top = 88
            Width = 578
            Height = 121
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object grpCliente: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 564
              Height = 107
              Align = alClient
              Caption = '| Conv'#234'nio |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                560
                107)
              object lbl3: TLabel
                Left = 10
                Top = 59
                Width = 45
                Height = 13
                Caption = 'Conv'#234'nio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 126
                Top = 59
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
              object lbl5: TLabel
                Left = 241
                Top = 59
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
              object edtCodigoConvenio: TJvComboEdit
                Left = 10
                Top = 32
                Width = 44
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
                OnButtonClick = edtCodigoConvenioButtonClick
                OnExit = edtCodigoConvenioExit
              end
              object edtDescricaoConvenio: TcxTextEdit
                Left = 57
                Top = 32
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
                ExplicitWidth = 497
                Width = 493
              end
              object edtConvenio: TcxTextEdit
                Left = 10
                Top = 75
                Anchors = [akLeft, akTop, akRight]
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
                ExplicitWidth = 110
                Width = 106
              end
              object edtAgencia: TcxTextEdit
                Left = 126
                Top = 75
                Anchors = [akLeft, akTop, akRight]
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
                ExplicitWidth = 109
                Width = 105
              end
              object edtConta: TcxTextEdit
                Left = 241
                Top = 75
                Anchors = [akLeft, akTop, akRight]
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
                ExplicitWidth = 313
                Width = 309
              end
            end
          end
          object pnl1: TPanel
            Left = 5
            Top = 5
            Width = 574
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitWidth = 578
            object grpTipoData: TGroupBox
              AlignWithMargins = True
              Left = 187
              Top = 7
              Width = 134
              Height = 69
              Align = alLeft
              Caption = '| Tipo Data |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cbbTipoData: TJvComboBox
                Left = 10
                Top = 31
                Width = 115
                Height = 22
                Hint = 
                  'PROCESSADO - Data que o arquivo foi processado no sistema.'#13#10'ARQU' +
                  'IVO - Data que o arquivo foi disponibilizado.'#13#10'BAIXA - Data da b' +
                  'aixa do t'#237'tulo.'#13#10'VENCIMENTO - Data de vencimento do t'#237'tulo.'
                Style = csOwnerDrawFixed
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                TabOrder = 0
                Text = 'PROCESSAMENTO'
                Items.Strings = (
                  'PROCESSAMENTO'
                  'ARQUIVO'
                  'BAIXA'
                  'VENCIMENTO')
                ItemIndex = 0
              end
            end
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 327
              Top = 7
              Width = 240
              Height = 69
              Align = alClient
              Caption = '| Informe o per'#237'odo da consulta |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 2
              ExplicitWidth = 244
              object lbl1: TLabel
                Left = 10
                Top = 22
                Width = 53
                Height = 13
                Caption = 'Data Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 125
                Top = 22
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
              object edtDataInicial: TJvDateEdit
                Left = 10
                Top = 37
                Width = 109
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
                OnExit = edtDataInicialExit
              end
              object edtDataFinal: TJvDateEdit
                Left = 125
                Top = 37
                Width = 109
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
              end
            end
            object grpStatus: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 174
              Height = 69
              Align = alLeft
              Caption = '| Status |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cbbStatus: TJvComboBox
                Left = 10
                Top = 31
                Width = 154
                Height = 22
                Style = csOwnerDrawFixed
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                Text = 'PROCESSADOS (TODOS)'
                Items.Strings = (
                  'PROCESSADOS (TODOS)'
                  'BAIXADOS'
                  'DESCONTADOS'
                  'RETORNO DESCONTO'
                  'N'#195'O PROCESSADOS'
                  'ENTRADA CONFIRMADA'
                  'ENTRADA REJEITADA')
                ItemIndex = 0
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 584
        ExplicitHeight = 197
        inherited pnlConfRDPrint: TPanel
          Width = 588
          Height = 212
          ExplicitWidth = 588
          ExplicitHeight = 212
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
