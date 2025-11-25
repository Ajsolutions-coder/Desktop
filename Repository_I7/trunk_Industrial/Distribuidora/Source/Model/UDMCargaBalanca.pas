unit UDMCargaBalanca;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, ACBrCargaBal, ACBrBase, Forms;

type
  TDMCargaBalanca = class(TDataModule)
    fdtrnsCargaBalanca: TFDTransaction;
    fdqryLISTA_PROD_CARGA_BALANCA: TFDQuery;
    fdqryTB_PROD_CARGA_BALANCA: TFDQuery;
    dsLISTA_PROD_CARGA_BALANCA: TDataSource;
    dsTB_PROD_CARGA_BALANCA: TDataSource;
    fdqryTB_PROD_CARGA_BALANCACBAL_EMPRESA: TIntegerField;
    fdqryTB_PROD_CARGA_BALANCACBAL_ID: TIntegerField;
    fdqryTB_PROD_CARGA_BALANCACBAL_USUARIO: TIntegerField;
    fdqryTB_PROD_CARGA_BALANCACBAL_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_PROD_CARGA_BALANCACBAL_DT_EMISSAO: TDateField;
    fdqryTB_PROD_CARGA_BALANCACBAL_CAMINHO_ARQUIVO: TStringField;
    fdqryTB_PROD_CARGA_BALANCACBAL_MODELO_BALANCA: TStringField;
    fdqryLISTA_PROD_CARGA_BALANCACBAL_EMPRESA: TIntegerField;
    fdqryLISTA_PROD_CARGA_BALANCACBAL_ID: TIntegerField;
    fdqryLISTA_PROD_CARGA_BALANCACBAL_USUARIO: TIntegerField;
    fdqryLISTA_PROD_CARGA_BALANCACBAL_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_PROD_CARGA_BALANCACBAL_DT_EMISSAO: TDateField;
    fdqryLISTA_PROD_CARGA_BALANCACBAL_CAMINHO_ARQUIVO: TStringField;
    fdqryLISTA_PROD_CARGA_BALANCACBAL_MODELO_BALANCA: TStringField;
    fdqryLISTA_PROD_CARGA_BALANCAUSU_NOME: TStringField;
    ACBrCargaBal: TACBrCargaBal;
    fdqryPRODUTO_BALANCA: TFDQuery;
    fdqryPRODUTO_BALANCAPRD_ID: TIntegerField;
    fdqryPRODUTO_BALANCAPRD_DESCRICAO: TStringField;
    fdqryPRODUTO_BALANCAPRD_PRECO_VENDA: TBCDField;
    fdqryPRODUTO_BALANCAPRD_UN_VENDA: TStringField;
    fdqryPRODUTO_BALANCAPRD_BALANCA_TECLA: TIntegerField;
    fdqryPRODUTO_BALANCAPRD_BALANCA_VALIDADE: TIntegerField;
    fdqryPRODUTO_BALANCAPRD_BALANCA_TIPO: TIntegerField;
    fdqryPRODUTO_BALANCAPRDN_EMPRESA: TIntegerField;
    fdqryPRODUTO_BALANCAPRDN_PRODUTO: TIntegerField;
    fdqryPRODUTO_BALANCAPRDN_PORCAO_QTDE: TIntegerField;
    fdqryPRODUTO_BALANCAPRDN_PORCAO_UN: TIntegerField;
    fdqryPRODUTO_BALANCAPRDN_PART_INT: TIntegerField;
    fdqryPRODUTO_BALANCAPRDN_PART_DECIMAL: TIntegerField;
    fdqryPRODUTO_BALANCAPRDN_MED_CASERIA: TIntegerField;
    fdqryPRODUTO_BALANCAPRDN_VALOR_ENERGETICO: TIntegerField;
    fdqryPRODUTO_BALANCAPRDN_CARBOIDRATO: TBCDField;
    fdqryPRODUTO_BALANCAPRDN_PROTEINA: TBCDField;
    fdqryPRODUTO_BALANCAPRDN_GORDURA_TOTAL: TBCDField;
    fdqryPRODUTO_BALANCAPRDN_GORDURA_SATURADA: TBCDField;
    fdqryPRODUTO_BALANCAPRDN_GORDURA_TRANS: TBCDField;
    fdqryPRODUTO_BALANCAPRDN_FIBRA: TBCDField;
    fdqryPRODUTO_BALANCAPRDN_SODIO: TBCDField;
    fdqryPRODUTO_BALANCAPRDN_DESCRICAO: TStringField;
    fdqryPRODUTO_BALANCAPRD_BALANCA_CODIGO: TIntegerField;
    fdqryPRODUTO_BALANCAPRD_DT_INI_PROM: TDateField;
    fdqryPRODUTO_BALANCAPRD_DT_FIM_PROM: TDateField;
    fdqryPRODUTO_BALANCAPRD_VALOR_PROM: TBCDField;
    fdqryPRODUTO_BALANCAPRDN_INFORMACAO_EXTRA: TStringField;
    procedure ACBrCargaBalProgresso(Mensagem: string; ProgressoAtual,
      ProgressoTotal: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCargaBalanca: TDMCargaBalanca;

implementation

uses UDMBase, UManCargaBalanca;

{$R *.dfm}


procedure TDMCargaBalanca.ACBrCargaBalProgresso(Mensagem: string;
  ProgressoAtual, ProgressoTotal: Integer);
begin
  FrmManCargaBalanca.lblStatus.Caption     := Mensagem;
  FrmManCargaBalanca.ProgressBar.Properties.Max := ProgressoTotal;
  FrmManCargaBalanca.ProgressBar.Position := ProgressoAtual;

  Application.ProcessMessages;
end;

end.
