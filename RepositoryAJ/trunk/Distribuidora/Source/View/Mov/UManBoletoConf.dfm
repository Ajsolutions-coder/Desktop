inherited FrmManBoletoConf: TFrmManBoletoConf
  Caption = 'Manuten'#231#227'o de Boletos - Configura'#231#227'o'
  ClientHeight = 638
  ClientWidth = 791
  ExplicitWidth = 797
  ExplicitHeight = 667
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 592
    Width = 791
    ExplicitTop = 592
    ExplicitWidth = 791
    object lblNomeBoleto: TLabel [0]
      Left = 2
      Top = 2
      Width = 380
      Height = 42
      Align = alLeft
      AutoSize = False
      FocusControl = dbedtBOLC_LOCAL_PAG
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
      WordWrap = True
    end
    inherited btnFechar: TBitBtn
      Left = 659
      ExplicitLeft = 659
    end
    inherited btnCancelar: TBitBtn
      Left = 530
      ExplicitLeft = 530
    end
    inherited btnConfirmar: TBitBtn
      Left = 658
      ExplicitLeft = 658
    end
  end
  inherited pnlDados: TPanel
    Width = 791
    Height = 592
    ParentFont = False
    ExplicitWidth = 791
    ExplicitHeight = 592
    inherited pgcManutencao: TPageControl
      Width = 787
      Height = 588
      ActivePage = tsSicredi
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitWidth = 787
      ExplicitHeight = 588
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 779
        ExplicitHeight = 560
        inherited pnlDadosPrincipais: TPanel
          Width = 779
          Height = 560
          ParentFont = False
          ExplicitWidth = 779
          ExplicitHeight = 560
          object grpConvenio: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 769
            Height = 102
            Align = alTop
            Caption = '| Conv'#234'nio |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            object lbl9: TLabel
              Left = 108
              Top = 57
              Width = 77
              Height = 13
              Caption = 'C'#243'digo Cedente'
              FocusControl = dbedtBOLC_CEDENTE_COD
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl10: TLabel
              Left = 63
              Top = 14
              Width = 65
              Height = 13
              Caption = 'C'#243'digo Banco'
              FocusControl = dbedtBOLC_BANCO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl11: TLabel
              Left = 134
              Top = 14
              Width = 29
              Height = 13
              Caption = 'Banco'
              FocusControl = dbedtBOLC_BANCO_NOME
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 631
              Top = 57
              Width = 39
              Height = 13
              Caption = 'Carteira'
              FocusControl = dbedtBOLC_CARTEIRA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl13: TLabel
              Left = 337
              Top = 57
              Width = 38
              Height = 13
              Caption = 'Ag'#234'ncia'
              FocusControl = dbedtBOLC_CEDENTE_AGENCIA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl14: TLabel
              Left = 446
              Top = 57
              Width = 29
              Height = 13
              Caption = 'Conta'
              FocusControl = dbedtBOLC_CEDENTE_CONTA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl15: TLabel
              Left = 9
              Top = 57
              Width = 45
              Height = 13
              Caption = 'Conv'#234'nio'
              FocusControl = dbedtBOLC_CEDENTE_CONVENIO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 710
              Top = 57
              Width = 46
              Height = 13
              Caption = 'Esp. Doc.'
              FocusControl = dbedtBOLC_ESPECIE_DOC
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 416
              Top = 57
              Width = 15
              Height = 13
              Caption = 'Dig'
              FocusControl = dbedtBOLC_CEDENTE_AGENCIA_DIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 545
              Top = 57
              Width = 15
              Height = 13
              Caption = 'Dig'
              FocusControl = dbedtBOLC_CEDENTE_CONTA_DIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 677
              Top = 57
              Width = 20
              Height = 13
              Caption = 'Var.'
              FocusControl = dbedtBOLC_VARIACAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 392
              Top = 14
              Width = 62
              Height = 13
              Caption = 'Tipo Carteira'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 586
              Top = 14
              Width = 33
              Height = 13
              Caption = 'Layout'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 10
              Top = 14
              Width = 34
              Height = 13
              Caption = 'Padr'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 489
              Top = 14
              Width = 54
              Height = 13
              Caption = 'Modalidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 662
              Top = 14
              Width = 69
              Height = 13
              Caption = 'Resp. Emiss'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 199
              Top = 57
              Width = 59
              Height = 13
              Caption = 'Transmiss'#227'o'
              FocusControl = dbedtBOLC_CEDENTE_TRANSMISSAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label12: TLabel
              Left = 575
              Top = 57
              Width = 50
              Height = 13
              Caption = 'AG/CC Dig'
              FocusControl = dbedtBOLC_AG_CONTA_DIG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtBOLC_CEDENTE_COD: TcxDBTextEdit
              Left = 108
              Top = 73
              DataBinding.DataField = 'BOLC_CEDENTE_COD'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 16
              Width = 85
            end
            object dbedtBOLC_BANCO: TcxDBTextEdit
              Left = 63
              Top = 30
              DataBinding.DataField = 'BOLC_BANCO'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 65
            end
            object dbedtBOLC_BANCO_NOME: TcxDBTextEdit
              Left = 134
              Top = 30
              DataBinding.DataField = 'BOLC_BANCO_NOME'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 6
              Width = 252
            end
            object dbedtBOLC_CARTEIRA: TcxDBTextEdit
              Left = 631
              Top = 73
              DataBinding.DataField = 'BOLC_CARTEIRA'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 13
              Width = 40
            end
            object dbedtBOLC_CEDENTE_AGENCIA: TcxDBTextEdit
              Left = 337
              Top = 73
              DataBinding.DataField = 'BOLC_CEDENTE_AGENCIA'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 8
              Width = 73
            end
            object dbedtBOLC_CEDENTE_CONTA: TcxDBTextEdit
              Left = 446
              Top = 73
              DataBinding.DataField = 'BOLC_CEDENTE_CONTA'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 10
              Width = 93
            end
            object dbedtBOLC_CEDENTE_CONVENIO: TcxDBTextEdit
              Left = 9
              Top = 73
              DataBinding.DataField = 'BOLC_CEDENTE_CONVENIO'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 7
              Width = 93
            end
            object dbedtBOLC_ESPECIE_DOC: TcxDBTextEdit
              Left = 711
              Top = 73
              DataBinding.DataField = 'BOLC_ESPECIE_DOC'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 15
              Width = 45
            end
            object dbedtBOLC_CEDENTE_AGENCIA_DIG: TcxDBTextEdit
              Left = 416
              Top = 73
              DataBinding.DataField = 'BOLC_CEDENTE_AGENCIA_DIG'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 9
              Width = 24
            end
            object dbedtBOLC_CEDENTE_CONTA_DIG: TcxDBTextEdit
              Left = 545
              Top = 73
              DataBinding.DataField = 'BOLC_CEDENTE_CONTA_DIG'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 11
              Width = 24
            end
            object dbedtBOLC_VARIACAO: TcxDBTextEdit
              Left = 677
              Top = 73
              DataBinding.DataField = 'BOLC_VARIACAO'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 14
              Width = 28
            end
            object dbcbbBOLC_TIPO_CARTEIRA: TJvDBComboBox
              Left = 392
              Top = 30
              Width = 91
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'BOLC_TIPO_CARTEIRA'
              DataSource = DMBoleto.dsTB_BOLETO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'SIMPLES'
                'REGISTRADA')
              ParentFont = False
              TabOrder = 1
              Values.Strings = (
                'S'
                'R')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbBOLC_LAYOUT_CONV: TJvDBComboBox
              Left = 586
              Top = 30
              Width = 71
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'BOLC_LAYOUT_CONV'
              DataSource = DMBoleto.dsTB_BOLETO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'CNAB400'
                'CNAB240')
              ParentFont = False
              TabOrder = 3
              Values.Strings = (
                '400'
                '240')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbBOLC_PADRAO: TJvDBComboBox
              Left = 10
              Top = 30
              Width = 47
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'BOLC_PADRAO'
              DataSource = DMBoleto.dsTB_BOLETO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'SIM'
                'N'#195'O')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbBOLC_MODALIDADE: TJvDBComboBox
              Left = 489
              Top = 30
              Width = 91
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'BOLC_MODALIDADE'
              DataSource = DMBoleto.dsTB_BOLETO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'SIMPLES'
                'VINCULADA'
                'CAUCIONADA'
                'DESCONTADA'
                'VENDOR')
              ParentFont = False
              TabOrder = 2
              Values.Strings = (
                'S'
                'V'
                'C'
                'D'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbBOLC_RESPONSAVEL_EMISSAO: TJvDBComboBox
              Left = 662
              Top = 30
              Width = 94
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'BOLC_RESPONSAVEL_EMISSAO'
              DataSource = DMBoleto.dsTB_BOLETO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'CLIENTE'
                'BANCO'
                'REEMITE'
                'N'#195'O REEMITE')
              ParentFont = False
              TabOrder = 4
              Values.Strings = (
                'C'
                'B'
                'R'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtBOLC_CEDENTE_TRANSMISSAO: TcxDBTextEdit
              Left = 199
              Top = 73
              DataBinding.DataField = 'BOLC_CEDENTE_TRANSMISSAO'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 17
              Width = 132
            end
            object dbedtBOLC_AG_CONTA_DIG: TcxDBTextEdit
              Left = 575
              Top = 73
              DataBinding.DataField = 'BOLC_AG_CONTA_DIG'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 12
              Width = 50
            end
          end
          object grpEndereco: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 179
            Width = 769
            Height = 101
            Align = alTop
            Caption = '| Endere'#231'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object lbl16: TLabel
              Left = 10
              Top = 15
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              FocusControl = dbedtBOLC_CEDENTE_ENDERECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl17: TLabel
              Left = 519
              Top = 15
              Width = 65
              Height = 13
              Caption = 'Complemento'
              FocusControl = dbedtBOLC_CEDENTE_COMPL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl18: TLabel
              Left = 427
              Top = 15
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              FocusControl = dbedtBOLC_CEDENTE_NUMERO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl19: TLabel
              Left = 10
              Top = 55
              Width = 28
              Height = 13
              Caption = 'Bairro'
              FocusControl = dbedtBOLC_CEDENTE_BAIRRO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl20: TLabel
              Left = 279
              Top = 55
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
            object lbl21: TLabel
              Left = 667
              Top = 55
              Width = 19
              Height = 13
              Caption = 'CEP'
              FocusControl = dbedtBOLC_CEDENTE_CEP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl22: TLabel
              Left = 619
              Top = 55
              Width = 13
              Height = 13
              Caption = 'UF'
              FocusControl = dbedtBOLC_CEDENTE_CEP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtBOLC_CEDENTE_ENDERECO: TcxDBTextEdit
              Left = 10
              Top = 31
              DataBinding.DataField = 'BOLC_CEDENTE_ENDERECO'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 411
            end
            object dbedtBOLC_CEDENTE_COMPL: TcxDBTextEdit
              Left = 519
              Top = 31
              DataBinding.DataField = 'BOLC_CEDENTE_COMPL'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 2
              Width = 237
            end
            object dbedtBOLC_CEDENTE_NUMERO: TcxDBTextEdit
              Left = 427
              Top = 31
              DataBinding.DataField = 'BOLC_CEDENTE_NUMERO'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 1
              Width = 82
            end
            object dbedtBOLC_CEDENTE_BAIRRO: TcxDBTextEdit
              Left = 10
              Top = 71
              DataBinding.DataField = 'BOLC_CEDENTE_BAIRRO'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 3
              Width = 264
            end
            object dbedtBOLC_CEDENTE_CEP: TcxDBTextEdit
              Left = 667
              Top = 71
              DataBinding.DataField = 'BOLC_CEDENTE_CEP'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 6
              Width = 89
            end
            object dbedtBOLC_CEDENTE_CIDADE: TcxDBTextEdit
              Left = 280
              Top = 71
              DataBinding.DataField = 'BOLC_CEDENTE_CIDADE'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 4
              Width = 333
            end
            object dbedtBOLC_CEDENTE_UF: TcxDBTextEdit
              Left = 619
              Top = 71
              DataBinding.DataField = 'BOLC_CEDENTE_UF'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 5
              Width = 41
            end
          end
          object grpObservacao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 286
            Width = 331
            Height = 158
            Align = alLeft
            Caption = '| Mensagem Boleto |'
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
            TabOrder = 3
            object lbl26: TLabel
              Left = 9
              Top = 20
              Width = 96
              Height = 13
              Caption = 'Local de Pagamento'
              FocusControl = dbedtBOLC_LOCAL_PAG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 221
              Top = 20
              Width = 53
              Height = 13
              Caption = 'Tipo Boleto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl27: TLabel
              Left = 10
              Top = 62
              Width = 99
              Height = 13
              Caption = 'Mensagem do Boleto'
              FocusControl = dbedtBOLC_LOCAL_PAG
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbmmoBOLC_MENSAGEM: TcxDBMemo
              AlignWithMargins = True
              Left = 10
              Top = 79
              Margins.Left = 5
              Margins.Right = 5
              Margins.Bottom = 1
              Align = alBottom
              DataBinding.DataField = 'BOLC_MENSAGEM'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 73
              Width = 311
            end
            object dbedtBOLC_LOCAL_PAG: TcxDBTextEdit
              Left = 9
              Top = 35
              DataBinding.DataField = 'BOLC_LOCAL_PAG'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 207
            end
            object dbcbbBOLC_TIPO: TJvDBComboBox
              Left = 221
              Top = 35
              Width = 100
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'BOLC_TIPO'
              DataSource = DMBoleto.dsTB_BOLETO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'A4'
                'CARN'#202
                'FATURA'
                'FATURA 2'
                'NOVO'
                'ALPHA'
                'PAG F'#193'CIL')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'C'
                'F'
                'R'
                'N'
                'L'
                'P')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbBOLC_TIPOChange
            end
          end
          object grpCaminho: TGroupBox
            AlignWithMargins = True
            Left = 342
            Top = 286
            Width = 432
            Height = 158
            Align = alClient
            Caption = '| Patch |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
            DesignSize = (
              432
              158)
            object lbl28: TLabel
              Left = 9
              Top = 21
              Width = 87
              Height = 13
              Caption = 'Caminho Remessa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl29: TLabel
              Left = 9
              Top = 63
              Width = 83
              Height = 13
              Caption = 'Caminho Retorno'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl30: TLabel
              Left = 9
              Top = 105
              Width = 90
              Height = 13
              Caption = 'Caminho Logotipos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 350
              Top = 63
              Width = 63
              Height = 13
              Anchors = [akTop, akRight]
              Caption = #218'lt. Remessa'
              FocusControl = dbedtBOLC_ULT_REMESSA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 390
              Top = 20
              Width = 20
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Ext.'
              FocusControl = dbedtBOLC_EXT_REMESSA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 310
              Top = 20
              Width = 73
              Height = 13
              Caption = 'Nome Remessa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtBOLC_CAMINHO_REMESSA: TJvDBComboEdit
              Left = 9
              Top = 36
              Width = 295
              Height = 21
              CharCase = ecUpperCase
              DataField = 'BOLC_CAMINHO_REMESSA'
              DataSource = DMBoleto.dsTB_BOLETO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageKind = ikEllipsis
              Anchors = [akLeft, akTop, akRight]
              ParentFont = False
              TabOrder = 0
              OnButtonClick = dbedtBOLC_CAMINHO_REMESSAButtonClick
            end
            object dbedtBOLC_CAMINHO_RETORNO: TJvDBComboEdit
              Left = 9
              Top = 79
              Width = 335
              Height = 21
              CharCase = ecUpperCase
              DataField = 'BOLC_CAMINHO_RETORNO'
              DataSource = DMBoleto.dsTB_BOLETO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageKind = ikEllipsis
              Anchors = [akLeft, akTop, akRight]
              ParentFont = False
              TabOrder = 3
              OnButtonClick = dbedtBOLC_CAMINHO_RETORNOButtonClick
            end
            object dbedtBOLC_CAMINHO_LOGO: TJvDBComboEdit
              Left = 9
              Top = 121
              Width = 410
              Height = 21
              CharCase = ecUpperCase
              DataField = 'BOLC_CAMINHO_LOGO'
              DataSource = DMBoleto.dsTB_BOLETO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageKind = ikEllipsis
              Anchors = [akLeft, akTop, akRight]
              ParentFont = False
              TabOrder = 5
              OnButtonClick = dbedtBOLC_CAMINHO_LOGOButtonClick
            end
            object dbedtBOLC_ULT_REMESSA: TcxDBTextEdit
              Left = 350
              Top = 79
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'BOLC_ULT_REMESSA'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 4
              Width = 69
            end
            object dbedtBOLC_EXT_REMESSA: TcxDBTextEdit
              Left = 390
              Top = 36
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'BOLC_EXT_REMESSA'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.ReadOnly = False
              TabOrder = 2
              Width = 29
            end
            object dbcbbBOLC_NOME_REMESSA: TJvDBComboBox
              Left = 310
              Top = 36
              Width = 74
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'BOLC_NOME_REMESSA'
              DataSource = DMBoleto.dsTB_BOLETO_CONF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'PADR'#195'O'
                'CC M'#202'S DIA')
              ParentFont = False
              TabOrder = 1
              Values.Strings = (
                'P'
                'C')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object pnlValores: TPanel
            Left = 2
            Top = 447
            Width = 775
            Height = 111
            Align = alBottom
            BevelOuter = bvNone
            Caption = 'pnlValores'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 5
            object Panel1: TPanel
              Left = 589
              Top = 0
              Width = 186
              Height = 111
              Align = alClient
              BevelOuter = bvNone
              Caption = 'Panel1'
              ShowCaption = False
              TabOrder = 4
              object grpMulta: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 180
                Height = 56
                Align = alTop
                Caption = '| Multa |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                object lbl25: TLabel
                  Left = 58
                  Top = 14
                  Width = 24
                  Height = 13
                  Caption = 'Valor'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl36: TLabel
                  Left = 14
                  Top = 15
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
                object Label13: TLabel
                  Left = 134
                  Top = 14
                  Width = 20
                  Height = 13
                  Caption = 'Dias'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtBOLC_MULTA_VALOR: TJvDBCalcEdit
                  Left = 58
                  Top = 30
                  Width = 70
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  DecimalPlacesAlwaysShown = True
                  DataField = 'BOLC_MULTA_VALOR'
                  DataSource = DMBoleto.dsTB_BOLETO_CONF
                  EmptyIsNull = False
                end
                object dbcbbBOLC_MULTA_TIPO: TJvDBComboBox
                  Left = 14
                  Top = 31
                  Width = 38
                  Height = 19
                  Style = csOwnerDrawFixed
                  DataField = 'BOLC_MULTA_TIPO'
                  DataSource = DMBoleto.dsTB_BOLETO_CONF
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 13
                  Items.Strings = (
                    'R$'
                    '%')
                  ParentFont = False
                  TabOrder = 0
                  Values.Strings = (
                    '1'
                    '2')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                end
                object dbedtBOLC_MULTA_DIAS: TcxDBTextEdit
                  Left = 134
                  Top = 30
                  DataBinding.DataField = 'BOLC_MULTA_DIAS'
                  DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  TabOrder = 2
                  Width = 33
                end
              end
              object grpVisualizar: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 65
                Width = 180
                Height = 43
                Align = alClient
                Caption = '| Visualizar |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                object dbcbbBOLC_VISUALIZAR: TJvDBComboBox
                  Left = 14
                  Top = 16
                  Width = 153
                  Height = 19
                  Style = csOwnerDrawFixed
                  DataField = 'BOLC_VISUALIZAR'
                  DataSource = DMBoleto.dsTB_BOLETO_CONF
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 13
                  Items.Strings = (
                    'SIM'
                    'N'#195'O')
                  ParentFont = False
                  TabOrder = 0
                  Values.Strings = (
                    'S'
                    'N')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                end
              end
            end
            object grpJuros: TGroupBox
              AlignWithMargins = True
              Left = 438
              Top = 3
              Width = 148
              Height = 105
              Align = alLeft
              Caption = '| Juros |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object lbl38: TLabel
                Left = 26
                Top = 15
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
              object lbl23: TLabel
                Left = 73
                Top = 15
                Width = 24
                Height = 13
                Caption = 'Valor'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl31: TLabel
                Left = 26
                Top = 55
                Width = 83
                Height = 13
                Caption = 'Dias Ap'#243's Vencto'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbBOLC_JUROS_TIPO: TJvDBComboBox
                Left = 26
                Top = 31
                Width = 43
                Height = 19
                Style = csOwnerDrawFixed
                DataField = 'BOLC_JUROS_TIPO'
                DataSource = DMBoleto.dsTB_BOLETO_CONF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                Items.Strings = (
                  'R$'
                  '%')
                ParentFont = False
                TabOrder = 0
                Values.Strings = (
                  '1'
                  '2')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtBOLC_JUROS_VALOR: TJvDBCalcEdit
                Left = 73
                Top = 31
                Width = 56
                Height = 21
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = True
                DataField = 'BOLC_JUROS_VALOR'
                DataSource = DMBoleto.dsTB_BOLETO_CONF
                EmptyIsNull = False
              end
              object dbedtBOLC_JUROS_DIAS: TcxDBTextEdit
                Left = 26
                Top = 70
                DataBinding.DataField = 'BOLC_JUROS_DIAS'
                DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 2
                Width = 103
              end
            end
            object grpProtesto: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 137
              Height = 105
              Align = alLeft
              Caption = '| Protesto |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl35: TLabel
                Left = 27
                Top = 15
                Width = 43
                Height = 13
                Caption = 'Tipo Dias'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl41: TLabel
                Left = 27
                Top = 55
                Width = 83
                Height = 13
                Caption = 'Dias Ap'#243's Vencto'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbBOLC_PROTESTO_TIPO: TJvDBComboBox
                Left = 27
                Top = 31
                Width = 83
                Height = 19
                Style = csOwnerDrawFixed
                DataField = 'BOLC_PROTESTO_TIPO'
                DataSource = DMBoleto.dsTB_BOLETO_CONF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                Items.Strings = (
                  'Corridos'
                  #218'teis')
                ParentFont = False
                TabOrder = 0
                Values.Strings = (
                  'C'
                  'U')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtBOLC_PROTESTO_DIAS: TcxDBTextEdit
                Left = 27
                Top = 70
                DataBinding.DataField = 'BOLC_PROTESTO_DIAS'
                DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 1
                Width = 83
              end
            end
            object grpAbatimento: TGroupBox
              AlignWithMargins = True
              Left = 146
              Top = 3
              Width = 139
              Height = 105
              Align = alLeft
              Caption = '| Abatimento |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object lbl32: TLabel
                Left = 26
                Top = 15
                Width = 24
                Height = 13
                Caption = 'Valor'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl34: TLabel
                Left = 26
                Top = 55
                Width = 87
                Height = 13
                Caption = 'Dias Antes Vencto'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtBOLC_ABAT_VALOR: TJvDBCalcEdit
                Left = 26
                Top = 31
                Width = 87
                Height = 21
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = True
                DataField = 'BOLC_ABAT_VALOR'
                DataSource = DMBoleto.dsTB_BOLETO_CONF
                EmptyIsNull = False
              end
              object dbedtBOLC_ABAT_DIAS: TcxDBTextEdit
                Left = 26
                Top = 70
                DataBinding.DataField = 'BOLC_ABAT_DIAS'
                DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 1
                Width = 87
              end
            end
            object grpDesconto: TGroupBox
              AlignWithMargins = True
              Left = 291
              Top = 3
              Width = 141
              Height = 105
              Align = alLeft
              Caption = '| Desconto |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object lbl24: TLabel
                Left = 27
                Top = 15
                Width = 24
                Height = 13
                Caption = 'Valor'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl33: TLabel
                Left = 27
                Top = 55
                Width = 87
                Height = 13
                Caption = 'Dias Antes Vencto'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtBOLC_DESC_VALOR: TJvDBCalcEdit
                Left = 27
                Top = 31
                Width = 87
                Height = 21
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = True
                DataField = 'BOLC_DESC_VALOR'
                DataSource = DMBoleto.dsTB_BOLETO_CONF
                EmptyIsNull = False
              end
              object dbedtBOLC_DESC_DIAS: TcxDBTextEdit
                Left = 27
                Top = 70
                DataBinding.DataField = 'BOLC_DESC_DIAS'
                DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 1
                Width = 87
              end
            end
          end
          object pnlCedente: TPanel
            Left = 2
            Top = 110
            Width = 775
            Height = 66
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 1
            object grpConta: TGroupBox
              AlignWithMargins = True
              Left = 380
              Top = 3
              Width = 392
              Height = 60
              Align = alRight
              Caption = '| Conta '#224' Movimentar |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object lbl3: TLabel
                Left = 99
                Top = 15
                Width = 38
                Height = 13
                Caption = 'Ag'#234'ncia'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl37: TLabel
                Left = 8
                Top = 15
                Width = 29
                Height = 13
                Caption = 'Conta'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl39: TLabel
                Left = 179
                Top = 15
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
              object lbl40: TLabel
                Left = 227
                Top = 15
                Width = 59
                Height = 13
                Caption = 'Nome Banco'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtBOLC_CONTA_BANCO: TcxDBTextEdit
                Left = 179
                Top = 31
                DataBinding.DataField = 'BOLC_CONTA_BANCO'
                DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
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
                StyleDisabled.TextColor = clBackground
                TabOrder = 2
                Width = 42
              end
              object edtNomeBanco: TcxTextEdit
                Left = 227
                Top = 31
                Enabled = False
                Properties.AutoSelect = False
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                StyleDisabled.TextColor = clBackground
                TabOrder = 3
                Width = 152
              end
              object dbedtBOLC_CONTA_AGENCIA: TcxDBTextEdit
                Left = 99
                Top = 31
                DataBinding.DataField = 'BOLC_CONTA_AGENCIA'
                DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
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
                StyleDisabled.TextColor = clBackground
                TabOrder = 1
                Width = 74
              end
              object dbedtBOLC_CONTA_NUMERO: TJvDBComboEdit
                Left = 8
                Top = 31
                Width = 85
                Height = 21
                DataField = 'BOLC_CONTA_NUMERO'
                DataSource = DMBoleto.dsTB_BOLETO_CONF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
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
                ParentFont = False
                TabOrder = 0
                OnButtonClick = dbedtBOLC_CONTA_NUMEROButtonClick
                OnChange = dbedtBOLC_CONTA_NUMEROChange
                OnExit = dbedtBOLC_CONTA_NUMEROExit
                OnKeyDown = dbedtBOLC_CONTA_NUMEROKeyDown
              end
            end
            object grpCedente: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 371
              Height = 60
              Align = alClient
              Caption = '| Cedente |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl1: TLabel
                Left = 10
                Top = 13
                Width = 30
                Height = 13
                Caption = 'Nome '
                FocusControl = dbedtBOLC_CEDENTE_NOME
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl8: TLabel
                Left = 264
                Top = 13
                Width = 54
                Height = 13
                Caption = 'CNPJ / CPF'
                FocusControl = dbedtBOLC_CEDENTE_CNPJ_CPF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtBOLC_CEDENTE_NOME: TcxDBTextEdit
                Left = 10
                Top = 29
                DataBinding.DataField = 'BOLC_CEDENTE_NOME'
                DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 248
              end
              object dbedtBOLC_CEDENTE_CNPJ_CPF: TcxDBTextEdit
                Left = 264
                Top = 29
                DataBinding.DataField = 'BOLC_CEDENTE_CNPJ_CPF'
                DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 1
                Width = 98
              end
            end
          end
        end
      end
      object tsConfEMail: TTabSheet
        Caption = 'Configura'#231#245'es de E-mail'
        ImageIndex = 2
        object pnlConfEmail: TPanel
          Left = 0
          Top = 0
          Width = 779
          Height = 560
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
          object lbl42: TLabel
            Left = 10
            Top = 7
            Width = 113
            Height = 13
            Caption = 'Servidor de envio SMTP'
            FocusControl = dbedtBOLC_HOST
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl43: TLabel
            Left = 491
            Top = 7
            Width = 26
            Height = 13
            Caption = 'Porta'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl44: TLabel
            Left = 10
            Top = 47
            Width = 28
            Height = 13
            Caption = 'E-Mail'
            FocusControl = dbedtBOLC_EMAIL
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl45: TLabel
            Left = 491
            Top = 47
            Width = 30
            Height = 13
            Caption = 'Senha'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Panel5: TPanel
            Left = 2
            Top = 493
            Width = 775
            Height = 65
            Align = alBottom
            Anchors = [akLeft, akRight]
            BevelOuter = bvNone
            Caption = 'pnl1'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
          end
          object dbedtBOLC_HOST: TcxDBTextEdit
            Left = 10
            Top = 23
            DataBinding.DataField = 'BOLC_HOST'
            DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
            ParentFont = False
            Properties.CharCase = ecLowerCase
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 1
            Width = 475
          end
          object dbedtBOLC_PORTA: TJvDBCalcEdit
            Left = 491
            Top = 23
            Width = 98
            Height = 21
            Alignment = taCenter
            DecimalPlaceRound = True
            DecimalPlaces = 0
            DisplayFormat = ',0'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = False
            TabOrder = 2
            DecimalPlacesAlwaysShown = True
            DataField = 'BOLC_PORTA'
            DataSource = DMBoleto.dsTB_BOLETO_CONF
            EmptyIsNull = False
          end
          object dbedtBOLC_EMAIL: TcxDBTextEdit
            Left = 10
            Top = 63
            DataBinding.DataField = 'BOLC_EMAIL'
            DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
            ParentFont = False
            Properties.CharCase = ecLowerCase
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 3
            Width = 475
          end
          object dbedtBOLC_SENHA: TcxDBTextEdit
            Left = 491
            Top = 63
            DataBinding.DataField = 'BOLC_SENHA'
            DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.EchoMode = eemPassword
            Properties.PasswordChar = '*'
            TabOrder = 4
            Width = 98
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 90
            Width = 769
            Height = 400
            Align = alBottom
            Caption = '| Mensagem E-mail |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 5
            object dbmmoBOLC_MSG_EMAIL: TcxDBMemo
              AlignWithMargins = True
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'BOLC_MSG_EMAIL'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 377
              Width = 759
            end
          end
          object grpOpcoesEnvio: TGroupBox
            AlignWithMargins = True
            Left = 599
            Top = 2
            Width = 175
            Height = 82
            Margins.Top = 0
            Align = alRight
            Caption = '| Op'#231#245'es de Envio |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Top = 5
            ParentFont = False
            TabOrder = 6
            object chckBOLC_EMAIL_SSL: TcxDBCheckBox
              AlignWithMargins = True
              Left = 5
              Top = 24
              Margins.Top = 0
              Caption = 'SSL - Conex'#227'o Segura'
              DataBinding.DataField = 'BOLC_EMAIL_SSL'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.ImmediatePost = True
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 0
              Width = 165
            end
            object chckBOLC_EMAIL_TSL: TcxDBCheckBox
              AlignWithMargins = True
              Left = 5
              Top = 48
              Margins.Top = 0
              Caption = 'TLS - Transporte Seguro'
              DataBinding.DataField = 'BOLC_EMAIL_TSL'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.ImmediatePost = True
              Properties.NullStyle = nssUnchecked
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 1
              Width = 165
            end
          end
        end
      end
      object tsPagFacil: TTabSheet
        Caption = 'Configura'#231#227'o Pag F'#225'cil'
        ImageIndex = 3
        object Panel2: TPanel
          Left = 0
          Top = 0
          Width = 779
          Height = 560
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
          object Panel3: TPanel
            Left = 2
            Top = 493
            Width = 775
            Height = 65
            Align = alBottom
            Anchors = [akLeft, akRight]
            BevelOuter = bvNone
            Caption = 'pnl1'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
          end
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 775
            Height = 68
            Align = alTop
            TabOrder = 1
            object grp2: TGroupBox
              AlignWithMargins = True
              Left = 103
              Top = 4
              Width = 161
              Height = 60
              Align = alLeft
              Caption = '| Nosso n'#250'mero |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              object Label16: TLabel
                Left = 6
                Top = 15
                Width = 44
                Height = 13
                Caption = 'Tamanho'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label17: TLabel
                Left = 56
                Top = 15
                Width = 78
                Height = 13
                Caption = 'Inicial do Campo'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtBOLC_PREFIXO_PAG_FACIL: TcxDBTextEdit
                Left = 56
                Top = 29
                DataBinding.DataField = 'BOLC_PREFIXO_PAG_FACIL'
                DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 1
                Width = 95
              end
              object dbedtBOLC_TAM_NOSSO_NUM: TJvDBCalcEdit
                Left = 6
                Top = 29
                Width = 44
                Height = 21
                DecimalPlaceRound = True
                DecimalPlaces = 0
                DisplayFormat = ',0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = True
                DataField = 'BOLC_TAM_NOSSO_NUM'
                DataSource = DMBoleto.dsTB_BOLETO_CONF
                EmptyIsNull = False
              end
            end
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 93
              Height = 60
              Align = alLeft
              Caption = '| Configurar |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object dbcbbBOLC_PAG_FACIL: TJvDBComboBox
                Left = 10
                Top = 31
                Width = 73
                Height = 19
                Style = csOwnerDrawFixed
                DataField = 'BOLC_PAG_FACIL'
                DataSource = DMBoleto.dsTB_BOLETO_CONF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                Items.Strings = (
                  'SIM'
                  'NAO')
                ParentFont = False
                TabOrder = 0
                Values.Strings = (
                  'S'
                  'N')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
            end
          end
        end
      end
      object tsSicredi: TTabSheet
        Caption = 'Configura'#231#227'o Sicredi'
        ImageIndex = 4
        object Panel4: TPanel
          Left = 0
          Top = 0
          Width = 779
          Height = 560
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
          ExplicitTop = 16
          ExplicitWidth = 725
          ExplicitHeight = 544
          object Panel6: TPanel
            Left = 2
            Top = 493
            Width = 775
            Height = 65
            Align = alBottom
            Anchors = [akLeft, akRight]
            BevelOuter = bvNone
            Caption = 'pnl1'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
          end
          object Panel7: TPanel
            Left = 2
            Top = 2
            Width = 775
            Height = 68
            Align = alTop
            TabOrder = 1
            object GroupBox2: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 111
              Height = 60
              Align = alLeft
              Caption = '| Nosso n'#250'mero |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              object Label18: TLabel
                Left = 10
                Top = 15
                Width = 78
                Height = 13
                Caption = 'Byte'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtBOLC_BYTE_SICREDI: TJvDBCalcEdit
                Left = 10
                Top = 29
                Width = 91
                Height = 21
                DecimalPlaceRound = True
                DecimalPlaces = 0
                DisplayFormat = ',0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = True
                DataField = 'BOLC_BYTE_SICREDI'
                DataSource = DMBoleto.dsTB_BOLETO_CONF
                EmptyIsNull = False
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
          Width = 779
          Height = 560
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
          object cxgrdCadastro: TcxGrid
            Left = 5
            Top = 5
            Width = 769
            Height = 494
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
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
          object pnlLegenda: TPanel
            Left = 5
            Top = 499
            Width = 769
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
            TabOrder = 1
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 759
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
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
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
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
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
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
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
              object Label1: TLabel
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
              object Label2: TLabel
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
              object Label3: TLabel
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
              object Label4: TLabel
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
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 784
    Top = 504
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 800
    Top = 480
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 368
    Top = 656
    PixelsPerInch = 96
  end
  object JvSelectDirectory: TJvSelectDirectory
    ClassicDialog = False
    Left = 784
    Top = 477
  end
end
