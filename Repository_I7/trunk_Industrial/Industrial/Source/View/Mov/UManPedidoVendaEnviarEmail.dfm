inherited FrmManPedidoVendaEnviarEmail: TFrmManPedidoVendaEnviarEmail
  Caption = 'Enviar Pedido Venda por Email'
  ClientHeight = 488
  ClientWidth = 970
  ExplicitWidth = 976
  ExplicitHeight = 517
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 442
    Width = 970
    ExplicitTop = 442
    ExplicitWidth = 970
    inherited btnFechar: TBitBtn
      Left = 837
      ExplicitLeft = 837
    end
    inherited btnCancelar: TBitBtn
      Left = 712
      ExplicitLeft = 712
    end
    inherited btnConfirmar: TBitBtn
      Left = 838
      ExplicitLeft = 838
    end
  end
  inherited pnlDados: TPanel
    Width = 970
    Height = 442
    ExplicitWidth = 970
    ExplicitHeight = 442
    inherited pgcManutencao: TPageControl
      Width = 966
      Height = 438
      ExplicitWidth = 966
      ExplicitHeight = 438
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 958
        ExplicitHeight = 410
        inherited pnlDadosPrincipais: TPanel
          Width = 958
          Height = 410
          ExplicitWidth = 958
          ExplicitHeight = 410
          object grpDadosPedido: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 948
            Height = 68
            Align = alTop
            Caption = '| Dados Pedido |'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 109
              Top = 21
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
              Left = 220
              Top = 21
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
              Left = 9
              Top = 21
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
            object lbl3: TLabel
              Left = 432
              Top = 21
              Width = 97
              Height = 13
              Caption = 'Nome / Raz'#227'o Social'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl17: TLabel
              Left = 349
              Top = 21
              Width = 33
              Height = 13
              Caption = 'Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label27: TLabel
              Left = 839
              Top = 21
              Width = 51
              Height = 13
              Caption = 'Valor Total'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPEV_DT_EMISSAO: TJvDBDateEdit
              Left = 109
              Top = 37
              Width = 105
              Height = 21
              DataField = 'PEV_DT_EMISSAO'
              DataSource = DMPedidoVenda.dsLISTA_PEDIDO_VENDA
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
              TabOrder = 1
              DisabledTextColor = clWindowText
            end
            object dbedtPEV_ID: TcxDBTextEdit
              Left = 9
              Top = 37
              DataBinding.DataField = 'PEV_ID'
              DataBinding.DataSource = DMPedidoVenda.dsLISTA_PEDIDO_VENDA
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
              Width = 94
            end
            object dbedtPEV_CLIENTE: TcxDBTextEdit
              Left = 349
              Top = 37
              DataBinding.DataField = 'PEV_CLIENTE'
              DataBinding.DataSource = DMPedidoVenda.dsLISTA_PEDIDO_VENDA
              Enabled = False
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
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 76
            end
            object dbedtCLI_RSOCIAL_NOME: TcxDBTextEdit
              Left = 432
              Top = 37
              DataBinding.DataField = 'CLI_RSOCIAL_NOME'
              DataBinding.DataSource = DMPedidoVenda.dsLISTA_PEDIDO_VENDA
              Enabled = False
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
              StyleDisabled.TextColor = clBackground
              TabOrder = 3
              Width = 401
            end
            object dbcbbPEV_STATUS: TJvDBComboBox
              Left = 220
              Top = 37
              Width = 123
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PEV_STATUS'
              DataSource = DMPedidoVenda.dsLISTA_PEDIDO_VENDA
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ABERTO'
                'FATURADO'
                'EM CARGA'
                'CANCELADO'
                'OR'#199'AMENTO'
                'BLOQUEADO')
              ParentFont = False
              TabOrder = 4
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'F'
                'G'
                'C'
                'O'
                'B')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPEV_VALOR_TOTAL: TJvDBCalcEdit
              Left = 839
              Top = 37
              Width = 104
              Height = 21
              CheckOnExit = True
              DecimalPlaceRound = True
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 5
              DisabledTextColor = clBlack
              DecimalPlacesAlwaysShown = True
              DataField = 'PEV_VALOR_TOTAL'
              DataSource = DMPedidoVenda.dsLISTA_PEDIDO_VENDA
            end
          end
          object grpEmail: TGroupBox
            AlignWithMargins = True
            Left = 333
            Top = 79
            Width = 620
            Height = 326
            Align = alClient
            Caption = '| E-mail |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            DesignSize = (
              620
              326)
            object lbl4: TLabel
              Left = 6
              Top = 20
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
              Top = 62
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
            object lbl8: TLabel
              Left = 6
              Top = 237
              Width = 36
              Height = 13
              Anchors = [akLeft, akBottom]
              Caption = 'Anexos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitTop = 244
            end
            object btnAnexar: TSpeedButton
              Left = 565
              Top = 233
              Width = 25
              Height = 21
              Hint = 'Incluir Transportador'
              Anchors = [akRight, akBottom]
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36050000424D3605000000000000360400002800000010000000100000000100
                0800000000000001000000000000000000000001000000010000FF00FF00811E
                0000892300008D270000922A0000952D0000982F0000993100009C3201009E34
                00009D350400A2360000A63A0000A93B0000AA3C0000AC3E0000AF400000B041
                0000B5440000C14E0000CE5B0300CE5E0700D0610700DD6B0600000000000000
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
                0B0B0B0B000000000000000000000E130C01010B0E0700000000000000071701
                00000000001002000000000000071600000B1106000007000000000000071600
                070E070E06000B000000000000071600110000070E0007000000000000071600
                0E00000E0B000B0000000000000716000E0000100B0007000000000000071600
                0E0000100700060000000000000716000E00000E0B0000000000000000071600
                10000011070000000000000000071600020000110B0000000000000000071600
                0000000E0700000000000000000717000000000E070000000000000000001413
                00000E0E00000000000000000000001104040400000000000000}
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              OnClick = btnAnexarClick
              ExplicitLeft = 612
              ExplicitTop = 240
            end
            object btnExcluirAnexo: TSpeedButton
              Left = 590
              Top = 233
              Width = 25
              Height = 21
              Hint = 'Editar Transportador'
              Anchors = [akRight, akBottom]
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36050000424D3605000000000000360400002800000010000000100000000100
                0800000000000001000000000000000000000001000000010000FF00FF000000
                9A00012AF200002CF600002CF8000733F6000031FE000431FE000134FF000C3C
                FF00123BF100103BF400143EF400103DFB001743F6001B46F6001C47F6001D48
                F6001342FF001A47F8001847FF00174AFD001A48F9001D4BFF001A4CFF001D50
                FF00224DF100224CF400204BF800214CF800214EFC002550F4002D59F4002655
                FA002355FF002659FF002E5BF9002C5FFF00325DF1003B66F3003664FA00386B
                FF004071FA004274FF00497AFC00000000000000000000000000000000000000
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
                0000000000000000000000000000000000000000000000000000000000010100
                00000000000101000000000001150B010000000001040601000000000113180B
                010000010306030100000000000110180B010104060301000000000000000111
                190D060603010000000000000000000118120D05010000000000000000000001
                1D181312010000000000000000000124241D1D19110100000000000000012829
                2401011F191F010000000000012A2A26010000011F231D0100000000012C2701
                00000000011F1901000000000001010000000000000101000000000000000000
                0000000000000000000000000000000000000000000000000000}
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              OnClick = btnExcluirAnexoClick
              ExplicitLeft = 637
              ExplicitTop = 240
            end
            object mmoMensagem: TcxMemo
              Left = 5
              Top = 78
              Anchors = [akLeft, akTop, akRight, akBottom]
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 152
              Width = 610
            end
            object edtAssunto: TcxTextEdit
              Left = 6
              Top = 36
              Anchors = [akLeft, akTop, akRight]
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 609
            end
            object mmoListaAnexos: TcxMemo
              AlignWithMargins = True
              Left = 5
              Top = 254
              Align = alBottom
              Enabled = False
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clDefault
              TabOrder = 2
              Height = 67
              Width = 610
            end
          end
          object grpDestinatario: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 79
            Width = 322
            Height = 326
            Align = alLeft
            Caption = '| Destinat'#225'rios |'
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
            TabOrder = 2
            object btnIncluirDestinatario: TSpeedButton
              Left = 265
              Top = 20
              Width = 25
              Height = 21
              Hint = 'Incluir Transportador'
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
              ParentShowHint = False
              ShowHint = True
              OnClick = btnIncluirDestinatarioClick
            end
            object btnExcluiDestinatario: TSpeedButton
              Left = 291
              Top = 20
              Width = 25
              Height = 21
              Hint = 'Editar Transportador'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36050000424D3605000000000000360400002800000010000000100000000100
                0800000000000001000000000000000000000001000000010000FF00FF000000
                9A00012AF200002CF600002CF8000733F6000031FE000431FE000134FF000C3C
                FF00123BF100103BF400143EF400103DFB001743F6001B46F6001C47F6001D48
                F6001342FF001A47F8001847FF00174AFD001A48F9001D4BFF001A4CFF001D50
                FF00224DF100224CF400204BF800214CF800214EFC002550F4002D59F4002655
                FA002355FF002659FF002E5BF9002C5FFF00325DF1003B66F3003664FA00386B
                FF004071FA004274FF00497AFC00000000000000000000000000000000000000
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
                0000000000000000000000000000000000000000000000000000000000010100
                00000000000101000000000001150B010000000001040601000000000113180B
                010000010306030100000000000110180B010104060301000000000000000111
                190D060603010000000000000000000118120D05010000000000000000000001
                1D181312010000000000000000000124241D1D19110100000000000000012829
                2401011F191F010000000000012A2A26010000011F231D0100000000012C2701
                00000000011F1901000000000001010000000000000101000000000000000000
                0000000000000000000000000000000000000000000000000000}
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              OnClick = btnExcluiDestinatarioClick
            end
            object mmoListaDestinatarios: TcxMemo
              Left = 5
              Top = 47
              Align = alBottom
              Anchors = [akLeft, akTop, akRight, akBottom]
              Enabled = False
              Lines.Strings = (
                '')
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clDefault
              TabOrder = 0
              Height = 274
              Width = 312
            end
            object edtDestinatarioEmail: TcxTextEdit
              Left = 5
              Top = 20
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 259
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 32
    Top = 544
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 32
    Top = 592
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 32
    Top = 648
    PixelsPerInch = 96
  end
  object dlgOpen: TOpenDialog
    Left = 424
    Top = 248
  end
end
