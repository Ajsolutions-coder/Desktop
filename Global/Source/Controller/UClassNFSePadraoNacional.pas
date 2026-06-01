unit UClassNFSePadraoNacional;

interface

uses StrUtils, UDMNFSe, UClassGlobal, System.SysUtils, ACBrNFSeX, ACBrNFSeXConversao, ACBrNFSeXWebserviceBase, FireDAC.Comp.Client, pcnConversao,
  pcnAuxiliar, ACBrValidador, ACBrUtil, SHDocVw, Winapi.msxml, System.Variants, System.Classes, Forms,
  UClassCliente, ACBrDFeSSL, ACBrDFeConfiguracoes, blcksock, Vcl.Dialogs, Winapi.ShellAPI, Winapi.Windows, iniFiles, XMLDoc, XMLIntf,
  ACBrNFSeXWebservicesResponse,
  ACBrDFe.Conversao;

type
  TNFSePadraoNacional = class
    class procedure CancelarNFSe(pIdNota: Integer; pXML, pChave, pCodMotivo, pMotivo: String; pTransacao: TFDTransaction);
  end;

implementation

{ TNFSePadraoNacional }

uses UDMBase;

class procedure TNFSePadraoNacional.CancelarNFSe(pIdNota: Integer; pXML, pChave,
  pCodMotivo, pMotivo: String; pTransacao: TFDTransaction);
var
  InfCancelamento: TInfCancelamento;
  InfEvento: TInfEvento;
begin
  InfEvento := TInfEvento.Create;
  try
    with InfEvento.pedRegEvento do
    begin
      tpAmb := DMNFSe.ACBrNFSeX.Configuracoes.WebServices.AmbienteCodigo;
      verAplic := TGlobal.GetInstance.VersaoExe;
      dhEvento := Now;
      chNFSe := pChave;
      nPedRegEvento := 1;
      tpEvento := ACBrNFSeXConversao.teCancelamento;
      cMotivo := StrToIntDef(pCodMotivo, 1);
      xMotivo := pMotivo;
    end;
    DMNFSe.ACBrNFSeX.EnviarEvento(InfEvento);
  finally
    InfEvento.Free;
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
  end;
end;

end.
