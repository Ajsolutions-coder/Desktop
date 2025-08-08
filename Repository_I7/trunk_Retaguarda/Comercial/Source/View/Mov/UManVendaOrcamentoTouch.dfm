inherited frmManVendaOrcamentoTouch: TfrmManVendaOrcamentoTouch
  Caption = ''
  ClientHeight = 229
  ClientWidth = 502
  ExplicitWidth = 508
  ExplicitHeight = 258
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 174
    Width = 502
    Height = 55
    ExplicitTop = 174
    ExplicitWidth = 502
    ExplicitHeight = 55
    inherited btnFechar: TBitBtn
      Left = 369
      Top = 67
      ExplicitLeft = 369
      ExplicitTop = 67
    end
    inherited btnCancelar: TBitBtn
      Left = 256
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 256
      ExplicitTop = 2
      ExplicitHeight = 51
    end
    inherited btnConfirmar: TBitBtn
      Left = 378
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 378
      ExplicitTop = 2
      ExplicitHeight = 51
    end
  end
  inherited pnlDados: TPanel
    Width = 502
    Height = 174
    ExplicitWidth = 502
    ExplicitHeight = 174
    inherited pgcManutencao: TPageControl
      Width = 498
      Height = 170
      ExplicitWidth = 498
      ExplicitHeight = 170
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 490
        ExplicitHeight = 142
        inherited pnlDadosPrincipais: TPanel
          Width = 490
          Height = 142
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 490
          ExplicitHeight = 142
          object grpNumero: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 8
            Width = 301
            Height = 126
            Align = alLeft
            Caption = '| Digite o n'#250'mero desejado |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object edtNumero: TcxTextEdit
              Left = 10
              Top = 28
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.UseLeftAlignmentOnEditing = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -67
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              OnKeyPress = edtNumeroKeyPress
              Width = 281
            end
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 315
            Top = 8
            Width = 167
            Height = 126
            Align = alClient
            Caption = '| N'#250'mero de pessoas |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object edtQtde: TcxTextEdit
              Left = 10
              Top = 28
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.UseLeftAlignmentOnEditing = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -67
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              OnKeyPress = edtQtdeKeyPress
              Width = 147
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 32
    Top = 368
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 32
    Top = 416
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 32
    Top = 472
    PixelsPerInch = 96
  end
end
