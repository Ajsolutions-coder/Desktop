inherited FrmManCotacaoConf: TFrmManCotacaoConf
  Caption = 'Configura'#231#227'o de Cota'#231#245'es'
  ClientHeight = 377
  ClientWidth = 588
  ExplicitWidth = 604
  ExplicitHeight = 416
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 317
    Width = 588
    ExplicitTop = 317
    ExplicitWidth = 588
    inherited btnCancelar: TcxButton
      Left = 287
      LookAndFeel.SkinName = ''
      ExplicitLeft = 283
    end
    inherited btnConfirmar: TcxButton
      Left = 388
      LookAndFeel.SkinName = ''
      ExplicitLeft = 384
    end
    inherited btnFechar: TcxButton
      Left = 489
      LookAndFeel.SkinName = ''
      ExplicitLeft = 485
    end
  end
  inherited pnlDados: TPanel
    Width = 588
    Height = 317
    ExplicitWidth = 588
    ExplicitHeight = 317
    inherited pgcManutencao: TPageControl
      Width = 588
      Height = 314
      ExplicitWidth = 584
      ExplicitHeight = 313
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 580
        ExplicitHeight = 286
        inherited pnlDadosPrincipais: TPanel
          Width = 580
          Height = 286
          ExplicitWidth = 576
          ExplicitHeight = 285
          object lbl9: TLabel
            Left = 10
            Top = 10
            Width = 101
            Height = 13
            Caption = 'Dias para Data Limite'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl45: TLabel
            Left = 10
            Top = 52
            Width = 131
            Height = 13
            Caption = 'Caminho planilhas cota'#231#245'es'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 10
            Top = 94
            Width = 136
            Height = 13
            Caption = 'Caminho planilhas propostas'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtCOTC_DIAS_LIMITE: TJvDBCalcEdit
            Left = 10
            Top = 26
            Width = 101
            Height = 21
            DecimalPlaces = 0
            DisplayFormat = '0'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            DecimalPlacesAlwaysShown = False
            DataField = 'COTC_DIAS_LIMITE'
            DataSource = DMCotacao.dsTB_COTACAO_CONF
          end
          object grp1: TGroupBox
            Left = 406
            Top = 2
            Width = 172
            Height = 108
            Align = alRight
            Caption = '| Op'#231#227'o Padr'#227'o Escolha |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitLeft = 402
            object dbrgpCOTC_OPCAO_PADRAO: TcxDBRadioGroup
              AlignWithMargins = True
              Left = 5
              Top = 15
              Margins.Top = 0
              Align = alClient
              Alignment = alCenterCenter
              DataBinding.DataField = 'COTC_OPCAO_PADRAO'
              DataBinding.DataSource = DMCotacao.dsTB_COTACAO_CONF
              ParentFont = False
              Properties.Items = <
                item
                  Caption = '&1 - Melhor Pre'#231'o'
                  Value = '1'
                end
                item
                  Caption = '&2 - Melhor Data Entrega'
                  Value = '2'
                end
                item
                  Caption = '&3 - Melhor Prazo Pagamento'
                  Value = '3'
                end
                item
                  Caption = '&4 - Fornecedor Selecionado'
                  Value = '4'
                end
                item
                  Caption = '&5 - Melhor Pontua'#231#227'o'
                  Value = '5'
                end>
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 88
              Width = 162
            end
          end
          object dbedtCOTC_DIRETORIO_PLANILHAS: TJvDBComboEdit
            Left = 10
            Top = 68
            Width = 391
            Height = 21
            CharCase = ecUpperCase
            DataField = 'COTC_DIRETORIO_PLANILHAS'
            DataSource = DMCotacao.dsTB_COTACAO_CONF
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageIndex = 10
            Images = DMBase.ilOpcoes
            ButtonWidth = 17
            ParentFont = False
            TabOrder = 2
            OnButtonClick = dbedtCOTC_DIRETORIO_PLANILHASButtonClick
          end
          object dbedtCOTC_DIRETORIO_PROPOSTAS: TJvDBComboEdit
            Left = 10
            Top = 110
            Width = 391
            Height = 21
            CharCase = ecUpperCase
            DataField = 'COTC_DIRETORIO_PROPOSTAS'
            DataSource = DMCotacao.dsTB_COTACAO_CONF
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Glyph.Data = {
              4E000000424D4E000000000000003E000000280000000F000000040000000100
              010000000000100000000000000000000000020000000200000000000000FFFF
              FF00FFFE00009CE600009CE60000FFFE0000}
            ImageIndex = 10
            Images = DMBase.ilOpcoes
            ParentFont = False
            TabOrder = 3
            OnButtonClick = dbedtCOTC_DIRETORIO_PROPOSTASButtonClick
          end
          object grpEmail: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 113
            Width = 566
            Height = 167
            Align = alBottom
            Anchors = [akLeft, akTop, akRight, akBottom]
            Caption = '| Padr'#227'o E-mail |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 4
            object lbl7: TLabel
              Left = 6
              Top = 15
              Width = 39
              Height = 13
              Caption = 'Assunto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 6
              Top = 58
              Width = 51
              Height = 13
              Caption = 'Mensagem'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCOTC_ASSUNTO: TcxDBTextEdit
              Left = 6
              Top = 31
              DataBinding.DataField = 'COTC_ASSUNTO'
              DataBinding.DataSource = DMCotacao.dsTB_COTACAO_CONF
              ParentFont = False
              TabOrder = 0
              Width = 553
            end
            object dbmmoCOTC_MESNAGEM: TcxDBMemo
              Left = 5
              Top = 74
              Align = alBottom
              Anchors = [akLeft, akTop, akRight, akBottom]
              DataBinding.DataField = 'COTC_MESNAGEM'
              DataBinding.DataSource = DMCotacao.dsTB_COTACAO_CONF
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Height = 88
              Width = 556
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  object JvSelectDirectory1: TJvSelectDirectory
    Left = 344
    Top = 222
  end
end
