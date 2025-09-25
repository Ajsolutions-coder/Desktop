unit UClassGrafico;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Dialogs;

procedure Grafico_AbrirQuery();
procedure Grafico_Acrescentar_Dados(pLabels: string; pVlrX, pVlrBar, pVlrPie: Currency);
procedure Grafico_FecharQuery();

implementation

uses UDMGrafico;

procedure Grafico_AbrirQuery();
begin
  //Preparo o Memory Table
  DMGrafico.fdmGrafico.Close;
  DMGrafico.fdmGrafico.Open;
  DMGrafico.fdmGrafico.EmptyDataSet;
end;

procedure Grafico_Acrescentar_Dados(pLabels: string; pVlrX, pVlrBar, pVlrPie: Currency);
begin
  DMGrafico.fdmGrafico.Insert;
    DMGrafico.fdqryGraficoGRA_LABELS.AsString := pLabels;    //Legendas
    DMGrafico.fdqryGraficoGRA_BAR.AsCurrency  := pVlrBar;    //Coluna e Barras
    DMGrafico.fdqryGraficoGRA_PIE.AsCurrency  := pVlrPie;    //Pizza

    if (pVlrX > 0) then
      DMGrafico.fdqryGraficoGRA_X.AsCurrency  := pVlrX;    //Agrupar o grafico

  DMGrafico.fdmGrafico.Post;
end;

procedure Grafico_FecharQuery();
begin
  DMGrafico.fdmGrafico.Close;
end;

end.
