object frmMenu: TfrmMenu
  Left = 0
  Top = 0
  Caption = 'Consumir API iFood'
  ClientHeight = 703
  ClientWidth = 824
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object gbxConfig: TGroupBox
    Left = 0
    Top = 0
    Width = 153
    Height = 684
    Align = alLeft
    Caption = 'Consumir API iFood'
    TabOrder = 0
    object lblConfigClientId: TLabel
      AlignWithMargins = True
      Left = 5
      Top = 18
      Width = 143
      Height = 13
      Align = alTop
      Caption = 'Client ID:'
      ExplicitWidth = 45
    end
    object lblConfigClientSecret: TLabel
      AlignWithMargins = True
      Left = 5
      Top = 64
      Width = 143
      Height = 13
      Align = alTop
      Caption = 'Client Secret:'
      ExplicitWidth = 65
    end
    object lblConfigUsuario: TLabel
      AlignWithMargins = True
      Left = 5
      Top = 110
      Width = 143
      Height = 13
      Align = alTop
      Caption = 'Usu'#225'rio:'
      ExplicitWidth = 40
    end
    object lblConfigSenha: TLabel
      AlignWithMargins = True
      Left = 5
      Top = 156
      Width = 143
      Height = 13
      Align = alTop
      Caption = 'Senha:'
      ExplicitWidth = 34
    end
    object lblConfigFusoHorario: TLabel
      AlignWithMargins = True
      Left = 5
      Top = 202
      Width = 143
      Height = 13
      Align = alTop
      Caption = 'UF Fuso Hor'#225'rio'
      ExplicitWidth = 77
    end
    object lblConfigMerchantId: TLabel
      AlignWithMargins = True
      Left = 5
      Top = 242
      Width = 143
      Height = 13
      Align = alTop
      Caption = 'MerchantId'
      Visible = False
      ExplicitWidth = 55
    end
    object edtClientID: TEdit
      AlignWithMargins = True
      Left = 5
      Top = 37
      Width = 143
      Height = 21
      Hint = 'ID - Est'#225' ligado a softwarehouse'
      Align = alTop
      TabOrder = 0
    end
    object edtClientSecret: TEdit
      AlignWithMargins = True
      Left = 5
      Top = 83
      Width = 143
      Height = 21
      Hint = 'Chave secreta - Est'#225' ligado a softwarehouse'
      Align = alTop
      TabOrder = 1
    end
    object edtUsuario: TEdit
      AlignWithMargins = True
      Left = 5
      Top = 129
      Width = 143
      Height = 21
      Hint = 'Nome do usu'#225'rio - Est'#225' ligado ao restaurante'
      Align = alTop
      TabOrder = 2
    end
    object edtSenha: TEdit
      AlignWithMargins = True
      Left = 5
      Top = 175
      Width = 143
      Height = 21
      Hint = 'Senha do usu'#225'rio - Est'#225' ligado ao restaurante'
      Align = alTop
      PasswordChar = '*'
      TabOrder = 3
    end
    object pnConfig: TPanel
      Left = 2
      Top = 614
      Width = 149
      Height = 68
      Align = alBottom
      Ctl3D = False
      ParentCtl3D = False
      ShowCaption = False
      TabOrder = 4
      object btnConfigObterAutorizacao: TButton
        AlignWithMargins = True
        Left = 4
        Top = 4
        Width = 141
        Height = 60
        Hint = 'Obtem a autoriza'#231#227'o necess'#225'ria para consumir a API do iFood.'
        Align = alClient
        Caption = 'Obter autoriza'#231#227'o'
        TabOrder = 0
        OnClick = btnConfigObterAutorizacaoClick
      end
    end
    object edtUFFusoHorario: TEdit
      Left = 2
      Top = 218
      Width = 149
      Height = 21
      Hint = 
        'As datas retornadas vem em UTC-0. Informe a UF que ser'#225' utilizad' +
        'o o fuso hor'#225'rio. Sistema pega o fuso do PC / Em branco n'#227'o muda' +
        ' o fuso'
      Align = alTop
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
    end
    object edtMerchantId: TEdit
      Left = 2
      Top = 258
      Width = 149
      Height = 21
      Hint = 'C'#243'digo curto que identifica o restaurante (ShortId).'
      Align = alTop
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      Visible = False
    end
  end
  object pgMenu: TPageControl
    Left = 153
    Top = 0
    Width = 671
    Height = 684
    ActivePage = tbRetorno
    Align = alClient
    TabOrder = 1
    object tbRetorno: TTabSheet
      Caption = 'Retorno API iFood'
      object mRetorno: TMemo
        Left = 0
        Top = 0
        Width = 663
        Height = 656
        Align = alClient
        BorderStyle = bsNone
        ReadOnly = True
        TabOrder = 0
        WordWrap = False
      end
    end
    object tbFila: TTabSheet
      Caption = 'Resumo de pedidos'
      ImageIndex = 1
      object gbxEvento: TGroupBox
        Left = 0
        Top = 0
        Width = 241
        Height = 656
        Align = alLeft
        Caption = 'Eventos (Polling)'
        Ctl3D = False
        ParentCtl3D = False
        TabOrder = 0
        object Label7: TLabel
          AlignWithMargins = True
          Left = 4
          Top = 17
          Width = 233
          Height = 26
          Align = alTop
          Caption = 
            'Captura os pedidos. Sua execu'#231#227'o deve  ocorrer a cada 30 segundo' +
            's.'
          WordWrap = True
          ExplicitWidth = 200
        end
        object ckbMonitorar: TCheckBox
          AlignWithMargins = True
          Left = 11
          Top = 49
          Width = 219
          Height = 80
          Hint = 'Ficar monitoramento a cada 30seg se um novo evento foi criado'
          Margins.Left = 10
          Margins.Right = 10
          Margins.Bottom = 10
          Align = alTop
          Caption = 'Monitorar eventos (Polling)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
          WordWrap = True
          OnClick = ckbMonitorarClick
        end
        object btnEventoLimpar: TButton
          AlignWithMargins = True
          Left = 11
          Top = 180
          Width = 150
          Height = 32
          Hint = 
            'Limpar lista de evento atual. (Ideal limpar quando j'#225' processou ' +
            'e gravou no banco de dados local)'
          Margins.Left = 10
          Margins.Right = 79
          Align = alTop
          Caption = 'Limpar fila de pedidos (ACK)'
          CommandLinkHint = 
            'Limpar lista de evento atual. (Ideal limpar quando j'#225' processou ' +
            'e gravou no banco de dados local)'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = btnEventoLimparClick
        end
        object btnEventoDetalharPedido: TButton
          AlignWithMargins = True
          Left = 11
          Top = 142
          Width = 150
          Height = 32
          Hint = 'Cliente, itens, forma de pagamento, endere'#231'o...'
          Margins.Left = 10
          Margins.Right = 79
          Align = alTop
          Caption = 'Detalhar pedido'
          CommandLinkHint = 'Cliente, itens, forma de pagamento, endere'#231'o...'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = btnEventoDetalharPedidoClick
        end
      end
      object grdEvento: TDBGrid
        Left = 241
        Top = 0
        Width = 422
        Height = 656
        Align = alClient
        BorderStyle = bsNone
        Ctl3D = False
        DataSource = dsPolling
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
    object tbPedido: TTabSheet
      Caption = 'Pedido'
      ImageIndex = 2
      object gbxPedido: TGroupBox
        Left = 0
        Top = 0
        Width = 241
        Height = 656
        Align = alLeft
        Caption = 'Detalhes do pedido'
        TabOrder = 0
        object lblPedido: TLabel
          AlignWithMargins = True
          Left = 12
          Top = 18
          Width = 217
          Height = 80
          Margins.Left = 10
          Margins.Right = 10
          Margins.Bottom = 10
          Align = alTop
          Alignment = taCenter
          AutoSize = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -32
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          Layout = tlCenter
          ExplicitLeft = 4
          ExplicitTop = -7
        end
        object imgPgto: TImage
          AlignWithMargins = True
          Left = 5
          Top = 346
          Width = 231
          Height = 105
          Align = alTop
          Center = True
          Transparent = True
          ExplicitLeft = -2
          ExplicitTop = 275
          ExplicitWidth = 237
        end
        object Label2: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 327
          Width = 231
          Height = 13
          Align = alTop
          Caption = 'Imagem forma de pagamento'
          ExplicitWidth = 141
        end
        object btnPedidoVoltar: TButton
          AlignWithMargins = True
          Left = 12
          Top = 457
          Width = 148
          Height = 32
          Hint = 'Voltar para fila de pedidos...'
          Margins.Left = 10
          Margins.Right = 79
          Align = alTop
          Caption = 'Voltar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = btnPedidoVoltarClick
        end
        object gbxPedidoAlterarStatus: TGroupBox
          Left = 2
          Top = 108
          Width = 237
          Height = 216
          Align = alTop
          Caption = 'Alterar status do pedido'
          TabOrder = 1
          object rgPedidoAlterarStatus: TRadioGroup
            AlignWithMargins = True
            Left = 5
            Top = 18
            Width = 227
            Height = 143
            Align = alTop
            Items.Strings = (
              'Integrated - Integrado ao PDV'
              'Confirmated - Em preparo'
              'ReadyToDeliver - Pronto para entregar'
              'Dispatched - Saiu para entrega'
              'Delivered - Entregue'
              'Rejected - Erro na integra'#231#227'o'
              'Solicitar cancelamento pedido')
            TabOrder = 0
          end
          object btnPedidoAlterarStatus: TButton
            AlignWithMargins = True
            Left = 12
            Top = 167
            Width = 144
            Height = 32
            Hint = 'Altera o status do pedido selecionado'
            Margins.Left = 10
            Margins.Right = 79
            Align = alTop
            Caption = 'Alterar status pedido'
            CommandLinkHint = 'Altera o status do pedido selecionado'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            OnClick = btnPedidoAlterarStatusClick
          end
        end
      end
      object mPedido: TMemo
        Left = 241
        Top = 0
        Width = 422
        Height = 656
        Align = alClient
        BorderStyle = bsNone
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentCtl3D = False
        ParentFont = False
        ScrollBars = ssVertical
        TabOrder = 1
        WordWrap = False
      end
    end
    object tbLoja: TTabSheet
      Caption = 'Restaurante'
      ImageIndex = 3
      object mLoja: TMemo
        Left = 0
        Top = 386
        Width = 663
        Height = 270
        Align = alClient
        ReadOnly = True
        TabOrder = 0
      end
      object gbxRestauranteFecharPorTempo: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 159
        Width = 657
        Height = 115
        Align = alTop
        Caption = 'Altera'#231#227'o de status de um restaurante por tempo determinado'
        TabOrder = 1
        object Label3: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 18
          Width = 647
          Height = 39
          Align = alTop
          Caption = 
            'Mesma fun'#231#227'o utilizada no gestor de pedidos. Sua ideia '#233' ser uti' +
            'lizada em casos onde o restaurante ser'#225' fechado por qualquer imp' +
            'revisto (n'#227'o conseguir atender a demanda). Por tanto '#233' necess'#225'ri' +
            'o informar um valor em minutos em que o restaurante ir'#225' fichar f' +
            'echado. Ap'#243's esse prazo o restaurante '#233' aberto automaticamente. ' +
            #201' poss'#237'vel abrir o restaurante antes do prazo estabelecido'
          WordWrap = True
          ExplicitWidth = 638
        end
        object btnRestauranteFechar: TButton
          AlignWithMargins = True
          Left = 9
          Top = 71
          Width = 202
          Height = 25
          Hint = 'Fecha o restaurante por um tempo determinado'
          Margins.Left = 10
          Margins.Right = 79
          Caption = 'Fechar o restaurante'
          CommandLinkHint = 'Fecha o restaurante por um tempo determinado'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = btnRestauranteFecharClick
        end
        object btnRestauranteAbrir: TButton
          AlignWithMargins = True
          Left = 262
          Top = 71
          Width = 202
          Height = 25
          Hint = 'Abrir o restaurante que foi fechado por um tempo determinado'
          Margins.Left = 10
          Margins.Right = 79
          Caption = 'Abrir o restaurante'
          CommandLinkHint = 'Abrir o restaurante que foi fechado por um tempo determinado'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = btnRestauranteAbrirClick
        end
      end
      object gbxRestauranteAlterarStatus: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 280
        Width = 657
        Height = 103
        Align = alTop
        Caption = 'Altera'#231#227'o de status de um restaurante por tempo indeterminado'
        TabOrder = 2
        object Label4: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 18
          Width = 647
          Height = 26
          Align = alTop
          Caption = 
            'Diferente da op'#231#227'o anterior, nessa voc'#234' muda o status do restaur' +
            'ante ou para Dispon'#237'vel ou Indispon'#237'vel. Sem passar um parametro' +
            ' de tempo. Ou seja, o restaurante ir'#225' ficar fechado at'#233' que voc'#234 +
            ' reabra usando a mesma op'#231#227'o.'
          WordWrap = True
          ExplicitWidth = 641
        end
        object btnLojaAltStatus: TButton
          AlignWithMargins = True
          Left = 9
          Top = 56
          Width = 202
          Height = 25
          Hint = 'Abre ou fecha o restaurante'
          Margins.Left = 10
          Margins.Right = 79
          Caption = 'Alterar status do restaurante'
          CommandLinkHint = 'Realizar a altera'#231#227'o do status da loja'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = btnLojaAltStatusClick
        end
      end
      object GroupBox1: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 657
        Height = 150
        Align = alTop
        Caption = 'Visualizar todas as informa'#231#245'es do restaurante'
        TabOrder = 3
        object Label5: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 18
          Width = 647
          Height = 39
          Align = alTop
          Caption = 
            'Essa fun'#231#227'o possibilita visualizar todas as informa'#231#245'es do resta' +
            'urante. A ideia '#233' que essa fun'#231#227'o seja executada junto com o pol' +
            'ling (ou seja, a cada 30 segundos) pois nela '#233' poss'#237'vel verifica' +
            'r se a loja est'#225' dispon'#237'vel, o '#250'ltimo status da loja, tempo m'#233'di' +
            'o das entregas... Al'#233'm disso '#233' poss'#237'vel capturar a logo e foto d' +
            'e capa do restaurante.'
          WordWrap = True
          ExplicitWidth = 636
        end
        object Label6: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 68
          Width = 647
          Height = 26
          Margins.Top = 8
          Align = alTop
          Caption = 
            'OBSERVA'#199#195'O: Para executar essa fun'#231#227'o '#233' necess'#225'rio que o ClientI' +
            'd possua uma permiss'#227'o especial. Verifique as permiss'#245'es no roda' +
            'p'#233' e veja se tem a permiss'#227'o "pos". Se n'#227'o tiver essa permiss'#227'o,' +
            ' n'#227'o '#233' poss'#237'vel utilizar a fun'#231#227'o. '
          WordWrap = True
          ExplicitWidth = 626
        end
        object brnRestauranteVisualizarDetalhes: TButton
          AlignWithMargins = True
          Left = 9
          Top = 106
          Width = 202
          Height = 25
          Hint = 'Visualizar informa'#231#245'es do restaurante'
          Margins.Left = 10
          Margins.Right = 79
          Caption = 'Visualizar informa'#231#245'es do restaurante'
          CommandLinkHint = 'Realizar a altera'#231#227'o do status da loja'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = brnRestauranteVisualizarDetalhesClick
        end
      end
    end
    object tbCardapio: TTabSheet
      Caption = 'Card'#225'pio'
      ImageIndex = 4
      object gbxCardapio: TGroupBox
        Left = 0
        Top = 0
        Width = 663
        Height = 656
        Align = alClient
        Caption = 
          'Cadastrar e listar categoria / item / categorias de subitem / su' +
          'bitem'
        TabOrder = 0
        object mCardapio: TMemo
          Left = 2
          Top = 426
          Width = 659
          Height = 228
          Align = alClient
          ReadOnly = True
          TabOrder = 0
        end
        object gbxCardapioCategoria: TGroupBox
          AlignWithMargins = True
          Left = 5
          Top = 20
          Width = 653
          Height = 60
          Margins.Top = 5
          Align = alTop
          Caption = 'Categoria'
          TabOrder = 1
          object btnCardapioCategoriaListar: TButton
            Left = 10
            Top = 20
            Width = 202
            Height = 25
            Caption = 'Listar'
            TabOrder = 0
            OnClick = btnCardapioCategoriaListarClick
          end
          object btnCardapioCategoriaAdd: TButton
            Left = 225
            Top = 20
            Width = 202
            Height = 25
            Caption = 'Adicionar'
            TabOrder = 1
            OnClick = btnCardapioCategoriaAddClick
          end
          object btnCardapioCategoriaLinkar: TButton
            Left = 440
            Top = 20
            Width = 202
            Height = 25
            Hint = 'Linkar uma categoria com um Item "Pai"'
            Caption = 'Linkar Item'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            OnClick = btnCardapioCategoriaLinkarClick
          end
        end
        object gbxCardapioItem: TGroupBox
          AlignWithMargins = True
          Left = 5
          Top = 88
          Width = 653
          Height = 125
          Margins.Top = 5
          Align = alTop
          Caption = 'Item (Item base/pai)'
          TabOrder = 2
          object btnCardapioItemListar: TButton
            Left = 10
            Top = 20
            Width = 202
            Height = 25
            Caption = 'Listar de uma categoria'
            TabOrder = 0
            OnClick = btnCardapioItemListarClick
          end
          object btnCardapioItemAdd: TButton
            Left = 225
            Top = 20
            Width = 202
            Height = 25
            Caption = 'Adicionar'
            TabOrder = 1
            OnClick = btnCardapioItemAddClick
          end
          object btnCardapioItemLinkar: TButton
            Left = 440
            Top = 20
            Width = 202
            Height = 25
            Hint = 'Linka um item com uma ou mais categoria complemento.'
            Caption = 'Linkar Categoria Complemento'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            OnClick = btnCardapioItemLinkarClick
          end
          object btnCardapioItemAlterarStatus: TButton
            Left = 10
            Top = 51
            Width = 202
            Height = 25
            Caption = 'Alterar status'
            TabOrder = 3
            OnClick = btnCardapioItemAlterarStatusClick
          end
          object btnCardapioItemAlterarPreco: TButton
            Left = 225
            Top = 51
            Width = 202
            Height = 25
            Caption = 'Alterar pre'#231'o'
            TabOrder = 4
            OnClick = btnCardapioItemAlterarPrecoClick
          end
          object btnCardapioItemAlterar: TButton
            Left = 440
            Top = 51
            Width = 202
            Height = 25
            Caption = 'Alterar'
            TabOrder = 5
            OnClick = btnCardapioItemAlterarClick
          end
          object btnCardapioItemImagem: TButton
            Left = 10
            Top = 82
            Width = 202
            Height = 25
            Caption = 'Adicionar/alterar imagem'
            TabOrder = 6
            OnClick = btnCardapioItemImagemClick
          end
        end
        object gbxCardapioSubItem: TGroupBox
          AlignWithMargins = True
          Left = 5
          Top = 321
          Width = 653
          Height = 102
          Margins.Top = 5
          Align = alTop
          Caption = 'Sub Item (complemento)'
          TabOrder = 3
          object btnCardapioSubItemListar: TButton
            Left = 10
            Top = 28
            Width = 202
            Height = 25
            Caption = 'Listar de um Item'
            TabOrder = 0
            OnClick = btnCardapioSubItemListarClick
          end
          object btnCardapioSubItemAdd: TButton
            Left = 225
            Top = 28
            Width = 202
            Height = 25
            Caption = 'Adicionar'
            TabOrder = 1
            OnClick = btnCardapioSubItemAddClick
          end
          object btnCardapioSubItemAlterarStatus: TButton
            Left = 10
            Top = 59
            Width = 202
            Height = 25
            Caption = 'Alterar status'
            TabOrder = 2
            OnClick = btnCardapioSubItemAlterarStatusClick
          end
          object btnCardapioSubItemAlterarPreco: TButton
            Left = 225
            Top = 59
            Width = 202
            Height = 25
            Caption = 'Alterar pre'#231'o'
            TabOrder = 3
            OnClick = btnCardapioSubItemAlterarPrecoClick
          end
          object btnCardapioSubItemAlterar: TButton
            Left = 440
            Top = 28
            Width = 202
            Height = 25
            Caption = 'Alterar'
            TabOrder = 4
            OnClick = btnCardapioSubItemAlterarClick
          end
        end
        object gbxCardapioCategoriaComplemento: TGroupBox
          AlignWithMargins = True
          Left = 5
          Top = 221
          Width = 653
          Height = 92
          Margins.Top = 5
          Align = alTop
          Caption = 'Categoria complemento'
          TabOrder = 4
          object Label1: TLabel
            AlignWithMargins = True
            Left = 10
            Top = 18
            Width = 633
            Height = 26
            Margins.Left = 8
            Margins.Right = 8
            Align = alTop
            Caption = 
              'Categoria complemento '#233' o que aparece em itens que tem complemen' +
              'to. Por exemplo: "Escolha seu sabor". Essa categoria '#233' linkada c' +
              'om os Sub Itens / Complemento.'
            WordWrap = True
            ExplicitWidth = 601
          end
          object btnCarcadpioCategoriaComplementoAdd: TButton
            Left = 10
            Top = 50
            Width = 202
            Height = 25
            Caption = 'Adicionar'
            TabOrder = 0
            OnClick = btnCarcadpioCategoriaComplementoAddClick
          end
          object btnCarcadpioCategoriaComplementoLinkar: TButton
            Left = 225
            Top = 50
            Width = 202
            Height = 25
            Hint = 'Linka uma categoria complemento com um ou mais subItens'
            Caption = 'Linkar Sub Item'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            OnClick = btnCardapioSubItemLinkarClick
          end
          object btnCarcadpioCategoriaComplementoAlterar: TButton
            Left = 440
            Top = 50
            Width = 202
            Height = 25
            Caption = 'Alterar'
            TabOrder = 2
            OnClick = btnCarcadpioCategoriaComplementoAlterarClick
          end
        end
      end
    end
    object tbToken: TTabSheet
      Hint = #218'ltimo Token gerado'
      Caption = 'Token'
      ParentShowHint = False
      ShowHint = True
      object mToken: TMemo
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 657
        Height = 650
        Align = alClient
        BorderStyle = bsNone
        ReadOnly = True
        TabOrder = 0
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 684
    Width = 824
    Height = 19
    Panels = <
      item
        Width = 200
      end>
  end
  object tPolling: TTimer
    Interval = 30000
    OnTimer = tPollingTimer
    Left = 66
    Top = 308
  end
  object dsPolling: TDataSource
    DataSet = cdsPolling
    Left = 38
    Top = 308
  end
  object cdsPolling: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 10
    Top = 308
    object cdsPollingid: TStringField
      DisplayWidth = 37
      FieldName = 'id'
      Size = 70
    end
    object cdsPollingcode: TStringField
      DisplayWidth = 19
      FieldName = 'code'
      Size = 50
    end
    object cdsPollingcorrelationId: TStringField
      DisplayWidth = 17
      FieldName = 'correlationId'
      Size = 70
    end
    object cdsPollingcreatedAt: TDateTimeField
      FieldName = 'createdAt'
      OnGetText = cdsPollingcreatedAtGetText
    end
    object cdsPollingmetaData: TStringField
      DisplayWidth = 120
      FieldName = 'metaData'
      Size = 5000
    end
  end
end
