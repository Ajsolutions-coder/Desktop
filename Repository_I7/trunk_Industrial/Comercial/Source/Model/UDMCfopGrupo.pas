unit UDMCfopGrupo;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet;

type
  TDMCfopGrupo = class(TDataModule)
    fdtrnsCFOPGrupo: TFDTransaction;
    fdqryTB_CFOP_GRUPO: TFDQuery;
    dsTB_CFOP_GRUPO: TDataSource;
    fdqryPESQUISA_CFOP_GRUPO: TFDQuery;
    fdqryTB_CFOP_GRUPOCFOPG_ID: TIntegerField;
    fdqryTB_CFOP_GRUPOCFOPG_DESCRICAO: TStringField;
    fdqryTB_CFOP_GRUPOCFOPG_ENTRADA_SAIDA: TStringField;
    fdqryPESQUISA_CFOP_GRUPOCFOPG_ID: TIntegerField;
    fdqryPESQUISA_CFOP_GRUPOCFOPG_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCfopGrupo: TDMCfopGrupo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
