inherited FrmManPedidoVendaImprimir: TFrmManPedidoVendaImprimir
  Caption = 'Impress'#227'o Pedidos Venda'
  ClientHeight = 157
  ClientWidth = 294
  OnClose = FormClose
  ExplicitWidth = 300
  ExplicitHeight = 186
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 111
    Width = 294
    ExplicitTop = 111
    ExplicitWidth = 294
    inherited btnFechar: TBitBtn
      Left = 148
      ExplicitLeft = 148
    end
    inherited btnConfirmar: TBitBtn [1]
      Left = 148
      ExplicitLeft = 148
    end
    inherited btnCancelar: TBitBtn [2]
      Left = 23
      ExplicitLeft = 23
    end
  end
  inherited pnlDados: TPanel
    Width = 294
    Height = 111
    ExplicitWidth = 294
    ExplicitHeight = 111
    inherited pgcManutencao: TPageControl
      Width = 290
      Height = 107
      ActivePage = nil
      ExplicitWidth = 290
      ExplicitHeight = 107
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 282
        ExplicitHeight = 97
        inherited pnlDadosPrincipais: TPanel
          Width = 282
          Height = 97
          ExplicitWidth = 282
          ExplicitHeight = 97
          object grpCodigoPedido: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 272
            Height = 87
            Align = alClient
            Caption = '| Intervalo de pedidos a serem Impressos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            DesignSize = (
              272
              87)
            object lbl1: TLabel
              Left = 35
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
              Left = 141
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
              Left = 35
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
              Left = 141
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
              Top = 62
              TabStop = False
              Anchors = [akTop, akRight]
              Caption = 'Impress'#227'o Reduzida'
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
              Width = 124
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
