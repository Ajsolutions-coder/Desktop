unit UDMFichaProducao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, RDprint;

type
  TDMFichaProducao = class(TDataModule)
    fdtrnsFichaProducao: TFDTransaction;
    fdqryTB_FICHA_PRODUCAO: TFDQuery;
    dsTB_FICHA_PRODUCAO: TDataSource;
    fdqryTB_FICHA_PRODUCAOFPRD_EMPRESA: TIntegerField;
    fdqryTB_FICHA_PRODUCAOFPRD_ID: TIntegerField;
    fdqryTB_FICHA_PRODUCAOFPRD_STATUS: TStringField;
    fdqryTB_FICHA_PRODUCAOFPRD_DT_EMISSAO: TDateField;
    fdqryTB_FICHA_PRODUCAOFPRD_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_FICHA_PRODUCAOFPRD_QTDE_PRODUTOS: TIntegerField;
    fdqryTB_FICHA_PRODUCAOFPRD_USUARIO: TIntegerField;
    fdqryTB_FICHA_PRODUCAOFPRD_OBSERVACAO: TStringField;
    fdqryTB_FICHA_PRODUCAOFPRD_COLABORADOR: TIntegerField;
    fdqryLISTA_FICHA_PRODUCAO: TFDQuery;
    fdqryLISTA_FICHA_PRODUCAOFPRD_EMPRESA: TIntegerField;
    fdqryLISTA_FICHA_PRODUCAOFPRD_ID: TIntegerField;
    fdqryLISTA_FICHA_PRODUCAOFPRD_STATUS: TStringField;
    fdqryLISTA_FICHA_PRODUCAOFPRD_DT_EMISSAO: TDateField;
    fdqryLISTA_FICHA_PRODUCAOFPRD_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_FICHA_PRODUCAOFPRD_QTDE_PRODUTOS: TIntegerField;
    fdqryLISTA_FICHA_PRODUCAOFPRD_USUARIO: TIntegerField;
    fdqryLISTA_FICHA_PRODUCAOFPRD_OBSERVACAO: TStringField;
    fdqryLISTA_FICHA_PRODUCAOFPRD_COLABORADOR: TIntegerField;
    fdqryLISTA_FICHA_PRODUCAOCOL_NOME: TStringField;
    dsLISTA_FICHA_PRODUCAO: TDataSource;
    fdqryTB_FICHA_PRODUCAO_ITEM: TFDQuery;
    dsTB_FICHA_PRODUCAO_ITEM: TDataSource;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_EMPRESA: TIntegerField;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_FICHA_PRODUCAO: TIntegerField;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_SEQUENCIA: TIntegerField;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO: TIntegerField;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QUANTIDADE: TBCDField;
    fdqryLISTA_FICHA_PRODUCAO_ITEM: TFDQuery;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_EMPRESA: TIntegerField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_FICHA_PRODUCAO: TIntegerField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_SEQUENCIA: TIntegerField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO: TIntegerField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_QUANTIDADE: TBCDField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMPRD_DESCRICAO: TStringField;
    dsLISTA_FICHA_PRODUCAO_ITEM: TDataSource;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_GRADE: TIntegerField;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_UNIDADE: TStringField;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_ESTOQUE: TBCDField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_GRADE: TIntegerField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_UNIDADE: TStringField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_QTDE_ESTOQUE: TBCDField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMGRA_DESCRICAO: TStringField;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_TIPO_PRODUTO: TStringField;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PESO_LIQUIDO: TBCDField;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PESO_BRUTO: TBCDField;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_FATOR_CONVERSAO: TStringField;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_CONVERSAO: TBCDField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PESO_LIQUIDO: TBCDField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PESO_BRUTO: TBCDField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_QTDE_CONVERSAO: TBCDField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_FATOR_CONVERSAO: TStringField;
    fdqryLISTA_FICHA_PRODUCAOFPRD_DT_PRODUCAO: TDateField;
    fdqryTB_FICHA_PRODUCAOFPRD_DT_PRODUCAO: TDateField;
    fdqryTB_FICHA_PRODUCAOFPRD_PESO_BRUTO: TBCDField;
    fdqryTB_FICHA_PRODUCAOFPRD_PESO_LIQUIDO: TBCDField;
    fdqryLISTA_FICHA_PRODUCAOFPRD_PESO_BRUTO: TBCDField;
    fdqryLISTA_FICHA_PRODUCAOFPRD_PESO_LIQUIDO: TBCDField;
    fdqryTB_FICHA_PRODUCAOFC_QTDE_PRODUTO: TIntegerField;
    fdqryTB_FICHA_PRODUCAOFC_PESO_BRUTO: TCurrencyField;
    fdqryTB_FICHA_PRODUCAOFC_PESO_LIQUIDO: TCurrencyField;
    fdqryLISTA_PRODUTO_COMPOSICAO: TFDQuery;
    fdqryLISTA_PRODUTO_COMPOSICAOPRDC_PRODUTO: TIntegerField;
    fdqryLISTA_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA: TIntegerField;
    fdqryLISTA_PRODUTO_COMPOSICAOPRDC_QUANTIDADE: TBCDField;
    fdqryLISTA_PRODUTO_COMPOSICAOQTDE_ESTOQUE: TFMTBCDField;
    fdqryLISTA_PRODUTO_COMPOSICAOPRD_DESCRICAO: TStringField;
    dsLISTA_PRODUTO_COMPOSICAO: TDataSource;
    fdqryLISTA_PRODUTO_COMPOSICAOFPRDI_SEQUENCIA: TIntegerField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PESO_LIQUIDO_TOTAL: TBCDField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PESO_BRUTO_TOTAL: TBCDField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_TIPO_PRODUTO: TStringField;
    rdprntFichaProducaoModelo01: TRDprint;
    fdqryIMPRESSAO_FICHA_PRODUCAO: TFDQuery;
    fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_EMPRESA: TIntegerField;
    fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_ID: TIntegerField;
    fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_STATUS: TStringField;
    fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_DT_EMISSAO: TDateField;
    fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_DT_PRODUCAO: TDateField;
    fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_QTDE_PRODUTOS: TIntegerField;
    fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_PESO_BRUTO: TBCDField;
    fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_PESO_LIQUIDO: TBCDField;
    fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_USUARIO: TIntegerField;
    fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_OBSERVACAO: TStringField;
    fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_COLABORADOR: TIntegerField;
    fdqryIMPRESSAO_FICHA_PRODUCAOCOL_NOME: TStringField;
    fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO: TStringField;
    fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO: TStringField;
    rdprntFichaProducaoModelo02: TRDprint;
    procedure fdqryTB_FICHA_PRODUCAOCalcFields(DataSet: TDataSet);
    procedure rdprntFichaProducaoNewPageModelo01(Sender: TObject; Pagina: Integer);
    procedure rdprntFichaProducaoNewPageModelo02(Sender: TObject; Pagina: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    Linha: Integer;
  end;

var
  DMFichaProducao: TDMFichaProducao;


implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase, UClassGlobal;

{$R *.dfm}

procedure TDMFichaProducao.fdqryTB_FICHA_PRODUCAOCalcFields(DataSet: TDataSet);
var
  registro: TBookmark;
begin
  fdqryTB_FICHA_PRODUCAOFC_QTDE_PRODUTO.AsInteger := 0;
  fdqryTB_FICHA_PRODUCAOFC_PESO_BRUTO.AsInteger   := 0;
  fdqryTB_FICHA_PRODUCAOFC_PESO_LIQUIDO.AsInteger := 0;

  registro := fdqryLISTA_FICHA_PRODUCAO_ITEM.GetBookmark;
  fdqryLISTA_FICHA_PRODUCAO_ITEM.DisableControls;
  try
    fdqryLISTA_FICHA_PRODUCAO_ITEM.First;
    while not(fdqryLISTA_FICHA_PRODUCAO_ITEM.Eof) do
    begin
      fdqryTB_FICHA_PRODUCAOFC_QTDE_PRODUTO.AsInteger  := fdqryTB_FICHA_PRODUCAOFC_QTDE_PRODUTO.AsInteger + 1;
      fdqryTB_FICHA_PRODUCAOFC_PESO_BRUTO.AsCurrency   := fdqryTB_FICHA_PRODUCAOFC_PESO_BRUTO.AsCurrency + (fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_QTDE_ESTOQUE.AsCurrency * fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PESO_BRUTO.AsCurrency);
      fdqryTB_FICHA_PRODUCAOFC_PESO_LIQUIDO.AsCurrency := fdqryTB_FICHA_PRODUCAOFC_PESO_LIQUIDO.AsCurrency + (fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_QTDE_ESTOQUE.AsCurrency * fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PESO_LIQUIDO.AsCurrency);
      fdqryLISTA_FICHA_PRODUCAO_ITEM.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_FICHA_PRODUCAO_ITEM.RecordCount > 0) then
    begin
      fdqryLISTA_FICHA_PRODUCAO_ITEM.GotoBookmark(Registro);
      fdqryLISTA_FICHA_PRODUCAO_ITEM.FreeBookmark(Registro);
    end;
    fdqryLISTA_FICHA_PRODUCAO_ITEM.EnableControls;
  end;
end;

procedure TDMFichaProducao.rdprntFichaProducaoNewPageModelo01(Sender: TObject;
  Pagina: Integer);
begin
  rdprntFichaProducaoModelo01.LinhaH(1, 01, 96, 0, false); //Imprime linha separando
  rdprntFichaProducaoModelo01.Impf(2, 30, UClassGlobal.TGlobal.GetInstance.EmpFantasia, [expandido]);
  rdprntFichaProducaoModelo01.Impf(3, 38, 'FONE: ' + UClassGlobal.TGlobal.GetInstance.EmpTelefone, []);
  rdprntFichaProducaoModelo01.Imp(3, 78, FormatDateTime('DD/MM/YYYY HH:MM', getNow));
  rdprntFichaProducaoModelo01.LinhaH(4, 01, 96, 0, false); //Imprime linha separando
  rdprntFichaProducaoModelo01.Imp(5, 2, 'FICHA DE PRODUCAO: ' + FormatFloat('000000', DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_ID.AsInteger));
  rdprntFichaProducaoModelo01.Imp(5, 61, 'DATA PRODUÇÃO: ' + FormatDateTime('DD/MM/YYYY', DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_DT_PRODUCAO.AsDateTime));
  rdprntFichaProducaoModelo01.Imp(5, 88, 'PAG: ' + FormatFloat('00', Pagina)); // aqui é método de contagem de páginas
  rdprntFichaProducaoModelo01.Imp(6, 2, 'COLABORADOR: ' + Copy(DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_COLABORADOR.AsString + ' - ' + DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOCOL_NOME.AsString, 01, 90) );
  rdprntFichaProducaoModelo01.LinhaH(7, 01, 96, 0, false); //Imprime linha separando
  rdprntFichaProducaoModelo01.Imp(08, 01, ' PRODUTO  DESCRICAO                                           QUANTIDADE  PESO BRUTO  PESO LIQ ');
  rdprntFichaProducaoModelo01.LinhaH(09, 01, 96, 0, false); //Imprime linha separando
  Linha := 10;
end;

procedure TDMFichaProducao.rdprntFichaProducaoNewPageModelo02(Sender: TObject;
  Pagina: Integer);
begin
  rdprntFichaProducaoModelo02.LinhaH(1, 01, 96, 0, false); //Imprime linha separando
  rdprntFichaProducaoModelo02.Impf(2, 30, UClassGlobal.TGlobal.GetInstance.EmpFantasia, [expandido]);
  rdprntFichaProducaoModelo02.Impf(3, 38, 'FONE: ' + UClassGlobal.TGlobal.GetInstance.EmpTelefone, []);
  rdprntFichaProducaoModelo02.Imp(3, 78, FormatDateTime('DD/MM/YYYY HH:MM', getNow));
  rdprntFichaProducaoModelo02.LinhaH(4, 01, 96, 0, false); //Imprime linha separando
  rdprntFichaProducaoModelo02.Imp(5, 2, 'FICHA DE PRODUCAO: ' + FormatFloat('000000', DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_ID.AsInteger));
  rdprntFichaProducaoModelo02.Imp(5, 61, 'DATA PRODUÇÃO: ' + FormatDateTime('DD/MM/YYYY', DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_DT_PRODUCAO.AsDateTime));
  rdprntFichaProducaoModelo02.Imp(5, 88, 'PAG: ' + FormatFloat('00', Pagina)); // aqui é método de contagem de páginas
  rdprntFichaProducaoModelo02.Imp(6, 2, 'COLABORADOR: ' + Copy(DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_COLABORADOR.AsString + ' - ' + DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOCOL_NOME.AsString, 01, 90) );
  rdprntFichaProducaoModelo02.LinhaH(7, 01, 96, 0, false); //Imprime linha separando
  rdprntFichaProducaoModelo02.Imp(08, 02, 'QTDE  DESCRICAO                                                                          CODIGO');
  rdprntFichaProducaoModelo02.LinhaH(09, 01, 96, 0, false); //Imprime linha separando
  Linha := 10;
end;

end.
