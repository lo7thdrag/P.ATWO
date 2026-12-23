object frmMoveByCoord: TfrmMoveByCoord
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsToolWindow
  Caption = 'Move By Coordinat'
  ClientHeight = 467
  ClientWidth = 594
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlBackground: TPanel
    Left = 0
    Top = 0
    Width = 594
    Height = 467
    Align = alClient
    BevelOuter = bvNone
    Caption = 'pnlBackground'
    ShowCaption = False
    TabOrder = 0
    object pnlDest: TPanel
      Left = 0
      Top = 267
      Width = 594
      Height = 200
      Align = alBottom
      Caption = 'pnlDest'
      ShowCaption = False
      TabOrder = 0
      object lbl1: TLabel
        Left = 379
        Top = 36
        Width = 46
        Height = 13
        Caption = 'Heading :'
      end
      object lbl2: TLabel
        Left = 388
        Top = 60
        Width = 37
        Height = 13
        Caption = 'Speed :'
      end
      object lbl3: TLabel
        Left = 11
        Top = 36
        Width = 30
        Height = 13
        Caption = 'Long :'
      end
      object lbl4: TLabel
        Left = 11
        Top = 60
        Width = 22
        Height = 13
        Caption = 'Lat :'
      end
      object lbl5: TLabel
        Left = 11
        Top = 7
        Width = 34
        Height = 13
        Caption = 'Name :'
      end
      object lbl6: TLabel
        Left = 348
        Top = 84
        Width = 77
        Height = 13
        BiDiMode = bdRightToLeft
        Caption = ': Altitude/Depth'
        ParentBiDiMode = False
      end
      object lbl7: TLabel
        Left = 539
        Top = 36
        Width = 48
        Height = 13
        Caption = 'degrees T'
      end
      object lbl8: TLabel
        Left = 539
        Top = 60
        Width = 26
        Height = 13
        Caption = 'knots'
      end
      object lbl9: TLabel
        Left = 539
        Top = 84
        Width = 20
        Height = 13
        Caption = 'ft/m'
      end
      object edtLatDeg: TEdit
        Left = 47
        Top = 60
        Width = 50
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
      end
      object edtLongDeg: TEdit
        Left = 47
        Top = 36
        Width = 50
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object btnApply: TButton
        Left = 432
        Top = 168
        Width = 75
        Height = 25
        Caption = 'Apply'
        TabOrder = 4
        OnClick = btnApplyClick
      end
      object cbbShipName: TComboBox
        Left = 48
        Top = 7
        Width = 217
        Height = 21
        TabOrder = 9
        OnChange = cbbShipNameChange
      end
      object btnAdd: TButton
        Left = 32
        Top = 96
        Width = 75
        Height = 25
        Caption = 'Add'
        TabOrder = 10
        OnClick = btnAddClick
      end
      object btnEdit: TButton
        Left = 112
        Top = 96
        Width = 75
        Height = 25
        Caption = 'Edit'
        TabOrder = 11
        OnClick = btnEditClick
      end
      object btnDelete: TButton
        Left = 192
        Top = 96
        Width = 75
        Height = 25
        Caption = 'Delete'
        TabOrder = 12
        OnClick = btnDeleteClick
      end
      object edtLongMin: TEdit
        Tag = 2
        Left = 103
        Top = 36
        Width = 50
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object edtLongSec: TEdit
        Left = 159
        Top = 36
        Width = 50
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
      end
      object edtLongEW: TEdit
        Left = 215
        Top = 36
        Width = 50
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
      object edtLatMin: TEdit
        Left = 103
        Top = 60
        Width = 50
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
      end
      object edtLatSec: TEdit
        Left = 159
        Top = 60
        Width = 50
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 7
      end
      object edtLatNS: TEdit
        Left = 215
        Top = 60
        Width = 50
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
      end
      object btnCancel: TButton
        Left = 512
        Top = 167
        Width = 75
        Height = 25
        Caption = 'Cancel'
        TabOrder = 13
        OnClick = btnCancelClick
      end
      object edtHeading: TEdit
        Left = 429
        Top = 36
        Width = 100
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 14
      end
      object edtSpeed: TEdit
        Left = 429
        Top = 60
        Width = 100
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 15
      end
      object edtAltitude: TEdit
        Left = 429
        Top = 84
        Width = 100
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 16
      end
    end
    object lvShipNameCoord: TListView
      Left = 0
      Top = 0
      Width = 594
      Height = 267
      Align = alClient
      BevelInner = bvNone
      BevelOuter = bvNone
      BorderStyle = bsNone
      Columns = <
        item
          Caption = 'Ship Name'
          Width = 174
        end
        item
          Caption = 'Longitude'
          Width = 100
        end
        item
          Caption = 'Latitude'
          Width = 100
        end
        item
          Caption = 'Heading'
          Width = 60
        end
        item
          Caption = 'Speed'
          Width = 60
        end
        item
          Caption = 'Altitude/Depth'
          Width = 100
        end>
      GridLines = True
      RowSelect = True
      TabOrder = 1
      ViewStyle = vsReport
    end
  end
end
