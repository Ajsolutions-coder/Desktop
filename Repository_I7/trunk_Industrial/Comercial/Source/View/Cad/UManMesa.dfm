inherited FrmManMesa: TFrmManMesa
  Caption = 'Manuten'#231#227'o de Mesa'
  ClientHeight = 145
  ClientWidth = 408
  ExplicitWidth = 414
  ExplicitHeight = 174
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 99
    Width = 408
    ExplicitTop = 99
    ExplicitWidth = 427
    inherited btnFechar: TBitBtn
      Left = 276
      ExplicitLeft = 295
    end
    inherited btnCancelar: TBitBtn
      Left = 147
      ExplicitLeft = 166
    end
    inherited btnConfirmar: TBitBtn
      Left = 275
      ExplicitLeft = 294
    end
  end
  inherited pnlDados: TPanel
    Width = 408
    Height = 99
    ExplicitWidth = 427
    ExplicitHeight = 99
    inherited pgcManutencao: TPageControl
      Width = 404
      Height = 95
      ExplicitWidth = 423
      ExplicitHeight = 95
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 415
        ExplicitHeight = 67
        inherited pnlDadosPrincipais: TPanel
          Width = 396
          Height = 67
          ExplicitWidth = 415
          ExplicitHeight = 67
          object Label1: TLabel
            Left = 10
            Top = 14
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 264
            Top = 14
            Width = 37
            Height = 13
            Caption = 'N'#250'mero'
            FocusControl = dbedtMES_NUMERO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl37: TLabel
            Left = 137
            Top = 14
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
          object dbedtMES_NUMERO: TcxDBTextEdit
            Left = 264
            Top = 30
            DataBinding.DataField = 'MES_NUMERO'
            DataBinding.DataSource = DMMesa.dsTB_MESA
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 0
            Width = 121
          end
          object dbedtMES_ID: TcxDBTextEdit
            Left = 10
            Top = 30
            DataBinding.DataField = 'MES_ID'
            DataBinding.DataSource = DMMesa.dsTB_MESA
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = True
            Style.Color = clInactiveBorder
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 1
            Width = 121
          end
          object dbcbbMES_STATUS: TJvDBComboBox
            Left = 137
            Top = 30
            Width = 121
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'MES_STATUS'
            DataSource = DMMesa.dsTB_MESA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'LIVRE'
              'ABERTA'
              'FECHADA'
              'CONSUMINDO'
              'OCIOSA'
              'RESERVADA'
              'INATIVA ')
            ParentFont = False
            TabOrder = 2
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'L'
              'A'
              'F'
              'C'
              'O'
              'R'
              'I')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 40
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 80
    Top = 408
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 256
    Top = 432
    PixelsPerInch = 96
  end
end
