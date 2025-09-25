inherited FrmManBoletoRetorno: TFrmManBoletoRetorno
  Caption = 'Manuten'#231#227'o de Boletos Banc'#225'rios - Retorno'
  ClientHeight = 626
  ClientWidth = 1285
  OnClose = FormClose
  ExplicitWidth = 1297
  ExplicitHeight = 664
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 566
    Width = 1285
    Caption = '| Processando |'
    Font.Style = [fsBold]
    ExplicitTop = 565
    ExplicitWidth = 1281
    inherited btnCancelar: TcxButton
      AlignWithMargins = True
      Left = 675
      Top = 5
      Width = 149
      Height = 50
      Margins.Left = 0
      LookAndFeel.SkinName = ''
      ExplicitLeft = 671
      ExplicitTop = 5
      ExplicitWidth = 149
      ExplicitHeight = 50
    end
    inherited btnConfirmar: TcxButton
      AlignWithMargins = True
      Left = 523
      Top = 5
      Width = 149
      Height = 50
      Margins.Left = 0
      LookAndFeel.SkinName = ''
      ExplicitLeft = 518
      ExplicitTop = 5
      ExplicitWidth = 149
      ExplicitHeight = 50
    end
    inherited btnFechar: TcxButton
      AlignWithMargins = True
      Left = 1131
      Top = 5
      Width = 149
      Height = 50
      Margins.Left = 0
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1130
      ExplicitTop = 5
      ExplicitWidth = 149
      ExplicitHeight = 50
    end
    inherited btn1: TBitBtn
      TabOrder = 4
    end
    object pbProgresso: TcxProgressBar
      AlignWithMargins = True
      Left = 2
      Top = 14
      ParentFont = False
      Position = 100.000000000000000000
      Properties.BarStyle = cxbsAnimationLEDs
      Properties.BeginColor = 54056
      Properties.EndColor = 54056
      Properties.OverloadBeginColor = clBlue
      Properties.OverloadEndColor = clBlue
      Properties.PeakColor = clBlue
      Properties.PeakValue = 100.000000000000000000
      Properties.ShowTextStyle = cxtsText
      Properties.SolidTextColor = True
      Properties.Text = 'Processando'
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.LookAndFeel.NativeStyle = True
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.NativeStyle = True
      StyleFocused.LookAndFeel.NativeStyle = True
      StyleHot.LookAndFeel.NativeStyle = True
      TabOrder = 3
      Width = 634
    end
    object btnImprimir: TcxButton
      AlignWithMargins = True
      Left = 979
      Top = 5
      Width = 149
      Height = 50
      Margins.Left = 0
      Align = alRight
      Caption = 'Imprimir Retorno [F8]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 48
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnImprimirClick
      ExplicitLeft = 977
    end
    object btnBaixarBoletas: TcxButton
      AlignWithMargins = True
      Left = 827
      Top = 5
      Width = 149
      Height = 50
      Margins.Left = 0
      Align = alRight
      Caption = 'Processar Arquivo [F9]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 66
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 6
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnBaixarBoletasClick
      ExplicitLeft = 824
    end
  end
  inherited pnlDados: TPanel
    Width = 1285
    Height = 566
    ExplicitWidth = 1281
    ExplicitHeight = 565
    inherited pgcManutencao: TPageControl
      Width = 1281
      Height = 562
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitWidth = 1277
      ExplicitHeight = 561
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1273
        ExplicitHeight = 534
        inherited pnlDadosPrincipais: TPanel
          Width = 1273
          Height = 534
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 1269
          ExplicitHeight = 533
          object grp1: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 5
            Width = 1257
            Height = 55
            Align = alTop
            Caption = '| Arquivo Retorno |'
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
            ExplicitWidth = 1253
            object btnAbrirArquivoRetorno: TBitBtn
              Left = 1104
              Top = 15
              Width = 148
              Height = 35
              Align = alRight
              Caption = 'Abrir Arquivo [F1]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                F6060000424DF606000000000000360000002800000018000000180000000100
                180000000000C0060000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FF0082C10082C10082C10082C1FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF0588C472C7E950C6F62DAFE7169CD70082C100
                82C10082C10082C1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0284C25BB8DD93E2FE52CC
                FF5AD0FF5CD1FF5CD0FF48C4F71C9FDA0083C20082C10082C10082C10082C1FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0082C1
                1F9ACEAAE2F653CCFF54CCFE55CCFE55CCFE56CCFF59D0FF5FD4FF5ED3FF58CE
                FF41BDF21197D30082C10082C10082C1FF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FF0082C10F93CA76C6E57FDCFF54CEFE56CEFE56CEFE56CEFE56CEFE
                56CEFE56CEFE58CFFE5BD1FF60D5FF5FD4FF5DD1FF5CD1FF0082C1FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF0082C11C9DD130A4D4ABE9FA56D3FE5CD4FE5C
                D4FE5CD4FE5CD4FE5CD4FE5CD4FE5CD4FE5BD4FE5BD4FE5BD4FE5DD5FF62D8FF
                4AC5F60082C1FF00FFFF00FFFF00FFFF00FFFF00FF0082C138B1E00E91C998D9
                EF76E1FF62D9FE62DAFE62DAFE62DAFE62DAFE62DAFE62DAFE62DAFE62DAFE62
                DAFE63DCFE63DAFE43C4EF0082C1FF00FFFF00FFFF00FFFF00FFFF00FF0082C1
                45BBEA0F92CC43B0D9A9F0FE63E0FE68E1FE67E1FE67E1FE67E1FE67E1FE67E1
                FE67E1FE67E1FE67E1FE68E1FE6AE2FE43C6ED74E9FF0082C1FF00FFFF00FFFF
                00FFFF00FF0082C14AC1F227A4DD1697CCADE9F674EAFF6BE7FF6BE7FF6BE7FF
                6BE7FF6CE7FF6CE7FF6CE7FF6CE7FF6CE7FF6DE7FF6FE9FF4ACEEF7EF2FF0082
                C1FF00FFFF00FFFF00FFFF00FF0082C14EC4F63BB4EF0F91CB58BCE0B5FBFF7A
                F4FF7AF4FF79F3FF74F0FF6FEFFF6FEEFF72EEFF72EEFF72EEFF72EEFF75EFFF
                4FD4EF7DF6FF80F8FF0082C1FF00FFFF00FFFF00FF0082C15CC9FB41B8FA27A5
                E21091C9A3DEEFC2F0F8C4F2F8C5F3F8C9F7FBA6FAFE83F6FF76F3FF78F3FF79
                F3FF7AF4FF50C2A4046B0B72E3D78EFFFF2BB0D90082C1FF00FFFF00FF0082C1
                72D0FF44BFFF49BFFE189ADA0588C60689C60689C60689C60A8CC675CBE6D9FC
                FEB2F8FF8FF6FF8CF6FF6AD3C1046B0B22A13D046B0B96EFE5A1FBFC0082C1FF
                00FFFF00FF0082C181D9FF4CC6FF52C7FE51C7FE4EC4FE49C0FA46BFF741BAF2
                2FACE50A8CC932A5D3D5F4FAE1FBFF9DE0D3046B0B31C05846E57D29B049046B
                0BCAF3EB98E2F20082C1FF00FF0082C188E2FF55D1FF5BD3FE5BD3FE5BD3FE5A
                D1FE59D1FE58D1FE58D0FE46C0F30D92CE0D8FC973C0CB046B0B2AB54B41DE73
                3FD86F42E07627AB45046B0BD0EDEA0082C1FF00FF0082C191EAFF5BDDFF62DD
                FF62DDFF62DDFF62DDFF63DDFF63DDFF63DDFF63DAFF57D3FA28A5C5046B0B19
                982E31C75736CE603BD4693FD86E40DA721E9A37046B0B007FB2FF00FF0082C1
                96F3FF64E7FF6BE6FF6BE6FF6BE6FF6BE6FF6AE6FF66E6FF62E6FF63E6FF64E6
                FF046B0B046B0B046B0B046B0B28B74835CF5F3BD569046B0B046B0B046B0B04
                6B0BFF00FF0082C1B7FFFF68F2FF76F2FF76F2FF76F2FF75F2FF74F0FF89FCFF
                A4FFFF9AFFFF99FFFF90F7F08FFAF68CFBF8339C5C1DA4352FCA5531C657046B
                0BFF00FFFF00FFFF00FFFF00FF0082C18ED7EB89FCFF70FBFF77FBFF77FBFF77
                FBFF81FCFF6CE1F20082C10082C10082C10082C10082C10082C1016C49189F2E
                29C44B20AA3A046B0BFF00FFFF00FFFF00FFFF00FFFF00FF0082C1E6FFFFAAFF
                FFAAFFFFAAFFFFAFFFFF86F2FA0082C1FF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FF046B0B18A42D22BA3E046B0BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF0082C10082C10082C10082C10082C10082C1FF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF046B0B16A929149D27046B0BFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF046B0B098E130D991C046B0BFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FF046B0B046B0B047E0A05810C046B0B
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF046B0B046B0B046B0B046B0B04
                6B0BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 0
              OnClick = btnAbrirArquivoRetornoClick
            end
            object edtArquivoRetorno: TcxTextEdit
              Left = 10
              Top = 24
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 1088
            end
          end
          object grp5: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 66
            Width = 1257
            Height = 460
            Align = alClient
            Caption = '| Boletos do Arquivo Retorno |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 1253
            ExplicitHeight = 459
            object cxgrdRetorno: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 18
              Width = 1247
              Height = 379
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 1243
              ExplicitHeight = 378
              object cxgrdbtblvwRetorno: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnCustomDrawCell = cxgrdbtblvwRetornoCustomDrawCell
                DataController.DataSource = DMBoleto.dsRETORNO
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'BOL_ID'
                    Column = cxgrdbclmncxgrdbtblvw1RET_STATUS
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'RET_VALOR_DOCUMENTO'
                    Column = cxgrdbclmnGridDBTableView1RET_VALOR_DOCUMENTO
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'RET_VALOR_RECEBIDO'
                    Column = cxgrdbclmnGridDBTableView1RET_VALOR_RECEBIDO
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracDelayed
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdbclmncxgrdbtblvw1RET_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_STATUS'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = DMBase.ilCirculosStatus
                  Properties.Items = <
                    item
                      Description = 'ENTRADA CONFIRMADA'
                      ImageIndex = 1
                      Value = 'EC'
                    end
                    item
                      Description = 'ENTRADA RECUSADA'
                      ImageIndex = 4
                      Value = 'ER'
                    end
                    item
                      Description = 'PROCESSADO'
                      ImageIndex = 1
                      Value = 'PR'
                    end
                    item
                      Description = 'DESCONTADO'
                      ImageIndex = 6
                      Value = 'DS'
                    end
                    item
                      Description = 'RETORNO DESCONTO'
                      ImageIndex = 3
                      Value = 'RD'
                    end
                    item
                      Description = 'N'#194'O PROCESSADO'
                      ImageIndex = 2
                      Value = 'NN'
                    end
                    item
                      Description = 'AGUARDANDO PROCESSAMENTO'
                      ImageIndex = 0
                      Value = 'BX'
                    end>
                  Properties.ShowDescriptions = False
                  Width = 41
                end
                object cxgrdbclmncxgrdbtblvw1RET_SITUACAO: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_SITUACAO'
                  FooterAlignmentHorz = taLeftJustify
                  GroupSummaryAlignment = taLeftJustify
                  Width = 239
                end
                object cxgrdbclmnRET_COD_CLIENTE: TcxGridDBColumn
                  Caption = 'C'#243'd. Cliente'
                  DataBinding.FieldName = 'RET_COD_CLIENTE'
                  Width = 65
                end
                object gridItensDBTableViewRetornoRET_NOME_CLIENTE: TcxGridDBColumn
                  Caption = 'Cliente'
                  DataBinding.FieldName = 'RET_NOME_CLIENTE'
                  Width = 242
                end
                object cxgrdbclmncxgrdbtblvw1RET_ID: TcxGridDBColumn
                  Caption = 'Rec.'
                  DataBinding.FieldName = 'RET_ID'
                  Width = 54
                end
                object cxgrdbclmnGridDBTableView1RET_NOSSO_NUMERO: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_NOSSO_NUMERO'
                  Width = 105
                end
                object cxgrdbclmncxgrdbtblvw1RET_DT_VENCIMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_DT_VENCIMENTO'
                end
                object cxgrdbtblvwRetornoRET_DT_BAIXA: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_DT_BAIXA'
                  Width = 73
                end
                object cxgrdbclmncxgrdbtblvw1RET_COBRAR_JUROS: TcxGridDBColumn
                  Caption = 'Mora/Juros'
                  DataBinding.FieldName = 'RET_COBRAR_JUROS'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.Items = <
                    item
                      Description = 'SIM'
                      ImageIndex = 0
                      Value = 'S'
                    end
                    item
                      Description = 'N'#195'O'
                      Value = 'N'
                    end>
                  Width = 65
                end
                object cxgrdbclmnGridDBTableView1RET_VALOR_DOCUMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_VALOR_DOCUMENTO'
                  Styles.Content = cxstylCor3
                  Width = 72
                end
                object cxgrdbclmncxgrdbtblvw1RET_VALOR_MULTA: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_VALOR_MULTA'
                  Styles.Content = cxstylCor3
                  Width = 67
                end
                object cxgrdbclmncxgrdbtblvw1RET_VALOR_JUROS: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_VALOR_JUROS'
                  Styles.Content = cxstylCor3
                  Width = 70
                end
                object cxgrdbclmncxgrdbtblvw1RET_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_VALOR_TOTAL'
                  Styles.Content = cxstylCor3
                  Width = 68
                end
                object cxgrdbclmnGridDBTableView1RET_VALOR_RECEBIDO: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_VALOR_RECEBIDO'
                  Styles.Content = cxstylCor3
                  Width = 83
                end
                object cxgrdbclmncxgrdbtblvw1RET_VALOR_ABERTO: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_VALOR_ABERTO'
                  Styles.Content = cxstylCor3
                  Width = 74
                end
                object cxgrdbclmncxgrdbtblvw1RET_ANTECIPADO: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_ANTECIPADO'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.Items = <
                    item
                      Description = 'SIM'
                      ImageIndex = 0
                      Value = 'S'
                    end
                    item
                      Description = 'N'#195'O'
                      Value = 'N'
                    end>
                  Width = 63
                end
                object cxgrdbtblvwRetornoRET_TIPO_OCORRENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_TIPO_OCORRENCIA'
                  Width = 215
                end
                object cxgrdbtblvwRetornoRET_MOTIVO_OCORRENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'RET_MOTIVO_OCORRENCIA'
                  Width = 230
                end
              end
              object cxgrdlvl1: TcxGridLevel
                GridView = cxgrdbtblvwRetorno
              end
            end
            object pnlLegenda: TPanel
              Left = 2
              Top = 400
              Width = 1253
              Height = 58
              Align = alBottom
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Padding.Left = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 1
              ExplicitTop = 399
              ExplicitWidth = 1249
              object grpLegenda: TGroupBox
                Left = 5
                Top = 2
                Width = 1243
                Height = 51
                Align = alClient
                Caption = '| Legenda |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                ExplicitWidth = 1239
                object lblAberto: TLabel
                  Left = 190
                  Top = 33
                  Width = 162
                  Height = 13
                  Caption = 'AGUARDANDO PROCESSAMENTO'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl1: TLabel
                  Left = 368
                  Top = 33
                  Width = 68
                  Height = 13
                  Caption = 'PROCESSADO'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl2: TLabel
                  Left = 736
                  Top = 27
                  Width = 3
                  Height = 13
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object img4: TImage
                  Left = 258
                  Top = 14
                  Width = 18
                  Height = 18
                  Center = True
                  Picture.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
                    0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
                    91494441546843CDDA09588FE9FA077095286B732C236B0989C9321185B1946D
                    2CA71963CB6499610A59B294A4929CB2A610598A9A21AA115AFC434914095151
                    4A44A5B4EFFBF13DF7F3FCDEDF12329899F33FF7757DAEDFF63ECF7BDFF77BBF
                    BFBAA4D9DF1947D04C81115EFEEF0625A9480C890B0924B12493D40BD873F61E
                    FB8C1DC38E551496FFFF84C79B66F26416F1252594103E115BE34B66117961DB
                    FF4E1CAC919F72B0563E9E40CCBD4E4EAA5E0E876435C8E130D70C87FF2DE5C1
                    BCE1E2C91461FBBF2FF6952B0C22E1AEE50A70AD68CCAD521E07AA14E153AD85
                    73B586B8583B0DA1B5B311543B037EB57AF8AD560B9E35AA54AC020ED4D0B184
                    1A216980D08470324838DD5F1BBB0B9BCFD95DD4BC92600F532CE252A204BF8A
                    4988ABDD838CFA30BC6CB886E70DA148AD0FC0A3BA9388AF3BC0DDA975464CAD
                    2D226A57E25CF5141CABEC09B78AE6EF3481549239C269FF7C38E72ACA1107F2
                    C6F9B522760876E52B23B86C095ED44522B7FE1EF7BAE10132EB6F20BBFE1615
                    7305697517F1B8F6341ED41EC5DD9A7DB85DED84A8AACD08AF5A8DE00A630494
                    4FC1A1D2AED85BA2C89BB1B74441EC0D717029559013D2F8BC70CC6C294F4E6D
                    CF6C89ED992DB03D4BC4336F04526B8250509F2C51D8F004450D4F91579F8857
                    F571BCB0A7B5979052F33B12AABD71AFEA30622BF7E166A523AE555823B46C19
                    2E941AE34CE91478160D854BBE0A76E6376F645741F353E4F36F70FB674A8E04
                    5BC59E2BC13F6F019E5547E055ED7DE4D7A5A0AC218BBC42F9BF7350DCF00CF9
                    F58F9153178F97B5D17856138E27D54148AA3A8B07952770B7E2306E95EF4154
                    9923C24A2C1052FC0BFC8B7EC06F0513712C4F07FB723BC3E995A2540EE728A4
                    F3696193A23CD7E689F21B822DC436B51542F2D6E359D57564D788922FA5E465
                    A3A2E1354AEA5FA0A02E15B9B589C8AAB9838CEA28A4558521B9F23C122A7C11
                    5F7E12D1A52E882CD98E4B8516B858688AB37973E09D3B09477286C125AB17B6
                    BD68C939BEE4DE90B9425A1F175689AD86902AABA45660369133598BF1A0D40F
                    8FCB83915E4945545311B5A9D4FD5C9453E24C31255F58978E1C4A3EBB86AE42
                    F56D3A36124F2A2F21A93C100FCBCEE06EE949DC2876C1B5422784E4AF47C0EB
                    25F0CB5D08EF573371346B145C5F0C84F3F32EB07BAA04FB74892A9A8421427A
                    7F1CEBEFB78EDA70BF3536C48BB8A719E2768117E28BFDF0A834044FCBAF23AB
                    2A9E1750509B8EC2DAE728AE7B8192BA2CFEFA754D32726A1291597D0FCF2B63
                    90561181E4F25024955DA0269CC5AD220F84E73B232CCF0EE77356E14CF6229C
                    783913873246636FFA40EC7AAA09FB275F80A640EA89729490DE87634D6CDB99
                    6B63DB82BBD316B6F1BD71F5D55EC4E479E17EA11F924A429056761DE9E5D1C8
                    A94A426E7532F26A52B9829A74FE3ABF268D8A48C1ABAA04BCACBC8B6715D148
                    2D8F404A5918924A2F22AEC81BD7F3DD7029C71EE7B25623206B257C3216E0E8
                    F3A9704D1B09E7144D3826ABC33AA90D6812444493305348F3FDB1F2463B8595
                    37DB3D32BFD90E5C743B9C7E6A8EF06C372EFA35DD8805FE482CA2AB50168DE7
                    E5B17851710F99950F902D2EA63A8D1E53E8358D5165027D4EDF4824BD9CAE04
                    159E507C11F78BFC11937F1C577276E162A635FC32CCE19DFE230EA77E0B9764
                    3D6C4FEC0F87040DD83CEC029A06C84CC323D2F42F87A611ED8D4DAFB58799C0
                    E6B6367E4FDF82A00C275CC9DC8F1B3927B8B83C7F3C2ABA8CE4E208A496DCC0
                    D352FADE2F8FC3CB0A2AA432095995740353F2395529FC9115C98A4D2BBB89C4
                    E250DC2B08C0CDD79E08CBDA8DF32F6CE0FBCC1C5EA926704F9E865D49A3E010
                    3F00B6F7FBC0E6BE1AD6DD51914C8305D7C65848F7DDF8394C25F0E7CB2A582A
                    D8113719FEA9B6B890EEC485BDD88FA8EC93DCBD3C9AE7FC502416522145D790
                    5A7C13E9A5B1C828BB8FE7657455CA13F0ACF40ED24AA291527C9D0ABE82D8D7
                    6710997D1461992EB898E148CDD90CBFA71BE093BA1C1E8FE6C32D713A76C48F
                    866DDC4058C7F68555AC3AD6DF52954CC32A914021DDC6F16360076593F31D2A
                    4D2E7400B3F0E23FB028B8039C62A6E1CC633B9C7BE28CC054675C7A76005732
                    8EE0F62B7FC4E55E407C1E15917F15C985D791567C0B29453710F73A1031AF7C
                    119BE38F84FCCB4828B88C44C25E476679E252C63E9C7BBA15A752D6E1F8A3A5
                    F0485C884309C638F0701676DE9B08BBDB3A587F431D16377A607554172C8F54
                    8159647B7AE42A89B290B634E6F9759C4930CFBF23E68B0588D8841BE054823D
                    021EEFE042520F222CFD28C29F7B23EA852F62327F474C560002929D70F2E106
                    9C7DBC0D4169AE08CFF0E2EFDFCA1661AF83D35DE19FE2009FA4F538F260195C
                    EFCE8573EC54D8458F82659436365C1F807591FDB0E65A6FAC8AE88915E1AA58
                    76E50B2CBDA2428F12EFDECC3F9CEA7484E087D39D305BCC57640EB108D187CF
                    037BFC4AFC127722F0F13E043F3984B0344FFEDEDEE8853870DB149EF736C237
                    D11117525C7125DDEB1D179FB8E24C9223BCE237C2FD8E2976C7CCC7B6EBD3B0
                    297C0CD6840DC2B260752CBCD009BF84A8E39750752C0DE98EC5411DB128884D
                    84C8E2E07F1C11D29686D1C9CE57098CBC3BE33B311F91EF0566813A70BFB506
                    DEF7B6C2F7A133FC13F7E05FD78C617379069C228DE11A6D8A637736E2D40347
                    2EF0919BC863379C179C7EE8C81DBFBB11FB6F9962C70D63D8874FC7C6FFFB06
                    E6C183F153A03AF8249005015F92CE1C9B0463A9AB42DAD29871ECCB4704338E
                    8BCC643CDFE2F5254C4E0F805BD42A78DCB6C286A0C9587D7E1C3685CE80F5A5
                    1970BC6A0C972833FACC12BFDEDFDEC86F62F1DB7124D612FB6E9AC12942543C
                    63113C1666E78760A15F6FF049206C0AE6F876964C039B04C163216D694C3DA4
                    5A4C30F5B02A661CE941BAE35B0F556E1AD705D38E88CC39D107F37DB430E764
                    5F2C39AD03F380F1B00A9A0187B005DC9E6BCB7128DA923BCCC434B63772391C
                    AF2CE058F1AC094BFDBE86F1690DF029104826419806F1249062216D514C74EB
                    DA8A80DBDF15461EFDF0CBA9F1303EA183A9EE3D30F940579183225318F7AE98
                    754C13263EC361766602969F1D8F0D81FF847D8809EC434DB0EBEA0AA9F015D8
                    CD2DE7B65EFA91B3BC309317CFB046CCF5EE033E05621F9E865642FACD9A8DDF
                    D3AD0D01B7B71BA6EEEF83653E13B1ECD78930FD6D32E61D1B8E49AEBD60B0AF
                    1B67C8B88AFCF3707F187BEA52C113380B7F2358041861CB4513A92013D88A05
                    9B60DDEF469C99EF045E3C6B026B069F0019DFD23448C84E82681ADA08E98B62
                    8C73F73282313BBA63C26E75981C1B0793E3E3B0E4C42498FA4CC332EFA9F8FE
                    900EC6EEEA8E71CC6EA969FBB530F7A82E7E3A69C0AD3E63D4D85923AC11F313
                    59FAAB0135C88017CF9AC09A219902C1249A0609F114889409694B437F5B8F14
                    027DC71E18B5BD27E6BA8F81B1078D1159746C1237DD752846FFAB8788536353
                    5CB4F083BB2EB7C8D3108B6579196289D80991D91EBA984358F1E24648A64030
                    81A641C285AEBE548A90B634746D7B4510E8DAF5C208327D8F2E66B97DC3CD3B
                    68803907C641CFA117466EED093DC6A13156FCC49D03B8EFF68F90F89E39D0D8
                    2C3279CF004EB6097C02647C43D320B1B33BC64A4508694BE3EB4D6A5E045F5B
                    AB41878C75D0C6F45DA338A3BD6331C9691886D9A871C3992D8DF1E205139CBE
                    82812C67B18130D821F2BE46F0099045D3C027824F45235E42DAD218B45E7D36
                    C1A00DEA184C74ADFBC3C051979BEA341A2336F7C7104B756E2863D5182F5E4C
                    6882D848BB7ED013B397D267B64A8D72E8DBA8116C1224ECE9EA733D99D942DA
                    D218B0BA775B5233604D6F0C14E86F1E8A71762330CE7604B42D34F095456F4E
                    9B59D7182F5E4C6802336C932686596B6294ADB6889DD4E8B78CD8D28F133742
                    B6093A9BE9EA8BD490B642DA8D437385462881E64A0DF42783D66841CF6A1874
                    2D87A2BF39BD47B49855EFA2E2A5A8F8A1EBFB73BA5683A0BB6910BED9325CC4
                    566A2C6327A567A3CDE9586972E226701BE9EA8B840AE9BE1B9A2BFAFC4420D6
                    7F655FE8AC1B82C16BBF92BCD7342A5CA0BD5A0BDA54BCCEFAC1D0DFA4CB8DB3
                    1D2D315ECCAEB1D19B8773C32D0761C83A5103C4D330702D5D7D919F8574DF0D
                    4AA40549974D6C80B926BE5AA52579FD47B4570FE058E17A562330D6660C37D1
                    DEE00F8DB519CDE959E9D2FAC1BC090C9B06CE5C239DB410D27D7F5012F3DF4E
                    8A5D89B7DF6BCA87929FBEFDDB26498B10AD61EBD93E6F356FBE9066D34107C9
                    91BB328B3E5A53C98B93FC7E875193640B912D42A60096D3C7FD5B291DA84FEA
                    84851FE57DA3F376F2F3F7CE6DD2FB8A18B17198787F968BBE90DEC7052D3013
                    167F94F7252F2E409CFC22379326C916C1D619DA4DA0F91F28DEDF4C48EBD382
                    16BA8B13FC234D75FFEDE497B9FFFC8EF715316CFD50F1DEEE423A9F1EB45891
                    84091B7DD0C714C092353FB2FC1DE222C4058CB1D617EFCBCEFDE7FE18C83620
                    1EC2864DFA94022CBCD64AC816306FCF1C8CDA3452BC273BE75FF7974CDA6C05
                    79EF8DFDA9C96FF2B1941017B178FF428CB41CCEF663E758219CF6AF898E1D3B
                    CA2B2B2BB7D058A466D86FB946826CF262ECEBEE73AEC0720F534C7198C87F60
                    B2BD3516AA192A2929B568D5AAD59FFF03B99A9A9A7CF3E6CD95E829FBE5E90B
                    D24941495E556D7ECFB5FDCC34B2DF57C4F00D5FE39BCDA33F58C04A62B26F01
                    4F9C7DD3B0BDD89E6C6F760EE15C6DE5E5E5953A77EEFCF9855017D88FEDD644
                    8574245D4877A2D6B2438B816A737B6CEBB3B4771C25DF205B8896793F0C59AB
                    0DDD0D3AFC86645F898676E37961FA7485D8C8B1356C2DDB83EDC5F614F666E7
                    60E762E76C2D2727D7921E3F2FFAF4E923D7A2450BB681E40A104911448368B6
                    516FADD7E3BB6ED61A8BD52EF55DDA3BB19FA9462E8D83A428F69CBDC73E63C7
                    B063D91AB656D8433679C91550505050525555FDF3A3D4A54B17F9D6AD5B2BD2
                    38295347C4C5B02E7D49D865EF467A1296486FA221AF28D7A7FDC076BA0C7BCE
                    DE133E63C7B063D91AB696EDC1F6627BB6A3A45BB17B404545E5EFFBEF079D3A
                    7592A39B5A4191828A6A492755A6796D4DDA90B65464FB26B0CFD831EC58655A
                    D792ED41CD694EFEBBFF5FE27F239A35FB0F46367911F3CB50AC000000004945
                    4E44AE426082}
                  Proportional = True
                  Stretch = True
                end
                object img5: TImage
                  Left = 391
                  Top = 14
                  Width = 18
                  Height = 18
                  Picture.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
                    0000003008060000005702F9870000000467414D410000B18F0BFC610500000E
                    69494441546843D5DA09589565DA07F007148F2BC7298D3ADAC95CC22F3CA665
                    4E8E68595A2A8EE3E4652A8ECE94D6407D5A4D6964A4B9418AA622E22E2A8880
                    E08228A08880B2AFCA8E22FB228BAC0750ACFFDCCFBB1C5E495472E6FB66EEEB
                    FA5DE770CEFB3ECF7DDFCF7D8E5C17B27F7924C0840C2463C92C097FCE5F3391
                    AEFA0F8AF85F54642A25B78BE4937B041DE0EFF16BF8B5FC1E95B4CAFF435CB9
                    A36391773C491D018BBADB26BAB54D0C770F2C56F633589C411D15EF4974D2AA
                    FF0711DAA8256E2C547F8F5DD2C320ACA94D38D72C8A905C6E6973454685F3E2
                    23EFDC236E54BC56DAE5DF1081355DC81A1654D3CC826A21086EA30AA9874554
                    23A626E9B138A3054BB3448BD29B6195D28CF1894D7839A60903239BA08EA082
                    431B45F737A199AC215DA45DFF4571BA524DCE12307FAE4A74A60A2F87D5E2CB
                    743D7CCBEE22A8F22E8ED3E3E1E23BD859D0824DB9E4660B5666376359661316
                    A7356176B21ED3121B31E24A3D9EBB547F5F13D8F93AD95976A14E2DEDFE84E1
                    533A941D2FCD2060C7CBC07C45C382AAB0FD4613C229692EB2BA1521157705E7
                    CAEFE058710BF6E737C339B719EBB2F5B0CBD063696A23162535605E6203A6C7
                    D6E3DD183AB5703ABDB3D5423358003DCACE5667B0B3B7874A59FCC6F0281846
                    2AD9D142C8BA7A156159622DAED6DCC5B5DA56417A5D2BB2EA5B91709B8AA9B8
                    830B54805F7133DCA9803DB94DD89CDD88B5190DB04BADC7A749F5589258870F
                    626B313BA616932FD7E0B5D0DBE817500176E2569B935C4525192665D3C93898
                    AB261904CCEDA6E029CF026C4EAB4378790BAE5101F98DF750A8BF876292C30B
                    A8BE83485E40593302A8009F82261CBEA9874B76039C321BB036AD1ECB936BB1
                    24F6363E22B32F5763D6E52A4C0AADC4E8A05B78F654198CBD4BC0BC8AC1BC39
                    7AEE5D92C17C4A3A394EBBB2BAB0DD59E7D8EE6C08F664E3A94337B03F8B922F
                    6BC2B5DB7790DFD00A659436DD432E159146A71057D982A85B2D385FD204FF42
                    3DBCF31A71E07A037666D6630B356079C26D7C11578D8F22AB303BAC02B32E55
                    6052703946079462A06F31BAB81780B9E713FE483C0ACE914E7CB0B7A7AD67CE
                    6990F5DE9D89D5B115F0CCA9C399BC068497E871ADBA0585544471632B4AF5AD
                    C8ADBB8B343A81B85BCD882A6F46586913828BF4389DDF00CF1BF570CBAEC3AE
                    8C5A6CBE5A03FB842A2C8BAAC46791155818760B33CF9761624009469E2882D6
                    2B1FFD3DF260C44FFE80843F3F98BB5ECAEE11E1943C88B4B0CDC9609B53048B
                    838BE0925C05CFAC1A9CB9598FF0E246A45301597412393577905BCB5101552D
                    48AA68463C15114D271556AC477061234ED23D5ED7EB7038AB16BBD36AF06362
                    1556C654E0B388722C0C2985F585124C0F28C2F81305B0F0CA83E6F075F43D98
                    039A04D16E2EBB8526619094E54362439C07DB100FE6201A7738138ED1657049
                    A41348BF8D33376A491D22A988D8523D12CAF548A968425A6533926E3521951E
                    53A888687A8F0B2F6A44505E3DFC73EBE07B9D0AB85A0D97942A38C455C0EE72
                    396C43A980A0224C3F958FF13E3761E17E1D9A7D5930DB97891E3B3340D36098
                    04B623DD43CAB2835815359AAD8EFA99AD8E06FB211ABD1CE2B0E24201568616
                    C1F14A295CE2CAE199568533393508A24242F2E83351508FC8A206C495342289
                    8A89E789D3732E96468D0B2F6C40487E3DCE5111EEE9540035C3819A62175602
                    DBF385B03E9387E9BE3730FE680E2C0E6642E39A0A33F2D48E54180953204DC3
                    96949FC96829DB07845DB82FFB360282951118EB9A029B5337B0F27C3E1CC3A9
                    88F062B8C494C1F35A258EA755E374E66D9CA3622EE4D6222CBF0E5194681875
                    3B8C0A8BA6A2628BC5C27881BCD0933482EED7AAE0125F0E87C852D85D2C826D
                    603EAC4FE662BA570EC6D3695BEC4985667B0ACCB625A3DFD664F4D898689806
                    E698C0F94AD9B68BAF2EF6207AF6F545B0AF430593F752017ED982958137E178
                    A940B037B60C8713CB712CA5027E699508C8ACC6F9EB3508BB498590E8C27AC4
                    90B09BBC28FACC50412154A4776A25F652F25B28F91F2E156245703E969ECDC3
                    126AD25C9F1C4C75CFC01BFB5261EE4C0538C5A3DFC604A81DE361B426469808
                    C61FD7C4E8490F296B452C0D9E49C09671E7C13E3F0FE32F2E60A2733C6C7C32
                    052BCFD26910C7907CFC1456889D91C5D81F5B0AF78432F85CAD807F7A150EC5
                    97614764119CC20BE11A5582A349E5389ACCDD127EE60DB00BCC85EDC91C581F
                    CB84955B2ADEDC938271AE4918E3920CF32DF1305B1F8D7EEBA3D0778DC8E4FB
                    CB3411E43B839952D68AF87BC0010266735664CB9D138CDD14059B6369241D2B
                    FD73046B036F60D3853C388715600F25BC8312FEDC2F0BB6DE19B0A3F71DE93D
                    D72B45BFE2189207BB80EBB0F5CD84B57B1AACF6A7C0724702744E31D0AE8B44
                    FFD597D16F5584A0EFF711E8F35D0454766160CB692A965F921D90B256C487A7
                    4A09D847DC69B0C50A4BFCA15B1D8605FB9260E3714DF0A5371573320BABFDB3
                    F1E1A114CCD8190FEB03C9B0F54C851DBDCE3906E5C231F87E76A7B261773A1B
                    B65EE9B076BB0AAB5D89B0DC1A0B9D4324B4ABC2A15E7111463401BDBE0EA1E7
                    A1E84389F7E0634D13C1682224A552D6522CF0ED4120F80BE707B65061D109C1
                    0BFF08C2FC5DF158B03B011F1F4C86CD61EADE860891C365586D8B81F59E04D8
                    BA5F859D2F9D04E727CB34B03D7A0DD6FB1261E51C07CB4D9102DD9A7068BFBD
                    08F51734C2C22404A0CBA7E7D0FBF360F4FC3C08469F0682D1CF6D02159F8339
                    C70613083EF012CDE5BC45F3643E30B3F187D5A6CB98E21001CD6701D02E3D0B
                    DD37E761B9360C564E91026BD738D8BAD1697087642906D6BBE361F553148916
                    8AD7D95F84F6AB60A83FA5B1E553A09804E3C5FE30F9E40C8C680AF824280C96
                    B2A7F893BB258160963B545488D1FB47C1FEEC21E2CF65B38FA2CF5F8E434505
                    A9171D87D6E63474FF3807DD5781B0FC3E04568EE1B0FA3102D6CED10A74323B
                    DAF00670963F840AC573BC11EA8F695CDB4F0231A2D3E7E44990584AD9534C3B
                    38874030DD0DCFCC3F06F34F4EA0BFB5178C661C069B714842CFFF283B0236F3
                    08D4F3BCA05DEC07DDB233024BBB60587E1B0CAB759744EB251BE8842496DFD1
                    8911DD97543815CF9BC09B61980261121E300D864910A6618E943DC53B7BE712
                    0826EFC5D3EFBB63F847C761B1C417E61FFAA0FF1C0F18BD7700ECDDFD60EF71
                    F49C9B2A52CF768776910F74B6270596CBCFB543A7B342E19B40E8FE97BE1808
                    2F9E378137C33005D224B05974FADC8326E1FDA373A5EC2926B84E20104C7485
                    292535D4DA13C3171E83C55FBD61F1371F982FF442DF196E609376933DA2B7DB
                    A8671E8276BEA740F7B12FA153E13E91FCFDC47DB4B49E76218D21152F37C230
                    05C22488D320B0E2E429304CC304297B8ADF6F1F422078C3193DDF72C5D03947
                    04C3E77960F87C91E9143AA1F12E929D60960A54BC7AEA7E8196EED3CEA15351
                    FAC0A3CD5C0FA8671C249498A20986299026814DDE279A22E113D06688943DC5
                    E82D3D0904AF6E41D7D7B7E1C53F1E100C9D7590B8413B836E1AB315EC756E9B
                    68AC82DC00A27E874E4436593245B617EA77158D68D704E524B089BB446F4ADE
                    A2D36FD353CA5E0A8B8D15046C04B7099AB75DA19DB21B2F4EDD8317A7EDC5EF
                    2C77808D74027B85DB2C1AA52037406A027BF527D16B125EBC4C6882D4880E9A
                    C0DEE09C45E338DAFF0F061552D68A18B6FE08017B698340FDDA6668263843FB
                    960BB4935C6032E247B0E18E60FF23A39F5F56E0C5CBA4260874125EBC4C6882
                    D488DFD6842352D68A78E187D9046C10B70626C3D641F3FB9F04666369B1C16B
                    4543B875A2A10ABC7899D40481F906A8741BA11A29DB04D52B0AA39CDA8CA622
                    1EAF09B3A5AC15A1B1EF4D9AD9007BB001DF0B9E1AE100B3511BD1F76507B081
                    ABC09E97AD06D3B6C38B97494DE054E6EB05A694BCC12BB24D301DD54665E128
                    109BA06804358199530EC305CDA4B79475BBD0D8FB13C8BABDB01AFDA8889E43
                    2819C5EB8F444D50BD48C913539EFCF0F5788612165043DA6CC233A3DB9852F2
                    9C8A0A50F102A426305A47204E81BF94ED0342633F8EFCA24CA6D7D0B550F18E
                    2A5E7B147E3D67FAD23A3CA373143C3FC6E991E46BF97DC21A3C69691AD8406E
                    D52F649C946D07A1B1F753266344379BF01151BCF630ED9397931BFA87AD8FA4
                    2CC4500451ACEF2765F990D0D89B9356C54D9DF2B0E4474CDAD1A18E8A50348F
                    E7642E65F988D0D86F956EEA948E9297937C6DAA6B879485C8F7F6A7758CF9F8
                    88EB6F95B27B8CD0D87723E1D28D8F453E6E6501ED931FFFA7BD1D7A5011BDE9
                    F327ADCF73E92665F798A1B1EF476E4A0B3CD28392970B90937F7BCEC10E298B
                    E0F70D7895BEF7C5B5790EFDA4AC3A191A7B1DA993167AA88EBADF3EF9690B8E
                    FC4AFB225EB2DC268F0EDFFB09FF7EA6B11F49F278920FF33805F064FFBCD8F3
                    57E422F875E613B6A12BFFC752DC73A494C51386C6BE3F89E08976A43305CCB3
                    F5365016306CFC56E16B9BD6E37BF597767FB21830608071CF9E3D4D8C7B8F31
                    65CF7DB38B16BE27272DE35F759D49FE6F5FF819F09FF9FBFC1B47589BF6E07B
                    75EFDEBD9BA9A9A9B194C66F0B131393EEF4C07FEFE84BF807C98CF59DF5267B
                    764570FB22F8CCF25F3978228F53C45C1B31717EADB0065F93AFCDF710F7E27B
                    F6363636EE6E66666644CF3B17BD7AF5E27F11E945F89F779E267CE101E40532
                    98FDEEFDF9ECD9AF23D873DFDDF78F1E1F01B910EDEB4E183E71BB50C498A9BB
                    F0EA7BAE183565A7F03AFF3D4BB897AFC1D7E26B8A6BF33DF85E7C4FBE772F23
                    23A3AEF4D8F9A063E4FF15E0FE131037E07F90E61B0E63AA2163D8D30B9733B3
                    2F0329A10665310FC4AFE1D7F27BF8BD7C0D712DBEA69CBCE104BA74E9D29DC6
                    B8F32720C7A041838CF867808F131DA75C0CEF0EFF903D4B34E479C2BB3788F5
                    D08D666AAB69ECE9057F65FD3F5E21E0CFF96BFC3D7E8D782DBF87DFCBD7E06B
                    F135FB52B7FB74EDDAB50735CF8446E7C93E030F8AC183071BF5E9D3A70B6D40
                    FB74EDC63B4485F520FCA87B1353A2EE80295DD7875F4B7AF27B4937954AD595
                    AFF99B66FDBF3B18FB2764058D11FDD060610000000049454E44AE426082}
                  Proportional = True
                end
                object img7: TImage
                  Left = 841
                  Top = 14
                  Width = 18
                  Height = 18
                  AutoSize = True
                  Picture.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                    00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                    097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                    72650041646F62652046697265776F726B732043533571B5E336000003D44944
                    4154384F65936D4C535718C76F0BB4D69541414A635FA4056E8B1104FAA21F9C
                    CE2CC007898A8B9A6C314AB6C57D991F862CD12F1A161335F3C3922D3A595BB1
                    2F1426B02ED8282F433729323606C8B21948E56DA01370286FB6B7FEF7DCA610
                    3A6FF2CBB9E73CE7F99D27E73E9701F03AE7CFC771A5A5D9AF349AB3502AFD48
                    4E1E85567B1739399FE1E85135ED11FC3F2766C2B3A856A72D4824679644A2B1
                    971B3782DBBA159CC9042E230321A914A184844048A3A9E0CC66D9DABC18C95C
                    61A17E86617E9DD368F0F2DC39841F3E04170880F3FB11AAAFC7F2E9D358CCCB
                    C37C7C3C5EC864EDCBA5A5AAD744CF0F1E948F334CDF1396456868889680571C
                    171105BBBB11F4F9B0E47462BEAA0ACFB66FC7538100D332D91D5CBC28E5F323
                    925986110424922F1EC9E55868698948C23333084F4D811B1B43882A0BF6F460
                    D1EBC5F30B17F0F4D0214CA4A7638C648F75BA4F57450193493FC0302F268E1D
                    437064040B9D9D581E1C44787212C1D15104A9C2A5FBF731E770609A2A9A3C7C
                    1881CC4CFC45E9C352E9C8B31327D299F18A8AB87E83A1AA8B167BB55A3CBE74
                    09F3249AA77B9975BBF1CFE5CB98F578306DB3E1EF932711D8BB177FE6E66220
                    3919BF5345FDC4504141253378E0C01BBFE8F5DD1D246A217EDEB0018F2A2B31
                    74FC38068B8A304CE3085DF2E8A953182E2FC7831D3BD09D92824EDAEB27F802
                    06B66CB9C7746466BED9929A3AD5969686AE6DDB704B2C864F24425B5212FCF4
                    E97BF7EC415F5919FA895E1277E9F5F891E2AD24688F724FA99C60EEEEDC29BD
                    A952FDE1A5C49E2347F0139DD840419E9B3219DAB2B2D04E5FB29D046D9B36A1
                    990EFA8162CD7C3C3A76B06C1FE32F2F177DCFB2D52EEA0D1F55D0483DE4A0A0
                    8B7013B574071E1EA1107534F710FC584F7C47DCA0586B5EDE9791AFD66034BE
                    65138BC3768904B675EB504D1BAC51BE25EC74C8758A39082775B793AAAA2181
                    9D62AEF5EBFF6D2D29C98D88AE8844F1D7158AA62B14F886B81A1D79AC247628
                    1470D32F52ABD34570A954B8969888AB54A553A9FC7AB58F789A77EDCAB72726
                    CEAE9559131222927A83018D46231A2D16349ACD68C8CF87831AB2262565DC5B
                    5C9C1123E2B9B17973995D2A5D58A986C4F0506F3591C4575C8C5BFBF7E3F6BE
                    7D682A2C845BA97C52979DFDF64A6E8C88A7CE647AC72A97FF564DF7728DEEC2
                    A356C34B6D719BDAA0833ABA79F76EB80C863BB52C6B599B1723A147C49494C4
                    7D68B1E8CE64657DF49542E1B2AAD55D355AED03B7D1E8B71514D8CFE6E4BCFF
                    895AAD88EE8F5BCD5D79E111D0C30709212D309F9BCDE2F78A8A52DF4D4A4AFF
                    8065651FD341AB89F4A30B85FC367E0EE63FB274C15EA29EEFBC000000004945
                    4E44AE426082}
                end
                object lbl5: TLabel
                  Left = 450
                  Top = 33
                  Width = 104
                  Height = 13
                  Caption = 'ENTRADA RECUSADA'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object img2: TImage
                  Left = 491
                  Top = 14
                  Width = 18
                  Height = 18
                  Picture.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                    00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                    097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                    72650041646F62652046697265776F726B732043533571B5E3360000032A4944
                    4154384F6D925928EC7114C7FF86660633C63EF6ACA1642BC97253B6D01519A5
                    C856945D8994E696874B511E30230DA564CB8317231E4CCC9BF13277C49BB234
                    79E0411E350FDF7BCECFCC745D7EF5E9FC97733EBFF35B2400DFB2BABA5AB5BC
                    BC6C20AC0683C1BAB2B262585B5BABFA2E97F9F2617E7EFEE7CCCC8C656161E1
                    8D0AB1B9B9898D8D0D984C262C2D2DBD2D2E2E5A48FEF3FFBA4F2F53535346BD
                    5E8FDDDD5D5C5F5FE3F1F111B7B7B7B0DBED383F3FC7FEFE3E4884D9D959C6F8
                    6FADF7617878787D6C6C0C168B05EFEFEF70B95C787979C1FDFDBD90DA6C369C
                    9C9C607B7B1B737373A04999F54FA2EEEE6E5D5757177676764417CFCFCF787D
                    7D15D1E9748AAEAEAEAE707A7A8AADAD2DD0B2313131019A1C2323233A21EAED
                    ED95373434D847474761B55A717171819B9B1BDCDDDDE1E9E949881F1E1EE070
                    38707C7C2CF68B9746025003E8ECECB40F0D0DC9A5CACACAB68A8A0A576D6D2D
                    689361369BC57E30070707383C3CC4D9D999887492989E9EC6C0C000DADBDBD1
                    D2D282A6A626974EA76B930A0A0AF608E4E6E6223B3B1B83838342D8D3D383F1
                    F171B1B946A311740584A4AFAF0F757575282B2B033580F2F2728E7B526A6AEA
                    65565616A833214B4B4B434646064A4B4BD1DADA8AFEFE7ED1014FD0D1D181EA
                    EA6AE4E5E5895C8EF9F9F9CCA514191979141B1B2B44BCBCA4A424444747233E
                    3E1E3C41515191A0A4A444142627278B9C949414501362628A47524040C0A4BF
                    BFBFF890999909954A85A0A0202F1A8D06C1C1C1080D0D45484808C2C2C2101E
                    1E2EA026A0D56A394E4A34B484938450ABD5748E12643299173F3F3F21F41447
                    444408B152A98442A1E0E8A4A8FDB84C92F48B053E3E3E42E48145DC45424282
                    E8D8032F9B65EE7CBDF742D250100E2EF6C049DC616262A238CDE2E262B14F1C
                    737272101313C3395CA3F08ADCB228E20F4B1816F152D2D3D385A0BEBE1ECDCD
                    CD686C6C1427465BC192286FBDE7C12D531126C2C5226E9F4FA6B0B010353535
                    424612171D0EE7A83FD57A1E68537DE96720A1247E10BF09B35C2EB7D1126D24
                    35530E7FE37F9C13E84BE38B88A113905127F2B8B8B88F9F922423346E649E3C
                    CEA1E17D0720FD0542A17D4AE6751EDD0000000049454E44AE426082}
                  Proportional = True
                end
                object lbl3: TLabel
                  Left = 571
                  Top = 33
                  Width = 69
                  Height = 13
                  Caption = 'DESCONTADO'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object img1: TImage
                  Left = 597
                  Top = 14
                  Width = 18
                  Height = 18
                  AutoSize = True
                  Center = True
                  Picture.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                    00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                    097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                    72650041646F62652046697265776F726B732043533571B5E336000003954944
                    4154384F6D946B4C935718804F0B02AD0A3F4408ACB2CE293A50862211DD2633
                    C1859B8641452D43B63F236313B36546B4206326C625BB3A8D2EF107CB509299
                    2C5B66C6CCFCB10D25EAE67059DC904B5BE868A180655C6A55DA676F8B370C4D
                    9E9ED373DEF739EF39DFF9AA8059F82111BFB19E80E102E87AC128EDB27A6849
                    9C3D1EF5F8401843861ADCCA8A27162656C164A6F0B4F4E7C2589495D1E49A50
                    DCCCBC474413450BE9D4B76115C1F82770D72674C32D2966E20CFCF73E0C6581
                    331C5C716DF80A16CE22FA3B82CBFA4BB41BC1D72543F2F14FC26DE97B2F8BB8
                    053C8D30D800B617245C0B376265E252C474FE7DD1CF497B6991D287CFC19D11
                    110C4A2BF8A42AEF75D992E48C7C0B8E432229862B09705152DB97EE7D28EAB0
                    C4D3A4B1D2BA1546AF4AF9BF4AFBA708E48CBD76D95627DC1491E314741C84AB
                    3BE0FC22F85EAA3AA7B762AB8B9F1635A7EDE7A89AE2F802F8E3B09CC179D982
                    9C4B4F33FCF531743741E749A9E21DF8A900BE4B85E618F852034D61539C5DB9
                    7F5AF4C58A560E6A02D44A850764F29703F063257CB55656AE82560B5CA815C9
                    EBF0F54638210FE34389FD54F84CF9392DF921916581034BEC14479F873D7AA8
                    96807D517024031AA5822639935342E326194B91C5E47CEB24E6BD107E3E4A70
                    8444537B165F9BAA9CEB0F9CD84EE0C816FC150AFF6B8A40750C81BA64A85F06
                    0DCB45B0581689842A11ECBAC76E111D5A7E2D241AAF7EE6D858B126E07D379D
                    C9B796325E24576A9B62B254D8AEC56BD672AB2C0C9F59E1DBA1B8FD8A502EEC
                    54DC795513B86B493D16128D3498D206722387DD45D1B80B75B85F52B8731543
                    7982B4C385618C94E8B969124AE7E129D1E1D9A2428C96EA86270E97A44D9F91
                    7CF5E5279EB4662A6C590AFB3A698560DBF76224FD857138B71A719506798A01
                    930157FE7CFAB31583A644799C8F5CC8FE7D1506EB73D19EAE67155D19C26A45
                    F79A30AC39F1F4BE9C8CA36C358E9D9938CA856D2BB0E72660CB8EF6B86ACA0C
                    334441FA4CA91BACEBE78F77A78B44443DEBF5D80B9EC4615E85F38D1C9CD5F9
                    B8DEDECCBF156BB1E5C48FD9739FD8703F77862888F3CDBC949E1CC3C59E3511
                    B2CD287A0B92428903BBF319AA35E3AADA84B528B9CD6E4A915BF9302FC8838E
                    56ABD5C84F8DDAF5C1BCB3C559E5BF67279EBE9E6BBCD29197F4CF0D73C66FED
                    A6F4E66FF25756A825EB629452E11A8D66CEACA220415930E8C164E5E7D18B74
                    E1716AC9467927EE8D293547E21EFB3F42FD0F83F157EAF81ECFAF0000000049
                    454E44AE426082}
                  Proportional = True
                end
                object Label1: TLabel
                  Left = 782
                  Top = 33
                  Width = 145
                  Height = 13
                  Caption = 'N'#195'O PODE SER PROCESSADO'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Image1: TImage
                  Left = 695
                  Top = 14
                  Width = 18
                  Height = 18
                  AutoSize = True
                  Center = True
                  Picture.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                    00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                    097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                    72650041646F62652046697265776F726B732043533571B5E3360000032B4944
                    4154384F6D925D28F37114C7FFCB6E76B1D2A356E4D69D0BB951AE45796D26B2
                    9277B591B791B7212143489A10851B170899970B89BC2569CF104F8C301461A4
                    9194EF73CEAFFCDBF3B0FAEE777EBFFDCEE77CCFF94D02F0A3DEDFDFD5373737
                    DAABABAB72D6F5F5B596A4FEE92EEBDBC1D9D999FFF1F1B185D63F2E97EB9592
                    4140D0CAF11F8A2D4F4F4FFEFFE7FDB3D9D9D9D192DC878787B8BDBDC5F3F3B3
                    D0C3C383D81318A7A7A7703A9D6E92D63B570E969797B5241C1C1CC0E3F1E0F3
                    F313D41E5E5E5EF0F8F82883C82D1C0E07EC763B4B86892F9BCD16303535F5BA
                    B1B181FBFB7B91CC90B7B7371974777787F3F3731C1D1D61777717EBEBEB585B
                    5B7BDDDADA0A9041232323D6F1F171704B7C99AB733243586EB75B9CD1DCB0B7
                    B787CDCD4D2C2D2D616161018B8B8B5601B25AAD9ADEDEDE8B818101F1E3FEFE
                    3E4E4E4E707979C9B31033A1571367EC6475755500A6A7A7C1C549179393931A
                    A9B5B555DFD6D6F661B158402BE850D89E9D9D1509DBDBDB621E0C595959C1CC
                    CC0CA8030C0E0E62686888F5313C3CAC976A6A6ACC75757520201A1A1A505F5F
                    8F96961690538C8D8D09E0DCDC1CE6E7E73131312120DDDDDDE8E8E840575797
                    884966A9A8A8C85452520276D4D9D989EAEA6A984C26D4D6D68A3DB58DBEBE3E
                    F4F7F7A3A7A707CDCDCDE0C25CB4B1B151A8A9A9C924E5E4E444E6E6E67A38D9
                    6C36233F3F1F46A351AC5404E5E5E5A8A8A84055559588F95E5959997C5E5959
                    E921454A5AAD56999A9AFA3B232303797979484B4B437A7A3A32333385B2B3B3
                    65283B67487171B13863151414D8B3B2B294E2F91312128C242426260AE9743A
                    24252521252545800A0B0B851376C16220BBE6E254D420FF8FC2C3C395313131
                    761262636385E2E2E2909C9C2C83BEDAA336505A5A0A1A0917B38786862A6510
                    8B9203494E6F10B52CDAE57678B8FC9A3458D11A39779281C0AF7C19C48A8A8A
                    D2444747DB18141F1F0FBD5E0F83C1205C30A4BDBD5DB448105B7070B0C63B57
                    0E542A95441F2549151616A68B888818A5561D64DF450FE0A25938E861464342
                    42747C87EF2A148AEF20969F9F9F80C93F4AD22F5F5FDF201F1F9F208EBDCE95
                    6AB55AF1B50720FD0589EB4C83E89D66B70000000049454E44AE426082}
                  Proportional = True
                end
                object Label2: TLabel
                  Left = 652
                  Top = 33
                  Width = 107
                  Height = 13
                  Caption = 'RETORNO DESCONTO'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
              end
            end
          end
        end
      end
      object tsRetornoBoletos: TTabSheet
        Caption = 'Boletos Processados'
        ImageIndex = 1
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 1273
          Height = 534
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object GroupBox2: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 5
            Width = 1257
            Height = 521
            Align = alClient
            Caption = '| Espelho Retorno Boletos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object cxgrdCadastro: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 18
              Width = 1247
              Height = 498
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                ScrollbarAnnotations.CustomAnnotations = <>
                OnCustomDrawCell = cxgrdbtblvwCadastroDBTableView1CustomDrawCell
                DataController.DataSource = DMBoleto.dsLISTA_RETORNO_BOLETO
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'BOLR_VALOR_DOCUMENTO'
                    Column = cxgrdbclmnCadastroDBTableView1BOLR_VALOR_DOCUMENTO
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'BOLR_VALOR_DESCONTO'
                    Column = cxgrdbclmnCadastroDBTableView1BOLR_VALOR_DESCONTO
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'BOLR_VALOR_MORA_JUROS'
                    Column = cxgrdbclmnCadastroDBTableView1BOLR_VALOR_MORA_JUROS
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'BOLR_VALOR_RECEBIDO'
                    Column = cxgrdbclmnCadastroDBTableView1BOLR_VALOR_RECEBIDO
                  end
                  item
                    Kind = skCount
                    Column = cxgrdbclmnCadastroDBTableView1BOLR_STATUS_BOLETO
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracImmediately
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdbclmnCadastroDBTableView1BOLR_STATUS_BOLETO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_STATUS_BOLETO'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.Images = DMBase.ilCirculosStatus
                  Properties.Items = <
                    item
                      Description = 'BAIXADO'
                      ImageIndex = 1
                      Value = 'BX'
                    end
                    item
                      Description = 'DESCONTADOS'
                      ImageIndex = 6
                      Value = 'DS'
                    end
                    item
                      Description = 'N'#195'O PROCESSADOS'
                      ImageIndex = 2
                      Value = 'NN'
                    end
                    item
                      Description = 'RETORNO DESCONTO'
                      ImageIndex = 3
                      Value = 'RD'
                    end>
                  Properties.ShowDescriptions = False
                  HeaderAlignmentHorz = taCenter
                  HeaderGlyphAlignmentHorz = taCenter
                  Width = 47
                end
                object cxgrdbclmnCadastroDBTableView1BOLR_SITUACAO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_SITUACAO'
                  Width = 165
                end
                object cxgrdbclmnCadastroDBTableView1BOLR_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_ID'
                  Width = 84
                end
                object cxgrdbtblvwCadastroDBTableView1REC_DOCUMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_DOCUMENTO'
                  HeaderAlignmentHorz = taRightJustify
                  HeaderGlyphAlignmentHorz = taRightJustify
                  Width = 88
                end
                object cxgrdbclmnCadastroDBTableView1BOLR_DT_PROCESSAMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_DT_PROCESSAMENTO'
                  Width = 103
                end
                object cxgrdbclmnCadastroDBTableView1BOL_DT_VENCIMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_DT_VENCIMENTO'
                  HeaderAlignmentHorz = taCenter
                  Width = 73
                end
                object cxgrdbclmnCadastroDBTableView1BOLR_DT_BAIXA: TcxGridDBColumn
                  Caption = 'Data Pagto'
                  DataBinding.FieldName = 'BOLR_DT_OCORRENCIA'
                  HeaderAlignmentHorz = taCenter
                  Width = 73
                end
                object cxgrdbclmnCadastroDBTableView1BOLR_ID_RECEBIMENTO: TcxGridDBColumn
                  Caption = 'C'#243'd. Recbto'
                  DataBinding.FieldName = 'BOLR_ID_RECEBIMENTO'
                  HeaderAlignmentHorz = taRightJustify
                  Width = 79
                end
                object cxgrdbclmnCadastroDBTableView1BOLR_NOSSO_NUMERO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_NOSSO_NUMERO'
                  HeaderAlignmentHorz = taRightJustify
                  Width = 91
                end
                object cxgrdbclmnCadastroDBTableView1BOLR_VALOR_DOCUMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_VALOR_DOCUMENTO'
                  HeaderAlignmentHorz = taRightJustify
                  Styles.Content = cxstylCor3
                  Width = 78
                end
                object cxgrdbclmnCadastroDBTableView1BOLR_VALOR_DESCONTO: TcxGridDBColumn
                  Caption = 'Desconto'
                  DataBinding.FieldName = 'BOLR_VALOR_DESCONTO'
                  HeaderAlignmentHorz = taRightJustify
                  Styles.Content = cxstylCor3
                  Width = 66
                end
                object cxgrdbclmnCadastroDBTableView1BOLR_VALOR_MORA_JUROS: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_VALOR_MORA_JUROS'
                  HeaderAlignmentHorz = taRightJustify
                  Styles.Content = cxstylCor3
                  Width = 66
                end
                object cxgrdbclmnCadastroDBTableView1BOLR_VALOR_RECEBIDO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_VALOR_RECEBIDO'
                  HeaderAlignmentHorz = taRightJustify
                  Styles.Content = cxstylCor3
                  Width = 78
                end
                object cxgrdbtblvwCadastroDBTableView1REC_CLIENTE: TcxGridDBColumn
                  Caption = 'C'#243'digo'
                  DataBinding.FieldName = 'REC_CLIENTE'
                  HeaderAlignmentHorz = taRightJustify
                  HeaderGlyphAlignmentHorz = taRightJustify
                  Width = 55
                end
                object cxgrdbclmnCadastroDBTableView1BOL_SACADO_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_SACADO_NOME'
                  Width = 233
                end
                object cxgrdbclmnCadastroDBTableView1BOL_SACADO_CNPJ_CPF: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_SACADO_CNPJ_CPF'
                end
                object cxgrdbclmnCadastroDBTableView1BOLR_NOME_ARQUIVO_RETORNO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_NOME_ARQUIVO_RETORNO'
                  Width = 206
                end
              end
              object cxgrdlvlCadastroLevel1: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView1
              end
            end
          end
        end
      end
      object tsNaoEncontrados: TTabSheet
        Caption = 'Boletos n'#227'o processados'
        ImageIndex = 2
        object Panel2: TPanel
          Left = 0
          Top = 0
          Width = 1273
          Height = 534
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 5
            Width = 1257
            Height = 521
            Align = alClient
            Caption = '| Espelho Retorno Boletos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object cxgrdNaoEncontrado: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 18
              Width = 1247
              Height = 498
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxGridDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                ScrollbarAnnotations.CustomAnnotations = <>
                OnCustomDrawCell = cxgrdbtblvwCadastroDBTableView1CustomDrawCell
                DataController.DataSource = DMBoleto.dsLISTA_RETORNO_BOLETO
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0.00'
                    Kind = skSum
                    Column = cxGridDBColumn8
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    Column = cxGridDBColumn9
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    Column = cxGridDBColumn10
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    Column = cxGridDBColumn11
                  end
                  item
                    Kind = skCount
                    Column = cxGridDBColumn1
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracImmediately
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxGridDBColumn1: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_STATUS_BOLETO'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.Images = DMBase.ilCirculosStatus
                  Properties.Items = <
                    item
                      Description = 'N'#195'O PROCESSADOS'
                      ImageIndex = 2
                      Value = 'NN'
                    end
                    item
                      Description = 'N'#195'O ENCONTRADOS'
                      ImageIndex = 2
                      Value = 'NE'
                    end>
                  Properties.ShowDescriptions = False
                  HeaderAlignmentHorz = taCenter
                  HeaderGlyphAlignmentHorz = taCenter
                  Width = 47
                end
                object cxGridDBColumn2: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_SITUACAO'
                  Width = 184
                end
                object cxGridDBColumn3: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_ID'
                  HeaderAlignmentHorz = taRightJustify
                  Width = 87
                end
                object cxgrdbclmnGridDBTableView1BOLR_DT_PROCESSAMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_DT_PROCESSAMENTO'
                  Width = 105
                end
                object cxGridDBColumn4: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_DT_VENCIMENTO'
                  HeaderAlignmentHorz = taCenter
                  Width = 73
                end
                object cxGridDBColumn5: TcxGridDBColumn
                  Caption = 'Data Pagto'
                  DataBinding.FieldName = 'BOLR_DT_OCORRENCIA'
                  HeaderAlignmentHorz = taCenter
                  Width = 73
                end
                object cxGridDBColumn6: TcxGridDBColumn
                  Caption = 'C'#243'd. Recbto'
                  DataBinding.FieldName = 'BOLR_ID_RECEBIMENTO'
                  HeaderAlignmentHorz = taRightJustify
                  Width = 79
                end
                object cxGridDBColumn7: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_NOSSO_NUMERO'
                  HeaderAlignmentHorz = taRightJustify
                  Width = 91
                end
                object cxGridDBColumn8: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_VALOR_DOCUMENTO'
                  HeaderAlignmentHorz = taRightJustify
                  Width = 66
                end
                object cxGridDBColumn9: TcxGridDBColumn
                  Caption = 'Desconto'
                  DataBinding.FieldName = 'BOLR_VALOR_DESCONTO'
                  HeaderAlignmentHorz = taRightJustify
                  Width = 66
                end
                object cxGridDBColumn10: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_VALOR_MORA_JUROS'
                  HeaderAlignmentHorz = taRightJustify
                  Width = 66
                end
                object cxGridDBColumn11: TcxGridDBColumn
                  Caption = 'Vlr Pagto'
                  DataBinding.FieldName = 'BOLR_VALOR_RECEBIDO'
                  HeaderAlignmentHorz = taRightJustify
                  Styles.Content = cxstylCor3
                  Width = 66
                end
                object cxGridDBColumn12: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_SACADO_NOME'
                  Width = 233
                end
                object cxGridDBColumn13: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_SACADO_CNPJ_CPF'
                end
                object cxGridDBColumn14: TcxGridDBColumn
                  DataBinding.FieldName = 'BOLR_NOME_ARQUIVO_RETORNO'
                  Width = 206
                end
              end
              object cxGridLevel1: TcxGridLevel
                GridView = cxGridDBTableView1
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 88
    Top = 637
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 160
    Top = 637
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 312
    Top = 637
    PixelsPerInch = 96
  end
  object dlgOpen: TOpenDialog
    DefaultExt = 'ret'
    Left = 232
    Top = 637
  end
  object ilRecebimento: TImageList
    ColorDepth = cd32Bit
    Left = 408
    Top = 629
    Bitmap = {
      494C010107001800040010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000002000000001002000000000000020
      0000000000000000000000000000000000000000000000000000000000000303
      03040000000000000000141414161D1D1D221515151700000000000000000505
      0506010101020000000000000000000000000000000000000000000000000000
      00000000000000000000010101060101010D0101010D00000006000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000100000000000000020000000A00000019000000190000000A000000020000
      0000000000010000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000010101020505
      050640404157555D79AA495BA1D3415CB3E15666A4D45B627AAB414143590A0A
      0A0B060606070000000000000000000000000000000000000000000000000000
      0000060606171515155C27272793363636AF3B3B3BAF313131931919195C0202
      0217000000000000000000000000000000000000000000000000000000000000
      00000000002D0000007C000000BA080808D3121212D3131313BA0909097C0000
      002D000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000909090A5560
      7EAC0031DDFF0031DFFF1845E1FF335CE4FF4C6FE9FF5476EBFF365EE5FF5861
      7EAC0909090A0000000000000000000000000000000000000000000000000F0F
      0F38363636C04A4A4AFF535353FF656565FF777777FF878787FF7B7B7BFF4242
      42C00A0A0A380000000000000000000000000000000000000000000000000000
      0057000000E9000000FF0B0B0BFF242424FF3E3E3EFF535353FF4B4B4BFF1E1E
      1EE9020202570000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000020202034E5D93C2002E
      DCFF002DDCFF0031DCFF1542DFFF2A53E2FF3B61E4FF3F64E4FF3C61E5FF1F4B
      E1FF4F5D93C202020203000000000000000000000000000000000E0E0E354545
      45E9494949FF494949FF545454FF656565FF767676FF888888FF8F8F8FFF7777
      77FF4E4E4EE90C0C0C35000000000000000000000000000000000000005D0000
      00FF000000FF000000FF0B0B0BFF242424FF393939FF4A4A4AFF515151FF3F3F
      3FFF141414FF0101015D00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000050535B7D002EDCFF0030
      DCFF0030DDFF0030DDFF083ADFFF1B4AE2FF2553E4FF2655E4FF2453E4FF184A
      E4FF033BE1FF50535B7D000000000000000000000000060606173E3E3EDA4A4A
      4AFF4A4A4AFF494949FF505050FF5F5F5FFF6F6F6FFF757575FF757575FF7979
      79FF686868FF4A4A4ADA0606061700000000000000000000002A000000F30000
      00FF000000FF000000FF020202FF161616FF272727FF2F2F2FFF2D2D2DFF2C2C
      2CFF191919FF010101F30000002A000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001C1C1C202852C3E90140E5FF003D
      E6FF003EE6FF003FE7FF0040E8FF0548EAFF0E50EBFF0E50EBFF0E51ECFF034A
      ECFF0045ECFF295BC9E91C1C1C20000000000000000020202069535353FF5757
      57FF555555FF575757FF575757FF5F5F5FFF6A6A6AFF707070FF737373FF7272
      72FF6B6B6BFF636363FF27272769000000000000000300000093020202FF0404
      04FF000000FF000000FF000000FF040404FF111111FF171717FF181818FF1515
      15FF090909FF020202FF01010193000000030000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000555B688D004FF0FF276BF4FF0454
      F2FF004EF2FF004FF3FF0050F3FF0051F4FF0053F5FF0052F5FF0054F6FF0055
      F7FF0056F7FF0058F8FF555C698D000000000404040E434343B76A6A6AFF6E6E
      6EFF636363FF646464FF666666FF696969FF6D6D6DFF707070FF707070FF7171
      71FF6F6F6FFF717171FF515151B70505050E00000017060606DE1C1C1CFF1D1D
      1DFF050505FF090909FF090909FF080808FF0B0B0BFF0E0E0EFF0F0F0FFF1111
      11FF0F0F0FFF121212FF0F0F0FDE010101170000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000004771B4D50F68FBFF5799FDFF1D72
      FDFF005AFCFF0364FDFF1B74FEFF2078FEFF2079FEFF1372FFFF0066FEFF0067
      FFFF0068FFFF0069FFFF4B7AB7D5000000000909091A5F5F5FDE848484FF8B8B
      8BFF6E6E6EFF6E6E6EFF818181FF8D8D8DFF8F8F8FFF8F8F8FFF858585FF7878
      78FF7B7B7BFF7E7E7EFF6F6F6FDE0D0D0D1A04040445171717F2424242FF4040
      40FF161616FF151515FF242424FF333333FF353535FF343434FF252525FF1D1D
      1DFF212121FF232323FF212121F2090909450000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003178D3E71380FFFF238AFFFF0070
      FFFF0477FFFF208BFFFF46A0FFFF51A7FFFF4FA7FFFF3C9EFFFF178BFFFF007A
      FFFF0080FFFF0081FFFF3687D3E7000000000F0F0F206F6F6FE4888888FF8282
      82FF7E7E7EFF8B8B8BFF9E9E9EFFAFAFAFFFB4B4B4FFB1B1B1FFA3A3A3FF9191
      91FF898989FF8E8E8EFF818181E4121212200B0B0B572A2A2AF53D3D3DFF2C2C
      2CFF292929FF323232FF505050FF696969FF6D6D6DFF6B6B6BFF555555FF3636
      36FF2C2C2CFF323232FF303030F5121212570000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000557B9CC00085FFFF0080FFFF44AA
      FFFF92CEFFFF54B3FFFF61BBFFFF82C8FFFF7BC8FFFF58B9FFFF2BA6FFFF0195
      FFFF0093FFFF0094FFFF55809CC0000000000D0D0D17737373D4858585FF9292
      92FFBDBDBDFFC3C3C3FFB9B9B9FFC7C7C7FFD2D2D2FFCBCBCBFFB9B9B9FFA7A7
      A7FF9D9D9DFF9D9D9DFF848484D40F0F0F170A0A0A33333333F02E2E2EFF4747
      47FF919191FF888888FF777777FF939393FF9E9E9EFF979797FF797979FF5757
      57FF434343FF454545FF424242F00D0D0D330000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000046494B630097FDFE52BCFFFFB8E5
      FFFFC3EAFFFFCBECFFFFB3E4FFFFB9E6FFFFA6DFFFFF72CEFFFF4DC2FFFF24B5
      FFFF02A9FFFF01A8FDFE46494B6300000000040404075C5C5C9CA1A1A1FFCFCF
      CFFFE1E1E1FFE8E8E8FFE7E7E7FFE5E5E5FFEAEAEAFFDEDEDEFFCDCDCDFFBFBF
      BFFFB4B4B4FFAEAEAEFF6A6A6A9C050505070303030A363636CB5C5C5CFFAEAE
      AEFFC8C8C8FFD2D2D2FFCBCBCBFFC6C6C6FFCECECEFFB9B9B9FF9A9A9AFF7C7C
      7CFF666666FF595959FF454545CB0303030A0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000006060607418AACCD5FD0FFFFD9F3
      FFFFD9F4FFFFE2F7FFFFE5F9FFFFDDF7FFFFCBF1FFFFA7E8FFFF72DAFFFF33CA
      FFFF01BDFFFF4592ACCD0606060700000000000000002D2D2D47B0B0B0FFDCDC
      DCFFF1F1F1FFF3F3F3FFF9F9F9FFF6F6F6FFF1F1F1FFEAEAEAFFDCDCDCFFCFCF
      CFFFC0C0C0FFBBBBBBFF3434344700000000000000002121216B6D6D6DFFCACA
      CAFFE2E2E2FFE6E6E6FFEFEFEFFFEBEBEBFFE3E3E3FFD1D1D1FFB3B3B3FF9696
      96FF757575FF666666FF2A2A2A6B000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000003637384600C5FFFFA4EB
      FFFFFFFFFFFFF7FDFFFFE1F9FFFFCEF5FFFFBAF1FFFF9AEBFFFF6AE2FFFF1FD6
      FFFF00D1FFFF3636374500000000000000000000000005050506717171A3C1C1
      C1FFF1F1F1FFFFFFFFFFFEFEFEFFF4F4F4FFEFEFEFFFE9E9E9FFDEDEDEFFD1D1
      D1FFCACACAFF818181A30505050600000000000000000404040D4B4B4BCC8E8E
      8EFFF0F0F0FFFFFFFFFFF2F2F2FFE3E3E3FFD8D8D8FFCACACAFFB3B3B3FF9595
      95FF787878FF5C5C5CCC0707070D000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004E57597706DA
      FFFF8AF0FFFFECFDFFFFE8FBFFFFCCF7FFFFAFF4FFFF7BEFFFFF2AE7FFFF01E3
      FFFF4E57597700000000000000000000000000000000000000000B0B0B0F7F7F
      7FAAD1D1D1FFEAEAEAFFF6F6F6FFF4F4F4FFEEEEEEFFE8E8E8FFDFDFDFFFD9D9
      D9FF8F8F8FAA0E0E0E0F000000000000000000000000000000000F0F0F275C5C
      5CD6999999FFD8D8D8FFEEEEEEFFE3E3E3FFD3D3D3FFBFBFBFFFA3A3A3FF8989
      89FF6C6C6CD61414142700000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003B3C
      3D4E41A0ABCC21E7F7FB40F4FFFF45F6FFFF2CF5FFFF14EAF7FB44A4ABCC3B3D
      3D4E000000000000000000000000000000000000000000000000000000000909
      090B4C4C4C61A9A9A9C7DCDCDCF7E8E8E8FFE7E7E7FFDEDEDEF7B1B1B1C75656
      56610A0A0A0B0000000000000000000000000000000000000000000000000C0C
      0C1C4343438B818181EAA3A3A3FFACACACFFA6A6A6FF9C9C9CFF868686EA4D4D
      4D8B0F0F0F1B0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002020203484F4F6A4E9A9CC02CCDCDE44F9C9CC0494F4F6A020202030000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000D0D0D0F414141497070707E7171717E424242490E0E0E0F0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000020202041717172C4C4C4C88707070C4717171C4505050881A1A1A2C0303
      0304000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00030000000000000000010101150707072D0707072D01010115000000000000
      0000000000040000000000000000000000000000000000000000000000000000
      000100000000000000000B0B0B0C1A1A1B1D1E1E202316161719070707080000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000909090A1E1E1E2336363644363636441E1E1E230909090A0000
      0000000000000000000000000000000000000000000000000000000000000101
      0102000000000000000108080809121212141212121408080809000000010000
      0000020202030000000000000000000000000000000000000000000000010000
      00000F0F0F403F483F9D466648D2436F46E94C784FE9557156D2424A429D0F0F
      0F40000000000000000100000000000000000000000000000000000000000000
      0000161616184343536840407AAB373790D03A3A99DB4C4C95CD5252799F3C3C
      4754070707080000000000000000000000000000000000000000000000000606
      0607424242567A7674A9916C64DD945A4DED9B6458ED9B7F76DD7C7876A94242
      4256060606070000000000000000000000000000000000000000000000000000
      00002A2A2A335B5B5B7B88887EB49D9D81CC9E9E84CC89897FB45B5B5B7B2A2A
      2A33000000000000000000000000000000000000000000000000000000003236
      3281206623FF206723FF2E7030FF448246FF59915BFF6D9F6FFF6C9F6EFF4785
      4AFF323632810000000000000000000000000000000000000000000000002323
      26283E3E87B904049BFF03039FFF1B1BA8FF3838B3FF5151BDFF5656BFFF3737
      B0FF47477B9E10101112000000000000000000000000000000000D0D0D0E716E
      6E9B741100FF761100FF852109FF933925FFA1513DFFAD6757FFAE6453FF943C
      28FF716E6E9B0D0D0D0E00000000000000000000000000000000000000004D4D
      4C66B5B53FF1BCBC00FFC0C007FFC7C720FFCECE3AFFD4D44FFFD2D248FFBCBC
      55F14D4D4C6600000000000000000000000000000000000000003A423B912066
      23FF206623FF1F6522FF2B6E2EFF3E7B40FF518C53FF5E9561FF609663FF5A92
      5CFF3B793DFF3A423B91000000000000000000000000000000001C1C1D1F2D2D
      93D6000099FF000098FF06069DFF1C1CA6FF3030AEFF4040B4FF4949B6FF4141
      B5FF2020A8FF3F3F87B70A0A0A0B0000000000000000060606077B7674A97513
      00FF751300FF741100FF811C05FF8D301BFF98432EFF9D4F3BFFA25443FFA152
      40FF8D3016FF7B7674A90606060700000000000000000000000062626084BABA
      00FFBBBB00FFBABA00FFC0C006FFC7C71DFFCCCC30FFD2D241FFD5D54AFFD3D3
      3DFFCACA13FF6262608400000000000000000000000012131248206522FF2066
      23FF206623FF1F6522FF256927FF367437FF438245FF4B874CFF4C874DFF4784
      48FF3C783DFF266928FF1213124800000000000000000404040542427FA80000
      98FF000098FF000099FF00009AFF0C0C9FFF2020A6FF2828A9FF2A2AA9FF2A2A
      AAFF1B1BA5FF07079DFF45456073000000000000000049494860751200FF7411
      00FF741200FF741000FF761300FF83230CFF8D311DFF903724FF8F3723FF9036
      23FF8A2C17FF771500FF4949486000000000000000003C3C3C4DBFBF00FFC2C2
      00FFC3C300FFC5C500FFC8C800FFCECE0FFFD3D320FFD5D528FFD7D727FFD8D8
      26FFD7D719FFD2D200FF3C3C3C4D0000000000000000486049C3256A28FF2469
      27FF1F6723FF206724FF1E6723FF236B29FF307435FF35783BFF35793BFF3478
      3BFF287230FF1F6D29FF47644BC3000000000000000032323A4008089DFD0000
      99FF00009AFF00009AFF00009AFF00009AFF08089FFF0E0EA2FF1010A3FF0F0F
      A4FF0606A1FF00009CFF20209AE41C1C1D1F0F0F0F118F7872CF801A01FF7718
      00FF741100FF761500FF751300FF771500FF831F04FF872509FF87280DFF8726
      0AFF831C00FF801900FF917A72CF0F0F0F11080808099F9F80CACCCC00FFCFCF
      00FFCFCF00FFD1D100FFD2D200FFD5D500FFD9D90AFFDBDB10FFDCDC0FFFDEDE
      0EFFDDDD02FFDDDD00FFA2A280CA080808090D0D0D3C2C7138F3328340FF2C81
      3CFF1B732CFF1C742DFF1B752FFF207A34FF238038FF24823AFF1E7B35FF1C80
      34FF1A7B33FF1A8034FF2B8042F30D0D0D3C0808080945457D9D0A0AA6FF2525
      B0FF0808A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF4A4A718544444459842502FE943815FF8F31
      0DFF851F00FF882400FF882300FF8B2400FF8A2600FF8B2900FF8C2800FF8C2A
      00FF8E2A00FF8F2D00FF8E3300FE4444445944444459D3D301FEDCDC14FFDCDC
      08FFDADA00FFDCDC00FFDDDD00FFDFDF00FFE0E000FFE1E100FFE3E300FFE5E5
      00FFE6E600FFE8E800FFE7E700FE444444592A2F2C751D843CFE419B5BFF3898
      54FF138535FF19893BFF339852FF45A262FF45A363FF44A362FF329A53FF188E
      3FFF168E3EFF178F40FF198E43FE2A302C75161618192D2DA1DB2323B8FF5A5A
      CBFF1313B4FF0000A9FF0909B2FF1E1EBAFF2121BBFF2121BBFF1212B8FF0000
      B1FF0000B2FF0000B4FF0000B3FF3B3BA4D16F6D6B97973802FFA75625FFA14B
      14FF933000FF953300FF9F450AFFA7541BFFA7561DFFA8561BFFA1490AFF993C
      00FF9C3E00FF9D4100FF9D4200FF6F6D6B977C7C76A4E2E201FFE8E82FFFE8E8
      1AFFE4E400FFE7E700FFE9E903FFECEC13FFEEEE12FFEFEF11FFEFEF01FFEFEF
      00FFF1F100FFF4F400FFF4F400FF7D7D76A42F36327D199646FF259D51FF0F94
      41FF1F9C4EFF2DA359FF4EB375FF6BC08FFF6EC393FF6AC190FF51B778FF2DA8
      5EFF109C49FF129E4BFF139F4CFF2F37327D19191C1D2121B1EC1D1DC0FF2020
      C1FF0303B7FF0F0FBCFF2424C4FF4747CFFF5252D1FF5252D2FF3D3DCDFF1212
      C3FF0000BBFF0000BDFF0000BEFF2C2CB5E6787571A2A34B00FFA64F07FFA345
      00FFA74E03FFAA560BFFB76D2AFFC28A48FFC48E4EFFC58C4AFFBC7532FFAF5B
      09FFA84E00FFAB5300FFAC5400FF787571A291917FB9ECEC02FFEFEF12FFEFEF
      00FFF0F000FFF4F403FFF7F725FFF9F942FFFAFA45FFFBFB42FFFBFB2BFFFBFB
      05FFFBFB00FFFEFE00FFFEFE00FF939380B9171818521EA052F908A149FF32B2
      68FF86D2A8FF7BCFA2FF66C894FF89D5ABFF9DDCB9FF8DD7AFFF61C993FF38BC
      73FF18B15DFF13B15BFF1AAD5DF917191853121213143C3CA8CB0000BDFF0505
      BDFF6363DCFF9494E7FF5B5BDBFF6767DEFF8383E3FF7B7BE3FF5555DCFF2626
      D0FF0303C7FF0000C7FF0000C9FF4646A3BD54535370AE5700FFAC5400FFBC71
      20FFD3A664FFD2A25FFFCE9C52FFD7AE6FFFDDB886FFD9B174FFCF9A4DFFC181
      1FFFB96800FFB96800FFBA6800FF545353706A6A688EF7F700FFF8F800FFFAFA
      20FFFEFE6DFFFEFE59FFFFFF4AFFFFFF6CFFFFFF82FFFFFF71FFFFFF51FFFFFF
      2AFFFFFF10FFFFFF12FFFFFF16FF6B6B688E00000009379062D930C175FF91DF
      B7FFA5E6C5FFBFEED6FFC3EFD9FFBEEDD5FFC3F0DAFFA4E7C6FF77DCACFF52D4
      96FF2CCB7BFF12C56BFF379869D9000000090202030344446F7B0404CCFF7979
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7676E7FF4E4E
      E0FF2525D9FF0101D2FF0000D4FF4040575C1E1E1E23AF8953E6C88B23FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB467FFD49F
      3DFFCD8D1AFFC78301FFB49353E61E1E1E232C2C2C35EDED2DF6FFFF2EFFFFFF
      9DFFFFFFB4FFFFFFC4FFFFFFBAFFFFFFB6FFFFFFC2FFFFFFABFFFFFF84FFFFFF
      5DFFFFFF43FFFFFF34FFEDED54F62C2C2C350000000028302C721ACE76FF9BE9
      C4FFC3F2DCFFD5F6E7FFDDF9ECFFDAF8EBFFCAF5E1FFB3F1D4FF88E8BBFF56E0
      A2FF24D786FF07D373FF28302C7200000000000000001F1F24251818CBED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7979
      EEFF3939E4FF0000DEFF3434B2C5080809090000000064636187D3971AFFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C675FFE0B3
      4EFFD89C19FFD49200FF6464618700000000000000007B7B74A1FFFF4BFFFFFF
      C9FFFFFFD7FFFFFFE0FFFFFFEBFFFFFFE6FFFFFFDEFFFFFFCAFFFFFFA8FFFFFF
      8AFFFFFF5FFFFFFF4DFF7B7B76A10000000000000000000000053A8E68CA2FE1
      93FFC8F7E2FFFDFEFEFFEDFCF5FFD0F9E6FFB7F5D9FF9CF2CBFF71EDB8FF3EE7
      9FFF09E285FF3B946ECA000000050000000000000000000000003F3F6D741111
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7373
      F1FF1717E9FF0000E8FF3535444600000000000000001717171AAE9868D9E3B0
      32FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC768FFE6B5
      35FFE1A600FFB29F68D91717171A000000000000000020202025D4D475E8FFFF
      84FFFFFFF4FFFFFFFFFFFFFFEEFFFFFFDDFFFFFFD0FFFFFFC3FFFFFFACFFFFFF
      8EFFFFFF69FFD3D38FE720202025000000000000000000000000010101133C8C
      69C41DED96FF8FF8CBFFC9FBE5FFBFFAE1FF9DF8D1FF71F6C0FF33F3A4FF03F0
      8FFF3C906EC40101011300000000000000000000000000000000070708083C3C
      90991616EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7777F6FF2121
      F4FF0101F2FF43436F72000000000000000000000000000000002727272EAF9C
      6CD6EDBD2EFFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE5BFFF0C12CFFEDB7
      02FFB2A26CD62727272E000000000000000000000000000000003333333FD1D1
      85E6FFFF90FFFFFFD3FFFFFFE8FFFFFFDEFFFFFFCFFFFFFFBDFFFFFFA4FFFFFF
      8BFFD1D19DE63232323E00000000000000000000000000000000000000000000
      0001242B286B39A074CD1EE294F31BFCA3FF15FCA0FF19E493F339A178CD242C
      296B000000010000000000000000000000000000000000000000000000000606
      07073C3C5F612929CBD32E2EF9FF4A4AFCFF4A4AFCFF2F2FFCFF0F0FFAFF3232
      BDC137374A4B0000000000000000000000000000000000000000000000001A1A
      1A1D5D5C5B7DB9A769DAF8C81DFFFACE25FFF9CB19FFF9C808FFBAA967DA5D5D
      5B7D1A1A1A1D0000000000000000000000000000000000000000000000001F1F
      1F246D6D6B91D4D49CE8FFFFA1FFFFFFADFFFFFFA9FFFFFFA1FFD4D4A4E86D6D
      6C911F1F1F240000000000000000000000000000000000000000000000000000
      00000000000000000001111312462A3630762A36307611131246000000010000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000018181A1B424274753737C7C72424E3E34141BBBB40405F5F0D0D
      0E0E000000000000000000000000000000000000000000000000000000000000
      0000010101021B1B1B1F4C4C4C6574736D9A75746E9B4D4D4C661C1C1C200101
      0102000000000000000000000000000000000000000000000000000000000000
      000003030304212121265C5C5B7B8A8A84B08A8A84B05C5C5B7B212121260303
      030400000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000200000000100010000000000000100000000000000000000
      000000000000000000000000FFFFFF000000FC3FE81700000000F00FF00F0000
      0000E007E00700000000C003C003000000008001800100000000800100000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000080018001000000008001800100000000C003C0030000
      0000E007E00700000000F81FF00F00000000EC1F000000000000F00700000000
      0000E003000000000000C0010000000000008001000000000000800000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000008000000000000000C001000000000000C00300000000
      0000E007000000000000F80F0000000000000000000000000000000000000000
      000000000000}
  end
  object dxComponentPrinter: TdxComponentPrinter
    CurrentLink = dxComponentPrinterLink1
    PreviewOptions.EnableOptions = [peoPageBackground, peoPageSetup, peoPreferences, peoPrint, peoReportDesign]
    PreviewOptions.VisibleOptions = [pvoPageBackground, pvoPageSetup, pvoPreferences, pvoPrint, pvoReportDesign, pvoPrintStyles, pvoReportFileOperations]
    PreviewOptions.Caption = 'Visualiza'
    PrintTitle = 'Impress'#227'o Arquivo Retorno'
    Version = 0
    Left = 32
    Top = 637
    PixelsPerInch = 96
    object dxComponentPrinterLink1: TdxGridReportLink
      Active = True
      Component = cxgrdRetorno
      DesignerCaption = 'Visualizar'
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 5080
      PrinterPage.GrayShading = True
      PrinterPage.Header = 5080
      PrinterPage.Margins.Bottom = 12700
      PrinterPage.Margins.Left = 12700
      PrinterPage.Margins.Right = 12700
      PrinterPage.Margins.Top = 12700
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 215900
      PrinterPage.PageSize.Y = 279400
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ReportDocument.Caption = 'Impress'#227'o Arquivo Retorno'
      ReportDocument.CreationDate = 45905.766759131950000000
      ReportTitle.Text = 'Arquivo Retorno'
      ShowPageFooter = False
      ShowPageHeader = False
      ShowPageRowHeader = False
      OptionsView.Footers = False
      OptionsView.BandHeaders = False
      OptionsView.Caption = False
      OptionsView.ExpandButtons = False
      OptionsView.FilterBar = False
      OptionsView.GroupFooters = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
