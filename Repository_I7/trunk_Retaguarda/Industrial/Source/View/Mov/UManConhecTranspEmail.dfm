inherited FrmManConhecTranspEmail: TFrmManConhecTranspEmail
  Caption = 'Enviar E-mail CT-e'
  ClientHeight = 200
  ClientWidth = 415
  ExplicitWidth = 421
  ExplicitHeight = 229
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 154
    Width = 415
    ExplicitTop = 154
    ExplicitWidth = 415
    inherited btnFechar: TBitBtn
      Left = 160
      ExplicitLeft = 160
    end
    inherited btnConfirmar: TBitBtn
      Left = 284
      Caption = 'Enviar [F12]'
      ExplicitLeft = 284
    end
    inherited btnCancelar: TBitBtn
      Left = 20
      Top = 6
      ExplicitLeft = 20
      ExplicitTop = 6
    end
  end
  inherited pnlDados: TPanel
    Width = 415
    Height = 154
    ExplicitWidth = 415
    ExplicitHeight = 154
    inherited pgcManutencao: TPageControl
      Width = 411
      Height = 150
      ExplicitWidth = 411
      ExplicitHeight = 150
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 403
        ExplicitHeight = 122
        inherited pnlDadosPrincipais: TPanel
          Width = 403
          Height = 122
          ExplicitWidth = 403
          ExplicitHeight = 122
          object grp2: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 393
            Height = 58
            Align = alClient
            Caption = '| Op'#231#245'es Envio |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            object rdgrpOpcoes: TcxRadioGroup
              AlignWithMargins = True
              Left = 8
              Top = 18
              Align = alClient
              Alignment = alCenterCenter
              ParentFont = False
              Properties.Columns = 33
              Properties.Items = <
                item
                  Caption = 'Tomador Servi'#231'o'
                end
                item
                  Caption = 'Contador'
                end
                item
                  Caption = 'Informar e-mail'
                end>
              Properties.OnEditValueChanged = rdgrpOpcoesPropertiesEditValueChanged
              ItemIndex = 0
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clNavy
              Style.IsFontAssigned = True
              TabOrder = 0
              OnExit = rdgrpOpcoesExit
              Height = 32
              Width = 377
            end
          end
          object grpCliente: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 66
            Width = 393
            Height = 51
            Margins.Top = 0
            Align = alBottom
            Caption = '| E-mail Destinat'#225'rio |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            DesignSize = (
              393
              51)
            object edtEmail: TcxTextEdit
              Left = 9
              Top = 19
              Anchors = [akLeft, akTop, akRight]
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 376
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 32
    Top = 376
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 16
    Top = 376
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 8
    Top = 376
    PixelsPerInch = 96
  end
end
