inherited FrmRelValoresRecebidos: TFrmRelValoresRecebidos
  Caption = 'Relat'#243'rio Valores Recebidos'
  ClientHeight = 245
  ClientWidth = 535
  ExplicitWidth = 541
  ExplicitHeight = 274
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 199
    Width = 535
    ExplicitTop = 199
    ExplicitWidth = 530
    inherited btnCancelar: TBitBtn
      Left = 277
      ExplicitLeft = 272
    end
    inherited btnConfirmar: TBitBtn
      Left = 402
      OnClick = btnConfirmarClick
      ExplicitLeft = 397
    end
  end
  inherited pnlDados: TPanel
    Width = 535
    Height = 199
    ExplicitWidth = 530
    ExplicitHeight = 199
    inherited pgcManutencao: TPageControl
      Width = 531
      Height = 195
      ExplicitWidth = 526
      ExplicitHeight = 195
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 518
        ExplicitHeight = 167
        inherited pnlFiltros: TPanel
          Width = 523
          Height = 167
          ExplicitWidth = 518
          ExplicitHeight = 167
          object Panel1: TPanel
            Left = 2
            Top = 2
            Width = 519
            Height = 87
            Margins.Left = 0
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBackground = False
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            ExplicitWidth = 514
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 280
              Top = 8
              Width = 231
              Height = 71
              Align = alRight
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
              ExplicitLeft = 275
              object Label3: TLabel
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
              object Label4: TLabel
                Left = 118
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
                Width = 102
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
                Left = 118
                Top = 37
                Width = 102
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
            object grpOrigem: TGroupBox
              AlignWithMargins = True
              Left = 132
              Top = 8
              Width = 142
              Height = 71
              Align = alLeft
              Caption = '| Origem |'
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
              object cbbOrigem: TJvComboBox
                Left = 10
                Top = 34
                Width = 122
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                ItemHeight = 13
                TabOrder = 0
                Text = 'TODAS'
                Items.Strings = (
                  'TODAS'
                  'CUPOM'
                  'PRE-VENDAS'
                  'BD.RECEBIMENTO'
                  'VENDA')
                ItemIndex = 0
              end
            end
            object grpTipo: TGroupBox
              AlignWithMargins = True
              Left = 8
              Top = 8
              Width = 118
              Height = 71
              Align = alLeft
              Caption = '| Informe o Tipo |'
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
              object cbbTipoRelatorio: TJvComboBox
                Left = 10
                Top = 34
                Width = 96
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                ItemHeight = 13
                TabOrder = 0
                Text = 'ANAL'#205'TICO'
                Items.Strings = (
                  'SINT'#201'TICO'
                  'ANAL'#205'TICO')
                ItemIndex = 1
              end
            end
          end
          object grpProduto: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 92
            Width = 513
            Height = 70
            Align = alClient
            Caption = '| Usu'#225'rio |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 508
            DesignSize = (
              513
              70)
            object edtUsuario: TJvComboEdit
              Left = 10
              Top = 32
              Width = 88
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
              OnButtonClick = edtUsuarioButtonClick
              OnExit = edtUsuarioExit
            end
            object edtNomeUsuario: TcxTextEdit
              Left = 104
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
              ExplicitWidth = 388
              Width = 393
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 688
        ExplicitHeight = 167
        inherited pnlConfRDPrint: TPanel
          Width = 523
          Height = 167
          ExplicitWidth = 688
          ExplicitHeight = 167
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
