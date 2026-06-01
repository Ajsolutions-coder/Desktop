inherited frmManSkins: TfrmManSkins
  Caption = 'Configurar apar'#234'ncia do Sistema'
  ClientHeight = 354
  ClientWidth = 537
  ExplicitWidth = 553
  ExplicitHeight = 393
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 294
    Width = 537
    ExplicitTop = 294
    ExplicitWidth = 537
    inherited btnCancelar: TcxButton
      Left = 151
      Width = 128
      LookAndFeel.SkinName = ''
      ExplicitLeft = 151
      ExplicitWidth = 128
    end
    inherited btnConfirmar: TcxButton
      Left = 407
      Width = 128
      LookAndFeel.SkinName = ''
      ExplicitLeft = 407
      ExplicitWidth = 128
    end
    inherited btnFechar: TcxButton
      Left = 279
      Width = 128
      LookAndFeel.SkinName = ''
      ExplicitLeft = 279
      ExplicitWidth = 128
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Top = 124
    Width = 537
    Height = 170
    ExplicitTop = 124
    ExplicitWidth = 537
    ExplicitHeight = 170
    inherited pgcManutencao: TPageControl
      Width = 533
      Height = 166
      ExplicitWidth = 533
      ExplicitHeight = 166
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 525
        ExplicitHeight = 138
        inherited pnlDadosPrincipais: TPanel
          Width = 525
          Height = 138
          ExplicitWidth = 525
          ExplicitHeight = 138
          object Label1: TLabel
            Left = 10
            Top = 11
            Width = 66
            Height = 13
            Caption = 'Escolho o skin'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl1: TLabel
            Left = 10
            Top = 54
            Width = 64
            Height = 13
            Caption = 'Tipo do Menu'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object cbbSkin: TComboBox
            Left = 10
            Top = 27
            Width = 492
            Height = 21
            TabOrder = 0
            OnChange = cbbSkinChange
          end
          object chkVariosEXE: TcxCheckBox
            Left = 8
            Top = 95
            Caption = 'Abrir v'#225'rias inst'#226'ncias do EXE'
            ParentFont = False
            Properties.DisplayChecked = 'S'
            Properties.DisplayUnchecked = 'N'
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clNavy
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 1
          end
          object chkEstiloMenu: TcxCheckBox
            Left = 104
            Top = 52
            Caption = 'Menu Fixo'
            ParentFont = False
            Properties.DisplayChecked = 'S'
            Properties.DisplayUnchecked = 'N'
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clNavy
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            TabOrder = 2
          end
          object cbbMenu: TComboBox
            Left = 10
            Top = 70
            Width = 492
            Height = 21
            ItemIndex = 0
            TabOrder = 3
            Text = 'NORMAL'
            OnChange = cbbSkinChange
            Items.Strings = (
              'NORMAL'
              'OFFICE')
          end
        end
      end
    end
  end
  object rbnMenu: TdxRibbon [2]
    Left = 0
    Top = 0
    Width = 537
    Height = 124
    BarManager = dxBarManager1
    CapitalizeTabCaptions = bDefault
    Style = rs2019
    ColorSchemeAccent = rcsaBlue
    ColorSchemeName = 'Basic'
    EnableTabAero = False
    QuickAccessToolbar.Toolbar = dxbrCadastros
    QuickAccessToolbar.Visible = False
    SupportNonClientDrawing = True
    Contexts = <>
    TabOrder = 2
    TabStop = False
    object dxrbntbHotel: TdxRibbonTab
      Caption = 'Hotel'
      Groups = <
        item
          Caption = 'Cadastros'
          ToolbarName = 'dxbrCadastrosHotel'
        end
        item
          ToolbarName = 'dxbrMovHotel'
        end>
      Visible = False
      Index = 0
    end
    object dxrbntbSistema: TdxRibbonTab
      Active = True
      Caption = 'Sistema'
      Groups = <
        item
          Caption = 'Apar'#234'ncia'
          ToolbarName = 'dxbrAparencia'
        end>
      Index = 1
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 184
    Top = 656
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 136
    Top = 664
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 160
    Top = 648
    PixelsPerInch = 96
  end
  object dxBarManager1: TdxBarManager
    AllowCallFromAnotherForm = True
    AlwaysMerge = True
    AlwaysSaveText = True
    AutoAlignBars = True
    AutoHideEmptyBars = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Categories.Strings = (
      'SubItem'
      'Cadastros'
      'Cadastros Menores'
      'Documentos Fiscais'
      'Docs Fiscais Menores'
      'Financeiro'
      'Financeiro Menor'
      'Movimenta'#231#245'es'
      'Movimenta'#231#245'es Menores'
      'Relat'#243'rios'
      'Relat'#243'rios Menores'
      'Sistemas'
      'Sistemas Menores'
      'Hotel Menores'
      'Hotel')
    Categories.ItemsVisibles = (
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2)
    Categories.Visibles = (
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True)
    ImageOptions.ImageListBkColor = clWhite
    ImageOptions.Images = DMBase.ilImagensPrincipal
    ImageOptions.LargeImages = DMBase.ilImagensGrandesPrincipal
    ImageOptions.UseLargeImagesForLargeIcons = True
    LookAndFeel.Kind = lfFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.SkinName = 'UserSkin'
    MenuAnimations = maSlide
    PopupMenuLinks = <>
    UseF10ForMenu = False
    UseFullReset = True
    UseSystemFont = False
    Left = 440
    Top = 53
    PixelsPerInch = 96
    object dxbrPessoas: TdxBar
      AllowQuickCustomizing = False
      Caption = 'Pessoas'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 2361
      FloatTop = 288
      FloatClientWidth = 116
      FloatClientHeight = 64
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Pessoa'
        end
        item
          Visible = True
          ItemName = 'dxbrsbtmOutros'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrProdutos: TdxBar
      Caption = 'Produtos'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 118
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 2008
      FloatTop = -100
      FloatClientWidth = 124
      FloatClientHeight = 64
      ItemLinks = <
        item
          Distributed = False
          Visible = True
          ItemName = 'dxlbtnact_Cad_Produto'
        end
        item
          Distributed = False
          Visible = True
          ItemName = 'dxbrsbtmOutrosProdutos'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxbrBarraRapida: TdxBar
      Caption = 'Barra R'#225'pida'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1503
      FloatTop = 463
      FloatClientWidth = 90
      FloatClientHeight = 42
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Pessoa'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Cliente'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Produto'
        end>
      OneOnRow = True
      RotateWhenVertical = False
      Row = 0
      UseOwnFont = False
      UseRestSpace = True
      Visible = False
      WholeRow = True
    end
    object dxbrCadFinanceiro: TdxBar
      Caption = 'Financeiro'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 372
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1318
      FloatTop = 8
      FloatClientWidth = 121
      FloatClientHeight = 63
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Conta'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Especie_Moeda'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Forma_Pagto'
        end
        item
          Visible = True
          ItemName = 'dxbrsbtmOutrosFinanceiros'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrCadDocFiscais: TdxBar
      Caption = 'Tributa'#231#227'o'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 569
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1318
      FloatTop = 8
      FloatClientWidth = 120
      FloatClientHeight = 63
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Natureza_Operacao'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Grupo_Tributos'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_NCM'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_CFOP'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_CEST'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Ajuste_Fiscal'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem3'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrCadastros: TdxBar
      Caption = 'Cadastros'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 1318
      FloatTop = 8
      FloatClientWidth = 51
      FloatClientHeight = 22
      ItemLinks = <>
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxbrConfig: TdxBar
      Caption = 'Configura'#231#245'es'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 764
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1318
      FloatTop = 8
      FloatClientWidth = 137
      FloatClientHeight = 63
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Empresa'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Usuario'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Sis_Trocar_Empresa'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem2'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrAparencia: TdxBar
      AllowCustomizing = False
      AllowQuickCustomizing = False
      Caption = 'Aparencia'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 1396
      FloatTop = 8
      FloatClientWidth = 121
      FloatClientHeight = 171
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxSkinChooserGalleryItem1'
        end
        item
          Visible = True
          ItemName = 'barlblStyleRibbon'
        end
        item
          ViewLayout = ivlGlyphControlCaption
          Visible = True
          ItemName = 'barlblSkinRibbon'
        end
        item
          ViewLayout = ivlGlyphControlCaption
          Visible = True
          ItemName = 'barlblDesabilitarAero'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnSalvarSkin'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnResetarSkin'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnPersonalizar'
        end>
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxbrOutrosCadastros: TdxBar
      Caption = 'Outros Cadastros'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 243
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1396
      FloatTop = 8
      FloatClientWidth = 113
      FloatClientHeight = 63
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Situacao'
        end
        item
          Visible = True
          ItemName = 'dxbrsbtmOutrosCadastros'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrVendas: TdxBar
      Caption = 'Vendas'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1396
      FloatTop = 8
      FloatClientWidth = 125
      FloatClientHeight = 63
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Pedido_Venda'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Devolucao'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Entregas_Futura'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Carga'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem1'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrCompras: TdxBar
      Caption = 'Compras'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 232
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1396
      FloatTop = 8
      FloatClientWidth = 51
      FloatClientHeight = 168
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Pedido_Compra'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Cotacao'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Precificacao'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Carga_Coleta'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrOutrasMov: TdxBar
      Caption = 'Outras Movimenta'#231#245'es'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 374
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1396
      FloatTop = 8
      FloatClientWidth = 51
      FloatClientHeight = 294
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxbrlrgbtn1'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Ordem_Servico'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Lote_Producao'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Ordem_Producao'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Manutencao_Veiculo'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton8'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton11'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrReceber: TdxBar
      Caption = 'Contas '#224' Receber'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1396
      FloatTop = 8
      FloatClientWidth = 51
      FloatClientHeight = 294
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Recebimento'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Bordero_Recebimento'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Boleto'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Stone_Cobranca'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Bordero_Negociacao'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton3'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Bordero_Comp_Cartao'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrPagar: TdxBar
      Caption = 'Contas '#224' Pagar'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 232
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1396
      FloatTop = 8
      FloatClientWidth = 51
      FloatClientHeight = 126
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Pagamento'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Bordero_Pagamento'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Bordero_Comissao'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrCheques: TdxBar
      Caption = 'Cheques'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 344
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1396
      FloatTop = 8
      FloatClientWidth = 51
      FloatClientHeight = 126
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Cheque_Emitido'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Cheque_Recebido'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Bordero_Deposito'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrContas: TdxBar
      Caption = 'Contas'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 456
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1396
      FloatTop = 8
      FloatClientWidth = 51
      FloatClientHeight = 168
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Fechamento_Caixa'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Saldo_Conta'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Movimento_Conta'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Conciliacao_Bancaria'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrPlanoContas: TdxBar
      Caption = 'Plano Contas'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 710
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1396
      FloatTop = 8
      FloatClientWidth = 51
      FloatClientHeight = 168
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Saldo_Plano_Contas'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Plano_Contas_Extrato'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Movimento_Plano_Contas'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_DRE'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrOutFinanceiro: TdxBar
      Caption = 'Outros Financeiro'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 1075
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1396
      FloatTop = 8
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Bordero_Comp_Cartao'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Bordero_Residuo'
        end>
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrNotasFiscais: TdxBar
      Caption = 'Notas Fiscais'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1282
      FloatTop = 8
      FloatClientWidth = 51
      FloatClientHeight = 210
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Nota_Fiscal_Emitida'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Nota_Fiscal_Pendente'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_NFCe'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Nota_Fiscal_Inutilizada'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Nota_Fiscal_Servico'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrDocumentosFiscais: TdxBar
      Caption = 'Documentos Fiscais'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 172
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1282
      FloatTop = 8
      FloatClientWidth = 51
      FloatClientHeight = 168
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Nota_Fiscal_Recebida'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Manifestacao_Destinatario'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Conhecimento_Transp'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Manifesto_Eletronico_MDFe'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrArquivosContabeis: TdxBar
      Caption = 'Arquivos Cont'#225'beis'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 314
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1282
      FloatTop = 8
      FloatClientWidth = 51
      FloatClientHeight = 336
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Conf_SAT'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Sintegra'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Sped_Fiscal'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Sped_Pis_Cofins'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_GNRE'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Cad_Sped_Pis_Cofins_Contas'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Sis_UniSped'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Exportar_XML'
        end
        item
          Visible = True
          ItemName = 'dxbrbtn2'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxBarManager1Bar1: TdxBar
      Caption = 'Estoque'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 606
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1353
      FloatTop = 222
      FloatClientWidth = 51
      FloatClientHeight = 210
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Inventario_Estoque'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Outras_Movimentacoes'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Transf_Estoque'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Devolucao_Vasilhame'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton9'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrCadastrosHotel: TdxBar
      Caption = 'Cadastros Hotel'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 1591
      FloatTop = 2
      FloatClientWidth = 51
      FloatClientHeight = 126
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Cad_Tipo_Apto'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Cad_Apartamento'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton5'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxbrMovHotel: TdxBar
      Caption = 'Movimenta'#231#245'es Hotel'
      CaptionButtons = <>
      DockedLeft = 291
      DockedTop = 0
      FloatLeft = 1591
      FloatTop = 2
      FloatClientWidth = 68
      FloatClientHeight = 84
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Reserva'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Hospedagem'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnConsumo'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxbrCadastroRestaurante: TdxBar
      Caption = 'Cadastros Restaurante'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1591
      FloatTop = 2
      FloatClientWidth = 51
      FloatClientHeight = 210
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Mesa'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Setor'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Impressora'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Cad_Turno'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Cad_Feriado'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrMovimentacaoRestaurante: TdxBar
      Caption = 'Custom 1'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 172
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1591
      FloatTop = 2
      FloatClientWidth = 114
      FloatClientHeight = 84
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Restaurante'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Pedido_Venda'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Mov_Pedido_Entrega'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton1'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrProdutosRestaurante: TdxBar
      Caption = 'Produtos Restaurante'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 465
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1591
      FloatTop = 2
      FloatClientWidth = 109
      FloatClientHeight = 63
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Produto'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Complemento'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Modo_Preparo'
        end
        item
          Visible = True
          ItemName = 'dxbrsbtmOutrosProdutos'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrControleEntradas: TdxBar
      Caption = 'Controle Entradas'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 349
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1212
      FloatTop = 2
      FloatClientWidth = 51
      FloatClientHeight = 126
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Cad_Tipo_Ingresso'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Ingresso'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_Portaria'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrPix: TdxBar
      Caption = 'Pix'
      CaptionButtons = <>
      DockedDockingStyle = dsNone
      DockedLeft = 598
      DockedTop = 0
      DockingStyle = dsNone
      FloatLeft = 1398
      FloatTop = 2
      FloatClientWidth = 51
      FloatClientHeight = 126
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxbrlrgbtn3'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Mov_PIX_Cobranca'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Cad_PSP'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = False
      WholeRow = False
    end
    object dxbrsbtmOutros: TdxBarSubItem
      Caption = 'Outras Pessoas'
      Category = 0
      Visible = ivAlways
      ImageIndex = 99
      LargeImageIndex = 99
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Cliente'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Fornecedor'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Vendedor'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Tecnico'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Colaborador'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Transportador'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Comprador'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Cliente_Grupo'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Parentesco'
        end>
      ItemOptions.Size = misNormal
    end
    object dxbrsbtmOutrosProdutos: TdxBarSubItem
      Caption = 'Outros Produtos'
      Category = 0
      Visible = ivAlways
      ImageIndex = 99
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarButton1'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Prod_Grupo'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Prod_Sub_Grupo'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Prod_Marca'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Unidade_Medida'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Sabor'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Modo_Preparo'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Grupo_Complemento'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Complemento'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Mov_Carga_Balanca'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Gondola'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Tipo_Outras'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton_Cad_Atributo'
        end
        item
          Visible = True
          ItemName = 'dxBarButton_Cad_Tipo_Atributo'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Tipo_Variacao'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Promocao'
        end
        item
          Visible = True
          ItemName = 'dxBarButton8'
        end
        item
          Visible = True
          ItemName = 'Cad_Controle_Alteracao_Preco'
        end>
    end
    object dxbrsbtmOutrosFinanceiros: TdxBarSubItem
      Caption = 'Outros Financeiros'
      Category = 0
      Visible = ivAlways
      ImageIndex = 99
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Cartao_Credito'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Banco'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Moeda'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Tabela_Preco'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Plano_Contas'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Centro_Custo'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Modalidade_Cobranca'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Cad_Cobranca'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_PSP'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Maquina_Cartao'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Formula'
        end>
    end
    object dxbrsbtmOutroGrande: TdxBarSubItem
      Caption = 'Outros'
      Category = 0
      Description = 'Outros com bot'#245'es grandes'
      Visible = ivAlways
      ImageIndex = 99
      ItemLinks = <>
      ItemOptions.Size = misLarge
    end
    object dxbrsbtmOutrosPequeno: TdxBarSubItem
      Caption = 'Outros'
      Category = 0
      Description = 'Outros com bot'#245'es pequenos'
      Visible = ivAlways
      ImageIndex = 99
      ItemLinks = <>
    end
    object dxRibbonGalleryItem1: TdxRibbonGalleryItem
      Caption = 'Configura'#231#245'es'
      Category = 0
      Visible = ivAlways
      ImageIndex = 90
      GalleryFilter.Categories = <>
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxbrbtnact_Sis_Impressoes'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Agendar_Envio'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Rel_Gerador'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Sis_Layout_Grid'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Sis_Conf_INI'
        end>
      ItemOptions.Size = misLarge
    end
    object dxSkinChooserGalleryItem1: TdxSkinChooserGalleryItem
      Caption = 'Skin'
      Category = 0
      Visible = ivAlways
      VisibleLookAndFeelStyles = [lfsFlat, lfsStandard, lfsUltraFlat, lfsNative, lfsOffice11, lfsSkin]
      OnSkinChanged = dxSkinChooserGalleryItem1SkinChanged
      ItemLinks = <>
      ItemOptions.Size = misLarge
    end
    object dxbrbtnSalvarSkin: TdxBarButton
      Caption = 'Salvar Skin'
      Category = 0
      Hint = 'Salvar Skin'
      Visible = ivAlways
      ImageIndex = 112
      OnClick = dxbrbtnSalvarSkinClick
    end
    object dxbrbtnResetarSkin: TdxBarButton
      Caption = 'Resetar Skin'
      Category = 0
      Hint = 'Resetar Skin'
      Visible = ivAlways
      ImageIndex = 111
      LargeImageIndex = 111
      OnClick = dxbrbtnResetarSkinClick
    end
    object barlblStyleRibbon: TcxBarEditItem
      Caption = 'Style Menu'
      Category = 0
      Hint = 'Style Menu'
      Visible = ivAlways
      PropertiesClassName = 'TcxComboBoxProperties'
      Properties.Items.Strings = (
        'rs2007'
        'rs2010'
        'rs2013'
        'rs2016'
        'rs2016Tablet'
        'rs2019')
      Properties.OnChange = barlblStyleRibbonPropertiesChange
    end
    object barlblDesabilitarAero: TcxBarEditItem
      Caption = 'Desabilitar Efeito'
      Category = 0
      Hint = 'Desabilitar Efeito'
      Visible = ivAlways
      ShowCaption = True
      Width = 0
      PropertiesClassName = 'TcxCheckBoxProperties'
      Properties.ImmediatePost = True
      Properties.NullStyle = nssUnchecked
      Properties.OnChange = barlblDesabilitarAeroPropertiesChange
    end
    object barlblSkinRibbon: TcxBarEditItem
      Caption = 'Skin apenas menu'
      Category = 0
      Hint = 'Skin apenas menu'
      Visible = ivAlways
      ShowCaption = True
      Width = 0
      PropertiesClassName = 'TcxCheckBoxProperties'
      Properties.ImmediatePost = True
      Properties.NullStyle = nssUnchecked
      Properties.OnChange = barlblSkinRibbonPropertiesChange
    end
    object dxbrbtnPersonalizar: TdxBarButton
      Caption = 'Personalizar'
      Category = 0
      Hint = 'Personalizar'
      Visible = ivAlways
      ImageIndex = 114
      LargeImageIndex = 114
    end
    object dxbrsbtmOutrosCadastros: TdxBarSubItem
      Caption = 'Outros Cadastros'
      Category = 0
      Visible = ivAlways
      ImageIndex = 99
      LargeImageIndex = 99
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Cidade'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Estado'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Regiao'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Pais'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Classificacao'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Veiculo'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Seguradora'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Equipamento'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Tipo_Equipamento'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Mesa'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Comanda'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Setor'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Motivo'
        end
        item
          Visible = True
          ItemName = 'dxlbtnact_Cad_Impressora'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Turno'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Feriado'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Tipo_Ingresso'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Assunto_Email'
        end>
      ItemOptions.Size = misNormal
    end
    object dxBarSubItem1: TdxBarSubItem
      Caption = 'Outras Ferramentas'
      Category = 0
      Description = 'Outras Ferramentas'
      Visible = ivAlways
      ImageIndex = 99
      LargeImageIndex = 99
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxbrbtnact_Mov_Pedido_Juntar'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Mov_Pedidos_Fat_NF'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton1'
        end>
    end
    object cxBarLinguas: TcxBarEditItem
      Caption = 'Tradutor'
      Category = 0
      Hint = 'Tradutor'
      Visible = ivAlways
      Glyph.SourceDPI = 96
      Glyph.Data = {
        89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
        610000001974455874536F6674776172650041646F626520496D616765526561
        647971C9653C0000000A744558745469746C65004D61703B3403ED580000025C
        49444154785E7593BB6B145118C57FB32FF7611277D13CC4F824898A2412D8C2
        14460CF81FD85A88161662612336925E2C2D522962AC4D914A5003BE100463A5
        4465F3C0601E9BDD64776777E67E9FC9BD262B01CF70391F770EE79EEFBB33DE
        D389E957914864180754155780DAC76EE2B62D5B8D31E1D4D5CBF911C69E7D50
        075171A4225BB53816DDB5DCFEC3276F1548C4C488751CFFBC4C5B2A466E6F1C
        F05085E58D3A7E4340153FD49D845706DB314600BC98B1061EE944946C3ACEE2
        D273E6161ED1DD758D4CA69764324A267D9C85559F8D7A080A625B30CE203406
        51219B89B3547CC95A799C818143FCF8F998B9451F3170F4F01D32C93CA56A00
        80288446018818A3A8B868DF66C6E8E84AB1529BA5B5A3C689BE16F6B727995F
        78414B3246772EC5965E449B2D8446302E16F57A48A551A71216110CABBA4A3C
        BD8778FD236FDEDFA47FE0014128888209CDF60C0C22820AF4F5DCE6D3BB7BA8
        A63970AC4CAACDE007218D7A03911EAB3106541423B2DD82A0C0EC528D6C36CF
        C885492E5D9CC4FF3D44792542A31152F86A3873FA16A108227F13B81978D640
        4459AB067C2994982E9429551B9C3A79835F3351D478F8552591C85158AA118A
        A2A2BBAE51C032A00AF32B357A0F1EA1B21EA55A8C91DB9727124DE107257B98
        E00C9A09947F811FB88FABB3F33CA5F97E86864629D702C409516DCE20661D55
        DC703C400445295602CE0EDE45D5A31E2ADF172B1851502BB166B605E7E471FD
        5C279EE759773CF0ACB68991A3ADE0B103D94EB0B1BEFE7AF4FEC4B0355701CB
        8AA82D50BB704CB30E1AFE141078400A707FD0FFB1FB9D0201E0FF01CD5DD1FF
        57574B260000000049454E44AE426082}
      PropertiesClassName = 'TcxComboBoxProperties'
      Properties.Items.Strings = (
        'Portugues'
        'Chin'#234's'
        'Ingl'#234's')
    end
    object dxBarButton2: TdxBarButton
      Caption = 'Conex'#245'es'
      Category = 0
      Hint = 'Conex'#245'es'
      Visible = ivAlways
    end
    object dxBarLargeButton6: TdxBarLargeButton
      Category = 0
      Visible = ivAlways
      SyncImageIndex = False
      ImageIndex = 103
    end
    object dxBarButton3: TdxBarButton
      Category = 0
      Visible = ivAlways
    end
    object dxBarSubItem2: TdxBarSubItem
      Caption = 'Outras Configura'#231#245'es'
      Category = 0
      Visible = ivAlways
      ImageIndex = 114
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Cad_Atualizar_Dados'
        end
        item
          Visible = True
          ItemName = 'dxbrlrgbtnact_Cad_Estacao_PDV'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Usu_Perfil'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Sis_Senha_Solicitacao'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Senha_Liberacao'
        end>
    end
    object dxBarButton6: TdxBarButton
      Category = 0
      Visible = ivAlways
    end
    object dxBarSubItem3: TdxBarSubItem
      Caption = 'Reforma Tribut'#225'ria'
      Category = 0
      Visible = ivAlways
      ImageIndex = 99
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_CST'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Class_Trib'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Cred_Presumido'
        end
        item
          Visible = True
          ItemName = 'dxBarButton7'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Anexo'
        end
        item
          Visible = True
          ItemName = 'dxbrbtnact_Cad_Regra_Tributaria'
        end>
    end
    object dxlbtnact_Cad_Banco: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Cartao_Credito: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_CEST: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_CFOP: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Cidade: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Classificacao: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Cliente: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Cliente_Grupo: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Colaborador: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Complemento: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Conta: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Conta_Bancaria: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Empresa: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Equipamento: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Especie_Moeda: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
      SyncImageIndex = False
      ImageIndex = 91
    end
    object dxlbtnact_Cad_Estado: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Forma_Pagto: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Fornecedor: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Gondola: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Grupo_Tributos: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Impressora: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Mesa: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Modo_Preparo: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Natureza_Operacao: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_NCM: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Pessoa: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Plano_Contas: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Prod_Grupo: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Prod_Marca: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Prod_Sub_Grupo: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Produto: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Regiao: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Seguradora: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Senha_Liberacao: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Setor: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Situacao: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Tabela_Preco: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Tecnico: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Tipo_Equipamento: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Transportador: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Unidade_Medida: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Usu_Perfil: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Usuario: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Veiculo: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Vendedor: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Carga_Balanca: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Cad_Motivo: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxbrlrgbtnact_Cad_Parentesco: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Modalidade_Cobranca: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Cobranca: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Moeda: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Pais: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Tipo_Outras: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxBarLargeButton4: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Comprador: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Turno: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Feriado: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Tipo_Ingresso: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Assunto_Email: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Centro_Custo: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtn2: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_PSP: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Ajuste_Fiscal: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Atualizar_Dados: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Sabor: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Estacao_PDV: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Maquina_Cartao: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Tipo_Variacao: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxBarLargeButton_Cad_Tipo_Atributo: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxBarLargeButton_Cad_Atributo: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Promocao: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Formula: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_CST: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Class_Trib: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Regra_Tributaria: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Comanda: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Cred_Presumido: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Ind_Operacao: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Anexo: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxBarLargeButton10: TdxBarLargeButton
      Category = 1
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Banco: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Cartao_Credito: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_CEST: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_CFOP: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Cidade: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Classificacao: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Cliente: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Cliente_Grupo: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Colaborador: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Complemento: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Conta: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Conta_Bancaria: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Empresa: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Equipamento: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Especie_Moeda: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Estado: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Forma_Pagto: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Fornecedor: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Gondola: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Grupo_Tributos: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Impressora: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Mesa: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Modo_Preparo: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Natureza_Operacao: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_NCM: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Pessoa: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Plano_Contas: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Prod_Grupo: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Prod_Marca: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Prod_Sub_Grupo: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Produto: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Regiao: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Seguradora: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Senha_Liberacao: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Setor: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Situacao: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Tabela_Preco: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Tecnico: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Tipo_Equipamento: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Transportador: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Unidade_Medida: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Usuario: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Veiculo: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Vendedor: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Usu_Perfil: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Acerto_Estoque: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Carga_Balanca: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Motivo: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Parentesco: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Modalidade_Cobranca: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Cobranca: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Moeda: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Pais: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Tipo_Outras: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxBarButton1: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Comprador: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Turno: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Feriado: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Tipo_Ingresso: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Assunto_Email: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Intermediador: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Centro_Custo: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Grupo_Complemento: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_PSP: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Ajuste_Fiscal: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Atualizar_Dados: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Sabor: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Estacao_PDV: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Maquina_Cartao: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Tipo_Variacao: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxBarButton_Cad_Tipo_Atributo: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxBarButton_Cad_Atributo: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Promocao: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object Cad_Controle_Alteracao_Preco: TdxBarButton
      Caption = 'Controle Altera'#231#227'o de Pre'#231'o'
      Category = 2
      Hint = 'Controle Altera'#231#227'o de Pre'#231'o'
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Formula: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_CST: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Class_Trib: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Regra_Tributaria: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Comanda: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Cred_Presumido: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxBarButton7: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Anexo: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxBarButton8: TdxBarButton
      Category = 2
      Visible = ivAlways
    end
    object dxlbtnact_Mov_Manifestacao_Destinatario: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Manifesto_Eletronico_MDFe: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_NFCe: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Nota_Fiscal_Emitida: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Nota_Fiscal_Inutilizada: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Nota_Fiscal_Pendente: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Nota_Fiscal_Recebida: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Nota_Fiscal_Servico: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Sintegra: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Sped_Fiscal: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Sped_Pis_Cofins: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Exportar_XML: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Conhecimento_Transp: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxbrlrgbtnact_Cad_Sped_Pis_Cofins_Contas: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Conf_SAT: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_GNRE: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
    end
    object dxBarLargeButton7: TdxBarLargeButton
      Category = 3
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Conhecimento_Transp: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Exportar_XML: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Manifestacao_Destinatario: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Manifesto_Eletronico_MDFe: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_NFCe: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Nota_Fiscal_Emitida: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Nota_Fiscal_Inutilizada: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Nota_Fiscal_Pendente: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Nota_Fiscal_Recebida: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Nota_Fiscal_Servico: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Sintegra: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Sped_Fiscal: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Sped_Pis_Cofins: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Sped_Pis_Cofins_Contas: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Conf_SAT: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_GNRE: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxbrbtn2: TdxBarButton
      Category = 4
      Visible = ivAlways
    end
    object dxlbtnact_Mov_Boleto: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
      SyncImageIndex = False
      ImageIndex = 66
    end
    object dxlbtnact_Mov_Bordero_Comp_Cartao: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Bordero_Deposito: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Bordero_Negociacao: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Bordero_Pagamento: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Bordero_Recebimento: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Bordero_Residuo: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Cheque_Emitido: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Cheque_Recebido: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_DRE: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Fechamento_Caixa: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Movimento_Conta: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Movimento_Plano_Contas: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Pagamento: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Plano_Contas_Extrato: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Recebimento: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Saldo_Plano_Contas: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Bordero_Comissao: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
    end
    object dxBarLargeButton3: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Saldo_Conta: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Fechamento_UP: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
    end
    object dxbrlrgbtn3: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_PIX_Cobranca: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Stone_Cobranca: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Conciliacao_Bancaria: TdxBarLargeButton
      Category = 5
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Boleto: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Bordero_Comp_Cartao: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Bordero_Deposito: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Bordero_Negociacao: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Bordero_Pagamento: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Bordero_Recebimento: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Bordero_Residuo: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Cheque_Emitido: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Cheque_Recebido: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_DRE: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Fechamento_Caixa: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Movimento_Conta: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Movimento_Plano_Contas: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Pagamento: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Plano_Contas_Extrato: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Recebimento: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Saldo_Plano_Contas: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Bordero_Comissao: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Bordero_Mensalista: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Saldo_Conta: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Fechamento_UP: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_PIX: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_PIX_Cobranca: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Stone_Cobranca: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Conciliacao_Bancaria: TdxBarButton
      Category = 6
      Visible = ivAlways
    end
    object dxlbtnact_Mov_Carga: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Carga_Coleta: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Devolucao: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Inventario_Estoque: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Lote_Producao: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Ordem_Producao: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Ordem_Servico: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Pedido_Compra: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Pedido_Venda: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Pedido_Entrega: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxBarLargeButton1: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Pedido_Juntar: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Pedidos_Fat_NF: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Devolucao_Vasilhame: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Outras_Movimentacoes: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtn1: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Transf_Estoque: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Precificacao: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Restaurante: TdxBarLargeButton
      Caption = 'Controle de Mesas'
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Manutencao_Veiculo: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Ingresso: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Portaria: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Entregas_Futura: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_PDV: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Cotacao: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxBarLargeButton8: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxBarLargeButton9: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxBarLargeButton11: TdxBarLargeButton
      Category = 7
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Carga: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Carga_Coleta: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Devolucao: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Inventario_Estoque: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Lote_Producao: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Ordem_Producao: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Ordem_Servico: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Pedido_Compra: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Pedido_Venda: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Pedido_Entrega: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Historico_Ligacoes: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Pedido_Juntar: TdxBarButton
      Caption = 'Unificar Pedidos'
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Pedidos_Fat_NF: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Devolucao_Vasilhame: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Outras_Movimentacoes: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtn1: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Transf_Estoque: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Precificacao: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Manutencao_Veiculo: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Ingresso: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Portaria: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Entregas_Futura: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_PDV: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Cotacao: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxBarButton4: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxBarButton5: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxBarButton9: TdxBarButton
      Category = 8
      Visible = ivAlways
    end
    object dxlbtnact_Rel_Gerador: TdxBarLargeButton
      Category = 9
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxBarLargeButton2: TdxBarLargeButton
      Category = 9
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Sis_Fast_Report: TdxBarLargeButton
      Category = 9
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Sis_Impressoes: TdxBarLargeButton
      Category = 9
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxbrbtnact_Cad_Agendar_Envio: TdxBarButton
      Category = 10
      Visible = ivAlways
    end
    object dxbrbtnact_Rel_Gerador: TdxBarButton
      Category = 10
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Fast_Report: TdxBarButton
      Category = 10
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Impressoes: TdxBarButton
      Category = 10
      Visible = ivAlways
    end
    object dxlbtnact_Sis_Sair: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Conf_Formulario: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Licencas: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Mov_Auditoria: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Sis_Backup: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Sis_Conf_INI: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Sis_Controle_Versao: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Sis_Layout_Grid: TdxBarLargeButton
      Category = 11
      Visible = ivNever
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Sis_Logoff: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Conf_Script_SQL: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
      AllowAllUp = True
      AutoGrayScale = False
    end
    object dxlbtnact_Sis_Analise: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxlbtnact_Sis_Gerador_SQL: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Sis_UniSped: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Sis_Campos_Personalizaveis: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Sis_Sequencia: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Sis_Registro_Utilizado: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Sis_Trocar_Empresa: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Sis_Erro_Mov_Estoque: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Sis_Pag_Licenca: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Gatilho: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Sis_Alterar_Senha: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Sis_Senha_Solicitacao: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Sis_Informacoes_UP: TdxBarLargeButton
      Category = 11
      Visible = ivAlways
    end
    object dxbrbtnact_Licencas: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Auditoria: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Backup: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Conf_INI: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Controle_Versao: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Layout_Grid: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Logoff: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Sair: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Registro_Utilizado: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Analise: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Gerador_SQL: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_UniSped: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Campos_Personalizaveis: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Sequencia: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Trocar_Empresa: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Erro_Mov_Estoque: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Pag_Licenca: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Gatilho: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Alterar_Senha: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Senha_Solicitacao: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Sis_Informacoes_UP: TdxBarButton
      Category = 12
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Apartamento: TdxBarButton
      Category = 13
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Tipo_Apto: TdxBarButton
      Category = 13
      Visible = ivAlways
    end
    object dxbrbtnact_Cad_Tipo_Hospedagem: TdxBarButton
      Category = 13
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Hospedagem: TdxBarButton
      Category = 13
      Visible = ivAlways
    end
    object dxbrbtnact_Mov_Reserva: TdxBarButton
      Category = 13
      Visible = ivAlways
    end
    object dxbrbtnCosumo: TdxBarButton
      Caption = 'Consumo'
      Category = 13
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Apartamento: TdxBarLargeButton
      Category = 14
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Cad_Tipo_Apto: TdxBarLargeButton
      Category = 14
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Hospedagem: TdxBarLargeButton
      Category = 14
      Visible = ivAlways
    end
    object dxBarLargeButton5: TdxBarLargeButton
      Category = 14
      Visible = ivAlways
    end
    object dxbrlrgbtnact_Mov_Reserva: TdxBarLargeButton
      Category = 14
      Visible = ivAlways
    end
    object dxbrlrgbtnConsumo: TdxBarLargeButton
      Caption = 'Consumo'
      Category = 14
      Visible = ivAlways
    end
  end
end
