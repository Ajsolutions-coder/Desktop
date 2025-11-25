inherited frmManGerarCarne: TfrmManGerarCarne
  Caption = 'Manute'#231#227'o Gerar Carn'#234
  ClientHeight = 626
  ClientWidth = 722
  OnClose = FormClose
  ExplicitWidth = 738
  ExplicitHeight = 665
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 566
    Width = 722
    ExplicitTop = 566
    ExplicitWidth = 722
    inherited btnCancelar: TcxButton
      Left = 522
      LookAndFeel.SkinName = ''
      ExplicitLeft = 518
    end
    inherited btnConfirmar: TcxButton
      Left = 421
      Caption = 'Imprimir [F12]'
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 5
      ExplicitLeft = 417
    end
    inherited btnFechar: TcxButton
      Left = 623
      LookAndFeel.SkinName = ''
      ExplicitLeft = 619
    end
  end
  inherited pnlDados: TPanel
    Width = 722
    Height = 566
    ExplicitWidth = 722
    ExplicitHeight = 566
    inherited pgcManutencao: TPageControl
      Width = 722
      Height = 563
      ExplicitWidth = 718
      ExplicitHeight = 562
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 714
        ExplicitHeight = 535
        inherited pnlDadosPrincipais: TPanel
          Width = 714
          Height = 535
          ExplicitWidth = 718
          ExplicitHeight = 535
          object pnlCedente: TPanel
            Left = 2
            Top = 2
            Width = 710
            Height = 118
            Align = alTop
            TabOrder = 0
            ExplicitWidth = 714
            object grpCedente: TGroupBox
              AlignWithMargins = True
              Left = 100
              Top = 4
              Width = 510
              Height = 110
              Align = alClient
              Caption = '| Dados para gerar o carn'#234' |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ExplicitWidth = 514
              object lbl4: TLabel
                Left = 10
                Top = 22
                Width = 33
                Height = 13
                Caption = 'Cliente'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 10
                Top = 65
                Width = 78
                Height = 13
                Caption = 'Data Refer'#234'ncia'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label2: TLabel
                Left = 105
                Top = 65
                Width = 40
                Height = 13
                Caption = 'Parcelas'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                Transparent = True
              end
              object lbl1: TLabel
                Left = 253
                Top = 65
                Width = 81
                Height = 13
                Caption = 'Valor Documento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 174
                Top = 65
                Width = 73
                Height = 13
                Caption = 'Dia Vencimento'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                Transparent = True
              end
              object lbl5: TLabel
                Left = 358
                Top = 65
                Width = 67
                Height = 13
                Caption = 'Modelo Boleto'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtCODIGOCLIENTE: TcxTextEdit
                Left = 10
                Top = 38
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
                TabOrder = 0
                Width = 88
              end
              object edtNOMECLIENTE: TcxTextEdit
                Left = 104
                Top = 38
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
                Width = 392
              end
              object edtDATAREFERENCIA: TJvDateEdit
                Left = 10
                Top = 81
                Width = 86
                Height = 21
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
                TabOrder = 2
                OnExit = edtDATAREFERENCIAExit
                DisabledTextColor = clBackground
              end
              object edtPARCELAS: TJvCalcEdit
                Left = 103
                Top = 81
                Width = 63
                Height = 21
                Flat = False
                ParentFlat = False
                ImeMode = imDisable
                DecimalPlaceRound = True
                DecimalPlaces = 0
                DisplayFormat = ',0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ButtonWidth = 30
                ParentFont = False
                TabOrder = 3
                ZeroEmpty = False
                DecimalPlacesAlwaysShown = False
              end
              object edtVALOR_RECEBER: TJvCalcEdit
                Left = 251
                Top = 81
                Width = 101
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 5
                DecimalPlacesAlwaysShown = True
              end
              object edtDATAVCTO: TJvCalcEdit
                Left = 172
                Top = 81
                Width = 73
                Height = 21
                Flat = False
                ParentFlat = False
                ImeMode = imDisable
                DecimalPlaceRound = True
                DecimalPlaces = 0
                DisplayFormat = ',0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ButtonWidth = 30
                ParentFont = False
                TabOrder = 4
                ZeroEmpty = False
                DecimalPlacesAlwaysShown = False
              end
              object cbbTipoBoleto: TcxComboBox
                Left = 358
                Top = 81
                ParentFont = False
                Properties.Items.Strings = (
                  'A4'
                  'CARN'#202)
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 6
                Text = 'CARN'#202
                Width = 138
              end
            end
            object rdgrpOpcao: TRadioGroup
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 90
              Height = 110
              Align = alLeft
              Caption = '| Op'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ItemIndex = 0
              Items.Strings = (
                'NORMAL'
                'ANO TODO')
              ParentFont = False
              TabOrder = 0
              OnClick = rdgrpOpcaoClick
            end
            object btnGerar: TcxButton
              Left = 613
              Top = 1
              Width = 96
              Height = 116
              Align = alRight
              Caption = 'Gerar [F2]'
              OptionsImage.ImageIndex = 15
              OptionsImage.Images = DMBase.ilOpcoes
              OptionsImage.Layout = blGlyphTop
              TabOrder = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnGerarClick
              ExplicitLeft = 609
            end
          end
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 120
            Width = 710
            Height = 413
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 706
            ExplicitHeight = 412
            object cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMCliente.dsLISTA_RECEBIMENTO
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'CLI_STATUS'
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.HideSelection = True
              OptionsView.CellAutoHeight = True
              OptionsView.Footer = True
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              Styles.Selection = cxstylCorSel
              object cxgrdbclmnCadastroDBTableView1REC_ID: TcxGridDBColumn
                DataBinding.FieldName = 'REC_ID'
                Options.Editing = False
              end
              object cxgrdbclmnCadastroDBTableView1REC_DOCUMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'REC_DOCUMENTO'
                Options.Editing = False
              end
              object cxgrdbclmnCadastroDBTableView1REC_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'REC_DT_EMISSAO'
                Options.Editing = False
                Width = 99
              end
              object cxgrdbclmnCadastroDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                Width = 125
              end
              object cxgrdbclmnCadastroDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'VALOR_DOCUMENTO'
                Options.Editing = False
              end
              object cxgrdbclmnCadastroDBTableView1NOMEDODIADASEMANA: TcxGridDBColumn
                Caption = 'Dia da Semana'
                DataBinding.FieldName = 'NOMEDODIADASEMANA'
                Options.Editing = False
                Width = 135
              end
            end
            object cxgrdlvlCadastroLevel1: TcxGridLevel
              GridView = cxgrdbtblvwCadastroDBTableView1
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 312
    Top = 568
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 256
    Top = 584
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 136
    Top = 576
    PixelsPerInch = 96
  end
end
