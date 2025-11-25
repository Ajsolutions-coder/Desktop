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
              Left = 116
              Top = 14
              Width = 29
              Height = 13
              Caption = 'Banco'
              FocusControl = dbedtBOLC_BANCO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl11: TLabel
              Left = 172
              Top = 14
              Width = 74
              Height = 13
              Caption = 'Nome do Banco'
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
            object Label19: TLabel
              Left = 63
              Top = 14
              Width = 44
              Height = 13
              Caption = 'Gerencial'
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
              TabOrder = 17
              Width = 85
            end
            object dbedtBOLC_BANCO: TcxDBTextEdit
              Left = 116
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
              TabOrder = 6
              Width = 50
            end
            object dbedtBOLC_BANCO_NOME: TcxDBTextEdit
              Left = 172
              Top = 30
              DataBinding.DataField = 'BOLC_BANCO_NOME'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 7
              Width = 214
            end
            object dbedtBOLC_CARTEIRA: TcxDBTextEdit
              Left = 631
              Top = 73
              DataBinding.DataField = 'BOLC_CARTEIRA'
              DataBinding.DataSource = DMBoleto.dsTB_BOLETO_CONF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 14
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
              TabOrder = 9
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
              TabOrder = 11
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
              TabOrder = 8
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
              TabOrder = 16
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
              TabOrder = 10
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
              TabOrder = 12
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
              TabOrder = 15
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
              TabOrder = 2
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
              TabOrder = 4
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
              TabOrder = 3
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
              TabOrder = 5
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
              TabOrder = 18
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
              TabOrder = 13
              Width = 50
            end
            object dbcbbBOLC_PADRAO_GERENCIAL: TJvDBComboBox
              Left = 63
              Top = 30
              Width = 47
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'BOLC_PADRAO_GERENCIAL'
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
              TabOrder = 1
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
                Width = 22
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
                  5449444154484B8D545B4C5457145D4D3F8DD5AA44511E16790C0C202F194046
                  4086D708551904A68A28020ABE4264860119688C6D6A1F8989FD68E2473FB04D
                  5B1F6D1A134D536BDB48EBA3D47E98365ADB3451863BC3DC3BBC7D75DFDD9C81
                  ABE308493F4ECEB9E7DEBBD6596BEFB3E0043033B21D80CB01DC730269DA7ECF
                  B3F7CF3D07EE8B750F30BF0BF8CE01FCE304CA67F680DEE9C57A1B30D1BFD3C2
                  57EA36723BF0A8174813EF048098B5A13D07EE3B810536E0FE9729513C5061E0
                  0EE05F2750AF111804F8D5862A9E3AF51E4F7E7C94FBDF30731B30D50B64FD0F
                  822576E0CE99A4953C61ABE209BB857EABC814248F9D80050EE0CFFEAD153CD5
                  F78EAA9CE822DF71073D3EE9542F971BD9013C70CE90CC61518803F8FD547428
                  3FEEAE2179DF06F2B694A8A307CD34509A2CFE77A313B8F18DD9C893277B69F4
                  B89DC73E68E3B16307E8C987ED7CA9D8E027E901B26651B0641A7C393F745848
                  6E2D654F4B11BB779B486931F12FC589E25F97F838AC1D502E9A0C4C1F75F1D8
                  B1BD3CF2762BC9479A79EAFDFD7CA928930F4DDB6508205860076E9F5A15CA0F
                  EC95EC6D2D217773114B8D05ACB414D2CD12BDB0487502259ADCD04380E7DC9A
                  787E74BC8DBC6F36AA726F030D776FA789B776A93F55648BC23F71026B7A8079
                  A2A06712C2F9A17D13B9771793D454A04ABBF2C8D75240570BE2C481C809143D
                  EDA29993453900CFD90C1D4F1E6B25B96B1B7B3BADECE9A8A5F12E2B5F294E13
                  24A336E0AFB3FA081E396026CF6E134B4DF9EC16E0CD79DCBF2E86BB00EE01CA
                  34B5C1DDB14A909C4B8DE1A9A30D3C6CAB66F95025296D9B78C256C9978D09FC
                  6974288FEC2F6377D37A7237E4B37B8791E5A65CBA9617EB07EF06CC81982F74
                  875062033C17B2E279BCA38A94831B55797F3979F79691B2AF947CFB8A557763
                  3E0D35AC53A51DD9E46DC8A101D3535BCA822F60B0026D1D29ECB89019CBE36D
                  15A2F5D8DD5CC852E3B41DD2CE5C76D567917747160F14C4B00DA01EA068169C
                  591568EBF076C0F55572042BAD269A3EB591A4ED39AAAB2E93DC7599EAB5DC28
                  D5064C896E990B672E05629E6707EE7E1215C2CA9E0296EAD7B26BBB815DDB32
                  48AA4DE7616B2A7D9B122A0A3FE604D2E7C20906D5D6A2CFEF9FD685B2D29447
                  527D36BBEAD6B064CD60A92685A4EA6496AA1249A949E21F52FD240F67CBAEB9
                  08FCD9723A6E292B8D461EAA33906BAB004F674F4D2ACBB5AB49B2E859DAAC27
                  69A38EBD9B13F8FBA465DA657C2EBBFC0441DEF9B3A52F62118FB5E6D1D0B64C
                  72D5A6A952752AC9D614BA9E13A19E8B5EC44A552249AFC7A983661DB9CA62C9
                  5BAE572FC684BC905DC135F0674B5FE4621E695A4B2E6B3A4B35692C5527935C
                  BB9A7FCD8D603BF0A01D709F8F5DC2C315093458AAE341938EEF9962C96BD6F3
                  85E869122DBB022DF2674B5FC4AB3CD29823EC20694B0A0F6D4964A526996EAE
                  8D14E0AAB8A14E60B90D90BF7E6D112B1BF43C58A4E37B85B1246641229488CE
                  12D9A559345F14F4F3E8101EDF954DC20EA92A491DAAD493AF3689AE1BC29E66
                  8B265B64573BE0F96CC52B2C6F48A0FB8571AA2011C36BD6AB3FEA9769D99581
                  2EE0DA9998105644FB5527F39025510CF26D49E29F33563C972D81CD206E7C27
                  E0F9226CA19F4428D0D4784AE3F972FC5261D7203A80C95BA658F65A53C85DA9
                  67317C55897475063C305B8208C4ECCFAED3610BD957FECC2EA9249EEFAE5BE5
                  AF87F870CF61806F1745ABB2454F72A59E06B2C267CD96806E7B21BB444DDCA5
                  3A1A2AD1A97FE747AB475E7E491CEE88FF34DD804390FC91B7926F64868982CE
                  9A2DB328D0D6913660F47CD462BE638CF2831F06DE0D6ED3830E60BC13187602
                  A5C180C1CF4104620EEF046E7500BE6EA057DBFF0F91934C77A08B8133000000
                  0049454E44AE426082}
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
                  72650041646F62652046697265776F726B732043533571B5E336000004564944
                  4154484BAD956D6853571C8753BB8DE9E687B16F1B4CFCB2EDC336271B7B81C1
                  5010C6181B8C09CA640C6513375D415D672D8DAD2DAD1A9953295AA9AEA59DA5
                  76A1A6E405DA84A4A14D495BBA4A5A6A8B1617A9124B5E482E4948C27DC6FFA4
                  6F31D56DE08587704FEEF93DE79C7BCEFF1A00C393E08427C34A16DB8B1EFCBF
                  1CB56B05C18B9C5C901475F8AF6C6F0BB3BB23C2A1EB316A9D691528C10DEE3C
                  F5AE74A1E0586F8C0B63491A4734CEF8344E7913D4BAE21CEE89F25D67845DED
                  6176B484D9DE1AE6AB0576B685D9772D42852DA102EB9C194E0F64A977A70A05
                  E7863502599D69E02630A9C3440E0259184BE9F4CD67699D4E63F424D8D511E1
                  F3CBF34BEC6C9DA7AC3BCA89FE341DD339FC711467FD896581EB4156854BE04A
                  44228850FE177CF11C4D13296A063445E37812FBBD2CA3C9E5C109F59E15024B
                  30B3AAE06156CA6E2D0805691F4FC35F29F02774C551477C5970693CB9AAE046
                  3ADF71B1B38C52DA66D2301A8BE18B3C602201E3F13C43E11C7DF7F21CF833B2
                  2CA8732754C062C8F0C23A0EC560280ABE080C847586C3E00D85F8C4FC252F98
                  5EE4D9FAB5BCD7FE3196D961F6BB8DF40623744DA12810C84E71DFD7190CEB78
                  1FE87842BABA77CDE5E9BBABE30CC24828CBE6960F311C3260283760A8CCB3B6
                  611D1B2FBC8AF3769A4BFE9CA24020B4DDC8A810C7AC8EFDB68EED968E7546A7
                  675AA77B4AC73B0B07DD260C1506DE6DFD806F1CBB79A5710325C6122579AD69
                  13D6C91CA75C694591C0E4D1E8B9A9639EC8D115C8D139BECCD531E8994CF1D2
                  B98DECE9FD5E3AAACBE8AB5D9AC51BCDEFD33EAA5365D3148BB94B82233D715A
                  47B28A2BFE2CCDFE0C4DBE0C1707D35CF481696084AFEDBB97C2AF4CB6F1FC89
                  F59456972AC1DB97B7D2E8D5D5C9168A0432A5D39E24BFF5A7F8D593C2E44E72
                  D295A4C1A951D797E2BC2F4838A9EA8BBA425A84C17BC338831ECCB72CB40586
                  A8B227D8DF15595A9E028170D416A7DA91C0688F53698B23B32AB7C43868D668
                  70DE654BC736B6766EE3B3EE2FF8D6B19760E2FE92B071D4C261CB1C3F5E7B8C
                  A0CC1CE1607714F99507F77546541990BA727E344069CD1A0C470CEA45FFE03A
                  4046CFAAF08AC12A365DFA14A32DF378814C4F1ED87B354CB935CA95401239E5
                  D767E1EC989FA76B9FC96FCBFA7574CD580825E75598880FF73751E3D0D5FD63
                  05326A297EBEB88E379AE3EA4C8A0B2350E9E9654D757E4B961C2BA1B4E6299E
                  3BB95E9D87B75ADEE14E2E4BCB44A620BC48202C960DA9A2F6B90CED53299AC7
                  A0ACAF9DD79B36F366F347F9AD596150CBF5F2F90D58E702DC013A6796F7FF23
                  05522DA52A4AC1B2CD65699B4AD33892A6CE3BCEA9FE20673C1ADBCD46B6FCB1
                  833D8EE358FF0EA912339C84E3CEF8BF0B64CDA53AE6679017486D978FC8CF16
                  8D9FCC314C6EF87D14CCD3600DA29E6BE84F1485AF2A10E4CB26224104F24E6A
                  9C7280A26A574929967A6F1AD4A873C7D5CE5B2DFC91024176D32FD618F229AD
                  74C428EF89AAD14B90481E15F830450D4F9A7F000FFE04BCEE6C0AD700000000
                  49454E44AE426082}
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
                  72650041646F62652046697265776F726B732043533571B5E3360000017F4944
                  4154484B63F8FFFF3F032D318600B53186002ECC1EC3FC1F19A3CBE3C21802D8
                  30D4401440AC251802D830CC82825B0EFF8BEF3AFE2F7FE84C1B0BF26FDAFFCF
                  BE614B3B0BD22F5BFD4FB86006C634B120E68CC9FFB09306604C130B828FE9FE
                  F73DA405C66459809E14619835166281C75E8DFF8EBB54C0182486AE0E86B15A
                  0073253E60B755E9BFF906B9FF866BA4D0A55000B2251816645FB7F99F74DEFC
                  7FD429E3FF414775FF7B1FD0FAEFBC4BF5BFCD56C5FFA6EB65FEEBAF92F8AFB1
                  44F4BFD202C1FFB273F8FF4B4CE7F92F3489E33F5F1FDB7FDE1ED6FFBC7DACF8
                  2D48B96CF13FEA8CF1FFA0E3BAFFBD0F6AFE77D9ABFADF7A9BC27FE33532FF75
                  964BFC575B2CF25F619EC07FE939BCFFC5A673FD179CC4FE9FB79F1505936581
                  F672B1FF2A0B85FFCBCD85B89A640B609660C3B048969DCBF75F7C063718931C
                  C9F830CC02B16910178330BA41B8308600360CB3807F021BD660C0873104B061
                  D61826B005A01442130B58462D2006E34B8AF8308600B5318600B5310027A00F
                  F23B2C4D880000000049454E44AE426082}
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
                  72650041646F62652046697265776F726B732043533571B5E336000004464944
                  4154484BAD937D4C947500C71FCB662B73F587AD59EB8FB6FE68B56A39C3567F
                  D95A5B4B285F085FD22916F1668088C4C9EB0982F2167A472A18783842E4E574
                  A2209A3B5FC003511415144939388F1739C43BEE853B3EED791E658187D2E66F
                  FBFEF3DBF37C3EDF7DF73C02203CCB34CE7F97636FCE1ABB11928A6EF07F1395
                  7898E4A4634C845FF8FC3DDCDB42E95DFC3E0767BF200B32CB3A18151F9DE269
                  BBD92309B69FBD3F4E72316F1A17BCE6600FFA8AD6AFDF4637F745F6CF7A4E16
                  D89DEE899C49CFA5966E49907EDA4C48CD037E5AB783F61201AB4EA0E6CBE974
                  7DF11AF59FCE44F7C90C0EBEFEFCD4052E373846A1A15916649C31B34655C75A
                  FF748C8705681468D708683F9E86F6ADE9127CB720206494DEC0EE704DE48D3B
                  236EB038DC3C1881734D064910FE7B2D0A453105059738B173B62410D35F2D4B
                  44B8389D905E7C1DDB1304AE51196EB6BAE8B3BA68BE3540C0AF7912BCB6D64C
                  7979271181EB692E9C81B9561634EF95E192609BE6F2A4027116ABD38D79D845
                  CFD00806B393D223FA87F041095E58D8C28E1D750406FE4198FF4AC2D7FA88AF
                  8E7D59425A41934781D8DCEA18959A4BF041192E6E7EE4C85D2A2A0C63F0E4E4
                  6AC2C20AF1F68E1A079704A9797A6CF611CFF009CD65B8C933DC67E363704990
                  B2EBDC3881348B6394C16117BD434EBA069DE85B4D12BCAAAA87CACA2EF6EDBB
                  864A759EAD5B8F131EBE8FEF1645E3E3BBDEB32059AD1B13786A2EC28382774E
                  0A176759169AC0F7CB36781628734E4A02F16F1E76CA9B8BCDC5CD6FF6DAC6E0
                  5A6D371ACDF5317844848685DE1BF92148C1CAC8147C576FF62C48CAACC132EC
                  C4EE1A3FCBAD7E075929812895958FC123238B6578F066566CD8827FC24ED604
                  A77B16246CAF6260C8CE7DBB5B6E6E7648F0ABDD162257BC41549486A2A256D4
                  6A3DA9A9B56CDA54CA92A571F885C4B12A3A8D9F537613A6AE20243ADFB3202E
                  F51026B38D7EAB8B2EB3DCFCDADD61F2F333D813F932F1C1DFA0501C90E0D1D1
                  327C79683C6B63B308C92822BAE038CACA26362A4B3D0B62956518FAAD188746
                  E8B8E7E09AC946E39D417EF1FB10ED9697284B7C85D4E08F58BE70018BBC57F0
                  63D81602946A36A8CA882D3E4D6A752BD93A03315BB59E058A8403DCEAB172DB
                  3C425B9F834B060B85DA93042E7D878AA4996406BD4AA8EF1CFCD72D21202E9B
                  F5DB0B88C93F8AB2BC81F413EDE4D499509DEF459176D8B32026BE8456A34582
                  5F36DA38D761C667912F5EF3E6F1ED820F58BD6A21E1697B88CC2E2266CF2192
                  FE3A4D5A550B59BA4E09AC6EB827E58982CB86075C31D969E8B470AAAD9FCFBC
                  E6E3BDD80F458E86C4BD5A92F7D79256514FC6D11632C5D6678DA8F47D1238B7
                  71E0E982A6DB4334196DD4DDB170A27580F2C64E0AFEBE4AEEB18BA8ABAF907B
                  AA9DDC3306540FE778047E94A70AEA3B86D01B6CE8FEB152D3761F6D4B3F254D
                  26347A237FEA4DE435F4B1EBE114FF054F49F05B7C09CAC4A3CF2413E19260E2
                  C5B3CEBF95B7F1D05E1093F00000000049454E44AE426082}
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
