unit UDMOrcamentoDescontos;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TDMOrcamentoDescontos = class(TDataModule)
    fdqryLISTA_ORCAMENTO_BRINDE: TFDQuery;
    dsLISTA_ORCAMENTO_BRINDE: TDataSource;
    fdqryLISTA_ORCAMENTO_BRINDETOTAL_BRINDES: TBCDField;
    fdqryLISTA_ORCAMENTO_BRINDEVALOR_BRINDES: TFMTBCDField;
    fdqryLISTA_ORCAMENTO_BRINDEPRD_DESCRICAO: TStringField;
    frxDBOrcamentoBrinde: TfrxDBDataset;
    fdqryLISTA_ORCAMENTO_BRINDEORCI_PRODUTO_DIGITADO: TStringField;
    fdqryLISTA_ORCAMENTO_BRINDEQTD_TOTAL: TFMTBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMOrcamentoDescontos: TDMOrcamentoDescontos;

implementation

uses
  UDMBase, UDMOrcamento, UClassGlobal;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
