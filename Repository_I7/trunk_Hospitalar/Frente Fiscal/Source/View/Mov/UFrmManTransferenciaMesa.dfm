inherited frmManTransferenciaMesa: TfrmManTransferenciaMesa
  Caption = 'Manuten'#231#227'o Transfer'#234'ncia de Comanda'
  ClientHeight = 227
  ClientWidth = 626
  ExplicitWidth = 632
  ExplicitHeight = 256
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 172
    Width = 626
    Height = 55
    BevelOuter = bvNone
    ExplicitTop = 172
    ExplicitWidth = 626
    ExplicitHeight = 55
    object lblMenuFiscal: TLabel [0]
      Left = 10
      Top = 20
      Width = 150
      Height = 16
      Caption = '[Ctrl+F12]: Menu Fiscal'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    inherited btnFechar: TBitBtn
      Left = 494
      Top = 63
      Enabled = False
      Visible = False
      ExplicitLeft = 494
      ExplicitTop = 63
    end
    inherited btnCancelar: TBitBtn
      Left = 381
      Top = 1
      Height = 53
      Align = alRight
      ExplicitLeft = 381
      ExplicitTop = 1
      ExplicitHeight = 53
    end
    inherited btnConfirmar: TBitBtn
      Left = 503
      Top = 1
      Height = 53
      Align = alRight
      ExplicitLeft = 503
      ExplicitTop = 1
      ExplicitHeight = 53
    end
  end
  inherited pnlDados: TPanel
    Width = 626
    Height = 172
    ExplicitWidth = 626
    ExplicitHeight = 172
    inherited pgcManutencao: TPageControl
      Width = 622
      Height = 168
      ExplicitWidth = 622
      ExplicitHeight = 168
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 614
        ExplicitHeight = 140
        inherited pnlDadosPrincipais: TPanel
          Width = 614
          Height = 140
          ExplicitWidth = 614
          ExplicitHeight = 140
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 610
            Height = 136
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            object grpOrigem: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 5
              Width = 297
              Height = 126
              Align = alLeft
              Caption = '| Comanda Origem |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object edtMesaOrigem: TcxTextEdit
                Left = 10
                Top = 30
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
                OnKeyDown = edtMesaOrigemKeyDown
                Width = 277
              end
            end
            object grpDestino: TGroupBox
              AlignWithMargins = True
              Left = 308
              Top = 5
              Width = 297
              Height = 126
              Align = alRight
              Caption = '| Comanda Destino |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object edtMesaDestino: TcxTextEdit
                Left = 10
                Top = 30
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
                OnKeyDown = edtMesaDestinoKeyDown
                Width = 277
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    EnterAsTab = False
    Top = 446
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 494
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 550
    PixelsPerInch = 96
  end
end
