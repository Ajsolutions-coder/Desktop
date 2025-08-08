inherited frmManVendaOrcamento: TfrmManVendaOrcamento
  Caption = ''
  ClientHeight = 196
  ClientWidth = 440
  ExplicitWidth = 446
  ExplicitHeight = 225
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 141
    Width = 440
    Height = 55
    TabOrder = 0
    ExplicitTop = 141
    ExplicitWidth = 440
    ExplicitHeight = 55
    inherited btnFechar: TBitBtn
      Left = 308
      Top = 68
      ExplicitLeft = 308
      ExplicitTop = 68
    end
    inherited btnCancelar: TBitBtn
      Left = 170
      Top = 2
      Width = 134
      Height = 51
      Align = alRight
      ExplicitLeft = 170
      ExplicitTop = 2
      ExplicitWidth = 134
      ExplicitHeight = 51
    end
    inherited btnConfirmar: TBitBtn
      Left = 304
      Top = 2
      Width = 134
      Height = 51
      Align = alRight
      ExplicitLeft = 304
      ExplicitTop = 2
      ExplicitWidth = 134
      ExplicitHeight = 51
    end
  end
  inherited pnlDados: TPanel
    Width = 440
    Height = 141
    TabOrder = 1
    ExplicitWidth = 440
    ExplicitHeight = 141
    inherited pgcManutencao: TPageControl
      Width = 436
      Height = 137
      Font.Height = -16
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 436
      ExplicitHeight = 137
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Digite o n'#250'mero desejado'
        ExplicitLeft = 4
        ExplicitTop = 30
        ExplicitWidth = 428
        ExplicitHeight = 103
        inherited pnlDadosPrincipais: TPanel
          Width = 428
          Height = 103
          ExplicitWidth = 428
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
            OnKeyDown = edtNumeroKeyDown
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
  inherited ApplicationEvents: TApplicationEvents
    Left = 16
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 16
    Top = 448
    PixelsPerInch = 96
  end
end
