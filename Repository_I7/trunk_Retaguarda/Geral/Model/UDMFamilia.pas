unit UDMFamilia;

interface

uses
  System.SysUtils, System.Classes, UDMBase, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMFamilia = class(TDataModule)
    fdtrnsFamilia: TFDTransaction;
    fdqryTB_FAMILIA: TFDQuery;
    dsTB_FAMILIA: TDataSource;
    fdqryTB_FAMILIAFAM_EMPRESA: TIntegerField;
    fdqryTB_FAMILIAFAM_ID: TIntegerField;
    fdqryTB_FAMILIAFAM_DESCRICAO: TStringField;
    fdqryTB_FAMILIA_ITEM: TFDQuery;
    dsTB_FAMILIA_ITEM: TDataSource;
    fdqryLISTA_FAMILIA: TFDQuery;
    fdqryLISTA_FAMILIAFAM_EMPRESA: TIntegerField;
    fdqryLISTA_FAMILIAFAM_ID: TIntegerField;
    fdqryLISTA_FAMILIAFAM_DESCRICAO: TStringField;
    dsLISTA_FAMILIA: TDataSource;
    fdqryTB_FAMILIA_ITEMFAMI_EMPRESA: TIntegerField;
    fdqryTB_FAMILIA_ITEMFAMI_FAMILIA: TIntegerField;
    fdqryTB_FAMILIA_ITEMFAMI_SEQUENCIA: TIntegerField;
    fdqryTB_FAMILIA_ITEMFAMI_PRODUTO: TIntegerField;
    fdqryTB_FAMILIA_ITEMFAMI_AJUSTE: TBCDField;
    fdqryLISTA_FAMILIA_ITEM: TFDQuery;
    fdqryLISTA_FAMILIA_ITEMFAMI_EMPRESA: TIntegerField;
    fdqryLISTA_FAMILIA_ITEMFAMI_FAMILIA: TIntegerField;
    fdqryLISTA_FAMILIA_ITEMFAMI_SEQUENCIA: TIntegerField;
    fdqryLISTA_FAMILIA_ITEMFAMI_PRODUTO: TIntegerField;
    fdqryLISTA_FAMILIA_ITEMFAMI_AJUSTE: TBCDField;
    fdqryLISTA_FAMILIA_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_FAMILIA_ITEMPRD_UN_VENDA: TStringField;
    fdqryLISTA_FAMILIA_ITEMPRD_PRECO_VENDA: TBCDField;
    dsLISTA_FAMILIA_ITEM: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMFamilia: TDMFamilia;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
