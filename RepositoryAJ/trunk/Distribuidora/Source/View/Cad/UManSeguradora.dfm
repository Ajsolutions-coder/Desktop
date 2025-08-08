inherited frmManSeguradora: TfrmManSeguradora
  Caption = 'Manuten'#231#227'o de Seguradora'
  ClientHeight = 206
  ClientWidth = 480
  ExplicitWidth = 486
  ExplicitHeight = 235
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 160
    Width = 480
    ExplicitTop = 160
    ExplicitWidth = 480
    inherited btnFechar: TBitBtn
      Left = 347
      ExplicitLeft = 347
    end
    inherited btnCancelar: TBitBtn
      Left = 222
      ExplicitLeft = 222
    end
    inherited btnConfirmar: TBitBtn
      Left = 347
      ExplicitLeft = 347
    end
  end
  inherited pnlDados: TPanel
    Width = 480
    Height = 160
    ExplicitWidth = 480
    ExplicitHeight = 160
    inherited pgcManutencao: TPageControl
      Width = 476
      Height = 156
      ExplicitWidth = 476
      ExplicitHeight = 156
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 468
        ExplicitHeight = 128
        inherited pnlDadosPrincipais: TPanel
          Width = 468
          Height = 128
          ExplicitWidth = 468
          ExplicitHeight = 128
          object lbl1: TLabel
            Left = 10
            Top = 10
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
          object lbl2: TLabel
            Left = 10
            Top = 52
            Width = 97
            Height = 13
            Caption = 'Raz'#227'o Social / Nome'
            Color = clBtnFace
            FocusControl = dbedtSEG_NOME
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 79
            Top = 10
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
          object lbl4: TLabel
            Left = 324
            Top = 53
            Width = 28
            Height = 13
            Caption = 'CNPJ '
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl5: TLabel
            Left = 187
            Top = 10
            Width = 34
            Height = 13
            Caption = 'Ap'#243'lice'
            Color = clBtnFace
            FocusControl = dbedtSEG_APOLICE
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label1: TLabel
            Left = 324
            Top = 10
            Width = 52
            Height = 13
            Caption = 'Averba'#231#227'o'
            Color = clBtnFace
            FocusControl = dbedtSEG_AVERBACAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtSEG_NOME: TcxDBTextEdit
            Left = 10
            Top = 68
            DataBinding.DataField = 'SEG_NOME'
            DataBinding.DataSource = DMSeguradora.dsTB_SEGURADORA
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Color = clWhite
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 4
            Width = 308
          end
          object dbedtSEG_ID: TcxDBTextEdit
            Left = 10
            Top = 26
            DataBinding.DataField = 'SEG_ID'
            DataBinding.DataSource = DMSeguradora.dsTB_SEGURADORA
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
          object dbcbbSEG_STATUS: TJvDBComboBox
            Left = 79
            Top = 26
            Width = 102
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'SEG_STATUS'
            DataSource = DMSeguradora.dsTB_SEGURADORA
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
          object cxdbmskdtSEG_CNPJ: TcxDBMaskEdit
            Left = 324
            Top = 68
            DataBinding.DataField = 'SEG_CNPJ'
            DataBinding.DataSource = DMSeguradora.dsTB_SEGURADORA
            ParentFont = False
            Properties.AlwaysShowBlanksAndLiterals = True
            Properties.IgnoreMaskBlank = True
            Properties.IncrementalSearch = False
            Properties.EditMask = '00\.000\.000\\0000-00;0;_'
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 5
            Width = 131
          end
          object dbedtSEG_APOLICE: TcxDBTextEdit
            Left = 187
            Top = 26
            DataBinding.DataField = 'SEG_APOLICE'
            DataBinding.DataSource = DMSeguradora.dsTB_SEGURADORA
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Style.Color = clWhite
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 2
            Width = 131
          end
          object dbedtSEG_AVERBACAO: TcxDBTextEdit
            Left = 324
            Top = 26
            DataBinding.DataField = 'SEG_AVERBACAO'
            DataBinding.DataSource = DMSeguradora.dsTB_SEGURADORA
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Style.Color = clWhite
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 3
            Width = 131
          end
          object dbchkSEG_PRINCIPAL: TcxDBCheckBox
            Left = 10
            Top = 96
            Caption = 'Seguradora Principal'
            DataBinding.DataField = 'SEG_PRINCIPAL'
            DataBinding.DataSource = DMSeguradora.dsTB_SEGURADORA
            ParentFont = False
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 'S'
            Properties.ValueUnchecked = 'N'
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clNavy
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.BorderColor = clWindowText
            StyleDisabled.TextColor = clBtnText
            TabOrder = 6
            OnExit = dbchkSEG_PRINCIPALExit
            Width = 127
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 144
    Top = 433
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 144
    Top = 481
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 144
    Top = 537
    PixelsPerInch = 96
  end
end
