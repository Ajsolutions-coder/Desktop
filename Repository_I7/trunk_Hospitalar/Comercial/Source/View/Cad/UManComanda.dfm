inherited FrmManComanda: TFrmManComanda
  Caption = 'Manuten'#231#227'o de Comanda'
  ClientHeight = 145
  ClientWidth = 427
  ExplicitWidth = 433
  ExplicitHeight = 174
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 99
    Width = 427
    ExplicitTop = 99
    ExplicitWidth = 427
    inherited btnFechar: TBitBtn
      Left = 295
      ExplicitLeft = 295
    end
    inherited btnConfirmar: TBitBtn
      Left = 294
      ExplicitLeft = 294
    end
    inherited btnCancelar: TBitBtn
      Left = 166
      ExplicitLeft = 166
    end
  end
  inherited pnlDados: TPanel
    Width = 427
    Height = 99
    ExplicitWidth = 427
    ExplicitHeight = 99
    inherited pgcManutencao: TPageControl
      Width = 423
      Height = 95
      ExplicitWidth = 423
      ExplicitHeight = 95
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 415
        ExplicitHeight = 67
        inherited pnlDadosPrincipais: TPanel
          Width = 415
          Height = 67
          ExplicitWidth = 415
          ExplicitHeight = 67
          object Label1: TLabel
            Left = 9
            Top = 10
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
            Left = 263
            Top = 10
            Width = 37
            Height = 13
            Caption = 'N'#250'mero'
            FocusControl = dbedtCOM_NUMERO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl37: TLabel
            Left = 136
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
          object dbedtCOM_NUMERO: TcxDBTextEdit
            Left = 263
            Top = 26
            DataBinding.DataField = 'COM_NUMERO'
            DataBinding.DataSource = DMComanda.dsTB_COMANDA
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 0
            Width = 121
          end
          object dbedtCOM_ID: TcxDBTextEdit
            Left = 9
            Top = 26
            DataBinding.DataField = 'COM_ID'
            DataBinding.DataSource = DMComanda.dsTB_COMANDA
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
          object dbcbbCOM_STATUS: TJvDBComboBox
            Left = 136
            Top = 26
            Width = 121
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'COM_STATUS'
            DataSource = DMComanda.dsTB_COMANDA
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
