inherited frmManFastReport: TfrmManFastReport
  Caption = 'Alterar relat'#243'rios do FastReport'
  ClientHeight = 165
  ClientWidth = 643
  ExplicitWidth = 649
  ExplicitHeight = 194
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 105
    Width = 643
    ExplicitTop = 90
    ExplicitWidth = 643
    inherited btnCancelar: TcxButton
      Left = 338
      Caption = 'Sair [ESC]'
      LookAndFeel.SkinName = ''
      ExplicitLeft = 338
    end
    inherited btnConfirmar: TcxButton
      Left = 439
      Caption = 'Abrir [F12]'
      LookAndFeel.SkinName = ''
      ExplicitLeft = 439
    end
    inherited btnFechar: TcxButton
      Left = 540
      LookAndFeel.SkinName = ''
      ExplicitLeft = 540
    end
  end
  inherited pnlDados: TPanel
    Width = 643
    Height = 105
    ExplicitWidth = 643
    ExplicitHeight = 90
    inherited pgcManutencao: TPageControl
      Width = 639
      Height = 101
      ExplicitWidth = 639
      ExplicitHeight = 86
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 631
        ExplicitHeight = 58
        inherited pnlDadosPrincipais: TPanel
          Width = 631
          Height = 73
          ExplicitWidth = 631
          ExplicitHeight = 58
          object pnl2: TPanel
            Left = 2
            Top = 2
            Width = 627
            Height = 70
            Align = alTop
            BevelOuter = bvNone
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpArquivoImpressao: TGroupBox
              AlignWithMargins = True
              Left = 6
              Top = 6
              Width = 615
              Height = 58
              Align = alClient
              Caption = ' | Escolha o layout a ser alterado | '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object btnArquivo: TBitBtn
                Left = 580
                Top = 25
                Width = 25
                Height = 25
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000120B0000120B00000000000000000000FF00FF078DBE
                  078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078D
                  BE078DBEFF00FFFF00FF078DBE25A1D172C7E785D7FA66CDF965CDF965CDF965
                  CDF965CDF865CDF965CDF866CEF939ADD8078DBEFF00FFFF00FF078DBE4CBCE7
                  39A8D1A0E2FB6FD4FA6FD4F96ED4FA6FD4F96FD4FA6FD4FA6FD4FA6ED4F93EB1
                  D984D7EB078DBEFF00FF078DBE72D6FA078DBEAEEAFC79DCFB79DCFB79DCFB79
                  DCFB79DCFB7ADCFB79DCFA79DCFA44B5D9AEF1F9078DBEFF00FF078DBE79DDFB
                  1899C79ADFF392E7FB84E4FB83E4FC83E4FC84E4FC83E4FC83E4FB84E5FC48B9
                  DAB3F4F9078DBEFF00FF078DBE82E3FC43B7DC65C3E0ACF0FD8DEBFC8DEBFC8D
                  EBFD8DEBFD8DEBFC8DEBFD0C85184CBBDAB6F7F96DCAE0078DBE078DBE8AEAFC
                  77DCF3229CC6FDFFFFC8F7FEC9F7FEC9F7FEC9F7FEC8F7FE0C85183CBC5D0C85
                  18DEF9FBD6F6F9078DBE078DBE93F0FE93F0FD1697C5078DBE078DBE078DBE07
                  8DBE078DBE0C851852D97F62ED9741C4650C8518078DBE078DBE078DBE9BF5FE
                  9AF6FE9AF6FE9BF5FD9BF6FE9AF6FE9BF5FE0C851846CE6C59E48858E18861EB
                  9440C1650C8518FF00FF078DBEFEFEFEA0FBFFA0FBFEA0FBFEA1FAFEA1FBFE0C
                  85180C85180C85180C851856E18447CD6E0C85180C85180C8518FF00FF078DBE
                  FEFEFEA5FEFFA5FEFFA5FEFF078CB643B7DC43B7DC43B7DC0C85184EDD7936BA
                  540C8518FF00FFFF00FFFF00FFFF00FF078DBE078DBE078DBE078DBEFF00FFFF
                  00FFFF00FFFF00FF0C851840D0650C8518FF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85182AB7432DBA490C85
                  18FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FF0C851821B5380C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C85180C8518FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C
                  85180C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                ParentFont = False
                Spacing = 2
                TabOrder = 1
                OnClick = btnArquivoClick
              end
              object edtArquivo: TEdit
                Left = 10
                Top = 27
                Width = 569
                Height = 21
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 56
    Top = 384
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 192
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 120
    Top = 392
    PixelsPerInch = 96
  end
  object dlgOpenPicPicture: TOpenPictureDialog
    Filter = 'All (*.fr3)|*.fr3'
    Left = 262
    Top = 90
  end
end
