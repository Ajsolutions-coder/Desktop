inherited frmManNFCEConfig: TfrmManNFCEConfig
  Caption = 'Manuten'#231#227'o Configura'#231#227'o NFC-e'
  ClientHeight = 160
  ClientWidth = 568
  ExplicitWidth = 574
  ExplicitHeight = 189
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 114
    Width = 568
    ExplicitTop = 114
    ExplicitWidth = 568
    inherited btnFechar: TBitBtn
      Left = 435
      ExplicitLeft = 435
    end
    inherited btnCancelar: TBitBtn
      Left = 310
      ExplicitLeft = 310
    end
    inherited btnConfirmar: TBitBtn
      Left = 435
      ExplicitLeft = 435
    end
  end
  inherited pnlDados: TPanel
    Width = 568
    Height = 114
    ExplicitWidth = 568
    ExplicitHeight = 114
    inherited pgcManutencao: TPageControl
      Width = 564
      Height = 110
      ExplicitWidth = 564
      ExplicitHeight = 110
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 556
        ExplicitHeight = 82
        inherited pnlDadosPrincipais: TPanel
          Width = 556
          Height = 82
          ExplicitWidth = 556
          ExplicitHeight = 82
          object pnlConfNFe: TPanel
            Left = 2
            Top = 2
            Width = 552
            Height = 78
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlConfNFe'
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            object pnlDadosNFCe: TPanel
              Left = 5
              Top = 2
              Width = 542
              Height = 72
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 0
              object grp1: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 536
                Height = 66
                Align = alClient
                Caption = '| Identifica'#231#227'o |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                object lbl1: TLabel
                  Left = 271
                  Top = 20
                  Width = 57
                  Height = 13
                  Caption = 'S'#233'rie NFC-e'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label1: TLabel
                  Left = 335
                  Top = 20
                  Width = 79
                  Height = 13
                  Caption = 'Descri'#231#227'o NFC-e'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lblDataCadastro: TLabel
                  Left = 74
                  Top = 20
                  Width = 70
                  Height = 13
                  Caption = 'Data Cadastro'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object lblStatus: TLabel
                  Left = 175
                  Top = 20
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
                object lblCodigoECF: TLabel
                  Left = 10
                  Top = 20
                  Width = 33
                  Height = 13
                  Caption = 'C'#243'digo'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object dbedtEMPN_SERIE: TJvDBCalcEdit
                  Left = 271
                  Top = 36
                  Width = 58
                  Height = 21
                  Alignment = taCenter
                  Color = clCream
                  DecimalPlaces = 0
                  DisplayFormat = ',0'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 3
                  DecimalPlacesAlwaysShown = True
                  DataField = 'NFCEC_SERIE'
                end
                object dbedtNFCEC_DESCRICAO: TcxDBTextEdit
                  Left = 335
                  Top = 36
                  DataBinding.DataField = 'NFCEC_DESCRICAO'
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  TabOrder = 4
                  Width = 191
                end
                object dbedtNFCEC_DATA_CADASTRO: TJvDBDateEdit
                  Left = 74
                  Top = 36
                  Width = 95
                  Height = 21
                  DataField = 'NFCEC_DATA_CADASTRO'
                  ReadOnly = True
                  Enabled = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowNullDate = False
                  TabOrder = 1
                  DisabledTextColor = clBlack
                end
                object dbcbbNFCEC_STATUS: TJvDBComboBox
                  Left = 175
                  Top = 36
                  Width = 90
                  Height = 22
                  Style = csOwnerDrawFixed
                  DataField = 'NFCEC_STATUS'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Items.Strings = (
                    'ATIVO'
                    'INATIVO')
                  ParentFont = False
                  TabOrder = 2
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
                object dbedtNFCEC_ID: TcxDBTextEdit
                  Left = 10
                  Top = 36
                  DataBinding.DataField = 'NFCEC_ID'
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = True
                  Style.Color = clInactiveBorder
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  TabOrder = 0
                  Width = 58
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 912
    Top = 224
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 912
    Top = 272
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 912
    Top = 328
    PixelsPerInch = 96
  end
  object JvSelectDirectory1: TJvSelectDirectory
    Left = 600
    Top = 360
  end
  object dlgOpen: TOpenDialog
    Left = 688
    Top = 104
  end
end
