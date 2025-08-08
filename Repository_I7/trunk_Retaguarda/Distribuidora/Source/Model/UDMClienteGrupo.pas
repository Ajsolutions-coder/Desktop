unit UDMClienteGrupo;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMClienteGrupo = class(TDataModule)
    fdtrnsClienteGrupo: TFDTransaction;
    fdqryLISTA_CLIENTE_GRUPO: TFDQuery;
    fdqryTB_CLIENTE_GRUPO: TFDQuery;
    dsLISTA_CLIENTE_GRUPO: TDataSource;
    dsTB_CLIENTE_GRUPO: TDataSource;
    fdqryLISTA_CLIENTE_GRUPOCLIG_ID: TIntegerField;
    fdqryLISTA_CLIENTE_GRUPOCLIG_DESCRICAO: TStringField;
    fdqryTB_CLIENTE_GRUPOCLIG_EMPRESA: TIntegerField;
    fdqryTB_CLIENTE_GRUPOCLIG_ID: TIntegerField;
    fdqryTB_CLIENTE_GRUPOCLIG_DESCRICAO: TStringField;
    fdqryPESQUISA_GRUPO_CLIENTE: TFDQuery;
    fdqryPESQUISA_GRUPO_CLIENTECLIG_ID: TIntegerField;
    fdqryPESQUISA_GRUPO_CLIENTECLIG_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMClienteGrupo: TDMClienteGrupo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
