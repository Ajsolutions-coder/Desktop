inherited FrmManRepresentada: TFrmManRepresentada
  Caption = 'Manuten'#231#227'o de Representada'
  ClientHeight = 594
  ClientWidth = 987
  OnClose = FormClose
  ExplicitWidth = 999
  ExplicitHeight = 632
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 534
    Width = 987
    ExplicitTop = 464
    ExplicitWidth = 983
    inherited btnCancelar: TcxButton
      Left = 682
      LookAndFeel.SkinName = ''
      ExplicitLeft = 678
    end
    inherited btnConfirmar: TcxButton
      Left = 783
      LookAndFeel.SkinName = ''
      ExplicitLeft = 779
    end
    inherited btnFechar: TcxButton
      Left = 884
      LookAndFeel.SkinName = ''
      ExplicitLeft = 880
    end
  end
  inherited pnlDados: TPanel
    Width = 987
    Height = 534
    ExplicitWidth = 983
    ExplicitHeight = 464
    inherited pgcManutencao: TPageControl
      Width = 983
      Height = 530
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitTop = 0
      ExplicitWidth = 983
      ExplicitHeight = 461
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 975
        ExplicitHeight = 502
        inherited pnlDadosPrincipais: TPanel
          Width = 975
          Height = 502
          ExplicitLeft = -32
          ExplicitTop = 288
          ExplicitWidth = 975
          ExplicitHeight = 433
          object pnl1: TPanel
            Left = 714
            Top = 2
            Width = 259
            Height = 430
            Align = alRight
            TabOrder = 1
            ExplicitHeight = 429
            object pgcDiversos: TPageControl
              Left = 1
              Top = 1
              Width = 257
              Height = 428
              ActivePage = tsDiversos
              Align = alClient
              TabOrder = 0
              ExplicitHeight = 427
              object tsDiversos: TTabSheet
                Caption = 'Diversos'
                object pnl3: TPanel
                  Left = 0
                  Top = 0
                  Width = 249
                  Height = 400
                  Align = alClient
                  ParentBackground = False
                  TabOrder = 0
                  ExplicitHeight = 399
                  object grpConta: TGroupBox
                    AlignWithMargins = True
                    Left = 4
                    Top = 76
                    Width = 241
                    Height = 153
                    Align = alTop
                    Caption = '| Dados da Conta |'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 0
                    object lbl5: TLabel
                      Left = 10
                      Top = 20
                      Width = 29
                      Height = 13
                      Caption = 'Banco'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl6: TLabel
                      Left = 10
                      Top = 63
                      Width = 38
                      Height = 13
                      Caption = 'Ag'#234'ncia'
                      FocusControl = dbedtREP_AGENCIA
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl21: TLabel
                      Left = 106
                      Top = 64
                      Width = 69
                      Height = 13
                      Caption = 'N'#250'mero Conta'
                      FocusControl = dbedtREP_NUMERO_CONTA
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object btnIncluirBanco: TSpeedButton
                      Left = 207
                      Top = 36
                      Width = 25
                      Height = 21
                      Hint = 'Incluir Cliente'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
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
                      OnClick = btnIncluirBancoClick
                    end
                    object lbl51: TLabel
                      Left = 10
                      Top = 106
                      Width = 30
                      Height = 13
                      Caption = 'Titular'
                      FocusControl = dbedtREP_TITULAR_CONTA
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object cbbREP_BANCO: TcxDBLookupComboBox
                      Left = 10
                      Top = 36
                      DataBinding.DataField = 'REP_BANCO'
                      DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                      ParentFont = False
                      Properties.CharCase = ecUpperCase
                      Properties.ImmediatePost = True
                      Properties.KeyFieldNames = 'BCO_CODIGO_BANCO'
                      Properties.ListColumns = <
                        item
                          FieldName = 'BCO_NOME_BANCO'
                        end
                        item
                          FieldName = 'BCO_CODIGO_BANCO'
                        end>
                      Properties.ListOptions.ShowHeader = False
                      Properties.ListSource = DMBanco.dsLISTA_BANCO
                      TabOrder = 0
                      Width = 196
                    end
                    object dbedtREP_AGENCIA: TcxDBTextEdit
                      Left = 10
                      Top = 79
                      DataBinding.DataField = 'REP_AGENCIA'
                      DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                      ParentFont = False
                      Properties.CharCase = ecUpperCase
                      Properties.ReadOnly = False
                      TabOrder = 1
                      Width = 90
                    end
                    object dbedtREP_NUMERO_CONTA: TcxDBTextEdit
                      Left = 106
                      Top = 79
                      DataBinding.DataField = 'REP_NUMERO_CONTA'
                      DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                      Properties.CharCase = ecUpperCase
                      Style.TextStyle = []
                      TabOrder = 2
                      Width = 126
                    end
                    object dbedtREP_TITULAR_CONTA: TcxDBTextEdit
                      Left = 10
                      Top = 122
                      DataBinding.DataField = 'REP_TITULAR_CONTA'
                      DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                      Properties.CharCase = ecUpperCase
                      Properties.ReadOnly = False
                      Style.TextStyle = []
                      TabOrder = 3
                      Width = 222
                    end
                  end
                  object pnl4: TPanel
                    Left = 1
                    Top = 1
                    Width = 247
                    Height = 72
                    Align = alTop
                    BevelOuter = bvNone
                    TabOrder = 1
                    object grpDiversos: TGroupBox
                      AlignWithMargins = True
                      Left = 3
                      Top = 3
                      Width = 80
                      Height = 66
                      Align = alLeft
                      Caption = '| Diversos |'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 0
                      object lbl45: TLabel
                        Left = 10
                        Top = 20
                        Width = 52
                        Height = 13
                        Caption = 'Pz Entrega'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object dbedtREP_PRAZO_ENTREGA: TJvDBCalcEdit
                        Left = 10
                        Top = 36
                        Width = 60
                        Height = 21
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
                        DecimalPlacesAlwaysShown = True
                        DataField = 'REP_PRAZO_ENTREGA'
                        DataSource = DMRepresentada.dsTB_REPRESENTADA
                      end
                    end
                    object grpComissao: TGroupBox
                      AlignWithMargins = True
                      Left = 89
                      Top = 3
                      Width = 155
                      Height = 66
                      Align = alClient
                      Caption = '| Comiss'#227'o |'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 1
                      object Label4: TLabel
                        Left = 10
                        Top = 20
                        Width = 61
                        Height = 13
                        Caption = '% na Fatura'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label23: TLabel
                        Left = 82
                        Top = 20
                        Width = 63
                        Height = 13
                        Caption = '% na Recbto'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object dbedtREP_COMISSAO_FATURAMENTO: TJvDBCalcEdit
                        Left = 10
                        Top = 36
                        Width = 65
                        Height = 21
                        DecimalPlaces = 3
                        DisplayFormat = ',0.000'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        ShowButton = False
                        TabOrder = 0
                        DecimalPlacesAlwaysShown = True
                        DataField = 'REP_COMISSAO_FATURAMENTO'
                        DataSource = DMRepresentada.dsTB_REPRESENTADA
                      end
                      object dbedtREP_COMISSAO_RECEBIMENTO: TJvDBCalcEdit
                        Left = 81
                        Top = 36
                        Width = 65
                        Height = 21
                        DecimalPlaces = 3
                        DisplayFormat = ',0.000'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        ShowButton = False
                        TabOrder = 1
                        DecimalPlacesAlwaysShown = True
                        DataField = 'REP_COMISSAO_RECEBIMENTO'
                        DataSource = DMRepresentada.dsTB_REPRESENTADA
                      end
                    end
                  end
                  object grpComercializacao: TGroupBox
                    AlignWithMargins = True
                    Left = 4
                    Top = 235
                    Width = 241
                    Height = 161
                    Align = alClient
                    Caption = '| Comercializa'#231#227'o |'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 2
                    ExplicitHeight = 160
                    object cxdbmREP_COMERCIALIZACAO: TcxDBMemo
                      AlignWithMargins = True
                      Left = 5
                      Top = 18
                      Align = alClient
                      DataBinding.DataField = 'REP_COMERCIALIZACAO'
                      DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                      ParentFont = False
                      Properties.CharCase = ecUpperCase
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clWindowText
                      Style.Font.Height = -11
                      Style.Font.Name = 'Tahoma'
                      Style.Font.Style = []
                      Style.IsFontAssigned = True
                      TabOrder = 0
                      ExplicitHeight = 137
                      Height = 138
                      Width = 231
                    end
                  end
                end
              end
              object tsObservacao: TTabSheet
                Caption = 'Observa'#231#227'o'
                ImageIndex = 2
                object cxdbmREP_OBSERVACAO: TcxDBMemo
                  Left = 0
                  Top = 0
                  Align = alClient
                  DataBinding.DataField = 'REP_OBSERVACAO'
                  DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 0
                  ExplicitHeight = 399
                  Height = 400
                  Width = 249
                end
              end
            end
          end
          object pnl2: TPanel
            Left = 2
            Top = 2
            Width = 712
            Height = 430
            Align = alClient
            TabOrder = 0
            ExplicitHeight = 429
            object grpContato: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 313
              Width = 927
              Height = 113
              Align = alLeft
              Caption = '| Contato |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              ExplicitHeight = 112
              object Label13: TLabel
                Left = 322
                Top = 63
                Width = 42
                Height = 13
                Caption = 'Telefone'
                FocusControl = dbedtREP_TELEFONE
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label14: TLabel
                Left = 448
                Top = 63
                Width = 18
                Height = 13
                Caption = 'Fax'
                FocusControl = dbedtREP_FAX
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label15: TLabel
                Left = 574
                Top = 63
                Width = 33
                Height = 13
                Caption = 'Celular'
                FocusControl = dbedtREP_CELULAR
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label16: TLabel
                Left = 10
                Top = 63
                Width = 24
                Height = 13
                Caption = 'Email'
                FocusControl = dbedtREP_EMAIL
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label20: TLabel
                Left = 10
                Top = 20
                Width = 39
                Height = 13
                Caption = 'Contato'
                FocusControl = dbedtREP_CONTATO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtREP_TELEFONE: TcxDBTextEdit
                Left = 322
                Top = 79
                DataBinding.DataField = 'REP_TELEFONE'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                TabOrder = 2
                Width = 120
              end
              object dbedtREP_FAX: TcxDBTextEdit
                Left = 448
                Top = 79
                DataBinding.DataField = 'REP_FAX'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                TabOrder = 3
                Width = 120
              end
              object dbedtREP_CELULAR: TcxDBTextEdit
                Left = 574
                Top = 79
                DataBinding.DataField = 'REP_CELULAR'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                TabOrder = 4
                Width = 120
              end
              object dbedtREP_EMAIL: TcxDBTextEdit
                Left = 10
                Top = 79
                DataBinding.DataField = 'REP_EMAIL'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                TabOrder = 1
                Width = 306
              end
              object dbedtREP_CONTATO: TcxDBTextEdit
                Left = 10
                Top = 36
                DataBinding.DataField = 'REP_CONTATO'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                TabOrder = 0
                OnKeyPress = dbedtREP_CONTATOKeyPress
                Width = 684
              end
            end
            object grpEndereco: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 155
              Width = 704
              Height = 152
              Align = alTop
              Caption = '| Endere'#231'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object Label7: TLabel
                Left = 113
                Top = 20
                Width = 45
                Height = 13
                Caption = 'Endere'#231'o'
                FocusControl = dbedtREP_ENDERECO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label8: TLabel
                Left = 10
                Top = 62
                Width = 65
                Height = 13
                Caption = 'Complemento'
                FocusControl = dbedtREP_COMPLEMENTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label9: TLabel
                Left = 597
                Top = 20
                Width = 37
                Height = 13
                Caption = 'N'#250'mero'
                FocusControl = dbedtREP_NUMERO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label10: TLabel
                Left = 361
                Top = 62
                Width = 28
                Height = 13
                Caption = 'Bairro'
                FocusControl = dbedtREP_BAIRRO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label11: TLabel
                Left = 10
                Top = 104
                Width = 33
                Height = 13
                Caption = 'Cidade'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label12: TLabel
                Left = 10
                Top = 20
                Width = 19
                Height = 13
                Caption = 'CEP'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label18: TLabel
                Left = 519
                Top = 104
                Width = 13
                Height = 13
                Caption = 'UF'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbUF: TLabel
                Left = 519
                Top = 120
                Width = 34
                Height = 21
                Alignment = taCenter
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
              object Label19: TLabel
                Left = 559
                Top = 104
                Width = 79
                Height = 13
                Caption = 'C'#243'digo Municipio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbCodMunicipio: TLabel
                Left = 559
                Top = 120
                Width = 135
                Height = 21
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
              object dbedtREP_ENDERECO: TcxDBTextEdit
                Left = 113
                Top = 36
                DataBinding.DataField = 'REP_ENDERECO'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                TabOrder = 1
                OnKeyPress = dbedtREP_ENDERECOKeyPress
                Width = 478
              end
              object dbedtREP_COMPLEMENTO: TcxDBTextEdit
                Left = 10
                Top = 78
                DataBinding.DataField = 'REP_COMPLEMENTO'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                TabOrder = 3
                OnKeyPress = dbedtREP_COMPLEMENTOKeyPress
                Width = 345
              end
              object dbedtREP_NUMERO: TcxDBTextEdit
                Left = 597
                Top = 36
                DataBinding.DataField = 'REP_NUMERO'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                TabOrder = 2
                OnKeyPress = dbedtREP_NUMEROKeyPress
                Width = 97
              end
              object dbedtREP_BAIRRO: TcxDBTextEdit
                Left = 361
                Top = 78
                DataBinding.DataField = 'REP_BAIRRO'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                TabOrder = 4
                OnKeyPress = dbedtREP_BAIRROKeyPress
                Width = 333
              end
              object dbcbbREP_CIDADE: TcxDBLookupComboBox
                Left = 10
                Top = 120
                DataBinding.DataField = 'REP_CIDADE'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.KeyFieldNames = 'CID_ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'CID_NOME'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = DMCidade.dsLISTA_CIDADE
                TabOrder = 5
                OnExit = dbcbbREP_CIDADEExit
                Width = 503
              end
              object dbmskREP_CEP: TcxDBMaskEdit
                Left = 10
                Top = 36
                DataBinding.DataField = 'REP_CEP'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.AlwaysShowBlanksAndLiterals = True
                Properties.IgnoreMaskBlank = True
                Properties.IncrementalSearch = False
                Properties.EditMask = '00000\-999;0;_'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                OnExit = dbmskREP_CEPExit
                Width = 97
              end
            end
            object grpCliente: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 704
              Height = 145
              Align = alTop
              Caption = '| Representada |'
              DoubleBuffered = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentDoubleBuffered = False
              ParentFont = False
              TabOrder = 0
              object Label1: TLabel
                Left = 10
                Top = 18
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
              object Label2: TLabel
                Left = 10
                Top = 102
                Width = 71
                Height = 13
                Caption = 'Nome Fantasia'
                FocusControl = dbedtREP_FANTASIA_APELIDO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label3: TLabel
                Left = 10
                Top = 61
                Width = 60
                Height = 13
                Caption = 'Raz'#227'o Social'
                FocusControl = dbedtREP_RSOCIAL_NOME
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label5: TLabel
                Left = 487
                Top = 101
                Width = 87
                Height = 13
                Caption = 'Inscri'#231#227'o Estadual'
                FocusControl = dbedtREP_IE_RG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label17: TLabel
                Left = 435
                Top = 18
                Width = 64
                Height = 13
                Caption = 'Dt Institui'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label6: TLabel
                Left = 81
                Top = 18
                Width = 70
                Height = 13
                Caption = 'Data Cadastro'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label21: TLabel
                Left = 194
                Top = 18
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
              object Label22: TLabel
                Left = 309
                Top = 18
                Width = 57
                Height = 13
                Caption = 'Tipo Pessoa'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label24: TLabel
                Left = 539
                Top = 19
                Width = 123
                Height = 13
                Caption = 'CNPJ/CPF (F3 - Importar)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object btnConsultarCNPJCPF: TSpeedButton
                Left = 669
                Top = 34
                Width = 25
                Height = 21
                Hint = 'Pesquisar Cliente'
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000120B0000120B00000000000000000000FF00FF314B62
                  AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
                  325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
                  106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
                  379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
                  00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
                  9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
                  A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
                  FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
                  DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
                  FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
                  D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
                  F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
                  C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
                  FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
                  DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
                  B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
                  FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
                  D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
                  C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
                  BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
                  F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
                  A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
                  E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
                  6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
                  9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                OnClick = btnConsultarCNPJCPFClick
              end
              object dbedtREP_FANTASIA_APELIDO: TcxDBTextEdit
                Left = 10
                Top = 117
                DataBinding.DataField = 'REP_FANTASIA_APELIDO'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                TabOrder = 7
                OnKeyPress = dbedtREP_FANTASIA_APELIDOKeyPress
                Width = 471
              end
              object dbedtREP_RSOCIAL_NOME: TcxDBTextEdit
                Left = 10
                Top = 76
                DataBinding.DataField = 'REP_RSOCIAL_NOME'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                StyleFocused.BorderColor = clWindowFrame
                StyleFocused.BorderStyle = ebs3D
                TabOrder = 6
                OnKeyPress = dbedtREP_RSOCIAL_NOMEKeyPress
                Width = 684
              end
              object dbedtREP_IE_RG: TcxDBTextEdit
                Left = 487
                Top = 117
                DataBinding.DataField = 'REP_IE_RG'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                ParentFont = False
                Properties.CharCase = ecUpperCase
                TabOrder = 8
                Width = 207
              end
              object dbedtREP_ID: TcxDBTextEdit
                Left = 10
                Top = 34
                DataBinding.DataField = 'REP_ID'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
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
                Width = 65
              end
              object edtdbREP_DT_CADASTRO: TJvDBDateEdit
                Left = 81
                Top = 34
                Width = 107
                Height = 21
                DataField = 'REP_DT_CADASTRO'
                DataSource = DMRepresentada.dsTB_REPRESENTADA
                ReadOnly = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
              end
              object dbcbbREP_STATUS: TJvDBComboBox
                Left = 194
                Top = 34
                Width = 109
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'REP_STATUS'
                DataSource = DMRepresentada.dsTB_REPRESENTADA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  'ATIVO'
                  'INATIVO')
                ParentFont = False
                TabOrder = 2
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'A'
                  'I')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object edtdbREP_DT_INSTITUICAO: TJvDBDateEdit
                Left = 435
                Top = 34
                Width = 98
                Height = 21
                DataField = 'REP_DT_INSTITUICAO'
                DataSource = DMRepresentada.dsTB_REPRESENTADA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 4
              end
              object dbcbbREP_TIPO_PESSOA: TJvDBComboBox
                Left = 309
                Top = 34
                Width = 120
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'REP_TIPO_PESSOA'
                DataSource = DMRepresentada.dsTB_REPRESENTADA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  'F'#205'SICA'
                  'JUR'#205'DICA'
                  '')
                ParentFont = False
                TabOrder = 3
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'F'
                  'J')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
                OnChange = dbcbbREP_TIPO_PESSOAChange
              end
              object dbmskREP_CNPJ_CPF: TcxDBMaskEdit
                Left = 539
                Top = 34
                DataBinding.DataField = 'REP_CNPJ_CPF'
                DataBinding.DataSource = DMRepresentada.dsTB_REPRESENTADA
                Properties.AlwaysShowBlanksAndLiterals = True
                Properties.IgnoreMaskBlank = True
                Properties.EditMask = ';0;_'
                Style.TextStyle = []
                TabOrder = 5
                Width = 131
              end
            end
          end
          object grp3: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 432
            Width = 965
            Height = 68
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alBottom
            Caption = '| Plano de Contas |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 2
            ExplicitLeft = 6
            ExplicitTop = 380
            object lbl9: TLabel
              Left = 10
              Top = 20
              Width = 86
              Height = 13
              Caption = 'Contas '#224' Receber'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl13: TLabel
              Left = 182
              Top = 20
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDescPlanoContas: TcxTextEdit
              Left = 182
              Top = 36
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 775
            end
            object dbedtREP_PLANO_CONTAS: TJvDBComboEdit
              Left = 10
              Top = 36
              Width = 74
              Height = 21
              DataField = 'REP_PLANO_CONTAS'
              DataSource = DMRepresentada.dsTB_REPRESENTADA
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
              TabOrder = 1
              OnButtonClick = dbedtREP_PLANO_CONTASButtonClick
            end
            object edtCodPlanoContas: TcxTextEdit
              Left = 87
              Top = 36
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 2
              Width = 92
            end
          end
        end
      end
      object tsFinanceiro: TTabSheet
        Caption = 'Financeiro'
        ImageIndex = 2
        object pgcFinanceiro: TPageControl
          Left = 0
          Top = 0
          Width = 975
          Height = 502
          ActivePage = tsRecebimentosAbertos
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnChange = pgcFinanceiroChange
          ExplicitWidth = 971
          ExplicitHeight = 432
          object tsRecebimentosAbertos: TTabSheet
            Caption = 'Recebimentos Abertos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageIndex = 3
            ParentFont = False
            object pnlRecebimentosAbertos: TPanel
              Left = 0
              Top = 0
              Width = 967
              Height = 474
              Align = alClient
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlRecebimentosAbertos'
              ParentBackground = False
              ShowCaption = False
              TabOrder = 0
              ExplicitWidth = 963
              ExplicitHeight = 404
              object pnlLegendaRec: TPanel
                Left = 2
                Top = 405
                Width = 963
                Height = 67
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
                TabOrder = 0
                ExplicitTop = 335
                ExplicitWidth = 959
                object btnBorderoRec: TBitBtn
                  Left = 688
                  Top = 2
                  Width = 90
                  Height = 60
                  Hint = 'Baixar recebimentos do cliente.'
                  Align = alRight
                  Caption = 'Receber [F7]'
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
                    FFFF00FFFF00FFFF00FFFF00FFFF00FF035C08035C08035807025206024D0502
                    4804014303014103014103014103014103014103014103014103014103014103
                    014103014103013802013802FF00FFFF00FFFF00FFFF00FF9090909090908F8F
                    8F8C8C8C8A8A8A88888886868685858585858585858585858585858585858585
                    8585858585858585858585848484828282828282FF00FFFF00FFFF00FF05750E
                    056B0C06781205750F04700D036C0B0368080264060263060263060263060263
                    06026306026306026306026306026306026406026406014E04013402013802FF
                    00FFFF00FF9A9A9A9797979B9B9B9A9A9A989898969696949494929292919191
                    9191919191919191919191919191919191919191919191919292929292928A8A
                    8A7F7F7F828282FF00FFFF00FF05750E0DA0280EAC2B0CA9230AA61E08A51A07
                    A31505A11103A10D03A00C03A00C03A00C03A00C03A00C03A00C03A00C03A00C
                    03A00C03A40C03970B024E04013802FF00FFFF00FF9A9A9AACACACB0B0B0AEAE
                    AEACACACAAAAAAA9A9A9A7A7A7A6A6A6A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5
                    A5A5A5A5A5A5A5A5A5A5A5A7A7A7A3A3A38A8A8A828282FF00FFFF00FF098817
                    12AD3611AF330EAB2B0CAA260AA92109A71C07A51705A31304A10FFFFFFF03A0
                    0C03A00C03A00C03A00C03A00C03A00C03A00C03A40C03A40C026406014103FF
                    00FFFF00FFA2A2A2B3B3B3B3B3B3B0B0B0AEAEAEADADADACACACAAAAAAA8A8A8
                    A7A7A7FFFFFFA5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A7A7A7A7A7
                    A7929292848484FF00FFFF00FF0A8F1A16AD3D13AF3911AB320FAA2C0DA7270C
                    A62209A41D08A31906A113FFFFFF039E0C039E0C039E0C039E0C039E0C039E0C
                    039E0C03A00C03A00C026406014103FF00FFFF00FFA5A5A5B4B4B4B3B3B3B1B1
                    B1B0B0B0AEAEAEADADADABABABAAAAAAA8A8A8FFFFFFA5A5A5A5A5A5A5A5A5A5
                    A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5929292858585FF00FFFF00FF0B961E
                    1AB04718B04316AC3B13AB3511AA3084D897B6E7C0FFFFFFFFFFFFFFFFFFC5ED
                    C98CD99516AA20039E0C039E0C039E0C039E0C03A00C03A00C026306014103FF
                    00FFFF00FFA7A7A7B7B7B7B6B6B6B4B4B4B3B3B3B1B1B1E9E9E9FCFCFCFFFFFF
                    FFFFFFFFFFFFFFFFFFECECECB3B3B3A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5
                    A5919191858585FF00FFFF00FF0C981F20B45220B4521CB14618AD3E14AC37FF
                    FFFFEDFAEF48C25F0BA621FFFFFF41BF53EBF8EDFFFFFF2EB539039E0B039E0C
                    039E0C03A00C03A00C026306014103FF00FFFF00FFA9A9A9BBBBBBBBBBBBB8B8
                    B8B5B5B5B3B3B3FFFFFFFFFFFFCFCFCFACACACFFFFFFCBCBCBFFFFFFFFFFFFC1
                    C1C1A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5919191858585FF00FFFF00FF0C981F
                    29B85A2ABA5D24B6541EB24A19B142FFFFFF88D99D0FA92E0DA728FFFFFF0AA5
                    1F7FD58CFFFFFFD8F2DA039E0D039E0C039E0C03A00C03A00C026306014103FF
                    00FFFF00FFA9A9A9C0C0C0C1C1C1BDBDBDBABABAB7B7B7FFFFFFEAEAEAB0B0B0
                    AEAEAEFFFFFFACACACE7E7E7FFFFFFFFFFFFA5A5A5A5A5A5A5A5A5A5A5A5A5A5
                    A5919191858585FF00FFFF00FF0C981F35BD6636BF682DBA5E24B7561FB44DFF
                    FFFF43C06713AB3510AA30FFFFFF0CA72581D791FFFFFFFFFFFF06A113039E0F
                    039E0C03A00C03A00C026306014103FF00FFFF00FFA9A9A9C6C6C6C7C7C7C2C2
                    C2BEBEBEBABABAFFFFFFCDCDCDB3B3B3B1B1B1FFFFFFAEAEAEE7E7E7FFFFFFFF
                    FFFFA8A8A8A5A5A5A5A5A5A5A5A5A5A5A5919191858585FF00FFFF00FF0C981F
                    47C57448C57635BD6625B75825B7584BC77623B55016AD3E13AC37FFFFFF3DBD
                    59EDFAEFFFFFFFFFFFFF08A31906A015059F1003A10D03A00C026306014103FF
                    00FFFF00FFA9A9A9CFCFCFCFCFCFC6C6C6BEBEBEBEBEBED2D2D2BCBCBCB4B4B4
                    B3B3B3FFFFFFC9C9C9FFFFFFFFFFFFFFFFFFAAAAAAA8A8A8A7A7A7A6A6A6A5A5
                    A5919191858585FF00FFFF00FF0C981F58CB8259CB8441C16E29B85A29B85A22
                    B5541CB24E54C77999E0B0FFFFFFFFFFFFFFFFFFFFFFFFEDFAEF0AA52009A41B
                    07A31605A31304A10D026406014203FF00FFFF00FFA9A9A9D7D7D7D7D7D7CCCC
                    CCC0C0C0C0C0C0BCBCBCB9B9B9D4D4D4F1F1F1FFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFACACACAAAAAAA9A9A9A8A8A8A7A7A7929292858585FF00FFFF00FF0C981F
                    64CE8B66D08E47C5742DBA5E2DBA5D45C573CEF0DAFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFEDFAF04AC2650DA7270BA62109A41D07A51806A113036909024804FF
                    00FFFF00FFA9A9A9DBDBDBDDDDDDCFCFCFC2C2C2C2C2C2CFCFCFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCFAEAEAEACACACABABABAAAAAAA8A8
                    A8949494888888FF00FFFF00FF0C981F6BD0906DD3954DC67830BB602EBA5FC0
                    EDD1FFFFFFFFFFFFFFFFFFFFFFFFBBEACB6CD08B1EB14311AA330FA92E0DA728
                    0BA6230AA71F08A51A046E0C025005FF00FFFF00FFA9A9A9DFDFDFE0E0E0D2D2
                    D2C4C4C4C3C3C3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEDFDFDFB9B9B9B1
                    B1B1B0B0B0AEAEAEACACACACACACAAAAAA9797978B8B8BFF00FFFF00FF0C981F
                    6FD39573D49852C77D34BC6434BC64FFFFFFFFFFFFEFFAF365CF8CFFFFFF1CB2
                    4E18B14716B04114AD3B12AD3510AA300EA92A0CAA260AA92105740F035807FF
                    00FFFF00FFA9A9A9E1E1E1E2E2E2D4D4D4C6C6C6C6C6C6FFFFFFFFFFFFFFFFFF
                    DCDCDCFFFFFFB9B9B9B7B7B7B5B5B5B3B3B3B3B3B3B1B1B1AFAFAFAEAEAEADAD
                    AD9999998F8F8FFF00FFFF00FF0C981F73D39678D59D58CB8238BF683CC06BFF
                    FFFFFFFFFF92DEAF20B452FFFFFF1FB2501DB250FFFFFF38BF6216AD3E13AC38
                    11AB320FAC2D0DA728067A11035F09FF00FFFF00FFA9A9A9E2E2E2E5E5E5D7D7
                    D7C8C8C8CACACAFFFFFFFFFFFFEFEFEFBBBBBBFFFFFFBABABAB9B9B9FFFFFFC8
                    C8C8B4B4B4B3B3B3B1B1B1B1B1B1AEAEAE9C9C9C929292FF00FFFF00FF0C981F
                    76D49980D8A163CE8A3EC06C48C575CAEFD8FFFFFFA6E5BF29B85AFFFFFF23B5
                    555ACB83FFFFFF4AC4751AB04716AF4014AD3B12AD3510AA3008801604680AFF
                    00FFFF00FFA9A9A9E3E3E3E7E7E7DBDBDBCBCBCBCFCFCFFFFFFFFFFFFFF7F7F7
                    C0C0C0FFFFFFBCBCBCD8D8D8FFFFFFD0D0D0B7B7B7B5B5B5B3B3B3B3B3B3B1B1
                    B19F9F9F959595FF00FFFF00FF0C981F79D59C87DAA772D39541C16E48C57556
                    CA81D5F3E1FFFFFF9AE1B5FFFFFF8CDCAAEFFAF3FFFFFF74D3971DB2501AB049
                    17AF4215AF3E13AC370A871A056F0CFF00FFFF00FFA9A9A9E5E5E5EAEAEAE2E2
                    E2CCCCCCCFCFCFD6D6D6FFFFFFFFFFFFF2F2F2FFFFFFECECECFFFFFFFFFFFFE2
                    E2E2B9B9B9B7B7B7B5B5B5B4B4B4B3B3B3A3A3A3989898FF00FFFF00FF0C981F
                    78D5998CDCAA87DAA558CB8252C77D4BC57742C2707FD7A092DEAFFFFFFF92DE
                    AF8CDCAA6BD1922BBA5C1FB2501DB2501AB24B18B14616AF400A8B1D05780DFF
                    00FFFF00FFA9A9A9E5E5E5ECECECEAEAEAD7D7D7D4D4D4D1D1D1CDCDCDE7E7E7
                    EFEFEFFFFFFFEFEFEFECECECDFDFDFC1C1C1BABABAB9B9B9B8B8B8B7B7B7B5B5
                    B5A4A4A49B9B9BFF00FFFF00FF0C981F6FD39589DCA993DEAF8CDCAA86DAA57F
                    D7A075D4986BD0905ECC87FFFFFF46C47337BD662BBA5C23B5551FB2501DB250
                    1CB44E1CB44E19B1490C932206810FFF00FFFF00FFA9A9A9E1E1E1ECECECEFEF
                    EFECECECEAEAEAE7E7E7E3E3E3DFDFDFD9D9D9FFFFFFCFCFCFC7C7C7C1C1C1BC
                    BCBCBABABAB9B9B9B9B9B9B9B9B9B7B7B7A7A7A79E9E9EFF00FFFF00FF0C991F
                    62CE8B7AD79F89DCA990DDAD90DDAD8CDCAA86DAA57AD79F6FD39560CE894FC7
                    7B3FC16E2FBB6325B8591FB6551EB5531CB4511EB5531CB5520E9826078911FF
                    00FFFF00FFAAAAAADBDBDBE5E5E5ECECECEEEEEEEEEEEEECECECEAEAEAE5E5E5
                    E1E1E1DBDBDBD3D3D3CBCBCBC4C4C4BFBFBFBBBBBBBABABAB9B9B9BABABABABA
                    BAAAAAAAA1A1A1FF00FFFF00FF0C991F17AB4060CE896ED19278D59979D59C79
                    D59C74D3976DD19263CE8A56C98048C5753ABF682DBA5D24B7561FB5521DB250
                    1CB44E1CB45118AD44099518078911FF00FFFF00FFAAAAAAB4B4B4DBDBDBE0E0
                    E0E5E5E5E5E5E5E5E5E5E2E2E2E0E0E0DBDBDBD6D6D6CFCFCFC8C8C8C2C2C2BE
                    BEBEBABABAB9B9B9B9B9B9B9B9B9B5B5B5A6A6A6A1A1A1FF00FFFF00FFFF00FF
                    0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C98
                    1F0C981F0C981F0C981F0C981F0D98200C981F0C981F089215089215FF00FFFF
                    00FFFF00FFFF00FFA9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9
                    A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9AAAAAAA9A9A9A9A9A9A5A5
                    A5A5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                  Layout = blGlyphTop
                  NumGlyphs = 2
                  ParentFont = False
                  Spacing = 0
                  TabOrder = 0
                  OnClick = btnBorderoRecClick
                  ExplicitLeft = 684
                end
                object btnImprimirRec: TBitBtn
                  Left = 778
                  Top = 2
                  Width = 90
                  Height = 60
                  Hint = 'Rela'#231#227'o de recebimentos do cliente.'
                  Align = alRight
                  Caption = 'Imprimir [F8]'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    B60D0000424DB60D000000000000360000002800000030000000180000000100
                    180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FF817E7FABA9AA8682826F6C6DFF00FFFF00
                    FF7F7D7EB6B6B6C2C1C19A9797807D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797BCBCBC9B9B9B
                    878787FF00FFFF00FF969696C6C6C6CFCFCFADADAD969696FF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF817E7FA4A1A3EB
                    EAEAF0EFEF9591918682822A292A2D2C2D535152817F7FAAA9A9CFCECED7D7D7
                    BAB7B78C898AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FF979797B6B6B6EFEFEFF3F3F3A8A8A8A4A4A45E5E5E616161808080A2A2A2BD
                    BDBDD9D9D9E0E0E0C8C8C8A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FF807E7F938F90DAD9D9FFFEFEFBFAFAEAE9E9918F8F8784841E1D1F0707
                    080D0D0E1717182E2D2E524F51828080B5B4B4D9D8D8C7C6C67D7879FF00FFFF
                    00FFFF00FFFF00FFFF00FF979797A7A7A7E2E2E2FEFEFEFBFBFBEEEEEEA6A6A6
                    A5A5A55151513030303A3A3A4949496262627F7F7FA2A2A2C4C4C4E1E1E1D3D3
                    D3939393FF00FFFF00FFFF00FFFF00FF828081CCC9C9FBFAFAFAF8F8F6F4F4FA
                    F8F8E0DDDE8C89898C89896665663A393A1E1D1F0F0F0F0A0A0A0C0C0D161618
                    2D2C2D585455787676FF00FFFF00FFFF00FFFF00FFFF00FF999999D6D6D6FBFB
                    FBFAFAFAF7F7F7FAFAFAE6E6E6A1A1A1A9A9A98E8E8E6C6C6C5151513C3C3C34
                    34343939394848486161618383839C9C9CFF00FFFF00FFFF00FF757072B4B0B0
                    F3F0F0F8F6F6F0EFEFF0EFEFDAD9D9A5A4A4807E7F6F6C6D737070827F808F8A
                    8C8886866D6C6C45444526252611111209090A181718706D6EFF00FFFF00FFFF
                    00FF8C8C8CC2C2C2F5F5F5F9F9F9F3F3F3F3F3F3E2E2E2B7B7B7979797878787
                    8B8B8B989898AAAAAAA6A6A69494947575755A5A5A4040403333334949499595
                    95FF00FFFF00FFFF00FF757072E5E5E5EBEBEBE7E5E5CECCCC9C98987E797A90
                    8E8EB7B6B68E8A8A797676726E6F6E6A6C726F6F7E797A8A88878A8888787677
                    4F4E4F373738726F6FFF00FFFF00FFFF00FF8C8C8CEBEBEBF0F0F0ECECECD8D8
                    D8AEAEAE949494A5A5A5C6C6C6A2A2A29090908989898686868A8A8A949494A7
                    A7A7A8A8A89C9C9C7D7D7D6B6B6B979797FF00FFFF00FFFF00FF757072D4D3D3
                    C2C1C1918F8F7A7778918F8FBBBABBC9CBC9D1CFCFD8D7D7BDBBBBA7A4A4918F
                    8F827F80767273706D6E6F6C6D7875758681818C8989787676FF00FFFF00FFFF
                    00FF8C8C8CDDDDDDCFCFCFA6A6A6919191A6A6A6C9C9C9D6D6D6DBDBDBE0E0E0
                    CBCBCBB8B8B8A6A6A69898988D8D8D8888888787878F8F8F9B9B9BA1A1A19090
                    90FF00FFFF00FFFF00FF7570728784867A7878939191B7B7B7C4C6C6C0C0C0BA
                    BABADEDDDDF3F0F0EFEFEFE7E5E5D7D4D4C1C0C0ADABAB9A97978A88887D7979
                    737070706D6E6C6869FF00FFFF00FFFF00FF8C8C8C9D9D9D929292A8A8A8C7C7
                    C7D2D2D2CECECEC9C9C9E5E5E5F5F5F5F3F3F3ECECECDFDFDFCECECEBEBEBEAD
                    ADADA0A0A09393938B8B8B888888848484FF00FFFF00FFFF00FF757072959193
                    BAB7B7C1C1C1BCBCBCBBBBBBB6B6B6CFCFCFF0EFEFA19EA0A395A0B4B0B1CCCB
                    CBD8D8D8D9D9D9CECECEC0C0C0B0AFAFA09E9E959191797677FF00FFFF00FFFF
                    00FF8C8C8CA8A8A8C8C8C8CFCFCFCBCBCBCACACAC6C6C6DADADAF3F3F3B3B3B3
                    B0B0B0C2C2C2D7D7D7E1E1E1E2E2E2D9D9D9CECECEC0C0C0B3B3B3A8A8A89090
                    90FF00FFFF00FFFF00FF757072BBBBBBBDBDBDBBBBBBBBBBBBB7B7B7CBCBCBF0
                    EFEF9A95978187804B9C4F878C86817D7F848282959393A9A7A7BDBCBCC4C4C4
                    C4C4C4C1C1C1828181FF00FFFF00FFFF00FF8C8C8CCACACACCCCCCCACACACACA
                    CAC7C7C7D7D7D7F3F3F3ACACAC9B9B9B8B8B8BA0A0A09797979B9B9BA9A9A9BA
                    BABACBCBCBD1D1D1D1D1D1CFCFCF999999FF00FFFF00FFFF00FFFF00FF989697
                    C2C2C2BDC0C0C0C0C0D4D4D4DAD9D98E8A8A969395E9E9E7B7E7BADDE2DDD7D3
                    D4F69A829C989A8886867D7879827F809693939693958C8889FF00FFFF00FFFF
                    00FFFF00FFACACACD0D0D0CDCDCDCDCDCDDDDDDDE1E1E1A1A1A1AAAAAAEDEDED
                    DADADAE7E7E7DEDEDEC9C9C9AEAEAE9E9E9E939393989898AAAAAAAAAAAAA1A1
                    A1FF00FFFF00FFFF00FFFF00FFFF00FF8A8889A9A7A7BBBABAA3A0A0817F7FAB
                    A9A9F0EFEFF0EFEFF0E9EFE3E0E0DDDADAD9D9D9D8D8D8CECECEC0C0C0000000
                    000000000000000000000000FF00FFFF00FFFF00FFFF00FF9F9F9FB9B9B9C7C7
                    C7B3B3B3969696BABABAF2F2F2F2F2F2F0F0F0E7E7E7E3E3E3E1E1E1E1E1E1D9
                    D9D9CECECE3E3E3E3E3E3E3E3E3E3E3E3E3E3E3EFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FF706D6E939191C4C4C4ADADAD808181A7A7A7C6C4C4D4D3D3D8D7
                    D7D4D4D4D1D1D1D3D3D3CBCBCB0000007875760008E1FF00FF000000FF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FF858585A4A4A4CDCDCDBBBBBB959595B7B7B7
                    CFCFCFDBDBDBDEDEDEDCDCDCDBDBDBDCDCDCD7D7D7484848A5A5A5949494FF00
                    FF535353FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF868284EFF0F0F0EFEECE
                    C9C7959191919393A0A4A5B7BCBDBABDBDBDC0C0BDBDBDA3A1A3807E7F000003
                    0007E1FF00FF0008E1000161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9696
                    96EDEDEDECECECCFCFCFA2A2A2A2A2A2B1B1B1C4C4C4C6C6C6CACACACACACAB4
                    B4B4969696595959949494FF00FF949494666666FF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFE2C0BDFFDACEFFD3C1FEC9B7F6C6B6EFC4B6E7C4BBDEC7
                    C1D4CCC9C2C2C2A5A4A5FF00FF000000FF00FFFF00FFFF00FF0004D6FF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFD1D1D1E2E2E2DCDCDCD7D7D7D5D5D5
                    D2D2D2D2D2D2D2D2D2D3D3D3CCCCCCB5B5B5FF00FF575757FF00FFFF00FFFF00
                    FF919191FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD3A09CFFD7C6FF
                    CCBAFFC1AFFFB7A1FFAF95FFA78EFFA488FB9C81DDB5B0FF00FFFF00FF000000
                    0000000000000000000002510004E0FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFBBBBBBDBDBDBD5D5D5CFCFCFCBCBCBC5C5C5C4C4C4C3C3C3C1C1C1CDCDCDFF
                    00FFFF00FF3E3E3E4444443E3E3E4242425D5D5D808080FF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFD4A19CFFDDCCFFCCBAFFC1AFFFBAA4FEB098FEA98FFFA0
                    84F49078FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0000C000
                    02E1FF00FFFF00FFFF00FFFF00FFFF00FFBABABADBDBDBD2D2D2CCCCCCC8C8C8
                    C3C3C3C0C0C0BEBEBEB8B8B8FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FF747474818181FF00FFFF00FFFF00FFFF00FFFF00FFDEADA5FFDDCCFF
                    CCBAFFC1AFFFBAA4FEB098FEA98FFFA186E58976FF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFC1C1C1D9D9D9D0D0D0CACACAC6C6C6C0C0C0BEBEBEBDBDBDB0B0B0FF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFD8ABA5FFD9C9FFCCBAFFC1AFFFBAA4FEB098FEA98FFFA1
                    86F69A82FF00FFFF00FFFF00FF000000000000000000000000000000FF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFBDBDBDD7D7D7CFCFCFC9C9C9C4C4C4
                    BFBFBFBDBDBDBDBDBDBCBCBCFF00FFFF00FFFF00FF3D3D3D3E3E3E3E3E3E3E3E
                    3E3E3E3EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFD7C6FF
                    CCBAFFC1AFFFBAA4FEB098FFA98FF69A82F69A82FF00FFFF00FFFF00FF000000
                    FF00FF0008E1FF00FF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFBCBCBCD6D6D6CFCFCFC9C9C9C5C5C5C0C0C0BFBFBFB9B9B9BDBDBDFF00FFFF
                    00FFFF00FF474747FF00FF939393FF00FF535353FF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFD7A7A1FFE7D9FFD7C6FFCCBAFFC1AFFEBAA4FEB198FFAB90F69A
                    82FF00FFFF00FFFF00FFFF00FF0000030007E1FF00FF0008E1000264FF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFBEBEBEE0E0E0D7D7D7D0D0D0CACACAC5C5C5
                    C1C1C1C1C1C1BBBBBBFF00FFFF00FFFF00FFFF00FF595959939393FF00FF9393
                    93656565FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFEBDDFFDDCCFF
                    D4C0FFC9B5FFC0A9FFB79EE79684F69A82FF00FFFF00FFFF00FFFF00FF000000
                    FF00FFFF00FFFF00FF0004D6FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1
                    C1E4E4E4DBDBDBD4D4D4D0D0D0CBCBCBC7C7C7B5B5B5BEBEBEFF00FFFF00FFFF
                    00FFFF00FF575757FF00FFFF00FFFF00FF909090FF00FFFF00FFFF00FFFF00FF
                    FF00FFC08886D8ABA5D7A49ED7A198D79D93D7978FD79589D38C82F69A82FF00
                    FFFF00FFFF00FFFF00FFFF00FF0000000000000000000000000002510004E0FF
                    00FFFF00FFFF00FFFF00FFAFAFAFC3C3C3BDBDBDB9B9B9B6B6B6B4B4B4B2B2B2
                    AEAEAEBEBEBEFF00FFFF00FFFF00FFFF00FFFF00FF3F3F3F4444443E3E3E4242
                    425D5D5D808080FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FF0000C00002E1FF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF747474818181}
                  Layout = blGlyphTop
                  NumGlyphs = 2
                  ParentFont = False
                  Spacing = 0
                  TabOrder = 1
                  ExplicitLeft = 774
                end
                object btnImprimirItens: TBitBtn
                  Left = 868
                  Top = 2
                  Width = 90
                  Height = 60
                  Hint = 'Rela'#231#227'o de recebimentos do cliente.'
                  Align = alRight
                  Caption = 'Itens [F9]'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    B60D0000424DB60D000000000000360000002800000030000000180000000100
                    180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FF817E7FABA9AA8682826F6C6DFF00FFFF00
                    FF7F7D7EB6B6B6C2C1C19A9797807D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797BCBCBC9B9B9B
                    878787FF00FFFF00FF969696C6C6C6CFCFCFADADAD969696FF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF817E7FA4A1A3EB
                    EAEAF0EFEF9591918682822A292A2D2C2D535152817F7FAAA9A9CFCECED7D7D7
                    BAB7B78C898AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FF979797B6B6B6EFEFEFF3F3F3A8A8A8A4A4A45E5E5E616161808080A2A2A2BD
                    BDBDD9D9D9E0E0E0C8C8C8A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FF807E7F938F90DAD9D9FFFEFEFBFAFAEAE9E9918F8F8784841E1D1F0707
                    080D0D0E1717182E2D2E524F51828080B5B4B4D9D8D8C7C6C67D7879FF00FFFF
                    00FFFF00FFFF00FFFF00FF979797A7A7A7E2E2E2FEFEFEFBFBFBEEEEEEA6A6A6
                    A5A5A55151513030303A3A3A4949496262627F7F7FA2A2A2C4C4C4E1E1E1D3D3
                    D3939393FF00FFFF00FFFF00FFFF00FF828081CCC9C9FBFAFAFAF8F8F6F4F4FA
                    F8F8E0DDDE8C89898C89896665663A393A1E1D1F0F0F0F0A0A0A0C0C0D161618
                    2D2C2D585455787676FF00FFFF00FFFF00FFFF00FFFF00FF999999D6D6D6FBFB
                    FBFAFAFAF7F7F7FAFAFAE6E6E6A1A1A1A9A9A98E8E8E6C6C6C5151513C3C3C34
                    34343939394848486161618383839C9C9CFF00FFFF00FFFF00FF757072B4B0B0
                    F3F0F0F8F6F6F0EFEFF0EFEFDAD9D9A5A4A4807E7F6F6C6D737070827F808F8A
                    8C8886866D6C6C45444526252611111209090A181718706D6EFF00FFFF00FFFF
                    00FF8C8C8CC2C2C2F5F5F5F9F9F9F3F3F3F3F3F3E2E2E2B7B7B7979797878787
                    8B8B8B989898AAAAAAA6A6A69494947575755A5A5A4040403333334949499595
                    95FF00FFFF00FFFF00FF757072E5E5E5EBEBEBE7E5E5CECCCC9C98987E797A90
                    8E8EB7B6B68E8A8A797676726E6F6E6A6C726F6F7E797A8A88878A8888787677
                    4F4E4F373738726F6FFF00FFFF00FFFF00FF8C8C8CEBEBEBF0F0F0ECECECD8D8
                    D8AEAEAE949494A5A5A5C6C6C6A2A2A29090908989898686868A8A8A949494A7
                    A7A7A8A8A89C9C9C7D7D7D6B6B6B979797FF00FFFF00FFFF00FF757072D4D3D3
                    C2C1C1918F8F7A7778918F8FBBBABBC9CBC9D1CFCFD8D7D7BDBBBBA7A4A4918F
                    8F827F80767273706D6E6F6C6D7875758681818C8989787676FF00FFFF00FFFF
                    00FF8C8C8CDDDDDDCFCFCFA6A6A6919191A6A6A6C9C9C9D6D6D6DBDBDBE0E0E0
                    CBCBCBB8B8B8A6A6A69898988D8D8D8888888787878F8F8F9B9B9BA1A1A19090
                    90FF00FFFF00FFFF00FF7570728784867A7878939191B7B7B7C4C6C6C0C0C0BA
                    BABADEDDDDF3F0F0EFEFEFE7E5E5D7D4D4C1C0C0ADABAB9A97978A88887D7979
                    737070706D6E6C6869FF00FFFF00FFFF00FF8C8C8C9D9D9D929292A8A8A8C7C7
                    C7D2D2D2CECECEC9C9C9E5E5E5F5F5F5F3F3F3ECECECDFDFDFCECECEBEBEBEAD
                    ADADA0A0A09393938B8B8B888888848484FF00FFFF00FFFF00FF757072959193
                    BAB7B7C1C1C1BCBCBCBBBBBBB6B6B6CFCFCFF0EFEFA19EA0A395A0B4B0B1CCCB
                    CBD8D8D8D9D9D9CECECEC0C0C0B0AFAFA09E9E959191797677FF00FFFF00FFFF
                    00FF8C8C8CA8A8A8C8C8C8CFCFCFCBCBCBCACACAC6C6C6DADADAF3F3F3B3B3B3
                    B0B0B0C2C2C2D7D7D7E1E1E1E2E2E2D9D9D9CECECEC0C0C0B3B3B3A8A8A89090
                    90FF00FFFF00FFFF00FF757072BBBBBBBDBDBDBBBBBBBBBBBBB7B7B7CBCBCBF0
                    EFEF9A95978187804B9C4F878C86817D7F848282959393A9A7A7BDBCBCC4C4C4
                    C4C4C4C1C1C1828181FF00FFFF00FFFF00FF8C8C8CCACACACCCCCCCACACACACA
                    CAC7C7C7D7D7D7F3F3F3ACACAC9B9B9B8B8B8BA0A0A09797979B9B9BA9A9A9BA
                    BABACBCBCBD1D1D1D1D1D1CFCFCF999999FF00FFFF00FFFF00FFFF00FF989697
                    C2C2C2BDC0C0C0C0C0D4D4D4DAD9D98E8A8A969395E9E9E7B7E7BADDE2DDD7D3
                    D4F69A829C989A8886867D7879827F809693939693958C8889FF00FFFF00FFFF
                    00FFFF00FFACACACD0D0D0CDCDCDCDCDCDDDDDDDE1E1E1A1A1A1AAAAAAEDEDED
                    DADADAE7E7E7DEDEDEC9C9C9AEAEAE9E9E9E939393989898AAAAAAAAAAAAA1A1
                    A1FF00FFFF00FFFF00FFFF00FFFF00FF8A8889A9A7A7BBBABAA3A0A0817F7FAB
                    A9A9F0EFEFF0EFEFF0E9EFE3E0E0DDDADAD9D9D9D8D8D8CECECEC0C0C0000000
                    000000000000000000000000FF00FFFF00FFFF00FFFF00FF9F9F9FB9B9B9C7C7
                    C7B3B3B3969696BABABAF2F2F2F2F2F2F0F0F0E7E7E7E3E3E3E1E1E1E1E1E1D9
                    D9D9CECECE3E3E3E3E3E3E3E3E3E3E3E3E3E3E3EFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FF706D6E939191C4C4C4ADADAD808181A7A7A7C6C4C4D4D3D3D8D7
                    D7D4D4D4D1D1D1D3D3D3CBCBCB0000007875760008E1FF00FF000000FF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FF858585A4A4A4CDCDCDBBBBBB959595B7B7B7
                    CFCFCFDBDBDBDEDEDEDCDCDCDBDBDBDCDCDCD7D7D7484848A5A5A5949494FF00
                    FF535353FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF868284EFF0F0F0EFEECE
                    C9C7959191919393A0A4A5B7BCBDBABDBDBDC0C0BDBDBDA3A1A3807E7F000003
                    0007E1FF00FF0008E1000161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9696
                    96EDEDEDECECECCFCFCFA2A2A2A2A2A2B1B1B1C4C4C4C6C6C6CACACACACACAB4
                    B4B4969696595959949494FF00FF949494666666FF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFE2C0BDFFDACEFFD3C1FEC9B7F6C6B6EFC4B6E7C4BBDEC7
                    C1D4CCC9C2C2C2A5A4A5FF00FF000000FF00FFFF00FFFF00FF0004D6FF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFD1D1D1E2E2E2DCDCDCD7D7D7D5D5D5
                    D2D2D2D2D2D2D2D2D2D3D3D3CCCCCCB5B5B5FF00FF575757FF00FFFF00FFFF00
                    FF919191FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD3A09CFFD7C6FF
                    CCBAFFC1AFFFB7A1FFAF95FFA78EFFA488FB9C81DDB5B0FF00FFFF00FF000000
                    0000000000000000000002510004E0FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFBBBBBBDBDBDBD5D5D5CFCFCFCBCBCBC5C5C5C4C4C4C3C3C3C1C1C1CDCDCDFF
                    00FFFF00FF3E3E3E4444443E3E3E4242425D5D5D808080FF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFD4A19CFFDDCCFFCCBAFFC1AFFFBAA4FEB098FEA98FFFA0
                    84F49078FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0000C000
                    02E1FF00FFFF00FFFF00FFFF00FFFF00FFBABABADBDBDBD2D2D2CCCCCCC8C8C8
                    C3C3C3C0C0C0BEBEBEB8B8B8FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FF747474818181FF00FFFF00FFFF00FFFF00FFFF00FFDEADA5FFDDCCFF
                    CCBAFFC1AFFFBAA4FEB098FEA98FFFA186E58976FF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFC1C1C1D9D9D9D0D0D0CACACAC6C6C6C0C0C0BEBEBEBDBDBDB0B0B0FF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFD8ABA5FFD9C9FFCCBAFFC1AFFFBAA4FEB098FEA98FFFA1
                    86F69A82FF00FFFF00FFFF00FF000000000000000000000000000000FF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFBDBDBDD7D7D7CFCFCFC9C9C9C4C4C4
                    BFBFBFBDBDBDBDBDBDBCBCBCFF00FFFF00FFFF00FF3D3D3D3E3E3E3E3E3E3E3E
                    3E3E3E3EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFD7C6FF
                    CCBAFFC1AFFFBAA4FEB098FFA98FF69A82F69A82FF00FFFF00FFFF00FF000000
                    FF00FF0008E1FF00FF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFBCBCBCD6D6D6CFCFCFC9C9C9C5C5C5C0C0C0BFBFBFB9B9B9BDBDBDFF00FFFF
                    00FFFF00FF474747FF00FF939393FF00FF535353FF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFD7A7A1FFE7D9FFD7C6FFCCBAFFC1AFFEBAA4FEB198FFAB90F69A
                    82FF00FFFF00FFFF00FFFF00FF0000030007E1FF00FF0008E1000264FF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFBEBEBEE0E0E0D7D7D7D0D0D0CACACAC5C5C5
                    C1C1C1C1C1C1BBBBBBFF00FFFF00FFFF00FFFF00FF595959939393FF00FF9393
                    93656565FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFEBDDFFDDCCFF
                    D4C0FFC9B5FFC0A9FFB79EE79684F69A82FF00FFFF00FFFF00FFFF00FF000000
                    FF00FFFF00FFFF00FF0004D6FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1
                    C1E4E4E4DBDBDBD4D4D4D0D0D0CBCBCBC7C7C7B5B5B5BEBEBEFF00FFFF00FFFF
                    00FFFF00FF575757FF00FFFF00FFFF00FF909090FF00FFFF00FFFF00FFFF00FF
                    FF00FFC08886D8ABA5D7A49ED7A198D79D93D7978FD79589D38C82F69A82FF00
                    FFFF00FFFF00FFFF00FFFF00FF0000000000000000000000000002510004E0FF
                    00FFFF00FFFF00FFFF00FFAFAFAFC3C3C3BDBDBDB9B9B9B6B6B6B4B4B4B2B2B2
                    AEAEAEBEBEBEFF00FFFF00FFFF00FFFF00FFFF00FF3F3F3F4444443E3E3E4242
                    425D5D5D808080FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FF0000C00002E1FF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF747474818181}
                  Layout = blGlyphTop
                  NumGlyphs = 2
                  ParentFont = False
                  Spacing = 0
                  TabOrder = 2
                  ExplicitLeft = 864
                end
                object grp2: TGroupBox
                  AlignWithMargins = True
                  Left = 8
                  Top = 5
                  Width = 677
                  Height = 54
                  Align = alClient
                  Caption = '| Legenda |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 3
                  ExplicitWidth = 537
                  DesignSize = (
                    677
                    54)
                  object lbl12: TLabel
                    Left = 15
                    Top = 36
                    Width = 40
                    Height = 13
                    Caption = 'ABERTO'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl14: TLabel
                    Left = 70
                    Top = 36
                    Width = 124
                    Height = 13
                    Caption = 'PARCIALMENTE BAIXADO'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl16: TLabel
                    Left = 515
                    Top = 38
                    Width = 41
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'D'#201'BITO'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl17: TLabel
                    Left = 567
                    Top = 36
                    Width = 50
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'CR'#201'DITO'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl18: TLabel
                    Left = 627
                    Top = 36
                    Width = 41
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'JUROS'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object img13: TImage
                    Left = 580
                    Top = 17
                    Width = 18
                    Height = 18
                    Anchors = [akTop, akRight]
                    AutoSize = True
                    Picture.Data = {
                      0A544A504547496D6167651E060000FFD8FFE000104A46494600010101006000
                      600000FFDB004300010101010101010101010101010101010101010101010101
                      0101010101010101010101010101010101010101010101010101010101010101
                      0101010101010101FFDB00430101010101010101010101010101010101010101
                      0101010101010101010101010101010101010101010101010101010101010101
                      01010101010101010101010101FFC20011080012001203011100021101031101
                      FFC400190000020301000000000000000000000000070802030906FFC4001B01
                      000202030100000000000000000000000006040501020703FFDA000C03010002
                      100310000001D0F4DBC846F5EE5E97837CCDAEEA79C3CEC48ED0EF857835603F
                      FFC4001C1000010501010100000000000000000000060103040507020800FFDA
                      0008010100010502B33A0F9AFDA1267235313660E8E95F9FDFB5D1665AF2733B
                      CF6F904DD9D5628779EEC6C0864FDFFFC4002611000201030304010500000000
                      0000000001030204111205213100061322512032416172FFDA0008010301013F
                      01A0EDED4751A715298A62A94A50517342CBE51BE5150DEF63122E7117077F59
                      5A9BB6354AA54D908A6260D724A5ADC1DE541B4E0018E24FC7BDBF37B7476D8F
                      239EA835DA15D1D1536A144DA89E98E93A8E69663124C8B0074491B097F60802
                      F1FBB3A2EEC422043295912CA8AC63053F8E214BA81E9141CA3EEB3180C881EB
                      91E7A9726C49DCEF2E4FECF3BFCEE7E8FFC40026110002020103030305000000
                      000000000001020304051112210006130720223132334142FFDA000801020101
                      3F01CD77D6030378E3EE496A4B31A24B656A5679D69C526D28F6981508195D5B
                      45DEFB590951BD37643D45EDBC75A8ABCCF72449AB55B8B72BD6F35415AE0061
                      959C3F940208D4787703F1D0B71D02180653A8600823E841E41EB35D979A9F2B
                      98BF82CC56A30F71558EA65A1B55CCAEAAB10819EAC8AAC4168F5E3588A33311
                      27E3F1E5FD31BB76657AF92AEEB5E862ABC06F79E47B36289D277BA0249AC33A
                      C92B8457721F6270835E93508A08552157509F603A721781F11FCF038FD0F67F
                      FFC4002410000203000104020203000000000000000304010205141112132206
                      230015212431FFDA0008010100063F02A13E53CCD25CA39693C45572B990A62B
                      3615B3F4F717FAC0EB5A6AC8DC8A9B9ABAC8BA25C01FB8ACBE1AE12F7C06ECA2
                      BA4B68FC77306BE1982F0A78D3AE925608DE4CBDE3866844A5CAF68F8A603410
                      10500D46E13D207D5A29D4802555787E8DAD525CC1BDE007820A2F708AD68AF5
                      B0E93EB1A19D87BC9E49CB8EA7C67790D05E0AC973B2D61E525B19B6A792F75B
                      4F3C232D4D1C781B646D7EE0B0090A92F4EDA9E04B3315553F63C8331A4FE775
                      820CE18A16CCDB42087E326BDCA72B3215E95E9F8E6F39A119CDEDB4C6BB59F1
                      78E88B1A45B3874E3B16353A2C43583E862D7D3D4978F696B555FEB6A21E5E0E
                      903E97D3EF58E4BF15C1F6B0BF7100025BC44A775C22B4FF0023A4C6939BEF39
                      B8DA1E5E0B5B0C9B4D94BAD54A4F10EEDCC55FAD186293E1B53D4E6AFF0084BF
                      5FCFFFC4001A100100030101010000000000000000000001001121711031FFDA
                      0008010100013F21A26BA9F8DAE1286F6C04F674CE04384C7462B0427A05EC0E
                      B7646FDF1158D6ABF721AB56126945F8E395B571725982FD3C3F87F2D2449D46
                      F5CA3E63D23D1BBB61C1584C66F3FFDA000C0301000200030000001046B8C01F
                      FFC4001B11010100030003000000000000000000000111002131204161FFDA00
                      08010301013F108C671F9D313D8D462C15ADC56429088D6D386D814822207A26
                      91FA3836C0E939A559581FC588E71A1B2D28DA3B0D60A17096384AC8A2CDFB17
                      6F7C3FFFC4001B11010101000203000000000000000000000111002041213151
                      FFDA0008010201013F10318F2D50D0073845A456A0361EFCB28D0693B0E32850
                      3D8888FCC640A09608FE3B174D70081A1C39B6886A0805D572202D5B529A0BE8
                      E1FFC4001810010101010100000000000000000000000100112110FFDA000801
                      0100013F10EDC116C8327BC8BB1C74D61F7E5D6D87E328DCFC58CF108434937C
                      BEE1D43D47CD7E2C21DDD8F275BF98BE47B98399AC0CF726B108C5BC05960F8D
                      9559E166DD6EE8F3C7FF00FFD9}
                  end
                  object img14: TImage
                    Left = 634
                    Top = 17
                    Width = 18
                    Height = 18
                    Anchors = [akTop, akRight]
                    AutoSize = True
                    Picture.Data = {
                      0A544A504547496D616765E4040000FFD8FFE000104A46494600010101006000
                      600000FFDB004300010101010101010101010101010101010101010101010101
                      0101010101010101010101010101010101010101010101010101010101010101
                      0101010101010101FFDB00430101010101010101010101010101010101010101
                      0101010101010101010101010101010101010101010101010101010101010101
                      01010101010101010101010101FFC00011080012001203011100021101031101
                      FFC4001700000301000000000000000000000000000708090AFFC40024100002
                      02030100010403010000000000000506040701020308090A12141500111618FF
                      C4001801000301010000000000000000000000000007080609FFC40027110002
                      0202020104010501000000000000030402050106000708111213140915212331
                      3241FFDA000C03010002110311003F00D4558B7151EF62FCEF677AA82B2BBD6D
                      EB1BB0152BE62A746E983F52CA096514E51EB4B12DF5399343087521600583AB
                      24C98779392BAAA733C658550337321A199C73D7DB3576BA5A4158619CCAFEE9
                      3A247EB8A24C61D7A5ED0E4F99107F183D7FD923EF947FE433C717537476E7DC
                      C8F68D86A25A4103A8BACF64ED7DAB170F309909ABEAC189EC87531024E61BB5
                      94258FAAA1A4A04B9FDA6D0BFBE2EBE4DF547C73FA32CF1E81E1F4A65F245EB2
                      57181D2BBD82D502A9EADACFD97A2158C504B82857C42624592BBAE6377D99A2
                      9E190CFF00E1AFE3B28B4856A580C403E5354ED9D5370B31D456FEA6BBA75CCC
                      AB1B04B0B8DB1AF997CFF5CA331E1290B102665EECC31FC64C473994331E503D
                      FF00F8F8F203C71D19BEC4DD73A2DCEB355715F497C7D3B679DBB7AF396D1066
                      B33708BD5950C042F4DA4C619022CCE3271421862030234991DBE653C7EA9B6C
                      AF6CB47F85B516F6C80B2D239CE053B9A75801F3FAF7255D2691301084CD1798
                      E39211ACA9C184CC918898EB24640EDBEF17933390E705FF00F253C5CFAFC77D
                      1D21FD6EBC83F1AF672BB0D92967217E6BF59C2E82D540079E5F917947EB9E3D
                      D12C259044773CCDDFB8D8718B1F2223F53C9AD3CB2C09C16E1A9BFB3DBE96C0
                      9F5D4ADD6EF617EF8662911A6D84A6B12B86B6718F6421EB1686CE6738FA44D0
                      9C22490F11E56BE38F907A9F46F5DF9374CFEA971B0EEFDD7D50CF526A762B3E
                      04E8B5EA6D9D7BA4F727AEA139C9961A8C0F42ED28D550DF23158CA8C30901B9
                      1B2BAF8A3E2E9D7E37ADDAC7D2568DA34FB58050A72C7AC5CC4C7D1927B47669
                      6A6E6A674FD68888457607526DC7E3C8089FA2DEB98E7CD772CD62C0F22BD0E4
                      587B2FBAF7A8ADB4BBFA9B961FA97A0BD458D6BD0C6199144565C65903157922
                      D0C433F1CC203FC991CBD847710CCA25C479617987F912EBCF267A8BB0BADA9B
                      52EC1D559B8EC4D3774D55B24E9008582349AE5252DAD3EF624AE9A2330C38BD
                      9DB54FD28381932A6B52606B150217817B0BE9F23DE897E78F40B8D8DFE01BEF
                      47065B89A913A4FE5D7A253259A6A6BA9C52DFAC15A3D0BA6EB64CDCA0FB7486
                      70CC5DF30F3B472A47967497D9FDCE44729DFCCEF4E8A9E3A68B5D5F7DD6ED24
                      3FDAE11ECA01B6C1DFD3313968E139B854711D98EC4BB89648002212B0208C3F
                      C89C144CBEBF7F71D0FA7138725EFD3DD62581E8766B25CAFF007A71BC9BD03F
                      699446BB8598D598C8959EB1546075CA91C759A6CA2E67AC1636185D321E543F
                      BE21D331F6FEF8939BA773873561FC3873FFD9}
                  end
                  object img15: TImage
                    Left = 26
                    Top = 17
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
                  object img17: TImage
                    Left = 123
                    Top = 17
                    Width = 18
                    Height = 18
                    AutoSize = True
                    Picture.Data = {
                      0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                      00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                      097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                      72650041646F62652046697265776F726B732043533571B5E3360000031B4944
                      4154384F6DD35D68D35718C7F1E79FC436A31D242A889BDAED627A65B721769A
                      4D64307C438A08C2BC184CDD2E65BBD940F005C15D6CD60BB7AE8AE8A443E8D6
                      6542354C9456ED9ADAB730146BD3A6F64DADD6C6374453B5353FBF27C5AAAB85
                      4FCF73FE7DCEEF9CF34F6A925EEB88B4A042DAF98BF457395CBD9F67AFEB7526
                      3DD82E2DD92A1DFB514A1FE00181FA1D8740501AC72AE971BD2F7B65B241DAF5
                      350527500B7A90441BEAF0277EC66EECA1976172D032FE5E4A51850C4631846E
                      FC877F518383D881EFC6FDC4F022E803E9B3628A1FD0856B486310BD68472B5C
                      D03E6C833BF997D8C45A06330A0B490D8B9855E31F34A3037D70274AA1097FA0
                      0CDF601D5662156B19CCBC6C7639460A987D0EF782DDBBF81BBFC25D258ADFC0
                      0721DEA3566031DC47F8A134B2505A6EF6E0C15EC83219D9C8883E1D1DD5574F
                      9F2A82D5D9ACBEA5F97BB877F20596E26D84310333315BDA6B363C1C9B924EEB
                      DDBB775570E78E8CD1EEDDD374C23F227CC5A3475AF5F8B1563E79A2089BCC82
                      071B1B1337911F53B2D998597FFF61DF952B2A1E1A52C9F0B0F2AF5F9739CC43
                      6C5074FBB666133E87F069709BE4DCBFAFDC4D1E3E7437396C964C6EC4D85B3D
                      3D2AEAEB935DBE2CA3B6DE5E999B0F0CC8D8C8AE5E950D0E8E6F72E386ECE64D
                      711B593A3D66B76E6D346B6E2EB44422153C7F5E85172FCA2E5C90B9F1D22559
                      4787BCCE4E1574772B4C7888F030E105FDFDF23DDF64602085C2F12F533CBED9
                      1A1BE535358960594B8BACB555BE444261828B089D9B4C6A6E5797DE4BA53407
                      616A1FCFACB373732E23F7ABB2D26FB5B50D5657273B7D5A76E68CBCFA7ABD79
                      EE9CDE696B5331A78DB4B7EB630223789F7A26CFBC44A2C1AAABFD1341B92216
                      0BD9A95371C8F130FDEC59CDE3A411C256B3701D016BB8F67C4E1A8CC7E376E2
                      04DFE5FFFDAFE526A5A5013B7EBCCC4E9ECCF86A6B15E654F338D5272C2CE58A
                      6B50DCD898C98BC5CA6CEAD4C02B6B9F178140C06F668508DAFAF525565EBEC5
                      AAAAA2F9478FD6876A6AEAA745A3517F45C5165BBBB624D743AF9F9F49414E30
                      18F47966F924FA261ACCDE705E9A7BAE272F2F6FA247923D0391069161F24847
                      7E0000000049454E44AE426082}
                  end
                  object img19: TImage
                    Left = 525
                    Top = 17
                    Width = 18
                    Height = 18
                    Anchors = [akTop, akRight]
                    AutoSize = True
                    Picture.Data = {
                      0A544A504547496D6167655E050000FFD8FFE000104A46494600010101006000
                      600000FFDB004300010101010101010101010101010101010101010101010101
                      0101010101010101010101010101010101010101010101010101010101010101
                      0101010101010101FFDB00430101010101010101010101010101010101010101
                      0101010101010101010101010101010101010101010101010101010101010101
                      01010101010101010101010101FFC00011080012001203011100021101031101
                      FFC400180001010003000000000000000000000000090703080AFFC400231000
                      020300030001040300000000000000050603040701020809000A1215111314FF
                      C400190100020301000000000000000000000000000803040507FFC400271100
                      0203010000050305010000000000000304010205060007081113121415212332
                      616222FFDA000C03010002110311003F007075BF93CF27B4E947C4FA8720F456
                      ACA0257A9BF28A0A529AEB9F9DC7E08E7D56EF246BDAA2F597D0323C17720860
                      213256DC16CE232B04741E92A34C8CA44EB43CB0DC2FA6AEDBCC0E4B2BB1C9DE
                      E210476DD77372D1DBD8D14351D7D22B62BA6B8A98AC28564D08B265C2376D7B
                      2E2B96F038193E8E15D97A81E4388E9F4B95D3C5EBDD7321451FD173232D0773
                      9449C12A5AB6625B5C0D0D714B8B88E5BA95A54E4A8E9379B8FEBCFAC7BBBE2D
                      FCDC7122CF9B409DCB5C0EA480D3E93AF95F2A10B1920410DD538A8BF07A333F
                      12492C637AF1198B0985B8146A079E84F3088AA20B2B3C8A5B9C6DEE77D28F9B
                      5D129ACCFDB61629B3351FC6167EE6AD957B5F43360B2C8B221651D58C3FD92F
                      C2C32D28BB03A598096EAD6C78A7BBEA5FCB1C26B357F9F67585A39A96B11EC7
                      CCAB09E5A3A12385C9A92C34A321BFEF0FE502EB3470DEF50147566D019DBA1D
                      F34FE2F1E3E8D0D0DD20557FA34EAD37958A248013A4B8E15A0E90B301A64AF9
                      90B788550E6BA5D1F5EF5D0C26DDB8ABF49EC0CA1349DEAC4B8B2B9D460EA323
                      B05954C55D80DFF988E1BD8651DBFD52F5B56DFDC78EF8B9C2D002CAE4A95764
                      43380B5FE2409A904192BFE6F4B45A3FA9F067D5F8C6F5A35EA1A481C9F7CC9F
                      18BF079A53FC41A3AAB8522055FD9FCF48EAC839DC4F4146C6BE5A95B55D7167
                      3D5F2749A445E0F2F042CB1A6D9B0A8C629802876F7CB4F3F7CB6E5FCB9E3791
                      EBF8FE8BA0D3E23A963B3C82A4C28B67D3784DEA3190CDAFF900317852BA579B
                      0CCB181078A9240781D6B2AD7983E497981D177BD5F51CB75583879DD87380E5
                      3506D85961FBE2915CD06A2F14FB030292D4E7D7E9B85811A433238307E4B4C5
                      5877C25E1190EAFCE93E966501A679AD2F0E4E49524FE86DCD6B476DD9817452
                      924B3107016287535CBB5DA2F63D6B3C06CA60C13B4C80820EA976F431CB16A6
                      FF00AC4DF638E329CA81BE6FB37FACD4D47B4255CAD1CB0F3EEFE4E16CD4ECE5
                      4A5B682D5263FBB97CF0FC844D8BFF00CC17E3BE7627A54C4075636BA432DBFC
                      925CD6767268FDCE923A45DC53F1D2C3EDD55910EA8B16A6AFB29478BF451A05
                      3F591FD758DB9FDBC64774706BDB8FBDD7CC4F6C6CA7754379B416ABF5873D2F
                      A114B4DA491E1EA3164E0EEB129DC2F3018FA8F345E971D6871C5528420FEBB7
                      2A58631583158392E639C97318A4B4DC85292D37212F79F79B5EF799B5AD33EF
                      369999F0DB8843008610D2820847410843AC568318EB14A52958F68AD29588AD
                      6B1FA4444447851BE67649153C74D1ABABF7EEB7A921FED7847D28076EC1DFD3
                      38BCB4709DDE151C47735D89778B648002216B810469FF00A2F05136E5FCE71D
                      4E4863F12782F7EDEED1340F43B3692E5BFBD38EE4DE81FB4E511AF616635A63
                      225732D551A12F2A471D6E9B28B9CCB458D86949C87B54FF003A874CD7EDFCC2
                      4EEF49CF078EAC3E8F078FFFD9}
                  end
                end
              end
              object Panel1: TPanel
                Left = 2
                Top = 2
                Width = 963
                Height = 61
                Align = alTop
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnl1'
                ShowCaption = False
                TabOrder = 1
                ExplicitWidth = 959
                object lbl10: TLabel
                  Left = 423
                  Top = 10
                  Width = 83
                  Height = 13
                  Caption = 'Cr'#233'dito Aberto'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object lbl11: TLabel
                  Left = 300
                  Top = 10
                  Width = 73
                  Height = 13
                  Caption = 'Juros Aberto'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object lbl20: TLabel
                  Left = 553
                  Top = 10
                  Width = 89
                  Height = 13
                  Caption = 'Total '#224' Receber'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label25: TLabel
                  Left = 177
                  Top = 10
                  Width = 79
                  Height = 13
                  Caption = 'D'#233'bito Aberto'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object lbl67: TLabel
                  Left = 673
                  Top = 10
                  Width = 107
                  Height = 13
                  Caption = 'Total Recebimento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clGreen
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object edtRecAbertoDebito: TcxCurrencyEdit
                  Left = 177
                  Top = 26
                  Enabled = False
                  ParentFont = False
                  Properties.DisplayFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clGreen
                  Style.Font.Height = -13
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clGreen
                  TabOrder = 0
                  BiDiMode = bdRightToLeft
                  ParentBiDiMode = False
                  Width = 117
                end
                object edtRecAbertoJuros: TcxCurrencyEdit
                  Left = 300
                  Top = 26
                  Enabled = False
                  ParentFont = False
                  Properties.DisplayFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clMaroon
                  Style.Font.Height = -13
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clMaroon
                  TabOrder = 1
                  BiDiMode = bdRightToLeft
                  ParentBiDiMode = False
                  Width = 117
                end
                object edtRecAbertoCredito: TcxCurrencyEdit
                  Left = 423
                  Top = 26
                  Enabled = False
                  ParentFont = False
                  Properties.DisplayFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clOlive
                  Style.Font.Height = -13
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clOlive
                  TabOrder = 2
                  BiDiMode = bdRightToLeft
                  ParentBiDiMode = False
                  Width = 117
                end
                object edtRecAbertoTotal: TcxCurrencyEdit
                  Left = 546
                  Top = 26
                  Enabled = False
                  ParentFont = False
                  Properties.DisplayFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clGreen
                  Style.Font.Height = -13
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.TextColor = clBlack
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clBlack
                  TabOrder = 3
                  BiDiMode = bdRightToLeft
                  ParentBiDiMode = False
                  Width = 117
                end
                object grpMarcar: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 2
                  Width = 78
                  Height = 54
                  Margins.Top = 0
                  Align = alLeft
                  Caption = ' Selecionar '
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 4
                  object btnDesmarcar: TBitBtn
                    Left = 40
                    Top = 22
                    Width = 25
                    Height = 21
                    Hint = 'Desmarcar Todos'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -16
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      DE010000424DDE01000000000000760000002800000024000000120000000100
                      0400000000006801000000000000000000001000000000000000000000000000
                      80000080000000808000800000008000800080800000C0C0C000808080000000
                      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                      333333333333333333333333000033338833333333333333333F333333333333
                      0000333911833333983333333388F333333F3333000033391118333911833333
                      38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
                      911118111118333338F3338F833338F3000033333911111111833333338F3338
                      3333F8330000333333911111183333333338F333333F83330000333333311111
                      8333333333338F3333383333000033333339111183333333333338F333833333
                      00003333339111118333333333333833338F3333000033333911181118333333
                      33338333338F333300003333911183911183333333383338F338F33300003333
                      9118333911183333338F33838F338F33000033333913333391113333338FF833
                      38F338F300003333333333333919333333388333338FFF830000333333333333
                      3333333333333333333888330000333333333333333333333333333333333333
                      0000}
                    NumGlyphs = 2
                    ParentFont = False
                    ParentShowHint = False
                    ShowHint = True
                    TabOrder = 0
                  end
                  object btnMarcar: TBitBtn
                    Left = 13
                    Top = 22
                    Width = 25
                    Height = 21
                    Hint = 'Marcar Todos'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -16
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      DE010000424DDE01000000000000760000002800000024000000120000000100
                      0400000000006801000000000000000000001000000000000000000000000000
                      80000080000000808000800000008000800080800000C0C0C000808080000000
                      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                      3333333333333333333333330000333333333333333333333333F33333333333
                      00003333344333333333333333388F3333333333000033334224333333333333
                      338338F3333333330000333422224333333333333833338F3333333300003342
                      222224333333333383333338F3333333000034222A22224333333338F338F333
                      8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
                      33333338F83338F338F33333000033A33333A222433333338333338F338F3333
                      0000333333333A222433333333333338F338F33300003333333333A222433333
                      333333338F338F33000033333333333A222433333333333338F338F300003333
                      33333333A222433333333333338F338F00003333333333333A22433333333333
                      3338F38F000033333333333333A223333333333333338F830000333333333333
                      333A333333333333333338330000333333333333333333333333333333333333
                      0000}
                    NumGlyphs = 2
                    ParentFont = False
                    ParentShowHint = False
                    ShowHint = True
                    TabOrder = 1
                  end
                end
                object edtTotalSelecionado: TcxCurrencyEdit
                  Left = 669
                  Top = 26
                  Enabled = False
                  ParentFont = False
                  Properties.DisplayFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clGreen
                  Style.Font.Height = -13
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.TextColor = clBlack
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clBlack
                  TabOrder = 5
                  BiDiMode = bdRightToLeft
                  ParentBiDiMode = False
                  Width = 117
                end
              end
              object cxgrdRecAbertos: TcxGrid
                Left = 2
                Top = 63
                Width = 963
                Height = 342
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                ExplicitWidth = 959
                ExplicitHeight = 272
                object cxGridDBTableView3: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  FilterBox.Visible = fvNever
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = DMRepresentada.dsLISTA_REC_ABERTO
                  DataController.Filter.Options = [fcoCaseInsensitive]
                  DataController.Filter.Active = True
                  DataController.Filter.AutoDataSetFilter = True
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'REC_ID'
                      Column = cxgrdbclmn9
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'FC_VALOR_DOCUMENTO'
                      Column = cxGridDBTableView3FC_VALOR_DOCUMENTO
                    end
                    item
                      Format = ' ,0.00'
                      Kind = skSum
                      FieldName = 'FC_VALOR_ABERTO'
                      Column = cxGridDBTableView3FC_VALOR_ABERTO
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'VALOR_JUROS'
                      Column = cxGridDBTableView3VALOR_JUROS
                    end
                    item
                      Format = ',0'
                      Kind = skAverage
                      FieldName = 'DIAS_ATRASO'
                      Column = cxGridDBTableView3DIAS_ATRASO
                    end>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.Visible = True
                  FilterRow.ApplyChanges = fracImmediately
                  OptionsData.CancelOnExit = False
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Inserting = False
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.GroupFooterMultiSummaries = True
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxgrdGridDBTableViewSelecionado: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_SELECIONADO'
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.Alignment = taCenter
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Width = 24
                  end
                  object cxgrdbclmn9: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_STATUS'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Alignment.Horz = taCenter
                    Properties.Images = ilFinanceiro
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
                        Description = 'PARCIALMENTE BAIXADO'
                        ImageIndex = 3
                        Value = 'PB'
                      end
                      item
                        Description = 'PAGO NO CART'#195'O'
                        ImageIndex = 7
                        Value = 'PC'
                      end
                      item
                        Description = 'BOLETO'
                        ImageIndex = 8
                        Value = 'BL'
                      end>
                    Properties.ShowDescriptions = False
                    Options.Editing = False
                    Width = 38
                  end
                  object cxgrdbclmn10: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_TIPO'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Alignment.Horz = taCenter
                    Properties.Images = ilFinanceiro
                    Properties.Items = <
                      item
                        Description = 'D'#201'BITO'
                        ImageIndex = 4
                        Value = 'DP'
                      end
                      item
                        Description = 'CR'#201'DITO'
                        ImageIndex = 6
                        Value = 'CR'
                      end
                      item
                        Description = 'JUROS'
                        ImageIndex = 5
                        Value = 'JR'
                      end>
                    Properties.ShowDescriptions = False
                    Options.Editing = False
                    Width = 25
                  end
                  object cxgrdbclmn11: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_ID'
                    Options.Editing = False
                    Width = 62
                  end
                  object cxgrdbclmn12: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DOCUMENTO'
                    Options.Editing = False
                    Width = 63
                  end
                  object cxgrdbclmn13: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DT_EMISSAO'
                    Options.Editing = False
                    Width = 64
                  end
                  object cxGridDBTableView3REC_DT_VENCIMENTO: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                    Options.Editing = False
                  end
                  object cxGridDBTableView3DIAS_ATRASO: TcxGridDBColumn
                    DataBinding.FieldName = 'DIAS_ATRASO'
                    Options.Editing = False
                    Width = 42
                  end
                  object cxGridDBTableView3REC_VALOR: TcxGridDBColumn
                    DataBinding.FieldName = 'FC_REC_VALOR'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 69
                  end
                  object cxGridDBTableView3VALOR_JUROS: TcxGridDBColumn
                    DataBinding.FieldName = 'VALOR_JUROS'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 70
                  end
                  object cxGridDBTableView3FC_VALOR_DOCUMENTO: TcxGridDBColumn
                    DataBinding.FieldName = 'FC_VALOR_DOCUMENTO'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 60
                  end
                  object cxGridDBTableView3FC_VALOR_ABERTO: TcxGridDBColumn
                    DataBinding.FieldName = 'FC_VALOR_ABERTO'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 69
                  end
                  object cxGridDBTableView3REC_COBRAR_JUROS: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_COBRAR_JUROS'
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.Alignment = taCenter
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Width = 46
                  end
                  object cxGridDBTableView3REC_VALOR_DESCONTO: TcxGridDBColumn
                    Caption = 'Desconto'
                    DataBinding.FieldName = 'REC_VALOR_DESCONTO'
                    PropertiesClassName = 'TcxCalcEditProperties'
                    Properties.ImmediatePost = True
                    Styles.Content = cxstylCor3
                    Width = 71
                  end
                  object cxGridDBTableView3REC_VALOR_ACRESCIMO: TcxGridDBColumn
                    Caption = 'Acr'#233'scimo'
                    DataBinding.FieldName = 'REC_VALOR_ACRESCIMO'
                    PropertiesClassName = 'TcxCalcEditProperties'
                    Properties.ImmediatePost = True
                    Styles.Content = cxstylCor3
                    Width = 67
                  end
                  object gridItensDBTableViewGridDBTableView3REC_OBSERVACAO: TcxGridDBColumn
                    Caption = 'Observa'#231#227'o'
                    DataBinding.FieldName = 'REC_OBSERVACAO'
                    Width = 362
                  end
                end
                object cxGridLevel3: TcxGridLevel
                  GridView = cxGridDBTableView3
                end
              end
            end
          end
          object tsRecebimentosBaixados: TTabSheet
            Caption = 'Recebimentos Baixados'
            ImageIndex = 1
            object pnlRecebimentosBaixados: TPanel
              Left = 0
              Top = 0
              Width = 967
              Height = 474
              Align = alClient
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlRecebimentosAbertos'
              ParentBackground = False
              ShowCaption = False
              TabOrder = 0
              ExplicitHeight = 405
              object Panel2: TPanel
                Left = 2
                Top = 416
                Width = 963
                Height = 56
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
                TabOrder = 0
                ExplicitTop = 347
                object grp1: TGroupBox
                  Left = 5
                  Top = 2
                  Width = 953
                  Height = 49
                  Align = alClient
                  Caption = '| Legenda |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  object lbl23: TLabel
                    Left = 364
                    Top = 35
                    Width = 124
                    Height = 13
                    Caption = 'PARCIALMENTE BAIXADO'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl25: TLabel
                    Left = 503
                    Top = 35
                    Width = 37
                    Height = 13
                    Caption = 'D'#201'BITO'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl26: TLabel
                    Left = 555
                    Top = 35
                    Width = 45
                    Height = 13
                    Caption = 'CR'#201'DITO'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl27: TLabel
                    Left = 615
                    Top = 35
                    Width = 33
                    Height = 13
                    Caption = 'JUROS'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object img4: TImage
                    Left = 570
                    Top = 16
                    Width = 18
                    Height = 18
                    AutoSize = True
                    Picture.Data = {
                      0A544A504547496D6167651E060000FFD8FFE000104A46494600010101006000
                      600000FFDB004300010101010101010101010101010101010101010101010101
                      0101010101010101010101010101010101010101010101010101010101010101
                      0101010101010101FFDB00430101010101010101010101010101010101010101
                      0101010101010101010101010101010101010101010101010101010101010101
                      01010101010101010101010101FFC20011080012001203011100021101031101
                      FFC400190000020301000000000000000000000000070802030906FFC4001B01
                      000202030100000000000000000000000006040501020703FFDA000C03010002
                      100310000001D0F4DBC846F5EE5E97837CCDAEEA79C3CEC48ED0EF857835603F
                      FFC4001C1000010501010100000000000000000000060103040507020800FFDA
                      0008010100010502B33A0F9AFDA1267235313660E8E95F9FDFB5D1665AF2733B
                      CF6F904DD9D5628779EEC6C0864FDFFFC4002611000201030304010500000000
                      0000000001030204111205213100061322512032416172FFDA0008010301013F
                      01A0EDED4751A715298A62A94A50517342CBE51BE5150DEF63122E7117077F59
                      5A9BB6354AA54D908A6260D724A5ADC1DE541B4E0018E24FC7BDBF37B7476D8F
                      239EA835DA15D1D1536A144DA89E98E93A8E69663124C8B0074491B097F60802
                      F1FBB3A2EEC422043295912CA8AC63053F8E214BA81E9141CA3EEB3180C881EB
                      91E7A9726C49DCEF2E4FECF3BFCEE7E8FFC40026110002020103030305000000
                      000000000001020304051112210006130720223132334142FFDA000801020101
                      3F01CD77D6030378E3EE496A4B31A24B656A5679D69C526D28F6981508195D5B
                      45DEFB590951BD37643D45EDBC75A8ABCCF72449AB55B8B72BD6F35415AE0061
                      959C3F940208D4787703F1D0B71D02180653A8600823E841E41EB35D979A9F2B
                      98BF82CC56A30F71558EA65A1B55CCAEAAB10819EAC8AAC4168F5E3588A33311
                      27E3F1E5FD31BB76657AF92AEEB5E862ABC06F79E47B36289D277BA0249AC33A
                      C92B8457721F6270835E93508A08552157509F603A721781F11FCF038FD0F67F
                      FFC4002410000203000104020203000000000000000304010205141112132206
                      230015212431FFDA0008010100063F02A13E53CCD25CA39693C45572B990A62B
                      3615B3F4F717FAC0EB5A6AC8DC8A9B9ABAC8BA25C01FB8ACBE1AE12F7C06ECA2
                      BA4B68FC77306BE1982F0A78D3AE925608DE4CBDE3866844A5CAF68F8A603410
                      10500D46E13D207D5A29D4802555787E8DAD525CC1BDE007820A2F708AD68AF5
                      B0E93EB1A19D87BC9E49CB8EA7C67790D05E0AC973B2D61E525B19B6A792F75B
                      4F3C232D4D1C781B646D7EE0B0090A92F4EDA9E04B3315553F63C8331A4FE775
                      820CE18A16CCDB42087E326BDCA72B3215E95E9F8E6F39A119CDEDB4C6BB59F1
                      78E88B1A45B3874E3B16353A2C43583E862D7D3D4978F696B555FEB6A21E5E0E
                      903E97D3EF58E4BF15C1F6B0BF7100025BC44A775C22B4FF0023A4C6939BEF39
                      B8DA1E5E0B5B0C9B4D94BAD54A4F10EEDCC55FAD186293E1B53D4E6AFF0084BF
                      5FCFFFC4001A100100030101010000000000000000000001001121711031FFDA
                      0008010100013F21A26BA9F8DAE1286F6C04F674CE04384C7462B0427A05EC0E
                      B7646FDF1158D6ABF721AB56126945F8E395B571725982FD3C3F87F2D2449D46
                      F5CA3E63D23D1BBB61C1584C66F3FFDA000C0301000200030000001046B8C01F
                      FFC4001B11010100030003000000000000000000000111002131204161FFDA00
                      08010301013F108C671F9D313D8D462C15ADC56429088D6D386D814822207A26
                      91FA3836C0E939A559581FC588E71A1B2D28DA3B0D60A17096384AC8A2CDFB17
                      6F7C3FFFC4001B11010101000203000000000000000000000111002041213151
                      FFDA0008010201013F10318F2D50D0073845A456A0361EFCB28D0693B0E32850
                      3D8888FCC640A09608FE3B174D70081A1C39B6886A0805D572202D5B529A0BE8
                      E1FFC4001810010101010100000000000000000000000100112110FFDA000801
                      0100013F10EDC116C8327BC8BB1C74D61F7E5D6D87E328DCFC58CF108434937C
                      BEE1D43D47CD7E2C21DDD8F275BF98BE47B98399AC0CF726B108C5BC05960F8D
                      9559E166DD6EE8F3C7FF00FFD9}
                  end
                  object img5: TImage
                    Left = 624
                    Top = 16
                    Width = 18
                    Height = 18
                    AutoSize = True
                    Picture.Data = {
                      0A544A504547496D616765E4040000FFD8FFE000104A46494600010101006000
                      600000FFDB004300010101010101010101010101010101010101010101010101
                      0101010101010101010101010101010101010101010101010101010101010101
                      0101010101010101FFDB00430101010101010101010101010101010101010101
                      0101010101010101010101010101010101010101010101010101010101010101
                      01010101010101010101010101FFC00011080012001203011100021101031101
                      FFC4001700000301000000000000000000000000000708090AFFC40024100002
                      02030100010403010000000000000506040701020308090A12141500111618FF
                      C4001801000301010000000000000000000000000007080609FFC40027110002
                      0202020104010501000000000000030402050106000708111213140915212331
                      3241FFDA000C03010002110311003F00D4558B7151EF62FCEF677AA82B2BBD6D
                      EB1BB0152BE62A746E983F52CA096514E51EB4B12DF5399343087521600583AB
                      24C98779392BAAA733C658550337321A199C73D7DB3576BA5A4158619CCAFEE9
                      3A247EB8A24C61D7A5ED0E4F99107F183D7FD923EF947FE433C717537476E7DC
                      C8F68D86A25A4103A8BACF64ED7DAB170F309909ABEAC189EC87531024E61BB5
                      94258FAAA1A4A04B9FDA6D0BFBE2EBE4DF547C73FA32CF1E81E1F4A65F245EB2
                      57181D2BBD82D502A9EADACFD97A2158C504B82857C42624592BBAE6377D99A2
                      9E190CFF00E1AFE3B28B4856A580C403E5354ED9D5370B31D456FEA6BBA75CCC
                      AB1B04B0B8DB1AF997CFF5CA331E1290B102665EECC31FC64C473994331E503D
                      FF00F8F8F203C71D19BEC4DD73A2DCEB355715F497C7D3B679DBB7AF396D1066
                      B33708BD5950C042F4DA4C619022CCE3271421862030234991DBE653C7EA9B6C
                      AF6CB47F85B516F6C80B2D239CE053B9A75801F3FAF7255D2691301084CD1798
                      E39211ACA9C184CC918898EB24640EDBEF17933390E705FF00F253C5CFAFC77D
                      1D21FD6EBC83F1AF672BB0D92967217E6BF59C2E82D540079E5F917947EB9E3D
                      D12C259044773CCDDFB8D8718B1F2223F53C9AD3CB2C09C16E1A9BFB3DBE96C0
                      9F5D4ADD6EF617EF8662911A6D84A6B12B86B6718F6421EB1686CE6738FA44D0
                      9C22490F11E56BE38F907A9F46F5DF9374CFEA971B0EEFDD7D50CF526A762B3E
                      04E8B5EA6D9D7BA4F727AEA139C9961A8C0F42ED28D550DF23158CA8C30901B9
                      1B2BAF8A3E2E9D7E37ADDAC7D2568DA34FB58050A72C7AC5CC4C7D1927B47669
                      6A6E6A674FD68888457607526DC7E3C8089FA2DEB98E7CD772CD62C0F22BD0E4
                      587B2FBAF7A8ADB4BBFA9B961FA97A0BD458D6BD0C6199144565C65903157922
                      D0C433F1CC203FC991CBD847710CCA25C479617987F912EBCF267A8BB0BADA9B
                      52EC1D559B8EC4D3774D55B24E9008582349AE5252DAD3EF624AE9A2330C38BD
                      9DB54FD28381932A6B52606B150217817B0BE9F23DE897E78F40B8D8DFE01BEF
                      47065B89A913A4FE5D7A253259A6A6BA9C52DFAC15A3D0BA6EB64CDCA0FB7486
                      70CC5DF30F3B472A47967497D9FDCE44729DFCCEF4E8A9E3A68B5D5F7DD6ED24
                      3FDAE11ECA01B6C1DFD3313968E139B854711D98EC4BB89648002212B0208C3F
                      C89C144CBEBF7F71D0FA7138725EFD3DD62581E8766B25CAFF007A71BC9BD03F
                      699446BB8598D598C8959EB1546075CA91C759A6CA2E67AC1636185D321E543F
                      BE21D331F6FEF8939BA773873561FC3873FFD9}
                  end
                  object img8: TImage
                    Left = 417
                    Top = 16
                    Width = 18
                    Height = 18
                    AutoSize = True
                    Picture.Data = {
                      0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                      00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                      097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                      72650041646F62652046697265776F726B732043533571B5E3360000031B4944
                      4154384F6DD35D68D35718C7F1E79FC436A31D242A889BDAED627A65B721769A
                      4D64307C438A08C2BC184CDD2E65BBD940F005C15D6CD60BB7AE8AE8A443E8D6
                      6542354C9456ED9ADAB730146BD3A6F64DADD6C6374453B5353FBF27C5AAAB85
                      4FCF73FE7DCEEF9CF34F6A925EEB88B4A042DAF98BF457395CBD9F67AFEB7526
                      3DD82E2DD92A1DFB514A1FE00181FA1D8740501AC72AE971BD2F7B65B241DAF5
                      350527500B7A90441BEAF0277EC66EECA1976172D032FE5E4A51850C4631846E
                      FC877F518383D881EFC6FDC4F022E803E9B3628A1FD0856B486310BD68472B5C
                      D03E6C833BF997D8C45A06330A0B490D8B9855E31F34A3037D70274AA1097FA0
                      0CDF601D5662156B19CCBC6C7639460A987D0EF782DDBBF81BBFC25D258ADFC0
                      0721DEA3566031DC47F8A134B2505A6EF6E0C15EC83219D9C8883E1D1DD5574F
                      9F2A82D5D9ACBEA5F97BB877F20596E26D84310333315BDA6B363C1C9B924EEB
                      DDBB775570E78E8CD1EEDDD374C23F227CC5A3475AF5F8B1563E79A2089BCC82
                      071B1B1337911F53B2D998597FFF61DF952B2A1E1A52C9F0B0F2AF5F9739CC43
                      6C5074FBB666133E87F069709BE4DCBFAFDC4D1E3E7437396C964C6EC4D85B3D
                      3D2AEAEB935DBE2CA3B6DE5E999B0F0CC8D8C8AE5E950D0E8E6F72E386ECE64D
                      711B593A3D66B76E6D346B6E2EB44422153C7F5E85172FCA2E5C90B9F1D22559
                      4787BCCE4E1574772B4C7888F030E105FDFDF23DDF64602085C2F12F533CBED9
                      1A1BE535358960594B8BACB555BE444261828B089D9B4C6A6E5797DE4BA53407
                      616A1FCFACB373732E23F7ABB2D26FB5B50D5657273B7D5A76E68CBCFA7ABD79
                      EE9CDE696B5331A78DB4B7EB630223789F7A26CFBC44A2C1AAABFD1341B92216
                      0BD9A95371C8F130FDEC59CDE3A411C256B3701D016BB8F67C4E1A8CC7E376E2
                      04DFE5FFFDAFE526A5A5013B7EBCCC4E9ECCF86A6B15E654F338D5272C2CE58A
                      6B50DCD898C98BC5CA6CEAD4C02B6B9F178140C06F668508DAFAF525565EBEC5
                      AAAAA2F9478FD6876A6AEAA745A3517F45C5165BBBB624D743AF9F9F49414E30
                      18F47966F924FA261ACCDE705E9A7BAE272F2F6FA247923D0391069161F24847
                      7E0000000049454E44AE426082}
                  end
                  object img10: TImage
                    Left = 513
                    Top = 16
                    Width = 18
                    Height = 18
                    AutoSize = True
                    Picture.Data = {
                      0A544A504547496D6167655E050000FFD8FFE000104A46494600010101006000
                      600000FFDB004300010101010101010101010101010101010101010101010101
                      0101010101010101010101010101010101010101010101010101010101010101
                      0101010101010101FFDB00430101010101010101010101010101010101010101
                      0101010101010101010101010101010101010101010101010101010101010101
                      01010101010101010101010101FFC00011080012001203011100021101031101
                      FFC400180001010003000000000000000000000000090703080AFFC400231000
                      020300030001040300000000000000050603040701020809000A1215111314FF
                      C400190100020301000000000000000000000000000803040507FFC400271100
                      0203010000050305010000000000000304010205060007081113121415212332
                      616222FFDA000C03010002110311003F007075BF93CF27B4E947C4FA8720F456
                      ACA0257A9BF28A0A529AEB9F9DC7E08E7D56EF246BDAA2F597D0323C17720860
                      213256DC16CE232B04741E92A34C8CA44EB43CB0DC2FA6AEDBCC0E4B2BB1C9DE
                      E210476DD77372D1DBD8D14351D7D22B62BA6B8A98AC28564D08B265C2376D7B
                      2E2B96F038193E8E15D97A81E4388E9F4B95D3C5EBDD7321451FD173232D0773
                      9449C12A5AB6625B5C0D0D714B8B88E5BA95A54E4A8E9379B8FEBCFAC7BBBE2D
                      FCDC7122CF9B409DCB5C0EA480D3E93AF95F2A10B1920410DD538A8BF07A333F
                      12492C637AF1198B0985B8146A079E84F3088AA20B2B3C8A5B9C6DEE77D28F9B
                      5D129ACCFDB61629B3351FC6167EE6AD957B5F43360B2C8B221651D58C3FD92F
                      C2C32D28BB03A598096EAD6C78A7BBEA5FCB1C26B357F9F67585A39A96B11EC7
                      CCAB09E5A3A12385C9A92C34A321BFEF0FE502EB3470DEF50147566D019DBA1D
                      F34FE2F1E3E8D0D0DD20557FA34EAD37958A248013A4B8E15A0E90B301A64AF9
                      90B788550E6BA5D1F5EF5D0C26DDB8ABF49EC0CA1349DEAC4B8B2B9D460EA323
                      B05954C55D80DFF988E1BD8651DBFD52F5B56DFDC78EF8B9C2D002CAE4A95764
                      43380B5FE2409A904192BFE6F4B45A3FA9F067D5F8C6F5A35EA1A481C9F7CC9F
                      18BF079A53FC41A3AAB8522055FD9FCF48EAC839DC4F4146C6BE5A95B55D7167
                      3D5F2749A445E0F2F042CB1A6D9B0A8C629802876F7CB4F3F7CB6E5FCB9E3791
                      EBF8FE8BA0D3E23A963B3C82A4C28B67D3784DEA3190CDAFF900317852BA579B
                      0CCB181078A9240781D6B2AD7983E497981D177BD5F51CB75583879DD87380E5
                      3506D85961FBE2915CD06A2F14FB030292D4E7D7E9B85811A433238307E4B4C5
                      5877C25E1190EAFCE93E966501A679AD2F0E4E49524FE86DCD6B476DD9817452
                      924B3107016287535CBB5DA2F63D6B3C06CA60C13B4C80820EA976F431CB16A6
                      FF00AC4DF638E329CA81BE6FB37FACD4D47B4255CAD1CB0F3EEFE4E16CD4ECE5
                      4A5B682D5263FBB97CF0FC844D8BFF00CC17E3BE7627A54C4075636BA432DBFC
                      925CD6767268FDCE923A45DC53F1D2C3EDD55910EA8B16A6AFB29478BF451A05
                      3F591FD758DB9FDBC64774706BDB8FBDD7CC4F6C6CA7754379B416ABF5873D2F
                      A114B4DA491E1EA3164E0EEB129DC2F3018FA8F345E971D6871C5528420FEBB7
                      2A58631583158392E639C97318A4B4DC85292D37212F79F79B5EF799B5AD33EF
                      369999F0DB8843008610D2820847410843AC568318EB14A52958F68AD29588AD
                      6B1FA4444447851BE67649153C74D1ABABF7EEB7A921FED7847D28076EC1DFD3
                      38BCB4709DDE151C47735D89778B648002216B810469FF00A2F05136E5FCE71D
                      4E4863F12782F7EDEED1340F43B3692E5BFBD38EE4DE81FB4E511AF616635A63
                      225732D551A12F2A471D6E9B28B9CCB458D86949C87B54FF003A874CD7EDFCC2
                      4EEF49CF078EAC3E8F078FFFD9}
                  end
                  object lbl29: TLabel
                    Left = 304
                    Top = 35
                    Width = 45
                    Height = 13
                    Caption = 'BAIXADO'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object img12: TImage
                    Left = 318
                    Top = 16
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
                end
              end
              object Panel3: TPanel
                Left = 2
                Top = 2
                Width = 963
                Height = 61
                Align = alTop
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnl1'
                Padding.Left = 3
                Padding.Right = 3
                Padding.Bottom = 3
                ShowCaption = False
                TabOrder = 1
                object lbl8: TLabel
                  Left = 107
                  Top = 11
                  Width = 85
                  Height = 13
                  Caption = 'D'#233'bito Baixado'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object lbl7: TLabel
                  Left = 569
                  Top = 11
                  Width = 84
                  Height = 13
                  Caption = 'Total Recebido'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label26: TLabel
                  Left = 261
                  Top = 11
                  Width = 79
                  Height = 13
                  Caption = 'Juros Baixado'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label27: TLabel
                  Left = 415
                  Top = 11
                  Width = 89
                  Height = 13
                  Caption = 'Cr'#233'dito Baixado'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object edtRecBaixadoDebito: TcxCurrencyEdit
                  Left = 107
                  Top = 27
                  Enabled = False
                  ParentFont = False
                  Properties.DisplayFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clBlue
                  Style.Font.Height = -13
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clBlue
                  TabOrder = 0
                  BiDiMode = bdRightToLeft
                  ParentBiDiMode = False
                  Width = 148
                end
                object edtRecBaixadoTotal: TcxCurrencyEdit
                  Left = 569
                  Top = 27
                  Enabled = False
                  ParentFont = False
                  Properties.DisplayFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clBlue
                  Style.Font.Height = -13
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.TextColor = clBlack
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clBlack
                  TabOrder = 1
                  BiDiMode = bdRightToLeft
                  ParentBiDiMode = False
                  Width = 148
                end
                object edtRecBaixadoCredito: TcxCurrencyEdit
                  Left = 415
                  Top = 27
                  Enabled = False
                  ParentFont = False
                  Properties.DisplayFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clOlive
                  Style.Font.Height = -13
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clOlive
                  TabOrder = 2
                  BiDiMode = bdRightToLeft
                  ParentBiDiMode = False
                  Width = 148
                end
                object edtRecBaixadoJuros: TcxCurrencyEdit
                  Left = 261
                  Top = 27
                  Enabled = False
                  ParentFont = False
                  Properties.DisplayFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clMaroon
                  Style.Font.Height = -13
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clMaroon
                  TabOrder = 3
                  BiDiMode = bdRightToLeft
                  ParentBiDiMode = False
                  Width = 148
                end
              end
              object cxgrdRecBaixados: TcxGrid
                Left = 2
                Top = 63
                Width = 963
                Height = 353
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                ExplicitHeight = 284
                object cxgrdbtblvwRecBx: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  FilterBox.Visible = fvNever
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = DMRepresentada.dsLISTA_REC_BAIXADO
                  DataController.Filter.Options = [fcoCaseInsensitive]
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'REC_ID'
                      Column = cxgrdbclmnGridDBTableView4REC_STATUS
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'FC_VALOR_TOTAL'
                      Column = cxgrdbclmnRecBxFC_VALOR_TOTAL
                    end
                    item
                      Format = ' ,0.00'
                      Kind = skSum
                      FieldName = 'FC_VALOR_PAGO'
                      Column = cxgrdbclmnRecBxFC_VALOR_PAGO
                    end
                    item
                      Format = ',0'
                      Kind = skAverage
                      FieldName = 'FC_DIAS_ATRASO'
                      Column = cxgrdbclmnRecBxFC_DIAS_ATRASO
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'REC_VALOR_JUROS'
                      Column = cxgrdbclmnRecBxREC_VALOR_JUROS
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
                  OptionsView.ExpandButtonsForEmptyDetails = False
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.GroupFooterMultiSummaries = True
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxgrdbclmnGridDBTableView4REC_STATUS: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_STATUS'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Alignment.Horz = taCenter
                    Properties.Items = <
                      item
                        Description = 'BAIXADO'
                        ImageIndex = 2
                        Value = 'BX'
                      end
                      item
                        Description = 'PARCIALMENTE BAIXADO'
                        ImageIndex = 3
                        Value = 'PB'
                      end
                      item
                        Description = 'PAGO NO CART'#195'O'
                        ImageIndex = 7
                        Value = 'PC'
                      end>
                    Properties.ShowDescriptions = False
                    Width = 32
                  end
                  object cxgrdbclmnGridDBTableView4REC_TIPO: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_TIPO'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Alignment.Horz = taCenter
                    Properties.Items = <
                      item
                        Description = 'D'#201'BITO'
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
                  object cxgrdbclmnGridDBTableView4REC_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_ID'
                    Width = 62
                  end
                  object cxgrdbclmnGridDBTableView4REC_DOCUMENTO: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DOCUMENTO'
                    Width = 81
                  end
                  object cxgrdbclmnGridDBTableView4REC_DT_VENCIMENTO: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                    Width = 83
                  end
                  object cxgrdbclmnRecBxFC_DIAS_ATRASO: TcxGridDBColumn
                    DataBinding.FieldName = 'FC_DIAS_ATRASO'
                    Width = 46
                  end
                  object cxgrdbclmnRecBxDATA_ULT_REC: TcxGridDBColumn
                    DataBinding.FieldName = 'DATA_ULT_REC'
                    Width = 75
                  end
                  object cxgrdbtblvwRecBxREC_VALOR: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_VALOR'
                    Styles.Content = cxstylCor3
                    Width = 69
                  end
                  object cxgrdbclmnRecBxREC_VALOR_JUROS: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_VALOR_JUROS'
                    Styles.Content = cxstylCor3
                    Width = 79
                  end
                  object cxgrdbclmnRecBxFC_VALOR_TOTAL: TcxGridDBColumn
                    DataBinding.FieldName = 'FC_VALOR_TOTAL'
                    Styles.Content = cxstylCor3
                    Width = 71
                  end
                  object cxgrdbclmnRecBxFC_VALOR_PAGO: TcxGridDBColumn
                    DataBinding.FieldName = 'FC_VALOR_PAGO'
                    Styles.Content = cxstylCor3
                    Width = 74
                  end
                  object cxgrdbclmnRecBxREC_COBRAR_JUROS: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_COBRAR_JUROS'
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Width = 56
                  end
                end
                object cxgrdbtblvwRecBaixadosDBTableView1: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  Navigator.Buttons.First.Visible = True
                  Navigator.Buttons.PriorPage.Visible = True
                  Navigator.Buttons.Prior.Visible = True
                  Navigator.Buttons.Next.Visible = True
                  Navigator.Buttons.NextPage.Visible = True
                  Navigator.Buttons.Last.Visible = True
                  Navigator.Buttons.Insert.Visible = True
                  Navigator.Buttons.Append.Visible = False
                  Navigator.Buttons.Delete.Visible = True
                  Navigator.Buttons.Edit.Visible = True
                  Navigator.Buttons.Post.Visible = True
                  Navigator.Buttons.Cancel.Visible = True
                  Navigator.Buttons.Refresh.Visible = True
                  Navigator.Buttons.SaveBookmark.Visible = True
                  Navigator.Buttons.GotoBookmark.Visible = True
                  Navigator.Buttons.Filter.Visible = True
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = DMCliente.dsLISTA_REC_ITEM
                  DataController.DetailKeyFieldNames = 'RIT_RECEBIMENTO'
                  DataController.KeyFieldNames = 'RIT_SEQUENCIAL'
                  DataController.MasterKeyFieldNames = 'REC_ID'
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                  OptionsBehavior.FocusCellOnTab = True
                  OptionsBehavior.IncSearch = True
                  OptionsBehavior.FocusCellOnCycle = True
                  OptionsCustomize.ColumnsQuickCustomization = True
                  OptionsData.CancelOnExit = False
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Editing = False
                  OptionsData.Inserting = False
                  OptionsSelection.HideFocusRectOnExit = False
                  OptionsSelection.InvertSelect = False
                  OptionsView.CellAutoHeight = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxgrdbclmnRecBaixadosDBTableView1RIT_ACAO: TcxGridDBColumn
                    DataBinding.FieldName = 'RIT_ACAO'
                    Width = 36
                  end
                  object cxgrdbclmnRecBaixadosDBTableView1RIT_DT_ACAO: TcxGridDBColumn
                    DataBinding.FieldName = 'RIT_DT_ACAO'
                    SortIndex = 0
                    SortOrder = soDescending
                    Width = 75
                  end
                  object cxgrdbclmnRecBaixadosDBTableView1RIT_VALOR: TcxGridDBColumn
                    DataBinding.FieldName = 'RIT_VALOR'
                    Styles.Content = cxstylCor3
                    Width = 73
                  end
                  object cxgrdbclmnRecBaixadosDBTableView1RIT_ESPECIE_MOEDA: TcxGridDBColumn
                    DataBinding.FieldName = 'RIT_ESPECIE_MOEDA'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Items = <
                      item
                        Description = 'INDEFINIDO'
                        ImageIndex = 0
                        Value = 'IN'
                      end
                      item
                        Description = 'DINHEIRO'
                        Value = 'DN'
                      end
                      item
                        Description = 'CHEQUE'
                        Value = 'CH'
                      end
                      item
                        Description = 'BOLETO'
                        Value = 'BL'
                      end
                      item
                        Description = 'CART'#195'O'
                        Value = 'CC'
                      end
                      item
                        Description = 'CR'#201'DITO'
                        Value = 'CR'
                      end
                      item
                        Description = 'RES'#205'DUO'
                        Value = 'RS'
                      end>
                    Width = 98
                  end
                  object cxgrdbclmnRecBaixadosDBTableView1RIT_HISTORICO: TcxGridDBColumn
                    DataBinding.FieldName = 'RIT_HISTORICO'
                    Width = 256
                  end
                  object cxgrdbclmnRecBaixadosDBTableView1RIT_ORIGEM_MOVIMENTO: TcxGridDBColumn
                    DataBinding.FieldName = 'RIT_ORIGEM_MOVIMENTO'
                    Visible = False
                    Width = 79
                  end
                  object cxgrdbclmnRecBaixadosDBTableView1RIT_ORIGEM_NUMERO: TcxGridDBColumn
                    DataBinding.FieldName = 'RIT_ORIGEM_NUMERO'
                    Visible = False
                    Width = 72
                  end
                  object cxgrdbclmnRecBaixadosDBTableView1RIT_USUARIO: TcxGridDBColumn
                    DataBinding.FieldName = 'RIT_USUARIO'
                    Visible = False
                    Width = 50
                  end
                  object cxgrdbclmnRecBaixadosDBTableView1USU_NOME: TcxGridDBColumn
                    DataBinding.FieldName = 'USU_NOME'
                    Width = 129
                  end
                end
                object cxGridLevel4: TcxGridLevel
                  GridView = cxgrdbtblvwRecBx
                  object cxgrdRecBaixadosLevel1: TcxGridLevel
                    GridView = cxgrdbtblvwRecBaixadosDBTableView1
                  end
                end
              end
            end
          end
        end
      end
      object tsAuditoria: TTabSheet
        Caption = 'Auditoria'
        ImageIndex = 1
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 975
          Height = 502
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          ExplicitHeight = 433
          object pnlLegenda: TPanel
            Left = 5
            Top = 441
            Width = 965
            Height = 56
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
            ParentBackground = False
            ParentFont = False
            TabOrder = 0
            ExplicitTop = 372
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 955
              Height = 49
              Align = alClient
              Caption = '| Legenda |'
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
              object img7: TImage
                Left = 475
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000005
                  5E49444154484B8D54694C545714BE4D7F1A6BEB124559ECC832304001710690
                  1191196618A12A830255441150700B5111A996C6D8A676494CEC8F26FEE80F6C
                  D3D6A54D63A2696A6D1B695D4AED0FD3466B9B26CACC9B61DE1B76B79E777ACE
                  9B79F8404CFAE3DC7BEE79E77EDF59EE3BE29010BAE47708E123B94B7A8E6E7F
                  E3C9F70967A39D7592E99D427C47F7FF215B79D42644574459B14F88919ECD5E
                  BC5CB70AF70AF190EC39FC8D0178D7453F1BEDA4CFA0FBF7BECC32616F850DF7
                  0BF12FD9EA75021B835F69A8C2B193EFE1E8C747B0E7350FB6093146DFF2FE07
                  C1EC76216E9FCE588823FBAA70A4DD0BBF555899E411F97805A5F467CFFA0A1C
                  EB7E47558E7742F858073C3A7148BD546E47FA769F9C34125D382AC33E877C7E
                  3F9918838F0E5683BC6325845A5CEAE06E0FF4BA33F97E401C10E2FA371E3B8E
                  9EE882C163ED38F4411B0E1DDD058F3FDC8B174B6D1A0981E54D91C1EC08F87C
                  7CD0E105B9D58DC1162706B63A406971E02FA5E97CD7C7CEB15473E582C386F0
                  5127816FC781B75B413EDC8C63EFEFC48B4E2BEE8994CB6620984165B9757251
                  0CDE6FAFC450AB0B02CD4E941A8B516929811B2E0B9748255F979E6E0C8104CF
                  2E49C587C7DA20F466A32A773540FFC18D30F2D616F5A78A7C6EFC63F25D42BE
                  D3B8A1A7D3E2F041FB6A086C2D05A9A95895B61441B8A518AE14A7704040BE4E
                  2EA3966E343213A5143C936BC6D1A39441E7060C1DA8C5E0FE1A18EEACC5CBA5
                  394C3248E07F9DB1C4E3C02E0F04B73A506A5A8E01066F2EC29E6549484F1509
                  B84CCFD648C0FB2226399B9D8463471AB07FDF3A94F75482D2B69A5E48255EB2
                  A7E1A7D4D0819D6518685A01810602DF6447B9A910AE16256BE00785F01831B5
                  8585D389EA268A32783E2F1587F75781B27B952AEF2C87D0F6325076B821BCA3
                  540D342E077FC33255DA940FA18602E8758C97A5CC80A3614ECE40D713B81CE7
                  ADC938DC56C14F0F03CD25D4C44839A4CD85E8ABCF83D0A63CEC2D4E420A0808
                  CC39054E646199CC4C7B1C91F8BECA8C47A5D50191A8ED206D2C507D755608D4
                  59D5AB852695C0C7C8D735E9EEB83E816D923E8D9EE29D4F4C7350D9568C52FD
                  52F46DB4A16F432E48358BB1BF361BBECD8AE1C60F91FFE267E14C3818747EE7
                  F74E99635069A292D4E7A3AF6E094AB5B928556781B42E13A5AA7450AA33F087
                  6C8DE401DD7B6A763D8B409B2DA752E6A2D268477F9D0D7CEB197C3106ABB351
                  AE790524AF05A5351690569931B4260DBFCF98A7FF8C13669746C00B4BB476DA
                  6CE98E9F8943AD45E0DF60055F4D8E2AADCB06B9360BAE15C4AB671367A242D1
                  4BAFA6A87D1E33F8CA9221546E512F24CD796A764DEE81365BBA1366E140D352
                  F051C452750E523980A2C65F0BE39132BB4FE5089C4B9E8DFD1569D0E736639F
                  C38C771D44E2B1E0F9C40809016BB38B4974026DB674C7BF84038D055C0E90D6
                  66A17F6D3A2AD5997063690283AB74B18C2ECDA797237FFD3265B2D2827D4E22
                  284906DE998433E1974598368D8096E9DCD0CF897D784B3E35301BA4AA0CD55F
                  6981704D065CB3C58ECF16BEC06993C45026C1CF16BC80F2CA34B85792A23209
                  0B91A83F5AE6E9B32B57D0EF7DF534B12AFCFCE875F8BDE92C105E9B813FE72E
                  98305BF4B4A3BB89467DF08BD8173512CE40CF26E84EC54BA973B95C7D82C6EA
                  E84D473286A889814A0BB284A98957A2E0C6D9328980776D769D229270F99372
                  49AE54BCB36C91D60F76DCF63A01DD7226AAB2D7023295A6372F6ECAD9C2A29F
                  0D766D76714F026E33F85D66F5EFE589EAE1E79FE3E00E6BD190D2C1247F142D
                  C4EBD6586EE894B3C57836DA494F2092C173A65978DB6ED2C009EF5D0EC2E8B4
                  9B521AA6BAF693EE36D8C77D8C67A33DAAC7D1DD9B54F23005DC15B10BF11F91
                  934C77AC70338C0000000049454E44AE426082}
                Proportional = True
              end
              object img1: TImage
                Left = 382
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004724944
                  4154484BAD956D489B5714C763DDC6DAAD1FC6BE6DB0D22FDB3E6CEBCAC65E60
                  305A288C313618135A56C6B06CA55B5BC13A371553ADE25BCABA56C42AD619E2
                  2ACE051BC90B9884C4A091BCE02C51AC62A54B89254A62481E929084E7BF73EE
                  D3A8A969BB412FFCD0E7E6DEF3BFF73CE7FC1F158027429B3383EDE4E7772CFC
                  BFD49AA582C079DA09FEBDE8A6FF42992E82F2A128CEDD88A1C99616013970AB
                  43A1C59EA665DB04CE8FC7D03D9344974FC225B7840E57024DF638AAC636F0DD
                  7014C70723383A1041993682AFEE738C444EFD19458D29210236DB32B8389945
                  8B23552870C52B219095B1480FB788791998CB81E68099940CEB7A16DAC534D4
                  CE048ED3A93FBFB6BEC931ED3A2A4637D03691C6D0620E9E3804973D892D01FB
                  5A5604E780DB61118605F977C61DCFA1672E85C64949D0359B8479350B7F72EB
                  704C0B1D8686226008668A0A3CC876B165222FCAF3B39491BF5374FA842CA8B5
                  D035F202BD748A62023769136FCC6FE653F2DC12E18FC5E08EAE618E0E3A4BB1
                  98E9480ED65585337F45B7049A1D0911201FC47B3F8FD3316283D2426B272332
                  BC11C0150EE313FD977841F3229E6DD98DF7063F8661C58BD30E35C683518C2C
                  405020C095E2B827638A82B8D66438C3B278B68714AC7765D882802F9CC5C181
                  0FA13AA782AA9AA853D8DDBA07FBBB5F85ED761ABD9E9CA04080D1DDCC882096
                  1519E6DB324CCB328C4B32C616658C2E90F00A50E9D04055A3C2BBDA0FF08DA5
                  1CAF74ED4389BA4488BCD67300C6F91C3AA83C991D021AA784B15B32F4F4C646
                  02390CCF6E717D06189B4FE1A52BFB7162FC7BDE2886DADDB4798B37FADEC7A0
                  5F46BD4912D0107137057E198B43EBA37A27FA3D59F47932E8716770752A8DAB
                  6E4033E9C3D7E672DE2846FFBC0ECFB7ED456943A91078FBDA6174B964D1D90C
                  8D4201BED2456712BF4DA4F0AB33058D2389767B12AD3609CDD6143ADD414492
                  C25FC4084B514CAD7A29AD4EE8970DD005A6516F4EE0F44874333DCCA600536B
                  8AA3C19280DA1C471DFDCFB7AA36C450A99748E82E0E0D1DC1E1E123F86CF40B
                  7C6B398960E21E6D534697DF802A43083F92753C54A0421F4525B53DFFE585A7
                  C883D806D8573AFD019436EEA25C52CEE945FF603F838C4CCD42A366AA1E077A
                  3F85DA9479B4005F8F179CBC1E41B57103FD8124B8CB6F50055D9EF1E0E9A667
                  94B26CD983912503C2C975118C85AB267AD06891C5F32305F8D46C7EEE3895E6
                  0655D0520ADD3EA0CE398E5D0D4A49969C2FA1A04FE1B9F6BDA21FDE1A780777
                  72590CCC650A823305024CDE36D845CDA10C061752E8A332ADB00EE2F59E8378
                  B3EF23A534294D9CAE973BF7C1180AE00EED19260F79AC00BB25BB221B962994
                  856E214DDF08F27AD72C3A2682B844FD52A657E3D01F4771C27201C67FC2C262
                  BC6431176CF1C70B70CED91D951B2802ECEDFC11F9C920E1AC3E46250CFCEE07
                  F4745523753FAF6B9D48EC08CE143CE4E12F1B0B312CC0EFA4D1C60D44154655
                  C556CC7EAF99A21E71C445E5150BCEEC98C8C3D5F4B33106FE94D65962A82643
                  E4D37320167958C007293AF9E480EA5F0FFE04BC0B9E32850000000049454E44
                  AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img2: TImage
                Left = 199
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000001874944
                  4154484B63F8FFFF3F4D3156416A62AC82D8307B0CF37F648C2E8F0B631544C7
                  50035100B196601544C7300B0A6E39FC2FBEEBF8BFFCA1336D2CC8BF69FF3FFB
                  862DED2C48BF6CF53FE1821918D3C482983326FFC34E1A80314D2C083EA6FBDF
                  F7901618936501481336CC1A0BB1C063AFC67FC75D2A600C12C3A616844166C1
                  308AE18480DD56A5FFE61BE4FE1BAE91828A6007C8966058907DDDE67FD279F3
                  FF51A78CFF071DD5FDEF7D40EBBFF32ED5FF365B15FF9BAE97F9AFBF4AE2BFC6
                  12D1FF4A0B04FFCBCEE1FF2F319DE7BFD0248EFF7C7D6CFF797B58FFF3F6B1E2
                  B720E5B2C5FFA83340C38F030D3FA8F9DF65AFEA7FEB6D0AFF8DD7C8FCD7592E
                  F15F6DB1C87F857902FFA5E7F0FE179BCEF55F7012FB7FDE7EA0C148982C0BB4
                  978BFD575928FC5F6E2EC4D5245B00C220096C1816C9B273F9FE8BCFE0066392
                  23191F865920360DE2621046370817C62A888E6116F04F0046249660C087B10A
                  A263D6182620F51F9C42686201CBA805C4609081C8185D1E17C62A484D8C5590
                  7AF83F030027A00FF2BDC595610000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img3: TImage
                Left = 290
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004614944
                  4154484BAD926B4C93571CC65F371797CD99ED83CBE2967D58B20FCB966D9971
                  B86C9F5C9625CB800D95A1388DE0C6B88E4BC18ECAB55C5AB90E689902AE500C
                  43E4520908589C290A58B002A21605A6146A814AB9B4B4E5B267E7BC2F360255
                  59C2499E2F27E7FC7EFFF3BC2F03605DD3B9F35D34BCB9C5B1C32496DEC1FF4D
                  54422D92131B086139FCDAE7EF61F17830C676BF8FB35B5F607799CCCA41FC4B
                  8FAE71F5DD1D65056957A69649AE176EC035976DB0057C05EDD76F43B5FD459C
                  DEF21C27B0CD2DD2836B5A5DBD23AC20BDC584A0A619FC742417FDE50C2C2A06
                  4D5F6EC4F017AFA1FDD3CD507DB209675F7F7EED820572C44E9EDAD1CD09322E
                  9B7058D2061FDF74E86BC9233A19F4CB19283EDE00C55B1B59F8498601935171
                  0736FBC212C6F99A2770B37D1133F340AB46C70AC27E57422028834CD685E6BC
                  ADAC80C6D8C849289C2C86492FBB0DEB53040B646A0A375916304ED23D3001BF
                  5F0B59B852694255D510C2FD43D05DBC09262527E83EC5C16998E3F29E270A68
                  2D16529F697601A3D3F3D099E65051A75E824FB2F0E2E25EE4E6B6C1DFFF0F84
                  FA1E40988F3BBDCAC26918B14CE3544027B790D2E9E42C7C9283D3CEEBEA1EA0
                  BA5AE7802727372234B4186E6E51F4AA034EC3880AD5B0DA48B98F2D077CC5E4
                  1CDCE01CEE1E49AF2E83D33029275A9709D85A087C92C0C7A6E7304C26576B0D
                  2CBCBE7E143535C32829B90589E42A52532F202CAC04DF79F0E1EE1942AFAF16
                  244B550E81B3C9293C2030EF89705ACBBEE0787CBF2F8222560B843917590161
                  63768EEB9C4E4E3BBF3B6675C0158A11C8E5B71DF0F070395CDD22F143800007
                  7829F03C748C109C0812339B609E9D838D8CFF782D03463BB252FC2114D6AC82
                  F378651C3CF018BC2392E01B9F87C381E984E744109F568F89691BA66C8BDCE4
                  263B0BBF396206CFFB0D4445C9515AAA8554AA8648A4C4D1A315D8B337165E41
                  B138C817E3E7949308955623885F44784E04B1A2733098AC30926A8649E7147E
                  EBC12C8A8A3250C07B197181DF90FFFE0C0BE7F339F8FEE038F8C4642128A314
                  7CD905086B34881456109E13418CB0123AA3057AF251071F12B8C18ACEFB93F8
                  C5EB4328925E4265C22B10057E84FDAEBBE0E1E68D1F4393E027942242528998
                  B216881AB5C856E9109DAA203C270241FC190C8C5A70CF348FBE713BBA746614
                  2B2EC27FEF3BA84EDC8CCC805711ECB90DBE47F6C02F361B21693244179D87B0
                  AA03E9CDFDC869334072750C02712DE1391144C79543AB37B3F01EBD15AD8326
                  B87B78C265C70E7CBBEB031C3AE88A30710178D9A5882E3887C4BF5A20AEEF45
                  966A88054B3B1EB279AAA04737831B061B3A86CCB8D467C4672E3BE1B6DB0B82
                  1C39124E29907C5A0971753B32CEF722934E7D450F897A9C05E7774E3C5BA0B9
                  370D0D99BEEDBE19CDDA0954750E41F6F74DE4375C87B4F106F22FF523FFB20E
                  92A53A1E811FE59982F6C169A87556A8FEB1A0A96F0A8A5E23CA3506C8D57AFC
                  A936A0B0631C27086425784D82DF884098403EDA3A64259C66D5C6FA06CC7F95
                  B7F1D04CBC4B7A0000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object lbl1: TLabel
                Left = 183
                Top = 33
                Width = 51
                Height = 13
                Caption = 'INCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 269
                Top = 33
                Width = 60
                Height = 13
                Caption = 'ALTERA'#199#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 365
                Top = 33
                Width = 52
                Height = 13
                Caption = 'EXCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 444
                Top = 33
                Width = 81
                Height = 13
                Caption = 'CANCELAMENTO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
            end
          end
          object cxgrdCadastro: TcxGrid
            Left = 5
            Top = 5
            Width = 965
            Height = 436
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitHeight = 367
            object cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'AUD_SEQUENCIA'
                  Column = cxgrdbclmnCadastroDBTableView1AUD_ACAO
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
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
              object cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_ACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMAuditoria.ilAuditoria
                Properties.Items = <
                  item
                    Description = 'INCLUS'#195'O'
                    ImageIndex = 0
                    Value = 'I'
                  end
                  item
                    Description = 'ALTERA'#199#195'O'
                    ImageIndex = 1
                    Value = 'A'
                  end
                  item
                    Description = 'EXCLUS'#195'O'
                    ImageIndex = 2
                    Value = 'E'
                  end
                  item
                    Description = 'CANCELAMENTO'
                    ImageIndex = 3
                    Value = 'C'
                  end>
                Properties.ShowDescriptions = False
                Width = 45
              end
              object cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_DT_LANCAMENTO'
                Width = 149
              end
              object cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_USUARIO'
                Width = 82
              end
              object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 320
              end
            end
            object cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO_ITEM
              DataController.DetailKeyFieldNames = 'AUDI_AUDITORIA'
              DataController.KeyFieldNames = 'AUDI_AUDITORIA'
              DataController.MasterKeyFieldNames = 'AUD_SEQUENCIA'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              Styles.Content = cxstylCor2
              Styles.ContentEven = cxstylCor1
              object cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_CAMPO_DESC'
                Width = 200
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_ANTIGO'
                Width = 235
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_NOVO'
                Width = 235
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdbtblvwCadastroDBTableView1
              object cxgrdlvlCadastroLevel2: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView2
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 288
    Top = 536
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 72
    Top = 560
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 184
    Top = 544
    PixelsPerInch = 96
  end
  object ilFinanceiro: TImageList
    ColorDepth = cd32Bit
    Left = 320
    Top = 293
    Bitmap = {
      494C01010F001800040010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000004000000001002000000000000040
      0000000000000000000000000000000000000000F3F30000FEFE0000FEFE0000
      FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000
      FEFE0000FEFE0000FEFE0000FEFE0000F3F33000C2F33200CBFE3200CBFE3200
      CBFE3200CBFE3200CBFE3200CBFE3200CBFE3200CBFE3200CBFE3200CBFE3200
      CBFE3200CBFE3200CBFE3200CBFE3000C2F3000000F3000000FE000000FE0000
      00FE000000FE000000FE000000FE000000FE000000FE000000FE000000FE0000
      00FE000000FE000000FE000000FE000000F30000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FEFE3200CBFE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000003200CBFE000000FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FEFE3200CBFE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000003200CBFE000000FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FEFE3200CBFE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000003200CBFE000000FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000000000000
      00000000C0C00000B0B000003030000000000000000000008080000080800000
      80800000808000000000000000000000FEFE3200CBFE00000000000000000000
      00002500C0C02300B0B00900303000000000060020201A0080801A0080801A00
      80801A0080800D004040000000003200CBFE000000FE00000000000000000000
      000000000070000000C0000000B0000000300000000000000000000000600000
      0080000000400000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000000000000
      80800000B0B00000F0F00000F0F00000101000000000000080800000A0A00000
      FFFF0000808000000000000000000000FEFE3200CBFE00000000000000001A00
      80802300B0B02F00F0F02F00F0F003001010060020203200FFFF2C00E0E02500
      C0C02500C0C012006060000000003200CBFE000000FE00000000000000000000
      0000000000FF000000B0000000F0000000F00000001000000000000000600000
      00FF000000400000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000000000000
      F0F000000000000060600000FFFF000060600000000000000000000040400000
      FFFF0000000000000000000000000000FEFE3200CBFE00000000000000002F00
      F0F000000000120060603200FFFF12006060000000002C00E0E02C00E0E00300
      10100000000000000000000000003200CBFE000000FE00000000000000000000
      0000000000E00000000000000060000000FF0000006000000000000000000000
      00FF000000000000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000030300000
      FFFF000000000000101000004040000010100000000000000000000040400000
      FFFF0000000000000000000000000000FEFE3200CBFE00000000090030303200
      FFFF00000000030010100D0040400300101000000000090030303200FFFF2C00
      E0E00000000000000000000000003200CBFE000000FE00000000000000000000
      0030000000900000000000000010000000400000001000000000000000000000
      00FF000000000000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000040400000
      FFFF000000000000000000000000000000000000000000000000000040400000
      FFFF0000000000000000000000000000FEFE3200CBFE000000000D0040403200
      FFFF000000000000000000000000000000000000000000000000090030302F00
      F0F01200606000000000000000003200CBFE000000FE00000000000000000000
      0040000000800000000000000000000000000000000000000000000000000000
      00FF000000000000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000040400000
      FFFF000000000000000000000000000000000000000000000000000040400000
      FFFF0000000000000000000000000000FEFE3200CBFE000000000D0040403200
      FFFF000000000000000000000000000000000000000000000000000000000600
      20203200FFFF06002020000000003200CBFE000000FE00000000000000000000
      0040000000800000000000000000000000000000000000000000000000000000
      00FF000000000000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000000000000
      FFFF000000000000202000008080000040400000000000000000000040400000
      FFFF0000000000000000000000000000FEFE3200CBFE00000000000000003200
      FFFF00000000060020201A0080800D0040400000000012006060060020200000
      00003200FFFF1A008080000000003200CBFE000000FE00000000000000000000
      0000000000B00000000000000020000000800000004000000000000000000000
      00FF000000000000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000000000000
      B0B0000030300000B0B00000FFFF000030300000101000004040000070700000
      FFFF0000000000000000000000000000FEFE3200CBFE00000000000000002300
      B0B0090030302300B0B03200FFFF09003030090030303200FFFF1F00A0A00300
      10103200FFFF12006060000000003200CBFE000000FE00000000000000000000
      0000000000FF00000030000000B0000000FF0000003000000000000000000000
      00FF000000000000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000000000000
      0000000040400000202000000000000000000000000000000000000000000000
      00000000000000000000000000000000FEFE3200CBFE00000000000000000000
      00000D0040400600202000000000000000000000000000000000030010100D00
      40400000000000000000000000003200CBFE000000FE00000000000000000000
      0000000000000000004000000020000000000000000000000000000000000000
      0000000000000000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FEFE3200CBFE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000003200CBFE000000FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FEFE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FEFE3200CBFE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000003200CBFE000000FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000FE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000F3F30000FEFE0000FEFE0000
      FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000
      FEFE0000FEFE0000FEFE0000FEFE0000F3F33000C2F33200CBFE3200CBFE3200
      CBFE3200CBFE3200CBFE3200CBFE3200CBFE3200CBFE3200CBFE3200CBFE3200
      CBFE3200CBFE3200CBFE3200CBFE3000C2F3000000F3000000FE000000FE0000
      00FE000000FE000000FE000000FE000000FE000000FE000000FE000000FE0000
      00FE000000FE000000FE000000FE000000F30000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000010101060101010D0101010D00000006000000000000
      000000000000000000000000000000000000F30000F3FE0000FEFE0000FEFE00
      00FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000FEFE00
      00FEFE0000FEFE0000FEFE0000FEF30000F39E0B0BFF990000FF990000FF9900
      00FF990000FF990000FF990000FF990000FF990000FF990000FF990000FF9900
      00FF990000FF990000FF990000FF9E0B0BFF006000F3006500FE006500FE0065
      00FE006500FE006500FE006500FE006500FE006500FE006500FE006500FE0065
      00FE006500FE006500FE006500FE006000F30000000000000000000000000000
      0000060606171515155C27272793363636AF3B3B3BAF313131931919195C0202
      021700000000000000000000000000000000FE0000FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FE0000FE990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF006500FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000006500FE0000000000000000000000000F0F
      0F38363636C04A4A4AFF535353FF656565FF777777FF878787FF7B7B7BFF4242
      42C00A0A0A38000000000000000000000000FE0000FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FE0000FE990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF006500FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000006500FE00000000000000000E0E0E354545
      45E9494949FF494949FF545454FF656565FF767676FF888888FF8F8F8FFF7777
      77FF4E4E4EE90C0C0C350000000000000000FE0000FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FE0000FE990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF006500FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000006500FE00000000060606173E3E3EDA4A4A
      4AFF4A4A4AFF494949FF505050FF5F5F5FFF6F6F6FFF757575FF757575FF7979
      79FF686868FF4A4A4ADA0606061700000000FE0000FE00000000000000003000
      0030C00000C08000008000000000000000002000002080000080800000808000
      0080000000000000000000000000FE0000FE990000FFFFFFFFFFFFFFFFFFBF5E
      5EFF990000FF990000FF990000FFCC7E7EFFFFFFFFFFCC7E7EFF990000FFE5BF
      BFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF006500FE00000000000000000012
      0030004C00C00033008000000000000000000000000000330080002500600000
      0000001F005000330080000D0020006500FE0000000020202069535353FF5757
      57FF555555FF575757FF575757FF5F5F5FFF6A6A6AFF707070FF737373FF7272
      72FF6B6B6BFF636363FF2727276900000000FE0000FE0000000010000010F000
      00F0B00000B0FF0000FF800000800000000040000040FF0000FFE00000E0D000
      00D0D00000D01000001000000000FE0000FE990000FFFFFFFFFFDFAFAFFF9900
      00FFF9EFEFFFE5BFBFFFAC2E2EFF990000FFE5BFBFFFCC7E7EFF990000FFE5BF
      BFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF006500FE0000000000060010005F
      00F0004500B0006500FF003300800000000000000000006500FF004C00C00000
      0000005F00F0005900E000060010006500FE0404040E434343B76A6A6AFF6E6E
      6EFF636363FF646464FF666666FF696969FF6D6D6DFF707070FF707070FF7171
      71FF6F6F6FFF717171FF515151B70505050EFE0000FE0000000070000070FF00
      00FF00000000E00000E0E00000E00000000040000040FF0000FF800000800000
      0000FF0000FFA00000A000000000FE0000FE990000FFFFFFFFFFCC7E7EFF9900
      00FFFFFFFFFFFFFFFFFFF9EFEFFFE5BFBFFFFFFFFFFFCC7E7EFF990000FFE5BF
      BFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF006500FE00000000002C00700065
      00FF00000000005900E0005900E00000000000000000006500FF004C00C00000
      0000006500FF0025006000000000006500FE0909091A5F5F5FDE848484FF8B8B
      8BFF6E6E6EFF6E6E6EFF818181FF8D8D8DFF8F8F8FFF8F8F8FFF858585FF7878
      78FF7B7B7BFF7E7E7EFF6F6F6FDE0D0D0D1AFE0000FE00000000B00000B0FF00
      00FF0000000030000030300000300000000040000040FF0000FF800000800000
      0000E00000E0E00000E000000000FE0000FE990000FFFFFFFFFFCC7E7EFF9900
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCC7E7EFF990000FFAC2E
      2EFFD28F8FFFF9EFEFFFFFFFFFFF990000FF006500FE00000000004500B00065
      00FF0000000000120030001200300000000000000000006500FF004C00C0000D
      0020005200D00000000000000000006500FE0F0F0F206F6F6FE4888888FF8282
      82FF7E7E7EFF8B8B8BFF9E9E9EFFAFAFAFFFB4B4B4FFB1B1B1FFA3A3A3FF9191
      91FF898989FF8E8E8EFF818181E412121220FE0000FE00000000C00000C0FF00
      00FF0000000000000000000000000000000040000040FF0000FF800000800000
      0000C00000C0FF0000FF00000000FE0000FE990000FFFFFFFFFFE5BFBFFF9900
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCC7E7EFF990000FFAC2E
      2EFF990000FFAC2E2EFFF9EFEFFF990000FF006500FE00000000004C00C00065
      00FF0000000000000000000000000000000000000000006500FF005F00F00059
      00E0003F00A00006001000000000006500FE0D0D0D17737373D4858585FF9292
      92FFBDBDBDFFC3C3C3FFB9B9B9FFC7C7C7FFD2D2D2FFCBCBCBFFB9B9B9FFA7A7
      A7FF9D9D9DFF9D9D9DFF848484D40F0F0F17FE0000FE00000000C00000C0FF00
      00FF0000000000000000000000000000000040000040FF0000FF800000800000
      0000C00000C0FF0000FF00000000FE0000FE990000FFFFFFFFFFFFFFFFFFA51E
      1EFFECCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCC7E7EFF990000FFDFAF
      AFFFBF5E5EFF990000FFD28F8FFF990000FF006500FE00000000004C00C00065
      00FF0000000000000000000000000000000000000000006500FF005200D0001A
      0040006500FF004500B000000000006500FE040404075C5C5C9CA1A1A1FFCFCF
      CFFFE1E1E1FFE8E8E8FFE7E7E7FFE5E5E5FFEAEAEAFFDEDEDEFFCDCDCDFFBFBF
      BFFFB4B4B4FFAEAEAEFF6A6A6A9C05050507FE0000FE0000000080000080FF00
      00FF0000000060000060800000800000000040000040FF0000FF800000800000
      0000FF0000FFC00000C000000000FE0000FE990000FFFFFFFFFFFFFFFFFFDFAF
      AFFFAC2E2EFFF9EFEFFFF9EFEFFFCC7E7EFFECCFCFFFCC7E7EFF990000FFCC7E
      7EFFDFAFAFFF990000FFCC7E7EFF990000FF006500FE00000000003300800065
      00FF0000000000250060003300800000000000000000006500FF004C00C00000
      0000004C00C0006500FF00000000006500FE000000002D2D2D47B0B0B0FFDCDC
      DCFFF1F1F1FFF3F3F3FFF9F9F9FFF6F6F6FFF1F1F1FFEAEAEAFFDCDCDCFFCFCF
      CFFFC0C0C0FFBBBBBBFF3434344700000000FE0000FE0000000030000030FF00
      00FF30000030FF0000FFB00000B00000000040000040FF0000FFA00000A06000
      0060FF0000FF5000005000000000FE0000FE990000FFFFFFFFFFFFFFFFFFFFFF
      FFFF990000FFA51E1EFFB94E4EFF990000FFCC7E7EFFCC7E7EFF990000FFB23E
      3EFF990000FF990000FFECCFCFFF990000FF006500FE00000000001200300065
      00FF00120030006500FF004500B00000000000000000006500FF005200D0001A
      0040006500FF004C00C000000000006500FE0000000005050506717171A3C1C1
      C1FFF1F1F1FFFFFFFFFFFEFEFEFFF4F4F4FFEFEFEFFFE9E9E9FFDEDEDEFFD1D1
      D1FFCACACAFF818181A30505050600000000FE0000FE00000000000000000000
      0000400000400000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FE0000FE990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFE5BFBFFFF9EFEFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF006500FE00000000000000000000
      0000001A00400000000000000000000000000000000000000000000000000000
      0000000000000000000000000000006500FE00000000000000000B0B0B0F7F7F
      7FAAD1D1D1FFEAEAEAFFF6F6F6FFF4F4F4FFEEEEEEFFE8E8E8FFDFDFDFFFD9D9
      D9FF8F8F8FAA0E0E0E0F0000000000000000FE0000FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FE0000FE990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF006500FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000006500FE0000000000000000000000000909
      090B4C4C4C61A9A9A9C7DCDCDCF7E8E8E8FFE7E7E7FFDEDEDEF7B1B1B1C75656
      56610A0A0A0B000000000000000000000000FE0000FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FE0000FE990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF006500FE00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000006500FE0000000000000000000000000000
      0000000000000D0D0D0F414141497070707E7171717E424242490E0E0E0F0000
      000000000000000000000000000000000000F30000F3FE0000FEFE0000FEFE00
      00FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000FEFE0000FEFE00
      00FEFE0000FEFE0000FEFE0000FEF30000F39E0B0BFF990000FF990000FF9900
      00FF990000FF990000FF990000FF990000FF990000FF990000FF990000FF9900
      00FF990000FF990000FF990000FF9E0B0BFF006000F3006500FE006500FE0065
      00FE006500FE006500FE006500FE006500FE006500FE006500FE006500FE0065
      00FE006500FE006500FE006500FE006000F3FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF3D3D3DFF3D3D3DFF3D3D3DFF3D3D3DFF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF3D3D3DFF3D3D3DFF3D3D3DFF3D3D3DFF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF3D3D3DFF3D3D3DFF3D3D3DFF3D3D3DFF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000303
      03040000000000000000141414161D1D1D221515151700000000000000000505
      050601010102000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000010101020505
      050640404157555D79AA495BA1D3415CB3E15666A4D45B627AAB414143590A0A
      0A0B06060607000000000000000000000000FFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFF00000000000000000909090A5560
      7EAC0031DDFF0031DFFF1845E1FF335CE4FF4C6FE9FF5476EBFF365EE5FF5861
      7EAC0909090A000000000000000000000000FFFFFFFFE2E2E2FF767676FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF767676FFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF767676FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF767676FFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF767676FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF767676FFE2E2E2FFFFFFFFFF00000000020202034E5D93C2002E
      DCFF002DDCFF0031DCFF1542DFFF2A53E2FF3B61E4FF3F64E4FF3C61E5FF1F4B
      E1FF4F5D93C2020202030000000000000000B9B9B9FF9C9C9CFFE0A765FFD78A
      35FFD78A35FFD78A35FFE7BA8EFFFFFFFFFFFFFFFFFFE0A765FFD78A35FFD78A
      35FFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFFFFF
      FFFF5555FDFFFFFFFFFFFFFFFFFF3535FDFF3535FDFFCECEFDFF7575FDFF3535
      FDFFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFBED8
      E3FF358AB0FF4593B7FF9EC3D7FFFFFFFFFFFFFFFFFF9EC3D7FF358AB0FF65A7
      C3FF358AB0FF358AB0FF618A9AFFB9B9B9FF0000000050535B7D002EDCFF0030
      DCFF0030DDFF0030DDFF083ADFFF1B4AE2FF2553E4FF2655E4FF2453E4FF184A
      E4FF033BE1FF50535B7D00000000000000008D8D8DFFBDBDBDFFD78A35FFCC5D
      00FFCC5D00FFCC5D00FFCC5D00FFD38025FFFFFFFFFFD78A35FFCC5D00FFCC5D
      00FFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFFFFFFFFFFFFFF
      FFFF0000FFFF3535FDFFFFFFFFFF0000FFFF0000FFFFAEAEFDFF0505FDFF0000
      FFFFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFF9EC3D7FF005D
      99FF005D99FF005D99FF005D99FF559DBDFFFFFFFFFF75B1CAFF005D99FF358A
      B0FF005D99FF005D99FFA5B1B7FF8D8D8DFF1C1C1C202852C3E90140E5FF003D
      E6FF003EE6FF003FE7FF0040E8FF0548EAFF0E50EBFF0E50EBFF0E51ECFF034A
      ECFF0045ECFF295BC9E91C1C1C2000000000424242FFFFFFFFFFD78A35FFCC5D
      00FFD78A35FFCC5D00FFCC5D00FFCC5D00FFE7BA8EFFD78A35FFCC5D00FFCC5D
      00FFF0D8BEFFFFFFFFFFFFFFFFFF424242FF424242FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF4545FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF424242FF424242FFFFFFFFFF05649DFF005D
      99FF65A7C3FF2580AAFF005D99FF005D99FFCEE0EAFF75B1CAFF005D99FF358A
      B0FF005D99FF4593B7FFFFFFFFFF424242FF555B688D004FF0FF276BF4FF0454
      F2FF004EF2FF004FF3FF0050F3FF0051F4FF0053F5FF0052F5FF0054F6FF0055
      F7FF0056F7FF0058F8FF555C698D000000003D3D3DFFFFFFFFFFD78A35FFCC5D
      00FFFFFFFFFFF0D8BEFFCC5D00FFCC5D00FFD78A35FFD78A35FFCC5D00FFCC5D
      00FFCC5D00FFD38025FFFFFFFFFF3D3D3DFF3D3D3DFFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF3535FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF3D3D3DFF3D3D3DFFBED8E3FF005D99FF005D
      99FFFFFFFFFFFFFFFFFF005D99FF005D99FF75B1CAFF75B1CAFF005D99FF358A
      B0FF005D99FF559DBDFFFFFFFFFF3D3D3DFF4771B4D50F68FBFF5799FDFF1D72
      FDFF005AFCFF0364FDFF1B74FEFF2078FEFF2079FEFF1372FFFF0066FEFF0067
      FFFF0068FFFF0069FFFF4B7AB7D5000000003D3D3DFFFFFFFFFFD78A35FFCC5D
      00FFFFFFFFFFFFFFFFFFCC5D00FFCC5D00FFD78A35FFD78A35FFCC5D00FFCC5D
      00FFCC5D00FFCC5D00FFE7BA8EFF3D3D3DFF3D3D3DFFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF5555FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF3D3D3DFF3D3D3DFFBED8E3FF005D99FF005D
      99FFFFFFFFFFFFFFFFFF358AB0FF75B1CAFFBED8E3FF75B1CAFF005D99FF358A
      B0FF005D99FF005D99FFCEE0EAFF3D3D3DFF3178D3E71380FFFF238AFFFF0070
      FFFF0477FFFF208BFFFF46A0FFFF51A7FFFF4FA7FFFF3C9EFFFF178BFFFF007A
      FFFF0080FFFF0081FFFF3687D3E700000000424242FFFFFFFFFFD78A35FFCC5D
      00FFF0D8BEFFDA9345FFCC5D00FFCC5D00FFDD9D55FFD78A35FFCC5D00FFCC5D
      00FFCC5D00FFCC5D00FFE3B175FF424242FF424242FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF5555FDFF0505FDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF424242FF424242FFFFFFFFFF05649DFF005D
      99FF65A7C3FF2580AAFF005D99FF005D99FFBED8E3FF75B1CAFF005D99FF156E
      A3FF005D99FF005D99FFBED8E3FF424242FF557B9CC00085FFFF0080FFFF44AA
      FFFF92CEFFFF54B3FFFF61BBFFFF82C8FFFF7BC8FFFF58B9FFFF2BA6FFFF0195
      FFFF0093FFFF0094FFFF55809CC0000000008D8D8DFFBDBDBDFFD78A35FFCC5D
      00FFCC5D00FFCC5D00FFCC5D00FFCD6405FFF7EBDEFFE3B175FFCC5D00FFCC5D
      00FFCC5D00FFCC5D00FFBFA78DFF8D8D8DFF8D8D8DFFBDBDBDFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFF9EC3D7FF005D
      99FF005D99FF005D99FF005D99FF559DBDFFFFFFFFFF75B1CAFF005D99FF005D
      99FF005D99FF05649DFFB1B7BAFF8D8D8DFF46494B630097FDFE52BCFFFFB8E5
      FFFFC3EAFFFFCBECFFFFB3E4FFFFB9E6FFFFA6DFFFFF72CEFFFF4DC2FFFF24B5
      FFFF02A9FFFF01A8FDFE46494B6300000000B9B9B9FF9C9C9CFFD78A35FFCC5D
      00FFCC5D00FFCD6405FFDA9345FFF3E0CEFFFFFFFFFFFFFFFFFFE3B175FFCD64
      05FFD06E15FFEAC39EFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFFFFF
      FFFF3535FDFF3535FDFFFFFFFFFF3535FDFF3535FDFF3535FDFF3535FDFF8E8E
      FDFFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFCEE0
      EAFF358AB0FF4593B7FF9EC3D7FFFFFFFFFFFFFFFFFF9EC3D7FF358AB0FF358A
      B0FF559DBDFFCEE0EAFF9C9C9CFFB9B9B9FF06060607418AACCD5FD0FFFFD9F3
      FFFFD9F4FFFFE2F7FFFFE5F9FFFFDDF7FFFFCBF1FFFFA7E8FFFF72DAFFFF33CA
      FFFF01BDFFFF4592ACCD0606060700000000FFFFFFFFE2E2E2FF767676FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF767676FFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF767676FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF767676FFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF767676FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF767676FFE2E2E2FFFFFFFFFF000000003637384600C5FFFFA4EB
      FFFFFFFFFFFFF7FDFFFFE1F9FFFFCEF5FFFFBAF1FFFF9AEBFFFF6AE2FFFF1FD6
      FFFF00D1FFFF363637450000000000000000FFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFF00000000000000004E57597706DA
      FFFF8AF0FFFFECFDFFFFE8FBFFFFCCF7FFFFAFF4FFFF7BEFFFFF2AE7FFFF01E3
      FFFF4E575977000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000003B3C
      3D4E41A0ABCC21E7F7FB40F4FFFF45F6FFFF2CF5FFFF14EAF7FB44A4ABCC3B3D
      3D4E00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF3D3D3DFF3D3D3DFF3D3D3DFF3D3D3DFF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF3D3D3DFF3D3D3DFF3D3D3DFF3D3D3DFF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF3D3D3DFF3D3D3DFF3D3D3DFF3D3D3DFF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      000002020203484F4F6A4E9A9CC02CCDCDE44F9C9CC0494F4F6A020202030000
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
      2800000040000000400000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF000000000000000000000000007FFE0000
      000000007FFE0000000000007FFE00000000000070C600000000000070460000
      00000000746E000000000000646E00000000000067EE00000000000067EE0000
      00000000746E000000000000706E00000000000079FE0000000000007FFE0000
      000000007FFE00000000000000000000FC3F000000000000F00F000000000000
      E007000000000000C00300000000000080010000000000008001000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000080010000000000008001000000000000C003000000000000
      E007000000000000F81F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EC1F000000000000F00700000000
      0000E003000000000000C0010000000000008001000000000000800000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000008000000000000000C001000000000000C00300000000
      0000E007000000000000F80F0000000000000000000000000000000000000000
      000000000000}
  end
  object ilImagem: TImageList
    ColorDepth = cd32Bit
    Left = 528
    Top = 285
    Bitmap = {
      494C010108002000040010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000003000000001002000000000000030
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000993232FF996565FFCCCC
      CCFFCCCCCCFFC0C0C0FF996565FF993232FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000003299FF003299FF003299FF003299FF003299FF003299FF0032
      99FF003299FF003299FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000065
      99FF006599FF006599FF006599FF0000000000000000C16866FFD06464FFC45B
      5BFFA27373FFD5CCCCFFD1C0BFFFF6F0EDFFF6F1EFFFE3E7E6FFE3E7E6FF932A
      29FF9A3636FFBF5E5FFF97423EFF00000000CC6565FFCC6565FF996565FF9965
      65FFD7D7D7FFF8F8F8FFCC6565FFCC6565FFCC6565FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000032
      99FF32CCFFFF00CCFFFF0099FFFF0099CCFF0099CCFF0099CCFF0099CCFF0099
      CCFF0099FFFF0099FFFF0099FFFF000000000000000000000000000000000000
      00000000000000000000000000000000000000000000006599FF65FFFFFF00CC
      FFFF32CCFFFF65CCFFFF3299CCFF006599FF00000000C46B69FFD06464FFCA5F
      60FFA25556FF922829FF922829FFF7EDEAFFFFFFFDFFF3F8F6FFF3F8F6FF9226
      26FF9A3535FFC46262FF97423EFF00000000CC6565FFCC6565FF996565FF9932
      32FFB2B2B2FFFFFFFFFFCC6565FFCC6565FFCC6565FF00000000000000000000
      00000000000000000000000000000000000000000000000000000000000032CC
      CCFF32FFFFFF006599FF003265FF003265FF003265FF003265FF003265FF0032
      65FF003265FF0099FFFF0099FFFF003299FF0000000000000000000000000000
      00000000000000000000000000000000000000000000006599FF65FFFFFF00CC
      FFFF32CCFFFF65CCFFFF3299CCFF006599FF00000000C36A68FFD06464FFC75D
      5DFFA55A5AFF922829FF922829FFDACECDFFF0EFEDFFFFFFFFFFFDFFFFFF9226
      26FF9A3535FFC36161FF97423EFF00000000CC6565FFCC6565FFCC6565FFCC65
      65FFCC6565FFCC6565FFCC6565FF008000FF008000FF009900FF009900FF0080
      00FF00000000000000000000000000000000993200FFF1F1F1FFF1F1F1FF65FF
      FFFF65FFFFFFC0C0C0FFFFECCCFFCC6500FFFFECCCFF003299FF00CCFFFFCC65
      00FFFFCC99FF006599FF0099FFFF003299FF993200FFF1F1F1FFFFECCCFF0065
      00FFFFECCCFFFFECCCFFF0CAA6FF006500FFFFCC99FF006599FF99FFFFFFCCFF
      FFFFCCFFFFFFCCFFFFFF99CCFFFF006599FF00000000C36A68FFD06464FFC75D
      5DFFA75C5BFF922829FF922829FFC1B4B3FFDEDEDCFFFFFFFFFFFDFFFFFF9125
      25FF9B3535FFC36161FF97423EFF00000000CC6565FFCC6565FFCC9999FFCC99
      99FFCC9999FFCC9999FFCC9999FFCC6565FFCC6565FF008000FF009900FF0099
      00FF008000FF000000000000000000000000993200FFF8F8F8FFF8F8F8FF65FF
      FFFF65FFFFFF90A9ADFFFFECCCFFCC9932FF656599FF00CCFFFF00CCFFFFCC99
      32FFF0CAA6FF006599FF0099FFFF003299FF993200FFF1F1F1FFF1F1F1FF0065
      00FFFFECCCFFFFECCCFFFFECCCFF006500FFF0CAA6FF006599FF99FFFFFF0099
      CCFF0099CCFF3299CCFF006599FF006599FF00000000C36A68FFD06464FFC75E
      5EFFB05A5BFFE9E2E2FFE9E2E2FFE9E2E2FFE9E2E2FFE9E2E2FFE9E2E2FF9B30
      30FFA33D3DFFC36061FF97423EFF00000000CC6565FFF1F1F1FFF1F1F1FFEAEA
      EAFFF1F1F1FFEAEAEAFFF1F1F1FFCC6565FF996565FFCC9999FFCC9999FF0099
      32FF009900FFCC9999FFCC9999FFCC9999FF993200FFCC6500FFCC9932FF0032
      99FF65FFFFFF65FFFFFF3299CCFF3299CCFF32FFFFFF32CCFFFF32CCFFFF0065
      99FF0065CCFF0099FFFF0099FFFF00000000993200FF006500FF006500FF0065
      00FF006500FF006500FF006500FF006500FF006500FF006599FF65FFFFFF00CC
      FFFF32CCFFFF65CCFFFF3299CCFF006599FF00000000C36B68FFD06464FFCC64
      63FFC76060FFD99090FFDB9494FFD98889FFD78686FFD18282FFCE7474FFC45A
      5AFFC65D5DFFC25F60FF97423EFF00000000CC6565FFF1F1F1FFE3E3E3FFD7D7
      D7FFD7D7D7FFD7D7D7FFE3E3E3FFCC6565FFCC6565FFFFECCCFFF0CAA6FF0099
      32FF009932FFF0CAA6FFF0CAA6FFCC9999FF993200FFFFFFFFFFFFFFFFFF4C4C
      4CFF006599FF65FFFFFF65FFFFFF65FFFFFF65FFFFFF32FFFFFF32CCFFFF00CC
      FFFF00CCFFFF0099FFFF006599FF00000000993200FFF8F8F8FFF8F8F8FF0065
      00FFF1F1F1FFF1F1F1FFFFECCCFF006500FFFFECCCFF006599FF65FFFFFF00CC
      FFFF32CCFFFF65CCFFFF3299CCFF006599FF00000000D06464FFD06464FFD6A3
      A1FFD7A5A3FFD8A6A4FFD8A6A4FFD8A6A4FFD8A6A4FFD8A6A5FFD8A6A5FFD8A7
      A5FFD7A6A4FFD06464FF97423EFF00000000CC6565FFF1F1F1FFE3E3E3FFDDDD
      DDFFDDDDDDFFD7D7D7FFE3E3E3FFCC6565FF996565FF008000FF006500FF32CC
      65FF32CC32FF008000FF008000FFCC9999FF993200FFFFFFFFFFFFFFFFFFCC65
      00FFFFFFFFFFF8F8F8FFF8F8F8FF003265FF65FFFFFF65FFFFFF65FFFFFFCC99
      32FFFFECCCFFFFECCCFFFFECCCFF00000000993200FFF8F8F8FFF8F8F8FF0065
      00FFF8F8F8FFF1F1F1FFF1F1F1FF006500FFFFECCCFF006599FF65FFFFFF65FF
      FFFF65FFFFFF99FFFFFF32CCFFFF006599FF00000000D06464FFD06464FFFEFD
      FDFFFEFDFDFFFFFEFEFFFFFEFEFFFFFEFEFFFFFEFEFFFFFEFEFFFFFEFEFFFDFC
      FCFFE5C7C6FFD06464FF97423EFF00000000CC6565FFF1F1F1FFF8F8F8FFF1F1
      F1FFF1F1F1FFF1F1F1FFF1F1F1FFCC6565FF996565FF329932FF329965FF32CC
      65FF32CC65FF329932FF329932FFCC9999FF993200FFCC6500FFCC6500FFCC65
      00FFCC6500FFCC6500FFCC6500FFCC9932FF003265FF65FFFFFF65FFFFFFCC99
      32FFCC6500FFCC6500FFCC6500FF00000000993200FF006500FF006500FF0065
      00FF006500FF006500FF006500FF006500FF006500FF006599FFF8F8F8FFCCFF
      FFFF99FFFFFF99FFFFFF99FFFFFF006599FF00000000D06464FFD06464FFFEFE
      FEFFFEFEFEFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFFEFE
      FEFFE5C7C6FFD06464FF97423EFF000000000000000000000000000000000000
      0000000000000000000000000000CC9999FFFFFFFFFFF1F1F1FF006500FF65FF
      99FF65CC99FF008000FFF0CAA6FFCC9999FF993200FFFFFFFFFFFFFFFFFFCC65
      00FFFFFFFFFFFFFFFFFFFFFFFFFFCC6500FFF8F8F8FF006599FF65FFFFFFCC65
      00FFFFECCCFFFFECCCFFF0CAA6FF00000000993200FFF8F8F8FFF8F8F8FF0065
      00FFF8F8F8FFF8F8F8FFF8F8F8FF006500FFF1F1F1FFF1F1F1FFF1F1F1FF0065
      99FF006599FF006599FF006599FF0000000000000000D06464FFD06464FFFEFE
      FEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
      FEFFE5C7C6FFD06464FF97423EFF000000000000000000000000000000000000
      0000000000000000000000000000CC9999FFFFFFFFFFF1F1F1FFF1F1F1FF32CC
      65FF65CC65FFFFECCCFFF0CAA6FFCC9999FF993200FFFFFFFFFFFFFFFFFFCC65
      00FFFFFFFFFFFFFFFFFFFFFFFFFFCC6500FFF8F8F8FFF8F8F8FF006599FFCC65
      00FFFFECCCFFFFECCCFFFFECCCFF00000000993200FFF8F8F8FFF8F8F8FF0065
      00FFF8F8F8FFF8F8F8FFF8F8F8FF006500FFF8F8F8FFF1F1F1FFF1F1F1FF0065
      00FFFFECCCFFFFECCCFFFFECCCFF0000000000000000D06464FFD06464FFFEFE
      FEFFFEFEFEFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFFEFE
      FEFFE5C7C6FFD06464FF97423EFF000000000000000000000000000000000000
      0000000000000000000000000000CC9999FFFFFFFFFFFFFFFFFFF8F8F8FFF1F1
      F1FFFFECCCFFFFECCCFFFFECCCFFCC9999FF993200FFFFFFFFFFFFFFFFFFCC65
      00FFFFFFFFFFFFFFFFFFFFFFFFFFCC6500FFFFFFFFFFF8F8F8FFF8F8F8FFCC65
      00FFF1F1F1FFFFECCCFFFFECCCFF00000000993200FFF8F8F8FFF8F8F8FF0065
      00FFF8F8F8FFF8F8F8FFF8F8F8FF006500FFF8F8F8FFF8F8F8FFF8F8F8FF0065
      00FFF1F1F1FFFFECCCFFFFECCCFF0000000000000000D06464FFD06464FFFEFE
      FEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
      FEFFE5C7C6FFD06464FF97423EFF000000000000000000000000000000000000
      0000000000000000000000000000CC9999FFFFFFFFFFFFFFFFFFFFFFFFFFF1F1
      F1FFF1F1F1FFFFECCCFFD7D7D7FFCC9999FF993200FFFFFFFFFFFFFFFFFFCC65
      00FFFFFFFFFFFFFFFFFFFFFFFFFFCC6500FFFFFFFFFFFFFFFFFFFFFFFFFFCC65
      00FFF1F1F1FFFFECCCFFFFECCCFF00000000993200FFF8F8F8FFF8F8F8FF0065
      00FFF8F8F8FFF8F8F8FFF8F8F8FF006500FFF8F8F8FFF8F8F8FFF8F8F8FF0065
      00FFF1F1F1FFFFECCCFFFFECCCFF0000000000000000D06464FFD06464FFFEFE
      FEFFFEFEFEFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFFEFE
      FEFFE5C7C6FFD06464FF97423EFF000000000000000000000000000000000000
      0000000000000000000000000000CC9999FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFCC9965FFFF9965FFCC9965FF993200FF993200FF993200FF9932
      00FF993200FF993200FF993200FF993200FF993200FF993200FF993200FF9932
      00FF993200FF993200FF993200FF00000000993200FF993200FF993200FF9932
      00FF993200FF993200FF993200FF993200FF993200FF993200FF993200FF9932
      00FF993200FF993200FF993200FF0000000000000000D06464FFD06464FFFEFE
      FEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
      FEFFE5C8C6FFD06464FF97423EFF000000000000000000000000000000000000
      0000000000000000000000000000F0CAA6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFCC9965FFFFCC65FF00000000CC6500FFFF6532FFFF6532FFFF65
      32FFFF6532FFFF6532FFFF6532FFFF6532FFFF6532FFFF6532FFFF6532FFFF65
      32FFFF6532FFFF6532FFFF6532FF00000000CC6500FFFF6532FFFF6532FFFF65
      32FFFF6532FFFF6532FFFF6532FFFF6532FFFF6532FFFF6532FFFF6532FFFF65
      32FFFF6532FFFF6532FFFF6532FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000F0CAA6FFCC9999FFCC9999FFCC9999FFCC99
      99FFCC9999FFCC9965FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000996565FF996565FF9965
      65FF996565FF996565FF996565FF996565FF0000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFCCFFFFCCCCFF3232
      FFFF0032FFFF656599FFFFCC99FF996565FF0000000000000000CC3200FFCC32
      00FFCC3200FFCC6500FFCC6500FFFF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000CC3200FFCC32
      00FFCC3200FFCC6500FFCC6500FFFF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F8F8F8FF9999CCFF0032
      FFFF0032FFFF0032FFFF656599FF996565FF0000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      000000000000000000000000000000000000006500FF006500FF006500FF0065
      00FF00000000000099FF000099FF000099FF000099FF000099FF000099FF0000
      99FF000099FF000099FF000099FF000099FF0000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFFFF0032FFFF0032
      FFFF0032FFFF0032FFFF0032FFFF996565FF0000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      000000000000000000000000000000000000006500FF32CC65FF32CC65FF0065
      00FF00000000000099FF0032FFFF0032FFFF3232FFFF6565FFFF6599FFFFCCCC
      FFFFF0FBFFFFFFFFFFFFFFFFFFFF000099FF0000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFFFF3265FFFF0032
      FFFF0032FFFF0032FFFF3232FFFF996565FF0000000000000000CC3200FF0000
      0000000000000000000000000000FF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000FF9965FFFF9965FFCC6532FFCC6500FF0000
      000000000000000000000000000000000000006500FF65CC99FF32CC65FF0065
      00FF00000000000099FF0032FFFF0032FFFF3232FFFF6565FFFF6599FFFFCCCC
      FFFFF0FBFFFFFFFFFFFFFFFFFFFF000099FF0000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFFFFFFFFFFFF3265
      FFFF0032FFFF6599CCFFCC9999FF996565FF0000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      000000000000000000000000000000000000006500FF006500FF006500FF0065
      00FF00000000000099FF000099FF000099FF000099FF000099FF000099FF0000
      99FF000099FF000099FF000099FF000099FF0000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFCC9999FF996565FF996565FF0000000000000000CC3200FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000996565FFF0CAA6FFF0CAA6FFFFCC
      99FFFFCC99FFFFCC99FFFFCC99FF996565FF00000000F8F8F8FFF1F1F1FFF1F1
      F1FFF8F8F8FF996565FFCC6565FF000000000000000000000000CC3200FF0000
      0000000000000000000000000000FF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000FF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000006500FF65CC
      99FF006500FF0000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000996565FFFFCCCCFFF0CAA6FFF0CA
      A6FFF0CAA6FFFFCC65FFFFCC99FF996565FF00000000CC9965FFCC9965FFCC99
      65FFCC9965FF006500FF00000000000000000000000000000000CC3200FFCC32
      00FFCC3200FFCC6500FFCC3200FFFF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000CC3200FFCC32
      00FFCC3200FFCC6500FFCC3200FFFF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000006500FF65CC
      99FF65CC99FF006500FF006500FF000000000000000000000000000000000000
      000000000000006500FF006500FF00000000996565FF996532FF800000FF8000
      00FF800000FF993200FFCC9965FF996565FF0000000000000000000000000065
      00FF009932FF32FF65FF32CC65FF000000000000000000000000CC3200FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000006500FF32CC65FF32CC
      65FF32CC65FF006500FF006500FF000000000000000000000000000000000000
      0000006500FF329932FF006500FF00000000996565FFF0CAA6FF993200FF8000
      00FF800000FF996532FFFFCC99FF996565FF0000000000000000000000000080
      00FF32CC65FF32CC65FF009932FF006500FF993200FF993200FF993200FF9932
      00FF993200FF0000000000000000000000000000000000000000000000000000
      0000326500FF326500FF0000000000000000993200FF993200FF993200FF9932
      00FF993200FF0000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000009932FF32CC32FF32CC
      32FF32CC65FF006500FF00000000000000000000000000000000000000000065
      00FF65CC65FF006500FF0000000000000000CC9965FFF8F8F8FFEAEAEAFF8000
      00FF800000FFF0CAA6FFF0CAA6FF996565FF0000000000000000000000000000
      0000003200FF32CC32FF006500FF00000000993200FFFF9965FFCC9932FFCC65
      32FF993200FF0000000000000000000000000000000000000000000000000000
      0000326500FF326500FF0000000000000000993200FFFF9965FFCC9932FFCC65
      32FF993200FF0000000000000000000000000000000000000000000000000000
      CCFF0000CCFF0000CCFF0000CCFF000000000000000000000000000000000065
      00FF009932FF32CC32FF329932FF006500FF006500FF006500FF32CC65FF65CC
      65FF006500FF000000000000000000000000CC9965FFFFFFFFFFFFFFFFFF8000
      00FF993200FFFFECCCFFF0CAA6FF996565FF0000000000000000000000000000
      0000006500FF009932FF006500FF00000000993200FF993200FF993200FF9932
      00FF993200FF0000000000000000000000000000000000000000326500FF3265
      00FF326500FF326500FF326500FF326500FF993200FF993200FF993200FF9932
      00FF993200FF0000000000000000000000000000000000000000000000000000
      CCFF0000CCFF0000CCFF0000CCFF000000000000000000000000000000000065
      00FF006500FF009932FF329932FF32CC32FF32CC32FF32CC65FF32CC65FF0065
      00FF00000000000000000000000000000000CC9965FFFFFFFFFFFFFFFFFFEAEA
      EAFFFFFFFFFF996565FF996565FF996565FF0000000000000000000000000000
      0000006500FF008000FF006500FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000326500FF3265
      00FF326500FF326500FF326500FF326500FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      CCFF0000CCFF0000CCFF0000CCFF000000000000000000000000000000000000
      000000000000006500FF329932FF009932FF009932FF006500FF006500FF0000
      000000000000000000000000000000000000FF9965FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF996565FFCC9965FF000000000000000000000000000000000065
      00FF009900FF006500FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000326500FF326500FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      CCFF0000CCFF0000CCFF0000CCFF000000000000000000000000000000000000
      00000000000000000000006500FF006500FF006500FF00000000000000000000
      000000000000000000000000000000000000FF9965FFCC9965FFCC9965FFCC99
      65FFCC9965FF996565FF0000000000000000006500FF006500FF006500FF0065
      00FF006500FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000326500FF326500FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000300000000100010000000000800100000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
end
