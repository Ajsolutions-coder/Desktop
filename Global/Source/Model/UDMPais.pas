unit UDMPais;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client;

type
  TDMPais = class(TDataModule)
    fdtrnsPais: TFDTransaction;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMPais: TDMPais;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
