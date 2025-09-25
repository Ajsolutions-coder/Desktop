inherited frmManImpressorasSistema: TfrmManImpressorasSistema
  Caption = 'Impressoras do Sistema'
  ClientHeight = 151
  ClientWidth = 677
  OnCreate = FormCreate
  ExplicitWidth = 683
  ExplicitHeight = 180
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 105
    Width = 677
    ExplicitTop = 105
    ExplicitWidth = 677
    inherited btnFechar: TBitBtn
      Left = 545
      ExplicitLeft = 545
    end
    inherited btnCancelar: TBitBtn
      Left = 419
      ExplicitLeft = 419
    end
    inherited btnConfirmar: TBitBtn
      Left = 544
      ExplicitLeft = 544
    end
  end
  inherited pnlDados: TPanel
    Width = 677
    Height = 105
    ExplicitWidth = 677
    ExplicitHeight = 105
    inherited pgcManutencao: TPageControl
      Width = 673
      Height = 101
      ExplicitWidth = 673
      ExplicitHeight = 101
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 665
        ExplicitHeight = 73
        inherited pnlDadosPrincipais: TPanel
          Width = 665
          Height = 73
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 665
          ExplicitHeight = 73
          object grpImpressora: TGroupBox
            AlignWithMargins = True
            Left = 177
            Top = 8
            Width = 480
            Height = 57
            Align = alClient
            Caption = '| Escolha a impressora |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object cbbImpressora: TComboBox
              Left = 10
              Top = 27
              Width = 460
              Height = 21
              TabOrder = 0
            end
          end
          object grpModelo: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 8
            Width = 163
            Height = 57
            Align = alLeft
            Caption = '| Modelo da Impressora|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object cbbModelo: TComboBox
              Left = 10
              Top = 27
              Width = 143
              Height = 21
              TabOrder = 0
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
