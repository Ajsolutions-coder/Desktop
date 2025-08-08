unit UDMNumeracaoControleComanda;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMNumeracaoControleComanda = class(TDataModule)
    fdtrnsNumeracaoControleComanda: TFDTransaction;
    fdqryLISTA_NUMERACAO_CONTROLE_COMANDA: TFDQuery;
    fdqryTB_NUMERACAO_CONTROLE_COMANDA: TFDQuery;
    dsLISTA_NUMERACAO_CONTROLE_COMANDA: TDataSource;
    dsTB_NUMERACAO_CONTROLE_COMANDA: TDataSource;
    fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_EMPRESA: TIntegerField;
    fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_ID: TIntegerField;
    fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_EMISSAO: TDateField;
    fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_VALOR_UM_INI: TIntegerField;
    fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_VALOR_UM_FIM: TIntegerField;
    fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_VALOR_DOIS_INI: TIntegerField;
    fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_VALOR_DOIS_FIM: TIntegerField;
    fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_EMPRESA: TIntegerField;
    fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_ID: TIntegerField;
    fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_EMISSAO: TDateField;
    fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_VALOR_UM_INI: TIntegerField;
    fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_VALOR_UM_FIM: TIntegerField;
    fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_VALOR_DOIS_INI: TIntegerField;
    fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_VALOR_DOIS_FIM: TIntegerField;
    fdtrnsNumeracao: TFDTransaction;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNumeracaoControleComanda: TDMNumeracaoControleComanda;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
