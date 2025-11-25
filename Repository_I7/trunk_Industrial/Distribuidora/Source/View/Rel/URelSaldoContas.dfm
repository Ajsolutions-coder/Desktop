inherited frmRelSaldoContas: TfrmRelSaldoContas
  Caption = 'Relat'#243'rio Saldo de Contas'
  ClientHeight = 148
  ClientWidth = 266
  ExplicitWidth = 272
  ExplicitHeight = 177
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 102
    Width = 266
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
    Width = 266
    Height = 102
    ExplicitWidth = 266
    ExplicitHeight = 102
    inherited pgcManutencao: TPageControl
      Width = 262
      Height = 98
      ExplicitWidth = 262
      ExplicitHeight = 98
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 254
        ExplicitHeight = 70
        inherited pnlFiltros: TPanel
          Width = 254
          Height = 70
          ExplicitWidth = 254
          ExplicitHeight = 70
          object grpDataBase: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 128
            Height = 60
            Align = alLeft
            Caption = '| Data Base |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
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
            Height = 60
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
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 254
        ExplicitHeight = 70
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
  inherited RDprint: TRDprint
    Left = 312
    Top = 384
  end
end
