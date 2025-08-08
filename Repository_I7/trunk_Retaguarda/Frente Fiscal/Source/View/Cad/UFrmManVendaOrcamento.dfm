inherited frmManVendaOrcamento: TfrmManVendaOrcamento
  Caption = ''
  ClientHeight = 196
  ClientWidth = 439
  ExplicitWidth = 445
  ExplicitHeight = 225
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 141
    Width = 439
    Height = 55
    TabOrder = 0
    ExplicitTop = 141
    ExplicitWidth = 439
    ExplicitHeight = 55
    object Label1: TLabel [0]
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
    inherited btnFechar: TBitBtn
      Left = 307
      Top = 68
      ExplicitLeft = 307
      ExplicitTop = 68
    end
    inherited btnCancelar: TBitBtn
      Left = 169
      Top = 2
      Width = 134
      Height = 51
      Align = alRight
      ExplicitLeft = 169
      ExplicitTop = 2
      ExplicitWidth = 134
      ExplicitHeight = 51
    end
    inherited btnConfirmar: TBitBtn
      Left = 303
      Top = 2
      Width = 134
      Height = 51
      Align = alRight
      ExplicitLeft = 303
      ExplicitTop = 2
      ExplicitWidth = 134
      ExplicitHeight = 51
    end
  end
  inherited pnlDados: TPanel
    Width = 439
    Height = 141
    TabOrder = 1
    ExplicitWidth = 439
    ExplicitHeight = 141
    inherited pgcManutencao: TPageControl
      Width = 435
      Height = 137
      Font.Height = -16
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 435
      ExplicitHeight = 137
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Digite o n'#250'mero desejado'
        ExplicitLeft = 4
        ExplicitTop = 30
        ExplicitWidth = 427
        ExplicitHeight = 103
        inherited pnlDadosPrincipais: TPanel
          Width = 427
          Height = 103
          ExplicitWidth = 427
          ExplicitHeight = 103
          object edtNumero: TcxTextEdit
            Left = 10
            Top = 7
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
            Width = 407
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 288
    Top = 408
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
