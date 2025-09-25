inherited frmManRevenda: TfrmManRevenda
  Caption = 'Manuten'#231#227'o de Revenda Parmasoft'
  ClientHeight = 163
  ClientWidth = 453
  ExplicitWidth = 459
  ExplicitHeight = 192
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 117
    Width = 453
    ExplicitTop = 117
    ExplicitWidth = 453
    inherited btnFechar: TBitBtn
      Left = 320
      ExplicitLeft = 320
    end
    inherited btnCancelar: TBitBtn
      Left = 195
      ExplicitLeft = 195
    end
    inherited btnConfirmar: TBitBtn
      Left = 320
      ExplicitLeft = 320
    end
  end
  inherited pnlDados: TPanel
    Width = 453
    Height = 117
    ExplicitWidth = 453
    ExplicitHeight = 117
    inherited pgcManutencao: TPageControl
      Width = 449
      Height = 113
      ExplicitWidth = 449
      ExplicitHeight = 113
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 441
        ExplicitHeight = 85
        inherited pnlDadosPrincipais: TPanel
          Width = 441
          Height = 85
          ExplicitWidth = 441
          ExplicitHeight = 85
          object grpCliente: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 431
            Height = 76
            Align = alTop
            Caption = '| Revenda |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 0
            object Label3: TLabel
              Left = 90
              Top = 22
              Width = 27
              Height = 13
              Caption = 'Nome'
              Color = clBtnFace
              FocusControl = dbedtREV_NOME
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label21: TLabel
              Left = 10
              Top = 22
              Width = 31
              Height = 13
              Caption = 'Status'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtREV_NOME: TcxDBTextEdit
              Left = 90
              Top = 38
              DataBinding.DataField = 'REV_NOME'
              DataBinding.DataSource = DMLicencas.dsLISTA_REVENDA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Color = clWhite
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 1
              Width = 330
            end
            object dbcbbREV_STATUS: TJvDBComboBox
              Left = 10
              Top = 38
              Width = 74
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'REV_STATUS'
              DataSource = DMLicencas.dsLISTA_REVENDA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'ATIVO'
                'INATIVO')
              ParentFont = False
              TabOrder = 0
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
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
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 88
    Top = 432
  end
  inherited ApplicationEvents: TApplicationEvents
    OnException = ApplicationEventsException
    Left = 88
    Top = 480
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 88
    Top = 536
    PixelsPerInch = 96
  end
end
