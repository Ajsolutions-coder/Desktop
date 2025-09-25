unit UclassNotaFiscalEmitidaItemVeiculo;

interface

uses Winapi.ShellAPI, Winapi.Windows, Forms, UClassGlobal, UDMNotaFiscalEmitida, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, ACBrNFe,
     XMLIntf, XMLDoc, StrUtils, Vcl.Dialogs, Vcl.Controls, MidasLib, System.Classes, pcnConversao, ULoadingNFe, DateUtils, Math, ACBrDFeUtil;

type
  TNotaFiscalItemVeiculo = class
    class procedure AbrirQueryItemVeiculo(pAbertura: TParametro);
    class procedure IncluirItemVeiculo(pAbertura: TParametro);
    class procedure CarregarDadosVeiculo(pAcao: string; pLote: integer; pParametroAbertura: TParametro);
  end;

implementation

{ TNotaFiscalItemMed }

//uses UClassProdutoVeiculo, UClassProdutoLote;

class procedure TNotaFiscalItemVeiculo.AbrirQueryItemVeiculo(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Nf
//  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Close;
//  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.ParamByName('nfiv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.ParamByName('nfiv_nota_fiscal').AsInteger := pAbertura.pInteger01;
//  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.ParamByName('nfiv_sequencia').AsInteger := pAbertura.pInteger02;
//  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Open;
end;

class procedure TNotaFiscalItemVeiculo.CarregarDadosVeiculo(pAcao: string; pLote: integer;
  pParametroAbertura: TParametro);
//var
//  vProdutoVeiculo: TProdutoVeiculo;
//  vVeiculoChassi: TLote;
begin
//  if (pAcao = 'I') then
//  begin
//    TNotaFiscalItemVeiculo.IncluirItemVeiculo(pParametroAbertura);
//    try
//      begin
//        vProdutoVeiculo := TProdutoVeiculo.RetornarDadosProdutoVeiculo(pParametroAbertura.pInteger03);
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_COMBUSTIVEL.AsString  := vProdutoVeiculo.VeicTipoComb;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_VEICULO.AsInteger     := vProdutoVeiculo.VeicTipo;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ESPECIE_VEICULO.AsInteger  := vProdutoVeiculo.VeicEspecie;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_MARCA_MODELO.AsString      := vProdutoVeiculo.VeicCodigoMarca;
//        try
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_COMBUSTIVEL.AsString  := vProdutoVeiculo.VeicTipoComb;
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_POTENCIA.AsString          := vProdutoVeiculo.VeicPotencia;
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CILINDRADAS.AsString       := vProdutoVeiculo.VeicCilindradas;
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CMT.AsCurrency             := vProdutoVeiculo.VeicCMT;
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_LOTACAO.AsInteger          := vProdutoVeiculo.VeicLotacao;
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_DIST_ENTRE_EIXOS.AsString  := vProdutoVeiculo.VeicDistEixo;
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_OPERACAO.AsString     := vProdutoVeiculo.VeicTipoOperacao;
//        except
//
//        end;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PESO_BRUTO.AsCurrency      := vProdutoVeiculo.VeicPesoBruto;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PESO_LIQUIDO.AsCurrency    := vProdutoVeiculo.VeicPesoLiquido;
//      end;
//    finally
//      FreeAndNil(vProdutoVeiculo);
//    end;
//  end
//  else
//  begin
//    TNotaFiscalItemVeiculo.IncluirItemVeiculo(pParametroAbertura);
//    try
//      vVeiculoChassi := UclassProdutoLote.RetornarLoteChassi(pLote,
//                                                             pParametroAbertura.pInteger03,
//                                                             DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
//
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CHASSI.AsString            :=  vVeiculoChassi.LotChassi;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CONDICAO_CHASSI.AsString   :=  vVeiculoChassi.LotCondChassi;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_COR_MONTADORA.AsString     :=  vVeiculoChassi.LotCorMontadora;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_COR_DESCRICAO.AsString     :=  vVeiculoChassi.LotCorDescricao;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_COR_DENATRAN.AsString      :=  vVeiculoChassi.LotCorDetran;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_PINTURA.AsString      :=  vVeiculoChassi.LotTipoPintura;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_SERIE.AsString             :=  vVeiculoChassi.LotSerieChassi;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_NUMERO_MOTOR.AsString      :=  vVeiculoChassi.LotNumeroMotor;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ANO_FABRICACAO.AsInteger   :=  vVeiculoChassi.LotAnoFab;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ANO_MODELO.AsInteger       :=  vVeiculoChassi.LotAnoMod;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CONDICAO_VEICULO.AsString  :=  vVeiculoChassi.LotCondicaoVeic;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_RESTRICAO.AsInteger        :=  vVeiculoChassi.LotRestricao;
//    finally
//      FreeAndNil(vVeiculoChassi);
//    end;
//  end;
end;

class procedure TNotaFiscalItemVeiculo.IncluirItemVeiculo(pAbertura: TParametro);
begin
//  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Close;
//
//  // 1 - Abrir o dataset
//  TNotaFiscalItemVeiculo.AbrirQueryItemVeiculo(pAbertura);
//
//  // 2 - Incluir o novo registro
//  if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.RecordCount > 0) then
//  begin
//    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Insert;
//
//    // 3 - Buscar o ultimo sequencial
//    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
//    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_NOTA_FISCAL.AsInteger := pAbertura.pInteger01;
//    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_SEQUENCIA.AsInteger := pAbertura.pInteger02;
//  end
//  else
//  begin
//    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Edit;
//  end;
end;

end.
