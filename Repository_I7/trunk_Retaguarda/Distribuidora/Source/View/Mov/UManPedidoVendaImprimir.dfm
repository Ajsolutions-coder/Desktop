inherited FrmManPedidoVendaImprimir: TFrmManPedidoVendaImprimir
  Caption = 'Impress'#227'o Pedidos Venda'
  ClientHeight = 256
  ClientWidth = 286
  OnClose = FormClose
  ExplicitWidth = 298
  ExplicitHeight = 294
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 196
    Width = 286
    ExplicitTop = 111
    ExplicitWidth = 290
    inherited btnConfirmar: TcxButton [0]
      Left = 82
      LookAndFeel.SkinName = ''
      ExplicitLeft = 86
    end
    inherited btnFechar: TcxButton [1]
      Left = 183
      LookAndFeel.SkinName = ''
      ExplicitLeft = 187
    end
    inherited btnCancelar: TcxButton [2]
      Left = -19
      LookAndFeel.SkinName = ''
      ExplicitLeft = -15
    end
  end
  inherited pnlDados: TPanel
    Width = 286
    Height = 196
    ExplicitWidth = 290
    ExplicitHeight = 111
    inherited pgcManutencao: TPageControl
      Width = 282
      Height = 192
      ExplicitWidth = 286
      ExplicitHeight = 107
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitTop = 6
        ExplicitWidth = 274
        ExplicitHeight = 182
        inherited pnlDadosPrincipais: TPanel
          Width = 274
          Height = 182
          ExplicitWidth = 282
          ExplicitHeight = 98
          object grpCodigoPedido: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 108
            Width = 264
            Height = 69
            Align = alClient
            Caption = '| Intervalo de pedidos a serem Impressos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitTop = 72
            ExplicitWidth = 262
            ExplicitHeight = 101
            DesignSize = (
              264
              69)
            object lbl1: TLabel
              Left = 31
              Top = 19
              Width = 17
              Height = 13
              Caption = 'De:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 137
              Top = 19
              Width = 20
              Height = 13
              Caption = 'at'#233':'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtCodigoInicio: TcxTextEdit
              Left = 31
              Top = 35
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 97
            end
            object edtCodigoFinal: TcxTextEdit
              Left = 137
              Top = 35
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 97
            end
            object chkReduzida: TcxCheckBox
              Left = 35
              Top = 91
              TabStop = False
              Anchors = [akTop, akRight]
              Caption = 'Impress'#227'o Reduzida'
              Enabled = False
              ParentFont = False
              Properties.Alignment = taLeftJustify
              Properties.DisplayChecked = 'S'
              Properties.DisplayUnchecked = 'N'
              Properties.FullFocusRect = True
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.Color = clBtnFace
              StyleFocused.TextStyle = []
              StyleHot.TextStyle = []
              TabOrder = 2
              Visible = False
            end
          end
          object pnlOpcao: TPanel
            Left = 2
            Top = 2
            Width = 270
            Height = 103
            Align = alTop
            TabOrder = 0
            ExplicitWidth = 268
            object rdgrpTipo: TRadioGroup
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 120
              Height = 95
              Align = alLeft
              Caption = '| Op'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ItemIndex = 0
              Items.Strings = (
                'Cliente'
                'Representada')
              ParentFont = False
              TabOrder = 0
              ExplicitLeft = 1
              ExplicitTop = 1
              ExplicitHeight = 101
            end
            object rdgrpEnvio: TRadioGroup
              AlignWithMargins = True
              Left = 130
              Top = 4
              Width = 136
              Height = 95
              Align = alClient
              Caption = '| Impress'#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ItemIndex = 0
              Items.Strings = (
                'Imprimir'
                'Enviar por E-mail')
              ParentFont = False
              TabOrder = 1
              ExplicitLeft = 127
              ExplicitTop = 1
              ExplicitWidth = 148
              ExplicitHeight = 101
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
