inherited FrmManCotacao: TFrmManCotacao
  BorderIcons = [biMinimize, biMaximize]
  Caption = 'Manuten'#231#227'o de Cota'#231#227'o'
  ClientHeight = 634
  ClientWidth = 1183
  OnClose = FormClose
  ExplicitWidth = 1195
  ExplicitHeight = 672
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 574
    Width = 1183
    ExplicitTop = 573
    ExplicitWidth = 1179
    inherited btnCancelar: TcxButton
      Left = 878
      LookAndFeel.SkinName = ''
      ExplicitLeft = 874
    end
    inherited btnConfirmar: TcxButton
      Left = 979
      LookAndFeel.SkinName = ''
      ExplicitLeft = 975
    end
    inherited btnFechar: TcxButton
      Left = 1080
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1076
    end
  end
  inherited pnlDados: TPanel
    Width = 1183
    Height = 574
    ExplicitWidth = 1179
    ExplicitHeight = 573
    inherited pgcManutencao: TPageControl
      Width = 1179
      Height = 570
      ActivePage = tsFornecedor
      OnChange = pgcManutencaoChange
      ExplicitWidth = 1175
      ExplicitHeight = 569
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1171
        ExplicitHeight = 542
        inherited pnlDadosPrincipais: TPanel
          Width = 1171
          Height = 542
          ExplicitWidth = 1171
          ExplicitHeight = 542
          object grpCabecalho: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 1161
            Height = 49
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentBackground = False
            ParentColor = False
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 1157
            object lbl1: TLabel
              Left = 210
              Top = 5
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
            object lbl2: TLabel
              Left = 88
              Top = 5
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
            object lbl10: TLabel
              Left = 10
              Top = 5
              Width = 38
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 321
              Top = 5
              Width = 85
              Height = 13
              Caption = 'Data Fechamento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 432
              Top = 5
              Width = 50
              Height = 13
              Caption = 'Data limite'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCOT_DT_EMISSAO: TJvDBDateEdit
              Left = 210
              Top = 21
              Width = 105
              Height = 21
              DataField = 'COT_DT_EMISSAO'
              DataSource = DMCotacao.dsTB_COTACAO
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
              DisabledTextColor = clWindowText
            end
            object dbcbbCOT_STATUS: TJvDBComboBox
              Left = 88
              Top = 21
              Width = 116
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'COT_STATUS'
              DataSource = DMCotacao.dsTB_COTACAO
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'DIGITADO'
                'ABERTO'
                'FINALIZADO'
                'CANCELADO')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'D'
                'A'
                'F'
                'C')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtCOT_ID: TcxDBTextEdit
              Left = 10
              Top = 21
              DataBinding.DataField = 'COT_ID'
              DataBinding.DataSource = DMCotacao.dsTB_COTACAO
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
              Width = 72
            end
            object dbedtCOT_DT_FECHAMENTO: TJvDBDateEdit
              Left = 321
              Top = 21
              Width = 105
              Height = 21
              DataField = 'COT_DT_FECHAMENTO'
              DataSource = DMCotacao.dsTB_COTACAO
              CheckOnExit = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 3
              DisabledTextColor = clWindowText
            end
            object dbedtCOT_DT_LIMITE: TJvDBDateEdit
              Left = 432
              Top = 21
              Width = 105
              Height = 21
              DataField = 'COT_DT_LIMITE'
              DataSource = DMCotacao.dsTB_COTACAO
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 4
              DisabledTextColor = clWindowText
            end
          end
          object pnlTituloItens: TPanel
            Tag = 50
            Left = 2
            Top = 51
            Width = 1167
            Height = 31
            Align = alTop
            Alignment = taLeftJustify
            BevelInner = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 15
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 1163
            object lbl57: TLabel
              Left = 361
              Top = 5
              Width = 117
              Height = 16
              Align = alLeft
              Caption = '      Visualizando:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
            end
            object lbl60: TLabel
              Left = 589
              Top = 5
              Width = 5
              Height = 19
              Align = alLeft
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label15: TLabel
              Left = 17
              Top = 5
              Width = 118
              Height = 16
              Align = alLeft
              Caption = 'Pesquisa R'#225'dida:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
            end
            object dbedtPRD_CODIGO: TcxDBTextEdit
              Left = 478
              Top = 5
              Margins.Left = 1
              Margins.Top = 1
              Margins.Right = 1
              Margins.Bottom = 1
              Align = alLeft
              DataBinding.DataField = 'PRD_CODIGO'
              DataBinding.DataSource = DMCotacao.dsLISTA_COTACAO_ITEM
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 111
            end
            object dbedtCOTI_DESCRICAO: TcxDBTextEdit
              Left = 594
              Top = 5
              Margins.Left = 0
              Margins.Top = 1
              Margins.Right = 0
              Margins.Bottom = 1
              Align = alClient
              DataBinding.DataField = 'COTI_DESCRICAO'
              DataBinding.DataSource = DMCotacao.dsLISTA_COTACAO_ITEM
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 568
            end
            object edtPesquisa: TcxTextEdit
              Left = 135
              Top = 5
              Align = alLeft
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.LookupItemsSorted = True
              Style.Color = clWhite
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.HotTrack = False
              Style.IsFontAssigned = True
              TabOrder = 0
              TextHint = 'Digite valor para pesquisar (Ctrl + P)'
              Width = 226
            end
          end
          object cxgrdItens: TcxGrid
            Left = 2
            Top = 82
            Width = 1167
            Height = 177
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            ExplicitWidth = 1163
            ExplicitHeight = 176
            object cxgrdbtblvwItens: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              OnFocusedRecordChanged = cxgrdbtblvwItensFocusedRecordChanged
              DataController.DataSource = DMCotacao.dsLISTA_COTACAO_ITEM
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'COTI_ID'
                  Column = cxgrdbtblvwItensCOTI_STATUS
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'COTI_VALOR_TOTAL_ATUAL'
                  Column = cxgrdbtblvwItensCOTI_VALOR_TOTAL_ATUAL
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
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
              object cxgrdbtblvwItensCOTI_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'ABERTO'
                    ImageIndex = 0
                    Value = 'A'
                  end
                  item
                    Description = 'FINALIZADO'
                    ImageIndex = 1
                    Value = 'F'
                  end
                  item
                    Description = 'PROPOSTA'
                    ImageIndex = 3
                    Value = 'P'
                  end
                  item
                    Description = 'ESCOLHIDO'
                    ImageIndex = 1
                    Value = 'E'
                  end>
                Properties.ShowDescriptions = False
                Width = 49
              end
              object cxgrdbtblvwItensCOTI_ID: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_ID'
                Visible = False
                Width = 48
              end
              object cxgrdbtblvwItensCOTI_EMPRESA: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_EMPRESA'
                Visible = False
                VisibleForCustomization = False
              end
              object cxgrdbtblvwItensCOTI_COTACAO: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_COTACAO'
                Visible = False
                VisibleForCustomization = False
              end
              object cxgrdbtblvwItensCOTI_PRODUTO: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_PRODUTO'
                Visible = False
              end
              object cxgrdbtblvwItensPRD_CODIGO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_CODIGO'
                Width = 101
              end
              object cxgrdbtblvwItensPRD_REFERENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_REFERENCIA'
                Visible = False
                Width = 91
              end
              object cxgrdbtblvwItensCOTI_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_DESCRICAO'
                Width = 314
              end
              object cxgrdbtblvwItensCOTI_UN: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_UN'
                Width = 47
              end
              object cxgrdbtblvwItensQTDE: TcxGridDBColumn
                DataBinding.FieldName = 'QTDE'
                Styles.Content = cxstylCor3
                Width = 100
              end
              object cxgrdbtblvwItensCOTI_QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_QUANTIDADE'
                Styles.Content = cxstylCor3
                Width = 100
              end
              object cxgrdbtblvwItensCOTI_VALOR_UNITARIO_ATUAL: TcxGridDBColumn
                Caption = 'Pre'#231'o Compra Atual'
                DataBinding.FieldName = 'COTI_VALOR_UNITARIO_ATUAL'
                Styles.Content = cxstylCor3
                Width = 111
              end
              object cxgrdbtblvwItensCOTI_VALOR_TOTAL_ATUAL: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_VALOR_TOTAL_ATUAL'
                Styles.Content = cxstylCor3
                Width = 100
              end
              object cxgrdbtblvwItensCOTI_DT_LIMITE: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_DT_LIMITE'
                Width = 102
              end
              object cxgrdbtblvwItensCOTI_UNITARIO_MAX: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_UNITARIO_MAX'
                Styles.Content = cxstylCor3
              end
              object cxgrdbtblvwItensCOTI_FORNECEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_FORNECEDOR'
              end
              object cxgrdbtblvwItensCOTI_UNITARIO_VENCEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_UNITARIO_VENCEDOR'
              end
              object cxgrdbtblvwItensCOTI_QUANTIDADE_VENC: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_QUANTIDADE_VENC'
              end
              object cxgrdbtblvwItensCOTI_TOTAL_VENC: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_TOTAL_VENC'
              end
              object cxgrdbtblvwItensPES_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'PES_RSOCIAL_NOME'
              end
              object cxgrdbtblvwItensCOTI_DT_ENTREGA: TcxGridDBColumn
                DataBinding.FieldName = 'COTI_DT_ENTREGA'
                Width = 81
              end
            end
            object cxgrdlvl1: TcxGridLevel
              GridView = cxgrdbtblvwItens
            end
          end
          object pnlArvoreTelas: TJvRollOut
            Left = 2
            Top = 295
            Width = 1167
            Height = 245
            Align = alBottom
            ButtonFont.Charset = DEFAULT_CHARSET
            ButtonFont.Color = clWindowText
            ButtonFont.Height = -13
            ButtonFont.Name = 'Tahoma'
            ButtonFont.Style = []
            ButtonHeight = 21
            Caption = 'Propostas'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI'
            Font.Style = []
            ImageOptions.IndexCollapsed = 18
            ImageOptions.IndexExpanded = 13
            ParentBackground = False
            ParentFont = False
            TabOrder = 3
            ToggleAnywhere = False
            OnExpand = pnlArvoreTelasExpand
            OnCollapse = pnlArvoreTelasCollapse
            ExplicitTop = 294
            ExplicitWidth = 1163
            FAWidth = 567
            FAHeight = 245
            FCWidth = 1167
            FCHeight = 21
            object pnlProposta: TPanel
              Left = 1
              Top = 22
              Width = 1165
              Height = 222
              Align = alClient
              BevelOuter = bvNone
              Caption = 'pnlProposta'
              ShowCaption = False
              TabOrder = 0
              ExplicitWidth = 1161
              object cxgrdPropostas: TcxGrid
                Left = 0
                Top = 0
                Width = 1165
                Height = 186
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '3'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                TabStop = False
                ExplicitWidth = 1161
                object cxgrdbtblvwPropostas: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = DMCotacao.dsLISTA_COTACAO_PROPOSTA
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'COTI_ID'
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'COTI_VALOR_TOTAL_ATUAL'
                    end>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.Visible = True
                  OptionsCustomize.ColumnsQuickCustomization = True
                  OptionsData.CancelOnExit = False
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Inserting = False
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxgrdbtblvwPropostasCOTP_VENCEDOR: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_VENCEDOR'
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnEditValueChanged = cxgrdbtblvwPropostasCOTP_VENCEDORPropertiesEditValueChanged
                    Width = 60
                  end
                  object cxgrdbtblvwPropostasSEQUENCIA: TcxGridDBColumn
                    DataBinding.FieldName = 'SEQUENCIA'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasCOTP_TOTAL_PONTOS: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_TOTAL_PONTOS'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 78
                  end
                  object cxgrdbtblvwPropostasCOTP_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_ID'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasCOTP_COTACAO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_COTACAO'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasCOTP_ITEM: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_ITEM'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasCOTP_PRODUTO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_PRODUTO'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasCOTP_FORNECEDOR: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_FORNECEDOR'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasPES_RSOCIAL_NOME: TcxGridDBColumn
                    DataBinding.FieldName = 'PES_RSOCIAL_NOME'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 211
                  end
                  object cxgrdbtblvwPropostasCOTP_VALOR_UNIT_CONVERTIDO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_VALOR_UNIT_CONVERTIDO'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 108
                  end
                  object cxgrdbtblvwPropostasCOTP_QUANTIDADE: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_QUANTIDADE'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasCOTP_UN: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_UN'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasCOTP_VALOR_UNITARIO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_VALOR_UNITARIO'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasCOTP_PRAZO_PAGTO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_PRAZO_PAGTO'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 109
                  end
                  object cxgrdbtblvwPropostasCOTP_DIAS_ENTREGAR: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_DIAS_ENTREGAR'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 94
                  end
                  object cxgrdbtblvwPropostasCOTP_VALOR_TOTAL: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_VALOR_TOTAL'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasCOTP_FATOR_CONVERSAO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_FATOR_CONVERSAO'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 99
                  end
                  object cxgrdbtblvwPropostasCOTP_QTDE_CONVERSAO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_QTDE_CONVERSAO'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasPRD_CODIGO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_CODIGO'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasCOTI_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTI_DESCRICAO'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasCOTP_OBSERVACAO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_OBSERVACAO'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasCOTP_QTDE_CONVERTIDO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_QTDE_CONVERTIDO'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                end
                object cxGridLevel1: TcxGridLevel
                  GridView = cxgrdbtblvwPropostas
                end
              end
              object pnlControlePropostas: TPanel
                Left = 0
                Top = 186
                Width = 1165
                Height = 36
                Align = alBottom
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlControlesItens'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Padding.Left = 1
                Padding.Top = 1
                Padding.Right = 1
                Padding.Bottom = 1
                ParentFont = False
                ShowCaption = False
                TabOrder = 1
                ExplicitWidth = 1161
                object btnVisualizarProposta: TcxButton
                  Left = 3
                  Top = 3
                  Width = 120
                  Height = 30
                  Align = alLeft
                  Caption = 'Visualizar [F5]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                    610000000B744558745469746C65005A6F6F6D3BCF09FEBC0000035A49444154
                    785E7D936B4C1C7514C57F33BBB0BBBC7641046A2AD0D242B616ABB605D41462
                    7996F8819268254693A6311AF41BA6180214A4055A959AC6588DB18FB0049342
                    237DA821585B405AB1A948080F53A3B5B42C9447175876766699BF5308899F3C
                    C9B92737B9E7E4DE0F1721C40A01D3C79F77EC38F54D5FFBD9B6FEFB67DB6F8A
                    33E7FA27BF6AE9B950FB514B26100C486BF3D547DB015869720BF759BE7475D7
                    B67D37A88EFE392516BD7E616045476E4F0AD7F9FEC0E1A6F39FEEC8C87500B2
                    E1E1FDDA16D660FAA2F9DAE1CEEE31A16ACBE287BE7F44F5C95FC581DAABA2CA
                    D04BBD7F0BEF922A5ABFFD4594D7B95A011B2095967F0D80FCC9C94BDBA31CF6
                    83BBD236D2E41AA4F3C63D0AD2E229CE4B25608DA2A3D7CDF1D62172B2B6E270
                    D85F2B39F0E11EC0E4F3F901904342EC155B926383AEDE9A60CAE3A766FF76E2
                    9F70101F63E3796734492949B83D1A3FDD9CE099D44482ADF652204851140064
                    1D9196B83E8A1F6F8DB3775722F37EC1AC6F9939839884618064E77A6E0C4FB2
                    31218E40403C07981545E5C25BE9C89AA6AFB35ACD3C58505892830C73803925
                    C0BCA61B5C263C44223A3204AFAA116C09C6AF6A9180E1D3305BACC88AE29F5A
                    F269C6908D2BB73D8CCDAA3C547566D4004B0822224CE8928AC36165EEA11763
                    F579004D0BA0EB3AF2C282B767E48F09763A63989D79C0A8C7CFC8829F2509C2
                    C34D58424CDC754FB32DE9318686FFC2E75B1C00960D1845204FBAC74F5DECFC
                    8DF4CD51C44698718FDFC32C544243C1A72A0C8EDE415AD6D8141B46C7C51E3C
                    3313CD802684BE1220019637DEFDECF453290925050569FC7EDF38C3ED61DAD8
                    22CE6E2525CEC106870D97EB32E18B6344DEF9BEFE83CBC34781C573FB5FD065
                    40FDB9ABB9B4EFFAC089A6136D3AD3D3BCEC5CC77BBB9DE427C7B078779C63C7
                    CE10ED1DA2B67433D9D9CF561CC9771E04425F39DD27AFFD810C583372DECECB
                    2EAAE8CA2D3EA4E4141F12D945556A6661D9B56D19FB4A2AB3363474D7BF2AC4
                    40A3B85EBF5754BF94DC08D8FFFB4C1260066C4038605F2561800588284B7FB2
                    BEABB25088DE32D1539927EAF2B71E917617D5201020745851C12A044820B1DA
                    5FE9689081B0779E8EAB28CCDA549E9F9380CB35E6E5FFD0F2FA4E1A3213A87B
                    319E9A8CF8B55323DE4C7EBCEE78EE16AD714F6ACBBF059CA12764F2DBD90000
                    000049454E44AE426082}
                  TabOrder = 0
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnVisualizarPropostaClick
                end
                object btnExcluirProposta: TcxButton
                  Left = 363
                  Top = 3
                  Width = 120
                  Height = 30
                  Align = alLeft
                  Caption = 'Excluir [F11]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                    610000001974455874536F6674776172650041646F626520496D616765526561
                    647971C9653C0000000C744558745469746C650054726173683B649A356D0000
                    024249444154785E75924F6BD44018C69FD9CC36E976975D28A52DDA562DB1C5
                    2FE021C52FE04128C52A28BD7810912E5814113D78F0E4A907BD0852C4434FF5
                    50B4071145DB83081E2C45BBBBAD8AF51F8B6CDBD5CD6EE69F99A181B0A40F09
                    79923CEFF07BDF19AA94429BC8D9A96B6FFA7ABB3DC7B10128B45A0C3F7E5657
                    E61FDD1D439B28122484F06AB5DDD9B907776E025053176EDC9652CE2041D475
                    5D63CAE532C6CF14970921DED0E14184CFE2E973578A1A7060E8204252FD5FE3
                    AE2CCCCF8EE9BA38013935397DFFD8E8B037E21E427F5F0F0AF91CD21D142CE0
                    A8FFFD87ED9D3A46DD419437BE7961F61E80CB9A8EEA62002925E5C542EF01EC
                    0629A4EB01489AC39104CD264775BB893FB526FC264177FF004AA5CD4B00A601
                    C888C0924262F9C54B8D0E4A2DA42905491128A9C03807E7C2B4111BBA151118
                    ADAF3ECF1F3F31BE3331711241AB85ADEFBF313A321C12F82855BEE2A87B04BE
                    DFC0D2D22BBC7DBD5068DF05012050522293C982520A100BD95C0E969582440A
                    99AE2C0801A410D0598D1F23302F4C2A820EDB41486E2663DBB62E306D394E67
                    E83974265A2022507BDB2826CFCF98FE95A4900A86C40A6F2194FEAE7D442012
                    0F92101C003197E01ACA583D40E3A24C5C541FA04882F3A8084CA3EF2DC6431F
                    CF542A15E3955271021D94918D500D03E73C2193D402E7D50FAB6B3D9D8E6D82
                    1B9B9FC1183733F8F8691D8D860FC1D9D6BE0B1025E79E3E59BCDA95CDA090CF
                    E3D7970A1817085A0C6BEFDF210818A8957EBC2FC1B3C587D701DC8A9D0D2BC1
                    33C4F41F3E8F1596C01C0CF00000000049454E44AE426082}
                  TabOrder = 1
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnExcluirPropostaClick
                end
                object btnAlterarProposta: TcxButton
                  Left = 243
                  Top = 3
                  Width = 120
                  Height = 30
                  Align = alLeft
                  Caption = 'Alterar [F7]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                    6100000020744558745469746C6500456469743B426172733B526962626F6E3B
                    5374616E646172643B3013C3DB0000028449444154785E5D515D48145114FEEE
                    CE9AA662FE942B1499246108D94B106588D24B461914843DD443500FF590D81F
                    F550D443692F86A1A084AB581AD90F124260A4596AB14A96B556AC6192FDA045
                    AEB3BBCE9DB9B77BE732BBEA99F9CEB9C39CEF3BDF9C219C731042B496CEB167
                    9AA6157170C89045BE53C758A286D177F4C0A69D826700801B2A5C42A4E85069
                    2E9CE08B12711EE07DFC6907004DD16202C4B254834119B823C2559297BA092C
                    66D9FD4B05603135832D602BBEE348C134B923B0D40175BE3B4A8AED80280191
                    2D93D9FDAF6E6C4744A70B05542B63311224513A23CA8D26EAE6BC3400482C3C
                    DB6F00A02E47C0A41694650E0680896AC933E1F699886ACCCF636EB419DD97B6
                    FC6A3ABEB10A4092E300865A22989CCA17FF46108648288C89170DC84D1B41CE
                    E17BF0B7579CBAFE3DE88E3A60A6691319531305D462B920EB3AC69FD7211583
                    C8D9530DFAB5067F3E04A045CC93D11D50CA94804CB610E0727184F520023DF5
                    58A5F9B07E5F0DC21FABF1A6B907C8F4E0CBCFC9A69880A5044489EE7D6EF61F
                    C67BEA904986B0E1602D667D573174A70FD64A0FDA6E0FB77AC782179C25C2B2
                    991CC9091A92E25D6086B47D0B19F435F2CA6B31DD7BD19E1C4E4E87D7FBB65D
                    90CF0198761C987A48EFBD7CB3BF880358E34900D7032808FA905F598FA9AE4A
                    8C3E194638291D775BDFDFEF98089F01F0BBDCB3CC74362D9D2C1748115821B0
                    2E6FEB91879D0DD7B83E39C8BB8E65F3F613F9BC6C75FC0300D902EE40DB2EEC
                    CF888314588497D5DB00606D4149C58F77034F794BD5797EA538979766C53F02
                    902310E76F2C81BFB1187B5335B8B12422212A0BF9F67924ABB0AC6F8646FE0E
                    249A531D33A1F96E697B778A464F57F6AA8100FE037C7D7091F11B3976000000
                    0049454E44AE426082}
                  TabOrder = 2
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnAlterarPropostaClick
                end
                object btnIncluirProposta: TcxButton
                  Left = 123
                  Top = 3
                  Width = 120
                  Height = 30
                  Align = alLeft
                  Caption = 'Incluir [F6]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                    610000001B744558745469746C65004164643B506C75733B426172733B526962
                    626F6E3B9506332F0000036349444154785E35927D6C535518C69F73EE6DEB64
                    63A3AEFB60A3A36E33B8C56581E0D8707E21CC1A43A2A22304FE3001512A86C4
                    E900132451FF503367420043B244364C483031465C248B4441C0980C45B4D065
                    CDBA4ECAE82AAC5DBBDE8FF3E1BD27F1397973DE9C3CBFF7233964226FC2D543
                    A53E0280443E3FD752525AB14323FA06685A3381E492F329C6ADF39954E2F8C9
                    C3DBA6018858DE940A9C2C5870C1D51BB6FAF61DBB327860F81A1BFE25297FB8
                    3127C7EFE4E5D5745E9EBB9991239766E481937FE4DE1818DB0DC0EB322EABBA
                    B63FD5EB7D6CCBBE6F1B83FE9E67BA82E084C0E4123697CAE0D109BC94805B0C
                    E7AFCC606A66EEECF75FBCBB753AFAEB2201A0BD3E7861B02914D8DBF34408A9
                    AC0D2181D3672E23319D81AB950D016CEBED824E809A722FC62E4CE17A343130
                    D4DF73507FB9FFAB551E9F6FCF93EB82B879BB088D52504A14FCC9CE4E95F79D
                    B80CD396284A8179C7D3DD1144F29FEC5BE1D73E1BA6BEB2C09BEDCD955A7CCE
                    44D1744C1687C9045C05EBFC686F0DAADCB08413D2098E89B4E1BC5779965687
                    5ED585D03ACBFDA548E7197EFA711C776EDFC5FF12200A7075F4E85975D7D4FA
                    F1F4A635A82C5F02A2956CD46D2EEB1D160B455BC19FEE5E0F4A885A45828071
                    81137D1B61DB0C1E5D43E4C8CF5858E4D0A1810BBA5CB76DEEBDB768C1E604AE
                    EA6B1F40D9121F0A265385BC0E5457530109404A8010E27805EEE60598CDA15B
                    8699C8E7CD4784EEC3F2BA00767C340A4AA9327E79300CE1505BDEFF0E9AA681
                    5082150DD5604CA26858282E1693D428E42F6666B3909068EF68C5E6171FC7E6
                    17BA611A260C93A9029C713CF7FC3A3C1BEE404B5B2398E0989FCBA190FD774C
                    CFA46243B11B4B77ADADF67BB236478E10500AA5D2121D5C48354D3A674108A1
                    56114C201E4BB1D9F86FA70880FB1EDD3E34B0A229B4E7E1350FC2E22E2011BF
                    16C3FCBD050557562DC3CA964608B8B4C4E49F4924A27F1F193F1DD9AF03B0FE
                    1AFDE03D113EDC6431B1A96575089212B4AD6D555F581280D902398343308EC9
                    EB49DC9A981A75E043000CA46D09005A49457059DB4BC78E77EDFCDAEAFDF892
                    DC3B1295EF7C13977D4E444E45E52BCE5BE7AE338555E10FDF0650EE32B30E4B
                    D24C0212A8F210EAAED3D01969BB3FD0BCDDE32BEB06D56AD5D09CCDDA66EE62
                    EED6EF43A9AB2331008603ABCEFF019D3AAD15CCD8D2E00000000049454E44AE
                    426082}
                  OptionsImage.ImageIndex = 0
                  TabOrder = 3
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnIncluirPropostaClick
                end
              end
            end
          end
          object pnlControleItens: TPanel
            Left = 2
            Top = 259
            Width = 1167
            Height = 36
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlControlesItens'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 1
            Padding.Top = 1
            Padding.Right = 1
            Padding.Bottom = 1
            ParentFont = False
            ShowCaption = False
            TabOrder = 4
            object btnVisualizarItem: TcxButton
              Left = 3
              Top = 3
              Width = 120
              Height = 30
              Align = alLeft
              Caption = 'Visualizar [F4]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000000B744558745469746C65005A6F6F6D3BCF09FEBC0000035A49444154
                785E7D936B4C1C7514C57F33BBB0BBBC7641046A2AD0D242B616ABB605D41462
                7996F8819268254693A6311AF41BA6180214A4055A959AC6588DB18FB0049342
                237DA821585B405AB1A948080F53A3B5B42C9447175876766699BF5308899F3C
                C9B92737B9E7E4DE0F1721C40A01D3C79F77EC38F54D5FFBD9B6FEFB67DB6F8A
                33E7FA27BF6AE9B950FB514B26100C486BF3D547DB015869720BF759BE7475D7
                B67D37A88EFE392516BD7E616045476E4F0AD7F9FEC0E1A6F39FEEC8C87500B2
                E1E1FDDA16D660FAA2F9DAE1CEEE31A16ACBE287BE7F44F5C95FC581DAABA2CA
                D04BBD7F0BEF922A5ABFFD4594D7B95A011B2095967F0D80FCC9C94BDBA31CF6
                83BBD236D2E41AA4F3C63D0AD2E229CE4B25608DA2A3D7CDF1D62172B2B6E270
                D85F2B39F0E11EC0E4F3F901904342EC155B926383AEDE9A60CAE3A766FF76E2
                9F70101F63E3796734492949B83D1A3FDD9CE099D44482ADF652204851140064
                1D9196B83E8A1F6F8DB3775722F37EC1AC6F9939839884618064E77A6E0C4FB2
                31218E40403C07981545E5C25BE9C89AA6AFB35ACD3C58505892830C73803925
                C0BCA61B5C263C44223A3204AFAA116C09C6AF6A9180E1D3305BACC88AE29F5A
                F269C6908D2BB73D8CCDAA3C547566D4004B0822224CE8928AC36165EEA11763
                F579004D0BA0EB3AF2C282B767E48F09763A63989D79C0A8C7CFC8829F2509C2
                C34D58424CDC754FB32DE9318686FFC2E75B1C00960D1845204FBAC74F5DECFC
                8DF4CD51C44698718FDFC32C544243C1A72A0C8EDE415AD6D8141B46C7C51E3C
                3313CD802684BE1220019637DEFDECF453290925050569FC7EDF38C3ED61DAD8
                22CE6E2525CEC106870D97EB32E18B6344DEF9BEFE83CBC34781C573FB5FD065
                40FDB9ABB9B4EFFAC089A6136D3AD3D3BCEC5CC77BBB9DE427C7B078779C63C7
                CE10ED1DA2B67433D9D9CF561CC9771E04425F39DD27AFFD810C583372DECECB
                2EAAE8CA2D3EA4E4141F12D945556A6661D9B56D19FB4A2AB3363474D7BF2AC4
                40A3B85EBF5754BF94DC08D8FFFB4C1260066C4038605F2561800588284B7FB2
                BEABB25088DE32D1539927EAF2B71E917617D5201020745851C12A044820B1DA
                5FE9689081B0779E8EAB28CCDA549E9F9380CB35E6E5FFD0F2FA4E1A3213A87B
                319E9A8CF8B55323DE4C7EBCEE78EE16AD714F6ACBBF059CA12764F2DBD90000
                000049454E44AE426082}
              TabOrder = 0
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnVisualizarItemClick
            end
            object btnExcluirItem: TcxButton
              Left = 363
              Top = 3
              Width = 120
              Height = 30
              Align = alLeft
              Caption = 'Excluir [F10]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000001974455874536F6674776172650041646F626520496D616765526561
                647971C9653C0000000C744558745469746C650054726173683B649A356D0000
                024249444154785E75924F6BD44018C69FD9CC36E976975D28A52DDA562DB1C5
                2FE021C52FE04128C52A28BD7810912E5814113D78F0E4A907BD0852C4434FF5
                50B4071145DB83081E2C45BBBBAD8AF51F8B6CDBD5CD6EE69F99A181B0A40F09
                79923CEFF07BDF19AA94429BC8D9A96B6FFA7ABB3DC7B10128B45A0C3F7E5657
                E61FDD1D439B28122484F06AB5DDD9B907776E025053176EDC9652CE2041D475
                5D63CAE532C6CF14970921DED0E14184CFE2E973578A1A7060E8204252FD5FE3
                AE2CCCCF8EE9BA38013935397DFFD8E8B037E21E427F5F0F0AF91CD21D142CE0
                A8FFFD87ED9D3A46DD419437BE7961F61E80CB9A8EEA62002925E5C542EF01EC
                0629A4EB01489AC39104CD264775BB893FB526FC264177FF004AA5CD4B00A601
                C888C0924262F9C54B8D0E4A2DA42905491128A9C03807E7C2B4111BBA151118
                ADAF3ECF1F3F31BE3331711241AB85ADEFBF313A321C12F82855BEE2A87B04BE
                DFC0D2D22BBC7DBD5068DF05012050522293C982520A100BD95C0E969582440A
                99AE2C0801A410D0598D1F23302F4C2A820EDB41486E2663DBB62E306D394E67
                E83974265A2022507BDB2826CFCF98FE95A4900A86C40A6F2194FEAE7D442012
                0F92101C003197E01ACA583D40E3A24C5C541FA04882F3A8084CA3EF2DC6431F
                CF542A15E3955271021D94918D500D03E73C2193D402E7D50FAB6B3D9D8E6D82
                1B9B9FC1183733F8F8691D8D860FC1D9D6BE0B1025E79E3E59BCDA95CDA090CF
                E3D7970A1817085A0C6BEFDF210818A8957EBC2FC1B3C587D701DC8A9D0D2BC1
                33C4F41F3E8F1596C01C0CF00000000049454E44AE426082}
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnExcluirItemClick
            end
            object btnAlterarItem: TcxButton
              Left = 243
              Top = 3
              Width = 120
              Height = 30
              Align = alLeft
              Caption = 'Alterar [F3]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                6100000020744558745469746C6500456469743B426172733B526962626F6E3B
                5374616E646172643B3013C3DB0000028449444154785E5D515D48145114FEEE
                CE9AA662FE942B1499246108D94B106588D24B461914843DD443500FF590D81F
                F550D443692F86A1A084AB581AD90F124260A4596AB14A96B556AC6192FDA045
                AEB3BBCE9DB9B77BE732BBEA99F9CEB9C39CEF3BDF9C219C731042B496CEB167
                9AA6157170C89045BE53C758A286D177F4C0A69D826700801B2A5C42A4E85069
                2E9CE08B12711EE07DFC6907004DD16202C4B254834119B823C2559297BA092C
                66D9FD4B05603135832D602BBEE348C134B923B0D40175BE3B4A8AED80280191
                2D93D9FDAF6E6C4744A70B05542B63311224513A23CA8D26EAE6BC3400482C3C
                DB6F00A02E47C0A41694650E0680896AC933E1F699886ACCCF636EB419DD97B6
                FC6A3ABEB10A4092E300865A22989CCA17FF46108648288C89170DC84D1B41CE
                E17BF0B7579CBAFE3DE88E3A60A6691319531305D462B920EB3AC69FD7211583
                C8D9530DFAB5067F3E04A045CC93D11D50CA94804CB610E0727184F520023DF5
                58A5F9B07E5F0DC21FABF1A6B907C8F4E0CBCFC9A69880A5044489EE7D6EF61F
                C67BEA904986B0E1602D667D573174A70FD64A0FDA6E0FB77AC782179C25C2B2
                991CC9091A92E25D6086B47D0B19F435F2CA6B31DD7BD19E1C4E4E87D7FBB65D
                90CF0198761C987A48EFBD7CB3BF880358E34900D7032808FA905F598FA9AE4A
                8C3E194638291D775BDFDFEF98089F01F0BBDCB3CC74362D9D2C1748115821B0
                2E6FEB91879D0DD7B83E39C8BB8E65F3F613F9BC6C75FC0300D902EE40DB2EEC
                CF888314588497D5DB00606D4149C58F77034F794BD5797EA538979766C53F02
                902310E76F2C81BFB1187B5335B8B12422212A0BF9F67924ABB0AC6F8646FE0E
                249A531D33A1F96E697B778A464F57F6AA8100FE037C7D7091F11B3976000000
                0049454E44AE426082}
              TabOrder = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnAlterarItemClick
            end
            object btnIncluirItem: TcxButton
              Left = 123
              Top = 3
              Width = 120
              Height = 30
              Align = alLeft
              Caption = 'Incluir [F2]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000001B744558745469746C65004164643B506C75733B426172733B526962
                626F6E3B9506332F0000036349444154785E35927D6C535518C69F73EE6DEB64
                63A3AEFB60A3A36E33B8C56581E0D8707E21CC1A43A2A22304FE3001512A86C4
                E900132451FF503367420043B244364C483031465C248B4441C0980C45B4D065
                CDBA4ECAE82AAC5DBBDE8FF3E1BD27F1397973DE9C3CBFF7233964226FC2D543
                A53E0280443E3FD752525AB14323FA06685A3381E492F329C6ADF39954E2F8C9
                C3DBA6018858DE940A9C2C5870C1D51BB6FAF61DBB327860F81A1BFE25297FB8
                3127C7EFE4E5D5745E9EBB9991239766E481937FE4DE1818DB0DC0EB322EABBA
                B63FD5EB7D6CCBBE6F1B83FE9E67BA82E084C0E4123697CAE0D109BC94805B0C
                E7AFCC606A66EEECF75FBCBB753AFAEB2201A0BD3E7861B02914D8DBF34408A9
                AC0D2181D3672E23319D81AB950D016CEBED824E809A722FC62E4CE17A343130
                D4DF73507FB9FFAB551E9F6FCF93EB82B879BB088D52504A14FCC9CE4E95F79D
                B80CD396284A8179C7D3DD1144F29FEC5BE1D73E1BA6BEB2C09BEDCD955A7CCE
                44D1744C1687C9045C05EBFC686F0DAADCB08413D2098E89B4E1BC5779965687
                5ED585D03ACBFDA548E7197EFA711C776EDFC5FF12200A7075F4E85975D7D4FA
                F1F4A635A82C5F02A2956CD46D2EEB1D160B455BC19FEE5E0F4A885A45828071
                81137D1B61DB0C1E5D43E4C8CF5858E4D0A1810BBA5CB76DEEBDB768C1E604AE
                EA6B1F40D9121F0A265385BC0E5457530109404A8010E27805EEE60598CDA15B
                8699C8E7CD4784EEC3F2BA00767C340A4AA9327E79300CE1505BDEFF0E9AA681
                5082150DD5604CA26858282E1693D428E42F6666B3909068EF68C5E6171FC7E6
                17BA611A260C93A9029C713CF7FC3A3C1BEE404B5B2398E0989FCBA190FD774C
                CFA46243B11B4B77ADADF67BB236478E10500AA5D2121D5C48354D3A674108A1
                56114C201E4BB1D9F86FA70880FB1EDD3E34B0A229B4E7E1350FC2E22E2011BF
                16C3FCBD050557562DC3CA964608B8B4C4E49F4924A27F1F193F1DD9AF03B0FE
                1AFDE03D113EDC6431B1A96575089212B4AD6D555F581280D902398343308EC9
                EB49DC9A981A75E043000CA46D09005A49457059DB4BC78E77EDFCDAEAFDF892
                DC3B1295EF7C13977D4E444E45E52BCE5BE7AE338555E10FDF0650EE32B30E4B
                D24C0212A8F210EAAED3D01969BB3FD0BCDDE32BEB06D56AD5D09CCDDA66EE62
                EED6EF43A9AB2331008603ABCEFF019D3AAD15CCD8D2E00000000049454E44AE
                426082}
              OptionsImage.ImageIndex = 0
              TabOrder = 3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnIncluirItemClick
            end
            object btnImportar: TcxButton
              Left = 483
              Top = 3
              Width = 120
              Height = 30
              Align = alLeft
              Caption = 'Importar [F1]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000001974455874536F6674776172650041646F626520496D616765526561
                647971C9653C00000011744558745469746C6500446F776E3B4172726F773BBD
                FC82580000021E49444154785E6591316814411885BF99DDBD530435510B0BC3
                555E95144A8C46F48AEBA2A43016F65A182CB4104CAF9D8D6550B4B2B4508895
                0A625288A26050E4AC0425C110C9C588DEEDEECCEFF90FC31679ECEE3FF398FF
                EDFBE799B987CB2F8DB52D2F20FA0A4E40BCE009A4F75AF08272225016F9E2FD
                2B13EDF47F73FBD821D0C328C4104E0736D05E79A50B272C2C7E3D0524A90079
                E1F8F0FD37C1016050886EA23691A4797057DC9B543C7CFAB2C6FAAF1C412058
                0551ABCA89AE4DA840BFBB151549F76EAC327BAEC5DFBE0BA43188F794AED406
                630C6992626CB405F52CE1F6FCB3E0C0791F6C63102318449BEF2C7488B83AD5
                24AB6720AA1FEEC27B6DB2DEABADF0B79884F3ACAC6C70E6EC513A9D55BC4477
                5552DE4910709A110A2F425114F4F2FEA03ADEAD09CE09BD5E9FBC9F23311901
                ED03AC739A2C106C3D78FA911BF7DE52964ED3C952CBF5F937DC7DB23CE04A84
                00EF258EE0ABAC314C4F8ED0FDB1CEE1F649F24268B627D95AFFC9F956036B6D
                8CB7BA03E784A860AC65FFF01E2E4D8FF2FAF10B7AA51FD4E7CCCE8C313CB41B
                6393102FA61A411D082132046B138E1F69307AC0F079E93DE32375C6C71A2469
                169A0540AA1182928041950D50ABD5B97CE10443DD6F5C9C99A056DF01860815
                F11204527141354BACE61B3E967D83516E5D9B22491275054284203111493737
                375FCDDD7C745A88EA02FA5491C5855021EFFF59020A03EC0432C0B21DC1F876
                085000BD7F8CA0608FE53C7C9B0000000049454E44AE426082}
              TabOrder = 4
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnImportarClick
            end
            object acttb1: TActionToolBar
              Left = 603
              Top = 3
              Width = 561
              Height = 30
              ActionManager = ActionManager1
              Align = alClient
              Caption = 'acttb1'
              Color = clMenuBar
              ColorMap.DisabledFontColor = 10461087
              ColorMap.HighlightColor = clWhite
              ColorMap.BtnSelectedFont = clBlack
              ColorMap.UnusedColor = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              Spacing = 0
            end
          end
        end
      end
      object tsFornecedor: TTabSheet
        Caption = 'Fornecedores'
        ImageIndex = 5
        object Panel6: TPanel
          Left = 0
          Top = 0
          Width = 1171
          Height = 542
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
          ExplicitWidth = 1167
          ExplicitHeight = 541
          object Panel9: TPanel
            Tag = 50
            Left = 2
            Top = 2
            Width = 1167
            Height = 31
            Align = alTop
            Alignment = taLeftJustify
            BevelInner = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 15
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 1163
            object Label4: TLabel
              Left = 361
              Top = 5
              Width = 117
              Height = 21
              Align = alLeft
              Caption = '      Visualizando:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 16
            end
            object Label5: TLabel
              Left = 589
              Top = 5
              Width = 5
              Height = 21
              Align = alLeft
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ExplicitHeight = 19
            end
            object Label9: TLabel
              Left = 17
              Top = 5
              Width = 118
              Height = 21
              Align = alLeft
              Caption = 'Pesquisa R'#225'dida:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 16
            end
            object cxDBTextEdit4: TcxDBTextEdit
              Left = 478
              Top = 5
              Margins.Left = 1
              Margins.Top = 1
              Margins.Right = 1
              Margins.Bottom = 1
              Align = alLeft
              DataBinding.DataField = 'COTF_FORNECEDOR'
              DataBinding.DataSource = DMCotacao.dsLISTA_COTACAO_FORNECEDOR
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 111
            end
            object cxDBTextEdit5: TcxDBTextEdit
              Left = 594
              Top = 5
              Margins.Left = 0
              Margins.Top = 1
              Margins.Right = 0
              Margins.Bottom = 1
              Align = alClient
              DataBinding.DataField = 'PES_RSOCIAL_NOME'
              DataBinding.DataSource = DMCotacao.dsLISTA_COTACAO_FORNECEDOR
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              ExplicitWidth = 564
              Width = 568
            end
            object edtPesquisarForn: TcxTextEdit
              Left = 135
              Top = 5
              Align = alLeft
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.LookupItemsSorted = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.HotTrack = False
              Style.IsFontAssigned = True
              TabOrder = 0
              TextHint = 'Digite valor para pesquisar (Ctrl + P)'
              Width = 226
            end
          end
          object cxgrdCotacaoFornecedores: TcxGrid
            Left = 2
            Top = 33
            Width = 1167
            Height = 471
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 1163
            ExplicitHeight = 470
            object cxgrdbtblvwCotacaoFornecedores: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              OnFocusedRecordChanged = cxgrdbtblvwFornecedoresFocusedRecordChanged
              DataController.DataSource = DMCotacao.dsLISTA_COTACAO_FORNECEDOR
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'COTI_ID'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'COTI_VALOR_TOTAL_ATUAL'
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.MultiSelect = True
              OptionsSelection.CheckBoxPosition = cbpIndicator
              OptionsSelection.CheckBoxVisibility = [cbvDataRow, cbvGroupRow, cbvColumnHeader]
              OptionsSelection.ShowCheckBoxesDynamically = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbtblvwCotacaoFornecedoresCOTF_ID: TcxGridDBColumn
                DataBinding.FieldName = 'COTF_ID'
                Visible = False
              end
              object cxgrdbtblvwCotacaoFornecedoresCOTF_FORNECEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'COTF_FORNECEDOR'
              end
              object cxgrdbtblvwCotacaoFornecedoresPES_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'PES_RSOCIAL_NOME'
                Width = 272
              end
              object cxgrdbtblvwCotacaoFornecedoresPES_FANTASIA_APELIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PES_FANTASIA_APELIDO'
                Visible = False
                Width = 252
              end
              object cxgrdbtblvwCotacaoFornecedoresCOTF_EMAIL: TcxGridDBColumn
                DataBinding.FieldName = 'COTF_EMAIL'
                Width = 306
              end
              object cxgrdbtblvwCotacaoFornecedoresCOTF_EMAIL_ENVIADO: TcxGridDBColumn
                DataBinding.FieldName = 'COTF_EMAIL_ENVIADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 88
              end
              object cxgrdbtblvwCotacaoFornecedoresCOTF_TELEFONE: TcxGridDBColumn
                DataBinding.FieldName = 'COTF_TELEFONE'
              end
              object cxgrdbtblvwCotacaoFornecedoresCOTF_WHATS_APP: TcxGridDBColumn
                DataBinding.FieldName = 'COTF_WHATS_APP'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 97
              end
              object cxgrdbtblvwCotacaoFornecedoresCOTF_CAMINHO_PROPOSTA: TcxGridDBColumn
                DataBinding.FieldName = 'COTF_CAMINHO_PROPOSTA'
                Width = 178
              end
              object cxgrdbtblvwCotacaoFornecedoresCOTF_CAMINHO_PLANILHA: TcxGridDBColumn
                DataBinding.FieldName = 'COTF_CAMINHO_PLANILHA'
                Width = 173
              end
              object cxgrdbtblvwCotacaoFornecedoresCOTF_RESPONSAVEL: TcxGridDBColumn
                DataBinding.FieldName = 'COTF_RESPONSAVEL'
                Width = 192
              end
              object cxgrdbtblvwCotacaoFornecedoresCOTF_PRAZO_PAGTO: TcxGridDBColumn
                DataBinding.FieldName = 'COTF_PRAZO_PAGTO'
                Width = 105
              end
              object cxgrdbtblvwCotacaoFornecedoresCOTF_DIAS_ENTREGA: TcxGridDBColumn
                DataBinding.FieldName = 'COTF_DIAS_ENTREGA'
                Width = 107
              end
            end
            object cxGridLevel4: TcxGridLevel
              GridView = cxgrdbtblvwCotacaoFornecedores
            end
          end
          object Panel10: TPanel
            Left = 2
            Top = 504
            Width = 1167
            Height = 36
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlControlesItens'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 1
            Padding.Top = 1
            Padding.Right = 1
            Padding.Bottom = 1
            ParentFont = False
            ShowCaption = False
            TabOrder = 2
            ExplicitTop = 503
            ExplicitWidth = 1163
            object btnGerar: TcxButton
              Left = 251
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Gerar [F5]'
              DropDownMenu = pmExcel
              Kind = cxbkDropDownButton
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000001F744558745469746C65004578706F72743B58736C743B4578706F72
                74546F58736C743B13D67B9B000001F649444154785E8593BF6E134110C6BF39
                1CA0404282868E07A046E048C84854202544A60D20022555CE261D0552003BA9
                5324B1808ACAC6E10122A1C4162F410D8248E18F80F87237C3ECDC8E74920BD6
                77FE8DB5F37DB3EBD9251101E900507DE19C8E0DA2C84547CD133A5B1F77134A
                1A361B3E52AA58EC1B12284A10F2FC68EFE9E3EB37001CBB4102A146FAE8B2FB
                C383E99FC0EAC6F89AE244D5807261134EB222C05600A39B90E94F9F24143997
                4501B801152A54A2080217C7BFC4BC49A231212F2C97AA06EA5A9844A2811059
                2C65AAC766D6B87211AB5EF9D4F3077D65139610ABBB90A3997069CC45499091
                048324887FB636ADCC8F74CB4A1CB6B65D8C27F5391CA43D1CB47A1024F8DA7A
                6D865FD2574A69D6AC2E07476F550266C4AD08DAB3F338DF5D321158C26354B1
                691212C28BF10EBEA7DB46963C6EA54CEA8C76F04D5714F2048CF5D1109FDB6F
                B03E1EDAAA93E0B2529FC7D9B525AC5C9D03845C6CECECBF4377F45E97DCB3B9
                E5D9DBB8D0BD87E5FA82CDD71013513E251961CF2A1EA2AD892C82B550D18D41
                9100CD3C5BEC43A8E9158D16B209C0DE7F73F69E228E815FA633F7D3FEAFCD97
                0B9864EC77C1FB1E638E04F6C69F70E7D6A573AA3DF48394677FFF7C78D81E34
                5880241E9C101359972AA753904D7EEF03C8AA27317BBB71F7A672E6FF57DAAC
                8E95474AFC03299E64332F8635120000000049454E44AE426082}
              TabOrder = 0
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnGerarClick
            end
            object btnEnviar: TcxButton
              Left = 375
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Enviar [F6]'
              DropDownMenu = pmEnviar
              Kind = cxbkOfficeDropDown
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                6100000013744558745469746C650050656F706C653B41737369676E7E588924
                0000027249444154785EA5935F48536F18C7BFEFD9A64B19982169235C61C5B6
                0867A5177561461A59DE08691AA49915D585FDE7F71383157453449141491AD2
                FF8BFEDC1456462766658A49894235AD70C9B481ADB9CECED939EF139333032F
                ECC20F7C78DEF7E5E1E181F779181161361831038CB1C930E55F080027220898
                19F670BF73A378DC257AFE5F39DC7E245BBA55637FE52E5A5806C000E09F0584
                A8CC9BE72E5BB396A7DA33E6BB0A4DE98B1D79D0D012EFDEA8B719277E213D1A
                C6C623290943C38C43C09B8EC748B124202CA99A5E401676B5BA101340EC1CAD
                6ECEBE925BB620592F46A341AD8B8C16141DF80FD5C7F64283094199B701E06F
                EB6D10AEEEE88D6900608A2AAA61B3ABA4D6519026161E5E94090037FB435550
                6585222108AA0406953FF206DD00144D23A0B2D121565C72D2B6463B955FB4D3
                40A0899E0C3450CDE5D581C2A3B60D00325A0E6EF1F6DC68A09767CAC9BDC936
                147B73E7A7A1BDCE0A567A76095DD87D1E93806364A20B43811EA427ADC07DB1
                53F57DF49DDB6E5E5A363E3E9129CB11401AF1767B83C5D73A435F0068ACF8A4
                8D4EECAC40FFE80B10F1292392008FF88B72CC4EAA742D17E8471F881138CCE8
                113DD19F41E9EE60403DCDF20F653C67062A00070884ADA5F3E01F53E0791AE6
                FB722B85829C5C309F079AFF036230632258720ABE7ABFA3F375DF67062051FF
                92E4BC3DA9A325EB1CB87EA7B7FFD4FA5AE7AA2C2B944F6DE0137E58924C8811
                0A2B503582A43274747F8331A7CA221341EE6D0D21F25B465353D73DFF3BB54E
                75FAEA1F3CBB6D53A5B09588CF1118B28880A846839C23A268DCA76878CFA6ED
                85190007A0C40749974D9B5AD2F3B4596FA38059F20796322409260DF0DF0000
                000049454E44AE426082}
              OptionsImage.ImageIndex = 28
              OptionsImage.Images = DMBase.ilControles
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object btnIncluirFornecedores: TcxButton
              Left = 3
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Incluir [F2]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000001B744558745469746C65004164643B506C75733B426172733B526962
                626F6E3B9506332F0000036349444154785E35927D6C535518C69F73EE6DEB64
                63A3AEFB60A3A36E33B8C56581E0D8707E21CC1A43A2A22304FE3001512A86C4
                E900132451FF503367420043B244364C483031465C248B4441C0980C45B4D065
                CDBA4ECAE82AAC5DBBDE8FF3E1BD27F1397973DE9C3CBFF7233964226FC2D543
                A53E0280443E3FD752525AB14323FA06685A3381E492F329C6ADF39954E2F8C9
                C3DBA6018858DE940A9C2C5870C1D51BB6FAF61DBB327860F81A1BFE25297FB8
                3127C7EFE4E5D5745E9EBB9991239766E481937FE4DE1818DB0DC0EB322EABBA
                B63FD5EB7D6CCBBE6F1B83FE9E67BA82E084C0E4123697CAE0D109BC94805B0C
                E7AFCC606A66EEECF75FBCBB753AFAEB2201A0BD3E7861B02914D8DBF34408A9
                AC0D2181D3672E23319D81AB950D016CEBED824E809A722FC62E4CE17A343130
                D4DF73507FB9FFAB551E9F6FCF93EB82B879BB088D52504A14FCC9CE4E95F79D
                B80CD396284A8179C7D3DD1144F29FEC5BE1D73E1BA6BEB2C09BEDCD955A7CCE
                44D1744C1687C9045C05EBFC686F0DAADCB08413D2098E89B4E1BC5779965687
                5ED585D03ACBFDA548E7197EFA711C776EDFC5FF12200A7075F4E85975D7D4FA
                F1F4A635A82C5F02A2956CD46D2EEB1D160B455BC19FEE5E0F4A885A45828071
                81137D1B61DB0C1E5D43E4C8CF5858E4D0A1810BBA5CB76DEEBDB768C1E604AE
                EA6B1F40D9121F0A265385BC0E5457530109404A8010E27805EEE60598CDA15B
                8699C8E7CD4784EEC3F2BA00767C340A4AA9327E79300CE1505BDEFF0E9AA681
                5082150DD5604CA26858282E1693D428E42F6666B3909068EF68C5E6171FC7E6
                17BA611A260C93A9029C713CF7FC3A3C1BEE404B5B2398E0989FCBA190FD774C
                CFA46243B11B4B77ADADF67BB236478E10500AA5D2121D5C48354D3A674108A1
                56114C201E4BB1D9F86FA70880FB1EDD3E34B0A229B4E7E1350FC2E22E2011BF
                16C3FCBD050557562DC3CA964608B8B4C4E49F4924A27F1F193F1DD9AF03B0FE
                1AFDE03D113EDC6431B1A96575089212B4AD6D555F581280D902398343308EC9
                EB49DC9A981A75E043000CA46D09005A49457059DB4BC78E77EDFCDAEAFDF892
                DC3B1295EF7C13977D4E444E45E52BCE5BE7AE338555E10FDF0650EE32B30E4B
                D24C0212A8F210EAAED3D01969BB3FD0BCDDE32BEB06D56AD5D09CCDDA66EE62
                EED6EF43A9AB2331008603ABCEFF019D3AAD15CCD8D2E00000000049454E44AE
                426082}
              OptionsImage.ImageIndex = 0
              TabOrder = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnIncluirFornecedoresClick
            end
            object btnExcluirFornecedores: TcxButton
              Left = 127
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Excluir [F10]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000001974455874536F6674776172650041646F626520496D616765526561
                647971C9653C0000000C744558745469746C650054726173683B649A356D0000
                024249444154785E75924F6BD44018C69FD9CC36E976975D28A52DDA562DB1C5
                2FE021C52FE04128C52A28BD7810912E5814113D78F0E4A907BD0852C4434FF5
                50B4071145DB83081E2C45BBBBAD8AF51F8B6CDBD5CD6EE69F99A181B0A40F09
                79923CEFF07BDF19AA94429BC8D9A96B6FFA7ABB3DC7B10128B45A0C3F7E5657
                E61FDD1D439B28122484F06AB5DDD9B907776E025053176EDC9652CE2041D475
                5D63CAE532C6CF14970921DED0E14184CFE2E973578A1A7060E8204252FD5FE3
                AE2CCCCF8EE9BA38013935397DFFD8E8B037E21E427F5F0F0AF91CD21D142CE0
                A8FFFD87ED9D3A46DD419437BE7961F61E80CB9A8EEA62002925E5C542EF01EC
                0629A4EB01489AC39104CD264775BB893FB526FC264177FF004AA5CD4B00A601
                C888C0924262F9C54B8D0E4A2DA42905491128A9C03807E7C2B4111BBA151118
                ADAF3ECF1F3F31BE3331711241AB85ADEFBF313A321C12F82855BEE2A87B04BE
                DFC0D2D22BBC7DBD5068DF05012050522293C982520A100BD95C0E969582440A
                99AE2C0801A410D0598D1F23302F4C2A820EDB41486E2663DBB62E306D394E67
                E83974265A2022507BDB2826CFCF98FE95A4900A86C40A6F2194FEAE7D442012
                0F92101C003197E01ACA583D40E3A24C5C541FA04882F3A8084CA3EF2DC6431F
                CF542A15E3955271021D94918D500D03E73C2193D402E7D50FAB6B3D9D8E6D82
                1B9B9FC1183733F8F8691D8D860FC1D9D6BE0B1025E79E3E59BCDA95CDA090CF
                E3D7970A1817085A0C6BEFDF210818A8957EBC2FC1B3C587D701DC8A9D0D2BC1
                33C4F41F3E8F1596C01C0CF00000000049454E44AE426082}
              TabOrder = 3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnExcluirFornecedoresClick
            end
          end
        end
      end
      object tsPropostas: TTabSheet
        Caption = 'Propostas'
        ImageIndex = 3
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 1171
          Height = 542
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
          object Panel2: TPanel
            Tag = 50
            Left = 2
            Top = 2
            Width = 1167
            Height = 31
            Align = alTop
            Alignment = taLeftJustify
            BevelInner = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 15
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            object Label6: TLabel
              Left = 361
              Top = 5
              Width = 117
              Height = 16
              Align = alLeft
              Caption = '      Visualizando:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
            end
            object Label7: TLabel
              Left = 589
              Top = 5
              Width = 5
              Height = 19
              Align = alLeft
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label8: TLabel
              Left = 17
              Top = 5
              Width = 118
              Height = 16
              Align = alLeft
              Caption = 'Pesquisa R'#225'dida:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
            end
            object cxDBTextEdit2: TcxDBTextEdit
              Left = 478
              Top = 5
              Margins.Left = 1
              Margins.Top = 1
              Margins.Right = 1
              Margins.Bottom = 1
              Align = alLeft
              DataBinding.DataField = 'COTP_FORNECEDOR'
              DataBinding.DataSource = DMCotacao.dsLISTA_FORNECEDORES
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 111
            end
            object dbedtNOME: TcxDBTextEdit
              Left = 594
              Top = 5
              Margins.Left = 0
              Margins.Top = 1
              Margins.Right = 0
              Margins.Bottom = 1
              Align = alClient
              DataBinding.DataField = 'NOME'
              DataBinding.DataSource = DMCotacao.dsLISTA_FORNECEDORES
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 568
            end
            object edtPesquisarPropostas: TcxTextEdit
              Left = 135
              Top = 5
              Align = alLeft
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.LookupItemsSorted = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.HotTrack = False
              Style.IsFontAssigned = True
              TabOrder = 0
              TextHint = 'Digite valor para pesquisar (Ctrl + P)'
              Width = 226
            end
          end
          object cxgrdFornecedores: TcxGrid
            Left = 2
            Top = 33
            Width = 1167
            Height = 186
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdbtblvwFornecedores: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              OnFocusedRecordChanged = cxgrdbtblvwFornecedoresFocusedRecordChanged
              DataController.DataSource = DMCotacao.dsLISTA_FORNECEDORES
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'COTI_ID'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'COTI_VALOR_TOTAL_ATUAL'
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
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
              object cxgrdbtblvwFornecedoresCOTP_FORNECEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'COTP_FORNECEDOR'
                Width = 80
              end
              object cxgrdbtblvwFornecedoresNOME: TcxGridDBColumn
                DataBinding.FieldName = 'NOME'
              end
              object cxgrdbtblvwFornecedoresQTDE: TcxGridDBColumn
                DataBinding.FieldName = 'QTDE'
                Width = 107
              end
              object cxgrdbtblvwFornecedoresQTDE_VENCEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'QTDE_VENCEDOR'
                Width = 103
              end
              object cxgrdbtblvwFornecedoresVALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'VALOR_TOTAL'
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = cxgrdbtblvwFornecedores
            end
          end
          object Panel5: TPanel
            Left = 2
            Top = 219
            Width = 1167
            Height = 36
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlControlesItens'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 1
            Padding.Top = 1
            Padding.Right = 1
            Padding.Bottom = 1
            ParentFont = False
            ShowCaption = False
            TabOrder = 2
            object btnImportarPropostas: TcxButton
              Left = 3
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Importar [F1]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000001974455874536F6674776172650041646F626520496D616765526561
                647971C9653C00000011744558745469746C6500446F776E3B4172726F773BBD
                FC82580000021E49444154785E6591316814411885BF99DDBD530435510B0BC3
                555E95144A8C46F48AEBA2A43016F65A182CB4104CAF9D8D6550B4B2B4508895
                0A625288A26050E4AC0425C110C9C588DEEDEECCEFF90FC31679ECEE3FF398FF
                EDFBE799B987CB2F8DB52D2F20FA0A4E40BCE009A4F75AF08272225016F9E2FD
                2B13EDF47F73FBD821D0C328C4104E0736D05E79A50B272C2C7E3D0524A90079
                E1F8F0FD37C1016050886EA23691A4797057DC9B543C7CFAB2C6FAAF1C412058
                0551ABCA89AE4DA840BFBB151549F76EAC327BAEC5DFBE0BA43188F794AED406
                630C6992626CB405F52CE1F6FCB3E0C0791F6C63102318449BEF2C7488B83AD5
                24AB6720AA1FEEC27B6DB2DEABADF0B79884F3ACAC6C70E6EC513A9D55BC4477
                5552DE4910709A110A2F425114F4F2FEA03ADEAD09CE09BD5E9FBC9F23311901
                ED03AC739A2C106C3D78FA911BF7DE52964ED3C952CBF5F937DC7DB23CE04A84
                00EF258EE0ABAC314C4F8ED0FDB1CEE1F649F24268B627D95AFFC9F956036B6D
                8CB7BA03E784A860AC65FFF01E2E4D8FF2FAF10B7AA51FD4E7CCCE8C313CB41B
                6393102FA61A411D082132046B138E1F69307AC0F079E93DE32375C6C71A2469
                169A0540AA1182928041950D50ABD5B97CE10443DD6F5C9C99A056DF01860815
                F11204527141354BACE61B3E967D83516E5D9B22491275054284203111493737
                375FCDDD7C745A88EA02FA5491C5855021EFFF59020A03EC0432C0B21DC1F876
                085000BD7F8CA0608FE53C7C9B0000000049454E44AE426082}
              OptionsImage.ImageIndex = 73
              OptionsImage.Images = DMBase.ilControles
              TabOrder = 0
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnImportarPropostasClick
            end
            object btnVencedores: TcxButton
              Left = 127
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Vencedores [F7]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000001B744558745469746C65004C696E654E756D626572696E673B4E756D
                6265723B4A0DA4B6000001B349444154785E6D52314E2B410C9D412B10452E10
                2A4A6E80204222542812ED2F52435A9A888E068AFC7F02940350FD8603201A44
                8AB4343474DBD104918490B5CDF37867962478653DAF67FCFCECDD4C445C34EF
                BDEBDDBDDE236C862CCE5800CC40C1AB778C58344FF270DDDE39CADCAA352F4E
                B69DFCCCC862F8356777F5FFE51061B64CE045CA4B85385327E19D4B1208709F
                737264892C1BB45A7562CE99C52B011B432A56609B26E585258C025BCBE644B9
                082321A6C0D0194F85204E3189A4FB1913F902A7BAA8A8401FC56E7F60856C9D
                D5FF75F6C338C4921488CA21A35C47415AD6DFD3DDA402F984EA446C0A8A823C
                E19A290001B1498D9F501FF17117A68E104705DA19EECACE9B8A88AA6246AC18
                F2208A0AE2120B2A74EE7AC192871D502915DEBD795A50A354BD4EC3914B041E
                045C27E11CE75B9AB003EBD83BDB2B772091046E23481A01C541B629A8A56555
                9DAB4506B4D1884A823FC3A177A5B5BDAF1171EACAEA36B71556FB49FFC1CAAF
                AC138CA7E4C63302415CA22101112672B5658262F2317ABCBC7D6E84EECC5628
                8AFAAEDD3928988CDE8628982D13CCFAE707C7C00D9D0FEE7F75B329FCFD1BF6
                29C0270D409B730000000049454E44AE426082}
              OptionsImage.ImageIndex = 68
              OptionsImage.Images = DMBase.ilControles
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnVencedoresClick
            end
            object btnFinalizar: TcxButton
              Left = 251
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Finalizar [F8]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000000B744558745469746C6500536176653BF9E8F9090000020349444154
                785E7D52316B145110FEDEE6EE9A03EF2E57284A6C6DAC42C0262185829D0A36
                16820AFE010BADC47F60AB2022585A588875B01041822158D858081204956872
                DC5DD6DD3733CF99D93DD713CCC0F7BEF776E7FB66E6ED0654912982633EFCFC
                9F67A2603B2CAC9DBFB2810CEB4B274EE1E4D271B0303832A24450A94C113112
                2846ECED8F301A7DB59CD76F379E9F6D9901425A5F3DB38C4F9FC7B87BE70690
                60E1E49C80BC886049B87EF33656964F6373EBFD1A8096190466017352B0ABA6
                BF22C4D5C9C5972E5CD632010F1F3F0553C4CECE17088B8F9ED99292B898884C
                EFE2548B270711D942867E7F114717BB9E0308582A83962D2C6EE0EE2925EFA6
                245671899205ED561B9D4EA77EC7CA6D887063904CCCE29735C923BEEF4F91C4
                A771DC7FF008C7865DEF88896B23FA6310BC03226FEFEAB55B9A203E63823143
                5490445C3883D05F23F8FCC228F26F180C06B3CB730059BD57866F20229EDF18
                D42358BC78F60487C5EAB98B5A6408E63903B1F6BD358B9FE302F06D729610BC
                B2AE20B63CF9D780602072579FB9F98B6082E6DF8D044932FF156CA648EC89F7
                5E7E844802299851B3C26667F30BCAF31D043B3091DFC3917E0F5C895C1C4D3C
                03E095C79303A4CA20984111CBFCDDE6D6F6CA70D0C39B571F2A7164AF129589
                14C65E59B0FB631765596C03C8030033E929BA8A0C4D8443F6A2982AF67E037E
                F6AC9379188DF20000000049454E44AE426082}
              OptionsImage.ImageIndex = 32
              OptionsImage.Images = DMBase.ilControles
              TabOrder = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnFinalizarClick
            end
          end
          object JvRollOut1: TJvRollOut
            Left = 2
            Top = 255
            Width = 1167
            Height = 285
            Align = alBottom
            ButtonFont.Charset = DEFAULT_CHARSET
            ButtonFont.Color = clWindowText
            ButtonFont.Height = -13
            ButtonFont.Name = 'Tahoma'
            ButtonFont.Style = []
            ButtonHeight = 21
            Caption = 'Propostas'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI'
            Font.Style = []
            ImageOptions.IndexCollapsed = 18
            ImageOptions.IndexExpanded = 13
            ParentBackground = False
            ParentFont = False
            TabOrder = 3
            ToggleAnywhere = False
            OnExpand = pnlArvoreTelasExpand
            OnCollapse = pnlArvoreTelasCollapse
            FAWidth = 567
            FAHeight = 285
            FCWidth = 1167
            FCHeight = 21
            object Panel3: TPanel
              Left = 1
              Top = 22
              Width = 1165
              Height = 262
              Align = alClient
              BevelOuter = bvNone
              Caption = 'pnlProposta'
              ShowCaption = False
              TabOrder = 0
              object cxgrdPropostasForn: TcxGrid
                Left = 0
                Top = 0
                Width = 1165
                Height = 226
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '3'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                TabStop = False
                object cxgrdbtblvwPropostasForn: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = DMCotacao.dsLISTA_PROPOSTAS_FORN
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'COTI_ID'
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'COTI_VALOR_TOTAL_ATUAL'
                    end>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.Visible = True
                  OptionsCustomize.ColumnsQuickCustomization = True
                  OptionsData.CancelOnExit = False
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Inserting = False
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxgrdbtblvwPropostasFornCOTP_VENCEDOR: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_VENCEDOR'
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnEditValueChanged = cxgrdbtblvwPropostasFornCOTP_VENCEDORPropertiesEditValueChanged
                    Width = 67
                  end
                  object cxgrdbtblvwPropostasFornSEQUENCIA: TcxGridDBColumn
                    DataBinding.FieldName = 'SEQUENCIA'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTP_TOTAL_PONTOS: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_TOTAL_PONTOS'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 81
                  end
                  object cxgrdbtblvwPropostasFornCOTP_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_ID'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTP_COTACAO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_COTACAO'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTP_ITEM: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_ITEM'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTP_PRODUTO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_PRODUTO'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTP_FORNECEDOR: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_FORNECEDOR'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornPRD_CODIGO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_CODIGO'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 78
                  end
                  object cxgrdbtblvwPropostasFornCOTI_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTI_DESCRICAO'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 274
                  end
                  object cxgrdbtblvwPropostasFornCOTP_UN: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_UN'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTI_UN: TcxGridDBColumn
                    DataBinding.FieldName = 'COTI_UN'
                    Visible = False
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTP_QUANTIDADE: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_QUANTIDADE'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTP_VALOR_UNITARIO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_VALOR_UNITARIO'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTP_VALOR_TOTAL: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_VALOR_TOTAL'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTP_DIAS_ENTREGAR: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_DIAS_ENTREGAR'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 79
                  end
                  object cxgrdbtblvwPropostasFornCOTP_PRAZO_PAGTO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_PRAZO_PAGTO'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 85
                  end
                  object cxgrdbtblvwPropostasFornCOTP_VALOR_UNIT_CONVERTIDO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_VALOR_UNIT_CONVERTIDO'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTP_FATOR_CONVERSAO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_FATOR_CONVERSAO'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 111
                  end
                  object cxgrdbtblvwPropostasFornCOTP_QTDE_CONVERSAO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_QTDE_CONVERSAO'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTP_OBSERVACAO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_OBSERVACAO'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 500
                  end
                  object cxgrdbtblvwPropostasFornCOTP_QTDE_CONVERTIDO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTP_QTDE_CONVERTIDO'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTI_COTACAO: TcxGridDBColumn
                    DataBinding.FieldName = 'COTI_COTACAO'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTI_QUANTIDADE: TcxGridDBColumn
                    DataBinding.FieldName = 'COTI_QUANTIDADE'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTI_VALOR_UNITARIO_ATUAL: TcxGridDBColumn
                    DataBinding.FieldName = 'COTI_VALOR_UNITARIO_ATUAL'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                  object cxgrdbtblvwPropostasFornCOTI_VALOR_TOTAL_ATUAL: TcxGridDBColumn
                    DataBinding.FieldName = 'COTI_VALOR_TOTAL_ATUAL'
                    Options.Editing = False
                    Options.Focusing = False
                  end
                end
                object cxGridLevel3: TcxGridLevel
                  GridView = cxgrdbtblvwPropostasForn
                end
              end
              object Panel4: TPanel
                Left = 0
                Top = 226
                Width = 1165
                Height = 36
                Align = alBottom
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlControlesItens'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Padding.Left = 1
                Padding.Top = 1
                Padding.Right = 1
                Padding.Bottom = 1
                ParentFont = False
                ShowCaption = False
                TabOrder = 1
                object btnVisualizarPropForn: TcxButton
                  Left = 3
                  Top = 3
                  Width = 124
                  Height = 30
                  Align = alLeft
                  Caption = 'Visualizar [F4]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                    610000000B744558745469746C65005A6F6F6D3BCF09FEBC0000035A49444154
                    785E7D936B4C1C7514C57F33BBB0BBBC7641046A2AD0D242B616ABB605D41462
                    7996F8819268254693A6311AF41BA6180214A4055A959AC6588DB18FB0049342
                    237DA821585B405AB1A948080F53A3B5B42C9447175876766699BF5308899F3C
                    C9B92737B9E7E4DE0F1721C40A01D3C79F77EC38F54D5FFBD9B6FEFB67DB6F8A
                    33E7FA27BF6AE9B950FB514B26100C486BF3D547DB015869720BF759BE7475D7
                    B67D37A88EFE392516BD7E616045476E4F0AD7F9FEC0E1A6F39FEEC8C87500B2
                    E1E1FDDA16D660FAA2F9DAE1CEEE31A16ACBE287BE7F44F5C95FC581DAABA2CA
                    D04BBD7F0BEF922A5ABFFD4594D7B95A011B2095967F0D80FCC9C94BDBA31CF6
                    83BBD236D2E41AA4F3C63D0AD2E229CE4B25608DA2A3D7CDF1D62172B2B6E270
                    D85F2B39F0E11EC0E4F3F901904342EC155B926383AEDE9A60CAE3A766FF76E2
                    9F70101F63E3796734492949B83D1A3FDD9CE099D44482ADF652204851140064
                    1D9196B83E8A1F6F8DB3775722F37EC1AC6F9939839884618064E77A6E0C4FB2
                    31218E40403C07981545E5C25BE9C89AA6AFB35ACD3C58505892830C73803925
                    C0BCA61B5C263C44223A3204AFAA116C09C6AF6A9180E1D3305BACC88AE29F5A
                    F269C6908D2BB73D8CCDAA3C547566D4004B0822224CE8928AC36165EEA11763
                    F579004D0BA0EB3AF2C282B767E48F09763A63989D79C0A8C7CFC8829F2509C2
                    C34D58424CDC754FB32DE9318686FFC2E75B1C00960D1845204FBAC74F5DECFC
                    8DF4CD51C44698718FDFC32C544243C1A72A0C8EDE415AD6D8141B46C7C51E3C
                    3313CD802684BE1220019637DEFDECF453290925050569FC7EDF38C3ED61DAD8
                    22CE6E2525CEC106870D97EB32E18B6344DEF9BEFE83CBC34781C573FB5FD065
                    40FDB9ABB9B4EFFAC089A6136D3AD3D3BCEC5CC77BBB9DE427C7B078779C63C7
                    CE10ED1DA2B67433D9D9CF561CC9771E04425F39DD27AFFD810C583372DECECB
                    2EAAE8CA2D3EA4E4141F12D945556A6661D9B56D19FB4A2AB3363474D7BF2AC4
                    40A3B85EBF5754BF94DC08D8FFFB4C1260066C4038605F2561800588284B7FB2
                    BEABB25088DE32D1539927EAF2B71E917617D5201020745851C12A044820B1DA
                    5FE9689081B0779E8EAB28CCDA549E9F9380CB35E6E5FFD0F2FA4E1A3213A87B
                    319E9A8CF8B55323DE4C7EBCEE78EE16AD714F6ACBBF059CA12764F2DBD90000
                    000049454E44AE426082}
                  TabOrder = 0
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnVisualizarPropFornClick
                end
                object btnExcluirPropForn: TcxButton
                  Left = 251
                  Top = 3
                  Width = 124
                  Height = 30
                  Align = alLeft
                  Caption = 'Excluir [F10]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                    610000001974455874536F6674776172650041646F626520496D616765526561
                    647971C9653C0000000C744558745469746C650054726173683B649A356D0000
                    024249444154785E75924F6BD44018C69FD9CC36E976975D28A52DDA562DB1C5
                    2FE021C52FE04128C52A28BD7810912E5814113D78F0E4A907BD0852C4434FF5
                    50B4071145DB83081E2C45BBBBAD8AF51F8B6CDBD5CD6EE69F99A181B0A40F09
                    79923CEFF07BDF19AA94429BC8D9A96B6FFA7ABB3DC7B10128B45A0C3F7E5657
                    E61FDD1D439B28122484F06AB5DDD9B907776E025053176EDC9652CE2041D475
                    5D63CAE532C6CF14970921DED0E14184CFE2E973578A1A7060E8204252FD5FE3
                    AE2CCCCF8EE9BA38013935397DFFD8E8B037E21E427F5F0F0AF91CD21D142CE0
                    A8FFFD87ED9D3A46DD419437BE7961F61E80CB9A8EEA62002925E5C542EF01EC
                    0629A4EB01489AC39104CD264775BB893FB526FC264177FF004AA5CD4B00A601
                    C888C0924262F9C54B8D0E4A2DA42905491128A9C03807E7C2B4111BBA151118
                    ADAF3ECF1F3F31BE3331711241AB85ADEFBF313A321C12F82855BEE2A87B04BE
                    DFC0D2D22BBC7DBD5068DF05012050522293C982520A100BD95C0E969582440A
                    99AE2C0801A410D0598D1F23302F4C2A820EDB41486E2663DBB62E306D394E67
                    E83974265A2022507BDB2826CFCF98FE95A4900A86C40A6F2194FEAE7D442012
                    0F92101C003197E01ACA583D40E3A24C5C541FA04882F3A8084CA3EF2DC6431F
                    CF542A15E3955271021D94918D500D03E73C2193D402E7D50FAB6B3D9D8E6D82
                    1B9B9FC1183733F8F8691D8D860FC1D9D6BE0B1025E79E3E59BCDA95CDA090CF
                    E3D7970A1817085A0C6BEFDF210818A8957EBC2FC1B3C587D701DC8A9D0D2BC1
                    33C4F41F3E8F1596C01C0CF00000000049454E44AE426082}
                  TabOrder = 1
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnExcluirPropFornClick
                end
                object btnAlterarPropForn: TcxButton
                  Left = 127
                  Top = 3
                  Width = 124
                  Height = 30
                  Align = alLeft
                  Caption = 'Alterar [F3]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                    6100000020744558745469746C6500456469743B426172733B526962626F6E3B
                    5374616E646172643B3013C3DB0000028449444154785E5D515D48145114FEEE
                    CE9AA662FE942B1499246108D94B106588D24B461914843DD443500FF590D81F
                    F550D443692F86A1A084AB581AD90F124260A4596AB14A96B556AC6192FDA045
                    AEB3BBCE9DB9B77BE732BBEA99F9CEB9C39CEF3BDF9C219C731042B496CEB167
                    9AA6157170C89045BE53C758A286D177F4C0A69D826700801B2A5C42A4E85069
                    2E9CE08B12711EE07DFC6907004DD16202C4B254834119B823C2559297BA092C
                    66D9FD4B05603135832D602BBEE348C134B923B0D40175BE3B4A8AED80280191
                    2D93D9FDAF6E6C4744A70B05542B63311224513A23CA8D26EAE6BC3400482C3C
                    DB6F00A02E47C0A41694650E0680896AC933E1F699886ACCCF636EB419DD97B6
                    FC6A3ABEB10A4092E300865A22989CCA17FF46108648288C89170DC84D1B41CE
                    E17BF0B7579CBAFE3DE88E3A60A6691319531305D462B920EB3AC69FD7211583
                    C8D9530DFAB5067F3E04A045CC93D11D50CA94804CB610E0727184F520023DF5
                    58A5F9B07E5F0DC21FABF1A6B907C8F4E0CBCFC9A69880A5044489EE7D6EF61F
                    C67BEA904986B0E1602D667D573174A70FD64A0FDA6E0FB77AC782179C25C2B2
                    991CC9091A92E25D6086B47D0B19F435F2CA6B31DD7BD19E1C4E4E87D7FBB65D
                    90CF0198761C987A48EFBD7CB3BF880358E34900D7032808FA905F598FA9AE4A
                    8C3E194638291D775BDFDFEF98089F01F0BBDCB3CC74362D9D2C1748115821B0
                    2E6FEB91879D0DD7B83E39C8BB8E65F3F613F9BC6C75FC0300D902EE40DB2EEC
                    CF888314588497D5DB00606D4149C58F77034F794BD5797EA538979766C53F02
                    902310E76F2C81BFB1187B5335B8B12422212A0BF9F67924ABB0AC6F8646FE0E
                    249A531D33A1F96E697B778A464F57F6AA8100FE037C7D7091F11B3976000000
                    0049454E44AE426082}
                  TabOrder = 2
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnAlterarPropFornClick
                end
              end
            end
          end
        end
      end
      object tsPedidosCompras: TTabSheet
        Caption = 'Pedidos de Compras'
        ImageIndex = 4
        object pnlPedidosCompras: TPanel
          Left = 0
          Top = 0
          Width = 1171
          Height = 542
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
          object Panel7: TPanel
            Tag = 50
            Left = 2
            Top = 2
            Width = 1167
            Height = 31
            Align = alTop
            Alignment = taLeftJustify
            BevelInner = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 15
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            object Label1: TLabel
              Left = 361
              Top = 5
              Width = 117
              Height = 16
              Align = alLeft
              Caption = '      Visualizando:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
            end
            object Label2: TLabel
              Left = 589
              Top = 5
              Width = 5
              Height = 19
              Align = alLeft
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label3: TLabel
              Left = 17
              Top = 5
              Width = 118
              Height = 16
              Align = alLeft
              Caption = 'Pesquisa R'#225'dida:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
            end
            object cxDBTextEdit1: TcxDBTextEdit
              Left = 478
              Top = 5
              Margins.Left = 1
              Margins.Top = 1
              Margins.Right = 1
              Margins.Bottom = 1
              Align = alLeft
              DataBinding.DataField = 'PDC_FORNECEDOR'
              DataBinding.DataSource = DMCotacao.dsLISTA_PEDIDO_COMPRA
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 111
            end
            object cxDBTextEdit3: TcxDBTextEdit
              Left = 594
              Top = 5
              Margins.Left = 0
              Margins.Top = 1
              Margins.Right = 0
              Margins.Bottom = 1
              Align = alClient
              DataBinding.DataField = 'PES_RSOCIAL_NOME'
              DataBinding.DataSource = DMCotacao.dsLISTA_PEDIDO_COMPRA
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 568
            end
            object edtPesquisarCompra: TcxTextEdit
              Left = 135
              Top = 5
              Align = alLeft
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.LookupItemsSorted = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.HotTrack = False
              Style.IsFontAssigned = True
              TabOrder = 0
              TextHint = 'Digite valor para pesquisar (Ctrl + P)'
              Width = 226
            end
          end
          object Panel8: TPanel
            Left = 2
            Top = 504
            Width = 1167
            Height = 36
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlControlesItens'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 1
            Padding.Top = 1
            Padding.Right = 1
            Padding.Bottom = 1
            ParentFont = False
            ShowCaption = False
            TabOrder = 1
            object btnVisualizarCompra: TcxButton
              Left = 3
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Visualizar [F4]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000000B744558745469746C65005A6F6F6D3BCF09FEBC0000035A49444154
                785E7D936B4C1C7514C57F33BBB0BBBC7641046A2AD0D242B616ABB605D41462
                7996F8819268254693A6311AF41BA6180214A4055A959AC6588DB18FB0049342
                237DA821585B405AB1A948080F53A3B5B42C9447175876766699BF5308899F3C
                C9B92737B9E7E4DE0F1721C40A01D3C79F77EC38F54D5FFBD9B6FEFB67DB6F8A
                33E7FA27BF6AE9B950FB514B26100C486BF3D547DB015869720BF759BE7475D7
                B67D37A88EFE392516BD7E616045476E4F0AD7F9FEC0E1A6F39FEEC8C87500B2
                E1E1FDDA16D660FAA2F9DAE1CEEE31A16ACBE287BE7F44F5C95FC581DAABA2CA
                D04BBD7F0BEF922A5ABFFD4594D7B95A011B2095967F0D80FCC9C94BDBA31CF6
                83BBD236D2E41AA4F3C63D0AD2E229CE4B25608DA2A3D7CDF1D62172B2B6E270
                D85F2B39F0E11EC0E4F3F901904342EC155B926383AEDE9A60CAE3A766FF76E2
                9F70101F63E3796734492949B83D1A3FDD9CE099D44482ADF652204851140064
                1D9196B83E8A1F6F8DB3775722F37EC1AC6F9939839884618064E77A6E0C4FB2
                31218E40403C07981545E5C25BE9C89AA6AFB35ACD3C58505892830C73803925
                C0BCA61B5C263C44223A3204AFAA116C09C6AF6A9180E1D3305BACC88AE29F5A
                F269C6908D2BB73D8CCDAA3C547566D4004B0822224CE8928AC36165EEA11763
                F579004D0BA0EB3AF2C282B767E48F09763A63989D79C0A8C7CFC8829F2509C2
                C34D58424CDC754FB32DE9318686FFC2E75B1C00960D1845204FBAC74F5DECFC
                8DF4CD51C44698718FDFC32C544243C1A72A0C8EDE415AD6D8141B46C7C51E3C
                3313CD802684BE1220019637DEFDECF453290925050569FC7EDF38C3ED61DAD8
                22CE6E2525CEC106870D97EB32E18B6344DEF9BEFE83CBC34781C573FB5FD065
                40FDB9ABB9B4EFFAC089A6136D3AD3D3BCEC5CC77BBB9DE427C7B078779C63C7
                CE10ED1DA2B67433D9D9CF561CC9771E04425F39DD27AFFD810C583372DECECB
                2EAAE8CA2D3EA4E4141F12D945556A6661D9B56D19FB4A2AB3363474D7BF2AC4
                40A3B85EBF5754BF94DC08D8FFFB4C1260066C4038605F2561800588284B7FB2
                BEABB25088DE32D1539927EAF2B71E917617D5201020745851C12A044820B1DA
                5FE9689081B0779E8EAB28CCDA549E9F9380CB35E6E5FFD0F2FA4E1A3213A87B
                319E9A8CF8B55323DE4C7EBCEE78EE16AD714F6ACBBF059CA12764F2DBD90000
                000049454E44AE426082}
              TabOrder = 0
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnVisualizarCompraClick
            end
            object btnExcluirCompra: TcxButton
              Left = 251
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Excluir [F10]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                610000001974455874536F6674776172650041646F626520496D616765526561
                647971C9653C0000000C744558745469746C650054726173683B649A356D0000
                024249444154785E75924F6BD44018C69FD9CC36E976975D28A52DDA562DB1C5
                2FE021C52FE04128C52A28BD7810912E5814113D78F0E4A907BD0852C4434FF5
                50B4071145DB83081E2C45BBBBAD8AF51F8B6CDBD5CD6EE69F99A181B0A40F09
                79923CEFF07BDF19AA94429BC8D9A96B6FFA7ABB3DC7B10128B45A0C3F7E5657
                E61FDD1D439B28122484F06AB5DDD9B907776E025053176EDC9652CE2041D475
                5D63CAE532C6CF14970921DED0E14184CFE2E973578A1A7060E8204252FD5FE3
                AE2CCCCF8EE9BA38013935397DFFD8E8B037E21E427F5F0F0AF91CD21D142CE0
                A8FFFD87ED9D3A46DD419437BE7961F61E80CB9A8EEA62002925E5C542EF01EC
                0629A4EB01489AC39104CD264775BB893FB526FC264177FF004AA5CD4B00A601
                C888C0924262F9C54B8D0E4A2DA42905491128A9C03807E7C2B4111BBA151118
                ADAF3ECF1F3F31BE3331711241AB85ADEFBF313A321C12F82855BEE2A87B04BE
                DFC0D2D22BBC7DBD5068DF05012050522293C982520A100BD95C0E969582440A
                99AE2C0801A410D0598D1F23302F4C2A820EDB41486E2663DBB62E306D394E67
                E83974265A2022507BDB2826CFCF98FE95A4900A86C40A6F2194FEAE7D442012
                0F92101C003197E01ACA583D40E3A24C5C541FA04882F3A8084CA3EF2DC6431F
                CF542A15E3955271021D94918D500D03E73C2193D402E7D50FAB6B3D9D8E6D82
                1B9B9FC1183733F8F8691D8D860FC1D9D6BE0B1025E79E3E59BCDA95CDA090CF
                E3D7970A1817085A0C6BEFDF210818A8957EBC2FC1B3C587D701DC8A9D0D2BC1
                33C4F41F3E8F1596C01C0CF00000000049454E44AE426082}
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnExcluirCompraClick
            end
            object btnAlterarCompra: TcxButton
              Left = 127
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Alterar [F3]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                6100000020744558745469746C6500456469743B426172733B526962626F6E3B
                5374616E646172643B3013C3DB0000028449444154785E5D515D48145114FEEE
                CE9AA662FE942B1499246108D94B106588D24B461914843DD443500FF590D81F
                F550D443692F86A1A084AB581AD90F124260A4596AB14A96B556AC6192FDA045
                AEB3BBCE9DB9B77BE732BBEA99F9CEB9C39CEF3BDF9C219C731042B496CEB167
                9AA6157170C89045BE53C758A286D177F4C0A69D826700801B2A5C42A4E85069
                2E9CE08B12711EE07DFC6907004DD16202C4B254834119B823C2559297BA092C
                66D9FD4B05603135832D602BBEE348C134B923B0D40175BE3B4A8AED80280191
                2D93D9FDAF6E6C4744A70B05542B63311224513A23CA8D26EAE6BC3400482C3C
                DB6F00A02E47C0A41694650E0680896AC933E1F699886ACCCF636EB419DD97B6
                FC6A3ABEB10A4092E300865A22989CCA17FF46108648288C89170DC84D1B41CE
                E17BF0B7579CBAFE3DE88E3A60A6691319531305D462B920EB3AC69FD7211583
                C8D9530DFAB5067F3E04A045CC93D11D50CA94804CB610E0727184F520023DF5
                58A5F9B07E5F0DC21FABF1A6B907C8F4E0CBCFC9A69880A5044489EE7D6EF61F
                C67BEA904986B0E1602D667D573174A70FD64A0FDA6E0FB77AC782179C25C2B2
                991CC9091A92E25D6086B47D0B19F435F2CA6B31DD7BD19E1C4E4E87D7FBB65D
                90CF0198761C987A48EFBD7CB3BF880358E34900D7032808FA905F598FA9AE4A
                8C3E194638291D775BDFDFEF98089F01F0BBDCB3CC74362D9D2C1748115821B0
                2E6FEB91879D0DD7B83E39C8BB8E65F3F613F9BC6C75FC0300D902EE40DB2EEC
                CF888314588497D5DB00606D4149C58F77034F794BD5797EA538979766C53F02
                902310E76F2C81BFB1187B5335B8B12422212A0BF9F67924ABB0AC6F8646FE0E
                249A531D33A1F96E697B778A464F57F6AA8100FE037C7D7091F11B3976000000
                0049454E44AE426082}
              TabOrder = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnAlterarCompraClick
            end
          end
          object cxgrdCadastro: TcxGrid
            AlignWithMargins = True
            Left = 5
            Top = 33
            Width = 1161
            Height = 471
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            LookAndFeel.NativeStyle = True
            LookAndFeel.ScrollbarMode = sbmHybrid
            LookAndFeel.SkinName = 'UserSkin'
            object cxgrdbtblvwCompra: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FindPanel.InfoText = 'Pesquisa R'#225'pida'
              FindPanel.Position = fppBottom
              FindPanel.ShowClearButton = False
              FindPanel.ShowCloseButton = False
              FindPanel.ShowFindButton = False
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMCotacao.dsLISTA_PEDIDO_COMPRA
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Filter.AutoDataSetFilter = True
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PDC_ID'
                  Column = cxgrdbtblvwCompraPDC_STATUS
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PDC_VALOR_PEDIDO'
                  Column = cxgrdbtblvwCompraPDC_VALOR_PEDIDO
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PDC_VALOR_RECEBIDO'
                  Column = cxgrdbtblvwCompraPDC_VALOR_RECEBIDO
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Digite para pesquisar'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsBehavior.IncSearch = True
              OptionsCustomize.ColumnHiding = True
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsCustomize.DataRowFixing = True
              OptionsCustomize.DataRowSizing = True
              OptionsCustomize.GroupRowSizing = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.CheckBoxPosition = cbpIndicator
              OptionsSelection.ShowCheckBoxesDynamically = True
              OptionsView.NoDataToDisplayInfoText = 'N'#227'o existem dados a serem exibidos.'
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.GroupFooters = gfAlwaysVisible
              OptionsView.GroupRowStyle = grsOffice11
              OptionsView.Indicator = True
              Preview.Visible = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbtblvwCompraPDC_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'ABERTO'
                    ImageIndex = 0
                    Value = 'A'
                  end
                  item
                    Description = 'RECEBIDO'
                    ImageIndex = 1
                    Value = 'R'
                  end
                  item
                    Description = 'COLETANDO'
                    ImageIndex = 3
                    Value = 'L'
                  end
                  item
                    Description = 'CANCELADO'
                    ImageIndex = 2
                    Value = 'C'
                  end
                  item
                    Description = 'ENVIADO'
                    ImageIndex = 4
                    Value = 'E'
                  end
                  item
                    Description = 'COTA'#199#195'O'
                    ImageIndex = 5
                    Value = 'T'
                  end>
                Properties.ShowDescriptions = False
                Options.Editing = False
                Width = 44
              end
              object cxgrdbtblvwCompraPDC_ID: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_ID'
                Options.Editing = False
                Width = 71
              end
              object cxgrdbtblvwCompraPDC_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_DT_EMISSAO'
                Options.Editing = False
                Width = 78
              end
              object cxgrdbtblvwCompraPDC_DT_ENVIO: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_DT_ENVIO'
                Options.Editing = False
                Width = 73
              end
              object cxgrdbtblvwCompraPDC_DT_RECEBIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_DT_RECEBIMENTO'
                Options.Editing = False
                Width = 90
              end
              object cxgrdbtblvwCompraPDC_VALOR_PEDIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_VALOR_PEDIDO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 76
              end
              object cxgrdbtblvwCompraPDC_VALOR_RECEBIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_VALOR_RECEBIDO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 94
              end
              object cxgrdbtblvwCompraPDC_FORNECEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_FORNECEDOR'
                Options.Editing = False
              end
              object cxgrdbtblvwCompraPES_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'PES_RSOCIAL_NOME'
                Options.Editing = False
                Width = 141
              end
              object cxgrdbtblvwCompraPDC_VALOR_DESCONTO: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_VALOR_DESCONTO'
                Options.Editing = False
                Width = 94
              end
              object cxgrdbtblvwCompraPDC_VALOR_FRETE: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_VALOR_FRETE'
                Options.Editing = False
                Width = 90
              end
              object cxgrdbtblvwCompraPDC_VALOR_DESPESAS: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_VALOR_DESPESAS'
                Options.Editing = False
              end
              object cxgrdbtblvwCompraPDC_VALOR_IPI: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_VALOR_IPI'
                Options.Editing = False
              end
              object cxgrdbtblvwCompraPDC_NUMERO_NOTA: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_NUMERO_NOTA'
                Options.Editing = False
              end
              object cxgrdbtblvwCompraPDC_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_DT_LANCAMENTO'
                Options.Editing = False
              end
              object cxgrdbtblvwCompraPDC_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_USUARIO'
                Options.Editing = False
              end
              object cxgrdbtblvwCompraPDC_PEDIDO_FORN: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_PEDIDO_FORN'
                Options.Editing = False
              end
              object cxgrdbtblvwCompraPDC_PESO_BRUTO: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_PESO_BRUTO'
                Options.Editing = False
              end
              object cxgrdbtblvwCompraPDC_PESO_LIQUIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_PESO_LIQUIDO'
                Options.Editing = False
              end
              object cxgrdbtblvwCompraPDC_METRAGEM_CUBICA: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_METRAGEM_CUBICA'
                Options.Editing = False
              end
              object cxgrdbtblvwCompraPDC_VOLUME: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_VOLUME'
                Options.Editing = False
              end
              object cxgrdbtblvwCompraPDC_OBSERVACAO: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_OBSERVACAO'
                Width = 338
              end
              object cxgrdbtblvwCompraPDC_DT_ENTREGA: TcxGridDBColumn
                DataBinding.FieldName = 'PDC_DT_ENTREGA'
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdbtblvwCompra
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 72
    Top = 576
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 72
    Top = 624
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 32
    Top = 584
    PixelsPerInch = 96
  end
  object pmExcel: TPopupMenu
    Images = DMBase.ilControles
    Left = 488
    Top = 392
    object mniAbrirplanilha1: TMenuItem
      Caption = 'Abrir Planilha'
      ImageIndex = 75
      ShortCut = 115
      OnClick = mniAbrirplanilha1Click
    end
  end
  object pmEnviar: TPopupMenu
    Images = DMBase.ilControles
    Left = 600
    Top = 416
    object mniEnviarporEmail1: TMenuItem
      Caption = 'Enviar por E-mail'
      ImageIndex = 82
      OnClick = mniEnviarporEmail1Click
    end
    object mniEnviarporWhatsapp1: TMenuItem
      Caption = 'Enviar por Whatsapp'
      ImageIndex = 77
      OnClick = mniEnviarporWhatsapp1Click
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = actRecebido
                Caption = '&Vencedor Escolhido'
                ImageIndex = 1
              end
              item
                Action = actCancelados
                Caption = '&Cancelado'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actRecebido
            Caption = '&Vencedor Escolhido'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = actRecebido
                Caption = '&Vencedor Escolhido'
                ImageIndex = 1
              end
              item
                Action = actCancelados
                Caption = '&Cancelado'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actRecebido
            Caption = '&Vencedor Escolhido'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actRecebido
            Caption = '&Vencedor Escolhido'
            ImageIndex = 1
          end
          item
            Action = actEnviado
            Caption = '&Enviado'
            ImageIndex = 4
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actRecebido
            Caption = '&Vencedor Escolhido'
            ImageIndex = 1
          end
          item
            Action = actEnviado
            Caption = '&Enviado'
            ImageIndex = 4
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actEnviado
            Caption = '&Enviado'
            ImageIndex = 4
          end
          item
            Action = actRecebido
            Caption = '&Vencedor Escolhido'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actEnviado
            Caption = '&Enviado'
            ImageIndex = 4
          end
          item
            Action = actRecebido
            Caption = '&Vencedor Escolhido'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actDigitado
            Caption = 'C&om Proposta'
            ImageIndex = 24
          end
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actRecebido
            Caption = '&Vencedor Escolhido'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actDigitado
            Caption = '&Com Proposta'
            ImageIndex = 3
          end
          item
            Action = actRecebido
            Caption = '&Vencedor Escolhido'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actDigitado
            Caption = '&Com Proposta'
            ImageIndex = 3
          end
          item
            Action = actRecebido
            Caption = '&Vencedor Escolhido'
            ImageIndex = 1
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilCirculosStatus
    Left = 760
    Top = 168
    StyleName = 'Platform Default'
    object actRecebido: TAction
      Category = 'Legenda'
      Caption = 'Vencedor Escolhido'
      ImageIndex = 1
      OnExecute = actRecebidoExecute
    end
    object actCancelados: TAction
      Category = 'Legenda'
      Caption = 'Cancelado'
      ImageIndex = 2
    end
    object actAberto: TAction
      Category = 'Legenda'
      Caption = 'Aberto'
      ImageIndex = 0
      OnExecute = actAbertoExecute
    end
    object actEnviado: TAction
      Category = 'Legenda'
      Caption = 'Enviado'
      ImageIndex = 4
    end
    object actDigitado: TAction
      Category = 'Legenda'
      Caption = 'Com Proposta'
      ImageIndex = 3
      OnExecute = actDigitadoExecute
    end
  end
  object fdqryLAYOUT_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_layou_grid.lay_id,'
      '    tb_layou_grid.lay_status,'
      '    tb_layou_grid.lay_grid,'
      '    tb_layou_grid.lay_grid_descricao,'
      '    tb_layou_grid.lay_descricao,'
      '    tb_layou_grid.lay_usuario,'
      '    tb_layou_grid.lay_dt_lancamento,'
      '    tb_layou_grid.lay_todos,'
      '    tb_layou_grid.lay_padrao,'
      '    tb_layou_grid.lay_layout,'
      '    tb_layou_grid.lay_imp_orientacao,'
      '    tb_layou_grid.lay_imp_titulo_esq,'
      '    tb_layou_grid.lay_imp_titulo_centro,'
      '    tb_layou_grid.lay_imp_titulo_dir,'
      '    tb_layou_grid.lay_imp_ajustar,'
      '    tb_layou_grid.lay_imp_font,'
      '    tb_layou_grid.lay_imp_font_size,'
      '    tb_layou_grid.lay_imp_font_style,'
      '    tb_layou_grid.lay_imp_font_cor,'
      '    tb_layou_grid.lay_imp_padrao,'
      '    tb_layou_grid.lay_imp_background,'
      '    tb_layou_grid.lay_imp_cor_grid,'
      '    tb_usuario.usu_nome'
      'from tb_layou_grid'
      
        '   left outer join tb_usuario on (tb_layou_grid.lay_usuario = tb' +
        '_usuario.usu_id)'
      'where '
      '   ('
      '    (tb_layou_grid.lay_grid = :lay_grid)'
      '    and'
      '    ('
      '      (tb_layou_grid.lay_usuario = :lay_usuario)'
      '   or '
      '      (tb_layou_grid.lay_todos = '#39'S'#39')'
      '     )'
      '   )')
    Left = 632
    Top = 144
    ParamData = <
      item
        Name = 'LAY_GRID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = 'FrmCadPessoa'
      end
      item
        Name = 'LAY_USUARIO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLAYOUT_ITENSLAY_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'LAY_ID'
      Origin = 'LAY_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLAYOUT_ITENSLAY_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'LAY_STATUS'
      Origin = 'LAY_STATUS'
      Size = 1
    end
    object fdqryLAYOUT_ITENSLAY_GRID: TStringField
      DisplayLabel = 'Grid'
      DisplayWidth = 50
      FieldName = 'LAY_GRID'
      Origin = 'LAY_GRID'
      Size = 50
    end
    object fdqryLAYOUT_ITENSLAY_GRID_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Grid'
      DisplayWidth = 50
      FieldName = 'LAY_GRID_DESCRICAO'
      Origin = 'LAY_GRID_DESCRICAO'
      Size = 50
    end
    object fdqryLAYOUT_ITENSLAY_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 60
      FieldName = 'LAY_DESCRICAO'
      Origin = 'LAY_DESCRICAO'
      Size = 60
    end
    object fdqryLAYOUT_ITENSLAY_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'LAY_DT_LANCAMENTO'
      Origin = 'LAY_DT_LANCAMENTO'
    end
    object fdqryLAYOUT_ITENSLAY_TODOS: TStringField
      DisplayLabel = 'Todos'
      FieldName = 'LAY_TODOS'
      Origin = 'LAY_TODOS'
      Size = 1
    end
    object fdqryLAYOUT_ITENSLAY_IMP_ORIENTACAO: TStringField
      DisplayLabel = 'Orienta'#231#227'o Impress'#227'o'
      FieldName = 'LAY_IMP_ORIENTACAO'
      Origin = 'LAY_IMP_ORIENTACAO'
      Size = 1
    end
    object fdqryLAYOUT_ITENSLAY_IMP_AJUSTAR: TStringField
      DisplayLabel = 'Ajustar Colunas'
      FieldName = 'LAY_IMP_AJUSTAR'
      Origin = 'LAY_IMP_AJUSTAR'
      Size = 1
    end
    object fdqryLAYOUT_ITENSLAY_LAYOUT: TBlobField
      DisplayLabel = 'Layout'
      FieldName = 'LAY_LAYOUT'
      Origin = 'LAY_LAYOUT'
    end
    object fdqryLAYOUT_ITENSLAY_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'LAY_USUARIO'
      Origin = 'LAY_USUARIO'
    end
    object fdqryLAYOUT_ITENSLAY_PADRAO: TStringField
      DisplayLabel = 'Padr'#227'o'
      FieldName = 'LAY_PADRAO'
      Origin = 'LAY_PADRAO'
      Size = 1
    end
    object fdqryLAYOUT_ITENSLAY_IMP_TITULO_ESQ: TBlobField
      DisplayLabel = 'Titulo Esquerdo'
      FieldName = 'LAY_IMP_TITULO_ESQ'
      Origin = 'LAY_IMP_TITULO_ESQ'
    end
    object fdqryLAYOUT_ITENSLAY_IMP_TITULO_CENTRO: TBlobField
      DisplayLabel = 'Titulo Centro'
      FieldName = 'LAY_IMP_TITULO_CENTRO'
      Origin = 'LAY_IMP_TITULO_CENTRO'
    end
    object fdqryLAYOUT_ITENSLAY_IMP_TITULO_DIR: TBlobField
      DisplayLabel = 'Titulo Direita'
      FieldName = 'LAY_IMP_TITULO_DIR'
      Origin = 'LAY_IMP_TITULO_DIR'
    end
    object fdqryLAYOUT_ITENSLAY_IMP_FONT: TStringField
      DisplayLabel = 'Fonte titulo'
      FieldName = 'LAY_IMP_FONT'
      Origin = 'LAY_IMP_FONT'
      Size = 30
    end
    object fdqryLAYOUT_ITENSLAY_IMP_FONT_SIZE: TIntegerField
      DisplayLabel = 'Tamanho Fonte'
      FieldName = 'LAY_IMP_FONT_SIZE'
      Origin = 'LAY_IMP_FONT_SIZE'
    end
    object fdqryLAYOUT_ITENSLAY_IMP_FONT_STYLE: TIntegerField
      DisplayLabel = 'Estilo Fonte'
      FieldName = 'LAY_IMP_FONT_STYLE'
      Origin = 'LAY_IMP_FONT_STYLE'
    end
    object fdqryLAYOUT_ITENSLAY_IMP_FONT_COR: TStringField
      DisplayLabel = 'Cor da Fonte'
      FieldName = 'LAY_IMP_FONT_COR'
      Origin = 'LAY_IMP_FONT_COR'
    end
    object fdqryLAYOUT_ITENSLAY_IMP_PADRAO: TStringField
      DisplayLabel = 'Impress'#227'o padr'#227'o'
      FieldName = 'LAY_IMP_PADRAO'
      Origin = 'LAY_IMP_PADRAO'
      Size = 1
    end
    object fdqryLAYOUT_ITENSLAY_IMP_BACKGROUND: TStringField
      DisplayLabel = 'Cor de Fundo Titulo'
      FieldName = 'LAY_IMP_BACKGROUND'
      Origin = 'LAY_IMP_BACKGROUND'
    end
    object fdqryLAYOUT_ITENSLAY_IMP_COR_GRID: TStringField
      DisplayLabel = 'Imprimir Grid Colorido'
      FieldName = 'LAY_IMP_COR_GRID'
      Origin = 'LAY_IMP_COR_GRID'
      Size = 1
    end
    object fdqryLAYOUT_ITENSUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLAYOUT_ITENS: TDataSource
    AutoEdit = False
    DataSet = fdqryLAYOUT_ITENS
    Left = 632
    Top = 192
  end
  object fdqryLAYOUT_PROP: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_layou_grid.lay_id,'
      '    tb_layou_grid.lay_status,'
      '    tb_layou_grid.lay_grid,'
      '    tb_layou_grid.lay_grid_descricao,'
      '    tb_layou_grid.lay_descricao,'
      '    tb_layou_grid.lay_usuario,'
      '    tb_layou_grid.lay_dt_lancamento,'
      '    tb_layou_grid.lay_todos,'
      '    tb_layou_grid.lay_padrao,'
      '    tb_layou_grid.lay_layout,'
      '    tb_layou_grid.lay_imp_orientacao,'
      '    tb_layou_grid.lay_imp_titulo_esq,'
      '    tb_layou_grid.lay_imp_titulo_centro,'
      '    tb_layou_grid.lay_imp_titulo_dir,'
      '    tb_layou_grid.lay_imp_ajustar,'
      '    tb_layou_grid.lay_imp_font,'
      '    tb_layou_grid.lay_imp_font_size,'
      '    tb_layou_grid.lay_imp_font_style,'
      '    tb_layou_grid.lay_imp_font_cor,'
      '    tb_layou_grid.lay_imp_padrao,'
      '    tb_layou_grid.lay_imp_background,'
      '    tb_layou_grid.lay_imp_cor_grid,'
      '    tb_usuario.usu_nome'
      'from tb_layou_grid'
      
        '   left outer join tb_usuario on (tb_layou_grid.lay_usuario = tb' +
        '_usuario.usu_id)'
      'where '
      '   ('
      '    (tb_layou_grid.lay_grid = :lay_grid)'
      '    and'
      '    ('
      '      (tb_layou_grid.lay_usuario = :lay_usuario)'
      '   or '
      '      (tb_layou_grid.lay_todos = '#39'S'#39')'
      '     )'
      '   )')
    Left = 824
    Top = 376
    ParamData = <
      item
        Name = 'LAY_GRID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = 'FrmCadPessoa'
      end
      item
        Name = 'LAY_USUARIO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLAYOUT_PROPLAY_ID: TIntegerField
      FieldName = 'LAY_ID'
      Origin = 'LAY_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLAYOUT_PROPLAY_STATUS: TStringField
      FieldName = 'LAY_STATUS'
      Origin = 'LAY_STATUS'
      Size = 1
    end
    object fdqryLAYOUT_PROPLAY_GRID: TStringField
      FieldName = 'LAY_GRID'
      Origin = 'LAY_GRID'
      Size = 50
    end
    object fdqryLAYOUT_PROPLAY_GRID_DESCRICAO: TStringField
      FieldName = 'LAY_GRID_DESCRICAO'
      Origin = 'LAY_GRID_DESCRICAO'
      Size = 50
    end
    object fdqryLAYOUT_PROPLAY_DESCRICAO: TStringField
      FieldName = 'LAY_DESCRICAO'
      Origin = 'LAY_DESCRICAO'
      Size = 60
    end
    object fdqryLAYOUT_PROPLAY_USUARIO: TIntegerField
      FieldName = 'LAY_USUARIO'
      Origin = 'LAY_USUARIO'
    end
    object fdqryLAYOUT_PROPLAY_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'LAY_DT_LANCAMENTO'
      Origin = 'LAY_DT_LANCAMENTO'
    end
    object fdqryLAYOUT_PROPLAY_TODOS: TStringField
      FieldName = 'LAY_TODOS'
      Origin = 'LAY_TODOS'
      Size = 1
    end
    object fdqryLAYOUT_PROPLAY_PADRAO: TStringField
      FieldName = 'LAY_PADRAO'
      Origin = 'LAY_PADRAO'
      Size = 1
    end
    object fdqryLAYOUT_PROPLAY_LAYOUT: TBlobField
      FieldName = 'LAY_LAYOUT'
      Origin = 'LAY_LAYOUT'
    end
    object fdqryLAYOUT_PROPLAY_IMP_ORIENTACAO: TStringField
      FieldName = 'LAY_IMP_ORIENTACAO'
      Origin = 'LAY_IMP_ORIENTACAO'
      Size = 1
    end
    object fdqryLAYOUT_PROPLAY_IMP_TITULO_ESQ: TBlobField
      FieldName = 'LAY_IMP_TITULO_ESQ'
      Origin = 'LAY_IMP_TITULO_ESQ'
    end
    object fdqryLAYOUT_PROPLAY_IMP_TITULO_CENTRO: TBlobField
      FieldName = 'LAY_IMP_TITULO_CENTRO'
      Origin = 'LAY_IMP_TITULO_CENTRO'
    end
    object fdqryLAYOUT_PROPLAY_IMP_TITULO_DIR: TBlobField
      FieldName = 'LAY_IMP_TITULO_DIR'
      Origin = 'LAY_IMP_TITULO_DIR'
    end
    object fdqryLAYOUT_PROPLAY_IMP_AJUSTAR: TStringField
      FieldName = 'LAY_IMP_AJUSTAR'
      Origin = 'LAY_IMP_AJUSTAR'
      Size = 1
    end
    object fdqryLAYOUT_PROPLAY_IMP_FONT: TStringField
      FieldName = 'LAY_IMP_FONT'
      Origin = 'LAY_IMP_FONT'
      Size = 30
    end
    object fdqryLAYOUT_PROPLAY_IMP_FONT_SIZE: TIntegerField
      FieldName = 'LAY_IMP_FONT_SIZE'
      Origin = 'LAY_IMP_FONT_SIZE'
    end
    object fdqryLAYOUT_PROPLAY_IMP_FONT_STYLE: TIntegerField
      FieldName = 'LAY_IMP_FONT_STYLE'
      Origin = 'LAY_IMP_FONT_STYLE'
    end
    object fdqryLAYOUT_PROPLAY_IMP_FONT_COR: TStringField
      FieldName = 'LAY_IMP_FONT_COR'
      Origin = 'LAY_IMP_FONT_COR'
    end
    object fdqryLAYOUT_PROPLAY_IMP_PADRAO: TStringField
      FieldName = 'LAY_IMP_PADRAO'
      Origin = 'LAY_IMP_PADRAO'
      Size = 1
    end
    object fdqryLAYOUT_PROPLAY_IMP_BACKGROUND: TStringField
      FieldName = 'LAY_IMP_BACKGROUND'
      Origin = 'LAY_IMP_BACKGROUND'
    end
    object fdqryLAYOUT_PROPLAY_IMP_COR_GRID: TStringField
      FieldName = 'LAY_IMP_COR_GRID'
      Origin = 'LAY_IMP_COR_GRID'
      Size = 1
    end
    object fdqryLAYOUT_PROPUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLAYOUT_PROP: TDataSource
    AutoEdit = False
    DataSet = fdqryLAYOUT_PROP
    Left = 824
    Top = 424
  end
  object fdqryLAYOUT_FORN: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_layou_grid.lay_id,'
      '    tb_layou_grid.lay_status,'
      '    tb_layou_grid.lay_grid,'
      '    tb_layou_grid.lay_grid_descricao,'
      '    tb_layou_grid.lay_descricao,'
      '    tb_layou_grid.lay_usuario,'
      '    tb_layou_grid.lay_dt_lancamento,'
      '    tb_layou_grid.lay_todos,'
      '    tb_layou_grid.lay_padrao,'
      '    tb_layou_grid.lay_layout,'
      '    tb_layou_grid.lay_imp_orientacao,'
      '    tb_layou_grid.lay_imp_titulo_esq,'
      '    tb_layou_grid.lay_imp_titulo_centro,'
      '    tb_layou_grid.lay_imp_titulo_dir,'
      '    tb_layou_grid.lay_imp_ajustar,'
      '    tb_layou_grid.lay_imp_font,'
      '    tb_layou_grid.lay_imp_font_size,'
      '    tb_layou_grid.lay_imp_font_style,'
      '    tb_layou_grid.lay_imp_font_cor,'
      '    tb_layou_grid.lay_imp_padrao,'
      '    tb_layou_grid.lay_imp_background,'
      '    tb_layou_grid.lay_imp_cor_grid,'
      '    tb_usuario.usu_nome'
      'from tb_layou_grid'
      
        '   left outer join tb_usuario on (tb_layou_grid.lay_usuario = tb' +
        '_usuario.usu_id)'
      'where '
      '   ('
      '    (tb_layou_grid.lay_grid = :lay_grid)'
      '    and'
      '    ('
      '      (tb_layou_grid.lay_usuario = :lay_usuario)'
      '   or '
      '      (tb_layou_grid.lay_todos = '#39'S'#39')'
      '     )'
      '   )')
    Left = 688
    Top = 376
    ParamData = <
      item
        Name = 'LAY_GRID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = 'FrmCadPessoa'
      end
      item
        Name = 'LAY_USUARIO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLAYOUT_FORNLAY_ID: TIntegerField
      FieldName = 'LAY_ID'
      Origin = 'LAY_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLAYOUT_FORNLAY_STATUS: TStringField
      FieldName = 'LAY_STATUS'
      Origin = 'LAY_STATUS'
      Size = 1
    end
    object fdqryLAYOUT_FORNLAY_GRID: TStringField
      FieldName = 'LAY_GRID'
      Origin = 'LAY_GRID'
      Size = 50
    end
    object fdqryLAYOUT_FORNLAY_GRID_DESCRICAO: TStringField
      FieldName = 'LAY_GRID_DESCRICAO'
      Origin = 'LAY_GRID_DESCRICAO'
      Size = 50
    end
    object fdqryLAYOUT_FORNLAY_DESCRICAO: TStringField
      FieldName = 'LAY_DESCRICAO'
      Origin = 'LAY_DESCRICAO'
      Size = 60
    end
    object fdqryLAYOUT_FORNLAY_USUARIO: TIntegerField
      FieldName = 'LAY_USUARIO'
      Origin = 'LAY_USUARIO'
    end
    object fdqryLAYOUT_FORNLAY_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'LAY_DT_LANCAMENTO'
      Origin = 'LAY_DT_LANCAMENTO'
    end
    object fdqryLAYOUT_FORNLAY_TODOS: TStringField
      FieldName = 'LAY_TODOS'
      Origin = 'LAY_TODOS'
      Size = 1
    end
    object fdqryLAYOUT_FORNLAY_PADRAO: TStringField
      FieldName = 'LAY_PADRAO'
      Origin = 'LAY_PADRAO'
      Size = 1
    end
    object fdqryLAYOUT_FORNLAY_LAYOUT: TBlobField
      FieldName = 'LAY_LAYOUT'
      Origin = 'LAY_LAYOUT'
    end
    object fdqryLAYOUT_FORNLAY_IMP_ORIENTACAO: TStringField
      FieldName = 'LAY_IMP_ORIENTACAO'
      Origin = 'LAY_IMP_ORIENTACAO'
      Size = 1
    end
    object fdqryLAYOUT_FORNLAY_IMP_TITULO_ESQ: TBlobField
      FieldName = 'LAY_IMP_TITULO_ESQ'
      Origin = 'LAY_IMP_TITULO_ESQ'
    end
    object fdqryLAYOUT_FORNLAY_IMP_TITULO_CENTRO: TBlobField
      FieldName = 'LAY_IMP_TITULO_CENTRO'
      Origin = 'LAY_IMP_TITULO_CENTRO'
    end
    object fdqryLAYOUT_FORNLAY_IMP_TITULO_DIR: TBlobField
      FieldName = 'LAY_IMP_TITULO_DIR'
      Origin = 'LAY_IMP_TITULO_DIR'
    end
    object fdqryLAYOUT_FORNLAY_IMP_AJUSTAR: TStringField
      FieldName = 'LAY_IMP_AJUSTAR'
      Origin = 'LAY_IMP_AJUSTAR'
      Size = 1
    end
    object fdqryLAYOUT_FORNLAY_IMP_FONT: TStringField
      FieldName = 'LAY_IMP_FONT'
      Origin = 'LAY_IMP_FONT'
      Size = 30
    end
    object fdqryLAYOUT_FORNLAY_IMP_FONT_SIZE: TIntegerField
      FieldName = 'LAY_IMP_FONT_SIZE'
      Origin = 'LAY_IMP_FONT_SIZE'
    end
    object fdqryLAYOUT_FORNLAY_IMP_FONT_STYLE: TIntegerField
      FieldName = 'LAY_IMP_FONT_STYLE'
      Origin = 'LAY_IMP_FONT_STYLE'
    end
    object fdqryLAYOUT_FORNLAY_IMP_FONT_COR: TStringField
      FieldName = 'LAY_IMP_FONT_COR'
      Origin = 'LAY_IMP_FONT_COR'
    end
    object fdqryLAYOUT_FORNLAY_IMP_PADRAO: TStringField
      FieldName = 'LAY_IMP_PADRAO'
      Origin = 'LAY_IMP_PADRAO'
      Size = 1
    end
    object fdqryLAYOUT_FORNLAY_IMP_BACKGROUND: TStringField
      FieldName = 'LAY_IMP_BACKGROUND'
      Origin = 'LAY_IMP_BACKGROUND'
    end
    object fdqryLAYOUT_FORNLAY_IMP_COR_GRID: TStringField
      FieldName = 'LAY_IMP_COR_GRID'
      Origin = 'LAY_IMP_COR_GRID'
      Size = 1
    end
    object fdqryLAYOUT_FORNUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLAYOUT_FORN: TDataSource
    AutoEdit = False
    DataSet = fdqryLAYOUT_FORN
    Left = 688
    Top = 424
  end
  object fdqryLAYOUT_COMPRA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_layou_grid.lay_id,'
      '    tb_layou_grid.lay_status,'
      '    tb_layou_grid.lay_grid,'
      '    tb_layou_grid.lay_grid_descricao,'
      '    tb_layou_grid.lay_descricao,'
      '    tb_layou_grid.lay_usuario,'
      '    tb_layou_grid.lay_dt_lancamento,'
      '    tb_layou_grid.lay_todos,'
      '    tb_layou_grid.lay_padrao,'
      '    tb_layou_grid.lay_layout,'
      '    tb_layou_grid.lay_imp_orientacao,'
      '    tb_layou_grid.lay_imp_titulo_esq,'
      '    tb_layou_grid.lay_imp_titulo_centro,'
      '    tb_layou_grid.lay_imp_titulo_dir,'
      '    tb_layou_grid.lay_imp_ajustar,'
      '    tb_layou_grid.lay_imp_font,'
      '    tb_layou_grid.lay_imp_font_size,'
      '    tb_layou_grid.lay_imp_font_style,'
      '    tb_layou_grid.lay_imp_font_cor,'
      '    tb_layou_grid.lay_imp_padrao,'
      '    tb_layou_grid.lay_imp_background,'
      '    tb_layou_grid.lay_imp_cor_grid,'
      '    tb_usuario.usu_nome'
      'from tb_layou_grid'
      
        '   left outer join tb_usuario on (tb_layou_grid.lay_usuario = tb' +
        '_usuario.usu_id)'
      'where '
      '   ('
      '    (tb_layou_grid.lay_grid = :lay_grid)'
      '    and'
      '    ('
      '      (tb_layou_grid.lay_usuario = :lay_usuario)'
      '   or '
      '      (tb_layou_grid.lay_todos = '#39'S'#39')'
      '     )'
      '   )')
    Left = 392
    Top = 376
    ParamData = <
      item
        Name = 'LAY_GRID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = 'FrmCadPessoa'
      end
      item
        Name = 'LAY_USUARIO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLAYOUT_COMPRALAY_ID: TIntegerField
      FieldName = 'LAY_ID'
      Origin = 'LAY_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLAYOUT_COMPRALAY_STATUS: TStringField
      FieldName = 'LAY_STATUS'
      Origin = 'LAY_STATUS'
      Size = 1
    end
    object fdqryLAYOUT_COMPRALAY_GRID: TStringField
      FieldName = 'LAY_GRID'
      Origin = 'LAY_GRID'
      Size = 50
    end
    object fdqryLAYOUT_COMPRALAY_GRID_DESCRICAO: TStringField
      FieldName = 'LAY_GRID_DESCRICAO'
      Origin = 'LAY_GRID_DESCRICAO'
      Size = 50
    end
    object fdqryLAYOUT_COMPRALAY_DESCRICAO: TStringField
      FieldName = 'LAY_DESCRICAO'
      Origin = 'LAY_DESCRICAO'
      Size = 60
    end
    object fdqryLAYOUT_COMPRALAY_USUARIO: TIntegerField
      FieldName = 'LAY_USUARIO'
      Origin = 'LAY_USUARIO'
    end
    object fdqryLAYOUT_COMPRALAY_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'LAY_DT_LANCAMENTO'
      Origin = 'LAY_DT_LANCAMENTO'
    end
    object fdqryLAYOUT_COMPRALAY_TODOS: TStringField
      FieldName = 'LAY_TODOS'
      Origin = 'LAY_TODOS'
      Size = 1
    end
    object fdqryLAYOUT_COMPRALAY_PADRAO: TStringField
      FieldName = 'LAY_PADRAO'
      Origin = 'LAY_PADRAO'
      Size = 1
    end
    object fdqryLAYOUT_COMPRALAY_LAYOUT: TBlobField
      FieldName = 'LAY_LAYOUT'
      Origin = 'LAY_LAYOUT'
    end
    object fdqryLAYOUT_COMPRALAY_IMP_ORIENTACAO: TStringField
      FieldName = 'LAY_IMP_ORIENTACAO'
      Origin = 'LAY_IMP_ORIENTACAO'
      Size = 1
    end
    object fdqryLAYOUT_COMPRALAY_IMP_TITULO_ESQ: TBlobField
      FieldName = 'LAY_IMP_TITULO_ESQ'
      Origin = 'LAY_IMP_TITULO_ESQ'
    end
    object fdqryLAYOUT_COMPRALAY_IMP_TITULO_CENTRO: TBlobField
      FieldName = 'LAY_IMP_TITULO_CENTRO'
      Origin = 'LAY_IMP_TITULO_CENTRO'
    end
    object fdqryLAYOUT_COMPRALAY_IMP_TITULO_DIR: TBlobField
      FieldName = 'LAY_IMP_TITULO_DIR'
      Origin = 'LAY_IMP_TITULO_DIR'
    end
    object fdqryLAYOUT_COMPRALAY_IMP_AJUSTAR: TStringField
      FieldName = 'LAY_IMP_AJUSTAR'
      Origin = 'LAY_IMP_AJUSTAR'
      Size = 1
    end
    object fdqryLAYOUT_COMPRALAY_IMP_FONT: TStringField
      FieldName = 'LAY_IMP_FONT'
      Origin = 'LAY_IMP_FONT'
      Size = 30
    end
    object fdqryLAYOUT_COMPRALAY_IMP_FONT_SIZE: TIntegerField
      FieldName = 'LAY_IMP_FONT_SIZE'
      Origin = 'LAY_IMP_FONT_SIZE'
    end
    object fdqryLAYOUT_COMPRALAY_IMP_FONT_STYLE: TIntegerField
      FieldName = 'LAY_IMP_FONT_STYLE'
      Origin = 'LAY_IMP_FONT_STYLE'
    end
    object fdqryLAYOUT_COMPRALAY_IMP_FONT_COR: TStringField
      FieldName = 'LAY_IMP_FONT_COR'
      Origin = 'LAY_IMP_FONT_COR'
    end
    object fdqryLAYOUT_COMPRALAY_IMP_PADRAO: TStringField
      FieldName = 'LAY_IMP_PADRAO'
      Origin = 'LAY_IMP_PADRAO'
      Size = 1
    end
    object fdqryLAYOUT_COMPRALAY_IMP_BACKGROUND: TStringField
      FieldName = 'LAY_IMP_BACKGROUND'
      Origin = 'LAY_IMP_BACKGROUND'
    end
    object fdqryLAYOUT_COMPRALAY_IMP_COR_GRID: TStringField
      FieldName = 'LAY_IMP_COR_GRID'
      Origin = 'LAY_IMP_COR_GRID'
      Size = 1
    end
    object fdqryLAYOUT_COMPRAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLAYOUT_COMPRA: TDataSource
    AutoEdit = False
    DataSet = fdqryLAYOUT_COMPRA
    Left = 392
    Top = 424
  end
end
