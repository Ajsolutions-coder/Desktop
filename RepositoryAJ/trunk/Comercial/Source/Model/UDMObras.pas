unit UDMObras;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TDMObras = class(TDataModule)
    fdtrnsObras: TFDTransaction;
    fdqryLISTA_OBRAS: TFDQuery;
    fdqryTB_OBRAS: TFDQuery;
    dsLISTA_OBRAS: TDataSource;
    dsTB_OBRAS: TDataSource;
    fdqryPESQUISA_OBRA: TFDQuery;
    dsPESQUISA_OBRA: TDataSource;
    fdqryPESQUISA_OBRAOBR_ID: TIntegerField;
    fdqryPESQUISA_OBRAOBR_CLIENTE: TIntegerField;
    fdqryPESQUISA_OBRAOBR_CONTATO01: TStringField;
    fdqryPESQUISA_OBRAOBR_CONTATO02: TStringField;
    fdqryPESQUISA_OBRAOBR_ENDERECO: TStringField;
    fdqryREL_OBRAS: TFDQuery;
    frxdbdtstITENS_COMPRADOS: TfrxDBDataset;
    frxREL_OBRAS: TfrxReport;
    fdqryREL_OBRASOBR_EMPRESA: TIntegerField;
    fdqryREL_OBRASOBR_ID: TIntegerField;
    fdqryREL_OBRASOBR_DESCRICAO: TStringField;
    fdqryREL_OBRASOBR_CLIENTE: TIntegerField;
    fdqryREL_OBRASOBR_OBRAITENS: TIntegerField;
    fdqryREL_OBRASOBR_CONTATO01: TStringField;
    fdqryREL_OBRASOBR_CONTATO02: TStringField;
    fdqryREL_OBRASOBR_ENDERECO: TStringField;
    fdqryREL_OBRASCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_OBRASOBR_EMPRESA: TIntegerField;
    fdqryLISTA_OBRASOBR_ID: TIntegerField;
    fdqryLISTA_OBRASOBR_DESCRICAO: TStringField;
    fdqryLISTA_OBRASOBR_CLIENTE: TIntegerField;
    fdqryLISTA_OBRASOBR_CONTATO01: TStringField;
    fdqryLISTA_OBRASOBR_CONTATO02: TStringField;
    fdqryLISTA_OBRASOBR_ENDERECO: TStringField;
    fdqryLISTA_OBRASCLI_RSOCIAL_NOME: TStringField;
    fdqryTB_OBRASOBR_EMPRESA: TIntegerField;
    fdqryTB_OBRASOBR_ID: TIntegerField;
    fdqryTB_OBRASOBR_DESCRICAO: TStringField;
    fdqryTB_OBRASOBR_CLIENTE: TIntegerField;
    fdqryTB_OBRASOBR_CONTATO01: TStringField;
    fdqryTB_OBRASOBR_CONTATO02: TStringField;
    fdqryTB_OBRASOBR_ENDERECO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMObras: TDMObras;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
