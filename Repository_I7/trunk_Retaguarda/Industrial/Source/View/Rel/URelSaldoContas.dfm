inherited frmRelSaldoContas: TfrmRelSaldoContas
  Caption = 'Relat'#243'rio Saldo de Contas'
  ClientHeight = 147
  ClientWidth = 262
  ExplicitWidth = 278
  ExplicitHeight = 186
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 87
    Width = 262
    ExplicitTop = 102
    ExplicitWidth = 266
    inherited btnCancelar: TBitBtn
      Left = 9
      ExplicitLeft = 9
    end
    inherited btnConfirmar: TBitBtn
      Left = 133
      OnClick = btnConfirmarClick
      ExplicitLeft = 133
    end
  end
  inherited pnlDados: TPanel
    Width = 262
    Height = 87
    ExplicitWidth = 266
    ExplicitHeight = 102
    inherited pgcManutencao: TPageControl
      Width = 262
      Height = 84
      ExplicitWidth = 262
      ExplicitHeight = 98
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 254
        ExplicitHeight = 56
        inherited pnlFiltros: TPanel
          Width = 254
          Height = 56
          ExplicitWidth = 254
          ExplicitHeight = 70
          object grpDataBase: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 128
            Height = 46
            Align = alLeft
            Caption = '| Data Base |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitHeight = 60
            object edtDataBase: TJvDateEdit
              Left = 10
              Top = 29
              Width = 108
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
          end
          object grpSistema: TGroupBox
            AlignWithMargins = True
            Left = 139
            Top = 5
            Width = 110
            Height = 46
            Align = alRight
            Caption = '| Sistema |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 1
            ExplicitHeight = 60
            object cbbSistema: TJvComboBox
              Left = 10
              Top = 29
              Width = 90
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
              Text = 'TODOS'
              Items.Strings = (
                'TODOS'
                'SIM'
                'N'#195'O')
              ItemIndex = 0
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 250
        ExplicitHeight = 55
        inherited pnlConfRDPrint: TPanel
          Width = 254
          Height = 70
          ExplicitWidth = 254
          ExplicitHeight = 70
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
