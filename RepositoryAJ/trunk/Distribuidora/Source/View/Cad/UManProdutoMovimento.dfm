inherited FrmManProdutoMovimento: TFrmManProdutoMovimento
  Caption = 'Manuten'#231#227'o Acerto Estoque'
  ClientHeight = 301
  ClientWidth = 596
  ExplicitWidth = 612
  ExplicitHeight = 340
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 241
    Width = 596
    ExplicitTop = 266
    ExplicitWidth = 596
    inherited btnCancelar: TcxButton
      Left = 291
      LookAndFeel.SkinName = ''
      ExplicitLeft = 291
    end
    inherited btnConfirmar: TcxButton
      Left = 392
      LookAndFeel.SkinName = ''
      ExplicitLeft = 392
    end
    inherited btnFechar: TcxButton
      Left = 493
      LookAndFeel.SkinName = ''
      ExplicitLeft = 493
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 596
    Height = 241
    ExplicitWidth = 596
    ExplicitHeight = 266
    inherited pgcManutencao: TPageControl
      Width = 592
      Height = 237
      ExplicitWidth = 592
      ExplicitHeight = 262
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 584
        ExplicitHeight = 209
        inherited pnlDadosPrincipais: TPanel
          Width = 584
          Height = 209
          ExplicitWidth = 584
          ExplicitHeight = 234
          object grpProduto: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 574
            Height = 61
            Align = alTop
            Caption = '| Produto |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 10
              Top = 16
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
            object lbl2: TLabel
              Left = 111
              Top = 16
              Width = 87
              Height = 13
              Caption = 'Descri'#231#227'o Produto'
              FocusControl = dbedtPRD_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 457
              Top = 16
              Width = 78
              Height = 13
              Caption = 'Estoque Atual'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dbedtPRD_CODIGO: TcxDBTextEdit
              Left = 10
              Top = 32
              DataBinding.DataField = 'PRD_CODIGO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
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
              Width = 95
            end
            object dbedtPRD_DESCRICAO: TcxDBTextEdit
              Left = 111
              Top = 32
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
              Enabled = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 339
            end
            object dbedtESTOQUE_PRODUTO: TcxDBCurrencyEdit
              Left = 456
              Top = 32
              TabStop = False
              DataBinding.DataField = 'ESTOQUE_PRODUTO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Style.BorderColor = clWindowFrame
              Style.BorderStyle = ebsFlat
              Style.Color = clCream
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.HotTrack = True
              Style.Shadow = False
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 106
            end
          end
          object grpEstoque: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 139
            Width = 574
            Height = 65
            Margins.Top = 0
            Align = alClient
            Caption = '| Movimentar Estoque |'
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
            TabStop = True
            ExplicitLeft = 15
            ExplicitHeight = 111
            object lbl5: TLabel
              Left = 232
              Top = 20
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
            object lbl10: TLabel
              Left = 121
              Top = 20
              Width = 90
              Height = 13
              Caption = 'Tipo de Movimento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 10
              Top = 20
              Width = 78
              Height = 13
              Caption = 'Data Movimento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 344
              Top = 20
              Width = 41
              Height = 13
              Caption = 'Historico'
              FocusControl = dbedtPRDM_HISTORICO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPRDM_QUANTIDADE: TJvDBCalcEdit
              Left = 232
              Top = 36
              Width = 106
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
              TabOrder = 2
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRDM_QUANTIDADEExit
              DataField = 'PRDM_QUANTIDADE'
            end
            object dbcbbPRDM_TIPO: TJvDBComboBox
              Left = 121
              Top = 36
              Width = 105
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PRDM_TIPO'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ACERTO'
                'SA'#205'DA'
                'ENTRADA')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'ACE'
                'SAI'
                'ENT')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPRDM_DT_MOVIMENTO: TJvDBDateEdit
              Left = 10
              Top = 36
              Width = 105
              Height = 21
              DataField = 'PRDM_DT_MOVIMENTO'
              CheckOnExit = True
              ShowNullDate = False
              TabOrder = 0
              OnExit = dbedtPRDM_DT_MOVIMENTOExit
            end
            object dbedtPRDM_HISTORICO: TcxDBTextEdit
              Left = 344
              Top = 36
              DataBinding.DataField = 'PRDM_HISTORICO'
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.TextStyle = []
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 218
            end
          end
          object gprVariacao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 72
            Width = 574
            Height = 64
            Align = alTop
            Caption = '| Varia'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object dbedtPRDM_VARIACAO: TJvDBComboEdit
              Left = 10
              Top = 28
              Width = 100
              Height = 21
              DataField = 'PRDM_VARIACAO'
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
              TabOrder = 0
              OnButtonClick = dbedtPRDM_VARIACAOButtonClick
              OnExit = dbedtPRDM_VARIACAOExit
            end
            object edtDescricaoVariacao: TcxTextEdit
              Left = 114
              Top = 27
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 1
              Width = 448
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 648
    Top = 384
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 688
    Top = 320
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 720
    Top = 352
    PixelsPerInch = 96
  end
end
