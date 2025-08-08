inherited frmManGerencialMesa: TfrmManGerencialMesa
  Caption = 'Resumo Comandas'
  ClientHeight = 223
  ClientWidth = 458
  ExplicitWidth = 464
  ExplicitHeight = 252
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 168
    Width = 458
    Height = 55
    ExplicitTop = 168
    ExplicitWidth = 458
    ExplicitHeight = 55
    object lblMenuFiscal: TLabel [0]
      Left = 10
      Top = 19
      Width = 144
      Height = 16
      Anchors = [akTop, akRight]
      Caption = '[Ctrl+F12]: Menu Fiscal'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
    end
    inherited btnConfirmar: TBitBtn
      Left = 334
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 334
      ExplicitTop = 2
      ExplicitHeight = 51
    end
    inherited btnFechar: TBitBtn
      Left = 37
      Top = 66
      Enabled = False
      Visible = False
      ExplicitLeft = 37
      ExplicitTop = 66
    end
    inherited btnCancelar: TBitBtn
      Left = 212
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 212
      ExplicitTop = 2
      ExplicitHeight = 51
    end
  end
  inherited pnlDados: TPanel
    Width = 458
    Height = 168
    ExplicitWidth = 458
    ExplicitHeight = 168
    inherited pgcManutencao: TPageControl
      Width = 454
      Height = 164
      ParentFont = False
      ExplicitWidth = 454
      ExplicitHeight = 164
      inherited tsDadosPrincipais: TTabSheet
        Font.Height = -16
        Font.Style = [fsBold]
        ParentFont = False
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 446
        ExplicitHeight = 136
        inherited pnlDadosPrincipais: TPanel
          Width = 446
          Height = 136
          ExplicitWidth = 446
          ExplicitHeight = 136
          object grpComanda: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 245
            Height = 126
            Align = alLeft
            Caption = '| N'#250'mero Comanda |'
            TabOrder = 0
            object edtNumero: TcxTextEdit
              Left = 10
              Top = 29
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
              OnKeyDown = edtNumeroKeyDown
              Width = 225
            end
          end
          object grpQtdePessoas: TGroupBox
            AlignWithMargins = True
            Left = 256
            Top = 5
            Width = 185
            Height = 126
            Align = alRight
            Caption = '| Qtde Pessoas |'
            TabOrder = 1
            object edtQtdePessoas: TcxTextEdit
              Left = 10
              Top = 29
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
              Text = '1'
              OnKeyDown = edtQtdePessoasKeyDown
              Width = 165
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    EnterAsTab = False
    Left = 64
    Top = 392
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 64
    Top = 440
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 64
    Top = 496
    PixelsPerInch = 96
  end
end
