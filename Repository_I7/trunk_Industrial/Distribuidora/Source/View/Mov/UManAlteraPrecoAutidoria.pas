unit UManAlteraPrecoAutidoria;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, FireDAC.Comp.Client;

type
  TFrmManPadrao1 = class(TFrmManPadrao)
  private
    { Private declarations }
    procedure AlterarPreco();
  public
    { Public declarations }
  end;

var
  FrmManPadrao1: TFrmManPadrao1;

implementation

uses
  UDMBase, UDMProduto;

{$R *.dfm}

{ TFrmManPadrao1 }

procedure TFrmManPadrao1.AlterarPreco;
var
  Query, QueryAud: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  QueryAud := TFDQuery.Create(nil);
  try
    QueryAud.Connection := DMBase.fdconBase;
    QueryAud.Transaction := DMProduto.fdtrnsProduto;
    QueryAud.Close;

    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;

    QueryAud.SQL.Add('select
    tb_auditoria_item.audi_id_registro,
    tb_auditoria_item.audi_valor_novo,
    max(tb_auditoria.aud_dt_acao) as aud_dt_acao
from tb_auditoria_item
   left outer join tb_auditoria on (tb_auditoria_item.audi_empresa = tb_auditoria.aud_empresa) and (tb_auditoria_item.audi_tabela = tb_auditoria.aud_tabela) and (tb_auditoria_item.audi_id_registro = tb_auditoria.aud_id_registro) and (tb_auditoria_item.audi_auditoria = tb_auditoria.aud_sequencia)
where
   (
      (tb_auditoria_item.audi_empresa = :aud_empresa)
   and
      (tb_auditoria.aud_tabela = 'TB_PRODUTO')
   and
      (tb_auditoria_item.audi_campo = 'PRD_PRECO_VENDA')
   )
group by tb_auditoria_item.audi_id_registro,
         tb_auditoria_item.audi_valor_novo

order by aud_dt_acao desc




    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_comanda').AsInteger := pComanda;
    Query.Open;




    Query.SQL.Clear;
    Query.SQL.Add('update tb_produto                                ');
    Query.SQL.Add('set tb_produto.prd_preco_venda = :prd_preco      ');
    Query.SQL.Add('where                                            ');
    Query.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa)        ');
    Query.SQL.Add('  and (tb_produto.prd_id = :prd_id)              ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_id').AsInteger := pIdPreVenda;
    Query.ParamByName('prd_preco').AscurrenString := pStatus;
    Query.ExecSQL;
    Query.Close;

    if (DMProduto.fdtrnsProduto.Active) then
      DMProduto.fdtrnsProduto.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

end.
