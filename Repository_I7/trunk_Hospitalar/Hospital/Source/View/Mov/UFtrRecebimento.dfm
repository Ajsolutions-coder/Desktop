object FrmFtrRecebimento: TFrmFtrRecebimento
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Filtro de Recebimentos'
  ClientHeight = 303
  ClientWidth = 698
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 13
  object pnlControles: TPanel
    Left = 0
    Top = 257
    Width = 698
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
    TabOrder = 1
    ExplicitTop = 256
    ExplicitWidth = 694
    DesignSize = (
      698
      46)
    object btnCancelar: TBitBtn
      Left = 437
      Top = 9
      Width = 122
      Height = 30
      Anchors = [akRight, akBottom]
      Cancel = True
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
      ExplicitLeft = 433
    end
    object btnConfirmar: TBitBtn
      Left = 561
      Top = 9
      Width = 122
      Height = 30
      Anchors = [akRight, akBottom]
      Caption = 'Filtrar [F12]'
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
      ExplicitLeft = 557
    end
  end
  object pnlDados: TPanel
    Left = 0
    Top = 0
    Width = 698
    Height = 257
    Align = alClient
    BevelInner = bvRaised
    BevelOuter = bvLowered
    ParentBackground = False
    ShowCaption = False
    TabOrder = 0
    ExplicitWidth = 694
    ExplicitHeight = 256
    object pnlFiltros: TPanel
      Left = 2
      Top = 2
      Width = 694
      Height = 253
      Align = alClient
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Caption = 'pnlFiltros'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ShowCaption = False
      TabOrder = 0
      ExplicitWidth = 690
      ExplicitHeight = 252
      object pnl1: TPanel
        Left = 2
        Top = 2
        Width = 690
        Height = 83
        Align = alTop
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        TabOrder = 0
        ExplicitWidth = 686
        object grpStatus: TGroupBox
          AlignWithMargins = True
          Left = 7
          Top = 7
          Width = 140
          Height = 69
          Align = alLeft
          Caption = '| Status |'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object cbbStatus: TJvComboBox
            Left = 8
            Top = 32
            Width = 123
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
            Text = 'TODOS'
            Items.Strings = (
              'TODOS'
              'ABERTO'
              'PARCIALMENTE BAIXADO'
              'BAIXADO'
              'BOLETO'
              'PAGO NO CART'#195'O'
              'CANCELADO'
              'NEGOCIADO')
            ItemIndex = 0
          end
        end
        object grpDocumento: TGroupBox
          AlignWithMargins = True
          Left = 249
          Top = 7
          Width = 98
          Height = 69
          Align = alLeft
          Caption = '| Documento |'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          object edtDocumento: TcxTextEdit
            Left = 8
            Top = 32
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 0
            Width = 81
          end
        end
        object grpTipo: TGroupBox
          AlignWithMargins = True
          Left = 353
          Top = 7
          Width = 90
          Height = 69
          Align = alLeft
          Caption = '| Tipo |'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          object cbbTipo: TJvComboBox
            Left = 10
            Top = 32
            Width = 71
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
            Text = 'TODOS'
            Items.Strings = (
              'TODOS'
              'DUPLICATA'
              'CR'#201'DITO'
              'JUROS')
            ItemIndex = 0
          end
        end
        object grpOrigem: TGroupBox
          AlignWithMargins = True
          Left = 449
          Top = 7
          Width = 134
          Height = 69
          Align = alLeft
          Caption = '| Origem |'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 4
          object cbbOrigem: TJvComboBox
            Left = 9
            Top = 32
            Width = 116
            Height = 19
            Style = csOwnerDrawFixed
            CharCase = ecUpperCase
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 13
            ParentFont = False
            TabOrder = 0
            Text = 'TODOS'
            Items.Strings = (
              'TODOS'
              'MANUAL'
              'BORDER'#212' RECEBIMENTO'
              'CHEQUE INADIPL'#202'NTE'
              'IMPORTA'#199#195'O')
            ItemIndex = 0
          end
        end
        object grpNumeroOrigem: TGroupBox
          AlignWithMargins = True
          Left = 589
          Top = 7
          Width = 94
          Height = 69
          Align = alClient
          Caption = '| N'#186' Origem |'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 5
          ExplicitWidth = 90
          object edtOrigemNumero: TcxTextEdit
            Left = 10
            Top = 32
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 0
            Width = 73
          end
        end
        object grpCodigo: TGroupBox
          AlignWithMargins = True
          Left = 153
          Top = 7
          Width = 90
          Height = 69
          Align = alLeft
          Caption = '| C'#243'digo |'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          object edtId: TcxTextEdit
            Left = 8
            Top = 32
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 0
            Width = 73
          end
        end
      end
      object pnl2: TPanel
        Left = 2
        Top = 85
        Width = 690
        Height = 83
        Align = alTop
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        TabOrder = 1
        ExplicitWidth = 686
        object grpCliente: TGroupBox
          AlignWithMargins = True
          Left = 7
          Top = 7
          Width = 676
          Height = 69
          Align = alClient
          Caption = '| Cliente |'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          ExplicitWidth = 672
          object edtCodCliente: TJvComboEdit
            Left = 9
            Top = 32
            Width = 75
            Height = 21
            Alignment = taCenter
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Glyph.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
              BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
              2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
              00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
              B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
              EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
              FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
              C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
              FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
              E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
              C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
              C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
              DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
              86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
            ParentFont = False
            TabOrder = 0
            Text = ''
            OnButtonClick = edtCodClienteButtonClick
            OnExit = edtCodClienteExit
            OnKeyDown = edtCodClienteKeyDown
          end
          object edtCli_Nome_RazaoSocial: TcxTextEdit
            Left = 90
            Top = 32
            Enabled = False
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
            TabOrder = 1
            Width = 575
          end
        end
      end
      object pnl3: TPanel
        Left = 2
        Top = 168
        Width = 690
        Height = 83
        Align = alTop
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        TabOrder = 2
        ExplicitWidth = 686
        object grpDataEmissao: TGroupBox
          AlignWithMargins = True
          Left = 7
          Top = 7
          Width = 340
          Height = 69
          Align = alLeft
          Caption = '| Data Emiss'#227'o |'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object lbl1: TLabel
            Left = 10
            Top = 19
            Width = 27
            Height = 13
            Caption = 'Inicial'
            Color = clNavy
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl2: TLabel
            Left = 165
            Top = 19
            Width = 22
            Height = 13
            Caption = 'Final'
            Color = clNavy
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object edtEmissaoInicial: TJvDateEdit
            Left = 10
            Top = 35
            Width = 149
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
          object edtEmissaoFinal: TJvDateEdit
            Left = 165
            Top = 35
            Width = 149
            Height = 21
            CheckOnExit = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 1
          end
        end
        object grpDataVencto: TGroupBox
          AlignWithMargins = True
          Left = 353
          Top = 7
          Width = 330
          Height = 69
          Align = alRight
          Caption = '| Data Vencimento |'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          ExplicitLeft = 349
          object lbl3: TLabel
            Left = 10
            Top = 19
            Width = 27
            Height = 13
            Caption = 'Inicial'
            Color = clNavy
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl4: TLabel
            Left = 165
            Top = 19
            Width = 22
            Height = 13
            Caption = 'Final'
            Color = clNavy
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object edtVenctoInicial: TJvDateEdit
            Left = 10
            Top = 35
            Width = 149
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
          object edtVenctoFinal: TJvDateEdit
            Left = 165
            Top = 35
            Width = 149
            Height = 21
            CheckOnExit = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 1
          end
        end
      end
    end
  end
  object ACBrEnterTab: TACBrEnterTab
    EnterAsTab = True
    Left = 112
    Top = 547
  end
end
