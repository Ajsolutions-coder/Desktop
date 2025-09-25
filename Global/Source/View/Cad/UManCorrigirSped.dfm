inherited frmManCorrigirSped: TfrmManCorrigirSped
  Caption = 'Corrigir Dados Rateio Cupom'
  ClientHeight = 196
  ClientWidth = 270
  ExplicitWidth = 276
  ExplicitHeight = 225
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 150
    Width = 270
    ExplicitTop = 150
    ExplicitWidth = 270
    inherited btnFechar: TBitBtn
      Left = 138
      ExplicitLeft = 138
    end
    inherited btnConfirmar: TBitBtn
      Left = 139
      ExplicitLeft = 139
    end
    inherited btnCancelar: TBitBtn
      Left = 14
      ExplicitLeft = 14
    end
  end
  inherited pnlDados: TPanel
    Width = 270
    Height = 150
    ExplicitWidth = 270
    ExplicitHeight = 150
    inherited pgcManutencao: TPageControl
      Width = 266
      Height = 146
      ExplicitWidth = 266
      ExplicitHeight = 146
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 258
        ExplicitHeight = 118
        inherited pnlDadosPrincipais: TPanel
          Width = 258
          Height = 118
          ExplicitWidth = 258
          ExplicitHeight = 118
          object grpPeriodo: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 248
            Height = 67
            Align = alTop
            Caption = '| Informe o per'#237'odo da consulta |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            object Label3: TLabel
              Left = 10
              Top = 22
              Width = 53
              Height = 13
              Caption = 'Data Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 127
              Top = 22
              Width = 48
              Height = 13
              Caption = 'Data Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDataInicial: TJvDateEdit
              Left = 10
              Top = 37
              Width = 111
              Height = 21
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 0
            end
            object edtDataFinal: TJvDateEdit
              Left = 127
              Top = 37
              Width = 111
              Height = 21
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 1
            end
          end
          object pbStatus: TcxProgressBar
            AlignWithMargins = True
            Left = 5
            Top = 78
            Align = alClient
            Properties.OverloadBeginColor = clBlue
            Properties.OverloadEndColor = clBlue
            Properties.PeakColor = clBlue
            Properties.SolidTextColor = True
            TabOrder = 1
            Width = 248
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
