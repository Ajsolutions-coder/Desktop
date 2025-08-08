unit UDMVales;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMVales = class(TDataModule)
    fdtrnsVales: TFDTransaction;
    fdqryLISTA_VALES: TFDQuery;
    fdqryTB_VALES: TFDQuery;
    dsLISTA_VALES: TDataSource;
    dsTB_VALES: TDataSource;
    fdqryLISTA_VALESVAL_EMPRESA: TIntegerField;
    fdqryLISTA_VALESVAL_ID: TIntegerField;
    fdqryLISTA_VALESVAL_DT_EMISSAO: TDateField;
    fdqryLISTA_VALESVAL_VALOR: TBCDField;
    fdqryLISTA_VALESCOL_NOME: TStringField;
    fdqryTB_VALESVAL_EMPRESA: TIntegerField;
    fdqryTB_VALESVAL_ID: TIntegerField;
    fdqryTB_VALESVAL_DT_EMISSAO: TDateField;
    fdqryTB_VALESVAL_VALOR: TBCDField;
    fdqryTB_VALESVAL_COLABORADOR: TIntegerField;
    fdqryTB_VALESVAL_OBSERVACAO: TBlobField;
    fdqryLISTA_VALESVAL_STATUS: TStringField;
    fdqryTB_VALESVAL_STATUS: TStringField;
    fdqryLISTA_VALESVAL_COLABORADOR: TIntegerField;
    fdqryLISTA_VALESUSU_NOME: TStringField;
    fdqryTB_VALESVAL_USUARIO: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMVales: TDMVales;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase, UClassGlobal;

{$R *.dfm}

end.
