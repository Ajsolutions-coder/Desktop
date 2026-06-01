object frmMain: TfrmMain
  Left = 272
  Top = 256
  Caption = 'Amazon S3 Example'
  ClientHeight = 503
  ClientWidth = 611
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  DesignSize = (
    611
    503)
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 8
    Top = 448
    Width = 73
    Height = 13
    Anchors = [akLeft, akBottom]
    AutoSize = False
    Caption = 'Bucket name:'
  end
  object Label3: TLabel
    Left = 240
    Top = 448
    Width = 73
    Height = 13
    Anchors = [akLeft, akBottom]
    AutoSize = False
    Caption = 'Object name:'
  end
  object lbMessage: TLabel
    Left = 16
    Top = 400
    Width = 457
    Height = 33
    Anchors = [akLeft, akBottom]
    AutoSize = False
    WordWrap = True
  end
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 173
    Height = 24
    Caption = 'PC Plus S3 Example'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object PageControl1: TPageControl
    Left = 8
    Top = 56
    Width = 465
    Height = 337
    ActivePage = XMLTab
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 0
    object DocumentTab: TTabSheet
      Caption = 'Document'
      DesignSize = (
        457
        309)
      object RichEdit1: TRichEdit
        Left = 0
        Top = 56
        Width = 449
        Height = 249
        Anchors = [akLeft, akTop, akRight, akBottom]
        ScrollBars = ssVertical
        TabOrder = 0
      end
      object btnBold: TButton
        Left = 8
        Top = 16
        Width = 75
        Height = 25
        Caption = 'btnBold'
        TabOrder = 1
      end
      object btnItalic: TButton
        Left = 96
        Top = 16
        Width = 75
        Height = 25
        Caption = 'btnItalic'
        TabOrder = 2
      end
      object btnNormal: TButton
        Left = 184
        Top = 16
        Width = 75
        Height = 25
        Caption = 'btnNormal'
        TabOrder = 3
      end
    end
    object ErrorTab: TTabSheet
      Caption = 'Error'
      ImageIndex = 1
      DesignSize = (
        457
        309)
      object Memo1: TMemo
        Left = 8
        Top = 8
        Width = 441
        Height = 297
        Anchors = [akLeft, akTop, akRight, akBottom]
        ScrollBars = ssVertical
        TabOrder = 0
      end
    end
    object XMLTab: TTabSheet
      Caption = 'XML Results'
      ImageIndex = 2
      DesignSize = (
        457
        309)
      object lbItemName: TLabel
        Left = 232
        Top = 8
        Width = 42
        Height = 13
        Caption = 'Buckets:'
      end
      object Label4: TLabel
        Left = 231
        Top = 27
        Width = 66
        Height = 13
        Caption = 'Click to select'
      end
      object TreeView1: TTreeView
        Left = 0
        Top = 3
        Width = 220
        Height = 303
        Anchors = [akLeft, akTop, akBottom]
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Indent = 19
        ParentFont = False
        TabOrder = 0
      end
      object lstItems: TListBox
        Left = 232
        Top = 46
        Width = 220
        Height = 260
        Anchors = [akLeft, akTop, akRight, akBottom]
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ItemHeight = 16
        ParentFont = False
        TabOrder = 1
        OnClick = lstItemsClick
      end
    end
  end
  object btnLoad: TButton
    Left = 496
    Top = 57
    Width = 97
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Load from S3'
    TabOrder = 1
    OnClick = btnLoadClick
  end
  object btnSave: TButton
    Left = 496
    Top = 88
    Width = 97
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Save to S3'
    TabOrder = 2
    OnClick = btnSaveClick
  end
  object btnCreateBucket: TButton
    Left = 496
    Top = 136
    Width = 97
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Create Bucket'
    TabOrder = 3
    OnClick = btnCreateBucketClick
  end
  object btnListBuckets: TButton
    Left = 496
    Top = 168
    Width = 97
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'List Buckets'
    TabOrder = 4
    OnClick = btnListBucketsClick
  end
  object btnListBucket: TButton
    Left = 496
    Top = 200
    Width = 97
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'List bucket items'
    TabOrder = 5
    OnClick = btnListBucketClick
  end
  object btnDeleteBucket: TButton
    Left = 496
    Top = 248
    Width = 97
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Delete bucket'
    TabOrder = 6
    OnClick = btnDeleteBucketClick
  end
  object btnDeleteBucketItem: TButton
    Left = 496
    Top = 280
    Width = 97
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Delete item'
    TabOrder = 7
    OnClick = btnDeleteBucketItemClick
  end
  object chkUseSSL: TCheckBox
    Left = 488
    Top = 448
    Width = 97
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'Use SSL'
    TabOrder = 8
  end
  object chkUsePrefix: TCheckBox
    Left = 8
    Top = 472
    Width = 201
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'Use prefix to ensure unique name'
    Checked = True
    State = cbChecked
    TabOrder = 9
  end
  object EbBucketName: TEdit
    Left = 80
    Top = 448
    Width = 153
    Height = 21
    Anchors = [akLeft, akBottom]
    TabOrder = 10
    Text = 'TestBucket'
  end
  object btnSaveFile: TButton
    Left = 496
    Top = 328
    Width = 97
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Save file to S3'
    TabOrder = 11
    OnClick = btnSaveFileClick
  end
  object btnGetFile: TButton
    Left = 496
    Top = 360
    Width = 97
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Get file from S3'
    TabOrder = 12
    OnClick = btnGetFileClick
  end
  object ebObjectName: TEdit
    Left = 312
    Top = 448
    Width = 153
    Height = 21
    Anchors = [akLeft, akBottom]
    TabOrder = 13
    Text = 'Item'
  end
  object chkEncodeObjectNames: TCheckBox
    Left = 240
    Top = 472
    Width = 329
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'Encode object names to allow spaces etc'
    Checked = True
    State = cbChecked
    TabOrder = 14
  end
  object btnCancel: TButton
    Left = 496
    Top = 392
    Width = 97
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Cancel operation'
    Enabled = False
    TabOrder = 15
    OnClick = btnCancelClick
  end
  object OpenDialog1: TOpenDialog
    Left = 304
    Top = 8
  end
  object SaveDialog1: TSaveDialog
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 336
    Top = 8
  end
end
