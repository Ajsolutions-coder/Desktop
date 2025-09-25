inherited FrmManLicencaAlterar: TFrmManLicencaAlterar
  Caption = 'Alterar Status Licen'#231'a'
  ClientHeight = 121
  ClientWidth = 272
  ExplicitWidth = 278
  ExplicitHeight = 150
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 75
    Width = 272
    ExplicitTop = 75
    ExplicitWidth = 272
    inherited btnFechar: TBitBtn
      Left = 140
      ExplicitLeft = 140
    end
    inherited btnCancelar: TBitBtn
      Left = 11
      ExplicitLeft = 11
    end
    inherited btnConfirmar: TBitBtn
      Left = 139
      ExplicitLeft = 139
    end
  end
  inherited pnlDados: TPanel
    Width = 272
    Height = 75
    ExplicitWidth = 272
    ExplicitHeight = 75
    inherited pgcManutencao: TPageControl
      Width = 268
      Height = 71
      ExplicitWidth = 268
      ExplicitHeight = 71
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 260
        ExplicitHeight = 61
        inherited pnlDadosPrincipais: TPanel
          Width = 260
          Height = 61
          ExplicitWidth = 260
          ExplicitHeight = 61
          object lbl1: TLabel
            Left = 132
            Top = 10
            Width = 40
            Height = 13
            Caption = 'Validade'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 10
            Top = 10
            Width = 31
            Height = 13
            Caption = 'Status'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object cbbStatus: TJvComboBox
            Left = 11
            Top = 25
            Width = 115
            Height = 21
            Style = csOwnerDrawVariable
            CharCase = ecUpperCase
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            ParentFont = False
            TabOrder = 0
            Text = '     '
            Items.Strings = (
              '     '
              'VALIDADE'
              'ATIVO'
              'BLOQUEADO'
              'INATIVO')
            ItemIndex = 0
          end
          object edtValidade: TJvDateEdit
            Left = 132
            Top = 25
            Width = 115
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
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
