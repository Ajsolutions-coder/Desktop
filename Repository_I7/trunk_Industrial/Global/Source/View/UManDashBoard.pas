unit UManDashBoard;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, VclTee.TeeGDIPlus, VCLTee.TeEngine, VCLTee.Series, VCLTee.TeeProcs, VCLTee.Chart, VCLTee.DBChart, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManDashBoard = class(TFrmManPadrao)
    cxstylGrafico: TcxStyle;
    flsvdlgPEDIDO: TFileSaveDialog;
    dbcht1: TDBChart;
    brsrsSeries1: TBarSeries;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManDashBoard: TfrmManDashBoard;

implementation

uses
  UDMDashBoard;

{$R *.dfm}

end.
