object FormObtemCampo: TFormObtemCampo
  Left = 644
  Top = 278
  BorderStyle = bsDialog
  Caption = 'Entre com a Informa'#231#227'o'
  ClientHeight = 169
  ClientWidth = 418
  Color = clBtnFace
  Constraints.MinHeight = 170
  Constraints.MinWidth = 420
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -19
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  DesignSize = (
    418
    169)
  TextHeight = 24
  object edtResposta: TEdit
    Left = 32
    Top = 79
    Width = 348
    Height = 32
    Anchors = [akLeft, akRight, akBottom]
    TabOrder = 0
    OnChange = edtRespostaChange
    OnKeyDown = edtRespostaKeyDown
    OnKeyPress = edtRespostaKeyPress
    ExplicitTop = 80
    ExplicitWidth = 356
  end
  object btOk: TBitBtn
    Left = 288
    Top = 126
    Width = 103
    Height = 35
    Anchors = [akRight, akBottom]
    Caption = '&OK'
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 1
    ExplicitLeft = 296
    ExplicitTop = 127
  end
  object btCancel: TBitBtn
    Left = 179
    Top = 126
    Width = 103
    Height = 35
    Anchors = [akRight, akBottom]
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 3
    ExplicitLeft = 187
    ExplicitTop = 127
  end
  object pTitulo: TPanel
    Left = 0
    Top = 0
    Width = 418
    Height = 55
    Align = alTop
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 4
    ExplicitWidth = 422
    ExplicitHeight = 56
    object lTitulo: TLabel
      Left = 1
      Top = 1
      Width = 50
      Height = 24
      Align = alClient
      Alignment = taCenter
      Caption = 'lTitulo'
      Layout = tlCenter
      WordWrap = True
    end
  end
  object btVoltar: TBitBtn
    Left = 32
    Top = 126
    Width = 97
    Height = 35
    Anchors = [akLeft, akBottom]
    Caption = 'Voltar'
    Kind = bkRetry
    NumGlyphs = 2
    TabOrder = 2
    ExplicitTop = 127
  end
end
