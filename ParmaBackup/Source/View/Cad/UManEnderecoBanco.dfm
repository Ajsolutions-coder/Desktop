object FrmManEnderecoBanco: TFrmManEnderecoBanco
  Left = 0
  Top = 0
  Caption = 'Endere'#231'o do Banco de Dados'
  ClientHeight = 85
  ClientWidth = 532
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object lblEndBanco: TLabel
    Left = 24
    Top = 24
    Width = 108
    Height = 15
    Caption = 'Endere'#231'o do Banco :'
  end
  object edtEndBanco: TEdit
    Left = 24
    Top = 45
    Width = 385
    Height = 23
    TabOrder = 0
  end
  object btnEndBanco: TButton
    Left = 419
    Top = 8
    Width = 105
    Height = 25
    Caption = 'Endere'#231'o Banco'
    TabOrder = 1
    OnClick = btnEndBancoClick
  end
  object btnConfirma: TButton
    Left = 419
    Top = 45
    Width = 105
    Height = 25
    Caption = 'Confirma'
    TabOrder = 2
    OnClick = btnConfirmaClick
  end
  object edtEndBancoDialog: TOpenDialog
    Left = 216
    Top = 8
  end
end
