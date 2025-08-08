inherited FrmManGerarBoletosAvulso: TFrmManGerarBoletosAvulso
  Caption = 'Gerar Boletos'
  ClientHeight = 630
  ClientWidth = 613
  ExplicitWidth = 625
  ExplicitHeight = 668
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 570
    Width = 613
    ExplicitTop = 569
    ExplicitWidth = 609
    inherited btnCancelar: TcxButton
      Left = 308
      LookAndFeel.SkinName = ''
      ExplicitLeft = 304
    end
    inherited btnConfirmar: TcxButton
      Left = 409
      LookAndFeel.SkinName = ''
      ExplicitLeft = 405
    end
    inherited btnFechar: TcxButton
      Left = 510
      LookAndFeel.SkinName = ''
      ExplicitLeft = 506
    end
  end
  inherited pnlDados: TPanel
    Width = 613
    Height = 570
    ExplicitWidth = 609
    ExplicitHeight = 569
    inherited pgcManutencao: TPageControl
      Width = 609
      Height = 566
      ExplicitWidth = 605
      ExplicitHeight = 565
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 601
        ExplicitHeight = 538
        inherited pnlDadosPrincipais: TPanel
          Width = 601
          Height = 538
          ExplicitWidth = 597
          ExplicitHeight = 537
          object pnlRecebimento: TPanel
            Left = 2
            Top = 2
            Width = 597
            Height = 534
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
            ExplicitWidth = 593
            ExplicitHeight = 533
            object pnlGrid: TPanel
              Left = 2
              Top = 221
              Width = 593
              Height = 311
              Align = alClient
              Caption = 'pnlGrid'
              TabOrder = 2
              ExplicitWidth = 589
              ExplicitHeight = 310
              object cxgrdRecebimentos: TcxGrid
                Left = 1
                Top = 1
                Width = 591
                Height = 309
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                ExplicitWidth = 587
                ExplicitHeight = 308
                object cxgrdbtblvwRECEBIMENTOS: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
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
              Top = 148
              Width = 593
              Height = 73
              Align = alTop
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 1
              ExplicitWidth = 589
              object btnParcelar: TcxButton
                AlignWithMargins = True
                Left = 460
                Top = 7
                Width = 126
                Height = 59
                Align = alRight
                Caption = 'Gerar [F2]'
                LookAndFeel.NativeStyle = True
                OptionsImage.Glyph.SourceDPI = 96
                OptionsImage.Glyph.Data = {
                  424D361200000000000036000000280000003000000018000000010020000000
                  000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000579
                  3AFFEDF8F2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008F8F
                  8FFFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000E8245FF63CE
                  9DFF108447FFEFF9F3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00919191FFA6A6
                  A6FF929292FFF8F8F8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000D8444FF72D1A7FF6DD0
                  A4FF66CE9FFF0F8747FFE8F4ECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00919191FFA8A8A8FFA8A8
                  A8FFA6A6A6FF929292FFF5F5F5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000D8644FF80D7B0FF7ED5AEFF76D2
                  A9FF6DD0A4FF65CD9FFF108947FFEBF6EEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00919191FFABABABFFAAAAAAFFA9A9
                  A9FFA8A8A8FFA6A6A6FF929292FFF6F6F6FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF0004823DFF8FDAB9FF8FDAB9FF86D8B3FF7DD5
                  AEFF74D2A8FF6ACFA2FF61CC9DFF0F8B48FFEEF7F1FFFFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00909090FFADADADFFADADADFFACACACFFAAAA
                  AAFFA9A9A9FFA7A7A7FFA6A6A6FF929292FFF7F7F7FFFFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF000C8846FF9CDFC1FF9FE0C3FF98DDBFFF8EDBB8FF85D7
                  B2FF7AD4ABFF6FD1A6FF65CE9FFF5CCB9AFF0F8D4AFFEEF7F1FFFFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00929292FFAFAFAFFFB0B0B0FFAFAFAFFFADADADFFABAB
                  ABFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5A5FF939393FFF7F7F7FFFFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00098C47FFA5E1C6FFADE4CCFFA7E2C8FF9FDFC3FF95DCBCFF8AD9
                  B6FF7ED6AEFF72D1A8FF68CEA0FF5ECB9AFF57C997FF0E904CFFCBE3CCFFFFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00929292FFB1B1B1FFB2B2B2FFB1B1B1FFB0B0B0FFAEAEAEFFACAC
                  ACFFAAAAAAFFA8A8A8FFA7A7A7FFA5A5A5FFA4A4A4FF939393FFE6E6E6FFFFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00099048FFA7E2C8FFB8E7D2FFB5E6D0FFAEE4CCFFA4E1C6FF99DDBFFF26B4
                  66FF88D9B4FF75D2A9FF6ACFA2FF60CC9BFF57C996FF51C794FF048C41FFD5E9
                  D6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00929292FFB1B1B1FFB4B4B4FFB3B3B3FFB2B2B2FFB0B0B0FFAFAFAFFF9A9A
                  9AFFACACACFFA9A9A9FFA7A7A7FFA5A5A5FFA4A4A4FFA3A3A3FF919191FFEBEB
                  EBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000793
                  47FFA1E1C4FFB8E7D2FFBEE9D6FFB7E7D3FFAFE5CDFFA3E0C6FF0D964AFFFFFF
                  FF001FAD5FFF83D7B2FF6BD0A2FF60CC9CFF58C996FF51C893FF51C793FF0E97
                  4DFFDAECDBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009292
                  92FFB0B0B0FFB4B4B4FFB5B5B5FFB4B4B4FFB2B2B2FFB0B0B0FF949494FFFFFF
                  FF00989898FFABABABFFA7A7A7FFA6A6A6FFA4A4A4FFA3A3A3FFA3A3A3FF9494
                  94FFEEEEEEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00029143FF8FDB
                  B9FFAEE4CCFFB4E6D0FFB8E7D2FFB5E6D0FFA7E2C8FF0B974BFFFFFFFF00FFFF
                  FF00FFFFFF001FAD5FFF7CD5ADFF60CC9CFF57CA96FF51C893FF50C792FF51C7
                  92FF0E984EFFDDEEDEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00919191FFADAD
                  ADFFB2B2B2FFB3B3B3FFB4B4B4FFB3B3B3FFB1B1B1FF939393FFFFFFFF00FFFF
                  FF00FFFFFF00989898FFAAAAAAFFA6A6A6FFA4A4A4FFA3A3A3FFA3A3A3FFA3A3
                  A3FF949494FFEFEFEFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0019A3
                  59FFA0E0C3FFAEE4CCFFB0E4CDFFA4E1C5FF1DA35BFFFFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF0023B163FF73D1A8FF56C996FF50C792FF4FC791FF4FC7
                  92FF51C791FF119C51FFDEEFDFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF009797
                  97FFB0B0B0FFB2B2B2FFB2B2B2FFB0B0B0FF979797FFFFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00999999FFA9A9A9FFA4A4A4FFA3A3A3FFA3A3A3FFA3A3
                  A3FFA3A3A3FF959595FFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF001CA75CFF9DDFC2FFA6E2C7FF109F51FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF0023B163FF6BD0A2FF4FC792FF4FC792FF50C7
                  92FF50C792FF50C791FF139E53FFE3F2E5FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00979797FFAFAFAFFFB1B1B1FF959595FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00999999FFA7A7A7FFA3A3A3FFA3A3A3FFA3A3
                  A3FFA3A3A3FFA3A3A3FF959595FFF2F2F2FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF001AA85AFF16A557FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0024B365FF63CD9EFF50C792FF4FC7
                  92FF50C792FF50C792FF51C792FF0C9B4DFFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00979797FF969696FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A9A9AFFA6A6A6FFA3A3A3FFA3A3
                  A3FFA3A3A3FFA3A3A3FFA3A3A3FF949494FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0020AF61FF5FCC9AFF4FC7
                  92FF50C792FF51C893FF088D46FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00999999FFA5A5A5FFA3A3
                  A3FFA3A3A3FFA3A3A3FF929292FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001BAA5CFF5ACA
                  98FF53C894FF0A964BFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00989898FFA5A5
                  A5FFA3A3A3FF939393FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0011A0
                  52FF139F53FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009595
                  95FF959595FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                OptionsImage.NumGlyphs = 2
                TabOrder = 4
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                OnClick = btnParcelarClick
                ExplicitLeft = 456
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
              Height = 146
              Align = alTop
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 0
              ExplicitWidth = 589
              object grpCliente: TGroupBox
                AlignWithMargins = True
                Left = 7
                Top = 7
                Width = 579
                Height = 58
                Align = alTop
                Caption = '| Cliente |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                ExplicitWidth = 575
                DesignSize = (
                  579
                  58)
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
                  ExplicitWidth = 466
                  Width = 470
                end
              end
              object grpRepresentada: TGroupBox
                AlignWithMargins = True
                Left = 7
                Top = 71
                Width = 579
                Height = 58
                Align = alTop
                Caption = '| Representada |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                ExplicitWidth = 575
                DesignSize = (
                  579
                  58)
                object edtCodigoRepresentada: TJvComboEdit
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
                  OnButtonClick = edtCodigoRepresentadaButtonClick
                  OnExit = edtCodigoRepresentadaExit
                end
                object edtNomeRepresentada: TcxTextEdit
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
                  ExplicitWidth = 466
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
