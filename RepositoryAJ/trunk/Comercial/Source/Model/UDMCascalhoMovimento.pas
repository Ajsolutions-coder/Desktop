unit UDMCascalhoMovimento;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMCascalhoMovimento = class(TDataModule)
    fdtrnsCascalhoMovimento: TFDTransaction;
    fdqryLISTA_CASCALHOMovimento: TFDQuery;
    fdqryTB_CASCALHOMovimento: TFDQuery;
    dsLISTA_CASCALHOMovimento: TDataSource;
    dsTB_CASCALHOMovimento: TDataSource;
    fdqryLISTA_CASCALHOMovimentoCASMOV_EMPRESA: TIntegerField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_ID: TIntegerField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_NUMERO_CONTROLE: TIntegerField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_EMISSAO: TDateField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_HORA_ENTREGA: TTimeField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_CLIENTE: TIntegerField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_OBRA: TIntegerField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_OBSERVACAO: TBlobField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_VEICULO: TIntegerField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_TRANSPORTADOR: TIntegerField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_DUPLICATA: TStringField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_ORIGEM: TIntegerField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_DESTINO: TIntegerField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_STATUS: TStringField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_USUARIO_BAIXA: TStringField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_DATA_BAIXA: TDateField;
    fdqryTB_CASCALHOMovimentoCASMOV_EMPRESA: TIntegerField;
    fdqryTB_CASCALHOMovimentoCASMOV_ID: TIntegerField;
    fdqryTB_CASCALHOMovimentoCASMOV_NUMERO_CONTROLE: TIntegerField;
    fdqryTB_CASCALHOMovimentoCASMOV_EMISSAO: TDateField;
    fdqryTB_CASCALHOMovimentoCASMOV_HORA_ENTREGA: TTimeField;
    fdqryTB_CASCALHOMovimentoCASMOV_CLIENTE: TIntegerField;
    fdqryTB_CASCALHOMovimentoCASMOV_OBRA: TIntegerField;
    fdqryTB_CASCALHOMovimentoCASMOV_OBSERVACAO: TBlobField;
    fdqryTB_CASCALHOMovimentoCASMOV_VEICULO: TIntegerField;
    fdqryTB_CASCALHOMovimentoCASMOV_TRANSPORTADOR: TIntegerField;
    fdqryTB_CASCALHOMovimentoCASMOV_DUPLICATA: TStringField;
    fdqryTB_CASCALHOMovimentoCASMOV_ORIGEM: TIntegerField;
    fdqryTB_CASCALHOMovimentoCASMOV_DESTINO: TIntegerField;
    fdqryTB_CASCALHOMovimentoCASMOV_STATUS: TStringField;
    fdqryTB_CASCALHOMovimentoCASMOV_USUARIO_BAIXA: TStringField;
    fdqryTB_CASCALHOMovimentoCASMOV_DATA_BAIXA: TDateField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_HORA_BAIXA: TTimeField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_QTDE_VIAGEM: TIntegerField;
    fdqryTB_CASCALHOMovimentoCASMOV_HORA_BAIXA: TTimeField;
    fdqryTB_CASCALHOMovimentoCASMOV_QTDE_VIAGEM: TIntegerField;
    fdqryLISTA_CASCALHOMovimentoCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_CASCALHOMovimentoOBR_ENDERECO: TStringField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_QTDE_M3: TBCDField;
    fdqryLISTA_CASCALHOMovimentoCASMOV_TOTAL_M3: TBCDField;
    fdqryTB_CASCALHOMovimentoCASMOV_QTDE_M3: TBCDField;
    fdqryTB_CASCALHOMovimentoCASMOV_TOTAL_M3: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCascalhoMovimento: TDMCascalhoMovimento;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
