inherited frmDescontoAcrescimo: TfrmDescontoAcrescimo
  Caption = ''
  ClientHeight = 398
  ClientWidth = 284
  ExplicitWidth = 290
  ExplicitHeight = 427
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 343
    Width = 284
    Height = 55
    ExplicitTop = 343
    ExplicitWidth = 284
    ExplicitHeight = 55
    inherited btnConfirmar: TBitBtn
      Left = 142
      Top = 2
      Width = 140
      Height = 51
      Align = alRight
      ExplicitLeft = 142
      ExplicitTop = 2
      ExplicitWidth = 140
      ExplicitHeight = 51
    end
    inherited btnFechar: TBitBtn
      Left = 152
      Top = 65
      Enabled = False
      Visible = False
      ExplicitLeft = 152
      ExplicitTop = 65
    end
    inherited btnCancelar: TBitBtn
      Left = 2
      Top = 2
      Width = 140
      Height = 51
      Align = alRight
      ExplicitLeft = 2
      ExplicitTop = 2
      ExplicitWidth = 140
      ExplicitHeight = 51
    end
  end
  inherited pnlDados: TPanel
    Width = 284
    Height = 343
    ExplicitWidth = 284
    ExplicitHeight = 343
    inherited pgcManutencao: TPageControl
      Width = 280
      Height = 339
      ExplicitWidth = 280
      ExplicitHeight = 339
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 272
        ExplicitHeight = 311
        inherited pnlDadosPrincipais: TPanel
          Width = 272
          Height = 311
          ExplicitWidth = 272
          ExplicitHeight = 311
          object lblDescricao: TLabel
            Left = 2
            Top = 2
            Width = 268
            Height = 43
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -21
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
            ExplicitLeft = 4
            ExplicitTop = 10
            ExplicitWidth = 412
          end
          object lblMenuFiscal: TLabel
            Left = 2
            Top = 282
            Width = 268
            Height = 26
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = '[Ctrl+F12]: Menu Fiscal'
            Color = clBtnFace
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            ExplicitTop = 241
            ExplicitWidth = 282
          end
          object rgTipo: TcxRadioGroup
            Left = 2
            Top = 45
            Align = alTop
            Alignment = alCenterCenter
            ParentFont = False
            Properties.Items = <
              item
                Caption = '[F2] - Valor '
              end
              item
                Caption = '[F3] - Percentual'
              end
              item
                Caption = '[F4] - Total'
              end
              item
                Caption = '[F5] - Valor Unit'#225'rio'
              end>
            ItemIndex = 0
            Style.BorderColor = clAppWorkSpace
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -21
            Style.Font.Name = 'Arial'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 0
            Height = 148
            Width = 268
          end
          object edtValor: TJvCalcEdit
            Left = 2
            Top = 193
            Width = 268
            Height = 89
            Align = alTop
            Alignment = taCenter
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -67
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = False
            TabOrder = 1
            DecimalPlacesAlwaysShown = False
            OnChange = edtValorChange
            OnKeyDown = edtValorKeyDown
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 264
    Top = 408
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 416
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 400
    PixelsPerInch = 96
  end
end
