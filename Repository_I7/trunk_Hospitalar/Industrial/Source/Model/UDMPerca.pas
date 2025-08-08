unit UDMPerca;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMPerca = class(TDataModule)
    fdtrnsPerca: TFDTransaction;
    fdqryLISTA_PERCA: TFDQuery;
    fdqryTB_PERCA: TFDQuery;
    dsLISTA_PERCA: TDataSource;
    dsTB_PERCA: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMPerca: TDMPerca;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
