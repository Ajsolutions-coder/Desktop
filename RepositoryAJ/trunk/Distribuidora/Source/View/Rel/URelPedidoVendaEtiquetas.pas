unit URelPedidoVendaEtiquetas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalc, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TfrmRelPedidoVendaEtiquetas = class(TFrmRelPadrao)
    rgOpcoes: TRadioGroup;
    frxEtiqueta: TfrxReport;
    frxEtiquetaMB: TfrxReport;
    procedure btnConfirmarClick(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
  private
    { Private declarations }
    procedure PreparaEtiqueta();
    procedure ImprimirEtiqueta();
  public
    { Public declarations }
    var
      vPedidoVenda: Integer;
  end;

var
  frmRelPedidoVendaEtiquetas: TfrmRelPedidoVendaEtiquetas;
  i, vLinha, vColuna: Integer;

implementation

uses
  UClassGlobal, UClassPedidoVenda, UDMPedidoVenda;

{$R *.dfm}

procedure TfrmRelPedidoVendaEtiquetas.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.AbrirQueryPedidoVendaEtiquetas(vPedidoVenda);
    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.RecordCount > 0) then
    begin
      PreparaEtiqueta;
      ImprimirEtiqueta;
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);

    UClassPedidoVenda.FecharQueryPedidoVendaEtiquetas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelPedidoVendaEtiquetas.ImprimirEtiqueta;
//var
//  vTmEtq: Integer;
//  procedure IncrementaLinha();
//  begin
//    if (vLinha = vTmEtq) then
//    begin
//      RDprint.Novapagina;
//    end
//    else
//      vLinha := vLinha + 1;
//  end;

begin
//  //Configura quantidade de linhas da etiqueta
//  //if ((rgOpcoes.ItemIndex <> 3) and (rgOpcoes.ItemIndex <> 4) and (rgOpcoes.ItemIndex <> 5)) then
//  if ((rgOpcoes.ItemIndex <> 3) and (rgOpcoes.ItemIndex <> 4) and (rgOpcoes.ItemIndex <> 5)) then
//  begin
//    if ((rgOpcoes.ItemIndex = 0) or (rgOpcoes.ItemIndex = 6)) then
//      vTmEtq := 9
//    else
//      vTmEtq := 6;
//    //Pode começar a imprimir
//    RDprint.TamanhoQteLinhas := vTmEtq;
//    RDprint.Abrir;
//    try
//      vColuna := 0;
//      vLinha  := 1;
//      DMPedidoVenda.fdmEtiquetas.First;
//      while not(DMPedidoVenda.fdmEtiquetas.Eof) do
//      begin
//        if (rgOpcoes.ItemIndex = 0) then
//        begin
//          //Espaço
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          //Linha 1
//          RDprint.ImpF(vLinha, 01, Copy(DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString, 1, 54), [expandido]);
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.ImpF(vLinha, 01, Copy(DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString, 1,54), [expandido]);
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//        end
//        else
//        if (rgOpcoes.ItemIndex = 1) then
//        begin
//          //Linha 1
//          RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString, [comp12]);
//          RDprint.ImpF(vLinha, 35, DMPedidoVenda.fdqryEtiquetasCol02_Linha01.AsString, [comp12]);
//          IncrementaLinha();
//
//          //Linha 2
//          RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString, [comp12]);
//          RDprint.ImpF(vLinha, 35, DMPedidoVenda.fdqryEtiquetasCol02_Linha02.AsString, [comp12]);
//          IncrementaLinha();
//
//          //Linha 3
//          RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString, [comp12]);
//          RDprint.ImpF(vLinha, 35, DMPedidoVenda.fdqryEtiquetasCol02_Linha03.AsString, [comp12]);
//          IncrementaLinha();
//
//          //Linha 4
//          RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString, [comp12]);
//          RDprint.ImpF(vLinha, 35, DMPedidoVenda.fdqryEtiquetasCol02_Linha04.AsString, [comp12]);
//          IncrementaLinha();
//
//          //Espaço
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//        end
//        else
//        if (rgOpcoes.ItemIndex = 2) then
//        begin
//          //Linha 1
//          RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString, [comp20]);
//          RDprint.ImpF(vLinha, 35, DMPedidoVenda.fdqryEtiquetasCol02_Linha01.AsString, [comp20]);
//          IncrementaLinha();
//
//          //Linha 2
//          RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString, [comp12]);
//          RDprint.ImpF(vLinha, 35, DMPedidoVenda.fdqryEtiquetasCol02_Linha02.AsString, [comp12]);
//          IncrementaLinha();
//
//          //Linha 3
//          RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString, [comp20]);
//          RDprint.ImpF(vLinha, 35, DMPedidoVenda.fdqryEtiquetasCol02_Linha03.AsString, [comp20]);
//          IncrementaLinha();
//
//          //Linha 4
//          RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString, [comp20]);
//          RDprint.ImpF(vLinha, 35, DMPedidoVenda.fdqryEtiquetasCol02_Linha04.AsString, [comp20]);
//          IncrementaLinha();
//
//          //Espaço
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//        end
//        else
//        if (rgOpcoes.ItemIndex = 3) or (rgOpcoes.ItemIndex = 4) or (rgOpcoes.ItemIndex = 5) then
//        begin
//          //Espaço
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          //Linha 1
//          RDprint.ImpF(vLinha, 01, Copy(DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString, 1, 54), [expandido]);
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.ImpF(vLinha, 01, Copy(DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString, 1,54), [expandido]);
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//          IncrementaLinha();
//        end;
//
//        if (rgOpcoes.ItemIndex = 6) then
//        begin
//          RDprint.Imp(vLinha, 01, '     ');
//            IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//            IncrementaLinha();
//          RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString, [expandido]);
//            IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//            IncrementaLinha();
//          RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString, [expandido]);
//            IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//            IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//            IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//            IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//            IncrementaLinha();
//          RDprint.Imp(vLinha, 01, '     ');
//            IncrementaLinha();
//        end;
//
//        DMPedidoVenda.fdmEtiquetas.Next;
//      end;
//    finally
//      RDprint.Fechar;
//    end;
//  end
//  else
//  begin
//    try
//      frxEtiqueta.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
//      frxEtiqueta.PrepareReport();
//      frxEtiqueta.Print();
//    except
//      on E: Exception do
//      begin
//        raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
//      end;
//    end;
//  end;
end;

procedure TfrmRelPedidoVendaEtiquetas.PreparaEtiqueta;
var
  vQtdeEtiqueta, vContador, vPedidoVenda: Integer;
  vNomeCliente: string;
begin
  vColuna := 0;
  vQtdeEtiqueta := 0;
  vContador := 0;
  vNomeCliente := EmptyStr;

  DMPedidoVenda.fdmEtiquetas.Close;
  DMPedidoVenda.fdmEtiquetas.Open;
  DMPedidoVenda.fdmEtiquetas.EmptyDataSet;

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.First;
  while not(DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Eof) do
  begin

    if (rgOpcoes.ItemIndex = 0) then
    begin
      vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA_CX.AsInteger;


      for i := 1 to vQtdeEtiqueta do
      begin
        DMPedidoVenda.fdmEtiquetas.Insert;
          if (rgOpcoes.ItemIndex = 0) then
          begin
            DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_COD_BARRAS.AsString;
            DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 1, 35);
          end;
        DMPedidoVenda.fdmEtiquetas.Post;
      end;
    end;

    if ((rgOpcoes.ItemIndex = 1) or (rgOpcoes.ItemIndex = 2))
    then
    begin
      vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA.AsInteger;

      for i := 1 to vQtdeEtiqueta do
      begin

        vColuna := vColuna + 1;

        //Se estiver posicionado na primeira coluna incluo
        if vColuna = 1  then
          DMPedidoVenda.fdmEtiquetas.Insert;

        if vColuna = 1 then
        begin
          if (rgOpcoes.ItemIndex = 1) then
          begin
            if (StrToIntDef(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsString, 0) > 0) then
            begin
              DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString := Copy(TGlobal.GetInstance.EmpRazao_social, 1, 17) +
                                                      '  ' +
                                                      'PED: ' + FormatFloat('000000' ,DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsInteger);
            end
            else
            begin
              DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString := Copy(TGlobal.GetInstance.EmpRazao_social, 1, 17) +
                                                      '  ' +
                                                      'PED: ' + FormatFloat('000000' ,DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsInteger);
            end;

            DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString, 1, 30);
            DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 1, 30);
            DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_DT_EMISSAO.AsString +
                                                    '    ' +
                                                    'FUNC: ' + Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCOL_APELIDO.AsString, 1, 10);
          end;

          if (rgOpcoes.ItemIndex = 2) then
          begin
            DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString := Trim(Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString, 1, 40));
            DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 1, 23);
            DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_COD_BARRAS.AsString;
            DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString := Copy(TGlobal.GetInstance.EmpRazao_social, 1, 37) +
                                                    ' - ' +
                                                    FormatDateTime('DD/MM/YYYY', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_DT_EMISSAO.AsDateTime);
          end;

        end;

        //Coluna 2
        if vColuna = 2 then
        begin
          if (rgOpcoes.ItemIndex = 1) then
          begin
            if (StrToIntDef(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsString, 0) > 0) then
            begin
              DMPedidoVenda.fdqryEtiquetasCol02_Linha01.AsString := Copy(TGlobal.GetInstance.EmpRazao_social, 1, 17) +
                                                      '  ' +
                                                      'PED: ' + FormatFloat('000000' ,DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsInteger);
            end
            else
            begin
              DMPedidoVenda.fdqryEtiquetasCol02_Linha01.AsString := Copy(TGlobal.GetInstance.EmpRazao_social, 1, 17) +
                                                      '  ' +
                                                      'PED: ' + FormatFloat('000000' ,DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsInteger);
            end;

            DMPedidoVenda.fdqryEtiquetasCol02_Linha02.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString, 1, 30);
            DMPedidoVenda.fdqryEtiquetasCol02_Linha03.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 1, 30);
            DMPedidoVenda.fdqryEtiquetasCol02_Linha04.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_DT_EMISSAO.AsString +
                                                    '    ' +
                                                    'FUNC: ' + Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCOL_APELIDO.AsString, 1, 10);
          end
          else
          if (rgOpcoes.ItemIndex = 2) then
          begin
            DMPedidoVenda.fdqryEtiquetasCol02_Linha01.AsString := Trim(Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString, 1, 40));
            DMPedidoVenda.fdqryEtiquetasCol02_Linha02.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 1, 23);
            DMPedidoVenda.fdqryEtiquetasCol02_Linha03.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_COD_BARRAS.AsString;
            DMPedidoVenda.fdqryEtiquetasCol02_Linha04.AsString := Copy(TGlobal.GetInstance.EmpRazao_social, 1, 37) +
                                                    ' - ' +
                                                    FormatDateTime('DD/MM/YYYY', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_DT_EMISSAO.AsDateTime);
          end;
        end;

        if (rgOpcoes.ItemIndex = 1) or (rgOpcoes.ItemIndex = 2)
        then
        begin
          if vColuna = 2 then
          begin
            DMPedidoVenda.fdmEtiquetas.Post;
            vColuna := 0;
          end;
        end;

      end;
    end;

    if (rgOpcoes.ItemIndex = 3) or (rgOpcoes.ItemIndex = 4) or (rgOpcoes.ItemIndex = 5) then
    begin
      if (rgOpcoes.ItemIndex = 3) or (rgOpcoes.ItemIndex = 4) then
      begin
        vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA.AsInteger *
                         DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME.AsInteger;
      end
      else
      begin
        vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA.AsInteger;
      end;

      for i := 1 to vQtdeEtiqueta do
      begin
        vContador := (vContador + 1);

        if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_FANTASIA_APELIDO.AsString = EmptyStr) then
          vNomeCliente := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString
        else
          vNomeCliente := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_FANTASIA_APELIDO.AsString;

        //if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsInteger > 0) then
        if (StrToIntDef(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsString, 0) > 0) then
          vPedidoVenda := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsInteger
        else
          vPedidoVenda := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsInteger;

        DMPedidoVenda.fdmEtiquetas.Insert;
          DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString := vNomeCliente;
          DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCID_NOME.AsString +
                                                  ' - ' +
                                                  DMPedidoVenda.fdqryRelPedidoVendaEtiquetasEST_SIGLA.AsString;
          DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString;

          if (rgOpcoes.ItemIndex = 3) or (rgOpcoes.ItemIndex = 4) then
          begin
            if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME_ITEM.AsInteger > 0) then
            begin
              if (rgOpcoes.ItemIndex = 3) then
              begin
                DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString := 'Nº PED: ' + FormatFloat('000000', vPedidoVenda)  +
                                                        '    ' +
                                                        'VOL: ' + FormatFloat('##0', vContador) + '/' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME.AsString +
                                                        '    ' +
                                                        'NF: ' + FormatFloat('000000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasNF_NUMERO.AsInteger);
              end
              else
              begin
                DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString := 'VOL: ' + FormatFloat('##0', vContador) + '/' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME.AsString +
                                                        '    ' +
                                                        'NF: ' + FormatFloat('000000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasNF_NUMERO.AsInteger);
              end;
            end
            else
              DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString := 'VOLUME: 1/1';
          end
          else
          if (rgOpcoes.ItemIndex = 5) then
          begin
            DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString := 'Nº PED: ' + FormatFloat('000000', vPedidoVenda)  +
                                                    '    ' +
                                                    'VOL: ' + FormatFloat('##0', vContador) + '/' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA.AsString +
                                                    '    ' +
                                                    'NF: ' + FormatFloat('000000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasNF_NUMERO.AsInteger);

          end;

        DMPedidoVenda.fdmEtiquetas.Post;

        if (rgOpcoes.ItemIndex = 3) or (rgOpcoes.ItemIndex = 4) then
        begin
          if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME.AsInteger = vContador) then
            vContador := 0;
        end;
      end;
    end;

    if (rgOpcoes.ItemIndex = 6) then
    begin
      //  vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA.AsInteger *
      //                   DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME.AsInteger;

      vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA_CX.AsInteger;

      for i := 1 to vQtdeEtiqueta do
      begin
        vContador := (vContador + 1);

        if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_FANTASIA_APELIDO.AsString = EmptyStr) then
          vNomeCliente := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString
        else
          vNomeCliente := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_FANTASIA_APELIDO.AsString;

        if (StrToIntDef(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsString, 0) > 0) then
          vPedidoVenda := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsInteger
        else
          vPedidoVenda := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsInteger;

        DMPedidoVenda.fdmEtiquetas.Insert;
          DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString := vNomeCliente;
          DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCID_NOME.AsString +
                                                  ' - ' +
                                                  DMPedidoVenda.fdqryRelPedidoVendaEtiquetasEST_SIGLA.AsString;
          DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString;

          if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME_ITEM.AsInteger > 0) then
          begin
            if ((rgOpcoes.ItemIndex = 5) or (rgOpcoes.ItemIndex = 6)) then
            begin
              DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 1, 23);
              DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 24, 47);
              DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 48, 70);
            end;
          end;

        DMPedidoVenda.fdmEtiquetas.Post;

        if (rgOpcoes.ItemIndex = 3) or (rgOpcoes.ItemIndex = 4) then
        begin
          if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME.AsInteger = vContador) then
            vContador := 0;
        end;
      end;
    end;

    i := 0;
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Next;

    if (rgOpcoes.ItemIndex = 5)then
      vContador := 0;
  end;

  if (rgOpcoes.ItemIndex = 1) or
     (rgOpcoes.ItemIndex = 2)
  then
  begin
    //Se ficou sem gravar no for, gravo aqui
    if ((DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.RecordCount > 0) and (vColuna = 1)) then
      DMPedidoVenda.fdmEtiquetas.Post;
  end;

  DMPedidoVenda.fdmEtiquetas.Refresh;
end;

procedure TfrmRelPedidoVendaEtiquetas.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
  vLinha := 0;
end;

end.
