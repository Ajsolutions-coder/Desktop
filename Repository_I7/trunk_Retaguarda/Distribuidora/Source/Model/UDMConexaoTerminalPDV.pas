unit UDMConexaoTerminalPDV;

interface

uses
  System.SysUtils, System.Classes, FireDAC.UI.Intf, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  Data.DB, FireDAC.Comp.Client, FireDAC.Phys.IBBase, FireDAC.Phys.FB,
  FireDAC.Comp.UI, FireDAC.Phys.FBDef;

type
  TDMConexaoTerminalPDV = class(TDataModule)
    fdwcrsrBase: TFDGUIxWaitCursor;
    fdtrnsTerminal: TFDTransaction;
    fdlnkBase: TFDPhysFBDriverLink;
    fdconTerminal: TFDConnection;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMConexaoTerminalPDV: TDMConexaoTerminalPDV;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
