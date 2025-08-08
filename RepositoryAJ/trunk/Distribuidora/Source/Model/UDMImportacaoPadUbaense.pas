unit UDMImportacaoPadUbaense;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.FB,
  FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, FireDAC.Comp.Client,
  FireDAC.Phys.IBBase, Data.DB, FireDAC.Comp.DataSet;

type
  TDMImportacaoPadUbaense = class(TDataModule)
    fdqryEmpresa: TFDQuery;
    fdqryEmpresaEMP_ID: TIntegerField;
    fdqryEmpresaEMP_FANTASIA: TStringField;
    fdqryEmpresaEMP_RAZAO_SOCIAL: TStringField;
    fdqryEmpresaEMP_CNPJ: TStringField;
    fdqryEmpresaEMP_CRT: TIntegerField;
    dsEmpresa: TDataSource;
    Link: TFDPhysFBDriverLink;
    fdtrnsImportacao: TFDTransaction;
    conPadUbaense: TFDConnection;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMImportacaoPadUbaense: TDMImportacaoPadUbaense;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
