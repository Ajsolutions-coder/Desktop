inherited frmManLocalEmbarqueExterior: TfrmManLocalEmbarqueExterior
  Caption = 'Manuten'#231#227'o Local Embarque Exterior'
  ClientHeight = 155
  OnClose = FormClose
  ExplicitWidth = 639
  ExplicitHeight = 184
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 109
    ExplicitTop = 159
  end
  inherited pnlDados: TPanel
    Height = 109
    ExplicitHeight = 159
    inherited pgcManutencao: TPageControl
      Height = 105
      ExplicitHeight = 155
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 127
        inherited pnlDadosPrincipais: TPanel
          Height = 77
          ExplicitHeight = 127
          object grpDados: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 611
            Height = 67
            Align = alClient
            Caption = '| Dados Local Embarque |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitTop = 10
            ExplicitHeight = 65
            object Label1: TLabel
              Left = 10
              Top = 21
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
            object Label21: TLabel
              Left = 79
              Top = 21
              Width = 33
              Height = 13
              Caption = 'Estado'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label3: TLabel
              Left = 252
              Top = 21
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Color = clBtnFace
              FocusControl = dbedtLEM_LOCALEMBARQUE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtLEM_ID: TcxDBTextEdit
              Left = 10
              Top = 37
              DataBinding.DataField = 'LEM_ID'
              DataBinding.DataSource = DMLocalEmbarqueExterior.dsTB_LOCAL_EMBARQUE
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
              Width = 63
            end
            object dbedtLEM_LOCALEMBARQUE: TcxDBTextEdit
              Left = 252
              Top = 37
              DataBinding.DataField = 'LEM_LOCALEMBARQUE'
              DataBinding.DataSource = DMLocalEmbarqueExterior.dsTB_LOCAL_EMBARQUE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Color = clWhite
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 2
              Width = 349
            end
            object dbcbbLEM_ESTADO: TcxDBLookupComboBox
              Left = 79
              Top = 37
              DataBinding.DataField = 'LEM_ESTADO'
              DataBinding.DataSource = DMLocalEmbarqueExterior.dsTB_LOCAL_EMBARQUE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'EST_SIGLA'
              Properties.ListColumns = <
                item
                  FieldName = 'EST_NOME'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMCidade.dsLISTA_ESTADO
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 167
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 88
    Top = 264
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 80
    Top = 280
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
