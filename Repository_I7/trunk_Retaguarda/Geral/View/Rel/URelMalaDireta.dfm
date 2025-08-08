inherited frmRelMalaDireta: TfrmRelMalaDireta
  Caption = 'Mala Direta'
  ClientHeight = 450
  ClientWidth = 699
  ExplicitWidth = 715
  ExplicitHeight = 489
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 390
    Width = 699
    ExplicitTop = 405
    ExplicitWidth = 703
    inherited btnCancelar: TBitBtn
      Left = 442
      ExplicitLeft = 442
    end
    inherited btnConfirmar: TBitBtn
      Left = 570
      Top = 6
      OnClick = btnConfirmarClick
      ExplicitLeft = 570
      ExplicitTop = 6
    end
  end
  inherited pnlDados: TPanel
    Width = 699
    Height = 390
    ExplicitWidth = 703
    ExplicitHeight = 405
    inherited pgcManutencao: TPageControl
      Width = 699
      Height = 387
      ExplicitWidth = 699
      ExplicitHeight = 401
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 691
        ExplicitHeight = 359
        inherited pnlFiltros: TPanel
          Width = 691
          Height = 359
          ExplicitWidth = 691
          ExplicitHeight = 373
          object pnlOpcoes: TPanel
            Left = 2
            Top = 2
            Width = 191
            Height = 355
            Align = alLeft
            TabOrder = 0
            ExplicitHeight = 369
            object rgOpcoes: TRadioGroup
              AlignWithMargins = True
              Left = 4
              Top = 79
              Width = 183
              Height = 272
              Align = alClient
              Caption = '| Op'#231#245'es |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ItemIndex = 0
              Items.Strings = (
                'Empresa (Remetente)'
                'Clientes'
                'Fornecedores'
                'Representantes'
                'Transportadores'
                'Funcion'#225'rios'
                'Manual')
              ParentFont = False
              TabOrder = 1
              OnClick = rgOpcoesClick
              ExplicitHeight = 286
            end
            object grpDiversos: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 183
              Height = 69
              Align = alTop
              Caption = 'Diversos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl1: TLabel
                Left = 10
                Top = 20
                Width = 59
                Height = 13
                Caption = 'Qtde C'#243'pias'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 93
                Top = 20
                Width = 80
                Height = 13
                Caption = 'Imprimir Contato'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtCopias: TJvCalcEdit
                Left = 10
                Top = 36
                Width = 77
                Height = 21
                Alignment = taCenter
                DecimalPlaces = 0
                DisplayFormat = '0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 0
                Value = 1.000000000000000000
                DecimalPlacesAlwaysShown = False
              end
              object cbbContato: TJvComboBox
                Left = 93
                Top = 36
                Width = 80
                Height = 21
                Style = csOwnerDrawFixed
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                ParentFont = False
                TabOrder = 1
                Text = 'NAO'
                Items.Strings = (
                  'NAO'
                  'SIM')
                ItemIndex = 0
              end
            end
          end
          object pnl2: TPanel
            Left = 193
            Top = 2
            Width = 492
            Height = 354
            Align = alClient
            TabOrder = 1
            ExplicitWidth = 496
            ExplicitHeight = 369
            object pnlManual: TPanel
              Left = 6
              Top = 27
              Width = 494
              Height = 251
              TabOrder = 0
              Visible = False
              object Label3: TLabel
                Left = 10
                Top = 15
                Width = 58
                Height = 13
                Caption = 'Destinat'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label4: TLabel
                Left = 10
                Top = 101
                Width = 45
                Height = 13
                Caption = 'Endere'#231'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label5: TLabel
                Left = 10
                Top = 144
                Width = 28
                Height = 13
                Caption = 'Bairro'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label6: TLabel
                Left = 320
                Top = 187
                Width = 19
                Height = 13
                Caption = 'CEP'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label7: TLabel
                Left = 10
                Top = 187
                Width = 33
                Height = 13
                Caption = 'Cidade'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label8: TLabel
                Left = 437
                Top = 187
                Width = 13
                Height = 13
                Caption = 'UF'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label1: TLabel
                Left = 10
                Top = 58
                Width = 39
                Height = 13
                Caption = 'Contato'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDestinatario: TEdit
                Left = 10
                Top = 31
                Width = 474
                Height = 21
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
              end
              object edtEndereco: TEdit
                Left = 10
                Top = 117
                Width = 474
                Height = 21
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
              end
              object edtBairro: TEdit
                Left = 10
                Top = 160
                Width = 474
                Height = 21
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 3
              end
              object edtCEP: TcxMaskEdit
                Left = 320
                Top = 203
                Properties.EditMask = '#####-###'
                TabOrder = 5
                Text = '     -   '
                Width = 111
              end
              object cbbCidade: TcxLookupComboBox
                Left = 10
                Top = 203
                ParentFont = False
                Properties.KeyFieldNames = 'CID_ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'CID_NOME'
                  end
                  item
                    FieldName = 'EST_SIGLA'
                  end>
                Properties.ListOptions.SyncMode = True
                Properties.ListSource = DMCidade.dsLISTA_CIDADE
                Properties.OnChange = cbbCidadePropertiesChange
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 4
                Width = 304
              end
              object edtUF: TEdit
                Left = 437
                Top = 203
                Width = 47
                Height = 21
                CharCase = ecUpperCase
                TabOrder = 6
              end
              object edtContatoManual: TEdit
                Left = 10
                Top = 74
                Width = 474
                Height = 21
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
              end
            end
            object pnlOutros: TPanel
              Left = 1
              Top = 1
              Width = 494
              Height = 353
              Align = alClient
              TabOrder = 1
              Visible = False
              ExplicitHeight = 367
              object pnlSelecao: TPanel
                Left = 1
                Top = 1
                Width = 104
                Height = 351
                Align = alLeft
                TabOrder = 0
                ExplicitHeight = 365
                object rgSelecao: TRadioGroup
                  AlignWithMargins = True
                  Left = 4
                  Top = 127
                  Width = 96
                  Height = 93
                  Align = alTop
                  Caption = '| Tipo |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ItemIndex = 0
                  Items.Strings = (
                    'Intervalo'
                    'Sele'#231#227'o')
                  ParentFont = False
                  TabOrder = 0
                  OnClick = rgSelecaoClick
                end
                object rgEndereco: TRadioGroup
                  AlignWithMargins = True
                  Left = 4
                  Top = 226
                  Width = 96
                  Height = 135
                  Align = alClient
                  Caption = '| Endere'#231'o |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ItemIndex = 0
                  Items.Strings = (
                    'Normal'
                    'Entrega'
                    'Cobran'#231'a')
                  ParentFont = False
                  TabOrder = 1
                end
                object rgOrdem: TRadioGroup
                  AlignWithMargins = True
                  Left = 4
                  Top = 4
                  Width = 96
                  Height = 117
                  Align = alTop
                  Caption = '| Ordem |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ItemIndex = 1
                  Items.Strings = (
                    'C'#243'digo'
                    'Nome'
                    'Endere'#231'o')
                  ParentFont = False
                  TabOrder = 2
                end
              end
              object pnlSeleciona: TPanel
                Left = 105
                Top = 1
                Width = 388
                Height = 351
                Align = alClient
                TabOrder = 1
                ExplicitHeight = 365
                object grpSelecao: TGroupBox
                  AlignWithMargins = True
                  Left = 4
                  Top = 71
                  Width = 380
                  Height = 290
                  Align = alTop
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 1
                  Visible = False
                  object lbl4: TLabel
                    Left = 5
                    Top = 4
                    Width = 33
                    Height = 13
                    Caption = 'C'#243'digo'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label9: TLabel
                    Left = 78
                    Top = 4
                    Width = 91
                    Height = 13
                    Caption = 'Raz'#227'o Social/Nome'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object edtCodigoEscolha: TJvComboEdit
                    Left = 5
                    Top = 20
                    Width = 71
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
                    OnButtonClick = edtCodigoEscolhaButtonClick
                    OnExit = edtCodigoEscolhaExit
                  end
                  object edtNomeEscolha: TcxTextEdit
                    Left = 78
                    Top = 20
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
                    Width = 245
                  end
                  object cxgrdCadastro: TcxGrid
                    AlignWithMargins = True
                    Left = 5
                    Top = 44
                    Width = 370
                    Height = 241
                    Align = alBottom
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 4
                    object cxgrdCadastroDBTableView1: TcxGridDBTableView
                      Navigator.Buttons.CustomButtons = <>
                      FilterBox.Visible = fvNever
                      ScrollbarAnnotations.CustomAnnotations = <>
                      DataController.DataModeController.SmartRefresh = True
                      DataController.DataSource = dsSelecao
                      DataController.Filter.Options = [fcoCaseInsensitive]
                      DataController.Summary.DefaultGroupSummaryItems = <>
                      DataController.Summary.FooterSummaryItems = <
                        item
                          Format = ',0'
                          Kind = skCount
                          FieldName = 'BOL_ID'
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'BOL_VALOR_DOCUMENTO'
                        end
                        item
                          Kind = skCount
                          Column = cxgrdCadastroDBTableView1SEL_CODIGO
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
                      object cxgrdCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn
                        Caption = 'C'#243'digo'
                        DataBinding.FieldName = 'SEL_CODIGO'
                        FooterAlignmentHorz = taCenter
                        Width = 51
                      end
                      object cxgrdCadastroDBTableView1SEL_NOME: TcxGridDBColumn
                        Caption = 'Raz'#227'o Social/Nome'
                        DataBinding.FieldName = 'SEL_NOME'
                        Width = 294
                      end
                    end
                    object cxgrdCadastroLevel1: TcxGridLevel
                      GridView = cxgrdCadastroDBTableView1
                    end
                  end
                  object btnIncluirRegistro: TBitBtn
                    Left = 325
                    Top = 20
                    Width = 25
                    Height = 21
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Glyph.Data = {
                      36060000424D3606000000000000360000002800000020000000100000000100
                      18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                      6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                      0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                      DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                      76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                      1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                      99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                      76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                      A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                      DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                      08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                      0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                      DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                      6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 2
                    OnClick = btnIncluirRegistroClick
                  end
                  object btnExcluirRegistro: TBitBtn
                    Left = 351
                    Top = 20
                    Width = 25
                    Height = 21
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Glyph.Data = {
                      36060000424D3606000000000000360000002800000020000000100000000100
                      18000000000000060000C40E0000C40E00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00009A00009AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00009A0000
                      9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      00009A174AFD103BF400009AFF00FFFF00FFFF00FFFF00FF00009A002CF80031
                      FE00009AFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A2A2A26B6B6BFF00FFFF
                      00FFFF00FFFF00FF6B6B6B9999999999996B6B6BFF00FFFF00FFFF00FFFF00FF
                      00009A1A47F81A4CFF103BF400009AFF00FFFF00FF00009A002CF60031FE002C
                      F600009AFF00FFFF00FFFF00FFFF00FF6B6B6BA2A2A2A9A9A9A2A2A26B6B6BFF
                      00FFFF00FF6B6B6B9999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FF
                      FF00FF00009A1C47F61A4CFF103BF400009A00009A002CF80031FE002CF60000
                      9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9A9A9A2A2A26B
                      6B6B6B6B6B9999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00009A1D48F61D50FF103DFB0031FE0031FE002CF600009AFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA2A2A2A9A9A9A2
                      A2A2A2A2A29999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00009A1A4CFF1342FF103DFB0733F600009AFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9
                      A9A9A2A2A29999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00009A214CF81A4CFF1A47F81342FF00009AFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9
                      A9A9A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00009A2E5BF92E5BF9214CF8214CF81D50FF1D48F600009AFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1
                      B1B1A9A9A9B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00009A3664FA386BFF2E5BF900009A00009A2550F41D50FF2550F40000
                      9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1BEBEBEA9A9A96B
                      6B6B6B6B6BA9A9A9B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      00009A4071FA4071FA325DF100009AFF00FFFF00FF00009A2550F42659FF214C
                      F800009AFF00FFFF00FFFF00FFFF00FF6B6B6BBEBEBEBEBEBEA9A9A96B6B6BFF
                      00FFFF00FF6B6B6BA2A2A2B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FF
                      00009A497AFC3B66F300009AFF00FFFF00FFFF00FFFF00FF00009A2550F41D50
                      FF00009AFF00FFFF00FFFF00FFFF00FF6B6B6BBEBEBEB1B1B16B6B6BFF00FFFF
                      00FFFF00FFFF00FF6B6B6BA9A9A9B1B1B16B6B6BFF00FFFF00FFFF00FFFF00FF
                      FF00FF00009A00009AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00009A0000
                      9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 3
                    OnClick = btnExcluirRegistroClick
                  end
                end
                object grpCodigoIntervalo: TGroupBox
                  AlignWithMargins = True
                  Left = 4
                  Top = 367
                  Width = 380
                  Height = 69
                  Align = alTop
                  TabOrder = 2
                  Visible = False
                  ExplicitWidth = 384
                  object lbl3: TLabel
                    Left = 13
                    Top = 16
                    Width = 63
                    Height = 13
                    Caption = 'C'#243'digo Inicial'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl5: TLabel
                    Left = 96
                    Top = 16
                    Width = 58
                    Height = 13
                    Caption = 'C'#243'digo Final'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object edtCodigoInicial: TJvCalcEdit
                    Left = 13
                    Top = 32
                    Width = 77
                    Height = 21
                    Alignment = taCenter
                    DecimalPlaces = 0
                    DisplayFormat = '0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 0
                    Value = 1.000000000000000000
                    DecimalPlacesAlwaysShown = False
                  end
                  object edtCodigoFinal: TJvCalcEdit
                    Left = 96
                    Top = 32
                    Width = 77
                    Height = 21
                    Alignment = taCenter
                    DecimalPlaces = 0
                    DisplayFormat = '0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 1
                    Value = 999999.000000000000000000
                    DecimalPlacesAlwaysShown = False
                  end
                end
                object grpMesReferente: TGroupBox
                  AlignWithMargins = True
                  Left = 4
                  Top = 4
                  Width = 380
                  Height = 61
                  Align = alTop
                  Caption = '| Referente |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  Visible = False
                  object Label2: TLabel
                    Left = 13
                    Top = 16
                    Width = 19
                    Height = 13
                    Caption = 'M'#234's'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label10: TLabel
                    Left = 159
                    Top = 16
                    Width = 19
                    Height = 13
                    Caption = 'Ano'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object edtAno: TJvCalcEdit
                    Left = 159
                    Top = 32
                    Width = 77
                    Height = 21
                    Alignment = taCenter
                    DecimalPlaces = 0
                    DisplayFormat = '0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    MaxValue = 9999.000000000000000000
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 1
                    Value = 9999.000000000000000000
                    DecimalPlacesAlwaysShown = False
                  end
                  object cbbMes: TJvComboBox
                    Left = 10
                    Top = 32
                    Width = 143
                    Height = 21
                    Style = csOwnerDrawFixed
                    CharCase = ecUpperCase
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
                end
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 687
        ExplicitHeight = 358
        inherited pnlConfRDPrint: TPanel
          Width = 691
          Height = 373
          ExplicitWidth = 691
          ExplicitHeight = 373
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 422
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 422
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 422
    PixelsPerInch = 96
  end
  object dsSelecao: TDataSource
    AutoEdit = False
    DataSet = fdmSelecao
    Left = 147
    Top = 290
  end
  object fdmSelecao: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 147
    Top = 242
    object fdqrySelecaoSEL_CODIGO: TIntegerField
      FieldName = 'SEL_CODIGO'
    end
    object fdqrySelecaoSEL_NOME: TStringField
      FieldName = 'SEL_NOME'
      Size = 255
    end
    object fdqrySelecaoSEL_CONTATO: TStringField
      FieldName = 'SEL_CONTATO'
      Size = 255
    end
  end
  object fdqryLISTA_DADOS: TFDQuery
    Active = True
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      
        'select                                                          ' +
        '         '
      '   ('#39#39') as CODIGO,                '
      
        '   (tb_empresa.emp_razao_social) as NOME,                       ' +
        '         '
      '   ('#39#39') as CONTATO,'
      
        '   (tb_empresa.emp_endereco) as ENDERECO,                       ' +
        '         '
      
        '   (tb_empresa.emp_complemento) as COMPLEMENTO,                 ' +
        '         '
      
        '   (tb_empresa.emp_numero) as NUMERO,                           ' +
        '         '
      
        '   (tb_empresa.emp_bairro) as BAIRRO,                           ' +
        '         '
      
        '   (tb_empresa.emp_cep) as CEP,                                 ' +
        '         '
      
        '   (tb_cidade.cid_nome) as CIDADE,                              ' +
        '         '
      '   (tb_estado.est_sigla) as ESTADO,'
      '   ('#39#39') as EMPRESA,'
      '   ('#39#39') as CARTEIRA,         '
      '   ('#39#39') as SERIE,                        '
      '   ('#39#39') as PROFISSAO,                '
      '   (current_time) as HORA_ENTRADA,'
      '   (current_time) as INTERVALO_INICIAL,'
      '   (current_time) as INTERVALO_FINAL,'
      '   (current_time) as HORA_SAIDA,'
      '   ('#39'N'#39') as DOMINGO,'
      '   ('#39'N'#39') as SEGUNDA,'
      '   ('#39'N'#39') as TERCA,'
      '   ('#39'N'#39') as QUARTA,'
      '   ('#39'N'#39') as QUINTA,'
      '   ('#39'N'#39') as SEXTA,'
      '   ('#39'N'#39') as SABADO'
      
        'from tb_empresa                                                 ' +
        '         '
      
        '  left outer join tb_cidade on (tb_empresa.emp_cidade = tb_cidad' +
        'e.cid_id)'
      
        '  left outer join tb_estado on (tb_cidade.cid_estado = tb_estado' +
        '.est_id) '
      
        'where                                                           ' +
        '         '
      '  (tb_empresa.emp_id = :emp_id)       ')
    Left = 595
    Top = 164
    ParamData = <
      item
        Name = 'EMP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_DADOSNOME: TStringField
      FieldName = 'NOME'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object fdqryLISTA_DADOSENDERECO: TStringField
      FieldName = 'ENDERECO'
      Origin = 'EMP_ENDERECO'
      Size = 80
    end
    object fdqryLISTA_DADOSCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Origin = 'EMP_COMPLEMENTO'
    end
    object fdqryLISTA_DADOSNUMERO: TStringField
      FieldName = 'NUMERO'
      Origin = 'EMP_NUMERO'
      Size = 10
    end
    object fdqryLISTA_DADOSBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Origin = 'EMP_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_DADOSCEP: TStringField
      FieldName = 'CEP'
      Origin = 'EMP_CEP'
      Size = 10
    end
    object fdqryLISTA_DADOSCIDADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CIDADE'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_DADOSESTADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ESTADO'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_DADOSCARTEIRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CARTEIRA'
      Origin = 'CARTEIRA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 0
    end
    object fdqryLISTA_DADOSSERIE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'SERIE'
      Origin = 'SERIE'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 0
    end
    object fdqryLISTA_DADOSPROFISSAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PROFISSAO'
      Origin = 'PROFISSAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 0
    end
    object fdqryLISTA_DADOSDOMINGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DOMINGO'
      Origin = 'DOMINGO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_DADOSSEGUNDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'SEGUNDA'
      Origin = 'SEGUNDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_DADOSTERCA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TERCA'
      Origin = 'TERCA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_DADOSQUARTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'QUARTA'
      Origin = 'QUARTA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_DADOSQUINTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'QUINTA'
      Origin = 'QUINTA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_DADOSSEXTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'SEXTA'
      Origin = 'SEXTA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_DADOSSABADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'SABADO'
      Origin = 'SABADO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_DADOSEMPRESA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 0
    end
    object fdqryLISTA_DADOSCODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 0
    end
    object fdqryLISTA_DADOSHORA_ENTRADA: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'HORA_ENTRADA'
      Origin = 'HORA_ENTRADA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_DADOSINTERVALO_INICIAL: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'INTERVALO_INICIAL'
      Origin = 'INTERVALO_INICIAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_DADOSINTERVALO_FINAL: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'INTERVALO_FINAL'
      Origin = 'INTERVALO_FINAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_DADOSHORA_SAIDA: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'HORA_SAIDA'
      Origin = 'HORA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_DADOSCONTATO: TStringField
      DisplayWidth = 50
      FieldName = 'CONTATO'
      Origin = 'CONTATO'
      Size = 0
    end
  end
  object dsLISTA_DADOS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DADOS
    Left = 603
    Top = 237
  end
  object frxdbREL_ETIQUETA: TfrxDBDataset
    UserName = 'frxDBREL_ETIQUETA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NOME=NOME'
      'CONTATO=CONTATO'
      'ENDERECO=ENDERECO'
      'COMPLEMENTO=COMPLEMENTO'
      'NUMERO=NUMERO'
      'BAIRRO=BAIRRO'
      'CEP=CEP'
      'CIDADE=CIDADE'
      'ESTADO=ESTADO'
      'CARTEIRA=CARTEIRA'
      'SERIE=SERIE'
      'PROFISSAO=PROFISSAO'
      'DOMINGO=DOMINGO'
      'SEGUNDA=SEGUNDA'
      'TERCA=TERCA'
      'QUARTA=QUARTA'
      'QUINTA=QUINTA'
      'SEXTA=SEXTA'
      'SABADO=SABADO'
      'EMPRESA=EMPRESA'
      'CODIGO=CODIGO'
      'HORA_ENTRADA=HORA_ENTRADA'
      'INTERVALO_INICIAL=INTERVALO_INICIAL'
      'INTERVALO_FINAL=INTERVALO_FINAL'
      'HORA_SAIDA=HORA_SAIDA')
    DataSet = fdqryLISTA_DADOS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 355
    Top = 176
  end
  object frxREL_ETIQUETA: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42661.619365717600000000
    ReportOptions.LastChange = 43986.656367430560000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 352
    Top = 232
    Datasets = <
      item
        DataSet = frxdbREL_ETIQUETA
        DataSetName = 'frxDBREL_ETIQUETA'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelGondolaZebra: TfrxReportPage
      PaperWidth = 100.000000000000000000
      PaperHeight = 40.000000000000000000
      PaperSize = 256
      Frame.Typ = []
      MirrorMode = []
      object RelGondolaZebra100X40: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 132.283550000000000000
        Top = 18.897650000000000000
        Width = 377.953000000000000000
        DataSet = frxdbREL_ETIQUETA
        DataSetName = 'frxDBREL_ETIQUETA'
        RowCount = 0
        object frxDBdtsGONDOLA_ZEBRAPRD_DESCRICAO: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Width = 370.393940000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBREL_ETIQUETA."NOME"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 45.779530000000000000
          Top = 26.677180000000000000
          Width = 325.039580000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBREL_ETIQUETA."ENDERECO"], [frxDBREL_ETIQUETA."NUMERO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 62.779530000000000000
          Top = 53.913420000000000000
          Width = 370.393940000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBREL_ETIQUETA."BAIRRO"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 63.779530000000000000
          Top = 81.370130000000000000
          Width = 219.212740000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBREL_ETIQUETA."CIDADE"]      ')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 42.779530000000000000
          Top = 109.606370000000000000
          Width = 200.315090000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBREL_ETIQUETA."CEP"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 52.913420000000000000
          Width = 64.252010000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'BAIRRO: ')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 320.567100000000000000
          Top = 81.370130000000000000
          Width = 49.133890000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBREL_ETIQUETA."ESTADO"]  ')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 81.370130000000000000
          Width = 64.252010000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'CIDADE: ')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 294.771800000000000000
          Top = 81.370130000000000000
          Width = 30.236240000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'UF: ')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 109.606370000000000000
          Width = 37.795300000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'CEP: ')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 26.677180000000000000
          Width = 64.252010000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'END.: ')
          ParentFont = False
        end
      end
    end
  end
  object frxREL_ETIQ_FUNCI: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42661.619365717600000000
    ReportOptions.LastChange = 43915.687614594910000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 480
    Top = 160
    Datasets = <
      item
        DataSet = frxdbREL_ETIQUETA
        DataSetName = 'frxDBREL_ETIQUETA'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vMes'
        Value = Null
      end
      item
        Name = 'vCodigo'
        Value = Null
      end
      item
        Name = 'vCnpj'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vNome'
        Value = Null
      end
      item
        Name = 'vCarteira'
        Value = Null
      end
      item
        Name = 'vFuncao'
        Value = Null
      end
      item
        Name = 'vHrIni'
        Value = Null
      end
      item
        Name = 'vHrSai'
        Value = Null
      end
      item
        Name = 'vDescanso'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelGondolaZebraFunci100X40: TfrxReportPage
      PaperWidth = 100.000000000000000000
      PaperHeight = 40.000000000000000000
      PaperSize = 256
      Frame.Typ = []
      MirrorMode = []
      object RelGondolaZebra100X40: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 132.283550000000000000
        Top = 18.897650000000000000
        Width = 377.953000000000000000
        DataSet = frxdbREL_ETIQUETA
        DataSetName = 'frxDBREL_ETIQUETA'
        RowCount = 0
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 38.677180000000000000
          Width = 370.393940000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBREL_ETIQUETA."NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 188.976500000000000000
          Width = 166.299320000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vMes]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Width = 166.299320000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vCnpj]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 79.370130000000000000
          Width = 370.393940000000000000
          Height = 22.677180000000000000
          DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
          DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vHrIni] [vHrSai] [vDescanso]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
    end
  end
  object frxREL_ETIQUETA_MANUAL: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42661.619365717600000000
    ReportOptions.LastChange = 43915.689956030090000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 480
    Top = 216
    Datasets = <
      item
        DataSet = frxdbREL_ETIQUETA
        DataSetName = 'frxDBREL_ETIQUETA'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vMes'
        Value = Null
      end
      item
        Name = 'vCodigo'
        Value = Null
      end
      item
        Name = 'vCnpj'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vNome'
        Value = Null
      end
      item
        Name = 'vCarteira'
        Value = Null
      end
      item
        Name = 'vFuncao'
        Value = Null
      end
      item
        Name = 'vHrIni'
        Value = Null
      end
      item
        Name = 'vHrSai'
        Value = Null
      end
      item
        Name = 'vDescanso'
        Value = Null
      end
      item
        Name = 'vEndereco'
        Value = ''
      end
      item
        Name = 'vContato'
        Value = ''
      end
      item
        Name = 'vBairro'
        Value = ''
      end
      item
        Name = 'vCidade'
        Value = ''
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelGondolaZebraManual100x40: TfrxReportPage
      PaperWidth = 100.000000000000000000
      PaperHeight = 40.000000000000000000
      PaperSize = 256
      Frame.Typ = []
      MirrorMode = []
      object Memo1: TfrxMemoView
        AllowVectorExport = True
        Left = 7.559060000000000000
        Top = 72.692950000000000000
        Width = 370.393940000000000000
        Height = 22.677180000000000000
        DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[vBairro]')
        ParentFont = False
      end
      object Memo4: TfrxMemoView
        AllowVectorExport = True
        Left = 7.559060000000000000
        Top = 41.574830000000000000
        Width = 362.834880000000000000
        Height = 22.677180000000000000
        DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[vEndereco]')
        ParentFont = False
      end
      object Memo3: TfrxMemoView
        AllowVectorExport = True
        Left = 7.559060000000000000
        Top = 11.338590000000000000
        Width = 366.614410000000000000
        Height = 22.677180000000000000
        DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[vNome]')
        ParentFont = False
      end
      object Memo2: TfrxMemoView
        AllowVectorExport = True
        Left = 7.559060000000000000
        Top = 105.826840000000000000
        Width = 370.393940000000000000
        Height = 22.677180000000000000
        DataSet = frmRelEtiquetaRoupas.frxDBdtsGONDOLA_ZEBRA
        DataSetName = 'frxDBdtsGONDOLA_ZEBRA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[vCidade]')
        ParentFont = False
        Formats = <
          item
          end
          item
          end
          item
          end>
      end
    end
  end
end
