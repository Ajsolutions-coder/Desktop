object frmItemPedido: TfrmItemPedido
  Left = 0
  Top = 0
  Caption = 'Detalhes do pedido'
  ClientHeight = 439
  ClientWidth = 701
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Memo1: TMemo
    AlignWithMargins = True
    Left = 3
    Top = 3
    Width = 695
    Height = 144
    Align = alTop
    ReadOnly = True
    TabOrder = 0
  end
  object Memo2: TMemo
    AlignWithMargins = True
    Left = 3
    Top = 153
    Width = 695
    Height = 283
    Align = alClient
    ReadOnly = True
    TabOrder = 1
    ExplicitTop = 95
    ExplicitWidth = 511
    ExplicitHeight = 234
  end
end
