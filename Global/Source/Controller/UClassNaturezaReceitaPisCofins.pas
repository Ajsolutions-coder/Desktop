unit UClassNaturezaReceitaPisCofins;

interface

procedure AbrirQueryPesquisa(pCst: String);
procedure FecharQueryPesquisa();

implementation

uses UDMNaturezaReceitaPisCofins;


procedure AbrirQueryPesquisa(pCst: String);
begin
  DMNaturezaReceitaPisCofins.fdqryPESQUISA_NAT_RECEITA.Close;
  DMNaturezaReceitaPisCofins.fdqryPESQUISA_NAT_RECEITA.ParamByName('cst').AsString := pCst;
  DMNaturezaReceitaPisCofins.fdqryPESQUISA_NAT_RECEITA.Open();
end;

procedure FecharQueryPesquisa();
begin
  DMNaturezaReceitaPisCofins.fdqryPESQUISA_NAT_RECEITA.Close;
end;


end.
