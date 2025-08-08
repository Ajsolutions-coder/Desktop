inherited frmRelListagemReserva: TfrmRelListagemReserva
  Caption = 'Listagem Status Apartamento'
  ClientHeight = 159
  ClientWidth = 285
  ExplicitWidth = 301
  ExplicitHeight = 198
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 99
    Width = 285
    ExplicitTop = 114
    ExplicitWidth = 289
    inherited btnCancelar: TBitBtn
      Left = 31
      ExplicitLeft = 31
    end
    inherited btnConfirmar: TBitBtn
      Left = 156
      OnClick = btnConfirmarClick
      ExplicitLeft = 156
    end
  end
  inherited pnlDados: TPanel
    Width = 285
    Height = 99
    ExplicitWidth = 289
    ExplicitHeight = 114
    inherited pgcManutencao: TPageControl
      Width = 285
      Height = 96
      ExplicitWidth = 285
      ExplicitHeight = 110
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 277
        ExplicitHeight = 68
        inherited pnlFiltros: TPanel
          Width = 277
          Height = 68
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 277
          ExplicitHeight = 82
          object grpPeriodo: TGroupBox
            AlignWithMargins = True
            Left = 142
            Top = 8
            Width = 127
            Height = 52
            Align = alRight
            Caption = '| Informe a Data |'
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
            TabOrder = 1
            ExplicitHeight = 66
            object edtDataInicial: TJvDateEdit
              Left = 10
              Top = 34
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
          object grpStatus: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 8
            Width = 128
            Height = 52
            Align = alLeft
            Caption = '| Status |'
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
            TabOrder = 0
            ExplicitHeight = 66
            object cbbStatus: TJvComboBox
              Left = 10
              Top = 34
              Width = 108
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
              Text = 'RESERVADO'
              Items.Strings = (
                'RESERVADO'
                'OCUPADO')
              ItemIndex = 0
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 273
        ExplicitHeight = 67
        inherited pnlConfRDPrint: TPanel
          Width = 277
          Height = 82
          ExplicitWidth = 277
          ExplicitHeight = 82
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
