object frmManOrcamentoAlterarParcela: TfrmManOrcamentoAlterarParcela
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Alterar parcelas geradas'
  ClientHeight = 351
  ClientWidth = 289
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pgcManutencao: TPageControl
    AlignWithMargins = True
    Left = 3
    Top = 3
    Width = 283
    Height = 345
    ActivePage = tsDadosPrincipais
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 2
    ExplicitTop = 2
    ExplicitWidth = 347
    ExplicitHeight = 305
    object tsDadosPrincipais: TTabSheet
      Caption = 'Dados Principais'
      ExplicitWidth = 503
      ExplicitHeight = 277
      object pnlDadosPrincipais: TPanel
        Left = 0
        Top = 0
        Width = 275
        Height = 317
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        ParentBackground = False
        ShowCaption = False
        TabOrder = 0
        ExplicitWidth = 503
        ExplicitHeight = 277
        object lbl1: TLabel
          Left = 15
          Top = 99
          Width = 180
          Height = 25
          Caption = 'Data Vencimento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -21
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl2: TLabel
          Left = 15
          Top = 15
          Width = 120
          Height = 25
          Caption = 'Documento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -21
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl13: TLabel
          Left = 15
          Top = 183
          Width = 139
          Height = 25
          Caption = 'Valor Parcela'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -21
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object edtRecDocumento: TcxTextEdit
          Left = 15
          Top = 43
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -35
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 0
          Width = 244
        end
        object edtDtVencimento: TJvDateEdit
          Left = 15
          Top = 127
          Width = 244
          Height = 50
          CheckOnExit = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowNullDate = False
          TabOrder = 1
          DisabledTextColor = clBackground
        end
        object edtRecValor: TJvCalcEdit
          Left = 15
          Top = 211
          Width = 244
          Height = 41
          DisplayFormat = ',0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -27
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          DecimalPlacesAlwaysShown = True
        end
        object edtRecValorEditado: TJvCalcEdit
          Left = 284
          Top = 15
          Width = 175
          Height = 41
          DisplayFormat = ',0.00'
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -27
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          Visible = False
          DecimalPlacesAlwaysShown = True
        end
        object edtRecId: TcxTextEdit
          Left = 284
          Top = 62
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -27
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 4
          Visible = False
          Width = 182
        end
        object pnlControles: TPanel
          Left = 2
          Top = 269
          Width = 271
          Height = 46
          Align = alBottom
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowCaption = False
          TabOrder = 5
          ExplicitLeft = 0
          ExplicitTop = 309
          ExplicitWidth = 351
          object btnCancelar: TBitBtn
            AlignWithMargins = True
            Left = 4
            Top = 5
            Width = 128
            Height = 36
            Align = alRight
            Caption = 'Cancelar [ESC]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Glyph.Data = {
              DE010000424DDE01000000000000760000002800000024000000120000000100
              0400000000006801000000000000000000001000000000000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              333333333333333333333333000033338833333333333333333F333333333333
              0000333911833333983333333388F333333F3333000033391118333911833333
              38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
              911118111118333338F3338F833338F3000033333911111111833333338F3338
              3333F8330000333333911111183333333338F333333F83330000333333311111
              8333333333338F3333383333000033333339111183333333333338F333833333
              00003333339111118333333333333833338F3333000033333911181118333333
              33338333338F333300003333911183911183333333383338F338F33300003333
              9118333911183333338F33838F338F33000033333913333391113333338FF833
              38F338F300003333333333333919333333388333338FFF830000333333333333
              3333333333333333333888330000333333333333333333333333333333333333
              0000}
            NumGlyphs = 2
            ParentFont = False
            TabOrder = 1
            OnClick = btnCancelarClick
            ExplicitLeft = 1
          end
          object btnConfirmar: TBitBtn
            AlignWithMargins = True
            Left = 138
            Top = 5
            Width = 128
            Height = 36
            Align = alRight
            Caption = 'Confirmar [F12]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Glyph.Data = {
              DE010000424DDE01000000000000760000002800000024000000120000000100
              0400000000006801000000000000000000001000000000000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              3333333333333333333333330000333333333333333333333333F33333333333
              00003333344333333333333333388F3333333333000033334224333333333333
              338338F3333333330000333422224333333333333833338F3333333300003342
              222224333333333383333338F3333333000034222A22224333333338F338F333
              8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
              33333338F83338F338F33333000033A33333A222433333338333338F338F3333
              0000333333333A222433333333333338F338F33300003333333333A222433333
              333333338F338F33000033333333333A222433333333333338F338F300003333
              33333333A222433333333333338F338F00003333333333333A22433333333333
              3338F38F000033333333333333A223333333333333338F830000333333333333
              333A333333333333333338330000333333333333333333333333333333333333
              0000}
            NumGlyphs = 2
            ParentFont = False
            TabOrder = 0
            OnClick = btnConfirmarClick
            ExplicitLeft = 136
          end
        end
      end
    end
  end
  object ACBrEnterTab: TACBrEnterTab
    EnterAsTab = True
    Left = 414
    Top = 177
  end
end
