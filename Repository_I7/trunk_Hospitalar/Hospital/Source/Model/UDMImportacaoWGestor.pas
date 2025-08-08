unit UDMImportacaoWGestor;

interface

uses
  System.Classes,
  Data.DB,
  FireDAC.Comp.Client,
  FireDAC.Phys.MSAcc, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.ODBCBase,
  FireDAC.Comp.DataSet, FireDAC.Phys.MSAccDef, FireDAC.VCLUI.Wait, FireDAC.Phys.FBDef, FireDAC.Phys.IBBase,
  FireDAC.Phys.FB, FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef;

type
  TDMImportacaoWGestor = class(TDataModule)
    qryEmpresa: TFDQuery;
    conWgestor: TFDConnection;
    qryEmpresaEMP_ID: TIntegerField;
    qryEmpresaEMP_FANTASIA: TStringField;
    qryEmpresaEMP_RAZAO_SOCIAL: TStringField;
    qryEmpresaEMP_CNPJ: TStringField;
    dtsEmpresa: TDataSource;
    FDPhysMSAccessDriverLink1: TFDPhysMSAccessDriverLink;
    qryEmpresaEMP_CRT: TIntegerField;
    qryEmpresaDestrino: TFDQuery;
    dtsEmpresaDestino: TDataSource;
    qryEmpresaDestrinoEMP_ID: TIntegerField;
    qryEmpresaDestrinoEMP_FANTASIA: TStringField;
    qryEmpresaDestrinoEMP_RAZAO_SOCIAL: TStringField;
    qryEmpresaDestrinoEMP_CNPJ: TStringField;
    qryEmpresaDestrinoEMP_CRT: TIntegerField;
    conDigisat: TFDConnection;
    FDPhysFBDriverLink1: TFDPhysFBDriverLink;
    fdtrnsImportacao: TFDTransaction;
    conSIA: TFDConnection;
    fdtransSIA: TFDTransaction;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMImportacaoWGestor: TDMImportacaoWGestor;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}


end.
