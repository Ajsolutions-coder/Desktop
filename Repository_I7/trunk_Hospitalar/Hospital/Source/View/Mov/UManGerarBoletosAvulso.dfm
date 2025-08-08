inherited FrmManGerarBoletosAvulso: TFrmManGerarBoletosAvulso
  Caption = 'Gerar Boletos'
  ClientHeight = 553
  ClientWidth = 613
  ExplicitWidth = 619
  ExplicitHeight = 582
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 493
    Width = 613
    ExplicitTop = 507
    ExplicitWidth = 613
    inherited btnCancelar: TcxButton
      Left = 355
      LookAndFeel.SkinName = ''
      ExplicitLeft = 355
    end
    inherited btnConfirmar: TcxButton
      Left = 480
      LookAndFeel.SkinName = ''
      ExplicitLeft = 480
    end
    inherited btnFechar: TcxButton
      Left = 480
      LookAndFeel.SkinName = ''
      ExplicitLeft = 480
    end
  end
  inherited pnlDados: TPanel
    Width = 613
    Height = 493
    ExplicitWidth = 613
    ExplicitHeight = 507
    inherited pgcManutencao: TPageControl
      Width = 609
      Height = 489
      ExplicitWidth = 609
      ExplicitHeight = 503
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 601
        ExplicitHeight = 475
        inherited pnlDadosPrincipais: TPanel
          Width = 601
          Height = 461
          ExplicitWidth = 601
          ExplicitHeight = 475
          object pnlRecebimento: TPanel
            Left = 2
            Top = 2
            Width = 597
            Height = 457
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            ExplicitHeight = 471
            object pnlGrid: TPanel
              Left = 2
              Top = 148
              Width = 593
              Height = 307
              Align = alClient
              Caption = 'pnlGrid'
              TabOrder = 2
              ExplicitHeight = 321
              object cxgrdRecebimentos: TcxGrid
                Left = 1
                Top = 1
                Width = 591
                Height = 319
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxgrdbtblvwRECEBIMENTOS: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  DataController.DataSource = DMRecebimento.dsBOLETO_AVULSO
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'REC_SEQ'
                      Column = cxgrdbtblvwRECEBIMENTOSREC_SEQ
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'REC_VALOR'
                      Column = cxgrdbtblvwRECEBIMENTOSREC_VALOR
                    end>
                  DataController.Summary.SummaryGroups = <>
                  OptionsData.CancelOnExit = False
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Inserting = False
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxgrdbtblvwRECEBIMENTOSREC_SEQ: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_SEQ'
                    Options.Editing = False
                    Width = 58
                  end
                  object cxgrdbtblvwRECEBIMENTOSREC_DOCUMENTO: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DOCUMENTO'
                    Options.Editing = False
                    Width = 111
                  end
                  object cxgrdbtblvwRECEBIMENTOSREC_DT_VENCIMENTO: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                    Width = 104
                  end
                  object cxgrdbtblvwRECEBIMENTOSREC_VALOR: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_VALOR'
                    Styles.Content = cxstylCor3
                    Width = 108
                  end
                end
                object cxGridLevel1: TcxGridLevel
                  GridView = cxgrdbtblvwRECEBIMENTOS
                end
              end
            end
            object pnlGerar: TPanel
              Left = 2
              Top = 75
              Width = 593
              Height = 73
              Align = alTop
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 1
              object btnParcelar: TcxButton
                AlignWithMargins = True
                Left = 460
                Top = 7
                Width = 126
                Height = 59
                Align = alRight
                Caption = 'Gerar [F2]'
                LookAndFeel.NativeStyle = True
                OptionsImage.Glyph.Data = {
                  B60D0000424DB60D000000000000360000002800000030000000180000000100
                  180000000000800D000000000000000000000000000000000000FFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF05793AEDF8F2FFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  8F8F8FF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFF0E824563CE9D108447EFF9F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFF919191A6A6A6929292F8F8F8FFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0D844472D1A76DD0A466CE9F0F87
                  47E8F4ECFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF919191A8A8A8
                  A8A8A8A6A6A6929292F5F5F5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0D
                  864480D7B07ED5AE76D2A96DD0A465CD9F108947EBF6EEFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFF919191ABABABAAAAAAA9A9A9A8A8A8A6A6A6929292F6F6F6FF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFF04823D8FDAB98FDAB986D8B37DD5AE74D2A86ACF
                  A261CC9D0F8B48EEF7F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF909090ADADADADADADACACAC
                  AAAAAAA9A9A9A7A7A7A6A6A6929292F7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0C88469CDFC19F
                  E0C398DDBF8EDBB885D7B27AD4AB6FD1A665CE9F5CCB9A0F8D4AEEF7F1FFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FF929292AFAFAFB0B0B0AFAFAFADADADABABABAAAAAAA8A8A8A6A6A6A5A5A593
                  9393F7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFF098C47A5E1C6ADE4CCA7E2C89FDFC395DCBC8AD9B67ED6AE72D1
                  A868CEA05ECB9A57C9970E904CCBE3CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFF929292B1B1B1B2B2B2B1B1B1B0B0B0AEAEAE
                  ACACACAAAAAAA8A8A8A7A7A7A5A5A5A4A4A4939393E6E6E6FFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF099048A7E2C8B8E7D2B5E6D0AE
                  E4CCA4E1C699DDBF26B46688D9B475D2A96ACFA260CC9B57C99651C794048C41
                  D5E9D6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF929292B1B1
                  B1B4B4B4B3B3B3B2B2B2B0B0B0AFAFAF9A9A9AACACACA9A9A9A7A7A7A5A5A5A4
                  A4A4A3A3A3919191EBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  079347A1E1C4B8E7D2BEE9D6B7E7D3AFE5CDA3E0C60D964AFFFFFF1FAD5F83D7
                  B26BD0A260CC9C58C99651C89351C7930E974DDAECDBFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFF929292B0B0B0B4B4B4B5B5B5B4B4B4B2B2B2B0B0B0949494
                  FFFFFF989898ABABABA7A7A7A6A6A6A4A4A4A3A3A3A3A3A3949494EEEEEEFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFF0291438FDBB9AEE4CCB4E6D0B8E7D2B5E6D0A7
                  E2C80B974BFFFFFFFFFFFFFFFFFF1FAD5F7CD5AD60CC9C57CA9651C89350C792
                  51C7920E984EDDEEDEFFFFFFFFFFFFFFFFFFFFFFFF919191ADADADB2B2B2B3B3
                  B3B4B4B4B3B3B3B1B1B1939393FFFFFFFFFFFFFFFFFF989898AAAAAAA6A6A6A4
                  A4A4A3A3A3A3A3A3A3A3A3949494EFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  19A359A0E0C3AEE4CCB0E4CDA4E1C51DA35BFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FF23B16373D1A856C99650C7924FC7914FC79251C791119C51DEEFDFFFFFFFFF
                  FFFFFFFFFFFFFFFF979797B0B0B0B2B2B2B2B2B2B0B0B0979797FFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFF999999A9A9A9A4A4A4A3A3A3A3A3A3A3A3A3A3A3A39595
                  95F0F0F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1CA75C9DDFC2A6E2C7109F51FF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF23B1636BD0A24FC7924FC792
                  50C79250C79250C791139E53E3F2E5FFFFFFFFFFFFFFFFFFFFFFFF979797AFAF
                  AFB1B1B1959595FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF999999A7
                  A7A7A3A3A3A3A3A3A3A3A3A3A3A3A3A3A3959595F2F2F2FFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFF1AA85A16A557FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFF24B36563CD9E50C7924FC79250C79250C79251C7920C9B4DFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFF979797969696FFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9A9A9AA6A6A6A3A3A3A3A3A3A3A3A3A3A3
                  A3A3A3A3949494FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF20AF615FCC9A
                  4FC79250C79251C893088D46FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFF999999A5A5A5A3A3A3A3A3A3A3A3A3929292FFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFF1BAA5C5ACA9853C8940A964BFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF989898A5A5A5A3A3A39393
                  93FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  11A052139F53FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFF959595959595FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
                OptionsImage.NumGlyphs = 2
                TabOrder = 4
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                OnClick = btnParcelarClick
              end
              object grpQtde: TGroupBox
                AlignWithMargins = True
                Left = 170
                Top = 7
                Width = 83
                Height = 59
                Align = alLeft
                Caption = '| Qtde |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                DesignSize = (
                  83
                  59)
                object edtParcelas: TJvCalcEdit
                  Left = 10
                  Top = 25
                  Width = 63
                  Height = 21
                  Alignment = taCenter
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Anchors = [akLeft, akTop, akRight]
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 0
                  Value = 1.000000000000000000
                  DecimalPlacesAlwaysShown = False
                end
              end
              object grpVencimento: TGroupBox
                AlignWithMargins = True
                Left = 259
                Top = 7
                Width = 83
                Height = 59
                Align = alLeft
                Caption = '| Dia Vcto |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 2
                DesignSize = (
                  83
                  59)
                object edtVencimento: TJvCalcEdit
                  Left = 10
                  Top = 25
                  Width = 63
                  Height = 21
                  Alignment = taCenter
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Anchors = [akLeft, akTop, akRight]
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 0
                  DecimalPlacesAlwaysShown = False
                end
              end
              object grpValor: TGroupBox
                AlignWithMargins = True
                Left = 348
                Top = 7
                Width = 106
                Height = 59
                Align = alLeft
                Caption = '| Valor Boleto |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 3
                DesignSize = (
                  106
                  59)
                object edtValor: TJvCalcEdit
                  Left = 10
                  Top = 25
                  Width = 86
                  Height = 21
                  Alignment = taCenter
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Anchors = [akLeft, akTop, akRight]
                  ParentFont = False
                  TabOrder = 0
                  DecimalPlacesAlwaysShown = True
                end
              end
              object grpMes: TGroupBox
                AlignWithMargins = True
                Left = 7
                Top = 7
                Width = 157
                Height = 59
                Align = alLeft
                Caption = '| Mes/Ano Inicial |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                DesignSize = (
                  157
                  59)
                object cbbMes: TJvComboBox
                  Left = 10
                  Top = 25
                  Width = 85
                  Height = 21
                  Anchors = [akLeft, akTop, akRight]
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  Text = ''
                  Items.Strings = (
                    'JANEIRO'
                    'FEVEREIRO'
                    'MAR'#199'O'
                    'ABRIL'
                    'MAIO'
                    'JUNHO'
                    'JULHO'
                    'AGOSTO'
                    'SETEMBRO'
                    'OUTUBRO'
                    'NOVEMBRO'
                    'DEZEMBRO')
                end
                object edtAno: TJvCalcEdit
                  Left = 98
                  Top = 25
                  Width = 49
                  Height = 21
                  Alignment = taCenter
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Anchors = [akLeft, akTop, akRight]
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 1
                  DecimalPlacesAlwaysShown = False
                end
              end
            end
            object pnlCliente: TPanel
              Left = 2
              Top = 2
              Width = 593
              Height = 73
              Align = alTop
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 0
              object grpCliente: TGroupBox
                AlignWithMargins = True
                Left = 7
                Top = 7
                Width = 579
                Height = 59
                Align = alClient
                Caption = '| Cliente |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                DesignSize = (
                  579
                  59)
                object edtCodigoCliente: TJvComboEdit
                  Left = 10
                  Top = 25
                  Width = 86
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
                  OnButtonClick = edtCodigoClienteButtonClick
                  OnExit = edtCodigoClienteExit
                end
                object edtNomeCliente: TcxTextEdit
                  Left = 99
                  Top = 25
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
                  Width = 470
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 104
    Top = 280
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 248
    Top = 296
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
