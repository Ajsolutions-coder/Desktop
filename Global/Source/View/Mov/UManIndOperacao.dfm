inherited FrmManIndOperacao: TFrmManIndOperacao
  Caption = 'Manuten'#231#227'o Indicador Opera'#231#227'o'
  ClientHeight = 364
  ClientWidth = 662
  ExplicitWidth = 678
  ExplicitHeight = 403
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 304
    Width = 662
    ExplicitTop = 326
    ExplicitWidth = 658
    inherited btnCancelar: TcxButton
      Left = 159
      LookAndFeel.SkinName = ''
      ExplicitLeft = 159
    end
    inherited btnConfirmar: TcxButton
      Left = 407
      LookAndFeel.SkinName = ''
      ExplicitLeft = 407
    end
    inherited btnFechar: TcxButton
      Left = 531
      LookAndFeel.SkinName = ''
      ExplicitLeft = 531
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 662
    Height = 304
    ExplicitWidth = 662
    ExplicitHeight = 364
    inherited pgcManutencao: TPageControl
      Width = 658
      Height = 300
      ExplicitWidth = 658
      ExplicitHeight = 324
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 650
        ExplicitHeight = 272
        inherited pnlDadosPrincipais: TPanel
          Width = 650
          Height = 272
          ExplicitWidth = 650
          ExplicitHeight = 295
          object Label1: TLabel
            Left = 10
            Top = 10
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl38: TLabel
            Left = 114
            Top = 10
            Width = 31
            Height = 13
            Caption = 'Status'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 223
            Top = 10
            Width = 101
            Height = 13
            Caption = 'Data hora publica'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 365
            Top = 10
            Width = 67
            Height = 13
            Caption = 'In'#237'cio Vig'#234'ncia'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label4: TLabel
            Left = 507
            Top = 10
            Width = 58
            Height = 13
            Caption = 'Fim Vig'#234'ncia'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label5: TLabel
            Left = 507
            Top = 52
            Width = 79
            Height = 13
            Caption = 'Dispositivo Legal'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label6: TLabel
            Left = 10
            Top = 52
            Width = 77
            Height = 13
            Caption = 'Nome Opera'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtIND_CODIGO: TcxDBTextEdit
            Left = 10
            Top = 26
            DataBinding.DataField = 'IND_CODIGO'
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Color = clInactiveBorder
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 0
            Width = 98
          end
          object dbcbbIND_STATUS: TJvDBComboBox
            Left = 114
            Top = 26
            Width = 103
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'IND_STATUS'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'ATIVO'
              'INATIVO')
            ParentFont = False
            TabOrder = 1
            Values.Strings = (
              'A'
              'I')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object grpObservacao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 206
            Width = 640
            Height = 61
            Align = alBottom
            Anchors = [akLeft, akTop, akRight]
            Caption = 'Caracter'#237'sca Fornecimento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 2
            ExplicitTop = 340
            ExplicitWidth = 652
            object dbmmoIND_CARACT_FORNEC: TcxDBMemo
              Left = 5
              Top = 15
              Align = alClient
              DataBinding.DataField = 'IND_CARACT_FORNEC'
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 41
              Width = 630
            end
          end
          object dbedtIND_DT_PUBLICACAO: TcxDBDateEdit
            Left = 223
            Top = 26
            DataBinding.DataField = 'IND_DT_PUBLICACAO'
            Properties.Kind = ckDateTime
            TabOrder = 3
            Width = 136
          end
          object dbedtIND_DT_INICIO: TcxDBDateEdit
            Left = 365
            Top = 26
            DataBinding.DataField = 'IND_DT_INICIO'
            Properties.Kind = ckDateTime
            TabOrder = 4
            Width = 136
          end
          object dbedtIND_DT_FIM: TcxDBDateEdit
            Left = 507
            Top = 26
            DataBinding.DataField = 'IND_DT_FIM'
            Properties.Kind = ckDateTime
            TabOrder = 5
            Width = 136
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 72
            Width = 640
            Height = 61
            Align = alBottom
            Anchors = [akLeft, akTop, akRight]
            Caption = 'Local Opera'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 6
            ExplicitTop = 194
            ExplicitWidth = 652
            object dbmmoIND_LOCAL_OPERACAO: TcxDBMemo
              Left = 5
              Top = 15
              Align = alClient
              DataBinding.DataField = 'IND_LOCAL_OPERACAO'
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 41
              Width = 630
            end
          end
          object GroupBox2: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 139
            Width = 640
            Height = 61
            Align = alBottom
            Anchors = [akLeft, akTop, akRight]
            Caption = 'Local Forcecimento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 7
            ExplicitTop = 273
            ExplicitWidth = 652
            object dbmmoIND_LOCAL_FORNEC: TcxDBMemo
              Left = 5
              Top = 15
              Align = alClient
              DataBinding.DataField = 'IND_LOCAL_FORNEC'
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 41
              Width = 630
            end
          end
          object dbedtIND_DISP_LEGAL: TcxDBTextEdit
            Left = 507
            Top = 68
            DataBinding.DataField = 'IND_DISP_LEGAL'
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Color = clWhite
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 8
            Width = 136
          end
          object dbedtIND_NOME: TcxDBTextEdit
            Left = 10
            Top = 68
            DataBinding.DataField = 'IND_NOME'
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Color = clWhite
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 9
            Width = 491
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
