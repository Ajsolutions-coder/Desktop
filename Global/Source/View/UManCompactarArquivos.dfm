object frmManCompactarArquivos: TfrmManCompactarArquivos
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Compactar Arquivos'
  ClientHeight = 105
  ClientWidth = 372
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object lbArquivosUtilizados: TLabel
    Left = 8
    Top = 12
    Width = 49
    Height = 13
    Caption = 'Arquivo...'
  end
  object lbArquivo: TLabel
    Left = 339
    Top = 12
    Width = 23
    Height = 13
    Alignment = taRightJustify
    Caption = '0 %'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lbTempoAproximado01: TLabel
    Left = 8
    Top = 56
    Width = 91
    Height = 13
    Caption = 'Tempo aproximado'
  end
  object lbTempoAproximado: TLabel
    Left = 339
    Top = 56
    Width = 23
    Height = 13
    Alignment = taRightJustify
    Caption = '0 %'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelArquivoZip: TLabel
    Left = 392
    Top = 165
    Width = 96
    Height = 13
    Caption = 'Caminho a ser salvo'
  end
  object sbArquivoZip: TSpeedButton
    Left = 649
    Top = 231
    Width = 25
    Height = 21
    Hint = 'Selecionar nome e diret'#243'rio do arquivo ZIP'
    Enabled = False
    Glyph.Data = {
      36050000424D3605000000000000360400002800000010000000100000000100
      08000000000000010000620B0000620B0000000100000001000018A5C60018A5
      CE0029A5D60031A5D60018ADD60021ADD60029ADD60018ADDE0031B5DE0039BD
      E70052BDE7004AC6E7004AC6EF009CDEEF00ADDEEF006BDEF70073DEF700A5EF
      F700FF00FF0084EFFF008CEFFF0094EFFF008CF7FF0094F7FF00A5F7FF0094FF
      FF009CFFFF00ADFFFF00C6FFFF00D6FFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00121212121212
      121212121212121212121206080512121212121212121212121212060D130B05
      0000001212121212121212060A1A19101010100B05001212121212060A1B1614
      14141010100C051212121206060E17171414141410100C121212120610061A16
      16161414141010001212120617060E111118141414101009121212061A100600
      00000E1613131010001212061A171010100F060E13131315031212061A171717
      1710100600020202001212061C191A1D1D14151010071212121212050D1C1C0D
      0400000000011212121212120806000012121212121212121212121212121212
      1212121212121212121212121212121212121212121212121212}
    ParentShowHint = False
    ShowHint = True
    OnClick = sbArquivoZipClick
  end
  object BtnCompactar: TButton
    Left = 392
    Top = 231
    Width = 115
    Height = 25
    Caption = 'Compactar'
    Enabled = False
    TabOrder = 0
    OnClick = BtnCompactarClick
  end
  object BtnDescompactar: TButton
    Left = 509
    Top = 231
    Width = 115
    Height = 25
    Caption = 'Descompactar'
    Enabled = False
    TabOrder = 1
    OnClick = BtnDescompactarClick
  end
  object lbListagem: TListBox
    Left = 392
    Top = 22
    Width = 553
    Height = 97
    ItemHeight = 13
    TabOrder = 2
  end
  object BtnRemover: TButton
    Left = 484
    Top = 125
    Width = 90
    Height = 20
    Caption = 'Remover'
    TabOrder = 3
    OnClick = BtnRemoverClick
  end
  object BtnProcurar: TButton
    Left = 392
    Top = 125
    Width = 90
    Height = 20
    Caption = 'Procurar...'
    TabOrder = 4
    OnClick = BtnProcurarClick
  end
  object pbTempoArquivo: TProgressBar
    Left = 8
    Top = 28
    Width = 354
    Height = 20
    Step = 1
    TabOrder = 5
  end
  object pbTempoAproximado: TProgressBar
    Left = 8
    Top = 74
    Width = 354
    Height = 20
    Step = 1
    TabOrder = 6
  end
  object EditArquivoZip: TEdit
    Left = 392
    Top = 179
    Width = 553
    Height = 21
    Enabled = False
    ReadOnly = True
    TabOrder = 7
  end
  object chAbrirAposCompactacao: TCheckBox
    Left = 392
    Top = 208
    Width = 136
    Height = 17
    Caption = 'Abrir ap'#243's compacta'#231#227'o'
    TabOrder = 8
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Left = 448
    Top = 96
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'zip'
    FileName = 'ArquivosNovo'
    Filter = 'Arquivo ZIP|*.zip'
    InitialDir = 'C:\'
    Left = 456
    Top = 40
  end
  object tmrCompactar: TTimer
    Enabled = False
    OnTimer = tmrCompactarTimer
    Left = 56
    Top = 248
  end
end
