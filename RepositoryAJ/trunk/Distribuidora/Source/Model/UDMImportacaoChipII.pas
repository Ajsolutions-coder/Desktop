unit UDMImportacaoChipII;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.FB,
  FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, FireDAC.Comp.Client,
  FireDAC.Phys.IBBase, Data.DB, FireDAC.Comp.DataSet;

type
  TDMImportacaoChipII = class(TDataModule)
    qryEmpresa: TFDQuery;
    qryEmpresaEMP_ID: TIntegerField;
    qryEmpresaEMP_FANTASIA: TStringField;
    qryEmpresaEMP_RAZAO_SOCIAL: TStringField;
    qryEmpresaEMP_CNPJ: TStringField;
    qryEmpresaEMP_CRT: TIntegerField;
    dtsEmpresa: TDataSource;
    conGODR: TFDConnection;
    Link: TFDPhysFBDriverLink;
    fdtrnsImportacao: TFDTransaction;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMImportacaoChipII: TDMImportacaoChipII;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
