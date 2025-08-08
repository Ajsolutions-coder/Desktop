inherited FrmManHospedagemPrazo: TFrmManHospedagemPrazo
  Caption = 'Hospedagem - Prazo'
  ClientHeight = 553
  ClientWidth = 571
  ExplicitWidth = 577
  ExplicitHeight = 582
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 507
    Width = 571
    ExplicitTop = 507
    ExplicitWidth = 571
    inherited btnFechar: TBitBtn
      Left = 438
      ExplicitLeft = 438
    end
    inherited btnCancelar: TBitBtn
      Left = 313
      ExplicitLeft = 313
    end
    inherited btnConfirmar: TBitBtn
      Left = 438
      ExplicitLeft = 438
    end
  end
  inherited pnlDados: TPanel
    Width = 571
    Height = 507
    ExplicitWidth = 571
    ExplicitHeight = 507
    inherited pgcManutencao: TPageControl
      Width = 567
      Height = 503
      ExplicitWidth = 567
      ExplicitHeight = 503
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 559
        ExplicitHeight = 475
        inherited pnlDadosPrincipais: TPanel
          Width = 559
          Height = 475
          ExplicitWidth = 559
          ExplicitHeight = 475
          object grpRecContabil: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 68
            Width = 549
            Height = 402
            Align = alClient
            Caption = '| Parcelas |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object pnlRecebimento: TPanel
              Left = 2
              Top = 15
              Width = 545
              Height = 385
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
              object cxgrdRecebimentos: TcxGrid
                Left = 2
                Top = 2
                Width = 541
                Height = 381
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
                  DataController.DataSource = DMHospedagem.dsRECEBIMENTO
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
                    Width = 58
                  end
                  object cxgrdbtblvwRECEBIMENTOSREC_DOCUMENTO: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DOCUMENTO'
                    Width = 111
                  end
                  object cxgrdbtblvwRECEBIMENTOSREC_DIAS: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DIAS'
                    Width = 66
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
          end
          object pnlControle: TPanel
            Left = 2
            Top = 2
            Width = 555
            Height = 63
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlControle'
            ShowCaption = False
            TabOrder = 1
            object Label31: TLabel
              Left = 80
              Top = 1
              Width = 30
              Height = 19
              Caption = 'Dias'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 9
              Top = 1
              Width = 57
              Height = 19
              Caption = 'Parcelas'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 152
              Top = 1
              Width = 111
              Height = 19
              Caption = 'Valor '#224' parcelar'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtIntervaloDias: TJvCalcEdit
              Left = 80
              Top = 23
              Width = 65
              Height = 27
              Alignment = taCenter
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 1
              DecimalPlacesAlwaysShown = False
            end
            object edtParcelas: TJvCalcEdit
              Left = 9
              Top = 23
              Width = 65
              Height = 27
              Alignment = taCenter
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 0
              Value = 1.000000000000000000
              DecimalPlacesAlwaysShown = False
            end
            object edtValor: TJvCalcEdit
              Left = 152
              Top = 23
              Width = 150
              Height = 27
              Alignment = taCenter
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              DecimalPlacesAlwaysShown = True
            end
            object btnParcelar: TcxButton
              Left = 429
              Top = 2
              Width = 124
              Height = 59
              Align = alRight
              Caption = 'Parcelar [F1]'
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
              TabOrder = 3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnParcelarClick
              ExplicitLeft = 430
              ExplicitTop = 1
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
