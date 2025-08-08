unit UDMProdGrupo;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMProdGrupo = class(TDataModule)
    fdtrnsProdGrupo: TFDTransaction;
    fdqryLISTA_GRUPO: TFDQuery;
    fdqryTB_GRUPO: TFDQuery;
    dsLISTA_GRUPO: TDataSource;
    dsTB_GRUPO: TDataSource;
    fdqryLISTA_GRUPOPGRU_EMPRESA: TIntegerField;
    fdqryLISTA_GRUPOPGRU_ID: TIntegerField;
    fdqryLISTA_GRUPOPGRU_DESCRICAO: TStringField;
    fdqryTB_GRUPOPGRU_EMPRESA: TIntegerField;
    fdqryTB_GRUPOPGRU_ID: TIntegerField;
    fdqryTB_GRUPOPGRU_DESCRICAO: TStringField;
    fdqryTB_GRUPOPGRU_FOTO: TStringField;
    fdqryTB_GRUPOPGRU_MOSTRAR: TStringField;
    fdqryTB_GRUPOPGRU_ORDEM: TIntegerField;
    fdqryLISTA_GRUPOPGRU_FOTO: TStringField;
    fdqryLISTA_GRUPOPGRU_MOSTRAR: TStringField;
    fdqryLISTA_GRUPOPGRU_ORDEM: TIntegerField;
    fdqryTB_GRUPOPGRU_EXPORTAR: TStringField;
    fdqryTB_GRUPOPGRU_EXPORTAR_PEDIDO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMProdGrupo: TDMProdGrupo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
