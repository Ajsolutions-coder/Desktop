inherited frmManCorrigirSped: TfrmManCorrigirSped
  Caption = 'Corrigir Dados Sped Fiscal'
  ClientHeight = 161
  ClientWidth = 283
  ExplicitWidth = 289
  ExplicitHeight = 190
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 115
    Width = 283
    ExplicitTop = 115
    ExplicitWidth = 283
    inherited btnConfirmar: TBitBtn
      Left = 152
      Top = 6
      ExplicitLeft = 152
      ExplicitTop = 6
    end
    inherited btnFechar: TBitBtn
      Left = 151
      ExplicitLeft = 151
    end
    inherited btnCancelar: TBitBtn
      Left = 24
      ExplicitLeft = 24
    end
  end
  inherited pnlDados: TPanel
    Width = 283
    Height = 115
    ExplicitWidth = 283
    ExplicitHeight = 115
    inherited pgcManutencao: TPageControl
      Width = 279
      Height = 111
      ExplicitWidth = 279
      ExplicitHeight = 111
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 271
        ExplicitHeight = 83
        inherited pnlDadosPrincipais: TPanel
          Width = 271
          Height = 83
          ExplicitWidth = 271
          ExplicitHeight = 83
          object grpMes: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 173
            Height = 73
            Align = alLeft
            Caption = '| M'#234's |'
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
            object cbbMes: TJvComboBox
              Left = 10
              Top = 34
              Width = 153
              Height = 19
              Style = csOwnerDrawVariable
              CharCase = ecUpperCase
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 13
              ParentFont = False
              TabOrder = 0
              Text = ''
              Items.Strings = (
                'JANEIRO'
                'FEVEREIRO'
                'MARCO'
                'ABRIL'
                'MAIO'
                'JUNHO'
                'JULHO'
                'AGOSTO'
                'SETEMBRO'
                'OUTUBRO'
                'NOVEMBRO'
                'DEZEMBRO')
            end
          end
          object grpAno: TGroupBox
            AlignWithMargins = True
            Left = 184
            Top = 5
            Width = 82
            Height = 73
            Align = alRight
            Caption = '| Ano  |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object edtAno: TcxTextEdit
              Left = 10
              Top = 32
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 62
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
