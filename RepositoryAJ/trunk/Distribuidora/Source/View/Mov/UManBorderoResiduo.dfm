inherited FrmManBorderoResiduo: TFrmManBorderoResiduo
  Caption = 'Manuten'#231#227'o de Border'#244' de Res'#237'duo'
  ClientHeight = 494
  ClientWidth = 1105
  ExplicitWidth = 1121
  ExplicitHeight = 533
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 434
    Width = 1105
    ExplicitTop = 434
    ExplicitWidth = 1105
    inherited btnCancelar: TcxButton
      Left = 800
      LookAndFeel.SkinName = ''
      ExplicitLeft = 800
    end
    inherited btnConfirmar: TcxButton
      Left = 901
      LookAndFeel.SkinName = ''
      ExplicitLeft = 901
    end
    inherited btnFechar: TcxButton
      Left = 1002
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1002
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 1105
    Height = 434
    ExplicitWidth = 1105
    ExplicitHeight = 434
    inherited pgcManutencao: TcxPageControl
      Width = 1101
      Height = 430
      ExplicitTop = 2
      ExplicitWidth = 1101
      ExplicitHeight = 430
      ClientRectBottom = 430
      ClientRectRight = 1101
      inherited tsDadosPrincipais: TcxTabSheet
        ExplicitTop = 24
        ExplicitWidth = 1101
        ExplicitHeight = 406
        inherited pnlDadosPrincipais: TPanel
          Width = 1101
          Height = 406
          ExplicitTop = 0
          ExplicitWidth = 1101
          ExplicitHeight = 406
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1097
            Height = 51
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 15
              Top = 6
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
              Left = 129
              Top = 6
              Width = 64
              Height = 13
              Caption = 'Data Emiss'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 251
              Top = 6
              Width = 31
              Height = 13
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 390
              Top = 7
              Width = 20
              Height = 13
              Caption = 'Tipo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtBDS_ID: TcxDBTextEdit
              Left = 15
              Top = 22
              DataBinding.DataField = 'BDS_ID'
              DataBinding.DataSource = DMBorderoResiduo.dsTB_BORDERO_RESIDUO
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
              Width = 107
            end
            object dbedtBDS_DT_EMISSAO: TJvDBDateEdit
              Left = 129
              Top = 22
              Width = 114
              Height = 21
              DataField = 'BDS_DT_EMISSAO'
              DataSource = DMBorderoResiduo.dsTB_BORDERO_RESIDUO
              ReadOnly = True
              CheckOnExit = True
              DefaultToday = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 1
              DisabledTextColor = clWindowText
            end
            object dbcbbBDS_STATUS: TJvDBComboBox
              Left = 251
              Top = 22
              Width = 133
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'BDS_STATUS'
              DataSource = DMBorderoResiduo.dsTB_BORDERO_RESIDUO
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'ATIVO'
                'CANCELADO')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'C')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbBDS_TIPO: TJvDBComboBox
              Left = 390
              Top = 22
              Width = 133
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'BDS_TIPO'
              DataSource = DMBorderoResiduo.dsTB_BORDERO_RESIDUO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'RECEBIMENTO'
                'PAGAMENTO')
              ParentFont = False
              TabOrder = 3
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'R'
                'P')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbBDS_TIPOChange
            end
          end
          object pgcItens: TcxPageControl
            Left = 2
            Top = 53
            Width = 1097
            Height = 351
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            Properties.ActivePage = tsPagamentos
            Properties.CustomButtons.Buttons = <>
            ClientRectBottom = 351
            ClientRectRight = 1097
            ClientRectTop = 24
            object tsRecebimentos: TcxTabSheet
              Caption = 'Recebimentos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              object pnlRecebimento: TPanel
                Left = 0
                Top = 0
                Width = 1097
                Height = 327
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object pnlControleRec: TPanel
                  Left = 2
                  Top = 2
                  Width = 1093
                  Height = 31
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Recebimentos'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -16
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                end
                object cxgrdRecebimentos: TcxGrid
                  Left = 2
                  Top = 33
                  Width = 1093
                  Height = 248
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  object cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    ScrollbarAnnotations.CustomAnnotations = <>
                    DataController.DataSource = DMBorderoResiduo.dsLISTA_BORDERO_RESIDUO_REC
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Editing = False
                    OptionsData.Inserting = False
                    OptionsSelection.CellSelect = False
                    OptionsView.GroupByBox = False
                    OptionsView.Indicator = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    object cxgrdbclmnRecebimentosDBTableView1BDSR_SEQUECIAL: TcxGridDBColumn
                      DataBinding.FieldName = 'BDSR_SEQUECIAL'
                      Width = 43
                    end
                    object cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilRecebimento
                      Properties.Items = <
                        item
                          Description = 'ABERTO'
                          ImageIndex = 0
                          Value = 'AB'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 1
                          Value = 'CN'
                        end
                        item
                          Description = 'BAIXADO'
                          ImageIndex = 2
                          Value = 'BX'
                        end
                        item
                          Description = 'PARC. BAIXADO'
                          ImageIndex = 3
                          Value = 'PB'
                        end
                        item
                          Description = 'BOLETO'
                          ImageIndex = 7
                          Value = 'BL'
                        end
                        item
                          Description = 'PAGO CARTAO'
                          ImageIndex = 8
                          Value = 'PC'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 45
                    end
                    object cxgrdbclmnRecebimentosDBTableView1REC_TIPO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_TIPO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilRecebimento
                      Properties.Items = <
                        item
                          Description = 'DUPLICATA'
                          ImageIndex = 4
                          Value = 'DP'
                        end
                        item
                          Description = 'JUROS'
                          ImageIndex = 5
                          Value = 'JR'
                        end
                        item
                          Description = 'CR'#201'DITO'
                          ImageIndex = 6
                          Value = 'CR'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 38
                    end
                    object cxgrdbclmnRecebimentosDBTableView1BDSR_RECEBIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'BDSR_RECEBIMENTO'
                      Width = 68
                    end
                    object cxgrdbclmnRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_DT_EMISSAO'
                      Width = 84
                    end
                    object cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                      Width = 90
                    end
                    object cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_DOCUMENTO'
                      Width = 87
                    end
                    object cxgrdbclmnRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'VALOR_DOCUMENTO'
                      Width = 90
                    end
                    object cxgrdbtblvwRecebimentosDBTableView1REC_VALOR_DESCONTO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_VALOR_DESCONTO'
                      Width = 87
                    end
                    object cxgrdbtblvwRecebimentosDBTableView1REC_VALOR_ACRESCIMO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_VALOR_ACRESCIMO'
                      Width = 90
                    end
                    object cxgrdbtblvwRecebimentosDBTableView1BDSR_VALOR_MULTA: TcxGridDBColumn
                      DataBinding.FieldName = 'BDSR_VALOR_MULTA'
                      Width = 72
                    end
                    object cxgrdbtblvwRecebimentosDBTableView1BDSR_VALOR_JUROS: TcxGridDBColumn
                      DataBinding.FieldName = 'BDSR_VALOR_JUROS'
                      Width = 72
                    end
                    object cxgrdbtblvwRecebimentosDBTableView1VALOR_TOTAL: TcxGridDBColumn
                      DataBinding.FieldName = 'VALOR_TOTAL'
                      Width = 80
                    end
                    object cxgrdbclmnRecebimentosDBTableView1BDSR_VALOR: TcxGridDBColumn
                      DataBinding.FieldName = 'BDSR_VALOR'
                      Width = 79
                    end
                    object cxgrdbclmnRecebimentosDBTableView1REC_CLIENTE: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_CLIENTE'
                      Width = 56
                    end
                    object cxgrdbclmnRecebimentosDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                      Width = 251
                    end
                    object cxgrdbtblvwRecebimentosDBTableView1REC_COBRAR_JUROS: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_COBRAR_JUROS'
                      PropertiesClassName = 'TcxCheckBoxProperties'
                      Properties.NullStyle = nssUnchecked
                      Properties.ValueChecked = 'S'
                      Properties.ValueUnchecked = 'N'
                      Width = 56
                    end
                    object cxgrdbtblvwRecebimentosDBTableView1REC_BOLETO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_BOLETO'
                      PropertiesClassName = 'TcxCheckBoxProperties'
                      Properties.NullStyle = nssUnchecked
                      Properties.ValueChecked = 'S'
                      Properties.ValueUnchecked = 'N'
                      Width = 46
                    end
                  end
                  object cxgrdlvlRecebimentosLevel1: TcxGridLevel
                    GridView = cxgrdbtblvwRecebimentosDBTableView1
                  end
                end
                object pnlControleRecebimentos: TPanel
                  Left = 2
                  Top = 281
                  Width = 1093
                  Height = 44
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlControleRecebimentos'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 2
                  DesignSize = (
                    1093
                    44)
                  object Label5: TLabel
                    Left = 614
                    Top = 3
                    Width = 73
                    Height = 13
                    Caption = 'Valor Cr'#233'dito'
                    FocusControl = dbedtFC_VALOR_CREDITO_REC
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label6: TLabel
                    Left = 729
                    Top = 3
                    Width = 91
                    Height = 13
                    Caption = 'Valor Acr'#233'scimo'
                    FocusControl = dbedtFC_VALOR_JUROS
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label16: TLabel
                    Left = 844
                    Top = 3
                    Width = 85
                    Height = 13
                    Caption = 'Valor Desconto'
                    FocusControl = dbedtFC_VALOR_DESCONTO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label7: TLabel
                    Left = 959
                    Top = 3
                    Width = 61
                    Height = 13
                    Caption = 'Valor Total'
                    FocusControl = dbedtFC_VALOR_REC
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object btnExcluirRec: TBitBtn
                    Left = 168
                    Top = 7
                    Width = 112
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Excluir [F10]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAA6BF0
                      B477F0BA7FF0B77BEFB276F0AD6EEEAC6DEFAF6FEEAC6DFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF9292929999999C9C9C9B9B9B989898959595939393959595939393FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFF6CE97FAE2B1FAE2B1F8D7A3F4CA92F0BC81EFB073EFAF
                      6FF2B77AF3C086F4C58BF2BF84EFAF72EEAC6DFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9CBCBCBCBCBCBC5C5C5BCBCBC
                      B2B2B2AAAAAA9595959B9B9BA0A0A0A3A3A39F9F9F969696939393FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFAE2B1FFFCD4FEF7CEFB
                      E5B6F8D7A3F3C991F7BF86F4B175F0AD6EFFBF8BFFCC9FFFD9ADFFE2B4FBE5B6
                      F3C187EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5
                      B5DBDBDBD8D8D8CECECEC5C5C5BBBBBBB8B8B8ADADAD959595A7A7A7B0B0B0B6
                      B6B6B8B8B8B8B8B8A1A1A1939393FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFCF2C6FFFFD8FEF3C9FBE5B5F8D7A3F8CB95D0C284E2C18AF4C0
                      8F7EAD5558A54182B763E9E1B4FFF7CFFFF6CAF2BC82EEAC6DFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFBFBFBFDDDDDDD6D6D6CDCDCDC5C5C5BFBFBF
                      A5A5A5B1B1B1B0B0B09595958F8F8F9B9B9BB5B5B5C3C3C3C1C1C19E9E9E9393
                      93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF6D09AFFFFD9FEF7CEFA
                      E5B6F7D7A4FFCE9CA4BB6F3199283C9C2D007B000079000078001F931BD3E5B4
                      FFFFE0F8DAA9EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAAAA
                      AADDDDDDD8D8D8CDCDCDC5C5C5C4C4C4B3B3B39797978888886060605F5F5F5E
                      5E5E818181B4B4B4CACACAB1B1B1939393FF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFEEAB6CEEA969F4CA92FEF2C6FCEFC2F7DAA6FFCB97BAC07B018002007B
                      00017F010481030D890B00760033A02EFBFCE0FAD4A0EEAC6DFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF939393919191A6A6A6D5D5D5D3D3D3C6C6C6C2C2C2
                      B8B8B86E6E6E6060606363636767677272725D5D5D898989C9C9C9AEAEAE9393
                      93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAB6CEEAA6BEDA667EFB476F6
                      D39EFAE2B1FFDEB0C9CE91068305007B000A8609B1DAABEBF6E9EEAC6D028103
                      99C174FEB781EEAC6DEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9393939292
                      92909090989898ACACACCBCBCBCDCDCDC0C0C07676766060606E6E6EB1B1B1CA
                      CACAA8A8A8666666858585A2A2A2939393939393FF00FFFF00FFFF00FFFF00FF
                      FF00FFEEAD6FEFAF72EEAD6FEEAA6BEEA969EFAF6FF8BD86D3CC930281030078
                      000079006DBD6AFBFEFAFFFFFF7DC5794A9A2FFAB57EEEAA6BEEAC6DFF00FFFF
                      00FFFF00FFFF00FFFF00FF949494969696949494929292919191959595A2A2A2
                      C1C1C17272725E5E5E5F5F5F9E9E9ED3D3D3D6D6D68989895252529F9F9F9292
                      92939393FF00FFFF00FFFF00FFFF00FFFF00FFF2B57AF3B780F2B67EF2B57BF2
                      B278F0B176F4AD72E3BC8745A74145A9424FAF4C67B760E7F3E2FFFFFFFFFFFF
                      B1CC95E5B174EEAA6BEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9B9E9E
                      9E9C9C9C9B9B9B9A9A9A989898989898C2C2C2A2A2A29090909393939A9A9AC6
                      C6C6D6D6D6D6D6D6989898939393929292939393FF00FFFF00FFFF00FFFF00FF
                      EEAC6DF6C08CF7C190F7C08EF6BF8BF6BD89F4BC87F7BB84E2C693FAF6EDFFFF
                      FFFFFFFFEEF4E9CAE6C5C0E2BCB1DCADC7D3A3F3B67DEEAB6CEEAC6DFF00FFFF
                      00FFFF00FFFF00FF939393A4A4A4A6A6A6A5A5A5A4A4A4A3A3A3A1A1A1A1A1A1
                      A0A0A0CDCDCDD6D6D6D6D6D6CECECEC3C3C3C1C1C1BBBBBBB7B7B79C9C9C9393
                      93939393FF00FFFF00FFFF00FFFF00FFF2B278FBCBA1FBCBA1FBC99EFAC99CFA
                      C699F8C598FFC698CBC48B62B65BFFFFFFFFFFFFA3D59E0D880C038003007B00
                      429D30FEC295F0B073F0B073FF00FFFF00FFFF00FFFF00FF9A9A9AAFAFAFAFAF
                      AFAEAEAEACACACABABABAAAAAAADADADB4B4B4A8A8A8D6D6D6D6D6D6B6B6B672
                      72726666666060608B8B8BABABAB979797979797FF00FFFF00FFFF00FFFF00FF
                      F4C08BFED8B2FCD4ADFCD3ABFCD0A9FCD0A9FCD0A9FFCEA6F7D5B221921A66BA
                      63FFFFFFFFFFFF83C67E007B00007B00379C2CFECCA4F4B57DF4B57DFF00FFFF
                      00FFFF00FFFF00FFA3A3A3B7B7B7B5B5B5B4B4B4B3B3B3B3B3B3B3B3B3B3B3B3
                      C2C2C2818181ABABABD6D6D6D6D6D6ABABAB606060606060898989B1B1B19D9D
                      9D9D9D9DFF00FFFF00FFFF00FFFF00FFFAD1A3FFE2BCFEDEB7FEDDB6FEDCB5FE
                      DAB4FED9B2FED7AFFFDEC28BBF7200790038A13462B75E1F951E017E01007B00
                      2F9927FCD5B4F8BD8AF8BD8AEEAC6DFF00FFFF00FFFF00FFAFAFAFBCBCBCB9B9
                      B9B9B9B9B8B8B8B8B8B8B7B7B7B6B6B6C6C6C6AEAEAE5F5F5F8D8D8D9F9F9F82
                      8282636363606060878787B7B7B7A4A4A4A4A4A4939393FF00FFFF00FFEFB274
                      FEE7BFFEEDC5FEEAC2FEE9C0FEE7BFFEE5BDFEE5BDFEE3BBFFE2BCFBE9CB39A0
                      31007300007600007B00007B000A8709269721F8DDBCFCC99AFCC99AEEAC6DFF
                      00FFFF00FF979797BCBCBCBFBFBFBEBEBEBDBDBDBCBCBCBCBCBCBCBCBCBBBBBB
                      BCBCBCC0C0C08C8C8C5C5C5C5D5D5D6060606060606F6F6F848484B9B9B9ADAD
                      ADADADAD939393FF00FFFF00FFF3BF84FFF7CFFFF7CFFFF6CCFFF2CAFFF2C9FF
                      F0C7FFEFC7FFEEC6FEEDC4FFEDCAE9E9C252AD48138B110986083FA436CADEB1
                      7EBF6CEEE2BAFFD7ABFFD7ABEEAC6DFF00FFFF00FFA0A0A0C3C3C3C3C3C3C2C2
                      C2C1C1C1C1C1C1C0C0C0C0C0C0C0C0C0BEBEBEC1C1C1C3C3C39696967777776E
                      6E6E8E8E8EBEBEBEA4A4A4B4B4B4B5B5B5B5B5B5939393FF00FFFF00FFF6D09A
                      FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFF8D1FFF8D0FFF8D0FFF7CFFFF6CCFFF8
                      D1FFF8DAF0F0CCEAEEC6FFF3D4FFF2D0FFF2D0FCEDC7FCE6BBFCE6BBEEAC6DFF
                      00FFFF00FFAAAAAAC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C4C4C4C4C4C4C4C4C4
                      C3C3C3C2C2C2C4C4C4CECECEC8C8C8C6C6C6CCCCCCC4C4C4C4C4C4BFBFBFBABA
                      BABABABA939393FF00FFFF00FFFAE2B1FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FF
                      FBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFED5FFFFD9FFFFDCFFFFD9FFFFD9FFFCD4
                      FFF8D0FFF7CFFEF3C9FEF3C9F2B77AFF00FFFF00FFB5B5B5C7C7C7C5C5C5C5C5
                      C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6C7C7C7C8C8C8C7
                      C7C7C7C7C7C5C5C5C4C4C4C3C3C3C0C0C0C0C0C09B9B9BFF00FFFF00FFFBEABD
                      FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFCD4FFFED5FFFFD9FFFFD9FCF2
                      C6F7D499F4C481F4C481F6D095FBE6B6FFF6CCFFFFD8FFFED5FFFED5F3C086FF
                      00FFFF00FFBBBBBBC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6
                      C7C7C7C7C7C7BFBFBFAAAAAA9F9F9F9F9F9FA8A8A8B8B8B8C2C2C2C7C7C7C6C6
                      C6C6C6C6A0A0A0FF00FFFF00FFF4CA92FEFBD3FFFFD9FFFFD8FFFED5FFFCD4FF
                      FBD3FEF7CEFBEBBBF8D9A1F3C07EEEA75CEB9D4EEB9D4EEB9D4EEBA159EFAF6F
                      F8C188FCD9A7FFF2C9FFF2C9F3C991FF00FFFF00FFA6A6A6C4C4C4C7C7C7C7C7
                      C7C6C6C6C5C5C5C5C5C5C2C2C2BABABAAEAEAE9D9D9D8B8B8B83838383838383
                      8383898989959595A3A3A3B2B2B2C1C1C1C1C1C1A5A5A5FF00FFFF00FFFF00FF
                      F0BA7FF6CE97F4CB95F4C68FF3C28AF2BD83EFB274EEA965EDA45CEDA058EDA1
                      55EDA154EDA154EDA359EEAA69F3B579F8BD86FABC84FBC48CF7BF86F8BD86FF
                      00FFFF00FFFF00FF9C9C9CA9A9A9A7A7A7A5A5A5A2A2A29F9F9F9797978F8F8F
                      8B8B8B8989898787878787878787878989899191919B9B9BA2A2A2A2A2A2A6A6
                      A6A2A2A2A2A2A2FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEDA355EEA762F0B073F8BC83
                      FAC089FAC088FABF87FABF87F8BD86FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8787878E
                      8E8E979797A1A1A1A4A4A4A4A4A4A3A3A3A3A3A3A2A2A2FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFF4B67AFAC088FAC088FAC088FAC088FAC088FAC089FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9C9C9CA4A4A4A4A4A4A4A4A4A4A4
                      A4A4A4A4A4A4A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FAC088FAC088FAC088FAC088FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFA4A4A4A4A4A4A4A4A4A4A4A4FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 1
                    OnClick = btnExcluirRecClick
                  end
                  object btnSelecionarRec: TBitBtn
                    Left = 4
                    Top = 7
                    Width = 163
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Sel. Recebimentos [F8]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FF92635DA46769A46769A46769A46769A46769A46769A46769A46769A467
                      69A46769A46769A46769A46769A46769A46769A46769A46769A46769FF00FFFF
                      00FFFF00FFFF00FFFF00FF8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C
                      8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C
                      8C8C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF92635DFEDCB6FEDCB6FEDCB6FE
                      D7ADFED7ADFED4A6FED4A6FED4A6FED09EFED09EFED09EFED09EFECB96FECB96
                      FECB96FECB96FECB969F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                      E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E1D5D5D5D5D5D5D5D5D5D5
                      D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF92635DFEE0BDFEDCB6FEDCB6FEDCB6FED7ADFED7ADFED7ADFED4A6FED4
                      A6FED09EFED09EFED09EFED09EFED09EFECB96FECB96FECB969F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF939393E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5
                      D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF936560FEE1C1FEE0BDFEE0BDFE
                      DCB6FEDCB6FED7ADFED7ADFED4A6FED4A6FED4A6FED4A6008100FED09EFED09E
                      FECB96FED09EFECB969F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                      E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E18C
                      8C8CD5D5D5D5D5D5D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF92635DFEE1C1FEE1C1FEE0BDFEE0BDFEDCB6FEDCB6FED8AEFED8AEFED7
                      ADFED4A6008100008100008100FED09EFED09EFECB96FECB969F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF939393E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5D5D5
                      E1E1E1D5D5D5D5D5D5D5D5D58C8C8C8C8C8C8C8C8CD5D5D5D5D5D5D5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF936560FEE6CDFEE1C1D58127D5
                      8127D58127D58127D58127D58127FED7AD008100327725648E43008100548437
                      FED09EFED09EFED09E9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                      E1E1E1E19A9A9A9393939A9A9A9A9A9A9A9A9A9A9A9AE1E1E18C8C8CA2A2A2B9
                      B9B98C8C8CB0B0B0D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF936560FEE9CFFEE6CDFEE1C1FEE1C1FEE0BDFEE0BDFEE0BDFEDCB6FEDC
                      B6008100F6D3A7FED7ADAFB174008100008100FED09EFED09E9F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF939393E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1
                      E1E1E1E1E1E1E1E1E18C8C8CD5D5D5E1E1E1AEAEAE8C8C8C8C8C8CD5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF9F6F60FEEAD4FEEAD4FEE6CDFE
                      E6CDFEE1C1FEE1C1FEE0BDFEE0BDFEDCB6FEDCB6FED8AEFED7ADFED7ADEECE9E
                      008100008100FED09E9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF9A9A9AE9E9
                      E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5
                      D5D5E1E1E1D5D5D58C8C8C8C8C8CD5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF9F6F60FFEBD8FEEAD4FEE9CFFEE6CDFEE6CDFEE1C1FEE1C1FEE0BDFEDE
                      BCFEDCB6FED8AEFEDCB6FED7ADFED7ADFED7ADFED4A6FED09E9F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF9A9A9AE9E9E9E9E9E9E1E1E1E9E9E9E1E1E1E1E1E1
                      E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E1D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFA17265FFEBD8FFEBD8FEEAD4FE
                      EAD4FEE6CDFEE6CDFEE1C1FEE6CDFEDEBCFEDEBCFEDEBC008100FEDCB6FED7AD
                      FED7ADFED7ADFED4A69F6F60FF00FFFF00FFFF00FFFF00FFFF00FF9A9A9AE9E9
                      E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E18C
                      8C8CD5D5D5E1E1E1D5D5D5D5D5D5E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFA17265FEF2E5FFEBD8FFEBD8FEEAD4FEEAD4FEE6CDFEE6CDFEE1C1FEE1
                      C1FEE1C1008100008100008100FEDCB6FED7ADFED7ADFED7AD9F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF9A9A9AE9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E9E9E9
                      E1E1E1E1E1E1E1E1E1E1E1E18C8C8C8C8C8C8C8C8CE1E1E1E1E1E1D5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFAC7969FEF2E5FEF2E5D58127D5
                      8127D58127D58127D58127D58127FEE6CD008100327A2964934C00810054893E
                      FED8AEFEDCB6FED7AD9F6F60FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                      F1E9E9E99A9A9A9A9A9A9A9A9A9A9A9AA2A2A29A9A9AE1E1E18C8C8CA2A2A2B9
                      B9B9939393B0B0B0E1E1E1E1E1E1D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFB17E6BFEF4EAFEF2E5FEF2E5FEEFE0FFEBD8FFEBD8FEEAD4FEEAD4FEE6
                      CD008100F6E0C0FEE1C1AFBA84008100008100FED8AEFEDCB6A07063FF00FFFF
                      00FFFF00FFFF00FFFF00FFA2A2A2E9E9E9F1F1F1F1F1F1E9E9E9E9E9E9E9E9E9
                      E9E9E9E9E9E9E1E1E1939393E1E1E1E1E1E1E1E1E18C8C8C8C8C8CD5D5D5E1E1
                      E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFB6816CFEF4EAFEF4EAFEF2E5FE
                      F2E5FEF2E5FFEBD8FFEBD8FEEAD4FEEAD4FEE6CDFEE6CDFEE1C1FEE1C1EED9B5
                      008100008100FEDCB69F6F60FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                      F1F1F1F1E9E9E9F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E9
                      E9E9E1E1E1E1E1E18C8C8C8C8C8CE1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFBB846EFFF8EFFFF8EFFEF4EAFEF2E5FEF2E5FEF2E5FFEBD8FEEFE0FEEA
                      D4FEEAD4FEE9CFFEE6CDFEE6CDFEE1C1FEE1C1FEE0BDFEE0BD896A63FF00FFFF
                      00FFFF00FFFF00FFFF00FFAEAEAEE9E9E9F1F1F1F1F1F1E9E9E9F1F1F1E9E9E9
                      E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1
                      E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFC0896FFFF8EFFFF8EFFFF8EFFF
                      F8EFFEF2E5FEF2E5FEF2E5FEEFE0FFEBD8FEEAD4FEEAD4008100FEE6CDFEE6CD
                      FEE1C1FEE1C1FEE1C1806762FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                      F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9E993
                      9393E1E1E1E1E1E1E1E1E1E1E1E1E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFC58C70FEFDFAFFF8EFFFF8EFFFF8EFFFF8EFFEF2E5FEF2E5FEF2E5FEEF
                      E0FEEFE0008100008100008100FEE6CDFEE6CDFEE6CDFEE1C1846964FF00FFFF
                      00FFFF00FFFF00FFFF00FFAEAEAEF1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9
                      F1F1F1F1F1F1E9E9E9E9E9E98C8C8C8C8C8C939393E9E9E9E1E1E1E1E1E1E1E1
                      E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFCB9173FEFDFAFEFDFAD58127D5
                      8127D58127D58127D58127D58127FEF2E5008100327A29649956008100548F47
                      FEE6CDFEE6CDFEE1C19F6F60FF00FFFF00FFFF00FFFF00FFFF00FFAEAEAEF1F1
                      F1F1F1F19A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9AF1F1F1939393AEAEAEC4
                      C4C48C8C8CB9B9B9E9E9E9E9E9E9E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFCB9173FEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8EFFFF8EFFEF4EAFEF2
                      E5008100F7EEDAFFEBD8AFC497008100008100FEE6CDFEE6CDA46769FF00FFFF
                      00FFFF00FFFF00FFFF00FFB0B0B0F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1
                      F1F1F1F1F1F1E9E9E98C8C8CE1E1E1E9E9E9E9E9E99393938C8C8CE1E1E1E1E1
                      E1939393FF00FFFF00FFFF00FFFF00FFFF00FFD49875FEFDFAFEFDFAFEFDFAFE
                      FDFAFEFDFAFFF8EFFFF8EFFFF8EFFEF4EAFEF4EAFEF2E5FEF2E5FEF2E5EFE6CF
                      008100008100FEE9CF846964FF00FFFF00FFFF00FFFF00FFFF00FFB0B0B0F1F1
                      F1F1F1F1F4F4F4F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9F1F1F1F1
                      F1F1E9E9E9E1E1E18C8C8C939393E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFD49875FEFDFAFEFDFAFEFDFAFEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8
                      EFFEF4EAFEF4EAFEF2E5FEF2E5FEEFE0FFEBD8FFEBD8FEEAD4846964FF00FFFF
                      00FFFF00FFFF00FFFF00FFB0B0B0F1F1F1F4F4F4F4F4F4F4F4F4F1F1F1F1F1F1
                      F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9
                      E98C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFD49875FEFDFAFEFDFAFEFDFAFE
                      FDFAFEFDFAFEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8EFFEF4EAFEF2E5FEF2E5
                      FEF2E5FEEFE0FFEBD8846964FF00FFFF00FFFF00FFFF00FFFF00FFB0B0B0F1F1
                      F1F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1
                      F1F1F1F1F1F1F1F1E9E9E9E9E9E9E9E9E98C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFCF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68846964FF00FFFF
                      00FFFF00FFFF00FFFF00FFAEAEAEB0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0
                      B0B0B0AEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AE9A9A9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 0
                    OnClick = btnSelecionarRecClick
                  end
                  object dbedtFC_VALOR_CREDITO_REC: TcxDBCurrencyEdit
                    Left = 614
                    Top = 18
                    DataBinding.DataField = 'FC_VALOR_CREDITO_REC'
                    DataBinding.DataSource = DMBorderoResiduo.dsTB_BORDERO_RESIDUO
                    ParentFont = False
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clOlive
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    TabOrder = 2
                    Width = 109
                  end
                  object dbedtFC_VALOR_JUROS: TcxDBCurrencyEdit
                    Left = 729
                    Top = 18
                    DataBinding.DataField = 'FC_VALOR_JUROS'
                    DataBinding.DataSource = DMBorderoResiduo.dsTB_BORDERO_RESIDUO
                    ParentFont = False
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clMaroon
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    TabOrder = 3
                    Width = 109
                  end
                  object dbedtFC_VALOR_DESCONTO: TcxDBCurrencyEdit
                    Left = 844
                    Top = 18
                    DataBinding.DataField = 'FC_VALOR_DESCONTO'
                    DataBinding.DataSource = DMBorderoResiduo.dsTB_BORDERO_RESIDUO
                    ParentFont = False
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clRed
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    TabOrder = 4
                    Width = 109
                  end
                  object dbedtFC_VALOR_REC: TcxDBCurrencyEdit
                    Left = 959
                    Top = 18
                    DataBinding.DataField = 'FC_VALOR_REC'
                    DataBinding.DataSource = DMBorderoResiduo.dsTB_BORDERO_RESIDUO
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00; -,0.00'
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clBlue
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    TabOrder = 5
                    Width = 109
                  end
                end
              end
            end
            object tsPagamentos: TcxTabSheet
              Caption = 'Pagamentos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageIndex = 1
              ParentFont = False
              object pnlPagamentos: TPanel
                Left = 0
                Top = 0
                Width = 1097
                Height = 327
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object pnl1: TPanel
                  Left = 2
                  Top = 2
                  Width = 1093
                  Height = 31
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Pagamentos'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -16
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                end
                object pnl2: TPanel
                  Left = 2
                  Top = 281
                  Width = 1093
                  Height = 44
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlControleRecebimentos'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 1
                  DesignSize = (
                    1093
                    44)
                  object Label1: TLabel
                    Left = 686
                    Top = 4
                    Width = 67
                    Height = 13
                    Caption = 'Qtde D'#233'bito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label2: TLabel
                    Left = 386
                    Top = 4
                    Width = 71
                    Height = 13
                    Caption = 'Qtde Cr'#233'dito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object dbtxtBDS_QTDE_CREDITO_PAG: TDBText
                    Left = 386
                    Top = 20
                    Width = 71
                    Height = 17
                    Alignment = taRightJustify
                    Color = clWindow
                    DataField = 'BDS_QTDE_CREDITO_PAG'
                    DataSource = DMBorderoResiduo.dsTB_BORDERO_RESIDUO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clOlive
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                  end
                  object dbtxtBDS_QTDE_PAG: TDBText
                    Left = 686
                    Top = 20
                    Width = 67
                    Height = 17
                    Alignment = taRightJustify
                    Color = clWindow
                    DataField = 'BDS_QTDE_PAG'
                    DataSource = DMBorderoResiduo.dsTB_BORDERO_RESIDUO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clGreen
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                  end
                  object Label3: TLabel
                    Left = 764
                    Top = 4
                    Width = 69
                    Height = 13
                    Caption = 'Valor D'#233'bito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object dbtxtBDS_VALOR_PAG: TDBText
                    Left = 764
                    Top = 20
                    Width = 93
                    Height = 17
                    Alignment = taRightJustify
                    Color = clWindow
                    DataField = 'BDS_VALOR_PAG'
                    DataSource = DMBorderoResiduo.dsTB_BORDERO_RESIDUO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clGreen
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                  end
                  object Label4: TLabel
                    Left = 474
                    Top = 4
                    Width = 73
                    Height = 13
                    Caption = 'Valor Cr'#233'dito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object dbtxtFC_VALOR_CREDITO_PAG: TDBText
                    Left = 474
                    Top = 20
                    Width = 93
                    Height = 17
                    Alignment = taRightJustify
                    Color = clWindow
                    DataField = 'FC_VALOR_CREDITO_PAG'
                    DataSource = DMBorderoResiduo.dsTB_BORDERO_RESIDUO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clOlive
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                  end
                  object btnExcluirPagamento: TBitBtn
                    Left = 173
                    Top = 7
                    Width = 112
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Excluir [F10]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAA6BF0
                      B477F0BA7FF0B77BEFB276F0AD6EEEAC6DEFAF6FEEAC6DFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF9292929999999C9C9C9B9B9B989898959595939393959595939393FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFF6CE97FAE2B1FAE2B1F8D7A3F4CA92F0BC81EFB073EFAF
                      6FF2B77AF3C086F4C58BF2BF84EFAF72EEAC6DFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9CBCBCBCBCBCBC5C5C5BCBCBC
                      B2B2B2AAAAAA9595959B9B9BA0A0A0A3A3A39F9F9F969696939393FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFAE2B1FFFCD4FEF7CEFB
                      E5B6F8D7A3F3C991F7BF86F4B175F0AD6EFFBF8BFFCC9FFFD9ADFFE2B4FBE5B6
                      F3C187EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5
                      B5DBDBDBD8D8D8CECECEC5C5C5BBBBBBB8B8B8ADADAD959595A7A7A7B0B0B0B6
                      B6B6B8B8B8B8B8B8A1A1A1939393FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFCF2C6FFFFD8FEF3C9FBE5B5F8D7A3F8CB95D0C284E2C18AF4C0
                      8F7EAD5558A54182B763E9E1B4FFF7CFFFF6CAF2BC82EEAC6DFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFBFBFBFDDDDDDD6D6D6CDCDCDC5C5C5BFBFBF
                      A5A5A5B1B1B1B0B0B09595958F8F8F9B9B9BB5B5B5C3C3C3C1C1C19E9E9E9393
                      93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF6D09AFFFFD9FEF7CEFA
                      E5B6F7D7A4FFCE9CA4BB6F3199283C9C2D007B000079000078001F931BD3E5B4
                      FFFFE0F8DAA9EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAAAA
                      AADDDDDDD8D8D8CDCDCDC5C5C5C4C4C4B3B3B39797978888886060605F5F5F5E
                      5E5E818181B4B4B4CACACAB1B1B1939393FF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFEEAB6CEEA969F4CA92FEF2C6FCEFC2F7DAA6FFCB97BAC07B018002007B
                      00017F010481030D890B00760033A02EFBFCE0FAD4A0EEAC6DFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF939393919191A6A6A6D5D5D5D3D3D3C6C6C6C2C2C2
                      B8B8B86E6E6E6060606363636767677272725D5D5D898989C9C9C9AEAEAE9393
                      93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAB6CEEAA6BEDA667EFB476F6
                      D39EFAE2B1FFDEB0C9CE91068305007B000A8609B1DAABEBF6E9EEAC6D028103
                      99C174FEB781EEAC6DEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9393939292
                      92909090989898ACACACCBCBCBCDCDCDC0C0C07676766060606E6E6EB1B1B1CA
                      CACAA8A8A8666666858585A2A2A2939393939393FF00FFFF00FFFF00FFFF00FF
                      FF00FFEEAD6FEFAF72EEAD6FEEAA6BEEA969EFAF6FF8BD86D3CC930281030078
                      000079006DBD6AFBFEFAFFFFFF7DC5794A9A2FFAB57EEEAA6BEEAC6DFF00FFFF
                      00FFFF00FFFF00FFFF00FF949494969696949494929292919191959595A2A2A2
                      C1C1C17272725E5E5E5F5F5F9E9E9ED3D3D3D6D6D68989895252529F9F9F9292
                      92939393FF00FFFF00FFFF00FFFF00FFFF00FFF2B57AF3B780F2B67EF2B57BF2
                      B278F0B176F4AD72E3BC8745A74145A9424FAF4C67B760E7F3E2FFFFFFFFFFFF
                      B1CC95E5B174EEAA6BEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9B9E9E
                      9E9C9C9C9B9B9B9A9A9A989898989898C2C2C2A2A2A29090909393939A9A9AC6
                      C6C6D6D6D6D6D6D6989898939393929292939393FF00FFFF00FFFF00FFFF00FF
                      EEAC6DF6C08CF7C190F7C08EF6BF8BF6BD89F4BC87F7BB84E2C693FAF6EDFFFF
                      FFFFFFFFEEF4E9CAE6C5C0E2BCB1DCADC7D3A3F3B67DEEAB6CEEAC6DFF00FFFF
                      00FFFF00FFFF00FF939393A4A4A4A6A6A6A5A5A5A4A4A4A3A3A3A1A1A1A1A1A1
                      A0A0A0CDCDCDD6D6D6D6D6D6CECECEC3C3C3C1C1C1BBBBBBB7B7B79C9C9C9393
                      93939393FF00FFFF00FFFF00FFFF00FFF2B278FBCBA1FBCBA1FBC99EFAC99CFA
                      C699F8C598FFC698CBC48B62B65BFFFFFFFFFFFFA3D59E0D880C038003007B00
                      429D30FEC295F0B073F0B073FF00FFFF00FFFF00FFFF00FF9A9A9AAFAFAFAFAF
                      AFAEAEAEACACACABABABAAAAAAADADADB4B4B4A8A8A8D6D6D6D6D6D6B6B6B672
                      72726666666060608B8B8BABABAB979797979797FF00FFFF00FFFF00FFFF00FF
                      F4C08BFED8B2FCD4ADFCD3ABFCD0A9FCD0A9FCD0A9FFCEA6F7D5B221921A66BA
                      63FFFFFFFFFFFF83C67E007B00007B00379C2CFECCA4F4B57DF4B57DFF00FFFF
                      00FFFF00FFFF00FFA3A3A3B7B7B7B5B5B5B4B4B4B3B3B3B3B3B3B3B3B3B3B3B3
                      C2C2C2818181ABABABD6D6D6D6D6D6ABABAB606060606060898989B1B1B19D9D
                      9D9D9D9DFF00FFFF00FFFF00FFFF00FFFAD1A3FFE2BCFEDEB7FEDDB6FEDCB5FE
                      DAB4FED9B2FED7AFFFDEC28BBF7200790038A13462B75E1F951E017E01007B00
                      2F9927FCD5B4F8BD8AF8BD8AEEAC6DFF00FFFF00FFFF00FFAFAFAFBCBCBCB9B9
                      B9B9B9B9B8B8B8B8B8B8B7B7B7B6B6B6C6C6C6AEAEAE5F5F5F8D8D8D9F9F9F82
                      8282636363606060878787B7B7B7A4A4A4A4A4A4939393FF00FFFF00FFEFB274
                      FEE7BFFEEDC5FEEAC2FEE9C0FEE7BFFEE5BDFEE5BDFEE3BBFFE2BCFBE9CB39A0
                      31007300007600007B00007B000A8709269721F8DDBCFCC99AFCC99AEEAC6DFF
                      00FFFF00FF979797BCBCBCBFBFBFBEBEBEBDBDBDBCBCBCBCBCBCBCBCBCBBBBBB
                      BCBCBCC0C0C08C8C8C5C5C5C5D5D5D6060606060606F6F6F848484B9B9B9ADAD
                      ADADADAD939393FF00FFFF00FFF3BF84FFF7CFFFF7CFFFF6CCFFF2CAFFF2C9FF
                      F0C7FFEFC7FFEEC6FEEDC4FFEDCAE9E9C252AD48138B110986083FA436CADEB1
                      7EBF6CEEE2BAFFD7ABFFD7ABEEAC6DFF00FFFF00FFA0A0A0C3C3C3C3C3C3C2C2
                      C2C1C1C1C1C1C1C0C0C0C0C0C0C0C0C0BEBEBEC1C1C1C3C3C39696967777776E
                      6E6E8E8E8EBEBEBEA4A4A4B4B4B4B5B5B5B5B5B5939393FF00FFFF00FFF6D09A
                      FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFF8D1FFF8D0FFF8D0FFF7CFFFF6CCFFF8
                      D1FFF8DAF0F0CCEAEEC6FFF3D4FFF2D0FFF2D0FCEDC7FCE6BBFCE6BBEEAC6DFF
                      00FFFF00FFAAAAAAC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C4C4C4C4C4C4C4C4C4
                      C3C3C3C2C2C2C4C4C4CECECEC8C8C8C6C6C6CCCCCCC4C4C4C4C4C4BFBFBFBABA
                      BABABABA939393FF00FFFF00FFFAE2B1FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FF
                      FBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFED5FFFFD9FFFFDCFFFFD9FFFFD9FFFCD4
                      FFF8D0FFF7CFFEF3C9FEF3C9F2B77AFF00FFFF00FFB5B5B5C7C7C7C5C5C5C5C5
                      C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6C7C7C7C8C8C8C7
                      C7C7C7C7C7C5C5C5C4C4C4C3C3C3C0C0C0C0C0C09B9B9BFF00FFFF00FFFBEABD
                      FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFCD4FFFED5FFFFD9FFFFD9FCF2
                      C6F7D499F4C481F4C481F6D095FBE6B6FFF6CCFFFFD8FFFED5FFFED5F3C086FF
                      00FFFF00FFBBBBBBC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6
                      C7C7C7C7C7C7BFBFBFAAAAAA9F9F9F9F9F9FA8A8A8B8B8B8C2C2C2C7C7C7C6C6
                      C6C6C6C6A0A0A0FF00FFFF00FFF4CA92FEFBD3FFFFD9FFFFD8FFFED5FFFCD4FF
                      FBD3FEF7CEFBEBBBF8D9A1F3C07EEEA75CEB9D4EEB9D4EEB9D4EEBA159EFAF6F
                      F8C188FCD9A7FFF2C9FFF2C9F3C991FF00FFFF00FFA6A6A6C4C4C4C7C7C7C7C7
                      C7C6C6C6C5C5C5C5C5C5C2C2C2BABABAAEAEAE9D9D9D8B8B8B83838383838383
                      8383898989959595A3A3A3B2B2B2C1C1C1C1C1C1A5A5A5FF00FFFF00FFFF00FF
                      F0BA7FF6CE97F4CB95F4C68FF3C28AF2BD83EFB274EEA965EDA45CEDA058EDA1
                      55EDA154EDA154EDA359EEAA69F3B579F8BD86FABC84FBC48CF7BF86F8BD86FF
                      00FFFF00FFFF00FF9C9C9CA9A9A9A7A7A7A5A5A5A2A2A29F9F9F9797978F8F8F
                      8B8B8B8989898787878787878787878989899191919B9B9BA2A2A2A2A2A2A6A6
                      A6A2A2A2A2A2A2FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEDA355EEA762F0B073F8BC83
                      FAC089FAC088FABF87FABF87F8BD86FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8787878E
                      8E8E979797A1A1A1A4A4A4A4A4A4A3A3A3A3A3A3A2A2A2FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFF4B67AFAC088FAC088FAC088FAC088FAC088FAC089FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9C9C9CA4A4A4A4A4A4A4A4A4A4A4
                      A4A4A4A4A4A4A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FAC088FAC088FAC088FAC088FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFA4A4A4A4A4A4A4A4A4A4A4A4FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 1
                    OnClick = btnExcluirPagamentoClick
                  end
                  object btnSelecionarPagamentos: TBitBtn
                    Left = 9
                    Top = 7
                    Width = 163
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Sel. Pagamentos [F8]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FF92635DA46769A46769A46769A46769A46769A46769A46769A46769A467
                      69A46769A46769A46769A46769A46769A46769A46769A46769A46769FF00FFFF
                      00FFFF00FFFF00FFFF00FF8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C
                      8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C
                      8C8C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF92635DFEDCB6FEDCB6FEDCB6FE
                      D7ADFED7ADFED4A6FED4A6FED4A6FED09EFED09EFED09EFED09EFECB96FECB96
                      FECB96FECB96FECB969F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                      E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E1D5D5D5D5D5D5D5D5D5D5
                      D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF92635DFEE0BDFEDCB6FEDCB6FEDCB6FED7ADFED7ADFED7ADFED4A6FED4
                      A6FED09EFED09EFED09EFED09EFED09EFECB96FECB96FECB969F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF939393E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5
                      D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF936560FEE1C1FEE0BDFEE0BDFE
                      DCB6FEDCB6FED7ADFED7ADFED4A6FED4A6FED4A6FED4A6008100FED09EFED09E
                      FECB96FED09EFECB969F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                      E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E18C
                      8C8CD5D5D5D5D5D5D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF92635DFEE1C1FEE1C1FEE0BDFEE0BDFEDCB6FEDCB6FED8AEFED8AEFED7
                      ADFED4A6008100008100008100FED09EFED09EFECB96FECB969F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF939393E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5D5D5
                      E1E1E1D5D5D5D5D5D5D5D5D58C8C8C8C8C8C8C8C8CD5D5D5D5D5D5D5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF936560FEE6CDFEE1C1D58127D5
                      8127D58127D58127D58127D58127FED7AD008100327725648E43008100548437
                      FED09EFED09EFED09E9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                      E1E1E1E19A9A9A9393939A9A9A9A9A9A9A9A9A9A9A9AE1E1E18C8C8CA2A2A2B9
                      B9B98C8C8CB0B0B0D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF936560FEE9CFFEE6CDFEE1C1FEE1C1FEE0BDFEE0BDFEE0BDFEDCB6FEDC
                      B6008100F6D3A7FED7ADAFB174008100008100FED09EFED09E9F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF939393E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1
                      E1E1E1E1E1E1E1E1E18C8C8CD5D5D5E1E1E1AEAEAE8C8C8C8C8C8CD5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF9F6F60FEEAD4FEEAD4FEE6CDFE
                      E6CDFEE1C1FEE1C1FEE0BDFEE0BDFEDCB6FEDCB6FED8AEFED7ADFED7ADEECE9E
                      008100008100FED09E9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF9A9A9AE9E9
                      E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5
                      D5D5E1E1E1D5D5D58C8C8C8C8C8CD5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF9F6F60FFEBD8FEEAD4FEE9CFFEE6CDFEE6CDFEE1C1FEE1C1FEE0BDFEDE
                      BCFEDCB6FED8AEFEDCB6FED7ADFED7ADFED7ADFED4A6FED09E9F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF9A9A9AE9E9E9E9E9E9E1E1E1E9E9E9E1E1E1E1E1E1
                      E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E1D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFA17265FFEBD8FFEBD8FEEAD4FE
                      EAD4FEE6CDFEE6CDFEE1C1FEE6CDFEDEBCFEDEBCFEDEBC008100FEDCB6FED7AD
                      FED7ADFED7ADFED4A69F6F60FF00FFFF00FFFF00FFFF00FFFF00FF9A9A9AE9E9
                      E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E18C
                      8C8CD5D5D5E1E1E1D5D5D5D5D5D5E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFA17265FEF2E5FFEBD8FFEBD8FEEAD4FEEAD4FEE6CDFEE6CDFEE1C1FEE1
                      C1FEE1C1008100008100008100FEDCB6FED7ADFED7ADFED7AD9F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF9A9A9AE9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E9E9E9
                      E1E1E1E1E1E1E1E1E1E1E1E18C8C8C8C8C8C8C8C8CE1E1E1E1E1E1D5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFAC7969FEF2E5FEF2E5D58127D5
                      8127D58127D58127D58127D58127FEE6CD008100327A2964934C00810054893E
                      FED8AEFEDCB6FED7AD9F6F60FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                      F1E9E9E99A9A9A9A9A9A9A9A9A9A9A9AA2A2A29A9A9AE1E1E18C8C8CA2A2A2B9
                      B9B9939393B0B0B0E1E1E1E1E1E1D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFB17E6BFEF4EAFEF2E5FEF2E5FEEFE0FFEBD8FFEBD8FEEAD4FEEAD4FEE6
                      CD008100F6E0C0FEE1C1AFBA84008100008100FED8AEFEDCB6A07063FF00FFFF
                      00FFFF00FFFF00FFFF00FFA2A2A2E9E9E9F1F1F1F1F1F1E9E9E9E9E9E9E9E9E9
                      E9E9E9E9E9E9E1E1E1939393E1E1E1E1E1E1E1E1E18C8C8C8C8C8CD5D5D5E1E1
                      E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFB6816CFEF4EAFEF4EAFEF2E5FE
                      F2E5FEF2E5FFEBD8FFEBD8FEEAD4FEEAD4FEE6CDFEE6CDFEE1C1FEE1C1EED9B5
                      008100008100FEDCB69F6F60FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                      F1F1F1F1E9E9E9F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E9
                      E9E9E1E1E1E1E1E18C8C8C8C8C8CE1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFBB846EFFF8EFFFF8EFFEF4EAFEF2E5FEF2E5FEF2E5FFEBD8FEEFE0FEEA
                      D4FEEAD4FEE9CFFEE6CDFEE6CDFEE1C1FEE1C1FEE0BDFEE0BD896A63FF00FFFF
                      00FFFF00FFFF00FFFF00FFAEAEAEE9E9E9F1F1F1F1F1F1E9E9E9F1F1F1E9E9E9
                      E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1
                      E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFC0896FFFF8EFFFF8EFFFF8EFFF
                      F8EFFEF2E5FEF2E5FEF2E5FEEFE0FFEBD8FEEAD4FEEAD4008100FEE6CDFEE6CD
                      FEE1C1FEE1C1FEE1C1806762FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                      F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9E993
                      9393E1E1E1E1E1E1E1E1E1E1E1E1E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFC58C70FEFDFAFFF8EFFFF8EFFFF8EFFFF8EFFEF2E5FEF2E5FEF2E5FEEF
                      E0FEEFE0008100008100008100FEE6CDFEE6CDFEE6CDFEE1C1846964FF00FFFF
                      00FFFF00FFFF00FFFF00FFAEAEAEF1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9
                      F1F1F1F1F1F1E9E9E9E9E9E98C8C8C8C8C8C939393E9E9E9E1E1E1E1E1E1E1E1
                      E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFCB9173FEFDFAFEFDFAD58127D5
                      8127D58127D58127D58127D58127FEF2E5008100327A29649956008100548F47
                      FEE6CDFEE6CDFEE1C19F6F60FF00FFFF00FFFF00FFFF00FFFF00FFAEAEAEF1F1
                      F1F1F1F19A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9AF1F1F1939393AEAEAEC4
                      C4C48C8C8CB9B9B9E9E9E9E9E9E9E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFCB9173FEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8EFFFF8EFFEF4EAFEF2
                      E5008100F7EEDAFFEBD8AFC497008100008100FEE6CDFEE6CDA46769FF00FFFF
                      00FFFF00FFFF00FFFF00FFB0B0B0F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1
                      F1F1F1F1F1F1E9E9E98C8C8CE1E1E1E9E9E9E9E9E99393938C8C8CE1E1E1E1E1
                      E1939393FF00FFFF00FFFF00FFFF00FFFF00FFD49875FEFDFAFEFDFAFEFDFAFE
                      FDFAFEFDFAFFF8EFFFF8EFFFF8EFFEF4EAFEF4EAFEF2E5FEF2E5FEF2E5EFE6CF
                      008100008100FEE9CF846964FF00FFFF00FFFF00FFFF00FFFF00FFB0B0B0F1F1
                      F1F1F1F1F4F4F4F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9F1F1F1F1
                      F1F1E9E9E9E1E1E18C8C8C939393E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFD49875FEFDFAFEFDFAFEFDFAFEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8
                      EFFEF4EAFEF4EAFEF2E5FEF2E5FEEFE0FFEBD8FFEBD8FEEAD4846964FF00FFFF
                      00FFFF00FFFF00FFFF00FFB0B0B0F1F1F1F4F4F4F4F4F4F4F4F4F1F1F1F1F1F1
                      F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9
                      E98C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFD49875FEFDFAFEFDFAFEFDFAFE
                      FDFAFEFDFAFEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8EFFEF4EAFEF2E5FEF2E5
                      FEF2E5FEEFE0FFEBD8846964FF00FFFF00FFFF00FFFF00FFFF00FFB0B0B0F1F1
                      F1F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1
                      F1F1F1F1F1F1F1F1E9E9E9E9E9E9E9E9E98C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFCF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68846964FF00FFFF
                      00FFFF00FFFF00FFFF00FFAEAEAEB0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0
                      B0B0B0AEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AE9A9A9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 0
                    OnClick = btnSelecionarPagamentosClick
                  end
                end
                object cxgrdPagamentos: TcxGrid
                  Left = 2
                  Top = 33
                  Width = 1093
                  Height = 248
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 2
                  object cxGridDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    ScrollbarAnnotations.CustomAnnotations = <>
                    DataController.DataSource = DMBorderoResiduo.dsLISTA_BORDERO_RESIDUO_PAG
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Editing = False
                    OptionsData.Inserting = False
                    OptionsSelection.CellSelect = False
                    OptionsView.GroupByBox = False
                    OptionsView.Indicator = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    object cxGridDBColumn1: TcxGridDBColumn
                      Caption = 'Seq.'
                      DataBinding.FieldName = 'BDSP_SEQUENCIAL'
                      Width = 43
                    end
                    object cxGridDBColumn2: TcxGridDBColumn
                      Caption = 'Status'
                      DataBinding.FieldName = 'PAG_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilRecebimento
                      Properties.Items = <
                        item
                          Description = 'ABERTO'
                          ImageIndex = 0
                          Value = 'AB'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 1
                          Value = 'CN'
                        end
                        item
                          Description = 'BAIXADO'
                          ImageIndex = 2
                          Value = 'BX'
                        end
                        item
                          Description = 'PARC. BAIXADO'
                          ImageIndex = 3
                          Value = 'PB'
                        end
                        item
                          Description = 'BOLETO'
                          ImageIndex = 7
                          Value = 'BL'
                        end
                        item
                          Description = 'PAGO CARTAO'
                          ImageIndex = 8
                          Value = 'PC'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 45
                    end
                    object cxGridDBColumn3: TcxGridDBColumn
                      Caption = 'Tipo'
                      DataBinding.FieldName = 'PAG_TIPO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilRecebimento
                      Properties.Items = <
                        item
                          Description = 'DUPLICATA'
                          ImageIndex = 4
                          Value = 'DP'
                        end
                        item
                          Description = 'JUROS'
                          ImageIndex = 5
                          Value = 'JR'
                        end
                        item
                          Description = 'CR'#201'DITO'
                          ImageIndex = 6
                          Value = 'CR'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 38
                    end
                    object cxGridDBColumn4: TcxGridDBColumn
                      Caption = 'C'#243'digo Pgto'
                      DataBinding.FieldName = 'BDSP_PAGAMENTO'
                      Width = 68
                    end
                    object cxGridDBColumn5: TcxGridDBColumn
                      Caption = 'Data Emiss'#227'o'
                      DataBinding.FieldName = 'PAG_DT_EMISSAO'
                      Width = 84
                    end
                    object cxGridDBColumn6: TcxGridDBColumn
                      Caption = 'Data Vencimento'
                      DataBinding.FieldName = 'PAG_DT_VENCIMENTO'
                      Width = 90
                    end
                    object cxGridDBColumn7: TcxGridDBColumn
                      Caption = 'Documento'
                      DataBinding.FieldName = 'PAG_DOCUMENTO'
                      Width = 75
                    end
                    object cxGridDBColumn8: TcxGridDBColumn
                      Caption = 'Valor Documento'
                      DataBinding.FieldName = 'VALOR_DOCUMENTO'
                      Width = 90
                    end
                    object cxGridDBColumn9: TcxGridDBColumn
                      Caption = 'Valor Aberto'
                      DataBinding.FieldName = 'BDSP_VALOR'
                      Width = 79
                    end
                    object cxGridDBColumn10: TcxGridDBColumn
                      Caption = 'Fornecedor'
                      DataBinding.FieldName = 'PAG_FORNECEDOR'
                      Width = 64
                    end
                    object cxGridDBColumn11: TcxGridDBColumn
                      Caption = 'Raz'#227'o Social / Nome'
                      DataBinding.FieldName = 'FOR_RSOCIAL_NOME'
                      Width = 251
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
      object tsMovimentosPlanoContas: TcxTabSheet
        Caption = 'Movimentos Plano de Contas'
        ImageIndex = 1
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 1101
          Height = 406
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 2
            Width = 1097
            Height = 402
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = DMBorderoResiduo.dsLISTA_MOVIMENTO_CONTA
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'MOV_VALOR'
                  Column = cxgrdCadastroDBTableView1MOV_VALOR
                end
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'MOV_ID'
                  Column = cxgrdCadastroDBTableView1MOV_STATUS
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnsQuickCustomization = True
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
              object cxgrdCadastroDBTableView1MOV_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'AGENDADO'
                    ImageIndex = 0
                    Value = 'A'
                  end
                  item
                    Description = 'COMPENSADO'
                    ImageIndex = 1
                    Value = 'P'
                  end
                  item
                    Description = 'CANCELADO'
                    ImageIndex = 2
                    Value = 'C'
                  end>
                Properties.ShowDescriptions = False
                Width = 46
              end
              object cxgrdCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_DT_EMISSAO'
                Width = 83
              end
              object cxgrdCadastroDBTableView1MOV_ID: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_ID'
              end
              object cxgrdCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_HISTORICO'
                Width = 318
              end
              object cxgrdCadastroDBTableView1MOV_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_VALOR'
                Styles.Content = cxstylCor3
                Width = 85
              end
              object cxgrdCadastroDBTableView1MOV_CONTA_DEBITO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_CONTA_DEBITO'
                Width = 79
              end
              object cxgrdCadastroDBTableView1PLC_CODIGO_DB: TcxGridDBColumn
                DataBinding.FieldName = 'PLC_CODIGO_DB'
                Width = 111
              end
              object cxgrdCadastroDBTableView1PLC_DESCRICAO_DB: TcxGridDBColumn
                DataBinding.FieldName = 'PLC_DESCRICAO_DB'
                Width = 164
              end
              object cxgrdCadastroDBTableView1MOV_CONTA_CREDITO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_CONTA_CREDITO'
                Width = 78
              end
              object cxgrdCadastroDBTableView1PLC_CODIGO_CR: TcxGridDBColumn
                DataBinding.FieldName = 'PLC_CODIGO_CR'
                Width = 107
              end
              object cxgrdCadastroDBTableView1PLC_DESCRICAO_CR: TcxGridDBColumn
                DataBinding.FieldName = 'PLC_DESCRICAO_CR'
                Width = 175
              end
              object cxgrdCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_DT_COMPENSADO'
                Width = 95
              end
              object cxgrdCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_DT_AGENDADO'
                Width = 98
              end
              object cxgrdCadastroDBTableView1MOV_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_DT_LANCAMENTO'
              end
              object cxgrdCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_USUARIO'
              end
              object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 225
              end
              object cxgrdCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_ORIGEM'
                Width = 135
              end
              object cxgrdCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_ID_ORIGEM'
                Width = 74
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdCadastroDBTableView1
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 264
    Top = 448
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 456
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 136
    Top = 464
    PixelsPerInch = 96
  end
  object ilRecebimento: TImageList
    ColorDepth = cd32Bit
    Left = 400
    Top = 456
    Bitmap = {
      494C010109001800040010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000003000000001002000000000000030
      0000000000000000000000000000000000000000000000000000000000000000
      000300000000000000000A07021301020B210402001500000000000000000000
      0005000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000101
      01011118374E0F2A87A81738B2D31E43C0DF2F4DB6D4233A8BA90C1636500000
      0003000000040000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000005060809132F
      91A50533DDFF0134DEFF1B49E0FF375FE4FF4F72E9FF597BEBFF3A61E5FF1330
      92A5020308090000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000040404040E2EA5BD0030
      DCFF0030DCFF0234DCFF1946DEFF2D56E2FF3F64E4FF4267E4FF4166E5FF234E
      E1FF0E2FA5BD0403040400000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000102369790031DCFF0032
      DCFF0034DDFF0032DDFF0B3DDFFF1E4CE2FF2956E4FF2A57E4FF2856E4FF1C4F
      E4FF063EE1FF0F256D7900000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000A0F1A1D073CCCE50543E5FF003F
      E5FF0041E6FF0042E7FF0043E7FF084AEAFF1153EBFF1153EBFF1255ECFF064D
      ECFF0048EBFF0847D4E50A0F1A1D000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001337818A0450F0FF2D70F4FF0854
      F2FF0051F2FF0052F3FF0052F3FF0053F4FF0055F5FF0054F6FF0057F6FF0057
      F7FF0059F7FF015BF8FF163E868A000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000175CCFD3146BFAFE619EFDFF2776
      FDFF0059FDFF0667FDFF1F78FEFF227BFEFF237DFFFF1676FFFF0067FFFF006A
      FFFF006BFFFF006BFDFD1C6CD2D2000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000E6DE5E51A80FDFD2B8BFFFF006E
      FFFF0777FFFF218BFFFF4CA2FFFF54A7FFFF54A8FFFF419FFFFF1A8BFFFF007C
      FFFF0080FFFF0081FDFD1580E5E5000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001D73BEBE0085FFFF0079FFFF4FAA
      FFFFA1D6FFFF4DAFFFFF62BBFFFF82C9FFFF81C9FFFF5DBAFFFF2DA6FFFF0294
      FFFF0093FFFF0094FEFE1C7BBEBE000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000114261610096FBFB5DBDFFFFBEE9
      FFFFC3EAFFFFD1F0FFFFB2E3FFFFBAE6FFFFA8E0FFFF74CEFFFF50C2FFFF27B5
      FFFF04A9FFFF02A7FBFB11476161000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000040606060089C9C969D0FFFFDEF5
      FFFFD8F4FFFFE2F6FFFFE7FAFFFFDFF7FFFFCDF2FFFFAAE8FFFF77DBFFFF34C9
      FFFF03BDFFFF0A98C9C905060606000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000A36434304C2FFFFADED
      FFFFFFFFFFFFF8FDFFFFDFFAFFFFCDF5FFFFBBF1FFFF9CEBFFFF6EE3FFFF1FD5
      FFFF03D1FFFF0D38424200000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000086172720AD7
      FFFF8BF0FFFFF1FDFFFFE8FBFFFFCBF7FFFFB1F4FFFF82F0FFFF2DE7FFFF05E3
      FFFF0D6672720000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000B43
      4A4A00B7CACA1EEAFBFB45F4FFFF49F6FFFF30F5FFFF10EEFBFB06BDCACA0F45
      4A4A000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000009676A6A09BEC1C102E2E3E30FC1C1C10E6A6A6A000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF424242FF424242FF424242FF434343FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF424242FF424242FF424242FF434343FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF424242FF424242FF424242FF434343FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      00000000000000000000010101060101010D0101010D00000006000000000000
      000000000000000000000000000000000000FFFFFFFFFEFEFEFFFFFFFFFFEBEB
      EBFF9D9D9DFFB8B8B8FFFEFEFEFFFEFEFEFFFFFFFFFFFFFFFFFFB8B8B8FF9D9D
      9DFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFEBEB
      EBFF9D9D9DFFB8B8B8FFFEFEFEFFFEFEFEFFFFFFFFFFFFFFFFFFB8B8B8FF9D9D
      9DFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFEBEB
      EBFF9D9D9DFFB8B8B8FFFEFEFEFFFEFEFEFFFFFFFFFFFFFFFFFFB8B8B8FF9D9D
      9DFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000060606171515155C27272793363636AF3B3B3BAF313131931919195C0202
      021700000000000000000000000000000000FFFFFFFFFFFFFFFFE2E2E2FF8383
      83FFFFFFFEFFFFFFFFFFFFFFFFFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF828484FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFE2E2E2FF8183
      83FFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFF
      FFFF838383FFE2E2E2FFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8383
      83FFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF848484FFE2E2E2FFFFFFFFFFFFFFFFFF0000000000000000000000000F0F
      0F38363636C04A4A4AFF535353FF656565FF777777FF878787FF7B7B7BFF4242
      42C00A0A0A38000000000000000000000000FFFFFFFFE2E2E2FF818082FFFFFF
      FFFFFFFFFFFFFFFEFFFFFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE
      FFFFFEFEFEFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFE1E1E1FF818181FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF818181FFE2E2E2FFFEFEFEFFFFFFFFFFE2E2E2FF818082FFFFFF
      FFFFFFFFFEFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF818181FFE1E1E1FFFFFFFFFF00000000000000000E0E0E354545
      45E9494949FF494949FF545454FF656565FF767676FF888888FF8F8F8FFF7777
      77FF4E4E4EE90C0C0C350000000000000000B9B9B9FF9D9D9DFFE1A969FFD88D
      3AFFD88C3BFFD78C3BFFE9BC90FFFDF5EEFFFFFFFFFFE1A969FFD88D3AFFD88C
      3BFFFFFFFFFFFFFEFFFF9D9D9DFFB9B9B9FFB9B9B9FF9D9D9DFFFFFFFFFFFFFF
      FFFF5A5AFFFFEDF0FFFFFFFFFFFF3A39FFFF3C39FFFFCFCFFFFF797AFFFF3B3A
      FFFFFDFFFFFFFEFEFEFF9D9D9DFFB9B9B9FFB9B9B9FF9D9D9DFFFFFFFFFFBFD9
      E5FF3C8CB2FF4C95BAFFA0C5D9FFFFFFFFFFFFFFFFFFA0C5D9FF3A8DB2FF6CAA
      C4FF3D8EB2FF3C8CB2FF6A8C9BFFB9B9B9FF00000000060606173E3E3EDA4A4A
      4AFF4A4A4AFF494949FF505050FF5F5F5FFF6F6F6FFF757575FF757575FF7979
      79FF686868FF4A4A4ADA06060617000000008F8F8FFFBEBEBEFFD88D3AFFCB61
      00FFCC6100FFCB6100FFCC6100FFD7822DFFFDF5EEFFD88C3BFFCB6100FFCB61
      00FFFFFFFFFFFFFFFFFFBEBFBDFF8F8F8FFF8F8F8FFFBEBEBEFFFFFFFFFFFFFF
      FFFF0000FEFF3D3BFEFFFFFFFFFF0000FEFF0000FFFFAFAEFEFF0D0AFFFF0000
      FEFFFFFFFFFFFFFFFFFFBEBEBEFF8F8F8FFF8F8F8FFFBEBEBEFFA0C5D9FF0062
      9BFF006298FF00619AFF00619AFF5A9FBEFFFFFEFFFF7AB3CAFF00629BFF3A8D
      B2FF00619AFF00619AFFA7B3B9FF8F8F8FFF0000000020202069535353FF5757
      57FF555555FF575757FF575757FF5F5F5FFF6A6A6AFF707070FF737373FF7272
      72FF6B6B6BFF636363FF2727276900000000484947FFFEFEFEFFD88D3AFFCB60
      00FFD78D3AFFCA6000FFCB6100FFCC6200FFE9BC90FFD88D3AFFCB6100FFCB60
      00FFF2D9BFFFFFFFFFFFFFFFFFFF494747FF474747FFFEFEFEFFFFFFFFFFFFFF
      FFFF0000FEFF0000FEFFFDFFFFFF0000FEFF0000FEFF4B4BFFFF0000FEFF0000
      FEFFFFFFFFFFFFFFFFFFFFFFFFFF484848FF484848FFEFF6F9FF0C6A9DFF0061
      9AFF6AA9C6FF2B82ACFF00619AFF00619AFFD0E2EDFF80B3CDFF00619AFF3A8D
      B2FF00619AFF4A95BAFFFEFEFEFF474747FF0404040E434343B76A6A6AFF6E6E
      6EFF636363FF646464FF666666FF696969FF6D6D6DFF707070FF707070FF7171
      71FF6F6F6FFF717171FF515151B70505050E424242FFFFFFFFFFD88C3BFFCB61
      00FFFFFFFFFFF2D9BFFFCC6200FFCB6100FFD88D3AFFD88D3AFFCB6000FFCB61
      00FFCB6100FFD6822BFFFEF5ECFF424242FF424242FFFFFFFFFFFFFFFFFFFEFE
      FEFF0000FEFF0000FDFFFFFFFFFF0000FEFF0000FEFF3B3AFFFF0000FEFF0000
      FEFFFFFFFFFFFFFFFFFFFFFFFFFF434343FF424242FFBFD9E5FF00619AFF0061
      9AFFFFFFFFFFEFF6F9FF006298FF00619AFF7AB2CCFF7AB1CDFF00629BFF3A8D
      B2FF00629BFF5A9FBEFFFFFFFEFF424242FF0909091A5F5F5FDE848484FF8B8B
      8BFF6E6E6EFF6E6E6EFF818181FF8D8D8DFF8F8F8FFF8F8F8FFF858585FF7878
      78FF7B7B7BFF7E7E7EFF6F6F6FDE0D0D0D1A424242FFFFFFFFFFD88D3AFFCB61
      00FFFFFFFFFFFFFFFFFFCB6000FFCB6100FFD98E3BFFD88C3BFFCB6100FFCB62
      00FFCB6100FFCB6100FFE7BC91FF444242FF424143FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FEFF0000FEFFFFFEFFFF0000FEFF0000FEFF5A5AFFFF0000FDFF0000
      FEFFFFFFFFFFFFFFFFFFFFFFFFFF424242FF424242FFBFD9E5FF00629BFF0061
      9AFFFFFFFFFFEFF6F9FF3A8DB2FF7AB2CCFFBED8E4FF79B2C9FF00619AFF3A8D
      B2FF00619AFF00619AFFD0E2EDFF424242FF0F0F0F206F6F6FE4888888FF8282
      82FF7E7E7EFF8B8B8BFF9E9E9EFFAFAFAFFFB4B4B4FFB1B1B1FFA3A3A3FF9191
      91FF898989FF8E8E8EFF818181E412121220474846FFFEFEFEFFD98D3CFFCB61
      00FFF2DABEFFDB954AFFCB6000FFCC6200FFDF9F5AFFD88D3AFFCA6100FFCA61
      00FFCA6100FFCB6100FFE3B280FF494747FF474747FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FEFF0000FEFFFFFEFFFF0000FEFF0000FEFF5A5AFFFF0B0AFFFF0000
      FFFFFFFEFFFFFFFFFFFFFFFFFFFF484848FF484848FFFFFFFFFF0D6B9EFF0061
      9AFF6AA9C6FF2982ACFF006298FF00619AFFBED8E6FF7AB2CCFF00629BFF1B74
      A5FF006298FF00629BFFC1DBE2FF484848FF0D0D0D17737373D4858585FF9292
      92FFBDBDBDFFC3C3C3FFB9B9B9FFC7C7C7FFD2D2D2FFCBCBCBFFB9B9B9FFA7A7
      A7FF9D9D9DFF9D9D9DFF848484D40F0F0F178F8F8FFFC0BEBEFFD88D3AFFCB60
      00FFCB6000FFCB6100FFCC6200FFCE6A09FFFAEDDDFFE5B37AFFCA6000FFCB61
      00FFCC6100FFCB6000FFBEA68EFF8F8F8FFF8F8F8FFFBEBEBEFFFDFFFFFFFFFF
      FFFF0000FDFF0000FEFFFFFFFFFF0000FEFF0000FEFF0000FEFF0000FEFF0000
      FDFFFFFFFFFFFFFEFFFFBEBEBEFF8F8F8FFF8F8F8FFFBCBEBEFFA0C5D9FF0062
      9BFF00619AFF00619AFF00619AFF5A9FBEFFFDFFFFFF7AB2CCFF00629BFF0062
      98FF00619BFF0C699FFFB1B8BBFF8F8F8FFF040404075C5C5C9CA1A1A1FFCFCF
      CFFFE1E1E1FFE8E8E8FFE7E7E7FFE5E5E5FFEAEAEAFFDEDEDEFFCDCDCDFFBFBF
      BFFFB4B4B4FFAEAEAEFF6A6A6A9C05050507B9B9B9FF9D9D9DFFD88D3AFFCA60
      00FFCB6000FFCE690BFFDB954AFFF5E1CFFFFFFFFFFFFFFFFFFFE3B37AFFCF6B
      0AFFD1731BFFECC59FFF9F9D9CFFB9B9B9FFB9B9B9FF9D9E9CFFFFFFFFFFFFFF
      FFFF3C3AFDFF3D3AFFFFFFFFFFFF3B3AFFFF3C39FFFF3B3AFFFF3C39FFFF8E8F
      FFFFFEFEFEFFFFFFFEFF9C9C9CFFBABABAFFB9B8BAFF9D9D9DFFFFFFFFFFCEE2
      EDFF3A8DB2FF4A95BAFFA2C5D9FFFFFFFFFFFFFFFFFFA0C5D9FF3A8DB2FF3A8D
      B1FF5A9FBEFFD0E1EEFF9D9D9DFFB9B9B9FF000000002D2D2D47B0B0B0FFDCDC
      DCFFF1F1F1FFF3F3F3FFF9F9F9FFF6F6F6FFF1F1F1FFEAEAEAFFDCDCDCFFCFCF
      CFFFC0C0C0FFBBBBBBFF3434344700000000FFFFFFFFE2E2E2FF818181FFFFFF
      FFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF818181FFE4E2E2FFFFFFFFFFFFFFFFFFE1E1E1FF818181FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFEFEFEFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFE0E2E2FF818181FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFEFE
      FEFFFFFFFFFF818181FFE2E2E2FFFFFFFFFF0000000005050506717171A3C1C1
      C1FFF1F1F1FFFFFFFFFFFEFEFEFFF4F4F4FFEFEFEFFFE9E9E9FFDEDEDEFFD1D1
      D1FFCACACAFF818181A30505050600000000FFFFFFFFFFFEFFFFE2E2E2FF8383
      83FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF848385FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1FF8383
      83FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFEFE
      FEFF838383FFE1E1E1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8383
      83FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFEFE
      FEFF838383FFE2E2E2FFFFFFFFFFFFFFFFFF00000000000000000B0B0B0F7F7F
      7FAAD1D1D1FFEAEAEAFFF6F6F6FFF4F4F4FFEEEEEEFFE8E8E8FFDFDFDFFFD9D9
      D9FF8F8F8FAA0E0E0E0F0000000000000000FFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9D9D9DFFB9B9B9FFFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB9B9B9FF9F9D
      9DFFEBEBEBFFFFFFFFFFFDFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFEBEB
      EBFF9D9D9DFFB9B9B9FFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFB8B7B9FF9D9D
      9DFFEBEBEBFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9D9D9DFFBABABAFFFFFFFFFFFFFFFFFFFEFFFDFFFFFFFFFFB9B9B9FF9D9D
      9DFFEDEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000909
      090B4C4C4C61A9A9A9C7DCDCDCF7E8E8E8FFE7E7E7FFDEDEDEF7B1B1B1C75656
      56610A0A0A0B000000000000000000000000FFFFFFFFFFFFFEFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF424242FF424242FF424341FF424242FF90918FFFB5B5
      B5FFFFFEFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF424242FF424242FF424242FF424242FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF929090FF434343FF424242FF424242FF424242FF909090FFB5B4
      B6FFFFFFFFFFFFFFFFFFFFFEFFFFFFFFFFFF0000000000000000000000000000
      0000000000000D0D0D0F414141497070707E7171717E424242490E0E0E0F0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000060606071718171A2526252D2526252D1718171A060606070000
      0000000000000000000000000000000000000000000000000000000000000000
      000100000000000000000B0B0B0C1C1C1C1D2222222318181819070707080000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000909090A222222234343434443434344222222230909090A0000
      0000000000000000000000000000000000000000000000000000000000000101
      0102000000000000000108080809131313141313131408080809000000010000
      0000020202030000000000000000000000000000000000000000000000000000
      000134393546485E48963E6B41CE3F7341E44B7A4CE4557B56CE516452963438
      3445000000010000000000000000000000000000000000000000000000000000
      000017171718666667689494A0AB8B8BB3D08282B7DB9595B4CD9393989F5353
      5354070707080000000000000000000000000000000000000000000000000606
      060754545456958B87A99B6B5FDD985748EDA06355EDA78277DD988F8DA95454
      5456060606070000000000000000000000000000000000000000000000000000
      0000323232337777747BA4A487B4B2B27BCCB3B380CCA6A68CB47878747B3232
      323300000000000000000000000000000000000000000000000005050506495A
      4A81246727FC216924FF307232FF468449FF5E935FFF72A374FF6EA070FF4883
      4BFD485A49820505050600000000000000000000000000000000000000002727
      27289797AAB900009BFF00009FFF1717A8FF3434B3FF4D4DBDFF5252BFFF3333
      B0FF9191989E11111112000000000000000000000000000000000D0D0D0E8F87
      859B761300FF781300FF85230BFF933B27FFA1533FFFAD6959FFAE6655FF943E
      2AFF8F87859B0D0D0D0E00000000000000000000000000000000000000006565
      6366BABA2FF1BCBC00FFC0C00AFFC7C723FFCECE3DFFD4D452FFD2D24BFFC2C2
      4AF16565636600000000000000000000000000000000010101024A614A922268
      25FF216824FF206624FF2F7030FF428043FF538C56FF629764FF6B9D6DFF6397
      64FF3B7A3EFF48604A92010101020000000000000000000000001E1E1E1F8080
      B3D6000099FF000098FF02029DFF1818A6FF2C2CAEFF3C3CB4FF4545B6FF3D3D
      B5FF1C1CA8FF9696A9B70A0A0A0B000000000000000006060607978B87A97715
      00FF771500FF761300FF811E07FF8D321DFF984530FF9D513DFFA25645FFA154
      42FF8D3218FF978B88A90606060700000000000000000000000080807A84BABA
      00FFBBBB00FFBABA00FFC0C009FFC7C720FFCCCC33FFD2D244FFD5D54DFFD3D3
      40FFCACA16FF81817A84000000000000000000000000373D374B226623FF2166
      23FF236725FF206522FF266927FF3A7439FF478248FF4F864EFF4D854DFF4D85
      4DFF427B42FF296B2AFF373C374B0000000000000000040404059494A0A80000
      98FF000098FF000099FF00009AFF08089FFF1C1CA6FF2424A9FF2626A9FF2626
      AAFF1717A5FF03039DFF7070717300000000000000005E5E5D60771400FF7613
      00FF761400FF761200FF781500FF83250EFF8D331FFF903926FF8F3925FF9038
      25FF8A2E19FF791700FF5E5E5D6000000000000000004C4C4C4DBFBF00FFC2C2
      00FFC3C300FFC5C500FFC8C800FFCECE12FFD3D323FFD5D52BFFD7D72AFFD8D8
      29FFD7D71CFFD2D201FF4C4C4C4D0000000005050506456845B8266A28FF256A
      28FF216723FF236826FF1F6723FF236B28FF2F7333FF34773AFF397A3DFF377A
      3CFF2B7332FF216D2AFF456B48B805050506000000003F3F3F400C0CA1FD0000
      99FF00009AFF00009AFF00009AFF00009AFF04049FFF0A0AA2FF0C0CA3FF0B0B
      A4FF0202A1FF00009CFF6464B4E41E1E1E1F101010119F7C73CF801C03FF791A
      01FF761300FF781700FF771500FF791700FF832106FF87270BFF872A0FFF8728
      0CFF831E01FF801B00FFA27F73CF1010101108080809B8B879CACCCC00FFCFCF
      00FFCFCF00FFD1D100FFD2D200FFD5D500FFD9D90DFFDBDB13FFDCDC12FFDEDE
      11FFDDDD05FFDDDD00FFBEBE79CA080808092F34303D287335F3338242FF3181
      3FFF1B732BFF1D752DFF1C7730FF217B34FF257D39FF25803BFF207C35FF1E7C
      35FF1C7C35FF1B7C35FF267E3CF32F35313D080808099090989D0606A6FF2121
      B0FF0404A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF8080828557575759852603FE943A17FF8F33
      0FFF852100FF882600FF882500FF8B2600FF8A2800FF8B2B00FF8C2A00FF8C2C
      00FF8E2C00FF8F2F00FF8F3400FE5857575958585759D4D402FEDCDC17FFDCDC
      0BFFDADA00FFDCDC00FFDDDD00FFDFDF00FFE0E000FFE1E100FFE3E300FFE5E5
      00FFE6E600FFE8E800FFE8E800FE585857594359497320883EFF459D5FFF3A98
      56FF118333FF16883AFF349854FF46A263FF46A265FF45A364FF339954FF198D
      40FF148D3FFF188F41FF189042FF445C4C73181818197A7ABBDB1F1FB8FF5656
      CBFF0F0FB4FF0000A9FF0505B2FF1A1ABAFF1D1DBBFF1D1DBBFF0E0EB8FF0000
      B1FF0000B2FF0000B4FF0000B3FF8C8CBBD18E888497973A04FFA75827FFA14D
      16FF933200FF953500FF9F470CFFA7561DFFA7581FFFA8581DFFA14B0CFF993E
      00FF9C4000FF9D4300FF9D4400FF8F8984979F9F87A4E2E204FFE8E832FFE8E8
      1DFFE4E400FFE7E700FFE9E906FFECEC16FFEEEE15FFEFEF14FFEFEF04FFEFEF
      00FFF1F100FFF4F400FFF4F400FFA2A287A444614F7A1D9649FF229B50FF1195
      44FF219B50FF31A45DFF4CB173FF6BBF8DFF71C293FF6CC190FF53B67AFF2BA7
      5BFF119B49FF139E4BFF15A04FFF4464527A1C1C1C1D5353BFEC1919C0FF1C1C
      C1FF0000B7FF0B0BBCFF2020C4FF4343CFFF4E4ED1FF4E4ED2FF3939CDFF0E0E
      C3FF0000BBFF0000BDFF0000BEFF6868C4E6978F87A2A34D02FFA65109FFA347
      00FFA75005FFAA580DFFB76F2CFFC28A4AFFC48E50FFC58C4CFFBC7734FFAF5D
      0BFFA85000FFAB5500FFAC5600FF999087A2B3B384B9ECEC05FFEFEF15FFEFEF
      00FFF0F003FFF4F406FFF7F728FFF9F945FFFAFA48FFFBFB45FFFBFB2EFFFBFB
      08FFFBFB00FFFEFE00FFFEFE00FFB8B886B938463E4F15A153FA09A04AFF37B4
      6DFF8DD4AEFF86D2A8FF6CCA97FF8AD5ACFF9EDCBBFF8ED7B0FF64CA93FF38BB
      73FF1AB05FFF13B05CFF15B05DFA38473F4F131313149191BBCB0000BDFF0101
      BDFF5F5FDCFF9494E7FF5757DBFF6363DEFF8383E3FF7777E3FF5151DCFF2222
      D0FF0000C7FF0000C7FF0000C9FF9999B4BD6E6C6B70AE5900FFAC5600FFBC73
      22FFD3A666FFD2A261FFCE9C54FFD7AE71FFDDB886FFD9B176FFCF9A4FFFC181
      21FFB96A02FFB96A02FFBA6A00FF6E6D6B708C8C808EF7F700FFF8F800FFFAFA
      23FFFEFE70FFFEFE5CFFFFFF4DFFFFFF6FFFFFFF82FFFFFF74FFFFFF54FFFFFF
      2DFFFFFF13FFFFFF15FFFFFF19FF8E8E818E12131214289F62D138C37BFFA3E4
      C2FFAEE9CCFFC2F0D9FFC6F1DBFFC1EED9FFC6F2DBFFA9E9C9FF7ADCADFF54D4
      96FF30CC80FF13C46DFF2CAA6ED1121313140202030377777A7B0000CCFF7575
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7272E7FF4A4A
      E0FF2121D9FF0000D2FF0000D4FF5B5B5B5C22222223BC8D4CE6C88B25FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB469FFD49F
      3FFFCD8D1CFFC78303FFC2994CE62222222335353435F6F621F6FFFF31FFFFFF
      9DFFFFFFB4FFFFFFC4FFFFFFBAFFFFFFB6FFFFFFC2FFFFFFABFFFFFF84FFFFFF
      60FFFFFF46FFFFFF37FFF6F64EF635353435000000003E63506E20D180FFAAED
      CFFFDFF6EBFFDAF8EAFFE4FCF1FFE0FAEFFFCDF5E3FFB5F3D5FF8EEBBFFF61E1
      A7FF28D788FF06D476FF3F65546E0000000000000000242424254A4AD3ED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7575
      EEFF3535E4FF0000DEFF9191BDC5080809090000000084817B87D3971CFFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C677FFE0B3
      50FFD89C1BFFD49200FF84827B870000000000000000A1A189A1FFFF4EFFFFFF
      C9FFFFFFD7FFFFFFE0FFFFFFEBFFFFFFE6FFFFFFDEFFFFFFCAFFFFFFA8FFFFFF
      8AFFFFFF62FFFFFF50FFA1A18FA100000000000000000D0D0D0E2BAB6CC72CE0
      90FFD7F9EAFFFFFFFFFFFEFCFDFFDBF8EBFFBFF5DDFFAAF3D1FF80EDBDFF3DE5
      9DFF06E284FF2BB578C70D0D0D0E000000000000000000000000717173740D0D
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF6F6F
      F1FF1313E9FF0000E8FF4545454600000000000000001919191AC5A665D9E3B0
      34FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC76AFFE6B5
      37FFE1A601FFCAAF65D91919191A000000000000000025252425E8E86AE8FFFF
      84FFFFFFF4FFFFFFFFFFFFFFEEFFFFFFDDFFFFFFD0FFFFFFC3FFFFFFACFFFFFF
      8EFFFFFF6CFFE7E78CE7252524250000000000000000000000001A1D1C1E30AD
      6FBD25EE97FF8BF9CBFFCBFBE8FFC5FAE3FFA0F7D3FF71F6BFFF31F3A2FF05F1
      8DFF30B47CBD1A1D1C1E00000000000000000000000000000000070708088C8C
      97991212EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7373F6FF1D1D
      F4FF0000F2FF6F6F7172000000000000000000000000000000002D2D2D2EC8AD
      6AD6EDBD30FFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE5DFFF0C12EFFEDB7
      04FFCCB56AD62D2D2D2E000000000000000000000000000000003F3F3E3FE6E6
      7FE6FFFF90FFFFFFD3FFFFFFE8FFFFFFDEFFFFFFCFFFFFFFBDFFFFFFA4FFFFFF
      8BFFE6E69EE63E3E3D3E00000000000000000000000000000000000000001011
      11123D6551682DC482C826F19BF527FDA7FF1FFCA4FF18F399F52AC585C83D66
      5568101211120000000000000000000000000000000000000000000000000606
      07075F5F60618282CED32A2AF9FF4646FCFF4646FCFF2B2BFCFF0B0BFAFF9191
      BDC14A4A4A4B0000000000000000000000000000000000000000000000001C1C
      1C1D7C7A757DD3BA67DAF8C81FFFFACE27FFF9CB1BFFF9C80AFFD4BD63DA7C7B
      757D1C1C1C1D0000000000000000000000000000000000000000000000002424
      232491918791E8E89EE8FFFFA1FFFFFFADFFFFFFA9FFFFFFA1FFE8E8A7E89191
      8A91242423240000000000000000000000000000000000000000000000000000
      0000000000000E0F0E0F31433B443F745D743F745D7431443C440E0F0E0F0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001A1A1A1B727274759191C7C76868E3E39797BBBB5E5E5F5F0D0D
      0E0E000000000000000000000000000000000000000000000000000000000000
      0000020101021E1E1E1F646462659895849A9996859B66656366201F1F200202
      0102000000000000000000000000000000000000000000000000000000000000
      000004040304262625267B7B777BB0B09EB0B0B09EB07B7B777B262625260404
      030400000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000300000000100010000000000800100000000000000000000
      000000000000000000000000FFFFFF00EC6F000000000000E007000000000000
      C007000000000000800300000000000080030000000000000001000000000000
      0001000000000000000100000000000000010000000000000001000000000000
      000100000000000000010000000000008003000000000000C007000000000000
      E00F000000000000F83F000000000000000000000000FC3F000000000000F00F
      000000000000E007000000000000C00300000000000080010000000000008001
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000080010000000000008001000000000000C003
      000000000000E007000000000000F81F00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
end
