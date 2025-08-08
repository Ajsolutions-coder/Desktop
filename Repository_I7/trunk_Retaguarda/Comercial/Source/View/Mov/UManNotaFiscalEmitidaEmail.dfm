inherited FrmManNotaFiscalEmitidaEmail: TFrmManNotaFiscalEmitidaEmail
  Caption = 'Enviar E-mail NF-e'
  ClientHeight = 190
  ClientWidth = 413
  ExplicitWidth = 419
  ExplicitHeight = 219
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 144
    Width = 413
    ExplicitTop = 144
    ExplicitWidth = 413
    inherited btnFechar: TBitBtn
      Left = 281
      ExplicitLeft = 281
    end
    inherited btnCancelar: TBitBtn
      Left = 152
      ExplicitLeft = 152
    end
    inherited btnConfirmar: TBitBtn
      Left = 280
      ExplicitLeft = 280
    end
  end
  inherited pnlDados: TPanel
    Width = 413
    Height = 144
    ExplicitWidth = 413
    ExplicitHeight = 144
    inherited pgcManutencao: TPageControl
      Width = 409
      Height = 140
      ActivePage = nil
      ExplicitWidth = 409
      ExplicitHeight = 140
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 401
        ExplicitHeight = 130
        inherited pnlDadosPrincipais: TPanel
          Width = 401
          Height = 130
          ExplicitWidth = 401
          ExplicitHeight = 130
          object grp2: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 391
            Height = 66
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
                  Caption = 'Destinat'#225'rios'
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
              Height = 40
              Width = 375
            end
          end
          object grpCliente: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 74
            Width = 391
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
              391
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
              Width = 374
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 392
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 128
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 224
    Top = 392
    PixelsPerInch = 96
  end
end
