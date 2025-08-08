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
    fdqryTB_CLIENTE_GRUPOCLIG_TABELA_PRECO: TIntegerField;
    fdqryLISTA_CLIENTE_GRUPOCLIG_EMPRESA: TIntegerField;
    fdqryTB_CLIENTE_GRUPOCLIG_LIMITE_CREDITO: TBCDField;
    fdqryPESQUISA_GRUPO_CLIENTECLIG_LIMITE_CREDITO: TBCDField;
    fdqryTB_CLIENTE_GRUPOLIMITE_DISPONIVEL: TBCDField;
    fdqryTB_CLIENTE_GRUPOLIMITE_UTILIZADO: TBCDField;
    fdqryTB_CLIENTE_GRUPO_LIMITE: TFDQuery;
    dsTB_CLIENTE_GRUPO_LIMITE: TDataSource;
    fdqryLISTA_CLIENTE_GRUPO_LIMITE: TFDQuery;
    dsLISTA_CLIENTE_GRUPO_LIMITE: TDataSource;
    fdqryLISTA_CLIENTE_GRUPO_LIMITECLGL_GRUPO: TIntegerField;
    fdqryLISTA_CLIENTE_GRUPO_LIMITECLGL_EMPRESA: TIntegerField;
    fdqryLISTA_CLIENTE_GRUPO_LIMITECLGL_LIMITE_CREDITO: TBCDField;
    fdqryLISTA_CLIENTE_GRUPO_LIMITEEMP_FANTASIA: TStringField;
    fdqryTB_CLIENTE_GRUPO_LIMITECLGL_GRUPO: TIntegerField;
    fdqryTB_CLIENTE_GRUPO_LIMITECLGL_EMPRESA: TIntegerField;
    fdqryTB_CLIENTE_GRUPO_LIMITECLGL_LIMITE_CREDITO: TBCDField;
    fdqryTB_CLIENTE_GRUPO_LIMITELIMITE_DISPONIVEL: TBCDField;
    fdqryTB_CLIENTE_GRUPO_LIMITELIMITE_UTILIZADO: TBCDField;
    fdqryLISTA_CLIENTE_GRUPOLIMITE_CREDITO: TBCDField;
    fdqryLISTA_CLIENTE_GRUPOLIMITE_DISPONIVEL: TBCDField;
    fdqryLISTA_CLIENTE_GRUPO_LIMITELIMITE_DISPONIVEL: TBCDField;
    fdqryLISTA_CLIENTE_GRUPO_LIMITELIMITE_UTILIZADO: TBCDField;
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
