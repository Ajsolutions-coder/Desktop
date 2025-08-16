inherited FrmManCotacao: TFrmManCotacao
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
      OnChange = pgcManutencaoChange
      ExplicitWidth = 1179
      ExplicitHeight = 570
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
            object lbl57: TLabel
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
            object lbl60: TLabel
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
            object Label15: TLabel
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
                    424D361200000000000036000000280000003000000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00CCD2E2FFB9BDCFFFD8D1D7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00E7E7E7FFDBDBDBFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00C8D0E1FF285A9FFF2B5899FF626F8DFFABA2AEFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00E5E5E5FF9B9B9BFF979797FF9D9D9DFFC8C8C8FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8D1
                    E3FF285EA5FF5BD3F9FF77DBF4FF26589FFF707B9BFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6
                    E6FF9B9B9BFFADADADFFB0B0B0FF979797FFABABABFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8D2E5FF2963
                    ACFF5BD5FAFF7EE3FAFF45AFF1FF1879DEFF255099FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6E6FF9D9D
                    9DFFAEAEAEFFB2B2B2FFA8A8A8FF9E9E9EFF9A9A9AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D4E7FF2967B4FF5CD5
                    FAFF7FE3FAFF45AFF1FF177FE4FF1F5AADFFC9D4E5FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6E6FF9E9E9EFFAEAE
                    AEFFB2B2B2FFA8A8A8FF9F9F9FFF9B9B9BFFE6E6E6FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D5E9FF296CBAFF5CD5FCFF7FE3
                    FAFF44AFF1FF177FE4FF1F5EB6FFC9D5E9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FF9F9F9FFFAEAEAEFFB2B2
                    B2FFA8A8A8FF9F9F9FFF9C9C9CFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00C9D6EAFF2971C1FF5CD5FCFF7EE3FAFF44AF
                    F1FF177FE4FF1F63BDFFC9D6EAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FFA0A0A0FFAEAEAEFFB2B2B2FFA8A8
                    A8FF9F9F9FFF9D9D9DFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00F7F6F7FFE7E5E6FFE6E5E6FFF4F3F3FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00447DC5FF51C3F4FF7EE3FAFF44AFEFFF177F
                    E4FF1F67C3FFC9D8ECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFF1F1F1FFF1F1F1FFF8F8F8FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00ADADADFFABABABFFB2B2B2FFA8A8A8FF9F9F
                    9FFF9E9E9EFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FDFCFCFFB6B2B6FF6A636CFF483F48FF564950FF534952FF453B45FF5C54
                    5CFFA8A3A8FFF7F7F7FFEFEDF1FFB4C2D5FF2E79C8FF3DA2E9FF1780E4FF1F6C
                    C8FFC9D9EDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FEFEFEFFD5D5D5FFA9A9A9FF929292FF939393FF939393FF909090FFA2A2
                    A2FFCDCDCDFFFAFAFAFFF4F4F4FFCECECEFF9E9E9EFFA6A6A6FF9F9F9FFF9F9F
                    9FFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEE
                    EFFF6C646EFF66574AFFAD9D6FFFFBDCACFFFFE6C4FFFFEECDFFFFF5CCFFC0C8
                    A6FF606263FF483C48FF71647FFF9CA1B6FF91A9BCFF2372CBFF1F70D2FFC9DB
                    F1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5
                    F5FFA8A8A8FF959595FFA4A4A4FFB5B5B5FFB8B8B8FFBABABAFFBABABAFFAEAE
                    AEFF989898FF949494FFA0A0A0FFA9A9A9FFA9A9A9FF9D9D9DFFA0A0A0FFE8E8
                    E8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEEEFFF5D56
                    61FF8E7753FFF2C18FFFFFCFA9FFFFD6B3FFFFE6C9FFFFEDD0FFFFF2D3FFFFF8
                    D8FFFFFCDFFF97ACA6FF453B45FF726374FFC8C1CBFFE0EEFAFFD4E3F5FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5F5FF9E9E
                    9EFF9C9C9CFFB0B0B0FFB4B4B4FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBBBB
                    BBFFBCBCBCFFA8A8A8FF909090FF9B9B9BFFD5D5D5FFF2F2F2FFEDEDEDFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007A737EFF8D73
                    4FFFEAB486FFF5BC91FFF6BD91FFFFD8B6FFFFE8CDFFFFEED2FFFFF3D7FFFFF9
                    E0FFFFFDE9FFFFFEF0FF95AEADFF463C49FFCDC9CDFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AEAEAEFF9B9B
                    9BFFADADADFFB0B0B0FFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                    BCFFBDBDBDFFBEBEBEFFA9A9A9FF909090FFDFDFDFFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9C6CBFF6F5C51FFDAA5
                    74FFEDB489FFE2A97EFFF8BF93FFFFDAB9FFFFE7CDFFFFEED5FFFFF4DAFFFFF9
                    E3FFFFFDEFFFFFFEF7FFFFFEEEFF6B7175FFA5A1A7FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDEFF979797FFA9A9
                    A9FFAEAEAEFFABABABFFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                    BCFFBEBEBEFFBFBFBFFFBEBEBEFF9C9C9CFFCBCBCBFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008F8792FFA07F52FFE1A8
                    7DFFDBA277FFDDA479FFF6BD92FFFFD7B5FFFFE7CEFFFFEDD4FFFFF2DAFFFFF7
                    E1FFFFFAE7FFFFFDEDFFFFFCE7FFCCD6C0FF5D555FFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B7B7B7FF9E9E9EFFABAB
                    ABFFA9A9A9FFAAAAAAFFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                    BCFFBDBDBDFFBEBEBEFFBDBDBDFFB2B2B2FF9F9F9FFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00706471FFC4905DFFDDA4
                    79FFD39A6FFFF8BF94FFFFD0ACFFFFDABCFFFFEBD8FFFFEBD4FFFFEED7FFFFF4
                    DDFFFFF7E1FFFFF8E1FFFFF9DEFFFFFAD7FF5D525FFFF0F0F1FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFA4A4A4FFAAAA
                    AAFFA7A7A7FFB0B0B0FFB4B4B4FFB7B7B7FFBABABAFFBABABAFFBBBBBBFFBCBC
                    BCFFBCBCBCFFBCBCBCFFBCBCBCFFBCBCBCFF969696FFF7F7F7FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007C6A78FFC0895BFFDAA1
                    76FFEFB68BFFDAA176FFE5AC81FFFDC498FFFFDCBDFFFFEFE0FFFFECD5FFFFEE
                    D6FFFFF2DAFFFFF4DAFFFFF3D8FFFFF2CFFF7D7179FFD6D5D8FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFA3A3A3FFA9A9
                    A9FFAEAEAEFFA9A9A9FFACACACFFB2B2B2FFB7B7B7FFBBBBBBFFBABABAFFBABA
                    BAFFBBBBBBFFBBBBBBFFBBBBBBFFBABABAFF9D9D9DFFE7E7E7FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007E7181FFBE8759FFD89F
                    74FFE4AB80FFFFCCA5FFFFE1CBFFFFDBBFFFFFCCA4FFFFDFC3FFFFECDBFFFFE9
                    D1FFFFECD3FFFFEDD3FFFFEDD1FFFFEFCEFF7F767BFFDAD8DBFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA2A2A2FFA8A8
                    A8FFABABABFFB4B4B4FFB8B8B8FFB7B7B7FFB3B3B3FFB8B8B8FFBBBBBBFFBABA
                    BAFFBABABAFFBABABAFFBABABAFFBABABAFF9E9E9EFFE9E9E9FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00827788FFBF8857FFD097
                    6CFFF3BA8FFFFFE1CBFFFFEEE2FFFFF9F5FFFFDABDFFFFCBA3FFFFE6D1FFFFE4
                    CBFFFFE5CBFFFFE7CDFFFFE7CCFFFFECC2FF6A5E6BFFF1F1F2FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFA2A2A2FFA6A6
                    A6FFAFAFAFFFB8B8B8FFBBBBBBFFBEBEBEFFB7B7B7FFB3B3B3FFB9B9B9FFB9B9
                    B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FF999999FFF7F7F7FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A8A0ACFFA68053FFCB92
                    67FFEBB287FFFFD9BBFFFFEADAFFFFF1E7FFFFDEC5FFF1B88DFFFFDBBFFFFFCC
                    A3FFFED3AEFFFFD8B6FFFFDDC0FFD3C594FF796F7CFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0C0FF9F9F9FFFA5A5
                    A5FFADADADFFB6B6B6FFBABABAFFBCBCBCFFB8B8B8FFAFAFAFFFB7B7B7FFB3B3
                    B3FFB5B5B5FFB6B6B6FFB7B7B7FFAEAEAEFFA9A9A9FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDCE0FF8B776FFFBF86
                    56FFD9A075FFFCC398FFFFDCC2FFFFE5D2FFFFCCA5FFFBC297FFFCC398FFECB3
                    88FFF3BA8EFFFFC99EFFFCD1A0FF8C8171FFBCB8BEFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FF9E9E9EFFA2A2
                    A2FFA9A9A9FFB1B1B1FFB7B7B7FFB9B9B9FFB4B4B4FFB1B1B1FFB1B1B1FFADAD
                    ADFFAFAFAFFFB3B3B3FFB3B3B3FF9F9F9FFFD4D4D4FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00ABA4AFFF9D7E
                    5CFFC0885CFFDBA277FFEEB58AFFFBC297FFF6BD92FFEEB58AFFD1986DFFDDA4
                    79FFF1B88DFFF4BE91FFB09F77FF847A89FFFCFDFDFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BFBFBFFF9F9F
                    9FFFA3A3A3FFA9A9A9FFAEAEAEFFB1B1B1FFB0B0B0FFAEAEAEFFA7A7A7FFAAAA
                    AAFFAFAFAFFFB0B0B0FFA5A5A5FFADADADFFFEFEFEFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF9C92
                    9FFFA0825FFFBF8857FFCD9469FFD69D72FFDDA479FFDBA277FFE3AA7FFFEAB1
                    86FFDFAC7BFFAB976FFF857988FFE9E8EBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFFB0B0
                    B0FFA0A0A0FFA2A2A2FFA6A6A6FFA8A8A8FFAAAAAAFFA9A9A9FFABABABFFADAD
                    ADFFABABABFFA4A4A4FFA7A7A7FFF1F1F1FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
                    FAFFB2ABB5FF98867DFFAD875AFFC38C5BFFBC8558FFC28B5DFFCF9967FFBA96
                    68FF958475FF968F9BFFEDECEFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
                    FBFFC1C1C1FFA2A2A2FFA1A1A1FFA3A3A3FFA2A2A2FFA3A3A3FFA6A6A6FFA4A4
                    A4FFA1A1A1FFB3B3B3FFF3F3F3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00E4E0E4FFB7AFBAFF9D91A0FF9F919DFFA1939DFF968B9BFFA69F
                    ABFFD7D3D8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00E8E8E8FFC4C4C4FFACACACFFA6A6A6FFA6A6A6FFA9A9A9FFBBBB
                    BBFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                  OptionsImage.NumGlyphs = 2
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
                    424D361200000000000036000000280000003000000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00E0E0E0FFABABABFFB8B8B8FFC6C6C6FFCECE
                    CEFFCECECEFFCACACAFFC3C3C3FFBABABAFFB0B0B0FFAAAAAAFFE0E0E0FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00EFEFEFFFC9C9C9FFBABABAFFB3B3B3FFB3B3
                    B3FFB3B3B3FFB2B2B2FFB0B0B0FFB0B0B0FFB8B8B8FFC9C9C9FFEFEFEFFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00919191FFEBEBEBFFFCFCFCFFF4F4F4FFECEC
                    ECFFE2E2E2FFDADADAFFD1D1D1FFCACACAFFC5C5C5FFC6C6C6FF8B8B8BFFAEAE
                    AEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFBBBBBBFFBFBFBFFFBDBDBDFFBBBB
                    BBFFB8B8B8FFB7B7B7FFB5B5B5FFB3B3B3FFB1B1B1FFB2B2B2FFA4A4A4FFCBCB
                    CBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FCFCFCFFC0C0C0FFB3B3B3FFA8CEB2FF3DB663FF3DBB69FF44C0
                    74FF97CAACFF61C78BFF47C378FF42BE6FFF4DB770FFA2AEA6FFACACACFF9595
                    95FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FEFEFEFFDBDBDBFFACACACFFAEAEAEFF9C9C9CFF9D9D9DFF9F9F
                    9FFFABABABFFA4A4A4FFA0A0A0FF9E9E9EFF9F9F9FFFA9A9A9FFABABABFFA6A6
                    A6FFD0D0D0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00E6E6E6FFAEAEAEFFE0E0E0FF4FB468FF3AB45CFF39B661FF3FBC
                    6AFF91C3A3FF5CC182FF41BE6EFF3DBA67FF40B363FF5CAE72FFD9D9D9FFA2A2
                    A2FF9F9F9FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00F1F1F1FFB7B7B7FFB8B8B8FF9F9F9FFF9C9C9CFF9C9C9CFF9E9E
                    9EFFA9A9A9FFA3A3A3FF9F9F9FFF9D9D9DFF9C9C9CFFA0A0A0FFB6B6B6FFA8A8
                    A8FFB6B6B6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00BCBCBCFFCACACAFFC7D5CAFF44B15CFF69C280FFB0D9BCFFA6CF
                    B3FFBACABFFFA6C3B0FF6FBD88FF83BE95FF4BB167FF2CA94AFFBCCBBFFFCACA
                    CAFF838383FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00D8D8D8FFB2B2B2FFB3B3B3FF9C9C9CFFA3A3A3FFB0B0B0FFAEAE
                    AEFFB0B0B0FFACACACFFA4A4A4FFA7A7A7FF9D9D9DFF979797FFB0B0B0FFB2B2
                    B2FFA1A1A1FFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00F9F9F9FFA0A0A0FFD4D4D4FF9CC6A3FF30A747FF36AC50FFC7E3CDFFE3E9
                    E4FFE2E2E2FFDADADAFFC9CFCBFFADC4B2FF2DA94AFF27A542FF8ABE93FFD4D4
                    D4FF858585FFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FCFCFCFFBEBEBEFFB5B5B5FFABABABFF989898FF9A9A9AFFB4B4B4FFBABA
                    BAFFB8B8B8FFB7B7B7FFB3B3B3FFAEAEAEFF989898FF979797FFA8A8A8FFB5B5
                    B5FFA1A1A1FFDCDCDCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00DFDFDFFFA8A8A8FFD5D5D5FF96C59DFF2FA441FF2FA645FF43AF59FFE2E8
                    E4FFE2E2E2FFDADADAFFD0D1D0FF51AF65FF24A23DFF23A039FF8ABA91FFD5D5
                    D5FF9B9B9BFFA9A9A9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00EEEEEEFFB6B6B6FFB5B5B5FFAAAAAAFF979797FF989898FF9B9B9BFFB9B9
                    B9FFB8B8B8FFB7B7B7FFB4B4B4FF9E9E9EFF959595FF959595FFA7A7A7FFB5B5
                    B5FFA6A6A6FFCECECEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00C9C9C9FFB9B9B9FFD5D5D5FFC1D6C4FF31A13FFF279F39FFA1D2A9FFEBEB
                    EBFFE2E2E2FFD9D9D9FFD0D0D0FF9ABDA0FF38A248FF2F9F3EFFBBC3BCFFD5D5
                    D5FFB3B3B3FF939393FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00E0E0E0FFB3B3B3FFB5B5B5FFB2B2B2FF969696FF959595FFADADADFFBABA
                    BAFFB8B8B8FFB6B6B6FFB4B4B4FFA9A9A9FF989898FF969696FFAFAFAFFFB5B5
                    B5FFACACACFFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00ABABABFFC8C8C8FFD8D8D8FFD1DDD2FFD0E3D2FFD5EBD8FFA5D2AAFF59B1
                    64FFDDE0DEFFB5CEB9FF43A651FF3BA148FF8EB292FFA3BAA6FFC6C6C6FFD8D8
                    D8FFC7C7C7FF7E7E7EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00CACACAFFB2B2B2FFB6B6B6FFB5B5B5FFB6B6B6FFB8B8B8FFADADADFF9F9F
                    9FFFB7B7B7FFB0B0B0FF9A9A9AFF999999FFA6A6A6FFABABABFFB2B2B2FFB6B6
                    B6FFB1B1B1FFADADADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8
                    F8FFA0A0A0FFD3D3D3FFDADADAFFE6E6E6FFF0F0F0FF64B569FF108F1AFF1191
                    1DFF89BF8EFF8ABD8FFF12911EFF11901CFF309737FFBEC0BEFFC8C8C8FFD9D9
                    D9FFD3D3D3FF888888FFF8F8F8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
                    FBFFB9B9B9FFB4B4B4FFB6B6B6FFB9B9B9FFBCBCBCFFA0A0A0FF8F8F8FFF8F8F
                    8FFFA7A7A7FFA7A7A7FF909090FF8F8F8FFF959595FFAFAFAFFFB2B2B2FFB6B6
                    B6FFB4B4B4FFA7A7A7FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00ECEC
                    ECFFA5A5A5FFD6D6D6FFDCDCDCFFE6E6E6FFF2F2F2FFACD6AEFF08880DFF0B8A
                    11FF1A9020FF28962EFF0B8B12FF0A8A10FF63A365FFACBDACFFCCCCCCFFDADA
                    DAFFD6D6D6FF9D9D9DFFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00F0F0
                    F0FFAFAFAFFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFAFAFAFFF8D8D8DFF8E8E
                    8EFF909090FF949494FF8E8E8EFF8E8E8EFF9E9E9EFFADADADFFB3B3B3FFB6B6
                    B6FFB5B5B5FFA8A8A8FFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDF
                    DFFFB3B3B3FFD7D7D7FFDDDDDDFFE6E6E6FFF3F3F3FFFBFCFBFF4FA64FFF0383
                    04FF038305FF188C19FF1A8C1BFF439A44FFBCBEBCFFC4C4C4FFCECECEFFDADA
                    DAFFD7D7D7FFB3B3B3FFDFDFDFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00E1E1
                    E1FFACACACFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFF9B9B9BFF8C8C
                    8CFF8B8B8BFF909090FF909090FF989898FFAFAFAFFFB1B1B1FFB4B4B4FFB6B6
                    B6FFB5B5B5FFACACACFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3
                    D3FFBCBCBCFFDADADAFFDDDDDDFFE5E5E5FFF4F4F4FFFCFCFCFFF0F2F0FFC9DC
                    C9FFC6D6C6FFC3D1C3FFCACECAFFC8C8C8FFBFBFBFFFC5C5C5FFD1D1D1FFDBDB
                    DBFFDADADAFFBCBCBCFFD3D3D3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2
                    D2FFAFAFAFFFB6B6B6FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFFBCBCBCFFB4B4
                    B4FFB2B2B2FFB2B2B2FFB3B3B3FFB2B2B2FFAFAFAFFFB2B2B2FFB5B5B5FFB6B6
                    B6FFB6B6B6FFAFAFAFFFD2D2D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
                    C8FFC2C2C2FFDEDEDEFFDBDBDBFFE8E8E8FFE2EDE3FFABD5B1FF81C18DFF7BBC
                    89FF59AC6DFF5AAB6FFF79B789FF7EB88CFF9BC2A4FFC8D3CAFFD8D8D8FFDBDB
                    DBFFDEDEDEFFC2C2C2FFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C5C5
                    C5FFB0B0B0FFB7B7B7FFB6B6B6FFBABABAFFB9B9B9FFAEAEAEFFA6A6A6FFA5A5
                    A5FF9E9E9EFF9F9F9FFFA4A4A4FFA5A5A5FFAAAAAAFFB3B3B3FFB6B6B6FFB6B6
                    B6FFB7B7B7FFB0B0B0FFC5C5C5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C1C1
                    C1FFC9C9C9FFE9ECE9FF8BBC90FF50A85AFF359D45FF5CAE69FF5EAE6DFF5DAC
                    6EFF50A465FF4EA364FF59A46CFF5AA36BFF57A068FF459856FF569D63FF94BD
                    99FFE6EAE7FFC9C9C9FFC1C1C1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B9B9
                    B9FFB2B2B2FFBABABAFFA7A7A7FF9C9C9CFF979797FF9E9E9EFF9F9F9FFF9F9F
                    9FFF9C9C9CFF9C9C9CFF9E9E9EFF9E9E9EFF9D9D9DFF999999FF9C9C9CFFA8A8
                    A8FFB9B9B9FFB2B2B2FFB9B9B9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
                    C8FFC6D9C6FF2F9836FF4CA954FF5AAD64FF47A755FF6FB47AFF86B890FF89B3
                    92FF9EB2A3FF95AA9BFF79A083FF6F9B7AFF569665FF368F49FF549B5FFF5097
                    58FF2F8236FFBDCFBEFFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B3B3
                    B3FFB3B3B3FF959595FFA2A2A2FF9E9E9EFF9A9A9AFFA2A2A2FFA6A6A6FFA6A6
                    A6FFA9A9A9FFA7A7A7FFA2A2A2FFA0A0A0FF9C9C9CFF969696FF9B9B9BFF9A9A
                    9AFF939393FFB0B0B0FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D0D9
                    D0FF1C8F21FF51AA57FF69B66FFF9FC7A4FFD5DBD6FFDDDDDDFFD5D5D5FFCBCB
                    CBFFC1C1C1FFB6B6B6FFACACACFFA1A1A1FF989898FF8F9390FF6B8D70FF5797
                    5EFF4B9351FF17731DFFC8D2C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B4B4
                    B4FF919191FF9C9C9CFFA6A6A6FFABABABFFB5B5B5FFB7B7B7FFB5B5B5FFB2B2
                    B2FFB0B0B0FFADADADFFABABABFFA8A8A8FFA6A6A6FFA4A4A4FF9E9E9EFF9B9B
                    9BFF999999FF8D8D8DFFB2B2B2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF0076B3
                    79FF2B9831FF8FC392FFE7E9E7FFDFDFDFFFE2E2E2FFE4E4E4FFDCDCDCFFD4D4
                    D4FFCACACAFFBFBFBFFFB5B5B5FFAAAAAAFFA1A1A1FF999999FF959595FF9393
                    93FF82A785FF2F8234FF649A66FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A2A2
                    A2FF949494FFACACACFFD5D5D5FFB7B7B7FFB8B8B8FFB9B9B9FFB7B7B7FFB5B5
                    B5FFB2B2B2FFAFAFAFFFADADADFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5A5FFA4A4
                    A4FFA3A3A3FF939393FF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00439C
                    46FF38953CFF5A935EFFEAEAEAFFE2E2E2FFE5E5E5FFE8E8E8FFE3E3E3FFDBDB
                    DBFFD2D2D2FFC8C8C8FFBEBEBEFFB3B3B3FFA9A9A9FFA1A1A1FF9B9B9BFF9797
                    97FF5A835EFF3E8242FF307C32FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009898
                    98FF969696FFA0A0A0FFD6D6D6FFB8B8B8FFB9B9B9FFBABABAFFB8B8B8FFB6B6
                    B6FFB4B4B4FFB2B2B2FFAFAFAFFFACACACFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5
                    A5FF9A9A9AFF959595FF929292FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00428D45FF0A640FFF2A7931FFC2D1C4FFE6E6E6FFE9E9E9FFE6E6E6FFE0E0
                    E0FFD8D8D8FFCFCFCFFFC5C5C5FFBABABAFFB0B0B0FFA7A7A7FF8E9A90FF3071
                    39FF125C19FF356F37FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF009C9C9CFF8A8A8AFF919191FFB1B1B1FFB9B9B9FFBABABAFFB9B9B9FFB8B8
                    B8FFB6B6B6FFB3B3B3FFB1B1B1FFAEAEAEFFACACACFFA9A9A9FFA4A4A4FF9292
                    92FF8B8B8BFF989898FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00F4F8F4FF2B772FFF0B6813FF0E6E19FF227D30FF559B61FF84B68EFF99C0
                    A2FFCFD7D1FFCCD0CCFF8CB495FF76A782FF4C915DFF267C38FF166E26FF1465
                    1FFF286A2EFFEFF3EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FAFAFAFF9A9A9AFF8B8B8BFF8C8C8CFF919191FF9C9C9CFFA6A6A6FFAAAA
                    AAFFB4B4B4FFB3B3B3FFA7A7A7FFA2A2A2FF9A9A9AFF929292FF8E8E8EFF8C8C
                    8CFF969696FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF0066A16BFF10701BFF10741FFF127A25FF15802BFF1785
                    30FF198834FF1A8A37FF1B8A37FF1A8635FF197F31FF18772CFF176F27FF5F96
                    67FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00B7B7B7FF8D8D8DFF8D8D8DFF8E8E8EFF909090FF9191
                    91FF919191FF929292FF929292FF919191FF909090FF8F8F8FFF8F8F8FFFB1B1
                    B1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00F4F9F5FF84B88CFF3F944FFF278A3BFF218A
                    39FF198834FF1A8A37FF248F3FFF2A8F43FF439757FF84B78FFFEFF5F0FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFC4C4C4FFA4A4A4FF999999FF9696
                    96FF919191FF929292FF979797FF999999FFA5A5A5FFC4C4C4FFF8F8F8FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                  OptionsImage.NumGlyphs = 2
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
                    424D361200000000000036000000280000003000000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F6FAFFE1DCEBFFD5CC
                    E2FFDDD7E8FFF9F8FBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFEBEBEBFFE2E2
                    E2FFE8E8E8FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F4F7FFA799C3FF7359A0FF7458
                    A1FF795EA3FF9A87BCFFE5E1EFFFFEFDFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F7FFC5C5C5FF9F9F9FFF9E9E
                    9EFFA2A2A2FFBABABAFFEEEEEEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00F8F8F8FFAAA8B2FF7C6C9DFF866AB3FF977B
                    BFFF8D6EB9FF8164B1FF836DB4FFE8E4F2FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00F4F4F4FFB3B3B3FFA0A0A0FFA2A2A2FFA6A6
                    A6FFA4A4A4FFA1A1A1FFABABABFFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FBFBFBFFDEDDDCFFC3C3C3FF939393FF929094FFBAB1
                    CAFFAE99D8FF9277CCFF8067BEFF9B8CCBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00F7F7F7FFC0C0C0FFB0B0B0FFA4A4A4FFA4A4A4FFAFAF
                    AFFFADADADFFA7A7A7FFA3A3A3FFBEBEBEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FAFDFFFFC8D6DEFFBAB9B9FF8C8C8CFF626262FF818182FFCACA
                    CDFFEEECF6FF9A88DBFF836ED4FF7C6BC8FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FDFDFDFFCACACAFFAFAFAFFFA3A3A3FF989898FFA0A0A0FFB2B2
                    B2FFBCBCBCFFAAAAAAFFA5A5A5FFAAAAAAFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00F9FDFFFF83C8F4FF1697F0FF449EE3FF86ACCEFFB1B1B4FFABABAFFF9191
                    94FFBABABEFFA8A6B1FF7D6FD9FF7064D3FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FDFDFDFFCECECEFFA2A2A2FFA9A9A9FFB3B3B3FFACACACFFABABABFFA4A4
                    A4FFAEAEAEFFAAAAAAFFA5A5A5FFA4A4A4FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFD
                    FFFF8CCDF4FF2099EEFF289AF5FF2C9CFCFF3BA3FEFF8EC9FDFFE4EAF4FFAEAE
                    B1FF6C6C6EFF6F6F71FF5D5A8CFF675FDDFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFD
                    FDFFD1D1D1FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7A7FFBABABAFFBABABAFFABAB
                    ABFF9B9B9BFF9B9B9BFF9A9A9AFFA3A3A3FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFDFFFF8BCC
                    F4FF1F99F0FF289AF5FF309DFAFF39A0FEFF41A4FFFF50AFFFFF7DBEEEFFA6A9
                    AEFF5F5F60FF39393AFF3D3D3CFF7472D9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFFD1D1
                    D1FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7A7FFA8A8A8FFACACACFFB2B2B2FFAAAA
                    AAFF979797FF8E8E8EFF8F8F8FFFB0B0B0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008CCDF5FF1F99
                    EFFF289AF5FF319CFAFF399FFEFF42A4FFFF4FAEFEFF59B8FCFF6CC5F8FF6BA9
                    C7FF4B4A4AFF2B2B2BFF5C5C5CFFF7F7FCFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2D2FFA3A3
                    A3FFA4A4A4FFA5A5A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFB2B2B2FFA9A9
                    A9FF929292FF8A8A8AFF9E9E9EFFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008ECEF4FF1E99EEFF279B
                    F5FF309CFAFF389FFEFF43A4FFFF4DADFFFF59B8FAFF64C2F7FF71CCF6FF8DD5
                    F4FF5D7F87FF797978FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2D2FFA3A3A3FFA4A4
                    A4FFA5A5A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFADADADFFAEAEAEFFB8B8
                    B8FF9E9E9EFFB5B5B5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0090CEF4FF1E9AEFFF279BF5FF309D
                    FAFF399FFDFF42A5FFFF4EADFFFF58B7FBFF64C0F7FF70CAF6FF84D6F8FF8CDB
                    FFFFDFEFF7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3D3FFA3A3A3FFA4A4A4FFA5A5
                    A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFACACACFFAEAEAEFFB1B1B1FFB3B3
                    B3FFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF0097D1F6FF1E9AEDFF269BF4FF2F9DFAFF389F
                    FDFF41A4FFFF4DACFFFF57B6FCFF63C0F7FF6FC9F5FF83D6F8FF8FDBFEFFB7E4
                    FFFFFEFFFFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00D6D6D6FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7
                    A7FFA8A8A8FFAAAAAAFFABABABFFACACACFFAEAEAEFFB1B1B1FFB3B3B3FFD6D6
                    D6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF009ED5F6FF1F9BEEFF259BF3FF2E9DF8FF369FFDFF3EA3
                    FFFF49ABFFFF55B4FCFF61BEF9FF6BC8F6FF7CD3F7FF90DCFDFFB1E2FFFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00D8D8D8FFA4A4A4FFA4A4A4FFA5A5A5FFA6A6A6FFA8A8
                    A8FFA9A9A9FFABABABFFACACACFFAEAEAEFFB0B0B0FFB3B3B3FFD0D0D0FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00A3D7F5FF1E99ECFF239AF2FF2C9CF7FF359EFCFF3DA1FFFF48A8
                    FFFF54B2FCFF5FBDF9FF6BC5F6FF7AD0F7FF8DDBFCFFACE1FFFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00DCDCDCFFA5A5A5FFA3A3A3FFA5A5A5FFA6A6A6FFA7A7A7FFA9A9
                    A9FFAAAAAAFFACACACFFADADADFFB0B0B0FFB3B3B3FFCCCCCCFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00C2E6FAFF46B2F1FF30A3F3FF2498F6FF319CFBFF3CA1FFFF46A8FFFF52B0
                    FDFF5EBBF9FF69C5F6FF79D0F6FF8EDAFCFFA8E0FFFFFEFFFFFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00E2E2E2FFAAAAAAFFA5A5A5FFA4A4A4FFA6A6A6FFA7A7A7FFA9A9A9FFAAAA
                    AAFFACACACFFADADADFFAFAFAFFFB3B3B3FFC9C9C9FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D5F1
                    FFFFB0E5FFFFAFE4FDFFA1DDFDFF79C8FDFF42A5FFFF44A5FFFF51B1FDFF5CBB
                    F9FF68C4F6FF79CFF5FF8DDAFDFFA6E0FFFFF9FDFFFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E3E3
                    E3FFB7B7B7FFB6B6B6FFB4B4B4FFAFAFAFFFA8A8A8FFA8A8A8FFAAAAAAFFACAC
                    ACFFADADADFFAFAFAFFFB3B3B3FFC7C7C7FFFCFCFCFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B1E6
                    FFFFC6F0FFFFDCF9FFFFDDFAFFFFC8F0FFFF97D7FFFF5EB8FCFF5BB9F9FF67C4
                    F5FF79D1F7FF8DDAFCFFA4DFFFFFF4FBFFFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C4C4
                    C4FFB9B9B9FFBCBCBCFFBCBCBCFFB9B9B9FFB3B3B3FFACACACFFABABABFFADAD
                    ADFFB0B0B0FFB2B2B2FFC5C5C5FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B4E8
                    FFFFBCEDFFFFD0F6FFFFD6F8FFFFD8F8FFFFC8F2FFFF98DAFEFF6EC8F7FF75CE
                    F5FF8DDBFCFFA1DEFFFFEFF8FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9C9
                    C9FFB8B8B8FFBBBBBBFFBBBBBBFFBBBBBBFFBABABAFFB4B4B4FFAEAEAEFFAFAF
                    AFFFB3B3B3FFC4C4C4FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFFFFA6DB
                    F2FFC0F5FFFFC6F5FFFFC5F2FFFFCAF4FFFFCEF5FFFFBAEDFFFF90DAFBFF8CDB
                    FDFF9DDCFFFFEDF9FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0
                    C0FFB9B9B9FFBABABAFFB9B9B9FFBABABAFFBABABAFFB8B8B8FFB3B3B3FFB3B3
                    B3FFC2C2C2FFF4F4F4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9FAFBFF889B
                    A2FFA2C4CFFFB9ECFAFFBCF2FFFFBBEFFFFFC1F1FFFFBEEFFFFFA1E3FFFF99DB
                    FFFFE8F7FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFFA5A5
                    A5FFAFAFAFFFB7B7B7FFB9B9B9FFB8B8B8FFB9B9B9FFB9B9B9FFB5B5B5FFC1C1
                    C1FFF2F2F2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F6F7F8FF948B
                    87FF787A7AFF95B9C3FFB6F1FFFFB3EEFFFFB3EEFFFFB5EFFFFFA7E2FFFFE4F5
                    FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9F9F9FFA3A3
                    A3FF9E9E9EFFACACACFFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFC1C1C1FFEFEF
                    EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EEF0F0FF8988
                    87FF4B4544FF607479FF95D1E4FFA4EBFFFF99E2FFFF97E1FFFFDBF3FFFFFEFF
                    FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F4F4F4FFA2A2
                    A2FF919191FF9B9B9BFFB0B0B0FFB6B6B6FFB4B4B4FFB4B4B4FFE8E8E8FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D0CFCFFF3939
                    39FF454133FF869297FFD0E9F3FFE4F8FFFFF4FCFFFFFBFEFFFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E4E4E4FF8E8E
                    8EFF9C9C9CFFBEBEBEFFE3E3E3FFEEEEEEFFF8F8F8FFFDFDFDFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8F8FFFBFB
                    FAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FCFCFCFFFDFD
                    FDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                  OptionsImage.NumGlyphs = 2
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
                    424D361200000000000036000000280000003000000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A471FF58A4
                    71FF58A471FF58A471FF58A471FF58A471FF58A471FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFF9E9E9EFF9E9E
                    9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A370FF85BD9DFF85BD
                    9DFF85BD9DFF85BD9DFF85BD9DFF85BD9DFF56A26EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA7A7A7FFA7A7
                    A7FFA7A7A7FFA7A7A7FFA7A7A7FFA7A7A7FF9D9D9DFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0056A26CFF84D5B1FF5ED0
                    9DFF5ED09DFF5ED09DFF5ED09DFF70C79CFF53A06AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFABABABFFA6A6
                    A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FF9D9D9DFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0053A069FF8CD8B6FF62D1
                    9FFF62D19FFF62D19FFF62D19FFF73C89EFF509E67FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFACACACFFA6A6
                    A6FFA6A6A6FFA6A6A6FFA6A6A6FFA7A7A7FF9C9C9CFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00509D65FF92DBBAFF67D2
                    A2FF67D2A2FF67D2A2FF67D2A2FF75C9A0FF4D9B63FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFADADADFFA7A7
                    A7FFA7A7A7FFA7A7A7FFA7A7A7FFA7A7A7FF9B9B9BFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004D9A60FF97DDBEFF6CD3
                    A5FF6CD3A5FF6CD3A5FF6CD3A5FF7ACBA2FF4A985EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFAEAEAEFFA8A8
                    A8FFA8A8A8FFA8A8A8FFA8A8A8FFA8A8A8FF9A9A9AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0049975CFF99DEC0FF72D5
                    A8FF72D5A8FF72D5A8FF72D5A8FF7FCBA5FF46955AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009B9B9BFFAFAFAFFFA9A9
                    A9FFA9A9A9FFA9A9A9FFA9A9A9FFA9A9A9FF999999FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00459357FF9ADFC0FF78D6
                    ACFF78D6ACFF78D6ACFF78D6ACFF84CDA9FF429155FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A9A9AFFAFAFAFFFAAAA
                    AAFFAAAAAAFFAAAAAAFFAAAAAAFFAAAAAAFF989898FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A370FF56A2
                    6CFF53A069FF509D65FF4D9A60FF49975CFF459357FF3E8E50FF98DEBFFF7ED8
                    B0FF7ED8B0FF7ED8B0FF7ED8B0FF8ACFABFF3E8E50FF429155FF46955AFF4A98
                    5EFF4D9B63FF509E67FF53A06AFF56A26EFF58A471FF9E9E9EFF9E9E9EFF9F9F
                    9FFF9E9E9EFF9D9D9DFF9C9C9CFF9B9B9BFF9A9A9AFF979797FFAFAFAFFFABAB
                    ABFFABABABFFABABABFFABABABFFABABABFF979797FF989898FF999999FF9A9A
                    9AFF9B9B9BFF9C9C9CFF9D9D9DFF9D9D9DFF9E9E9EFF58A471FFA7E6CAFF74CA
                    A0FF72C89DFF74C99FFF78CBA1FF7ECBA4FF82CCA8FF88CFAAFF8ED0ADFF85DA
                    B4FF85DAB4FF85DAB4FF85DAB4FF77C9A0FF72C89DFF74C99FFF78CBA1FF7ECB
                    A4FF82CCA8FF88CFAAFF8ED0ADFF85BD9DFF58A471FF9E9E9EFFB1B1B1FFA7A7
                    A7FFA7A7A7FFA7A7A7FFA8A8A8FFA9A9A9FFA9A9A9FFAAAAAAFFABABABFFACAC
                    ACFFACACACFFACACACFFACACACFFA8A8A8FFA7A7A7FFA7A7A7FFA8A8A8FFA9A9
                    A9FFA9A9A9FFAAAAAAFFABABABFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF8CDC
                    B8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDC
                    B8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDC
                    B8FF8CDCB8FF8CDCB8FF8CDCB8FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFADAD
                    ADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADAD
                    ADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADAD
                    ADFFADADADFFADADADFFADADADFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF93DD
                    BCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DD
                    BCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DD
                    BCFF93DDBCFF93DDBCFF93DDBCFF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAEAE
                    AEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAE
                    AEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAE
                    AEFFAEAEAEFFAEAEAEFFAEAEAEFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF99DF
                    C0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DF
                    C0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DF
                    C0FF99DFC0FF99DFC0FF99DFC0FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAFAF
                    AFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAF
                    AFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAF
                    AFFFAFAFAFFFAFAFAFFFAFAFAFFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFFA0E1
                    C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1
                    C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1
                    C4FFA0E1C4FFA0E1C4FFA0E1C4FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFB0B0
                    B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
                    B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
                    B0FFB0B0B0FFB0B0B0FFB0B0B0FFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF94DD
                    BDFF98DEBFFF9ADFC0FF99DEC0FF97DDBEFF92DBBAFF8CD8B6FF84D5B1FFA7E3
                    C8FFA7E3C8FFA7E3C8FFA7E3C8FF7AD0A6FF9ADFC0FF9ADFC0FF99DEC0FF97DD
                    BEFF92DBBAFF8CD8B6FF84D5B1FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAEAE
                    AEFFAFAFAFFFAFAFAFFFAFAFAFFFAEAEAEFFADADADFFACACACFFABABABFFB1B1
                    B1FFB1B1B1FFB1B1B1FFB1B1B1FFA9A9A9FFAFAFAFFFAFAFAFFFAFAFAFFFAEAE
                    AEFFADADADFFACACACFFABABABFFA7A7A7FF9E9E9EFF58A471FF56A26EFF53A0
                    6AFF509E67FF4D9B63FF4A985EFF46955AFF429155FF3E8E50FF8CD8B6FFADE5
                    CCFFADE5CCFFADE5CCFFADE5CCFF80D1A9FF3E8E50FF459357FF49975CFF4D9A
                    60FF509D65FF53A069FF56A26CFF58A370FF58A471FF9E9E9EFF9D9D9DFF9D9D
                    9DFF9C9C9CFF9B9B9BFF9A9A9AFF999999FF989898FF979797FFACACACFFB2B2
                    B2FFB2B2B2FFB2B2B2FFB2B2B2FFAAAAAAFF979797FF9A9A9AFF9B9B9BFF9C9C
                    9CFF9D9D9DFF9E9E9EFF9F9F9FFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00459357FF92DBBAFFB3E6
                    D0FFB3E6D0FFB3E6D0FFB3E6D0FF87D1ACFF429155FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A9A9AFFADADADFFB3B3
                    B3FFB3B3B3FFB3B3B3FFB3B3B3FFABABABFF989898FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0049975CFF97DDBEFFB9E8
                    D3FFB9E8D3FFB9E8D3FFB9E8D3FF8CD2AEFF46955AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009B9B9BFFAEAEAEFFB4B4
                    B4FFB4B4B4FFB4B4B4FFB4B4B4FFABABABFF999999FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004D9A60FF99DEC0FFBEE9
                    D6FFBEE9D6FFBEE9D6FFBEE9D6FF91D3B1FF4A985EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFAFAFAFFFB5B5
                    B5FFB5B5B5FFB5B5B5FFB5B5B5FFACACACFF9A9A9AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00509D65FF9ADFC0FFC3EA
                    D9FFC3EAD9FFC3EAD9FFC3EAD9FF96D3B2FF4D9B63FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFAFAFAFFFB5B5
                    B5FFB5B5B5FFB5B5B5FFB5B5B5FFACACACFF9B9B9BFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0053A069FF98DEBFFFC7EB
                    DBFFC7EBDBFFC7EBDBFFC7EBDBFF9BD4B5FF509E67FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFAFAFAFFFB6B6
                    B6FFB6B6B6FFB6B6B6FFB6B6B6FFADADADFF9C9C9CFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0056A26CFF94DDBDFFCAEC
                    DDFFCAECDDFFCAECDDFFCAECDDFF9ED5B7FF53A06AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFAEAEAEFFB6B6
                    B6FFB6B6B6FFB6B6B6FFB6B6B6FFAEAEAEFF9D9D9DFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A370FFA7E6CAFFA7E6
                    CAFFA7E6CAFFA7E6CAFFA7E6CAFFA7E6CAFF56A26EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFB1B1B1FFB1B1
                    B1FFB1B1B1FFB1B1B1FFB1B1B1FFB1B1B1FF9D9D9DFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A471FF58A4
                    71FF58A471FF58A471FF58A471FF58A471FF58A471FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFF9E9E9EFF9E9E
                    9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                  OptionsImage.ImageIndex = 0
                  OptionsImage.NumGlyphs = 2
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
                424D361200000000000036000000280000003000000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00CCD2E2FFB9BDCFFFD8D1D7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00E7E7E7FFDBDBDBFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00C8D0E1FF285A9FFF2B5899FF626F8DFFABA2AEFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00E5E5E5FF9B9B9BFF979797FF9D9D9DFFC8C8C8FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8D1
                E3FF285EA5FF5BD3F9FF77DBF4FF26589FFF707B9BFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6
                E6FF9B9B9BFFADADADFFB0B0B0FF979797FFABABABFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8D2E5FF2963
                ACFF5BD5FAFF7EE3FAFF45AFF1FF1879DEFF255099FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6E6FF9D9D
                9DFFAEAEAEFFB2B2B2FFA8A8A8FF9E9E9EFF9A9A9AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D4E7FF2967B4FF5CD5
                FAFF7FE3FAFF45AFF1FF177FE4FF1F5AADFFC9D4E5FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6E6FF9E9E9EFFAEAE
                AEFFB2B2B2FFA8A8A8FF9F9F9FFF9B9B9BFFE6E6E6FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D5E9FF296CBAFF5CD5FCFF7FE3
                FAFF44AFF1FF177FE4FF1F5EB6FFC9D5E9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FF9F9F9FFFAEAEAEFFB2B2
                B2FFA8A8A8FF9F9F9FFF9C9C9CFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00C9D6EAFF2971C1FF5CD5FCFF7EE3FAFF44AF
                F1FF177FE4FF1F63BDFFC9D6EAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FFA0A0A0FFAEAEAEFFB2B2B2FFA8A8
                A8FF9F9F9FFF9D9D9DFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00F7F6F7FFE7E5E6FFE6E5E6FFF4F3F3FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00447DC5FF51C3F4FF7EE3FAFF44AFEFFF177F
                E4FF1F67C3FFC9D8ECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFF1F1F1FFF1F1F1FFF8F8F8FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00ADADADFFABABABFFB2B2B2FFA8A8A8FF9F9F
                9FFF9E9E9EFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FDFCFCFFB6B2B6FF6A636CFF483F48FF564950FF534952FF453B45FF5C54
                5CFFA8A3A8FFF7F7F7FFEFEDF1FFB4C2D5FF2E79C8FF3DA2E9FF1780E4FF1F6C
                C8FFC9D9EDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FEFEFEFFD5D5D5FFA9A9A9FF929292FF939393FF939393FF909090FFA2A2
                A2FFCDCDCDFFFAFAFAFFF4F4F4FFCECECEFF9E9E9EFFA6A6A6FF9F9F9FFF9F9F
                9FFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEE
                EFFF6C646EFF66574AFFAD9D6FFFFBDCACFFFFE6C4FFFFEECDFFFFF5CCFFC0C8
                A6FF606263FF483C48FF71647FFF9CA1B6FF91A9BCFF2372CBFF1F70D2FFC9DB
                F1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5
                F5FFA8A8A8FF959595FFA4A4A4FFB5B5B5FFB8B8B8FFBABABAFFBABABAFFAEAE
                AEFF989898FF949494FFA0A0A0FFA9A9A9FFA9A9A9FF9D9D9DFFA0A0A0FFE8E8
                E8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEEEFFF5D56
                61FF8E7753FFF2C18FFFFFCFA9FFFFD6B3FFFFE6C9FFFFEDD0FFFFF2D3FFFFF8
                D8FFFFFCDFFF97ACA6FF453B45FF726374FFC8C1CBFFE0EEFAFFD4E3F5FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5F5FF9E9E
                9EFF9C9C9CFFB0B0B0FFB4B4B4FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBBBB
                BBFFBCBCBCFFA8A8A8FF909090FF9B9B9BFFD5D5D5FFF2F2F2FFEDEDEDFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007A737EFF8D73
                4FFFEAB486FFF5BC91FFF6BD91FFFFD8B6FFFFE8CDFFFFEED2FFFFF3D7FFFFF9
                E0FFFFFDE9FFFFFEF0FF95AEADFF463C49FFCDC9CDFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AEAEAEFF9B9B
                9BFFADADADFFB0B0B0FFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                BCFFBDBDBDFFBEBEBEFFA9A9A9FF909090FFDFDFDFFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9C6CBFF6F5C51FFDAA5
                74FFEDB489FFE2A97EFFF8BF93FFFFDAB9FFFFE7CDFFFFEED5FFFFF4DAFFFFF9
                E3FFFFFDEFFFFFFEF7FFFFFEEEFF6B7175FFA5A1A7FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDEFF979797FFA9A9
                A9FFAEAEAEFFABABABFFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                BCFFBEBEBEFFBFBFBFFFBEBEBEFF9C9C9CFFCBCBCBFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008F8792FFA07F52FFE1A8
                7DFFDBA277FFDDA479FFF6BD92FFFFD7B5FFFFE7CEFFFFEDD4FFFFF2DAFFFFF7
                E1FFFFFAE7FFFFFDEDFFFFFCE7FFCCD6C0FF5D555FFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B7B7B7FF9E9E9EFFABAB
                ABFFA9A9A9FFAAAAAAFFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                BCFFBDBDBDFFBEBEBEFFBDBDBDFFB2B2B2FF9F9F9FFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00706471FFC4905DFFDDA4
                79FFD39A6FFFF8BF94FFFFD0ACFFFFDABCFFFFEBD8FFFFEBD4FFFFEED7FFFFF4
                DDFFFFF7E1FFFFF8E1FFFFF9DEFFFFFAD7FF5D525FFFF0F0F1FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFA4A4A4FFAAAA
                AAFFA7A7A7FFB0B0B0FFB4B4B4FFB7B7B7FFBABABAFFBABABAFFBBBBBBFFBCBC
                BCFFBCBCBCFFBCBCBCFFBCBCBCFFBCBCBCFF969696FFF7F7F7FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007C6A78FFC0895BFFDAA1
                76FFEFB68BFFDAA176FFE5AC81FFFDC498FFFFDCBDFFFFEFE0FFFFECD5FFFFEE
                D6FFFFF2DAFFFFF4DAFFFFF3D8FFFFF2CFFF7D7179FFD6D5D8FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFA3A3A3FFA9A9
                A9FFAEAEAEFFA9A9A9FFACACACFFB2B2B2FFB7B7B7FFBBBBBBFFBABABAFFBABA
                BAFFBBBBBBFFBBBBBBFFBBBBBBFFBABABAFF9D9D9DFFE7E7E7FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007E7181FFBE8759FFD89F
                74FFE4AB80FFFFCCA5FFFFE1CBFFFFDBBFFFFFCCA4FFFFDFC3FFFFECDBFFFFE9
                D1FFFFECD3FFFFEDD3FFFFEDD1FFFFEFCEFF7F767BFFDAD8DBFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA2A2A2FFA8A8
                A8FFABABABFFB4B4B4FFB8B8B8FFB7B7B7FFB3B3B3FFB8B8B8FFBBBBBBFFBABA
                BAFFBABABAFFBABABAFFBABABAFFBABABAFF9E9E9EFFE9E9E9FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00827788FFBF8857FFD097
                6CFFF3BA8FFFFFE1CBFFFFEEE2FFFFF9F5FFFFDABDFFFFCBA3FFFFE6D1FFFFE4
                CBFFFFE5CBFFFFE7CDFFFFE7CCFFFFECC2FF6A5E6BFFF1F1F2FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFA2A2A2FFA6A6
                A6FFAFAFAFFFB8B8B8FFBBBBBBFFBEBEBEFFB7B7B7FFB3B3B3FFB9B9B9FFB9B9
                B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FF999999FFF7F7F7FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A8A0ACFFA68053FFCB92
                67FFEBB287FFFFD9BBFFFFEADAFFFFF1E7FFFFDEC5FFF1B88DFFFFDBBFFFFFCC
                A3FFFED3AEFFFFD8B6FFFFDDC0FFD3C594FF796F7CFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0C0FF9F9F9FFFA5A5
                A5FFADADADFFB6B6B6FFBABABAFFBCBCBCFFB8B8B8FFAFAFAFFFB7B7B7FFB3B3
                B3FFB5B5B5FFB6B6B6FFB7B7B7FFAEAEAEFFA9A9A9FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDCE0FF8B776FFFBF86
                56FFD9A075FFFCC398FFFFDCC2FFFFE5D2FFFFCCA5FFFBC297FFFCC398FFECB3
                88FFF3BA8EFFFFC99EFFFCD1A0FF8C8171FFBCB8BEFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FF9E9E9EFFA2A2
                A2FFA9A9A9FFB1B1B1FFB7B7B7FFB9B9B9FFB4B4B4FFB1B1B1FFB1B1B1FFADAD
                ADFFAFAFAFFFB3B3B3FFB3B3B3FF9F9F9FFFD4D4D4FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00ABA4AFFF9D7E
                5CFFC0885CFFDBA277FFEEB58AFFFBC297FFF6BD92FFEEB58AFFD1986DFFDDA4
                79FFF1B88DFFF4BE91FFB09F77FF847A89FFFCFDFDFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BFBFBFFF9F9F
                9FFFA3A3A3FFA9A9A9FFAEAEAEFFB1B1B1FFB0B0B0FFAEAEAEFFA7A7A7FFAAAA
                AAFFAFAFAFFFB0B0B0FFA5A5A5FFADADADFFFEFEFEFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF9C92
                9FFFA0825FFFBF8857FFCD9469FFD69D72FFDDA479FFDBA277FFE3AA7FFFEAB1
                86FFDFAC7BFFAB976FFF857988FFE9E8EBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFFB0B0
                B0FFA0A0A0FFA2A2A2FFA6A6A6FFA8A8A8FFAAAAAAFFA9A9A9FFABABABFFADAD
                ADFFABABABFFA4A4A4FFA7A7A7FFF1F1F1FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
                FAFFB2ABB5FF98867DFFAD875AFFC38C5BFFBC8558FFC28B5DFFCF9967FFBA96
                68FF958475FF968F9BFFEDECEFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
                FBFFC1C1C1FFA2A2A2FFA1A1A1FFA3A3A3FFA2A2A2FFA3A3A3FFA6A6A6FFA4A4
                A4FFA1A1A1FFB3B3B3FFF3F3F3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00E4E0E4FFB7AFBAFF9D91A0FF9F919DFFA1939DFF968B9BFFA69F
                ABFFD7D3D8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00E8E8E8FFC4C4C4FFACACACFFA6A6A6FFA6A6A6FFA9A9A9FFBBBB
                BBFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
              OptionsImage.NumGlyphs = 2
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
                424D361200000000000036000000280000003000000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00E0E0E0FFABABABFFB8B8B8FFC6C6C6FFCECE
                CEFFCECECEFFCACACAFFC3C3C3FFBABABAFFB0B0B0FFAAAAAAFFE0E0E0FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00EFEFEFFFC9C9C9FFBABABAFFB3B3B3FFB3B3
                B3FFB3B3B3FFB2B2B2FFB0B0B0FFB0B0B0FFB8B8B8FFC9C9C9FFEFEFEFFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00919191FFEBEBEBFFFCFCFCFFF4F4F4FFECEC
                ECFFE2E2E2FFDADADAFFD1D1D1FFCACACAFFC5C5C5FFC6C6C6FF8B8B8BFFAEAE
                AEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFBBBBBBFFBFBFBFFFBDBDBDFFBBBB
                BBFFB8B8B8FFB7B7B7FFB5B5B5FFB3B3B3FFB1B1B1FFB2B2B2FFA4A4A4FFCBCB
                CBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FCFCFCFFC0C0C0FFB3B3B3FFA8CEB2FF3DB663FF3DBB69FF44C0
                74FF97CAACFF61C78BFF47C378FF42BE6FFF4DB770FFA2AEA6FFACACACFF9595
                95FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FEFEFEFFDBDBDBFFACACACFFAEAEAEFF9C9C9CFF9D9D9DFF9F9F
                9FFFABABABFFA4A4A4FFA0A0A0FF9E9E9EFF9F9F9FFFA9A9A9FFABABABFFA6A6
                A6FFD0D0D0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00E6E6E6FFAEAEAEFFE0E0E0FF4FB468FF3AB45CFF39B661FF3FBC
                6AFF91C3A3FF5CC182FF41BE6EFF3DBA67FF40B363FF5CAE72FFD9D9D9FFA2A2
                A2FF9F9F9FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00F1F1F1FFB7B7B7FFB8B8B8FF9F9F9FFF9C9C9CFF9C9C9CFF9E9E
                9EFFA9A9A9FFA3A3A3FF9F9F9FFF9D9D9DFF9C9C9CFFA0A0A0FFB6B6B6FFA8A8
                A8FFB6B6B6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00BCBCBCFFCACACAFFC7D5CAFF44B15CFF69C280FFB0D9BCFFA6CF
                B3FFBACABFFFA6C3B0FF6FBD88FF83BE95FF4BB167FF2CA94AFFBCCBBFFFCACA
                CAFF838383FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00D8D8D8FFB2B2B2FFB3B3B3FF9C9C9CFFA3A3A3FFB0B0B0FFAEAE
                AEFFB0B0B0FFACACACFFA4A4A4FFA7A7A7FF9D9D9DFF979797FFB0B0B0FFB2B2
                B2FFA1A1A1FFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00F9F9F9FFA0A0A0FFD4D4D4FF9CC6A3FF30A747FF36AC50FFC7E3CDFFE3E9
                E4FFE2E2E2FFDADADAFFC9CFCBFFADC4B2FF2DA94AFF27A542FF8ABE93FFD4D4
                D4FF858585FFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FCFCFCFFBEBEBEFFB5B5B5FFABABABFF989898FF9A9A9AFFB4B4B4FFBABA
                BAFFB8B8B8FFB7B7B7FFB3B3B3FFAEAEAEFF989898FF979797FFA8A8A8FFB5B5
                B5FFA1A1A1FFDCDCDCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00DFDFDFFFA8A8A8FFD5D5D5FF96C59DFF2FA441FF2FA645FF43AF59FFE2E8
                E4FFE2E2E2FFDADADAFFD0D1D0FF51AF65FF24A23DFF23A039FF8ABA91FFD5D5
                D5FF9B9B9BFFA9A9A9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00EEEEEEFFB6B6B6FFB5B5B5FFAAAAAAFF979797FF989898FF9B9B9BFFB9B9
                B9FFB8B8B8FFB7B7B7FFB4B4B4FF9E9E9EFF959595FF959595FFA7A7A7FFB5B5
                B5FFA6A6A6FFCECECEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00C9C9C9FFB9B9B9FFD5D5D5FFC1D6C4FF31A13FFF279F39FFA1D2A9FFEBEB
                EBFFE2E2E2FFD9D9D9FFD0D0D0FF9ABDA0FF38A248FF2F9F3EFFBBC3BCFFD5D5
                D5FFB3B3B3FF939393FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00E0E0E0FFB3B3B3FFB5B5B5FFB2B2B2FF969696FF959595FFADADADFFBABA
                BAFFB8B8B8FFB6B6B6FFB4B4B4FFA9A9A9FF989898FF969696FFAFAFAFFFB5B5
                B5FFACACACFFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00ABABABFFC8C8C8FFD8D8D8FFD1DDD2FFD0E3D2FFD5EBD8FFA5D2AAFF59B1
                64FFDDE0DEFFB5CEB9FF43A651FF3BA148FF8EB292FFA3BAA6FFC6C6C6FFD8D8
                D8FFC7C7C7FF7E7E7EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00CACACAFFB2B2B2FFB6B6B6FFB5B5B5FFB6B6B6FFB8B8B8FFADADADFF9F9F
                9FFFB7B7B7FFB0B0B0FF9A9A9AFF999999FFA6A6A6FFABABABFFB2B2B2FFB6B6
                B6FFB1B1B1FFADADADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8
                F8FFA0A0A0FFD3D3D3FFDADADAFFE6E6E6FFF0F0F0FF64B569FF108F1AFF1191
                1DFF89BF8EFF8ABD8FFF12911EFF11901CFF309737FFBEC0BEFFC8C8C8FFD9D9
                D9FFD3D3D3FF888888FFF8F8F8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
                FBFFB9B9B9FFB4B4B4FFB6B6B6FFB9B9B9FFBCBCBCFFA0A0A0FF8F8F8FFF8F8F
                8FFFA7A7A7FFA7A7A7FF909090FF8F8F8FFF959595FFAFAFAFFFB2B2B2FFB6B6
                B6FFB4B4B4FFA7A7A7FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00ECEC
                ECFFA5A5A5FFD6D6D6FFDCDCDCFFE6E6E6FFF2F2F2FFACD6AEFF08880DFF0B8A
                11FF1A9020FF28962EFF0B8B12FF0A8A10FF63A365FFACBDACFFCCCCCCFFDADA
                DAFFD6D6D6FF9D9D9DFFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00F0F0
                F0FFAFAFAFFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFAFAFAFFF8D8D8DFF8E8E
                8EFF909090FF949494FF8E8E8EFF8E8E8EFF9E9E9EFFADADADFFB3B3B3FFB6B6
                B6FFB5B5B5FFA8A8A8FFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDF
                DFFFB3B3B3FFD7D7D7FFDDDDDDFFE6E6E6FFF3F3F3FFFBFCFBFF4FA64FFF0383
                04FF038305FF188C19FF1A8C1BFF439A44FFBCBEBCFFC4C4C4FFCECECEFFDADA
                DAFFD7D7D7FFB3B3B3FFDFDFDFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00E1E1
                E1FFACACACFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFF9B9B9BFF8C8C
                8CFF8B8B8BFF909090FF909090FF989898FFAFAFAFFFB1B1B1FFB4B4B4FFB6B6
                B6FFB5B5B5FFACACACFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3
                D3FFBCBCBCFFDADADAFFDDDDDDFFE5E5E5FFF4F4F4FFFCFCFCFFF0F2F0FFC9DC
                C9FFC6D6C6FFC3D1C3FFCACECAFFC8C8C8FFBFBFBFFFC5C5C5FFD1D1D1FFDBDB
                DBFFDADADAFFBCBCBCFFD3D3D3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2
                D2FFAFAFAFFFB6B6B6FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFFBCBCBCFFB4B4
                B4FFB2B2B2FFB2B2B2FFB3B3B3FFB2B2B2FFAFAFAFFFB2B2B2FFB5B5B5FFB6B6
                B6FFB6B6B6FFAFAFAFFFD2D2D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
                C8FFC2C2C2FFDEDEDEFFDBDBDBFFE8E8E8FFE2EDE3FFABD5B1FF81C18DFF7BBC
                89FF59AC6DFF5AAB6FFF79B789FF7EB88CFF9BC2A4FFC8D3CAFFD8D8D8FFDBDB
                DBFFDEDEDEFFC2C2C2FFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C5C5
                C5FFB0B0B0FFB7B7B7FFB6B6B6FFBABABAFFB9B9B9FFAEAEAEFFA6A6A6FFA5A5
                A5FF9E9E9EFF9F9F9FFFA4A4A4FFA5A5A5FFAAAAAAFFB3B3B3FFB6B6B6FFB6B6
                B6FFB7B7B7FFB0B0B0FFC5C5C5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C1C1
                C1FFC9C9C9FFE9ECE9FF8BBC90FF50A85AFF359D45FF5CAE69FF5EAE6DFF5DAC
                6EFF50A465FF4EA364FF59A46CFF5AA36BFF57A068FF459856FF569D63FF94BD
                99FFE6EAE7FFC9C9C9FFC1C1C1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B9B9
                B9FFB2B2B2FFBABABAFFA7A7A7FF9C9C9CFF979797FF9E9E9EFF9F9F9FFF9F9F
                9FFF9C9C9CFF9C9C9CFF9E9E9EFF9E9E9EFF9D9D9DFF999999FF9C9C9CFFA8A8
                A8FFB9B9B9FFB2B2B2FFB9B9B9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
                C8FFC6D9C6FF2F9836FF4CA954FF5AAD64FF47A755FF6FB47AFF86B890FF89B3
                92FF9EB2A3FF95AA9BFF79A083FF6F9B7AFF569665FF368F49FF549B5FFF5097
                58FF2F8236FFBDCFBEFFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B3B3
                B3FFB3B3B3FF959595FFA2A2A2FF9E9E9EFF9A9A9AFFA2A2A2FFA6A6A6FFA6A6
                A6FFA9A9A9FFA7A7A7FFA2A2A2FFA0A0A0FF9C9C9CFF969696FF9B9B9BFF9A9A
                9AFF939393FFB0B0B0FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D0D9
                D0FF1C8F21FF51AA57FF69B66FFF9FC7A4FFD5DBD6FFDDDDDDFFD5D5D5FFCBCB
                CBFFC1C1C1FFB6B6B6FFACACACFFA1A1A1FF989898FF8F9390FF6B8D70FF5797
                5EFF4B9351FF17731DFFC8D2C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B4B4
                B4FF919191FF9C9C9CFFA6A6A6FFABABABFFB5B5B5FFB7B7B7FFB5B5B5FFB2B2
                B2FFB0B0B0FFADADADFFABABABFFA8A8A8FFA6A6A6FFA4A4A4FF9E9E9EFF9B9B
                9BFF999999FF8D8D8DFFB2B2B2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF0076B3
                79FF2B9831FF8FC392FFE7E9E7FFDFDFDFFFE2E2E2FFE4E4E4FFDCDCDCFFD4D4
                D4FFCACACAFFBFBFBFFFB5B5B5FFAAAAAAFFA1A1A1FF999999FF959595FF9393
                93FF82A785FF2F8234FF649A66FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A2A2
                A2FF949494FFACACACFFD5D5D5FFB7B7B7FFB8B8B8FFB9B9B9FFB7B7B7FFB5B5
                B5FFB2B2B2FFAFAFAFFFADADADFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5A5FFA4A4
                A4FFA3A3A3FF939393FF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00439C
                46FF38953CFF5A935EFFEAEAEAFFE2E2E2FFE5E5E5FFE8E8E8FFE3E3E3FFDBDB
                DBFFD2D2D2FFC8C8C8FFBEBEBEFFB3B3B3FFA9A9A9FFA1A1A1FF9B9B9BFF9797
                97FF5A835EFF3E8242FF307C32FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009898
                98FF969696FFA0A0A0FFD6D6D6FFB8B8B8FFB9B9B9FFBABABAFFB8B8B8FFB6B6
                B6FFB4B4B4FFB2B2B2FFAFAFAFFFACACACFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5
                A5FF9A9A9AFF959595FF929292FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00428D45FF0A640FFF2A7931FFC2D1C4FFE6E6E6FFE9E9E9FFE6E6E6FFE0E0
                E0FFD8D8D8FFCFCFCFFFC5C5C5FFBABABAFFB0B0B0FFA7A7A7FF8E9A90FF3071
                39FF125C19FF356F37FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF009C9C9CFF8A8A8AFF919191FFB1B1B1FFB9B9B9FFBABABAFFB9B9B9FFB8B8
                B8FFB6B6B6FFB3B3B3FFB1B1B1FFAEAEAEFFACACACFFA9A9A9FFA4A4A4FF9292
                92FF8B8B8BFF989898FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00F4F8F4FF2B772FFF0B6813FF0E6E19FF227D30FF559B61FF84B68EFF99C0
                A2FFCFD7D1FFCCD0CCFF8CB495FF76A782FF4C915DFF267C38FF166E26FF1465
                1FFF286A2EFFEFF3EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FAFAFAFF9A9A9AFF8B8B8BFF8C8C8CFF919191FF9C9C9CFFA6A6A6FFAAAA
                AAFFB4B4B4FFB3B3B3FFA7A7A7FFA2A2A2FF9A9A9AFF929292FF8E8E8EFF8C8C
                8CFF969696FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF0066A16BFF10701BFF10741FFF127A25FF15802BFF1785
                30FF198834FF1A8A37FF1B8A37FF1A8635FF197F31FF18772CFF176F27FF5F96
                67FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00B7B7B7FF8D8D8DFF8D8D8DFF8E8E8EFF909090FF9191
                91FF919191FF929292FF929292FF919191FF909090FF8F8F8FFF8F8F8FFFB1B1
                B1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00F4F9F5FF84B88CFF3F944FFF278A3BFF218A
                39FF198834FF1A8A37FF248F3FFF2A8F43FF439757FF84B78FFFEFF5F0FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFC4C4C4FFA4A4A4FF999999FF9696
                96FF919191FF929292FF979797FF999999FFA5A5A5FFC4C4C4FFF8F8F8FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
              OptionsImage.NumGlyphs = 2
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
                424D361200000000000036000000280000003000000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F6FAFFE1DCEBFFD5CC
                E2FFDDD7E8FFF9F8FBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFEBEBEBFFE2E2
                E2FFE8E8E8FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F4F7FFA799C3FF7359A0FF7458
                A1FF795EA3FF9A87BCFFE5E1EFFFFEFDFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F7FFC5C5C5FF9F9F9FFF9E9E
                9EFFA2A2A2FFBABABAFFEEEEEEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00F8F8F8FFAAA8B2FF7C6C9DFF866AB3FF977B
                BFFF8D6EB9FF8164B1FF836DB4FFE8E4F2FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00F4F4F4FFB3B3B3FFA0A0A0FFA2A2A2FFA6A6
                A6FFA4A4A4FFA1A1A1FFABABABFFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FBFBFBFFDEDDDCFFC3C3C3FF939393FF929094FFBAB1
                CAFFAE99D8FF9277CCFF8067BEFF9B8CCBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00F7F7F7FFC0C0C0FFB0B0B0FFA4A4A4FFA4A4A4FFAFAF
                AFFFADADADFFA7A7A7FFA3A3A3FFBEBEBEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FAFDFFFFC8D6DEFFBAB9B9FF8C8C8CFF626262FF818182FFCACA
                CDFFEEECF6FF9A88DBFF836ED4FF7C6BC8FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FDFDFDFFCACACAFFAFAFAFFFA3A3A3FF989898FFA0A0A0FFB2B2
                B2FFBCBCBCFFAAAAAAFFA5A5A5FFAAAAAAFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00F9FDFFFF83C8F4FF1697F0FF449EE3FF86ACCEFFB1B1B4FFABABAFFF9191
                94FFBABABEFFA8A6B1FF7D6FD9FF7064D3FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FDFDFDFFCECECEFFA2A2A2FFA9A9A9FFB3B3B3FFACACACFFABABABFFA4A4
                A4FFAEAEAEFFAAAAAAFFA5A5A5FFA4A4A4FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFD
                FFFF8CCDF4FF2099EEFF289AF5FF2C9CFCFF3BA3FEFF8EC9FDFFE4EAF4FFAEAE
                B1FF6C6C6EFF6F6F71FF5D5A8CFF675FDDFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFD
                FDFFD1D1D1FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7A7FFBABABAFFBABABAFFABAB
                ABFF9B9B9BFF9B9B9BFF9A9A9AFFA3A3A3FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFDFFFF8BCC
                F4FF1F99F0FF289AF5FF309DFAFF39A0FEFF41A4FFFF50AFFFFF7DBEEEFFA6A9
                AEFF5F5F60FF39393AFF3D3D3CFF7472D9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFFD1D1
                D1FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7A7FFA8A8A8FFACACACFFB2B2B2FFAAAA
                AAFF979797FF8E8E8EFF8F8F8FFFB0B0B0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008CCDF5FF1F99
                EFFF289AF5FF319CFAFF399FFEFF42A4FFFF4FAEFEFF59B8FCFF6CC5F8FF6BA9
                C7FF4B4A4AFF2B2B2BFF5C5C5CFFF7F7FCFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2D2FFA3A3
                A3FFA4A4A4FFA5A5A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFB2B2B2FFA9A9
                A9FF929292FF8A8A8AFF9E9E9EFFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008ECEF4FF1E99EEFF279B
                F5FF309CFAFF389FFEFF43A4FFFF4DADFFFF59B8FAFF64C2F7FF71CCF6FF8DD5
                F4FF5D7F87FF797978FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2D2FFA3A3A3FFA4A4
                A4FFA5A5A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFADADADFFAEAEAEFFB8B8
                B8FF9E9E9EFFB5B5B5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0090CEF4FF1E9AEFFF279BF5FF309D
                FAFF399FFDFF42A5FFFF4EADFFFF58B7FBFF64C0F7FF70CAF6FF84D6F8FF8CDB
                FFFFDFEFF7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3D3FFA3A3A3FFA4A4A4FFA5A5
                A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFACACACFFAEAEAEFFB1B1B1FFB3B3
                B3FFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF0097D1F6FF1E9AEDFF269BF4FF2F9DFAFF389F
                FDFF41A4FFFF4DACFFFF57B6FCFF63C0F7FF6FC9F5FF83D6F8FF8FDBFEFFB7E4
                FFFFFEFFFFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00D6D6D6FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7
                A7FFA8A8A8FFAAAAAAFFABABABFFACACACFFAEAEAEFFB1B1B1FFB3B3B3FFD6D6
                D6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF009ED5F6FF1F9BEEFF259BF3FF2E9DF8FF369FFDFF3EA3
                FFFF49ABFFFF55B4FCFF61BEF9FF6BC8F6FF7CD3F7FF90DCFDFFB1E2FFFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00D8D8D8FFA4A4A4FFA4A4A4FFA5A5A5FFA6A6A6FFA8A8
                A8FFA9A9A9FFABABABFFACACACFFAEAEAEFFB0B0B0FFB3B3B3FFD0D0D0FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00A3D7F5FF1E99ECFF239AF2FF2C9CF7FF359EFCFF3DA1FFFF48A8
                FFFF54B2FCFF5FBDF9FF6BC5F6FF7AD0F7FF8DDBFCFFACE1FFFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00DCDCDCFFA5A5A5FFA3A3A3FFA5A5A5FFA6A6A6FFA7A7A7FFA9A9
                A9FFAAAAAAFFACACACFFADADADFFB0B0B0FFB3B3B3FFCCCCCCFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00C2E6FAFF46B2F1FF30A3F3FF2498F6FF319CFBFF3CA1FFFF46A8FFFF52B0
                FDFF5EBBF9FF69C5F6FF79D0F6FF8EDAFCFFA8E0FFFFFEFFFFFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00E2E2E2FFAAAAAAFFA5A5A5FFA4A4A4FFA6A6A6FFA7A7A7FFA9A9A9FFAAAA
                AAFFACACACFFADADADFFAFAFAFFFB3B3B3FFC9C9C9FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D5F1
                FFFFB0E5FFFFAFE4FDFFA1DDFDFF79C8FDFF42A5FFFF44A5FFFF51B1FDFF5CBB
                F9FF68C4F6FF79CFF5FF8DDAFDFFA6E0FFFFF9FDFFFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E3E3
                E3FFB7B7B7FFB6B6B6FFB4B4B4FFAFAFAFFFA8A8A8FFA8A8A8FFAAAAAAFFACAC
                ACFFADADADFFAFAFAFFFB3B3B3FFC7C7C7FFFCFCFCFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B1E6
                FFFFC6F0FFFFDCF9FFFFDDFAFFFFC8F0FFFF97D7FFFF5EB8FCFF5BB9F9FF67C4
                F5FF79D1F7FF8DDAFCFFA4DFFFFFF4FBFFFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C4C4
                C4FFB9B9B9FFBCBCBCFFBCBCBCFFB9B9B9FFB3B3B3FFACACACFFABABABFFADAD
                ADFFB0B0B0FFB2B2B2FFC5C5C5FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B4E8
                FFFFBCEDFFFFD0F6FFFFD6F8FFFFD8F8FFFFC8F2FFFF98DAFEFF6EC8F7FF75CE
                F5FF8DDBFCFFA1DEFFFFEFF8FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9C9
                C9FFB8B8B8FFBBBBBBFFBBBBBBFFBBBBBBFFBABABAFFB4B4B4FFAEAEAEFFAFAF
                AFFFB3B3B3FFC4C4C4FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFFFFA6DB
                F2FFC0F5FFFFC6F5FFFFC5F2FFFFCAF4FFFFCEF5FFFFBAEDFFFF90DAFBFF8CDB
                FDFF9DDCFFFFEDF9FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0
                C0FFB9B9B9FFBABABAFFB9B9B9FFBABABAFFBABABAFFB8B8B8FFB3B3B3FFB3B3
                B3FFC2C2C2FFF4F4F4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9FAFBFF889B
                A2FFA2C4CFFFB9ECFAFFBCF2FFFFBBEFFFFFC1F1FFFFBEEFFFFFA1E3FFFF99DB
                FFFFE8F7FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFFA5A5
                A5FFAFAFAFFFB7B7B7FFB9B9B9FFB8B8B8FFB9B9B9FFB9B9B9FFB5B5B5FFC1C1
                C1FFF2F2F2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F6F7F8FF948B
                87FF787A7AFF95B9C3FFB6F1FFFFB3EEFFFFB3EEFFFFB5EFFFFFA7E2FFFFE4F5
                FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9F9F9FFA3A3
                A3FF9E9E9EFFACACACFFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFC1C1C1FFEFEF
                EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EEF0F0FF8988
                87FF4B4544FF607479FF95D1E4FFA4EBFFFF99E2FFFF97E1FFFFDBF3FFFFFEFF
                FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F4F4F4FFA2A2
                A2FF919191FF9B9B9BFFB0B0B0FFB6B6B6FFB4B4B4FFB4B4B4FFE8E8E8FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D0CFCFFF3939
                39FF454133FF869297FFD0E9F3FFE4F8FFFFF4FCFFFFFBFEFFFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E4E4E4FF8E8E
                8EFF9C9C9CFFBEBEBEFFE3E3E3FFEEEEEEFFF8F8F8FFFDFDFDFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8F8FFFBFB
                FAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FCFCFCFFFDFD
                FDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
              OptionsImage.NumGlyphs = 2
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
                424D361200000000000036000000280000003000000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A471FF58A4
                71FF58A471FF58A471FF58A471FF58A471FF58A471FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFF9E9E9EFF9E9E
                9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A370FF85BD9DFF85BD
                9DFF85BD9DFF85BD9DFF85BD9DFF85BD9DFF56A26EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA7A7A7FFA7A7
                A7FFA7A7A7FFA7A7A7FFA7A7A7FFA7A7A7FF9D9D9DFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0056A26CFF84D5B1FF5ED0
                9DFF5ED09DFF5ED09DFF5ED09DFF70C79CFF53A06AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFABABABFFA6A6
                A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FF9D9D9DFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0053A069FF8CD8B6FF62D1
                9FFF62D19FFF62D19FFF62D19FFF73C89EFF509E67FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFACACACFFA6A6
                A6FFA6A6A6FFA6A6A6FFA6A6A6FFA7A7A7FF9C9C9CFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00509D65FF92DBBAFF67D2
                A2FF67D2A2FF67D2A2FF67D2A2FF75C9A0FF4D9B63FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFADADADFFA7A7
                A7FFA7A7A7FFA7A7A7FFA7A7A7FFA7A7A7FF9B9B9BFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004D9A60FF97DDBEFF6CD3
                A5FF6CD3A5FF6CD3A5FF6CD3A5FF7ACBA2FF4A985EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFAEAEAEFFA8A8
                A8FFA8A8A8FFA8A8A8FFA8A8A8FFA8A8A8FF9A9A9AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0049975CFF99DEC0FF72D5
                A8FF72D5A8FF72D5A8FF72D5A8FF7FCBA5FF46955AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009B9B9BFFAFAFAFFFA9A9
                A9FFA9A9A9FFA9A9A9FFA9A9A9FFA9A9A9FF999999FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00459357FF9ADFC0FF78D6
                ACFF78D6ACFF78D6ACFF78D6ACFF84CDA9FF429155FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A9A9AFFAFAFAFFFAAAA
                AAFFAAAAAAFFAAAAAAFFAAAAAAFFAAAAAAFF989898FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A370FF56A2
                6CFF53A069FF509D65FF4D9A60FF49975CFF459357FF3E8E50FF98DEBFFF7ED8
                B0FF7ED8B0FF7ED8B0FF7ED8B0FF8ACFABFF3E8E50FF429155FF46955AFF4A98
                5EFF4D9B63FF509E67FF53A06AFF56A26EFF58A471FF9E9E9EFF9E9E9EFF9F9F
                9FFF9E9E9EFF9D9D9DFF9C9C9CFF9B9B9BFF9A9A9AFF979797FFAFAFAFFFABAB
                ABFFABABABFFABABABFFABABABFFABABABFF979797FF989898FF999999FF9A9A
                9AFF9B9B9BFF9C9C9CFF9D9D9DFF9D9D9DFF9E9E9EFF58A471FFA7E6CAFF74CA
                A0FF72C89DFF74C99FFF78CBA1FF7ECBA4FF82CCA8FF88CFAAFF8ED0ADFF85DA
                B4FF85DAB4FF85DAB4FF85DAB4FF77C9A0FF72C89DFF74C99FFF78CBA1FF7ECB
                A4FF82CCA8FF88CFAAFF8ED0ADFF85BD9DFF58A471FF9E9E9EFFB1B1B1FFA7A7
                A7FFA7A7A7FFA7A7A7FFA8A8A8FFA9A9A9FFA9A9A9FFAAAAAAFFABABABFFACAC
                ACFFACACACFFACACACFFACACACFFA8A8A8FFA7A7A7FFA7A7A7FFA8A8A8FFA9A9
                A9FFA9A9A9FFAAAAAAFFABABABFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF8CDC
                B8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDC
                B8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDC
                B8FF8CDCB8FF8CDCB8FF8CDCB8FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFADAD
                ADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADAD
                ADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADAD
                ADFFADADADFFADADADFFADADADFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF93DD
                BCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DD
                BCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DD
                BCFF93DDBCFF93DDBCFF93DDBCFF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAEAE
                AEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAE
                AEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAE
                AEFFAEAEAEFFAEAEAEFFAEAEAEFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF99DF
                C0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DF
                C0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DF
                C0FF99DFC0FF99DFC0FF99DFC0FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAFAF
                AFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAF
                AFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAF
                AFFFAFAFAFFFAFAFAFFFAFAFAFFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFFA0E1
                C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1
                C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1
                C4FFA0E1C4FFA0E1C4FFA0E1C4FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFB0B0
                B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
                B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
                B0FFB0B0B0FFB0B0B0FFB0B0B0FFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF94DD
                BDFF98DEBFFF9ADFC0FF99DEC0FF97DDBEFF92DBBAFF8CD8B6FF84D5B1FFA7E3
                C8FFA7E3C8FFA7E3C8FFA7E3C8FF7AD0A6FF9ADFC0FF9ADFC0FF99DEC0FF97DD
                BEFF92DBBAFF8CD8B6FF84D5B1FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAEAE
                AEFFAFAFAFFFAFAFAFFFAFAFAFFFAEAEAEFFADADADFFACACACFFABABABFFB1B1
                B1FFB1B1B1FFB1B1B1FFB1B1B1FFA9A9A9FFAFAFAFFFAFAFAFFFAFAFAFFFAEAE
                AEFFADADADFFACACACFFABABABFFA7A7A7FF9E9E9EFF58A471FF56A26EFF53A0
                6AFF509E67FF4D9B63FF4A985EFF46955AFF429155FF3E8E50FF8CD8B6FFADE5
                CCFFADE5CCFFADE5CCFFADE5CCFF80D1A9FF3E8E50FF459357FF49975CFF4D9A
                60FF509D65FF53A069FF56A26CFF58A370FF58A471FF9E9E9EFF9D9D9DFF9D9D
                9DFF9C9C9CFF9B9B9BFF9A9A9AFF999999FF989898FF979797FFACACACFFB2B2
                B2FFB2B2B2FFB2B2B2FFB2B2B2FFAAAAAAFF979797FF9A9A9AFF9B9B9BFF9C9C
                9CFF9D9D9DFF9E9E9EFF9F9F9FFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00459357FF92DBBAFFB3E6
                D0FFB3E6D0FFB3E6D0FFB3E6D0FF87D1ACFF429155FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A9A9AFFADADADFFB3B3
                B3FFB3B3B3FFB3B3B3FFB3B3B3FFABABABFF989898FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0049975CFF97DDBEFFB9E8
                D3FFB9E8D3FFB9E8D3FFB9E8D3FF8CD2AEFF46955AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009B9B9BFFAEAEAEFFB4B4
                B4FFB4B4B4FFB4B4B4FFB4B4B4FFABABABFF999999FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004D9A60FF99DEC0FFBEE9
                D6FFBEE9D6FFBEE9D6FFBEE9D6FF91D3B1FF4A985EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFAFAFAFFFB5B5
                B5FFB5B5B5FFB5B5B5FFB5B5B5FFACACACFF9A9A9AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00509D65FF9ADFC0FFC3EA
                D9FFC3EAD9FFC3EAD9FFC3EAD9FF96D3B2FF4D9B63FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFAFAFAFFFB5B5
                B5FFB5B5B5FFB5B5B5FFB5B5B5FFACACACFF9B9B9BFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0053A069FF98DEBFFFC7EB
                DBFFC7EBDBFFC7EBDBFFC7EBDBFF9BD4B5FF509E67FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFAFAFAFFFB6B6
                B6FFB6B6B6FFB6B6B6FFB6B6B6FFADADADFF9C9C9CFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0056A26CFF94DDBDFFCAEC
                DDFFCAECDDFFCAECDDFFCAECDDFF9ED5B7FF53A06AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFAEAEAEFFB6B6
                B6FFB6B6B6FFB6B6B6FFB6B6B6FFAEAEAEFF9D9D9DFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A370FFA7E6CAFFA7E6
                CAFFA7E6CAFFA7E6CAFFA7E6CAFFA7E6CAFF56A26EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFB1B1B1FFB1B1
                B1FFB1B1B1FFB1B1B1FFB1B1B1FFB1B1B1FF9D9D9DFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A471FF58A4
                71FF58A471FF58A471FF58A471FF58A471FF58A471FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFF9E9E9EFF9E9E
                9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
              OptionsImage.ImageIndex = 0
              OptionsImage.NumGlyphs = 2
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
              ColorMap.DisabledFontColor = 7171437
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
                424D360900000000000036000000280000001800000018000000010020000000
                000000000000C40E0000C40E0000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000000000002E2E2E2E6E6E6E6E6F6F
                6F716E6E6E748D8D8D9338383838000000000000000000000000000000000000
                00000000000000000000000000000000000000000000000000000A0A0A0A4141
                41418989898BB2B2B2B88C8B8C97ADACACBFB2B1B2CCD0CECEF2D6D4D5FFD1D0
                D0FFCCCCCCFFCECECEFFB9B9B9C9000000000000000011111111070707070000
                00012424242461616161B1B0B1B1CBC9CAD0A5A4A5B5BFBFBFD9CBC9CAECD6D5
                D5FFD1D0D0FFCCCCCBFFC9CACAFFC6CAC9FFC5CDCBFFC6D0CEFFC9D6D3FFCDDD
                D9FFD2E5E1FFC5D2CFFFB5B4B4D3000000000000000088918A9E7EA088C9769B
                80D292AF9AFF90A997FF97AA9CFFA0ADA4FFB5BAB7FFBDC4C3FFC2CDCBFFC8D5
                D2FFCCDBD8FFD1E3E0FFD3E7E3FFD7ECE8FFDFF4F2FFE0F5F4FFE0F5F3FFDCF2
                EEFFD9F1ECFFC9D9D5FFD6D4D4F71D1D1D1D00000000AADBB9FF6CB883FF93C1
                A4FF90BEA5FFA6CBBAFFBBD8CEFFCDE4DEFFD9EEEAFFD7EEE9FFDEF4F1FFDDF4
                F1FFD9F0EBFFD0E8E0FFD6ECE7FFCAE4DAFFA9CDB4FF9DC5A7FF8DBA95FF8CB9
                93FFD6EEE8FFCCDDD9FFD3D2D2F92F2F2F2F00000000A6DDB7FF80B692FFB9D0
                CBFFE8F9F8FFDBEFEBFFCFE7DFFFC0DDCDFFB7D7C4FFD9EEE9FFA0C7AAFF84B4
                8DFF7BAE82FF6AA16DFFB9D8C6FFBAD8C6FF5C985EFF639E67FF629E67FF6CA4
                70FFD1EAE1FFCFE1DEFFCDCECEF82727272700000000A7DDB8FF7FB891FF8FBE
                ABFFDCF1ECFF80B086FF6BA36FFF65A069FF6AA26DFFD5ECE6FF87B78FFF5E9B
                61FF65A06AFF5D995FFFA4CAAFFFCAE4D9FF5F9B63FF639E67FF659F6AFF6BA3
                70FFCBE5DAFFD2E5E2FFD3D4D4FF5454545400000000A7DDB7FF85BC96FF77AF
                96FFDFF2F0FF86B68DFF5D9A61FF639E68FF5D9B62FFC7E1D6FFA5CAB0FF659F
                6AFF77AB7CFF7CAE81FFADCFB7FFDBEDE9FFADCEB5FFBBD8C5FFCAE2D5FFD6EA
                E3FFDDF0EBFFD5E7E3FFD3D3D3FF6969696A00000000A6DCB7FF89BF9AFF609F
                80FFD3ECE4FFB8D5C1FF8CB994FFA1C7ABFFADCEB7FFD7E9E1FFDEEEE9FFDCED
                E6FFEFFBFAFFF4FEFFFFE6F3F1FFE3F2EEFFDAECE5FFCBE3D6FFBDDBC8FFA8CE
                B4FFD0E6DAFFE3EFEDFFD0D3D2FF6363636600000000A6DCB7FF8DC29EFF4C8D
                6DFFB1D4C4FFF7FEFEFFF8FEFFFFFCFFFFFFFAFFFFFFEEF7F7FFECF7F5FFCADD
                D5FF96B49FFF8BA992FFE8F3F0FFEEF8F7FF88B994FF69A778FF6CA97AFF63A2
                70FFBDDAC8FFF0F9F9FFD1D3D3FF6868686E00000000A4DBB5FF8EC49FFF8AB1
                9BFFB0D1C1FFFAFEFEFFBDDDCBFFA3CFB5FF9BCAADFF92C6A5FF7EB893FF2A68
                39FF003C05FF488557FFDFF1E8FFFAFDFEFF95C6A7FF68AE80FF70B287FF68AE
                81FFB8D9C6FFFAFEFEFFD2D5D4FF7B7A7A8400000000A4DAB5FF8EC5A0FF9AB9
                A7FFB1D0BEFFFEFFFFFFDAEBE1FF85C19EFF6BB589FF7DC098FF42885CFF1658
                26FF618968FFCDE6D8FFDDEDE4FFFBFEFDFFCEE6DAFFC0DECCFFD3E8DBFFDFEE
                E6FFF1F7F5FFFBFEFEFFD5D7D7FF8080808D00000000A4DAB5FF91C7A2FF86AA
                94FF87B398FFFEFFFFFFFFFFFFFFFAFDFCFFB7DECAFF5EA67FFF287142FF296A
                3CFFDDEBE3FFFFFFFFFFFFFFFFFFFCFDFDFFF9FCFBFFE8F4EFFFDDEEE6FFCCE6
                D8FFD6ECE1FFFFFFFFFFDADBDBFF7D7D7D8F00000000A3DAB4FF94C9A4FF7AA2
                89FF609975FFEFF5F2FFFFFFFFFFFFFFFFFFDEECE6FF38885DFF246E3FFF5FA5
                7DFF8CCCABFFD6EBE0FFFFFFFFFFFFFFFFFFCDE7D9FF71BA93FF77BD99FF6EB9
                91FF9DCFB5FFFFFFFFFFDEDDDDFFAEAEAEC427272727A3D9B3FF95CBA7FF769D
                85FF4C8960FFD4E3D9FFFFFFFFFFF8FBFAFF5BA580FF247C4BFF7EAD91FFA2D5
                BBFF70BA93FF6FBA92FFB1DAC5FFF8FCFAFFDCEEE5FF6EBA92FF78BE99FF75BD
                97FF95CCB0FFFFFFFFFFE2E2E2FFC8C8C8DF1D1D1D1DAFE0BDFF95CDA7FF81A3
                8CFF48855CFFB7CEBFFFFEFFFFFF83BDA1FF2A8A5AFF5C9D7AFFFEFDFEFFFDFF
                FEFFB3DAC7FFA5D4BCFFABD6C0FFE2F2EAFFFDFFFEFFD7EDE2FFE0F1E9FFEAF4
                F0FFF2F9F6FFFFFFFFFFF1F1F1FF7070707700000000E2F4E8FF8DCFA1FF9FB8
                A7FF4E8661FF9CBBA7FFFFFFFFFFD9EBE4FFE7F3EDFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFF5F8F6FFEBF1EDFFE7EDE8FFEBEDECFFD9ED
                DFFFD2D9D4E8A0A0A0A29595959A47474747000000009F9F9F9F70B487E0AFCE
                BAFF6E997BFF81A78CFFD0DFD4FFCCDAD0FFBFD1C4FFB0C7B8FFA1BDAAFF97B6
                A1FF8DAF98FF84A990FF7CA389FF749F82FF6E9B7CFF639272FF98B0A0FF87C9
                9DFF6E8775AC00000000000000000000000000000000000000008AA191AF80C9
                98FFBFCDC3FF729C7EFF719B7DFF729C7FFF719C7EFF729D7FFF749E81FF759F
                82FF77A084FF78A185FF7AA286FF7BA388FF7CA388FF769F83FFA6BCADFF90CE
                A4FF778E7EB100000000000000000000000000000000000000002D2D2D2D92C7
                A3E888CA9DFFC7D4CBFF99B5A1FF87AA90FF87AA90FF87AA90FF87AA90FF87AA
                90FF87AA90FF87AA90FF87AA90FF87AA90FF87AA90FF80A68AFFADC1B3FF91CF
                A5FF778E7EB10000000000000000000000000000000000000000000000002E2E
                2E2E97CBA8EB7FC996FFB1D7BDFFC1D4C6FFC1D1C6FFC3D1C5FFC2D1C5FFC2D1
                C5FFC2D1C5FFC2D1C5FFC2D1C5FFC2D1C5FFC2D1C5FFBECFC1FFDADFDBFF8ECD
                A3FF7C9483B90202020200000000000000000000000000000000000000000000
                00002E2E2E2E91A396AC5C9A6FC184CC9CFD88CE9FFF8CD0A3FF8CD0A2FF8CD0
                A2FF8CD0A2FF8CD0A2FF8CD0A2FF8CD0A2FF8CD0A2FF8CD0A3FF8BCFA1FF6FC2
                8AFF718076970606060600000000000000000000000000000000000000000000
                0000000000000000000000000000DDDFDFDFDDF4E6FFD6F1E0FFD7F1E1FFD7F1
                E1FFD7F1E1FFD7F1E1FFD7F1E1FFD7F1E1FFD7F1E1FFD7F1E1FFD6F1E0FFE2F5
                E9FF494B4B4B00000000000000000000000000000000}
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
                424D361200000000000036000000280000003000000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A471FF58A4
                71FF58A471FF58A471FF58A471FF58A471FF58A471FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFF9E9E9EFF9E9E
                9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A370FF85BD9DFF85BD
                9DFF85BD9DFF85BD9DFF85BD9DFF85BD9DFF56A26EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA7A7A7FFA7A7
                A7FFA7A7A7FFA7A7A7FFA7A7A7FFA7A7A7FF9D9D9DFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0056A26CFF84D5B1FF5ED0
                9DFF5ED09DFF5ED09DFF5ED09DFF70C79CFF53A06AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFABABABFFA6A6
                A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FF9D9D9DFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0053A069FF8CD8B6FF62D1
                9FFF62D19FFF62D19FFF62D19FFF73C89EFF509E67FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFACACACFFA6A6
                A6FFA6A6A6FFA6A6A6FFA6A6A6FFA7A7A7FF9C9C9CFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00509D65FF92DBBAFF67D2
                A2FF67D2A2FF67D2A2FF67D2A2FF75C9A0FF4D9B63FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFADADADFFA7A7
                A7FFA7A7A7FFA7A7A7FFA7A7A7FFA7A7A7FF9B9B9BFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004D9A60FF97DDBEFF6CD3
                A5FF6CD3A5FF6CD3A5FF6CD3A5FF7ACBA2FF4A985EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFAEAEAEFFA8A8
                A8FFA8A8A8FFA8A8A8FFA8A8A8FFA8A8A8FF9A9A9AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0049975CFF99DEC0FF72D5
                A8FF72D5A8FF72D5A8FF72D5A8FF7FCBA5FF46955AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009B9B9BFFAFAFAFFFA9A9
                A9FFA9A9A9FFA9A9A9FFA9A9A9FFA9A9A9FF999999FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00459357FF9ADFC0FF78D6
                ACFF78D6ACFF78D6ACFF78D6ACFF84CDA9FF429155FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A9A9AFFAFAFAFFFAAAA
                AAFFAAAAAAFFAAAAAAFFAAAAAAFFAAAAAAFF989898FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A370FF56A2
                6CFF53A069FF509D65FF4D9A60FF49975CFF459357FF3E8E50FF98DEBFFF7ED8
                B0FF7ED8B0FF7ED8B0FF7ED8B0FF8ACFABFF3E8E50FF429155FF46955AFF4A98
                5EFF4D9B63FF509E67FF53A06AFF56A26EFF58A471FF9E9E9EFF9E9E9EFF9F9F
                9FFF9E9E9EFF9D9D9DFF9C9C9CFF9B9B9BFF9A9A9AFF979797FFAFAFAFFFABAB
                ABFFABABABFFABABABFFABABABFFABABABFF979797FF989898FF999999FF9A9A
                9AFF9B9B9BFF9C9C9CFF9D9D9DFF9D9D9DFF9E9E9EFF58A471FFA7E6CAFF74CA
                A0FF72C89DFF74C99FFF78CBA1FF7ECBA4FF82CCA8FF88CFAAFF8ED0ADFF85DA
                B4FF85DAB4FF85DAB4FF85DAB4FF77C9A0FF72C89DFF74C99FFF78CBA1FF7ECB
                A4FF82CCA8FF88CFAAFF8ED0ADFF85BD9DFF58A471FF9E9E9EFFB1B1B1FFA7A7
                A7FFA7A7A7FFA7A7A7FFA8A8A8FFA9A9A9FFA9A9A9FFAAAAAAFFABABABFFACAC
                ACFFACACACFFACACACFFACACACFFA8A8A8FFA7A7A7FFA7A7A7FFA8A8A8FFA9A9
                A9FFA9A9A9FFAAAAAAFFABABABFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF8CDC
                B8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDC
                B8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDC
                B8FF8CDCB8FF8CDCB8FF8CDCB8FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFADAD
                ADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADAD
                ADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADAD
                ADFFADADADFFADADADFFADADADFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF93DD
                BCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DD
                BCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DD
                BCFF93DDBCFF93DDBCFF93DDBCFF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAEAE
                AEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAE
                AEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAE
                AEFFAEAEAEFFAEAEAEFFAEAEAEFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF99DF
                C0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DF
                C0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DF
                C0FF99DFC0FF99DFC0FF99DFC0FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAFAF
                AFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAF
                AFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAF
                AFFFAFAFAFFFAFAFAFFFAFAFAFFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFFA0E1
                C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1
                C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1
                C4FFA0E1C4FFA0E1C4FFA0E1C4FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFB0B0
                B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
                B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
                B0FFB0B0B0FFB0B0B0FFB0B0B0FFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF94DD
                BDFF98DEBFFF9ADFC0FF99DEC0FF97DDBEFF92DBBAFF8CD8B6FF84D5B1FFA7E3
                C8FFA7E3C8FFA7E3C8FFA7E3C8FF7AD0A6FF9ADFC0FF9ADFC0FF99DEC0FF97DD
                BEFF92DBBAFF8CD8B6FF84D5B1FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAEAE
                AEFFAFAFAFFFAFAFAFFFAFAFAFFFAEAEAEFFADADADFFACACACFFABABABFFB1B1
                B1FFB1B1B1FFB1B1B1FFB1B1B1FFA9A9A9FFAFAFAFFFAFAFAFFFAFAFAFFFAEAE
                AEFFADADADFFACACACFFABABABFFA7A7A7FF9E9E9EFF58A471FF56A26EFF53A0
                6AFF509E67FF4D9B63FF4A985EFF46955AFF429155FF3E8E50FF8CD8B6FFADE5
                CCFFADE5CCFFADE5CCFFADE5CCFF80D1A9FF3E8E50FF459357FF49975CFF4D9A
                60FF509D65FF53A069FF56A26CFF58A370FF58A471FF9E9E9EFF9D9D9DFF9D9D
                9DFF9C9C9CFF9B9B9BFF9A9A9AFF999999FF989898FF979797FFACACACFFB2B2
                B2FFB2B2B2FFB2B2B2FFB2B2B2FFAAAAAAFF979797FF9A9A9AFF9B9B9BFF9C9C
                9CFF9D9D9DFF9E9E9EFF9F9F9FFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00459357FF92DBBAFFB3E6
                D0FFB3E6D0FFB3E6D0FFB3E6D0FF87D1ACFF429155FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A9A9AFFADADADFFB3B3
                B3FFB3B3B3FFB3B3B3FFB3B3B3FFABABABFF989898FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0049975CFF97DDBEFFB9E8
                D3FFB9E8D3FFB9E8D3FFB9E8D3FF8CD2AEFF46955AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009B9B9BFFAEAEAEFFB4B4
                B4FFB4B4B4FFB4B4B4FFB4B4B4FFABABABFF999999FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004D9A60FF99DEC0FFBEE9
                D6FFBEE9D6FFBEE9D6FFBEE9D6FF91D3B1FF4A985EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFAFAFAFFFB5B5
                B5FFB5B5B5FFB5B5B5FFB5B5B5FFACACACFF9A9A9AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00509D65FF9ADFC0FFC3EA
                D9FFC3EAD9FFC3EAD9FFC3EAD9FF96D3B2FF4D9B63FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFAFAFAFFFB5B5
                B5FFB5B5B5FFB5B5B5FFB5B5B5FFACACACFF9B9B9BFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0053A069FF98DEBFFFC7EB
                DBFFC7EBDBFFC7EBDBFFC7EBDBFF9BD4B5FF509E67FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFAFAFAFFFB6B6
                B6FFB6B6B6FFB6B6B6FFB6B6B6FFADADADFF9C9C9CFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0056A26CFF94DDBDFFCAEC
                DDFFCAECDDFFCAECDDFFCAECDDFF9ED5B7FF53A06AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFAEAEAEFFB6B6
                B6FFB6B6B6FFB6B6B6FFB6B6B6FFAEAEAEFF9D9D9DFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A370FFA7E6CAFFA7E6
                CAFFA7E6CAFFA7E6CAFFA7E6CAFFA7E6CAFF56A26EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFB1B1B1FFB1B1
                B1FFB1B1B1FFB1B1B1FFB1B1B1FFB1B1B1FF9D9D9DFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A471FF58A4
                71FF58A471FF58A471FF58A471FF58A471FF58A471FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFF9E9E9EFF9E9E
                9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
              OptionsImage.ImageIndex = 0
              OptionsImage.NumGlyphs = 2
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
                424D361200000000000036000000280000003000000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00E0E0E0FFABABABFFB8B8B8FFC6C6C6FFCECE
                CEFFCECECEFFCACACAFFC3C3C3FFBABABAFFB0B0B0FFAAAAAAFFE0E0E0FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00EFEFEFFFC9C9C9FFBABABAFFB3B3B3FFB3B3
                B3FFB3B3B3FFB2B2B2FFB0B0B0FFB0B0B0FFB8B8B8FFC9C9C9FFEFEFEFFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00919191FFEBEBEBFFFCFCFCFFF4F4F4FFECEC
                ECFFE2E2E2FFDADADAFFD1D1D1FFCACACAFFC5C5C5FFC6C6C6FF8B8B8BFFAEAE
                AEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFBBBBBBFFBFBFBFFFBDBDBDFFBBBB
                BBFFB8B8B8FFB7B7B7FFB5B5B5FFB3B3B3FFB1B1B1FFB2B2B2FFA4A4A4FFCBCB
                CBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FCFCFCFFC0C0C0FFB3B3B3FFA8CEB2FF3DB663FF3DBB69FF44C0
                74FF97CAACFF61C78BFF47C378FF42BE6FFF4DB770FFA2AEA6FFACACACFF9595
                95FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FEFEFEFFDBDBDBFFACACACFFAEAEAEFF9C9C9CFF9D9D9DFF9F9F
                9FFFABABABFFA4A4A4FFA0A0A0FF9E9E9EFF9F9F9FFFA9A9A9FFABABABFFA6A6
                A6FFD0D0D0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00E6E6E6FFAEAEAEFFE0E0E0FF4FB468FF3AB45CFF39B661FF3FBC
                6AFF91C3A3FF5CC182FF41BE6EFF3DBA67FF40B363FF5CAE72FFD9D9D9FFA2A2
                A2FF9F9F9FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00F1F1F1FFB7B7B7FFB8B8B8FF9F9F9FFF9C9C9CFF9C9C9CFF9E9E
                9EFFA9A9A9FFA3A3A3FF9F9F9FFF9D9D9DFF9C9C9CFFA0A0A0FFB6B6B6FFA8A8
                A8FFB6B6B6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00BCBCBCFFCACACAFFC7D5CAFF44B15CFF69C280FFB0D9BCFFA6CF
                B3FFBACABFFFA6C3B0FF6FBD88FF83BE95FF4BB167FF2CA94AFFBCCBBFFFCACA
                CAFF838383FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00D8D8D8FFB2B2B2FFB3B3B3FF9C9C9CFFA3A3A3FFB0B0B0FFAEAE
                AEFFB0B0B0FFACACACFFA4A4A4FFA7A7A7FF9D9D9DFF979797FFB0B0B0FFB2B2
                B2FFA1A1A1FFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00F9F9F9FFA0A0A0FFD4D4D4FF9CC6A3FF30A747FF36AC50FFC7E3CDFFE3E9
                E4FFE2E2E2FFDADADAFFC9CFCBFFADC4B2FF2DA94AFF27A542FF8ABE93FFD4D4
                D4FF858585FFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FCFCFCFFBEBEBEFFB5B5B5FFABABABFF989898FF9A9A9AFFB4B4B4FFBABA
                BAFFB8B8B8FFB7B7B7FFB3B3B3FFAEAEAEFF989898FF979797FFA8A8A8FFB5B5
                B5FFA1A1A1FFDCDCDCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00DFDFDFFFA8A8A8FFD5D5D5FF96C59DFF2FA441FF2FA645FF43AF59FFE2E8
                E4FFE2E2E2FFDADADAFFD0D1D0FF51AF65FF24A23DFF23A039FF8ABA91FFD5D5
                D5FF9B9B9BFFA9A9A9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00EEEEEEFFB6B6B6FFB5B5B5FFAAAAAAFF979797FF989898FF9B9B9BFFB9B9
                B9FFB8B8B8FFB7B7B7FFB4B4B4FF9E9E9EFF959595FF959595FFA7A7A7FFB5B5
                B5FFA6A6A6FFCECECEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00C9C9C9FFB9B9B9FFD5D5D5FFC1D6C4FF31A13FFF279F39FFA1D2A9FFEBEB
                EBFFE2E2E2FFD9D9D9FFD0D0D0FF9ABDA0FF38A248FF2F9F3EFFBBC3BCFFD5D5
                D5FFB3B3B3FF939393FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00E0E0E0FFB3B3B3FFB5B5B5FFB2B2B2FF969696FF959595FFADADADFFBABA
                BAFFB8B8B8FFB6B6B6FFB4B4B4FFA9A9A9FF989898FF969696FFAFAFAFFFB5B5
                B5FFACACACFFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00ABABABFFC8C8C8FFD8D8D8FFD1DDD2FFD0E3D2FFD5EBD8FFA5D2AAFF59B1
                64FFDDE0DEFFB5CEB9FF43A651FF3BA148FF8EB292FFA3BAA6FFC6C6C6FFD8D8
                D8FFC7C7C7FF7E7E7EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00CACACAFFB2B2B2FFB6B6B6FFB5B5B5FFB6B6B6FFB8B8B8FFADADADFF9F9F
                9FFFB7B7B7FFB0B0B0FF9A9A9AFF999999FFA6A6A6FFABABABFFB2B2B2FFB6B6
                B6FFB1B1B1FFADADADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8
                F8FFA0A0A0FFD3D3D3FFDADADAFFE6E6E6FFF0F0F0FF64B569FF108F1AFF1191
                1DFF89BF8EFF8ABD8FFF12911EFF11901CFF309737FFBEC0BEFFC8C8C8FFD9D9
                D9FFD3D3D3FF888888FFF8F8F8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
                FBFFB9B9B9FFB4B4B4FFB6B6B6FFB9B9B9FFBCBCBCFFA0A0A0FF8F8F8FFF8F8F
                8FFFA7A7A7FFA7A7A7FF909090FF8F8F8FFF959595FFAFAFAFFFB2B2B2FFB6B6
                B6FFB4B4B4FFA7A7A7FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00ECEC
                ECFFA5A5A5FFD6D6D6FFDCDCDCFFE6E6E6FFF2F2F2FFACD6AEFF08880DFF0B8A
                11FF1A9020FF28962EFF0B8B12FF0A8A10FF63A365FFACBDACFFCCCCCCFFDADA
                DAFFD6D6D6FF9D9D9DFFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00F0F0
                F0FFAFAFAFFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFAFAFAFFF8D8D8DFF8E8E
                8EFF909090FF949494FF8E8E8EFF8E8E8EFF9E9E9EFFADADADFFB3B3B3FFB6B6
                B6FFB5B5B5FFA8A8A8FFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDF
                DFFFB3B3B3FFD7D7D7FFDDDDDDFFE6E6E6FFF3F3F3FFFBFCFBFF4FA64FFF0383
                04FF038305FF188C19FF1A8C1BFF439A44FFBCBEBCFFC4C4C4FFCECECEFFDADA
                DAFFD7D7D7FFB3B3B3FFDFDFDFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00E1E1
                E1FFACACACFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFF9B9B9BFF8C8C
                8CFF8B8B8BFF909090FF909090FF989898FFAFAFAFFFB1B1B1FFB4B4B4FFB6B6
                B6FFB5B5B5FFACACACFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3
                D3FFBCBCBCFFDADADAFFDDDDDDFFE5E5E5FFF4F4F4FFFCFCFCFFF0F2F0FFC9DC
                C9FFC6D6C6FFC3D1C3FFCACECAFFC8C8C8FFBFBFBFFFC5C5C5FFD1D1D1FFDBDB
                DBFFDADADAFFBCBCBCFFD3D3D3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2
                D2FFAFAFAFFFB6B6B6FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFFBCBCBCFFB4B4
                B4FFB2B2B2FFB2B2B2FFB3B3B3FFB2B2B2FFAFAFAFFFB2B2B2FFB5B5B5FFB6B6
                B6FFB6B6B6FFAFAFAFFFD2D2D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
                C8FFC2C2C2FFDEDEDEFFDBDBDBFFE8E8E8FFE2EDE3FFABD5B1FF81C18DFF7BBC
                89FF59AC6DFF5AAB6FFF79B789FF7EB88CFF9BC2A4FFC8D3CAFFD8D8D8FFDBDB
                DBFFDEDEDEFFC2C2C2FFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C5C5
                C5FFB0B0B0FFB7B7B7FFB6B6B6FFBABABAFFB9B9B9FFAEAEAEFFA6A6A6FFA5A5
                A5FF9E9E9EFF9F9F9FFFA4A4A4FFA5A5A5FFAAAAAAFFB3B3B3FFB6B6B6FFB6B6
                B6FFB7B7B7FFB0B0B0FFC5C5C5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C1C1
                C1FFC9C9C9FFE9ECE9FF8BBC90FF50A85AFF359D45FF5CAE69FF5EAE6DFF5DAC
                6EFF50A465FF4EA364FF59A46CFF5AA36BFF57A068FF459856FF569D63FF94BD
                99FFE6EAE7FFC9C9C9FFC1C1C1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B9B9
                B9FFB2B2B2FFBABABAFFA7A7A7FF9C9C9CFF979797FF9E9E9EFF9F9F9FFF9F9F
                9FFF9C9C9CFF9C9C9CFF9E9E9EFF9E9E9EFF9D9D9DFF999999FF9C9C9CFFA8A8
                A8FFB9B9B9FFB2B2B2FFB9B9B9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
                C8FFC6D9C6FF2F9836FF4CA954FF5AAD64FF47A755FF6FB47AFF86B890FF89B3
                92FF9EB2A3FF95AA9BFF79A083FF6F9B7AFF569665FF368F49FF549B5FFF5097
                58FF2F8236FFBDCFBEFFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B3B3
                B3FFB3B3B3FF959595FFA2A2A2FF9E9E9EFF9A9A9AFFA2A2A2FFA6A6A6FFA6A6
                A6FFA9A9A9FFA7A7A7FFA2A2A2FFA0A0A0FF9C9C9CFF969696FF9B9B9BFF9A9A
                9AFF939393FFB0B0B0FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D0D9
                D0FF1C8F21FF51AA57FF69B66FFF9FC7A4FFD5DBD6FFDDDDDDFFD5D5D5FFCBCB
                CBFFC1C1C1FFB6B6B6FFACACACFFA1A1A1FF989898FF8F9390FF6B8D70FF5797
                5EFF4B9351FF17731DFFC8D2C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B4B4
                B4FF919191FF9C9C9CFFA6A6A6FFABABABFFB5B5B5FFB7B7B7FFB5B5B5FFB2B2
                B2FFB0B0B0FFADADADFFABABABFFA8A8A8FFA6A6A6FFA4A4A4FF9E9E9EFF9B9B
                9BFF999999FF8D8D8DFFB2B2B2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF0076B3
                79FF2B9831FF8FC392FFE7E9E7FFDFDFDFFFE2E2E2FFE4E4E4FFDCDCDCFFD4D4
                D4FFCACACAFFBFBFBFFFB5B5B5FFAAAAAAFFA1A1A1FF999999FF959595FF9393
                93FF82A785FF2F8234FF649A66FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A2A2
                A2FF949494FFACACACFFD5D5D5FFB7B7B7FFB8B8B8FFB9B9B9FFB7B7B7FFB5B5
                B5FFB2B2B2FFAFAFAFFFADADADFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5A5FFA4A4
                A4FFA3A3A3FF939393FF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00439C
                46FF38953CFF5A935EFFEAEAEAFFE2E2E2FFE5E5E5FFE8E8E8FFE3E3E3FFDBDB
                DBFFD2D2D2FFC8C8C8FFBEBEBEFFB3B3B3FFA9A9A9FFA1A1A1FF9B9B9BFF9797
                97FF5A835EFF3E8242FF307C32FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009898
                98FF969696FFA0A0A0FFD6D6D6FFB8B8B8FFB9B9B9FFBABABAFFB8B8B8FFB6B6
                B6FFB4B4B4FFB2B2B2FFAFAFAFFFACACACFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5
                A5FF9A9A9AFF959595FF929292FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00428D45FF0A640FFF2A7931FFC2D1C4FFE6E6E6FFE9E9E9FFE6E6E6FFE0E0
                E0FFD8D8D8FFCFCFCFFFC5C5C5FFBABABAFFB0B0B0FFA7A7A7FF8E9A90FF3071
                39FF125C19FF356F37FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF009C9C9CFF8A8A8AFF919191FFB1B1B1FFB9B9B9FFBABABAFFB9B9B9FFB8B8
                B8FFB6B6B6FFB3B3B3FFB1B1B1FFAEAEAEFFACACACFFA9A9A9FFA4A4A4FF9292
                92FF8B8B8BFF989898FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00F4F8F4FF2B772FFF0B6813FF0E6E19FF227D30FF559B61FF84B68EFF99C0
                A2FFCFD7D1FFCCD0CCFF8CB495FF76A782FF4C915DFF267C38FF166E26FF1465
                1FFF286A2EFFEFF3EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FAFAFAFF9A9A9AFF8B8B8BFF8C8C8CFF919191FF9C9C9CFFA6A6A6FFAAAA
                AAFFB4B4B4FFB3B3B3FFA7A7A7FFA2A2A2FF9A9A9AFF929292FF8E8E8EFF8C8C
                8CFF969696FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF0066A16BFF10701BFF10741FFF127A25FF15802BFF1785
                30FF198834FF1A8A37FF1B8A37FF1A8635FF197F31FF18772CFF176F27FF5F96
                67FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00B7B7B7FF8D8D8DFF8D8D8DFF8E8E8EFF909090FF9191
                91FF919191FF929292FF929292FF919191FF909090FF8F8F8FFF8F8F8FFFB1B1
                B1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00F4F9F5FF84B88CFF3F944FFF278A3BFF218A
                39FF198834FF1A8A37FF248F3FFF2A8F43FF439757FF84B78FFFEFF5F0FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFC4C4C4FFA4A4A4FF999999FF9696
                96FF919191FF929292FF979797FF999999FFA5A5A5FFC4C4C4FFF8F8F8FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
              OptionsImage.NumGlyphs = 2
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
            object Label7: TLabel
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
            object Label8: TLabel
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
                    424D361200000000000036000000280000003000000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00CCD2E2FFB9BDCFFFD8D1D7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00E7E7E7FFDBDBDBFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00C8D0E1FF285A9FFF2B5899FF626F8DFFABA2AEFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00E5E5E5FF9B9B9BFF979797FF9D9D9DFFC8C8C8FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8D1
                    E3FF285EA5FF5BD3F9FF77DBF4FF26589FFF707B9BFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6
                    E6FF9B9B9BFFADADADFFB0B0B0FF979797FFABABABFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8D2E5FF2963
                    ACFF5BD5FAFF7EE3FAFF45AFF1FF1879DEFF255099FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6E6FF9D9D
                    9DFFAEAEAEFFB2B2B2FFA8A8A8FF9E9E9EFF9A9A9AFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D4E7FF2967B4FF5CD5
                    FAFF7FE3FAFF45AFF1FF177FE4FF1F5AADFFC9D4E5FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6E6FF9E9E9EFFAEAE
                    AEFFB2B2B2FFA8A8A8FF9F9F9FFF9B9B9BFFE6E6E6FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D5E9FF296CBAFF5CD5FCFF7FE3
                    FAFF44AFF1FF177FE4FF1F5EB6FFC9D5E9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FF9F9F9FFFAEAEAEFFB2B2
                    B2FFA8A8A8FF9F9F9FFF9C9C9CFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00C9D6EAFF2971C1FF5CD5FCFF7EE3FAFF44AF
                    F1FF177FE4FF1F63BDFFC9D6EAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FFA0A0A0FFAEAEAEFFB2B2B2FFA8A8
                    A8FF9F9F9FFF9D9D9DFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00F7F6F7FFE7E5E6FFE6E5E6FFF4F3F3FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00447DC5FF51C3F4FF7EE3FAFF44AFEFFF177F
                    E4FF1F67C3FFC9D8ECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFF1F1F1FFF1F1F1FFF8F8F8FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00ADADADFFABABABFFB2B2B2FFA8A8A8FF9F9F
                    9FFF9E9E9EFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FDFCFCFFB6B2B6FF6A636CFF483F48FF564950FF534952FF453B45FF5C54
                    5CFFA8A3A8FFF7F7F7FFEFEDF1FFB4C2D5FF2E79C8FF3DA2E9FF1780E4FF1F6C
                    C8FFC9D9EDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FEFEFEFFD5D5D5FFA9A9A9FF929292FF939393FF939393FF909090FFA2A2
                    A2FFCDCDCDFFFAFAFAFFF4F4F4FFCECECEFF9E9E9EFFA6A6A6FF9F9F9FFF9F9F
                    9FFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEE
                    EFFF6C646EFF66574AFFAD9D6FFFFBDCACFFFFE6C4FFFFEECDFFFFF5CCFFC0C8
                    A6FF606263FF483C48FF71647FFF9CA1B6FF91A9BCFF2372CBFF1F70D2FFC9DB
                    F1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5
                    F5FFA8A8A8FF959595FFA4A4A4FFB5B5B5FFB8B8B8FFBABABAFFBABABAFFAEAE
                    AEFF989898FF949494FFA0A0A0FFA9A9A9FFA9A9A9FF9D9D9DFFA0A0A0FFE8E8
                    E8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEEEFFF5D56
                    61FF8E7753FFF2C18FFFFFCFA9FFFFD6B3FFFFE6C9FFFFEDD0FFFFF2D3FFFFF8
                    D8FFFFFCDFFF97ACA6FF453B45FF726374FFC8C1CBFFE0EEFAFFD4E3F5FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5F5FF9E9E
                    9EFF9C9C9CFFB0B0B0FFB4B4B4FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBBBB
                    BBFFBCBCBCFFA8A8A8FF909090FF9B9B9BFFD5D5D5FFF2F2F2FFEDEDEDFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007A737EFF8D73
                    4FFFEAB486FFF5BC91FFF6BD91FFFFD8B6FFFFE8CDFFFFEED2FFFFF3D7FFFFF9
                    E0FFFFFDE9FFFFFEF0FF95AEADFF463C49FFCDC9CDFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AEAEAEFF9B9B
                    9BFFADADADFFB0B0B0FFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                    BCFFBDBDBDFFBEBEBEFFA9A9A9FF909090FFDFDFDFFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9C6CBFF6F5C51FFDAA5
                    74FFEDB489FFE2A97EFFF8BF93FFFFDAB9FFFFE7CDFFFFEED5FFFFF4DAFFFFF9
                    E3FFFFFDEFFFFFFEF7FFFFFEEEFF6B7175FFA5A1A7FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDEFF979797FFA9A9
                    A9FFAEAEAEFFABABABFFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                    BCFFBEBEBEFFBFBFBFFFBEBEBEFF9C9C9CFFCBCBCBFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008F8792FFA07F52FFE1A8
                    7DFFDBA277FFDDA479FFF6BD92FFFFD7B5FFFFE7CEFFFFEDD4FFFFF2DAFFFFF7
                    E1FFFFFAE7FFFFFDEDFFFFFCE7FFCCD6C0FF5D555FFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B7B7B7FF9E9E9EFFABAB
                    ABFFA9A9A9FFAAAAAAFFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                    BCFFBDBDBDFFBEBEBEFFBDBDBDFFB2B2B2FF9F9F9FFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00706471FFC4905DFFDDA4
                    79FFD39A6FFFF8BF94FFFFD0ACFFFFDABCFFFFEBD8FFFFEBD4FFFFEED7FFFFF4
                    DDFFFFF7E1FFFFF8E1FFFFF9DEFFFFFAD7FF5D525FFFF0F0F1FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFA4A4A4FFAAAA
                    AAFFA7A7A7FFB0B0B0FFB4B4B4FFB7B7B7FFBABABAFFBABABAFFBBBBBBFFBCBC
                    BCFFBCBCBCFFBCBCBCFFBCBCBCFFBCBCBCFF969696FFF7F7F7FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007C6A78FFC0895BFFDAA1
                    76FFEFB68BFFDAA176FFE5AC81FFFDC498FFFFDCBDFFFFEFE0FFFFECD5FFFFEE
                    D6FFFFF2DAFFFFF4DAFFFFF3D8FFFFF2CFFF7D7179FFD6D5D8FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFA3A3A3FFA9A9
                    A9FFAEAEAEFFA9A9A9FFACACACFFB2B2B2FFB7B7B7FFBBBBBBFFBABABAFFBABA
                    BAFFBBBBBBFFBBBBBBFFBBBBBBFFBABABAFF9D9D9DFFE7E7E7FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007E7181FFBE8759FFD89F
                    74FFE4AB80FFFFCCA5FFFFE1CBFFFFDBBFFFFFCCA4FFFFDFC3FFFFECDBFFFFE9
                    D1FFFFECD3FFFFEDD3FFFFEDD1FFFFEFCEFF7F767BFFDAD8DBFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA2A2A2FFA8A8
                    A8FFABABABFFB4B4B4FFB8B8B8FFB7B7B7FFB3B3B3FFB8B8B8FFBBBBBBFFBABA
                    BAFFBABABAFFBABABAFFBABABAFFBABABAFF9E9E9EFFE9E9E9FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00827788FFBF8857FFD097
                    6CFFF3BA8FFFFFE1CBFFFFEEE2FFFFF9F5FFFFDABDFFFFCBA3FFFFE6D1FFFFE4
                    CBFFFFE5CBFFFFE7CDFFFFE7CCFFFFECC2FF6A5E6BFFF1F1F2FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFA2A2A2FFA6A6
                    A6FFAFAFAFFFB8B8B8FFBBBBBBFFBEBEBEFFB7B7B7FFB3B3B3FFB9B9B9FFB9B9
                    B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FF999999FFF7F7F7FFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A8A0ACFFA68053FFCB92
                    67FFEBB287FFFFD9BBFFFFEADAFFFFF1E7FFFFDEC5FFF1B88DFFFFDBBFFFFFCC
                    A3FFFED3AEFFFFD8B6FFFFDDC0FFD3C594FF796F7CFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0C0FF9F9F9FFFA5A5
                    A5FFADADADFFB6B6B6FFBABABAFFBCBCBCFFB8B8B8FFAFAFAFFFB7B7B7FFB3B3
                    B3FFB5B5B5FFB6B6B6FFB7B7B7FFAEAEAEFFA9A9A9FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDCE0FF8B776FFFBF86
                    56FFD9A075FFFCC398FFFFDCC2FFFFE5D2FFFFCCA5FFFBC297FFFCC398FFECB3
                    88FFF3BA8EFFFFC99EFFFCD1A0FF8C8171FFBCB8BEFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FF9E9E9EFFA2A2
                    A2FFA9A9A9FFB1B1B1FFB7B7B7FFB9B9B9FFB4B4B4FFB1B1B1FFB1B1B1FFADAD
                    ADFFAFAFAFFFB3B3B3FFB3B3B3FF9F9F9FFFD4D4D4FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00ABA4AFFF9D7E
                    5CFFC0885CFFDBA277FFEEB58AFFFBC297FFF6BD92FFEEB58AFFD1986DFFDDA4
                    79FFF1B88DFFF4BE91FFB09F77FF847A89FFFCFDFDFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BFBFBFFF9F9F
                    9FFFA3A3A3FFA9A9A9FFAEAEAEFFB1B1B1FFB0B0B0FFAEAEAEFFA7A7A7FFAAAA
                    AAFFAFAFAFFFB0B0B0FFA5A5A5FFADADADFFFEFEFEFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF9C92
                    9FFFA0825FFFBF8857FFCD9469FFD69D72FFDDA479FFDBA277FFE3AA7FFFEAB1
                    86FFDFAC7BFFAB976FFF857988FFE9E8EBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFFB0B0
                    B0FFA0A0A0FFA2A2A2FFA6A6A6FFA8A8A8FFAAAAAAFFA9A9A9FFABABABFFADAD
                    ADFFABABABFFA4A4A4FFA7A7A7FFF1F1F1FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
                    FAFFB2ABB5FF98867DFFAD875AFFC38C5BFFBC8558FFC28B5DFFCF9967FFBA96
                    68FF958475FF968F9BFFEDECEFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
                    FBFFC1C1C1FFA2A2A2FFA1A1A1FFA3A3A3FFA2A2A2FFA3A3A3FFA6A6A6FFA4A4
                    A4FFA1A1A1FFB3B3B3FFF3F3F3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00E4E0E4FFB7AFBAFF9D91A0FF9F919DFFA1939DFF968B9BFFA69F
                    ABFFD7D3D8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00E8E8E8FFC4C4C4FFACACACFFA6A6A6FFA6A6A6FFA9A9A9FFBBBB
                    BBFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                  OptionsImage.NumGlyphs = 2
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
                    424D361200000000000036000000280000003000000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00E0E0E0FFABABABFFB8B8B8FFC6C6C6FFCECE
                    CEFFCECECEFFCACACAFFC3C3C3FFBABABAFFB0B0B0FFAAAAAAFFE0E0E0FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00EFEFEFFFC9C9C9FFBABABAFFB3B3B3FFB3B3
                    B3FFB3B3B3FFB2B2B2FFB0B0B0FFB0B0B0FFB8B8B8FFC9C9C9FFEFEFEFFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00919191FFEBEBEBFFFCFCFCFFF4F4F4FFECEC
                    ECFFE2E2E2FFDADADAFFD1D1D1FFCACACAFFC5C5C5FFC6C6C6FF8B8B8BFFAEAE
                    AEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFBBBBBBFFBFBFBFFFBDBDBDFFBBBB
                    BBFFB8B8B8FFB7B7B7FFB5B5B5FFB3B3B3FFB1B1B1FFB2B2B2FFA4A4A4FFCBCB
                    CBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FCFCFCFFC0C0C0FFB3B3B3FFA8CEB2FF3DB663FF3DBB69FF44C0
                    74FF97CAACFF61C78BFF47C378FF42BE6FFF4DB770FFA2AEA6FFACACACFF9595
                    95FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FEFEFEFFDBDBDBFFACACACFFAEAEAEFF9C9C9CFF9D9D9DFF9F9F
                    9FFFABABABFFA4A4A4FFA0A0A0FF9E9E9EFF9F9F9FFFA9A9A9FFABABABFFA6A6
                    A6FFD0D0D0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00E6E6E6FFAEAEAEFFE0E0E0FF4FB468FF3AB45CFF39B661FF3FBC
                    6AFF91C3A3FF5CC182FF41BE6EFF3DBA67FF40B363FF5CAE72FFD9D9D9FFA2A2
                    A2FF9F9F9FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00F1F1F1FFB7B7B7FFB8B8B8FF9F9F9FFF9C9C9CFF9C9C9CFF9E9E
                    9EFFA9A9A9FFA3A3A3FF9F9F9FFF9D9D9DFF9C9C9CFFA0A0A0FFB6B6B6FFA8A8
                    A8FFB6B6B6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00BCBCBCFFCACACAFFC7D5CAFF44B15CFF69C280FFB0D9BCFFA6CF
                    B3FFBACABFFFA6C3B0FF6FBD88FF83BE95FF4BB167FF2CA94AFFBCCBBFFFCACA
                    CAFF838383FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00D8D8D8FFB2B2B2FFB3B3B3FF9C9C9CFFA3A3A3FFB0B0B0FFAEAE
                    AEFFB0B0B0FFACACACFFA4A4A4FFA7A7A7FF9D9D9DFF979797FFB0B0B0FFB2B2
                    B2FFA1A1A1FFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00F9F9F9FFA0A0A0FFD4D4D4FF9CC6A3FF30A747FF36AC50FFC7E3CDFFE3E9
                    E4FFE2E2E2FFDADADAFFC9CFCBFFADC4B2FF2DA94AFF27A542FF8ABE93FFD4D4
                    D4FF858585FFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FCFCFCFFBEBEBEFFB5B5B5FFABABABFF989898FF9A9A9AFFB4B4B4FFBABA
                    BAFFB8B8B8FFB7B7B7FFB3B3B3FFAEAEAEFF989898FF979797FFA8A8A8FFB5B5
                    B5FFA1A1A1FFDCDCDCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00DFDFDFFFA8A8A8FFD5D5D5FF96C59DFF2FA441FF2FA645FF43AF59FFE2E8
                    E4FFE2E2E2FFDADADAFFD0D1D0FF51AF65FF24A23DFF23A039FF8ABA91FFD5D5
                    D5FF9B9B9BFFA9A9A9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00EEEEEEFFB6B6B6FFB5B5B5FFAAAAAAFF979797FF989898FF9B9B9BFFB9B9
                    B9FFB8B8B8FFB7B7B7FFB4B4B4FF9E9E9EFF959595FF959595FFA7A7A7FFB5B5
                    B5FFA6A6A6FFCECECEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00C9C9C9FFB9B9B9FFD5D5D5FFC1D6C4FF31A13FFF279F39FFA1D2A9FFEBEB
                    EBFFE2E2E2FFD9D9D9FFD0D0D0FF9ABDA0FF38A248FF2F9F3EFFBBC3BCFFD5D5
                    D5FFB3B3B3FF939393FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00E0E0E0FFB3B3B3FFB5B5B5FFB2B2B2FF969696FF959595FFADADADFFBABA
                    BAFFB8B8B8FFB6B6B6FFB4B4B4FFA9A9A9FF989898FF969696FFAFAFAFFFB5B5
                    B5FFACACACFFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00ABABABFFC8C8C8FFD8D8D8FFD1DDD2FFD0E3D2FFD5EBD8FFA5D2AAFF59B1
                    64FFDDE0DEFFB5CEB9FF43A651FF3BA148FF8EB292FFA3BAA6FFC6C6C6FFD8D8
                    D8FFC7C7C7FF7E7E7EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00CACACAFFB2B2B2FFB6B6B6FFB5B5B5FFB6B6B6FFB8B8B8FFADADADFF9F9F
                    9FFFB7B7B7FFB0B0B0FF9A9A9AFF999999FFA6A6A6FFABABABFFB2B2B2FFB6B6
                    B6FFB1B1B1FFADADADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8
                    F8FFA0A0A0FFD3D3D3FFDADADAFFE6E6E6FFF0F0F0FF64B569FF108F1AFF1191
                    1DFF89BF8EFF8ABD8FFF12911EFF11901CFF309737FFBEC0BEFFC8C8C8FFD9D9
                    D9FFD3D3D3FF888888FFF8F8F8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
                    FBFFB9B9B9FFB4B4B4FFB6B6B6FFB9B9B9FFBCBCBCFFA0A0A0FF8F8F8FFF8F8F
                    8FFFA7A7A7FFA7A7A7FF909090FF8F8F8FFF959595FFAFAFAFFFB2B2B2FFB6B6
                    B6FFB4B4B4FFA7A7A7FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00ECEC
                    ECFFA5A5A5FFD6D6D6FFDCDCDCFFE6E6E6FFF2F2F2FFACD6AEFF08880DFF0B8A
                    11FF1A9020FF28962EFF0B8B12FF0A8A10FF63A365FFACBDACFFCCCCCCFFDADA
                    DAFFD6D6D6FF9D9D9DFFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00F0F0
                    F0FFAFAFAFFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFAFAFAFFF8D8D8DFF8E8E
                    8EFF909090FF949494FF8E8E8EFF8E8E8EFF9E9E9EFFADADADFFB3B3B3FFB6B6
                    B6FFB5B5B5FFA8A8A8FFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDF
                    DFFFB3B3B3FFD7D7D7FFDDDDDDFFE6E6E6FFF3F3F3FFFBFCFBFF4FA64FFF0383
                    04FF038305FF188C19FF1A8C1BFF439A44FFBCBEBCFFC4C4C4FFCECECEFFDADA
                    DAFFD7D7D7FFB3B3B3FFDFDFDFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00E1E1
                    E1FFACACACFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFF9B9B9BFF8C8C
                    8CFF8B8B8BFF909090FF909090FF989898FFAFAFAFFFB1B1B1FFB4B4B4FFB6B6
                    B6FFB5B5B5FFACACACFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3
                    D3FFBCBCBCFFDADADAFFDDDDDDFFE5E5E5FFF4F4F4FFFCFCFCFFF0F2F0FFC9DC
                    C9FFC6D6C6FFC3D1C3FFCACECAFFC8C8C8FFBFBFBFFFC5C5C5FFD1D1D1FFDBDB
                    DBFFDADADAFFBCBCBCFFD3D3D3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2
                    D2FFAFAFAFFFB6B6B6FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFFBCBCBCFFB4B4
                    B4FFB2B2B2FFB2B2B2FFB3B3B3FFB2B2B2FFAFAFAFFFB2B2B2FFB5B5B5FFB6B6
                    B6FFB6B6B6FFAFAFAFFFD2D2D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
                    C8FFC2C2C2FFDEDEDEFFDBDBDBFFE8E8E8FFE2EDE3FFABD5B1FF81C18DFF7BBC
                    89FF59AC6DFF5AAB6FFF79B789FF7EB88CFF9BC2A4FFC8D3CAFFD8D8D8FFDBDB
                    DBFFDEDEDEFFC2C2C2FFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C5C5
                    C5FFB0B0B0FFB7B7B7FFB6B6B6FFBABABAFFB9B9B9FFAEAEAEFFA6A6A6FFA5A5
                    A5FF9E9E9EFF9F9F9FFFA4A4A4FFA5A5A5FFAAAAAAFFB3B3B3FFB6B6B6FFB6B6
                    B6FFB7B7B7FFB0B0B0FFC5C5C5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C1C1
                    C1FFC9C9C9FFE9ECE9FF8BBC90FF50A85AFF359D45FF5CAE69FF5EAE6DFF5DAC
                    6EFF50A465FF4EA364FF59A46CFF5AA36BFF57A068FF459856FF569D63FF94BD
                    99FFE6EAE7FFC9C9C9FFC1C1C1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B9B9
                    B9FFB2B2B2FFBABABAFFA7A7A7FF9C9C9CFF979797FF9E9E9EFF9F9F9FFF9F9F
                    9FFF9C9C9CFF9C9C9CFF9E9E9EFF9E9E9EFF9D9D9DFF999999FF9C9C9CFFA8A8
                    A8FFB9B9B9FFB2B2B2FFB9B9B9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
                    C8FFC6D9C6FF2F9836FF4CA954FF5AAD64FF47A755FF6FB47AFF86B890FF89B3
                    92FF9EB2A3FF95AA9BFF79A083FF6F9B7AFF569665FF368F49FF549B5FFF5097
                    58FF2F8236FFBDCFBEFFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B3B3
                    B3FFB3B3B3FF959595FFA2A2A2FF9E9E9EFF9A9A9AFFA2A2A2FFA6A6A6FFA6A6
                    A6FFA9A9A9FFA7A7A7FFA2A2A2FFA0A0A0FF9C9C9CFF969696FF9B9B9BFF9A9A
                    9AFF939393FFB0B0B0FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D0D9
                    D0FF1C8F21FF51AA57FF69B66FFF9FC7A4FFD5DBD6FFDDDDDDFFD5D5D5FFCBCB
                    CBFFC1C1C1FFB6B6B6FFACACACFFA1A1A1FF989898FF8F9390FF6B8D70FF5797
                    5EFF4B9351FF17731DFFC8D2C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B4B4
                    B4FF919191FF9C9C9CFFA6A6A6FFABABABFFB5B5B5FFB7B7B7FFB5B5B5FFB2B2
                    B2FFB0B0B0FFADADADFFABABABFFA8A8A8FFA6A6A6FFA4A4A4FF9E9E9EFF9B9B
                    9BFF999999FF8D8D8DFFB2B2B2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF0076B3
                    79FF2B9831FF8FC392FFE7E9E7FFDFDFDFFFE2E2E2FFE4E4E4FFDCDCDCFFD4D4
                    D4FFCACACAFFBFBFBFFFB5B5B5FFAAAAAAFFA1A1A1FF999999FF959595FF9393
                    93FF82A785FF2F8234FF649A66FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A2A2
                    A2FF949494FFACACACFFD5D5D5FFB7B7B7FFB8B8B8FFB9B9B9FFB7B7B7FFB5B5
                    B5FFB2B2B2FFAFAFAFFFADADADFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5A5FFA4A4
                    A4FFA3A3A3FF939393FF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00439C
                    46FF38953CFF5A935EFFEAEAEAFFE2E2E2FFE5E5E5FFE8E8E8FFE3E3E3FFDBDB
                    DBFFD2D2D2FFC8C8C8FFBEBEBEFFB3B3B3FFA9A9A9FFA1A1A1FF9B9B9BFF9797
                    97FF5A835EFF3E8242FF307C32FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009898
                    98FF969696FFA0A0A0FFD6D6D6FFB8B8B8FFB9B9B9FFBABABAFFB8B8B8FFB6B6
                    B6FFB4B4B4FFB2B2B2FFAFAFAFFFACACACFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5
                    A5FF9A9A9AFF959595FF929292FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00428D45FF0A640FFF2A7931FFC2D1C4FFE6E6E6FFE9E9E9FFE6E6E6FFE0E0
                    E0FFD8D8D8FFCFCFCFFFC5C5C5FFBABABAFFB0B0B0FFA7A7A7FF8E9A90FF3071
                    39FF125C19FF356F37FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF009C9C9CFF8A8A8AFF919191FFB1B1B1FFB9B9B9FFBABABAFFB9B9B9FFB8B8
                    B8FFB6B6B6FFB3B3B3FFB1B1B1FFAEAEAEFFACACACFFA9A9A9FFA4A4A4FF9292
                    92FF8B8B8BFF989898FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00F4F8F4FF2B772FFF0B6813FF0E6E19FF227D30FF559B61FF84B68EFF99C0
                    A2FFCFD7D1FFCCD0CCFF8CB495FF76A782FF4C915DFF267C38FF166E26FF1465
                    1FFF286A2EFFEFF3EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FAFAFAFF9A9A9AFF8B8B8BFF8C8C8CFF919191FF9C9C9CFFA6A6A6FFAAAA
                    AAFFB4B4B4FFB3B3B3FFA7A7A7FFA2A2A2FF9A9A9AFF929292FF8E8E8EFF8C8C
                    8CFF969696FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF0066A16BFF10701BFF10741FFF127A25FF15802BFF1785
                    30FF198834FF1A8A37FF1B8A37FF1A8635FF197F31FF18772CFF176F27FF5F96
                    67FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00B7B7B7FF8D8D8DFF8D8D8DFF8E8E8EFF909090FF9191
                    91FF919191FF929292FF929292FF919191FF909090FF8F8F8FFF8F8F8FFFB1B1
                    B1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00F4F9F5FF84B88CFF3F944FFF278A3BFF218A
                    39FF198834FF1A8A37FF248F3FFF2A8F43FF439757FF84B78FFFEFF5F0FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFC4C4C4FFA4A4A4FF999999FF9696
                    96FF919191FF929292FF979797FF999999FFA5A5A5FFC4C4C4FFF8F8F8FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                  OptionsImage.NumGlyphs = 2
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
                    424D361200000000000036000000280000003000000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F6FAFFE1DCEBFFD5CC
                    E2FFDDD7E8FFF9F8FBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFEBEBEBFFE2E2
                    E2FFE8E8E8FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F4F7FFA799C3FF7359A0FF7458
                    A1FF795EA3FF9A87BCFFE5E1EFFFFEFDFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F7FFC5C5C5FF9F9F9FFF9E9E
                    9EFFA2A2A2FFBABABAFFEEEEEEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00F8F8F8FFAAA8B2FF7C6C9DFF866AB3FF977B
                    BFFF8D6EB9FF8164B1FF836DB4FFE8E4F2FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00F4F4F4FFB3B3B3FFA0A0A0FFA2A2A2FFA6A6
                    A6FFA4A4A4FFA1A1A1FFABABABFFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FBFBFBFFDEDDDCFFC3C3C3FF939393FF929094FFBAB1
                    CAFFAE99D8FF9277CCFF8067BEFF9B8CCBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00F7F7F7FFC0C0C0FFB0B0B0FFA4A4A4FFA4A4A4FFAFAF
                    AFFFADADADFFA7A7A7FFA3A3A3FFBEBEBEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FAFDFFFFC8D6DEFFBAB9B9FF8C8C8CFF626262FF818182FFCACA
                    CDFFEEECF6FF9A88DBFF836ED4FF7C6BC8FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FDFDFDFFCACACAFFAFAFAFFFA3A3A3FF989898FFA0A0A0FFB2B2
                    B2FFBCBCBCFFAAAAAAFFA5A5A5FFAAAAAAFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00F9FDFFFF83C8F4FF1697F0FF449EE3FF86ACCEFFB1B1B4FFABABAFFF9191
                    94FFBABABEFFA8A6B1FF7D6FD9FF7064D3FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FDFDFDFFCECECEFFA2A2A2FFA9A9A9FFB3B3B3FFACACACFFABABABFFA4A4
                    A4FFAEAEAEFFAAAAAAFFA5A5A5FFA4A4A4FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFD
                    FFFF8CCDF4FF2099EEFF289AF5FF2C9CFCFF3BA3FEFF8EC9FDFFE4EAF4FFAEAE
                    B1FF6C6C6EFF6F6F71FF5D5A8CFF675FDDFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFD
                    FDFFD1D1D1FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7A7FFBABABAFFBABABAFFABAB
                    ABFF9B9B9BFF9B9B9BFF9A9A9AFFA3A3A3FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFDFFFF8BCC
                    F4FF1F99F0FF289AF5FF309DFAFF39A0FEFF41A4FFFF50AFFFFF7DBEEEFFA6A9
                    AEFF5F5F60FF39393AFF3D3D3CFF7472D9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFFD1D1
                    D1FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7A7FFA8A8A8FFACACACFFB2B2B2FFAAAA
                    AAFF979797FF8E8E8EFF8F8F8FFFB0B0B0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008CCDF5FF1F99
                    EFFF289AF5FF319CFAFF399FFEFF42A4FFFF4FAEFEFF59B8FCFF6CC5F8FF6BA9
                    C7FF4B4A4AFF2B2B2BFF5C5C5CFFF7F7FCFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2D2FFA3A3
                    A3FFA4A4A4FFA5A5A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFB2B2B2FFA9A9
                    A9FF929292FF8A8A8AFF9E9E9EFFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008ECEF4FF1E99EEFF279B
                    F5FF309CFAFF389FFEFF43A4FFFF4DADFFFF59B8FAFF64C2F7FF71CCF6FF8DD5
                    F4FF5D7F87FF797978FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2D2FFA3A3A3FFA4A4
                    A4FFA5A5A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFADADADFFAEAEAEFFB8B8
                    B8FF9E9E9EFFB5B5B5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0090CEF4FF1E9AEFFF279BF5FF309D
                    FAFF399FFDFF42A5FFFF4EADFFFF58B7FBFF64C0F7FF70CAF6FF84D6F8FF8CDB
                    FFFFDFEFF7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3D3FFA3A3A3FFA4A4A4FFA5A5
                    A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFACACACFFAEAEAEFFB1B1B1FFB3B3
                    B3FFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF0097D1F6FF1E9AEDFF269BF4FF2F9DFAFF389F
                    FDFF41A4FFFF4DACFFFF57B6FCFF63C0F7FF6FC9F5FF83D6F8FF8FDBFEFFB7E4
                    FFFFFEFFFFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00D6D6D6FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7
                    A7FFA8A8A8FFAAAAAAFFABABABFFACACACFFAEAEAEFFB1B1B1FFB3B3B3FFD6D6
                    D6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF009ED5F6FF1F9BEEFF259BF3FF2E9DF8FF369FFDFF3EA3
                    FFFF49ABFFFF55B4FCFF61BEF9FF6BC8F6FF7CD3F7FF90DCFDFFB1E2FFFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00D8D8D8FFA4A4A4FFA4A4A4FFA5A5A5FFA6A6A6FFA8A8
                    A8FFA9A9A9FFABABABFFACACACFFAEAEAEFFB0B0B0FFB3B3B3FFD0D0D0FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00A3D7F5FF1E99ECFF239AF2FF2C9CF7FF359EFCFF3DA1FFFF48A8
                    FFFF54B2FCFF5FBDF9FF6BC5F6FF7AD0F7FF8DDBFCFFACE1FFFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00DCDCDCFFA5A5A5FFA3A3A3FFA5A5A5FFA6A6A6FFA7A7A7FFA9A9
                    A9FFAAAAAAFFACACACFFADADADFFB0B0B0FFB3B3B3FFCCCCCCFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00C2E6FAFF46B2F1FF30A3F3FF2498F6FF319CFBFF3CA1FFFF46A8FFFF52B0
                    FDFF5EBBF9FF69C5F6FF79D0F6FF8EDAFCFFA8E0FFFFFEFFFFFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00E2E2E2FFAAAAAAFFA5A5A5FFA4A4A4FFA6A6A6FFA7A7A7FFA9A9A9FFAAAA
                    AAFFACACACFFADADADFFAFAFAFFFB3B3B3FFC9C9C9FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D5F1
                    FFFFB0E5FFFFAFE4FDFFA1DDFDFF79C8FDFF42A5FFFF44A5FFFF51B1FDFF5CBB
                    F9FF68C4F6FF79CFF5FF8DDAFDFFA6E0FFFFF9FDFFFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E3E3
                    E3FFB7B7B7FFB6B6B6FFB4B4B4FFAFAFAFFFA8A8A8FFA8A8A8FFAAAAAAFFACAC
                    ACFFADADADFFAFAFAFFFB3B3B3FFC7C7C7FFFCFCFCFFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B1E6
                    FFFFC6F0FFFFDCF9FFFFDDFAFFFFC8F0FFFF97D7FFFF5EB8FCFF5BB9F9FF67C4
                    F5FF79D1F7FF8DDAFCFFA4DFFFFFF4FBFFFFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C4C4
                    C4FFB9B9B9FFBCBCBCFFBCBCBCFFB9B9B9FFB3B3B3FFACACACFFABABABFFADAD
                    ADFFB0B0B0FFB2B2B2FFC5C5C5FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B4E8
                    FFFFBCEDFFFFD0F6FFFFD6F8FFFFD8F8FFFFC8F2FFFF98DAFEFF6EC8F7FF75CE
                    F5FF8DDBFCFFA1DEFFFFEFF8FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9C9
                    C9FFB8B8B8FFBBBBBBFFBBBBBBFFBBBBBBFFBABABAFFB4B4B4FFAEAEAEFFAFAF
                    AFFFB3B3B3FFC4C4C4FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFFFFA6DB
                    F2FFC0F5FFFFC6F5FFFFC5F2FFFFCAF4FFFFCEF5FFFFBAEDFFFF90DAFBFF8CDB
                    FDFF9DDCFFFFEDF9FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0
                    C0FFB9B9B9FFBABABAFFB9B9B9FFBABABAFFBABABAFFB8B8B8FFB3B3B3FFB3B3
                    B3FFC2C2C2FFF4F4F4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9FAFBFF889B
                    A2FFA2C4CFFFB9ECFAFFBCF2FFFFBBEFFFFFC1F1FFFFBEEFFFFFA1E3FFFF99DB
                    FFFFE8F7FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFFA5A5
                    A5FFAFAFAFFFB7B7B7FFB9B9B9FFB8B8B8FFB9B9B9FFB9B9B9FFB5B5B5FFC1C1
                    C1FFF2F2F2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F6F7F8FF948B
                    87FF787A7AFF95B9C3FFB6F1FFFFB3EEFFFFB3EEFFFFB5EFFFFFA7E2FFFFE4F5
                    FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9F9F9FFA3A3
                    A3FF9E9E9EFFACACACFFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFC1C1C1FFEFEF
                    EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EEF0F0FF8988
                    87FF4B4544FF607479FF95D1E4FFA4EBFFFF99E2FFFF97E1FFFFDBF3FFFFFEFF
                    FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F4F4F4FFA2A2
                    A2FF919191FF9B9B9BFFB0B0B0FFB6B6B6FFB4B4B4FFB4B4B4FFE8E8E8FFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D0CFCFFF3939
                    39FF454133FF869297FFD0E9F3FFE4F8FFFFF4FCFFFFFBFEFFFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E4E4E4FF8E8E
                    8EFF9C9C9CFFBEBEBEFFE3E3E3FFEEEEEEFFF8F8F8FFFDFDFDFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8F8FFFBFB
                    FAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FCFCFCFFFDFD
                    FDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                  OptionsImage.NumGlyphs = 2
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
            object Label2: TLabel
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
            object Label3: TLabel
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
                424D361200000000000036000000280000003000000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00CCD2E2FFB9BDCFFFD8D1D7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00E7E7E7FFDBDBDBFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00C8D0E1FF285A9FFF2B5899FF626F8DFFABA2AEFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00E5E5E5FF9B9B9BFF979797FF9D9D9DFFC8C8C8FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8D1
                E3FF285EA5FF5BD3F9FF77DBF4FF26589FFF707B9BFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6
                E6FF9B9B9BFFADADADFFB0B0B0FF979797FFABABABFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8D2E5FF2963
                ACFF5BD5FAFF7EE3FAFF45AFF1FF1879DEFF255099FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6E6FF9D9D
                9DFFAEAEAEFFB2B2B2FFA8A8A8FF9E9E9EFF9A9A9AFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D4E7FF2967B4FF5CD5
                FAFF7FE3FAFF45AFF1FF177FE4FF1F5AADFFC9D4E5FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6E6FF9E9E9EFFAEAE
                AEFFB2B2B2FFA8A8A8FF9F9F9FFF9B9B9BFFE6E6E6FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D5E9FF296CBAFF5CD5FCFF7FE3
                FAFF44AFF1FF177FE4FF1F5EB6FFC9D5E9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FF9F9F9FFFAEAEAEFFB2B2
                B2FFA8A8A8FF9F9F9FFF9C9C9CFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00C9D6EAFF2971C1FF5CD5FCFF7EE3FAFF44AF
                F1FF177FE4FF1F63BDFFC9D6EAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FFA0A0A0FFAEAEAEFFB2B2B2FFA8A8
                A8FF9F9F9FFF9D9D9DFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00F7F6F7FFE7E5E6FFE6E5E6FFF4F3F3FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00447DC5FF51C3F4FF7EE3FAFF44AFEFFF177F
                E4FF1F67C3FFC9D8ECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFF1F1F1FFF1F1F1FFF8F8F8FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00ADADADFFABABABFFB2B2B2FFA8A8A8FF9F9F
                9FFF9E9E9EFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FDFCFCFFB6B2B6FF6A636CFF483F48FF564950FF534952FF453B45FF5C54
                5CFFA8A3A8FFF7F7F7FFEFEDF1FFB4C2D5FF2E79C8FF3DA2E9FF1780E4FF1F6C
                C8FFC9D9EDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FEFEFEFFD5D5D5FFA9A9A9FF929292FF939393FF939393FF909090FFA2A2
                A2FFCDCDCDFFFAFAFAFFF4F4F4FFCECECEFF9E9E9EFFA6A6A6FF9F9F9FFF9F9F
                9FFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEE
                EFFF6C646EFF66574AFFAD9D6FFFFBDCACFFFFE6C4FFFFEECDFFFFF5CCFFC0C8
                A6FF606263FF483C48FF71647FFF9CA1B6FF91A9BCFF2372CBFF1F70D2FFC9DB
                F1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5
                F5FFA8A8A8FF959595FFA4A4A4FFB5B5B5FFB8B8B8FFBABABAFFBABABAFFAEAE
                AEFF989898FF949494FFA0A0A0FFA9A9A9FFA9A9A9FF9D9D9DFFA0A0A0FFE8E8
                E8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEEEFFF5D56
                61FF8E7753FFF2C18FFFFFCFA9FFFFD6B3FFFFE6C9FFFFEDD0FFFFF2D3FFFFF8
                D8FFFFFCDFFF97ACA6FF453B45FF726374FFC8C1CBFFE0EEFAFFD4E3F5FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5F5FF9E9E
                9EFF9C9C9CFFB0B0B0FFB4B4B4FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBBBB
                BBFFBCBCBCFFA8A8A8FF909090FF9B9B9BFFD5D5D5FFF2F2F2FFEDEDEDFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007A737EFF8D73
                4FFFEAB486FFF5BC91FFF6BD91FFFFD8B6FFFFE8CDFFFFEED2FFFFF3D7FFFFF9
                E0FFFFFDE9FFFFFEF0FF95AEADFF463C49FFCDC9CDFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AEAEAEFF9B9B
                9BFFADADADFFB0B0B0FFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                BCFFBDBDBDFFBEBEBEFFA9A9A9FF909090FFDFDFDFFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9C6CBFF6F5C51FFDAA5
                74FFEDB489FFE2A97EFFF8BF93FFFFDAB9FFFFE7CDFFFFEED5FFFFF4DAFFFFF9
                E3FFFFFDEFFFFFFEF7FFFFFEEEFF6B7175FFA5A1A7FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDEFF979797FFA9A9
                A9FFAEAEAEFFABABABFFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                BCFFBEBEBEFFBFBFBFFFBEBEBEFF9C9C9CFFCBCBCBFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008F8792FFA07F52FFE1A8
                7DFFDBA277FFDDA479FFF6BD92FFFFD7B5FFFFE7CEFFFFEDD4FFFFF2DAFFFFF7
                E1FFFFFAE7FFFFFDEDFFFFFCE7FFCCD6C0FF5D555FFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B7B7B7FF9E9E9EFFABAB
                ABFFA9A9A9FFAAAAAAFFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
                BCFFBDBDBDFFBEBEBEFFBDBDBDFFB2B2B2FF9F9F9FFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00706471FFC4905DFFDDA4
                79FFD39A6FFFF8BF94FFFFD0ACFFFFDABCFFFFEBD8FFFFEBD4FFFFEED7FFFFF4
                DDFFFFF7E1FFFFF8E1FFFFF9DEFFFFFAD7FF5D525FFFF0F0F1FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFA4A4A4FFAAAA
                AAFFA7A7A7FFB0B0B0FFB4B4B4FFB7B7B7FFBABABAFFBABABAFFBBBBBBFFBCBC
                BCFFBCBCBCFFBCBCBCFFBCBCBCFFBCBCBCFF969696FFF7F7F7FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007C6A78FFC0895BFFDAA1
                76FFEFB68BFFDAA176FFE5AC81FFFDC498FFFFDCBDFFFFEFE0FFFFECD5FFFFEE
                D6FFFFF2DAFFFFF4DAFFFFF3D8FFFFF2CFFF7D7179FFD6D5D8FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFA3A3A3FFA9A9
                A9FFAEAEAEFFA9A9A9FFACACACFFB2B2B2FFB7B7B7FFBBBBBBFFBABABAFFBABA
                BAFFBBBBBBFFBBBBBBFFBBBBBBFFBABABAFF9D9D9DFFE7E7E7FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007E7181FFBE8759FFD89F
                74FFE4AB80FFFFCCA5FFFFE1CBFFFFDBBFFFFFCCA4FFFFDFC3FFFFECDBFFFFE9
                D1FFFFECD3FFFFEDD3FFFFEDD1FFFFEFCEFF7F767BFFDAD8DBFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA2A2A2FFA8A8
                A8FFABABABFFB4B4B4FFB8B8B8FFB7B7B7FFB3B3B3FFB8B8B8FFBBBBBBFFBABA
                BAFFBABABAFFBABABAFFBABABAFFBABABAFF9E9E9EFFE9E9E9FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00827788FFBF8857FFD097
                6CFFF3BA8FFFFFE1CBFFFFEEE2FFFFF9F5FFFFDABDFFFFCBA3FFFFE6D1FFFFE4
                CBFFFFE5CBFFFFE7CDFFFFE7CCFFFFECC2FF6A5E6BFFF1F1F2FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFA2A2A2FFA6A6
                A6FFAFAFAFFFB8B8B8FFBBBBBBFFBEBEBEFFB7B7B7FFB3B3B3FFB9B9B9FFB9B9
                B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FF999999FFF7F7F7FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A8A0ACFFA68053FFCB92
                67FFEBB287FFFFD9BBFFFFEADAFFFFF1E7FFFFDEC5FFF1B88DFFFFDBBFFFFFCC
                A3FFFED3AEFFFFD8B6FFFFDDC0FFD3C594FF796F7CFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0C0FF9F9F9FFFA5A5
                A5FFADADADFFB6B6B6FFBABABAFFBCBCBCFFB8B8B8FFAFAFAFFFB7B7B7FFB3B3
                B3FFB5B5B5FFB6B6B6FFB7B7B7FFAEAEAEFFA9A9A9FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDCE0FF8B776FFFBF86
                56FFD9A075FFFCC398FFFFDCC2FFFFE5D2FFFFCCA5FFFBC297FFFCC398FFECB3
                88FFF3BA8EFFFFC99EFFFCD1A0FF8C8171FFBCB8BEFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FF9E9E9EFFA2A2
                A2FFA9A9A9FFB1B1B1FFB7B7B7FFB9B9B9FFB4B4B4FFB1B1B1FFB1B1B1FFADAD
                ADFFAFAFAFFFB3B3B3FFB3B3B3FF9F9F9FFFD4D4D4FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00ABA4AFFF9D7E
                5CFFC0885CFFDBA277FFEEB58AFFFBC297FFF6BD92FFEEB58AFFD1986DFFDDA4
                79FFF1B88DFFF4BE91FFB09F77FF847A89FFFCFDFDFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BFBFBFFF9F9F
                9FFFA3A3A3FFA9A9A9FFAEAEAEFFB1B1B1FFB0B0B0FFAEAEAEFFA7A7A7FFAAAA
                AAFFAFAFAFFFB0B0B0FFA5A5A5FFADADADFFFEFEFEFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF9C92
                9FFFA0825FFFBF8857FFCD9469FFD69D72FFDDA479FFDBA277FFE3AA7FFFEAB1
                86FFDFAC7BFFAB976FFF857988FFE9E8EBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFFB0B0
                B0FFA0A0A0FFA2A2A2FFA6A6A6FFA8A8A8FFAAAAAAFFA9A9A9FFABABABFFADAD
                ADFFABABABFFA4A4A4FFA7A7A7FFF1F1F1FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
                FAFFB2ABB5FF98867DFFAD875AFFC38C5BFFBC8558FFC28B5DFFCF9967FFBA96
                68FF958475FF968F9BFFEDECEFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
                FBFFC1C1C1FFA2A2A2FFA1A1A1FFA3A3A3FFA2A2A2FFA3A3A3FFA6A6A6FFA4A4
                A4FFA1A1A1FFB3B3B3FFF3F3F3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00E4E0E4FFB7AFBAFF9D91A0FF9F919DFFA1939DFF968B9BFFA69F
                ABFFD7D3D8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00E8E8E8FFC4C4C4FFACACACFFA6A6A6FFA6A6A6FFA9A9A9FFBBBB
                BBFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
              OptionsImage.NumGlyphs = 2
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
                424D361200000000000036000000280000003000000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00E0E0E0FFABABABFFB8B8B8FFC6C6C6FFCECE
                CEFFCECECEFFCACACAFFC3C3C3FFBABABAFFB0B0B0FFAAAAAAFFE0E0E0FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00EFEFEFFFC9C9C9FFBABABAFFB3B3B3FFB3B3
                B3FFB3B3B3FFB2B2B2FFB0B0B0FFB0B0B0FFB8B8B8FFC9C9C9FFEFEFEFFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00919191FFEBEBEBFFFCFCFCFFF4F4F4FFECEC
                ECFFE2E2E2FFDADADAFFD1D1D1FFCACACAFFC5C5C5FFC6C6C6FF8B8B8BFFAEAE
                AEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFBBBBBBFFBFBFBFFFBDBDBDFFBBBB
                BBFFB8B8B8FFB7B7B7FFB5B5B5FFB3B3B3FFB1B1B1FFB2B2B2FFA4A4A4FFCBCB
                CBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FCFCFCFFC0C0C0FFB3B3B3FFA8CEB2FF3DB663FF3DBB69FF44C0
                74FF97CAACFF61C78BFF47C378FF42BE6FFF4DB770FFA2AEA6FFACACACFF9595
                95FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FEFEFEFFDBDBDBFFACACACFFAEAEAEFF9C9C9CFF9D9D9DFF9F9F
                9FFFABABABFFA4A4A4FFA0A0A0FF9E9E9EFF9F9F9FFFA9A9A9FFABABABFFA6A6
                A6FFD0D0D0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00E6E6E6FFAEAEAEFFE0E0E0FF4FB468FF3AB45CFF39B661FF3FBC
                6AFF91C3A3FF5CC182FF41BE6EFF3DBA67FF40B363FF5CAE72FFD9D9D9FFA2A2
                A2FF9F9F9FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00F1F1F1FFB7B7B7FFB8B8B8FF9F9F9FFF9C9C9CFF9C9C9CFF9E9E
                9EFFA9A9A9FFA3A3A3FF9F9F9FFF9D9D9DFF9C9C9CFFA0A0A0FFB6B6B6FFA8A8
                A8FFB6B6B6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00BCBCBCFFCACACAFFC7D5CAFF44B15CFF69C280FFB0D9BCFFA6CF
                B3FFBACABFFFA6C3B0FF6FBD88FF83BE95FF4BB167FF2CA94AFFBCCBBFFFCACA
                CAFF838383FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00D8D8D8FFB2B2B2FFB3B3B3FF9C9C9CFFA3A3A3FFB0B0B0FFAEAE
                AEFFB0B0B0FFACACACFFA4A4A4FFA7A7A7FF9D9D9DFF979797FFB0B0B0FFB2B2
                B2FFA1A1A1FFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00F9F9F9FFA0A0A0FFD4D4D4FF9CC6A3FF30A747FF36AC50FFC7E3CDFFE3E9
                E4FFE2E2E2FFDADADAFFC9CFCBFFADC4B2FF2DA94AFF27A542FF8ABE93FFD4D4
                D4FF858585FFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FCFCFCFFBEBEBEFFB5B5B5FFABABABFF989898FF9A9A9AFFB4B4B4FFBABA
                BAFFB8B8B8FFB7B7B7FFB3B3B3FFAEAEAEFF989898FF979797FFA8A8A8FFB5B5
                B5FFA1A1A1FFDCDCDCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00DFDFDFFFA8A8A8FFD5D5D5FF96C59DFF2FA441FF2FA645FF43AF59FFE2E8
                E4FFE2E2E2FFDADADAFFD0D1D0FF51AF65FF24A23DFF23A039FF8ABA91FFD5D5
                D5FF9B9B9BFFA9A9A9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00EEEEEEFFB6B6B6FFB5B5B5FFAAAAAAFF979797FF989898FF9B9B9BFFB9B9
                B9FFB8B8B8FFB7B7B7FFB4B4B4FF9E9E9EFF959595FF959595FFA7A7A7FFB5B5
                B5FFA6A6A6FFCECECEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00C9C9C9FFB9B9B9FFD5D5D5FFC1D6C4FF31A13FFF279F39FFA1D2A9FFEBEB
                EBFFE2E2E2FFD9D9D9FFD0D0D0FF9ABDA0FF38A248FF2F9F3EFFBBC3BCFFD5D5
                D5FFB3B3B3FF939393FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00E0E0E0FFB3B3B3FFB5B5B5FFB2B2B2FF969696FF959595FFADADADFFBABA
                BAFFB8B8B8FFB6B6B6FFB4B4B4FFA9A9A9FF989898FF969696FFAFAFAFFFB5B5
                B5FFACACACFFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00ABABABFFC8C8C8FFD8D8D8FFD1DDD2FFD0E3D2FFD5EBD8FFA5D2AAFF59B1
                64FFDDE0DEFFB5CEB9FF43A651FF3BA148FF8EB292FFA3BAA6FFC6C6C6FFD8D8
                D8FFC7C7C7FF7E7E7EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00CACACAFFB2B2B2FFB6B6B6FFB5B5B5FFB6B6B6FFB8B8B8FFADADADFF9F9F
                9FFFB7B7B7FFB0B0B0FF9A9A9AFF999999FFA6A6A6FFABABABFFB2B2B2FFB6B6
                B6FFB1B1B1FFADADADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8
                F8FFA0A0A0FFD3D3D3FFDADADAFFE6E6E6FFF0F0F0FF64B569FF108F1AFF1191
                1DFF89BF8EFF8ABD8FFF12911EFF11901CFF309737FFBEC0BEFFC8C8C8FFD9D9
                D9FFD3D3D3FF888888FFF8F8F8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
                FBFFB9B9B9FFB4B4B4FFB6B6B6FFB9B9B9FFBCBCBCFFA0A0A0FF8F8F8FFF8F8F
                8FFFA7A7A7FFA7A7A7FF909090FF8F8F8FFF959595FFAFAFAFFFB2B2B2FFB6B6
                B6FFB4B4B4FFA7A7A7FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00ECEC
                ECFFA5A5A5FFD6D6D6FFDCDCDCFFE6E6E6FFF2F2F2FFACD6AEFF08880DFF0B8A
                11FF1A9020FF28962EFF0B8B12FF0A8A10FF63A365FFACBDACFFCCCCCCFFDADA
                DAFFD6D6D6FF9D9D9DFFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00F0F0
                F0FFAFAFAFFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFAFAFAFFF8D8D8DFF8E8E
                8EFF909090FF949494FF8E8E8EFF8E8E8EFF9E9E9EFFADADADFFB3B3B3FFB6B6
                B6FFB5B5B5FFA8A8A8FFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDF
                DFFFB3B3B3FFD7D7D7FFDDDDDDFFE6E6E6FFF3F3F3FFFBFCFBFF4FA64FFF0383
                04FF038305FF188C19FF1A8C1BFF439A44FFBCBEBCFFC4C4C4FFCECECEFFDADA
                DAFFD7D7D7FFB3B3B3FFDFDFDFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00E1E1
                E1FFACACACFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFF9B9B9BFF8C8C
                8CFF8B8B8BFF909090FF909090FF989898FFAFAFAFFFB1B1B1FFB4B4B4FFB6B6
                B6FFB5B5B5FFACACACFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3
                D3FFBCBCBCFFDADADAFFDDDDDDFFE5E5E5FFF4F4F4FFFCFCFCFFF0F2F0FFC9DC
                C9FFC6D6C6FFC3D1C3FFCACECAFFC8C8C8FFBFBFBFFFC5C5C5FFD1D1D1FFDBDB
                DBFFDADADAFFBCBCBCFFD3D3D3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2
                D2FFAFAFAFFFB6B6B6FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFFBCBCBCFFB4B4
                B4FFB2B2B2FFB2B2B2FFB3B3B3FFB2B2B2FFAFAFAFFFB2B2B2FFB5B5B5FFB6B6
                B6FFB6B6B6FFAFAFAFFFD2D2D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
                C8FFC2C2C2FFDEDEDEFFDBDBDBFFE8E8E8FFE2EDE3FFABD5B1FF81C18DFF7BBC
                89FF59AC6DFF5AAB6FFF79B789FF7EB88CFF9BC2A4FFC8D3CAFFD8D8D8FFDBDB
                DBFFDEDEDEFFC2C2C2FFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C5C5
                C5FFB0B0B0FFB7B7B7FFB6B6B6FFBABABAFFB9B9B9FFAEAEAEFFA6A6A6FFA5A5
                A5FF9E9E9EFF9F9F9FFFA4A4A4FFA5A5A5FFAAAAAAFFB3B3B3FFB6B6B6FFB6B6
                B6FFB7B7B7FFB0B0B0FFC5C5C5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C1C1
                C1FFC9C9C9FFE9ECE9FF8BBC90FF50A85AFF359D45FF5CAE69FF5EAE6DFF5DAC
                6EFF50A465FF4EA364FF59A46CFF5AA36BFF57A068FF459856FF569D63FF94BD
                99FFE6EAE7FFC9C9C9FFC1C1C1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B9B9
                B9FFB2B2B2FFBABABAFFA7A7A7FF9C9C9CFF979797FF9E9E9EFF9F9F9FFF9F9F
                9FFF9C9C9CFF9C9C9CFF9E9E9EFF9E9E9EFF9D9D9DFF999999FF9C9C9CFFA8A8
                A8FFB9B9B9FFB2B2B2FFB9B9B9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
                C8FFC6D9C6FF2F9836FF4CA954FF5AAD64FF47A755FF6FB47AFF86B890FF89B3
                92FF9EB2A3FF95AA9BFF79A083FF6F9B7AFF569665FF368F49FF549B5FFF5097
                58FF2F8236FFBDCFBEFFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B3B3
                B3FFB3B3B3FF959595FFA2A2A2FF9E9E9EFF9A9A9AFFA2A2A2FFA6A6A6FFA6A6
                A6FFA9A9A9FFA7A7A7FFA2A2A2FFA0A0A0FF9C9C9CFF969696FF9B9B9BFF9A9A
                9AFF939393FFB0B0B0FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D0D9
                D0FF1C8F21FF51AA57FF69B66FFF9FC7A4FFD5DBD6FFDDDDDDFFD5D5D5FFCBCB
                CBFFC1C1C1FFB6B6B6FFACACACFFA1A1A1FF989898FF8F9390FF6B8D70FF5797
                5EFF4B9351FF17731DFFC8D2C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B4B4
                B4FF919191FF9C9C9CFFA6A6A6FFABABABFFB5B5B5FFB7B7B7FFB5B5B5FFB2B2
                B2FFB0B0B0FFADADADFFABABABFFA8A8A8FFA6A6A6FFA4A4A4FF9E9E9EFF9B9B
                9BFF999999FF8D8D8DFFB2B2B2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF0076B3
                79FF2B9831FF8FC392FFE7E9E7FFDFDFDFFFE2E2E2FFE4E4E4FFDCDCDCFFD4D4
                D4FFCACACAFFBFBFBFFFB5B5B5FFAAAAAAFFA1A1A1FF999999FF959595FF9393
                93FF82A785FF2F8234FF649A66FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A2A2
                A2FF949494FFACACACFFD5D5D5FFB7B7B7FFB8B8B8FFB9B9B9FFB7B7B7FFB5B5
                B5FFB2B2B2FFAFAFAFFFADADADFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5A5FFA4A4
                A4FFA3A3A3FF939393FF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00439C
                46FF38953CFF5A935EFFEAEAEAFFE2E2E2FFE5E5E5FFE8E8E8FFE3E3E3FFDBDB
                DBFFD2D2D2FFC8C8C8FFBEBEBEFFB3B3B3FFA9A9A9FFA1A1A1FF9B9B9BFF9797
                97FF5A835EFF3E8242FF307C32FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009898
                98FF969696FFA0A0A0FFD6D6D6FFB8B8B8FFB9B9B9FFBABABAFFB8B8B8FFB6B6
                B6FFB4B4B4FFB2B2B2FFAFAFAFFFACACACFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5
                A5FF9A9A9AFF959595FF929292FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00428D45FF0A640FFF2A7931FFC2D1C4FFE6E6E6FFE9E9E9FFE6E6E6FFE0E0
                E0FFD8D8D8FFCFCFCFFFC5C5C5FFBABABAFFB0B0B0FFA7A7A7FF8E9A90FF3071
                39FF125C19FF356F37FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF009C9C9CFF8A8A8AFF919191FFB1B1B1FFB9B9B9FFBABABAFFB9B9B9FFB8B8
                B8FFB6B6B6FFB3B3B3FFB1B1B1FFAEAEAEFFACACACFFA9A9A9FFA4A4A4FF9292
                92FF8B8B8BFF989898FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00F4F8F4FF2B772FFF0B6813FF0E6E19FF227D30FF559B61FF84B68EFF99C0
                A2FFCFD7D1FFCCD0CCFF8CB495FF76A782FF4C915DFF267C38FF166E26FF1465
                1FFF286A2EFFEFF3EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FAFAFAFF9A9A9AFF8B8B8BFF8C8C8CFF919191FF9C9C9CFFA6A6A6FFAAAA
                AAFFB4B4B4FFB3B3B3FFA7A7A7FFA2A2A2FF9A9A9AFF929292FF8E8E8EFF8C8C
                8CFF969696FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF0066A16BFF10701BFF10741FFF127A25FF15802BFF1785
                30FF198834FF1A8A37FF1B8A37FF1A8635FF197F31FF18772CFF176F27FF5F96
                67FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00B7B7B7FF8D8D8DFF8D8D8DFF8E8E8EFF909090FF9191
                91FF919191FF929292FF929292FF919191FF909090FF8F8F8FFF8F8F8FFFB1B1
                B1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00F4F9F5FF84B88CFF3F944FFF278A3BFF218A
                39FF198834FF1A8A37FF248F3FFF2A8F43FF439757FF84B78FFFEFF5F0FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFC4C4C4FFA4A4A4FF999999FF9696
                96FF919191FF929292FF979797FF999999FFA5A5A5FFC4C4C4FFF8F8F8FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
              OptionsImage.NumGlyphs = 2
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
                424D361200000000000036000000280000003000000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F6FAFFE1DCEBFFD5CC
                E2FFDDD7E8FFF9F8FBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFEBEBEBFFE2E2
                E2FFE8E8E8FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F4F7FFA799C3FF7359A0FF7458
                A1FF795EA3FF9A87BCFFE5E1EFFFFEFDFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F7FFC5C5C5FF9F9F9FFF9E9E
                9EFFA2A2A2FFBABABAFFEEEEEEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00F8F8F8FFAAA8B2FF7C6C9DFF866AB3FF977B
                BFFF8D6EB9FF8164B1FF836DB4FFE8E4F2FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00F4F4F4FFB3B3B3FFA0A0A0FFA2A2A2FFA6A6
                A6FFA4A4A4FFA1A1A1FFABABABFFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FBFBFBFFDEDDDCFFC3C3C3FF939393FF929094FFBAB1
                CAFFAE99D8FF9277CCFF8067BEFF9B8CCBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00F7F7F7FFC0C0C0FFB0B0B0FFA4A4A4FFA4A4A4FFAFAF
                AFFFADADADFFA7A7A7FFA3A3A3FFBEBEBEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FAFDFFFFC8D6DEFFBAB9B9FF8C8C8CFF626262FF818182FFCACA
                CDFFEEECF6FF9A88DBFF836ED4FF7C6BC8FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FDFDFDFFCACACAFFAFAFAFFFA3A3A3FF989898FFA0A0A0FFB2B2
                B2FFBCBCBCFFAAAAAAFFA5A5A5FFAAAAAAFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00F9FDFFFF83C8F4FF1697F0FF449EE3FF86ACCEFFB1B1B4FFABABAFFF9191
                94FFBABABEFFA8A6B1FF7D6FD9FF7064D3FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FDFDFDFFCECECEFFA2A2A2FFA9A9A9FFB3B3B3FFACACACFFABABABFFA4A4
                A4FFAEAEAEFFAAAAAAFFA5A5A5FFA4A4A4FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFD
                FFFF8CCDF4FF2099EEFF289AF5FF2C9CFCFF3BA3FEFF8EC9FDFFE4EAF4FFAEAE
                B1FF6C6C6EFF6F6F71FF5D5A8CFF675FDDFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFD
                FDFFD1D1D1FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7A7FFBABABAFFBABABAFFABAB
                ABFF9B9B9BFF9B9B9BFF9A9A9AFFA3A3A3FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFDFFFF8BCC
                F4FF1F99F0FF289AF5FF309DFAFF39A0FEFF41A4FFFF50AFFFFF7DBEEEFFA6A9
                AEFF5F5F60FF39393AFF3D3D3CFF7472D9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFFD1D1
                D1FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7A7FFA8A8A8FFACACACFFB2B2B2FFAAAA
                AAFF979797FF8E8E8EFF8F8F8FFFB0B0B0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008CCDF5FF1F99
                EFFF289AF5FF319CFAFF399FFEFF42A4FFFF4FAEFEFF59B8FCFF6CC5F8FF6BA9
                C7FF4B4A4AFF2B2B2BFF5C5C5CFFF7F7FCFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2D2FFA3A3
                A3FFA4A4A4FFA5A5A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFB2B2B2FFA9A9
                A9FF929292FF8A8A8AFF9E9E9EFFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008ECEF4FF1E99EEFF279B
                F5FF309CFAFF389FFEFF43A4FFFF4DADFFFF59B8FAFF64C2F7FF71CCF6FF8DD5
                F4FF5D7F87FF797978FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2D2FFA3A3A3FFA4A4
                A4FFA5A5A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFADADADFFAEAEAEFFB8B8
                B8FF9E9E9EFFB5B5B5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0090CEF4FF1E9AEFFF279BF5FF309D
                FAFF399FFDFF42A5FFFF4EADFFFF58B7FBFF64C0F7FF70CAF6FF84D6F8FF8CDB
                FFFFDFEFF7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3D3FFA3A3A3FFA4A4A4FFA5A5
                A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFACACACFFAEAEAEFFB1B1B1FFB3B3
                B3FFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF0097D1F6FF1E9AEDFF269BF4FF2F9DFAFF389F
                FDFF41A4FFFF4DACFFFF57B6FCFF63C0F7FF6FC9F5FF83D6F8FF8FDBFEFFB7E4
                FFFFFEFFFFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00D6D6D6FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7
                A7FFA8A8A8FFAAAAAAFFABABABFFACACACFFAEAEAEFFB1B1B1FFB3B3B3FFD6D6
                D6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF009ED5F6FF1F9BEEFF259BF3FF2E9DF8FF369FFDFF3EA3
                FFFF49ABFFFF55B4FCFF61BEF9FF6BC8F6FF7CD3F7FF90DCFDFFB1E2FFFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00D8D8D8FFA4A4A4FFA4A4A4FFA5A5A5FFA6A6A6FFA8A8
                A8FFA9A9A9FFABABABFFACACACFFAEAEAEFFB0B0B0FFB3B3B3FFD0D0D0FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00A3D7F5FF1E99ECFF239AF2FF2C9CF7FF359EFCFF3DA1FFFF48A8
                FFFF54B2FCFF5FBDF9FF6BC5F6FF7AD0F7FF8DDBFCFFACE1FFFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00DCDCDCFFA5A5A5FFA3A3A3FFA5A5A5FFA6A6A6FFA7A7A7FFA9A9
                A9FFAAAAAAFFACACACFFADADADFFB0B0B0FFB3B3B3FFCCCCCCFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00C2E6FAFF46B2F1FF30A3F3FF2498F6FF319CFBFF3CA1FFFF46A8FFFF52B0
                FDFF5EBBF9FF69C5F6FF79D0F6FF8EDAFCFFA8E0FFFFFEFFFFFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00E2E2E2FFAAAAAAFFA5A5A5FFA4A4A4FFA6A6A6FFA7A7A7FFA9A9A9FFAAAA
                AAFFACACACFFADADADFFAFAFAFFFB3B3B3FFC9C9C9FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D5F1
                FFFFB0E5FFFFAFE4FDFFA1DDFDFF79C8FDFF42A5FFFF44A5FFFF51B1FDFF5CBB
                F9FF68C4F6FF79CFF5FF8DDAFDFFA6E0FFFFF9FDFFFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E3E3
                E3FFB7B7B7FFB6B6B6FFB4B4B4FFAFAFAFFFA8A8A8FFA8A8A8FFAAAAAAFFACAC
                ACFFADADADFFAFAFAFFFB3B3B3FFC7C7C7FFFCFCFCFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B1E6
                FFFFC6F0FFFFDCF9FFFFDDFAFFFFC8F0FFFF97D7FFFF5EB8FCFF5BB9F9FF67C4
                F5FF79D1F7FF8DDAFCFFA4DFFFFFF4FBFFFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C4C4
                C4FFB9B9B9FFBCBCBCFFBCBCBCFFB9B9B9FFB3B3B3FFACACACFFABABABFFADAD
                ADFFB0B0B0FFB2B2B2FFC5C5C5FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B4E8
                FFFFBCEDFFFFD0F6FFFFD6F8FFFFD8F8FFFFC8F2FFFF98DAFEFF6EC8F7FF75CE
                F5FF8DDBFCFFA1DEFFFFEFF8FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9C9
                C9FFB8B8B8FFBBBBBBFFBBBBBBFFBBBBBBFFBABABAFFB4B4B4FFAEAEAEFFAFAF
                AFFFB3B3B3FFC4C4C4FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFFFFA6DB
                F2FFC0F5FFFFC6F5FFFFC5F2FFFFCAF4FFFFCEF5FFFFBAEDFFFF90DAFBFF8CDB
                FDFF9DDCFFFFEDF9FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0
                C0FFB9B9B9FFBABABAFFB9B9B9FFBABABAFFBABABAFFB8B8B8FFB3B3B3FFB3B3
                B3FFC2C2C2FFF4F4F4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9FAFBFF889B
                A2FFA2C4CFFFB9ECFAFFBCF2FFFFBBEFFFFFC1F1FFFFBEEFFFFFA1E3FFFF99DB
                FFFFE8F7FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFFA5A5
                A5FFAFAFAFFFB7B7B7FFB9B9B9FFB8B8B8FFB9B9B9FFB9B9B9FFB5B5B5FFC1C1
                C1FFF2F2F2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F6F7F8FF948B
                87FF787A7AFF95B9C3FFB6F1FFFFB3EEFFFFB3EEFFFFB5EFFFFFA7E2FFFFE4F5
                FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9F9F9FFA3A3
                A3FF9E9E9EFFACACACFFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFC1C1C1FFEFEF
                EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EEF0F0FF8988
                87FF4B4544FF607479FF95D1E4FFA4EBFFFF99E2FFFF97E1FFFFDBF3FFFFFEFF
                FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F4F4F4FFA2A2
                A2FF919191FF9B9B9BFFB0B0B0FFB6B6B6FFB4B4B4FFB4B4B4FFE8E8E8FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D0CFCFFF3939
                39FF454133FF869297FFD0E9F3FFE4F8FFFFF4FCFFFFFBFEFFFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E4E4E4FF8E8E
                8EFF9C9C9CFFBEBEBEFFE3E3E3FFEEEEEEFFF8F8F8FFFDFDFDFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8F8FFFBFB
                FAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FCFCFCFFFDFD
                FDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
              OptionsImage.NumGlyphs = 2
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
