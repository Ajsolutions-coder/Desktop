inherited FrmManSequencia: TFrmManSequencia
  Caption = 'Manuten'#231#227'o de sequ'#234'ncia'
  ClientHeight = 735
  ClientWidth = 1159
  ExplicitWidth = 1175
  ExplicitHeight = 774
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 675
    Width = 1159
    ExplicitTop = 675
    ExplicitWidth = 1159
    inherited btnCancelar: TcxButton
      Left = 854
      LookAndFeel.SkinName = ''
      ExplicitLeft = 854
    end
    inherited btnConfirmar: TcxButton
      Left = 955
      LookAndFeel.SkinName = ''
      ExplicitLeft = 955
    end
    inherited btnFechar: TcxButton
      Left = 1056
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1056
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 1159
    Height = 675
    ExplicitWidth = 1159
    ExplicitHeight = 675
    inherited pgcManutencao: TcxPageControl
      Width = 1155
      Height = 671
      ExplicitWidth = 1155
      ExplicitHeight = 671
      ClientRectBottom = 671
      ClientRectRight = 1155
      inherited tsDadosPrincipais: TcxTabSheet
        ExplicitTop = 24
        ExplicitWidth = 1155
        ExplicitHeight = 647
        inherited pnlDadosPrincipais: TPanel
          Width = 1155
          Height = 647
          ExplicitTop = 0
          ExplicitWidth = 1155
          ExplicitHeight = 647
          object pnlPesquisa: TPanel
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 778
            Height = 21
            BevelOuter = bvNone
            Caption = 'pnlPesquisa'
            ShowCaption = False
            TabOrder = 0
            Visible = False
            object edtPesquisa: TcxTextEdit
              Left = -9
              Top = -5
              Properties.CharCase = ecUpperCase
              Properties.LookupItemsSorted = True
              Properties.OnEditValueChanged = edtPesquisaPropertiesEditValueChanged
              TabOrder = 0
              TextHint = 'Digite valor para pesquisar (Ctrl + P)'
              Visible = False
              Width = 778
            end
          end
          object pnlNotas: TPanel
            AlignWithMargins = True
            Left = 375
            Top = 5
            Width = 775
            Height = 637
            Align = alClient
            ParentBackground = False
            TabOrder = 1
            object pnlTopoNFe: TPanel
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 389
              Height = 584
              Align = alLeft
              BevelOuter = bvNone
              TabOrder = 0
              object grpNFe: TGroupBox
                Tag = 2
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 383
                Height = 578
                Align = alClient
                Caption = '| Numera'#231#227'o NF-e/NFC-e |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                object btnExcluirSequencia: TSpeedButton
                  Left = 326
                  Top = 31
                  Width = 25
                  Height = 21
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Glyph.Data = {
                    36040000424D3604000000000000360000002800000010000000100000000100
                    2000000000000004000000000000000000000000000000000000000000000000
                    0000000000000000000200000007000000070000000400000007000000070000
                    0004000000070000000700000002000000000000000000000000000000000000
                    000000000000352A288A614D4AFF6B5955FF7A6865FF786865FF756460FF705D
                    5AFF604D49FF5B4743FF33272687000000000000000000000000000000000000
                    0000000000005C4843EAAE9E95FFB5A69EFF9C887DFFBEB1AAFFBAACA5FF957F
                    74FFB2A39AFFA99990FF574540E3000000000000000000000000000000000000
                    00000000000068524CFFD9CBC3FFD1C6BFFF9E8B81FFDFD3CDFFD5CAC3FF9682
                    77FFD9CBC3FFCCC0B8FF67514BFF000000000000000000000000000000000000
                    0000000000006A5550FFD9CBC3FFD1C6BFFFA18E83FFDFD3CDFFD4CAC3FF9A86
                    7BFFD9CBC3FFCCC0B8FF69544FFF000000000000000000000000000000000000
                    0000000000006E5953FFD9CBC3FFD1C6BEFFA49188FFDED3CCFFD4C9C3FF9D89
                    7FFFD9CBC3FFCCC0B8FF6D5852FF000000000000000000000000000000000000
                    000000000000725C56FFD8CBC3FFD1C5BEFFA6958BFFDED3CCFFD4C9C2FFA08D
                    83FFD8CBC3FFCCC0B8FF715B55FF000000000000000000000000000000010000
                    000100000003755F58FFD5C7BFFFCDC1BBFFA6968DFFDACFC8FFD0C5BFFFA190
                    86FFD5C7BFFFC8BCB5FF745E57FF000000030000000100000001000000010000
                    00030101010874605AFFCDC0B9FFC5BAB3FFA6958DFFD3C8C1FFC8BEB8FFA08F
                    85FFCCBFB7FFC0B5AEFF735F59FF010101090101010400000001000000010101
                    01060202020E76625BFFC1B6AFFFBAAFA9FFA3948DFFC6BBB5FFBDB3ADFF9E8F
                    87FFC0B4ADFFB6ABA4FF76625BFF0202020F0101010600000002000000010101
                    010669514BFF6A524CFF6B534DFF6E5751FF725B56FF735D57FF725B56FF6E57
                    51FF6B534DFF6A524CFF69514BFF69514BFF0101010600000002000000010000
                    00036B544DFFAB9588FFB29D91FFBFAEA4FFCEC0B9FFD3C8C1FFCEC0B9FFBFAE
                    A4FFB29D91FFAB9588FFAA9386FF6B544DFF0000000300000001000000000000
                    000141332E97907E78FFB0A39FFFC5BBB8FFD2CAC8FFD6D0CDFFD2CAC8FFC7BE
                    BBFFBAAFABFFAA9D98FF8D7A73FF40322E950000000100000000000000000000
                    00000000000055433EC46F5852FF8D7971FF8E7A72FF715B55FF715A54FF8D79
                    71FF8C7870FF6E5751FF55433EC4000000000000000000000000000000000000
                    0000000000000000000001010101725B55FF453836900C0C0C0C0B0B0B0B4236
                    348C725B55FF0000000000000000000000000000000000000000000000000000
                    00000000000000000000010101015A4844C4887570FF8F7D78FF8E7D78FF8976
                    71FF594743C40000000000000000000000000000000000000000}
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnExcluirSequenciaClick
                end
                object btnIncluirSequencia: TSpeedButton
                  Left = 300
                  Top = 31
                  Width = 25
                  Height = 21
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    36040000424D3604000000000000360000002800000010000000100000000100
                    2000000000000004000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    000000000000000000000000000000000000000000000000000000000000B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000}
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnIncluirSequenciaClick
                end
                object Label35: TLabel
                  Left = 194
                  Top = 15
                  Width = 45
                  Height = 13
                  Caption = 'Ambiente'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label40: TLabel
                  Left = 7
                  Top = 15
                  Width = 34
                  Height = 13
                  Caption = 'Modelo'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label41: TLabel
                  Left = 60
                  Top = 15
                  Width = 24
                  Height = 13
                  Caption = 'S'#233'rie'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label54: TLabel
                  Left = 111
                  Top = 15
                  Width = 37
                  Height = 13
                  Caption = 'N'#250'mero'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object pnlSequenciaNumeros: TPanel
                  Left = 2
                  Top = 62
                  Width = 379
                  Height = 514
                  Align = alBottom
                  Anchors = [akLeft, akTop, akRight, akBottom]
                  BevelOuter = bvNone
                  Caption = 'Sem foto '
                  Color = clWindow
                  ParentBackground = False
                  TabOrder = 4
                  object cxgrdSequenciaNumeracao: TcxGrid
                    AlignWithMargins = True
                    Left = 3
                    Top = 3
                    Width = 373
                    Height = 508
                    Align = alClient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    object cxgrdbtblvw2: TcxGridDBTableView
                      Navigator.Buttons.CustomButtons = <>
                      FilterBox.Visible = fvNever
                      FindPanel.ShowClearButton = False
                      FindPanel.ShowCloseButton = False
                      FindPanel.ShowFindButton = False
                      ScrollbarAnnotations.CustomAnnotations = <>
                      DataController.DataSource = DMSequencia.dsLISTA_NOTA_FISCAL_NUMERO
                      DataController.Summary.DefaultGroupSummaryItems = <>
                      DataController.Summary.FooterSummaryItems = <
                        item
                          Format = ',0'
                          Kind = skCount
                          FieldName = 'PRDC_SEQUENCIA'
                        end>
                      DataController.Summary.SummaryGroups = <>
                      FilterRow.Visible = True
                      FilterRow.ApplyChanges = fracDelayed
                      OptionsCustomize.ColumnsQuickCustomization = True
                      OptionsData.CancelOnExit = False
                      OptionsData.Deleting = False
                      OptionsData.DeletingConfirmation = False
                      OptionsData.Inserting = False
                      OptionsSelection.CheckBoxPosition = cbpIndicator
                      OptionsSelection.ClearPersistentSelectionOnOutsideClick = True
                      OptionsSelection.MultiSelectMode = msmPersistent
                      OptionsSelection.ShowCheckBoxesDynamically = True
                      OptionsSelection.UnselectFocusedRecordOnExit = False
                      OptionsView.GroupByBox = False
                      OptionsView.Indicator = True
                      Styles.Content = cxstylCor1
                      Styles.ContentEven = cxstylCor2
                      OnCustomDrawGroupCell = cxgrdbtblvw2CustomDrawGroupCell
                      object cxgrdbtblvw2NFN_NOTA_FISCAL: TcxGridDBColumn
                        DataBinding.FieldName = 'NFN_NOTA_FISCAL'
                        Options.Editing = False
                      end
                      object cxgrdbtblvw2NFN_MODELO: TcxGridDBColumn
                        DataBinding.FieldName = 'NFN_MODELO'
                        Visible = False
                        GroupIndex = 0
                        Options.Editing = False
                        Width = 49
                      end
                      object cxgrdbtblvw2NFN_SERIE: TcxGridDBColumn
                        DataBinding.FieldName = 'NFN_SERIE'
                        Options.Editing = False
                        Width = 45
                      end
                      object cxgrdbtblvw2NFN_NUMERO: TcxGridDBColumn
                        DataBinding.FieldName = 'NFN_NUMERO'
                        PropertiesClassName = 'TcxTextEditProperties'
                        Styles.Content = cxstylCor1
                        Width = 75
                      end
                      object cxgrdbtblvw2NFN_AMBIENTE: TcxGridDBColumn
                        DataBinding.FieldName = 'NFN_AMBIENTE'
                        PropertiesClassName = 'TcxImageComboBoxProperties'
                        Properties.Alignment.Horz = taCenter
                        Properties.Items = <
                          item
                            Description = 'PRODU'#199#195'O'
                            ImageIndex = 0
                            Value = '1'
                          end
                          item
                            Description = 'HOMOLOGA'#199#195'O'
                            Value = '2'
                          end>
                        Options.Editing = False
                        Width = 109
                      end
                    end
                    object cxgrdlvl2: TcxGridLevel
                      GridView = cxgrdbtblvw2
                    end
                  end
                end
                object edtSerie: TcxTextEdit
                  Left = 60
                  Top = 31
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 20
                  TabOrder = 1
                  Width = 45
                end
                object edtNumero: TcxTextEdit
                  Left = 111
                  Top = 31
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 20
                  TabOrder = 2
                  Width = 77
                end
                object cbbAmbiente: TJvComboBox
                  Left = 194
                  Top = 31
                  Width = 105
                  Height = 21
                  Style = csOwnerDrawFixed
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 15
                  ParentFont = False
                  TabOrder = 3
                  Text = 'PRODU'#199#195'O'
                  Items.Strings = (
                    'PRODU'#199#195'O'
                    'HOMOLOGA'#199#195'O')
                  ItemIndex = 0
                end
                object cbbModelo: TJvComboBox
                  Left = 7
                  Top = 31
                  Width = 47
                  Height = 21
                  Style = csOwnerDrawFixed
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ItemHeight = 15
                  ParentFont = False
                  TabOrder = 0
                  Text = ''
                  Items.Strings = (
                    '55'
                    '65')
                end
              end
            end
            object pnlTopo2: TPanel
              AlignWithMargins = True
              Left = 402
              Top = 4
              Width = 369
              Height = 584
              Align = alRight
              BevelOuter = bvNone
              TabOrder = 1
              object grpMDFe: TGroupBox
                Tag = 2
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 363
                Height = 160
                Align = alTop
                Caption = '| Numera'#231#227'o MDF-e |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                object btnExcluirNumeoMDFe: TSpeedButton
                  Left = 326
                  Top = 31
                  Width = 25
                  Height = 21
                  Hint = 'Excluir C'#243'digo Barras'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Glyph.Data = {
                    36040000424D3604000000000000360000002800000010000000100000000100
                    2000000000000004000000000000000000000000000000000000000000000000
                    0000000000000000000200000007000000070000000400000007000000070000
                    0004000000070000000700000002000000000000000000000000000000000000
                    000000000000352A288A614D4AFF6B5955FF7A6865FF786865FF756460FF705D
                    5AFF604D49FF5B4743FF33272687000000000000000000000000000000000000
                    0000000000005C4843EAAE9E95FFB5A69EFF9C887DFFBEB1AAFFBAACA5FF957F
                    74FFB2A39AFFA99990FF574540E3000000000000000000000000000000000000
                    00000000000068524CFFD9CBC3FFD1C6BFFF9E8B81FFDFD3CDFFD5CAC3FF9682
                    77FFD9CBC3FFCCC0B8FF67514BFF000000000000000000000000000000000000
                    0000000000006A5550FFD9CBC3FFD1C6BFFFA18E83FFDFD3CDFFD4CAC3FF9A86
                    7BFFD9CBC3FFCCC0B8FF69544FFF000000000000000000000000000000000000
                    0000000000006E5953FFD9CBC3FFD1C6BEFFA49188FFDED3CCFFD4C9C3FF9D89
                    7FFFD9CBC3FFCCC0B8FF6D5852FF000000000000000000000000000000000000
                    000000000000725C56FFD8CBC3FFD1C5BEFFA6958BFFDED3CCFFD4C9C2FFA08D
                    83FFD8CBC3FFCCC0B8FF715B55FF000000000000000000000000000000010000
                    000100000003755F58FFD5C7BFFFCDC1BBFFA6968DFFDACFC8FFD0C5BFFFA190
                    86FFD5C7BFFFC8BCB5FF745E57FF000000030000000100000001000000010000
                    00030101010874605AFFCDC0B9FFC5BAB3FFA6958DFFD3C8C1FFC8BEB8FFA08F
                    85FFCCBFB7FFC0B5AEFF735F59FF010101090101010400000001000000010101
                    01060202020E76625BFFC1B6AFFFBAAFA9FFA3948DFFC6BBB5FFBDB3ADFF9E8F
                    87FFC0B4ADFFB6ABA4FF76625BFF0202020F0101010600000002000000010101
                    010669514BFF6A524CFF6B534DFF6E5751FF725B56FF735D57FF725B56FF6E57
                    51FF6B534DFF6A524CFF69514BFF69514BFF0101010600000002000000010000
                    00036B544DFFAB9588FFB29D91FFBFAEA4FFCEC0B9FFD3C8C1FFCEC0B9FFBFAE
                    A4FFB29D91FFAB9588FFAA9386FF6B544DFF0000000300000001000000000000
                    000141332E97907E78FFB0A39FFFC5BBB8FFD2CAC8FFD6D0CDFFD2CAC8FFC7BE
                    BBFFBAAFABFFAA9D98FF8D7A73FF40322E950000000100000000000000000000
                    00000000000055433EC46F5852FF8D7971FF8E7A72FF715B55FF715A54FF8D79
                    71FF8C7870FF6E5751FF55433EC4000000000000000000000000000000000000
                    0000000000000000000001010101725B55FF453836900C0C0C0C0B0B0B0B4236
                    348C725B55FF0000000000000000000000000000000000000000000000000000
                    00000000000000000000010101015A4844C4887570FF8F7D78FF8E7D78FF8976
                    71FF594743C40000000000000000000000000000000000000000}
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                end
                object btnIncluirNumeroMDFe: TSpeedButton
                  Left = 300
                  Top = 31
                  Width = 25
                  Height = 21
                  Hint = 'Incluir C'#243'digo Barras'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    36040000424D3604000000000000360000002800000010000000100000000100
                    2000000000000004000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    000000000000000000000000000000000000000000000000000000000000B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000}
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                end
                object Label78: TLabel
                  Left = 194
                  Top = 15
                  Width = 45
                  Height = 13
                  Caption = 'Ambiente'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label79: TLabel
                  Left = 7
                  Top = 15
                  Width = 34
                  Height = 13
                  Caption = 'Modelo'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label80: TLabel
                  Left = 55
                  Top = 15
                  Width = 24
                  Height = 13
                  Caption = 'S'#233'rie'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label81: TLabel
                  Left = 111
                  Top = 15
                  Width = 37
                  Height = 13
                  Caption = 'N'#250'mero'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Panel2: TPanel
                  Left = 2
                  Top = 56
                  Width = 359
                  Height = 102
                  Align = alBottom
                  BevelOuter = bvNone
                  Caption = 'Sem foto '
                  Color = clWindow
                  ParentBackground = False
                  TabOrder = 4
                  object cxGrid1: TcxGrid
                    AlignWithMargins = True
                    Left = 3
                    Top = 3
                    Width = 353
                    Height = 96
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
                      ScrollbarAnnotations.CustomAnnotations = <>
                      DataController.DataSource = DMSequencia.dsLISTA_MANIFESTO_ELETRONICO_NUM
                      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
                      DataController.Summary.DefaultGroupSummaryItems = <>
                      DataController.Summary.FooterSummaryItems = <
                        item
                          Format = ',0'
                          Kind = skCount
                          FieldName = 'PRDC_SEQUENCIA'
                        end>
                      DataController.Summary.SummaryGroups = <>
                      OptionsData.CancelOnExit = False
                      OptionsData.Deleting = False
                      OptionsData.DeletingConfirmation = False
                      OptionsData.Inserting = False
                      OptionsView.GroupByBox = False
                      OptionsView.Indicator = True
                      Styles.Content = cxstylCor1
                      Styles.ContentEven = cxstylCor2
                      object cxGridDBTableView1MEN_MANIFESTO: TcxGridDBColumn
                        DataBinding.FieldName = 'MEN_MANIFESTO'
                      end
                      object cxGridDBTableView1MEN_MODELO: TcxGridDBColumn
                        DataBinding.FieldName = 'MEN_MODELO'
                        Width = 48
                      end
                      object cxGridDBTableView1MEN_SERIE: TcxGridDBColumn
                        DataBinding.FieldName = 'MEN_SERIE'
                      end
                      object cxGridDBTableView1MEN_NUMERO: TcxGridDBColumn
                        DataBinding.FieldName = 'MEN_NUMERO'
                        PropertiesClassName = 'TcxTextEditProperties'
                      end
                      object cxGridDBTableView1MEN_AMBIENTE: TcxGridDBColumn
                        DataBinding.FieldName = 'MEN_AMBIENTE'
                        PropertiesClassName = 'TcxImageComboBoxProperties'
                        Properties.Items = <
                          item
                            Description = 'PRODU'#199#195'O'
                            ImageIndex = 0
                            Value = '1'
                          end
                          item
                            Description = 'HOMOLOGA'#199#195'O'
                            Value = '2'
                          end>
                        Width = 77
                      end
                    end
                    object cxGridLevel1: TcxGridLevel
                      GridView = cxGridDBTableView1
                    end
                  end
                end
                object edtModeloMDFe: TcxTextEdit
                  Left = 7
                  Top = 31
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 20
                  Properties.ReadOnly = True
                  TabOrder = 0
                  Text = '58'
                  Width = 42
                end
                object edtSerieMDFe: TcxTextEdit
                  Left = 55
                  Top = 31
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 20
                  TabOrder = 1
                  Width = 50
                end
                object edtNumeroMDFe: TcxTextEdit
                  Left = 111
                  Top = 31
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 20
                  TabOrder = 2
                  Width = 77
                end
                object cbbAmbienteMDFe: TJvComboBox
                  Left = 194
                  Top = 31
                  Width = 105
                  Height = 21
                  Style = csOwnerDrawFixed
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 15
                  ParentFont = False
                  TabOrder = 3
                  Text = 'PRODU'#199#195'O'
                  Items.Strings = (
                    'PRODU'#199#195'O'
                    'HOMOLOGA'#199#195'O')
                  ItemIndex = 0
                end
              end
              object grpCTe: TGroupBox
                Tag = 2
                AlignWithMargins = True
                Left = 3
                Top = 335
                Width = 363
                Height = 246
                Align = alClient
                Caption = '| Numera'#231#227'o CT-e |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                object btnExcluirNumeroCTe: TSpeedButton
                  Left = 326
                  Top = 31
                  Width = 25
                  Height = 21
                  Hint = 'Excluir C'#243'digo Barras'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Glyph.Data = {
                    36040000424D3604000000000000360000002800000010000000100000000100
                    2000000000000004000000000000000000000000000000000000000000000000
                    0000000000000000000200000007000000070000000400000007000000070000
                    0004000000070000000700000002000000000000000000000000000000000000
                    000000000000352A288A614D4AFF6B5955FF7A6865FF786865FF756460FF705D
                    5AFF604D49FF5B4743FF33272687000000000000000000000000000000000000
                    0000000000005C4843EAAE9E95FFB5A69EFF9C887DFFBEB1AAFFBAACA5FF957F
                    74FFB2A39AFFA99990FF574540E3000000000000000000000000000000000000
                    00000000000068524CFFD9CBC3FFD1C6BFFF9E8B81FFDFD3CDFFD5CAC3FF9682
                    77FFD9CBC3FFCCC0B8FF67514BFF000000000000000000000000000000000000
                    0000000000006A5550FFD9CBC3FFD1C6BFFFA18E83FFDFD3CDFFD4CAC3FF9A86
                    7BFFD9CBC3FFCCC0B8FF69544FFF000000000000000000000000000000000000
                    0000000000006E5953FFD9CBC3FFD1C6BEFFA49188FFDED3CCFFD4C9C3FF9D89
                    7FFFD9CBC3FFCCC0B8FF6D5852FF000000000000000000000000000000000000
                    000000000000725C56FFD8CBC3FFD1C5BEFFA6958BFFDED3CCFFD4C9C2FFA08D
                    83FFD8CBC3FFCCC0B8FF715B55FF000000000000000000000000000000010000
                    000100000003755F58FFD5C7BFFFCDC1BBFFA6968DFFDACFC8FFD0C5BFFFA190
                    86FFD5C7BFFFC8BCB5FF745E57FF000000030000000100000001000000010000
                    00030101010874605AFFCDC0B9FFC5BAB3FFA6958DFFD3C8C1FFC8BEB8FFA08F
                    85FFCCBFB7FFC0B5AEFF735F59FF010101090101010400000001000000010101
                    01060202020E76625BFFC1B6AFFFBAAFA9FFA3948DFFC6BBB5FFBDB3ADFF9E8F
                    87FFC0B4ADFFB6ABA4FF76625BFF0202020F0101010600000002000000010101
                    010669514BFF6A524CFF6B534DFF6E5751FF725B56FF735D57FF725B56FF6E57
                    51FF6B534DFF6A524CFF69514BFF69514BFF0101010600000002000000010000
                    00036B544DFFAB9588FFB29D91FFBFAEA4FFCEC0B9FFD3C8C1FFCEC0B9FFBFAE
                    A4FFB29D91FFAB9588FFAA9386FF6B544DFF0000000300000001000000000000
                    000141332E97907E78FFB0A39FFFC5BBB8FFD2CAC8FFD6D0CDFFD2CAC8FFC7BE
                    BBFFBAAFABFFAA9D98FF8D7A73FF40322E950000000100000000000000000000
                    00000000000055433EC46F5852FF8D7971FF8E7A72FF715B55FF715A54FF8D79
                    71FF8C7870FF6E5751FF55433EC4000000000000000000000000000000000000
                    0000000000000000000001010101725B55FF453836900C0C0C0C0B0B0B0B4236
                    348C725B55FF0000000000000000000000000000000000000000000000000000
                    00000000000000000000010101015A4844C4887570FF8F7D78FF8E7D78FF8976
                    71FF594743C40000000000000000000000000000000000000000}
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                end
                object btnIncluirNumeroCTe: TSpeedButton
                  Left = 300
                  Top = 31
                  Width = 25
                  Height = 21
                  Hint = 'Incluir C'#243'digo Barras'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    36040000424D3604000000000000360000002800000010000000100000000100
                    2000000000000004000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    000000000000000000000000000000000000000000000000000000000000B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000}
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                end
                object Label93: TLabel
                  Left = 194
                  Top = 15
                  Width = 45
                  Height = 13
                  Caption = 'Ambiente'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label94: TLabel
                  Left = 7
                  Top = 15
                  Width = 34
                  Height = 13
                  Caption = 'Modelo'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label95: TLabel
                  Left = 60
                  Top = 15
                  Width = 24
                  Height = 13
                  Caption = 'S'#233'rie'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label96: TLabel
                  Left = 111
                  Top = 15
                  Width = 37
                  Height = 13
                  Caption = 'N'#250'mero'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Panel4: TPanel
                  Left = 2
                  Top = 62
                  Width = 359
                  Height = 182
                  Align = alBottom
                  Anchors = [akLeft, akTop, akRight, akBottom]
                  BevelOuter = bvNone
                  Caption = 'Sem foto '
                  Color = clWindow
                  ParentBackground = False
                  TabOrder = 4
                  object cxGrid2: TcxGrid
                    AlignWithMargins = True
                    Left = 3
                    Top = 3
                    Width = 353
                    Height = 176
                    Align = alClient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    object cxGridDBTableView2: TcxGridDBTableView
                      Navigator.Buttons.CustomButtons = <>
                      ScrollbarAnnotations.CustomAnnotations = <>
                      DataController.DataSource = DMSequencia.dsLISTA_CONHEC_TRANSP_NUM
                      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
                      DataController.Summary.DefaultGroupSummaryItems = <>
                      DataController.Summary.FooterSummaryItems = <
                        item
                          Format = ',0'
                          Kind = skCount
                          FieldName = 'PRDC_SEQUENCIA'
                        end>
                      DataController.Summary.SummaryGroups = <>
                      OptionsData.CancelOnExit = False
                      OptionsData.Deleting = False
                      OptionsData.DeletingConfirmation = False
                      OptionsData.Inserting = False
                      OptionsView.GroupByBox = False
                      OptionsView.Indicator = True
                      Styles.Content = cxstylCor1
                      Styles.ContentEven = cxstylCor2
                      object cxGridDBTableView2CTN_NOTA_FISCAL: TcxGridDBColumn
                        DataBinding.FieldName = 'CTN_NOTA_FISCAL'
                        Width = 84
                      end
                      object cxGridDBTableView2CTN_MODELO: TcxGridDBColumn
                        DataBinding.FieldName = 'CTN_MODELO'
                        Width = 48
                      end
                      object cxGridDBTableView2CTN_SERIE: TcxGridDBColumn
                        DataBinding.FieldName = 'CTN_SERIE'
                        Width = 43
                      end
                      object cxGridDBTableView2CTN_NUMERO: TcxGridDBColumn
                        DataBinding.FieldName = 'CTN_NUMERO'
                        PropertiesClassName = 'TcxTextEditProperties'
                      end
                      object cxGridDBTableView2CTN_AMBIENTE: TcxGridDBColumn
                        DataBinding.FieldName = 'CTN_AMBIENTE'
                        PropertiesClassName = 'TcxImageComboBoxProperties'
                        Properties.Items = <
                          item
                            Description = 'PRODU'#199#195'O'
                            ImageIndex = 0
                            Value = '1'
                          end
                          item
                            Description = 'HOMOLOGA'#199#195'O'
                            Value = '2'
                          end>
                        Width = 83
                      end
                    end
                    object cxGridLevel2: TcxGridLevel
                      GridView = cxGridDBTableView2
                    end
                  end
                end
                object edtSerieCTe: TcxTextEdit
                  Left = 60
                  Top = 31
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 20
                  TabOrder = 1
                  Width = 45
                end
                object edtNumeroCTe: TcxTextEdit
                  Left = 111
                  Top = 31
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 20
                  TabOrder = 2
                  Width = 77
                end
                object cbbAmbienteCTe: TJvComboBox
                  Left = 194
                  Top = 31
                  Width = 105
                  Height = 21
                  Style = csOwnerDrawFixed
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 15
                  ParentFont = False
                  TabOrder = 3
                  Text = 'PRODU'#199#195'O'
                  Items.Strings = (
                    'PRODU'#199#195'O'
                    'HOMOLOGA'#199#195'O')
                  ItemIndex = 0
                end
                object cbbModeloCte: TJvComboBox
                  Left = 7
                  Top = 31
                  Width = 47
                  Height = 21
                  Style = csOwnerDrawFixed
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 15
                  ParentFont = False
                  TabOrder = 0
                  Text = ''
                  Items.Strings = (
                    '57'
                    '67')
                end
              end
              object grpNFSe: TGroupBox
                Tag = 2
                AlignWithMargins = True
                Left = 3
                Top = 169
                Width = 363
                Height = 160
                Align = alTop
                Caption = '| Numera'#231#227'o NFS-e |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 2
                object btnExcluirNumNFSe: TSpeedButton
                  Left = 326
                  Top = 31
                  Width = 25
                  Height = 21
                  Hint = 'Excluir C'#243'digo Barras'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Glyph.Data = {
                    36040000424D3604000000000000360000002800000010000000100000000100
                    2000000000000004000000000000000000000000000000000000000000000000
                    0000000000000000000200000007000000070000000400000007000000070000
                    0004000000070000000700000002000000000000000000000000000000000000
                    000000000000352A288A614D4AFF6B5955FF7A6865FF786865FF756460FF705D
                    5AFF604D49FF5B4743FF33272687000000000000000000000000000000000000
                    0000000000005C4843EAAE9E95FFB5A69EFF9C887DFFBEB1AAFFBAACA5FF957F
                    74FFB2A39AFFA99990FF574540E3000000000000000000000000000000000000
                    00000000000068524CFFD9CBC3FFD1C6BFFF9E8B81FFDFD3CDFFD5CAC3FF9682
                    77FFD9CBC3FFCCC0B8FF67514BFF000000000000000000000000000000000000
                    0000000000006A5550FFD9CBC3FFD1C6BFFFA18E83FFDFD3CDFFD4CAC3FF9A86
                    7BFFD9CBC3FFCCC0B8FF69544FFF000000000000000000000000000000000000
                    0000000000006E5953FFD9CBC3FFD1C6BEFFA49188FFDED3CCFFD4C9C3FF9D89
                    7FFFD9CBC3FFCCC0B8FF6D5852FF000000000000000000000000000000000000
                    000000000000725C56FFD8CBC3FFD1C5BEFFA6958BFFDED3CCFFD4C9C2FFA08D
                    83FFD8CBC3FFCCC0B8FF715B55FF000000000000000000000000000000010000
                    000100000003755F58FFD5C7BFFFCDC1BBFFA6968DFFDACFC8FFD0C5BFFFA190
                    86FFD5C7BFFFC8BCB5FF745E57FF000000030000000100000001000000010000
                    00030101010874605AFFCDC0B9FFC5BAB3FFA6958DFFD3C8C1FFC8BEB8FFA08F
                    85FFCCBFB7FFC0B5AEFF735F59FF010101090101010400000001000000010101
                    01060202020E76625BFFC1B6AFFFBAAFA9FFA3948DFFC6BBB5FFBDB3ADFF9E8F
                    87FFC0B4ADFFB6ABA4FF76625BFF0202020F0101010600000002000000010101
                    010669514BFF6A524CFF6B534DFF6E5751FF725B56FF735D57FF725B56FF6E57
                    51FF6B534DFF6A524CFF69514BFF69514BFF0101010600000002000000010000
                    00036B544DFFAB9588FFB29D91FFBFAEA4FFCEC0B9FFD3C8C1FFCEC0B9FFBFAE
                    A4FFB29D91FFAB9588FFAA9386FF6B544DFF0000000300000001000000000000
                    000141332E97907E78FFB0A39FFFC5BBB8FFD2CAC8FFD6D0CDFFD2CAC8FFC7BE
                    BBFFBAAFABFFAA9D98FF8D7A73FF40322E950000000100000000000000000000
                    00000000000055433EC46F5852FF8D7971FF8E7A72FF715B55FF715A54FF8D79
                    71FF8C7870FF6E5751FF55433EC4000000000000000000000000000000000000
                    0000000000000000000001010101725B55FF453836900C0C0C0C0B0B0B0B4236
                    348C725B55FF0000000000000000000000000000000000000000000000000000
                    00000000000000000000010101015A4844C4887570FF8F7D78FF8E7D78FF8976
                    71FF594743C40000000000000000000000000000000000000000}
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnExcluirNumNFSeClick
                end
                object btnIncluirNumNFSe: TSpeedButton
                  Left = 300
                  Top = 31
                  Width = 25
                  Height = 21
                  Hint = 'Incluir C'#243'digo Barras'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    36040000424D3604000000000000360000002800000010000000100000000100
                    2000000000000004000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    000000000000000000000000000000000000000000000000000000000000B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000}
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnIncluirNumNFSeClick
                end
                object Label130: TLabel
                  Left = 194
                  Top = 15
                  Width = 45
                  Height = 13
                  Caption = 'Ambiente'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label132: TLabel
                  Left = 7
                  Top = 15
                  Width = 24
                  Height = 13
                  Caption = 'S'#233'rie'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label133: TLabel
                  Left = 111
                  Top = 15
                  Width = 37
                  Height = 13
                  Caption = 'N'#250'mero'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Panel3: TPanel
                  Left = 2
                  Top = 58
                  Width = 359
                  Height = 100
                  Align = alBottom
                  Anchors = [akLeft, akTop, akRight, akBottom]
                  BevelOuter = bvNone
                  Caption = 'Sem foto '
                  Color = clWindow
                  ParentBackground = False
                  TabOrder = 3
                  object cxgrdNFSe: TcxGrid
                    AlignWithMargins = True
                    Left = 3
                    Top = 3
                    Width = 353
                    Height = 94
                    Align = alClient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    object cxgrdbtblvwNFSe: TcxGridDBTableView
                      Navigator.Buttons.CustomButtons = <>
                      ScrollbarAnnotations.CustomAnnotations = <>
                      DataController.DataSource = DMSequencia.dsLISTA_NOTA_SERVICO_NUM
                      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
                      DataController.Summary.DefaultGroupSummaryItems = <>
                      DataController.Summary.FooterSummaryItems = <
                        item
                          Format = ',0'
                          Kind = skCount
                          FieldName = 'PRDC_SEQUENCIA'
                        end>
                      DataController.Summary.SummaryGroups = <>
                      OptionsData.CancelOnExit = False
                      OptionsData.Deleting = False
                      OptionsData.DeletingConfirmation = False
                      OptionsData.Inserting = False
                      OptionsView.GroupByBox = False
                      OptionsView.Indicator = True
                      Styles.Content = cxstylCor1
                      Styles.ContentEven = cxstylCor2
                      object cxgrdbtblvwNFSeNSN_NOTA_SERVICO: TcxGridDBColumn
                        DataBinding.FieldName = 'NSN_NOTA_SERVICO'
                        Width = 67
                      end
                      object cxgrdbtblvwNFSeNSN_SERIE: TcxGridDBColumn
                        DataBinding.FieldName = 'NSN_SERIE'
                      end
                      object cxgrdbtblvwNFSeNSN_NUMERO: TcxGridDBColumn
                        DataBinding.FieldName = 'NSN_NUMERO'
                        PropertiesClassName = 'TcxTextEditProperties'
                        Width = 77
                      end
                      object cxgrdbtblvwNFSeNSN_AMBIENTE: TcxGridDBColumn
                        DataBinding.FieldName = 'NSN_AMBIENTE'
                        PropertiesClassName = 'TcxImageComboBoxProperties'
                        Properties.Items = <
                          item
                            Description = 'PRODU'#199#195'O'
                            ImageIndex = 0
                            Value = '1'
                          end
                          item
                            Description = 'HOMOLOGA'#199#195'O'
                            Value = '2'
                          end>
                        Width = 113
                      end
                    end
                    object cxGridLevel4: TcxGridLevel
                      GridView = cxgrdbtblvwNFSe
                    end
                  end
                end
                object edtSerieNFSe: TcxTextEdit
                  Left = 7
                  Top = 31
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 20
                  TabOrder = 0
                  Width = 98
                end
                object edtNumeroNFSe: TcxTextEdit
                  Left = 111
                  Top = 31
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 20
                  TabOrder = 1
                  Width = 77
                end
                object cbbAmbienteNFSe: TJvComboBox
                  Left = 194
                  Top = 31
                  Width = 105
                  Height = 21
                  Style = csOwnerDrawFixed
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 15
                  ParentFont = False
                  TabOrder = 2
                  Text = 'PRODU'#199#195'O'
                  Items.Strings = (
                    'PRODU'#199#195'O'
                    'HOMOLOGA'#199#195'O')
                  ItemIndex = 0
                end
              end
            end
            object btnAtualizarNFe: TcxButton
              Left = 1
              Top = 591
              Width = 773
              Height = 45
              Align = alBottom
              Caption = 'Atualizar numera'#231#227'o dos documentos eletr'#244'nicos [F8]'
              LookAndFeel.NativeStyle = True
              LookAndFeel.SkinName = ''
              OptionsImage.ImageIndex = 9
              OptionsImage.Images = DMBase.ilControles
              OptionsImage.Spacing = 10
              TabOrder = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnAtualizarNFeClick
            end
          end
          object pnlGrid: TPanel
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 364
            Height = 637
            Align = alLeft
            TabOrder = 2
            object cxgrdCadastro: TcxGrid
              Left = 1
              Top = 1
              Width = 362
              Height = 590
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              LookAndFeel.NativeStyle = True
              object cxgrdCadastroDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                FindPanel.InfoText = 'Pesquisa R'#225'pida'
                FindPanel.ShowClearButton = False
                FindPanel.ShowCloseButton = False
                FindPanel.ShowFindButton = False
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataModeController.GridModeBufferCount = 50
                DataController.DataSource = DMSequencia.dsLISTA_SEQ
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'PRD_ID'
                    Sorted = True
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracDelayed
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Inserting = False
                OptionsSelection.CheckBoxPosition = cbpIndicator
                OptionsSelection.ClearPersistentSelectionOnOutsideClick = True
                OptionsSelection.MultiSelectMode = msmPersistent
                OptionsSelection.ShowCheckBoxesDynamically = True
                OptionsSelection.UnselectFocusedRecordOnExit = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Preview.Visible = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                OnCustomDrawGroupCell = cxgrdCadastroDBTableView1CustomDrawGroupCell
                object cxgrdCadastroDBTableView1SEQ_EMPRESA: TcxGridDBColumn
                  DataBinding.FieldName = 'SEQ_EMPRESA'
                  Visible = False
                end
                object cxgrdCadastroDBTableView1EMP_FANTASIA: TcxGridDBColumn
                  DataBinding.FieldName = 'EMP_FANTASIA'
                  Visible = False
                  GroupIndex = 0
                  Width = 222
                end
                object cxgrdCadastroDBTableView1SEQ_TABELA: TcxGridDBColumn
                  DataBinding.FieldName = 'SEQ_TABELA'
                  Width = 190
                end
                object cxgrdCadastroDBTableView1SEQ_SEQUENCIAL: TcxGridDBColumn
                  DataBinding.FieldName = 'SEQ_SEQUENCIAL'
                  PropertiesClassName = 'TcxButtonEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.Buttons = <
                    item
                      Default = True
                      ImageIndex = 43
                      Kind = bkGlyph
                    end>
                  Properties.Images = DMBase.ilOpcoes
                  Properties.OnButtonClick = cxgrdCadastroDBTableView1SEQ_SEQUENCIALPropertiesButtonClick
                  Styles.Content = cxstylAlterar
                  Width = 118
                end
              end
              object cxgrdCadastroLevel1: TcxGridLevel
                GridView = cxgrdCadastroDBTableView1
              end
            end
            object btnAtualizar: TcxButton
              Left = 1
              Top = 591
              Width = 362
              Height = 45
              Align = alBottom
              Caption = 'Atualizar sequ'#234'nciais das tabelas [F2]'
              LookAndFeel.NativeStyle = True
              LookAndFeel.SkinName = ''
              OptionsImage.ImageIndex = 9
              OptionsImage.Images = DMBase.ilControles
              OptionsImage.Spacing = 10
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnAtualizarClick
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
    object cxstylAlterar: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = clBlack
    end
  end
end
