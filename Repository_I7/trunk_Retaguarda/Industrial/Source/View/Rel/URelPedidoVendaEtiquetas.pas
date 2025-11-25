unit URelPedidoVendaEtiquetas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, RDprint,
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
    fdmEtiquetas: TFDMemTable;
    fdqryEtiquetasCol01_Linha01: TStringField;
    fdqryEtiquetasCol01_Linha02: TStringField;
    fdqryEtiquetasCol01_Linha03: TStringField;
    fdqryEtiquetasCol01_Linha04: TStringField;
    fdqryEtiquetasCol02_Linha01: TStringField;
    fdqryEtiquetasCol02_Linha02: TStringField;
    fdqryEtiquetasCol02_Linha03: TStringField;
    fdqryEtiquetasCol02_Linha04: TStringField;
    frxdbdtstEtiqueta: TfrxDBDataset;
    frxEtiqueta: TfrxReport;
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
//    UClassPedidoVenda.AbrirQueryPedidoVendaEtiquetas(vPedidoVenda);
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
var
  vTmEtq: Integer;
  procedure IncrementaLinha();
  begin
    if (vLinha = vTmEtq) then
    begin
      RDprint.Novapagina;
    end
    else
      vLinha := vLinha + 1;
  end;

begin
  //Configura quantidade de linhas da etiqueta
  if (rgOpcoes.ItemIndex <> 3) then
  begin
    if (rgOpcoes.ItemIndex = 0) then
    begin
      vTmEtq := 9;
      RDprint.TamanhoQteLinhas := vTmEtq;
    end
    else
    begin
      vTmEtq := 6;
      RDprint.TamanhoQteLinhas := vTmEtq;
    end;
    //Pode começar a imprimir
    RDprint.Abrir;
    try
      vColuna := 0;
      vLinha  := 1;
      fdmEtiquetas.First;
      while not(fdmEtiquetas.Eof) do
      begin
        if (rgOpcoes.ItemIndex = 0) then
        begin
          //Espaço
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          //Linha 1
          RDprint.ImpF(vLinha, 01, Copy(fdqryEtiquetasCol01_Linha01.AsString, 1, 54), [expandido]);
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.ImpF(vLinha, 01, Copy(fdqryEtiquetasCol01_Linha02.AsString, 1,54), [expandido]);
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
        end
        else
        if (rgOpcoes.ItemIndex = 1) then
        begin
          //Linha 1
          RDprint.ImpF(vLinha, 01, fdqryEtiquetasCol01_Linha01.AsString, [comp12]);
          RDprint.ImpF(vLinha, 35, fdqryEtiquetasCol02_Linha01.AsString, [comp12]);
          IncrementaLinha();

          //Linha 2
          RDprint.ImpF(vLinha, 01, fdqryEtiquetasCol01_Linha02.AsString, [comp12]);
          RDprint.ImpF(vLinha, 35, fdqryEtiquetasCol02_Linha02.AsString, [comp12]);
          IncrementaLinha();

          //Linha 3
          RDprint.ImpF(vLinha, 01, fdqryEtiquetasCol01_Linha03.AsString, [comp12]);
          RDprint.ImpF(vLinha, 35, fdqryEtiquetasCol02_Linha03.AsString, [comp12]);
          IncrementaLinha();

          //Linha 4
          RDprint.ImpF(vLinha, 01, fdqryEtiquetasCol01_Linha04.AsString, [comp12]);
          RDprint.ImpF(vLinha, 35, fdqryEtiquetasCol02_Linha04.AsString, [comp12]);
          IncrementaLinha();

          //Espaço
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
        end
        else
        if (rgOpcoes.ItemIndex = 2) then
        begin
          //Linha 1
          RDprint.ImpF(vLinha, 01, fdqryEtiquetasCol01_Linha01.AsString, [comp20]);
          RDprint.ImpF(vLinha, 35, fdqryEtiquetasCol02_Linha01.AsString, [comp20]);
          IncrementaLinha();

          //Linha 2
          RDprint.ImpF(vLinha, 01, fdqryEtiquetasCol01_Linha02.AsString, [comp12]);
          RDprint.ImpF(vLinha, 35, fdqryEtiquetasCol02_Linha02.AsString, [comp12]);
          IncrementaLinha();

          //Linha 3
          RDprint.ImpF(vLinha, 01, fdqryEtiquetasCol01_Linha03.AsString, [comp20]);
          RDprint.ImpF(vLinha, 35, fdqryEtiquetasCol02_Linha03.AsString, [comp20]);
          IncrementaLinha();

          //Linha 4
          RDprint.ImpF(vLinha, 01, fdqryEtiquetasCol01_Linha04.AsString, [comp20]);
          RDprint.ImpF(vLinha, 35, fdqryEtiquetasCol02_Linha04.AsString, [comp20]);
          IncrementaLinha();

          //Espaço
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
        end
        else
        if (rgOpcoes.ItemIndex = 3) then
        begin
          //Espaço
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          //Linha 1
          RDprint.ImpF(vLinha, 01, Copy(fdqryEtiquetasCol01_Linha01.AsString, 1, 54), [expandido]);
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.ImpF(vLinha, 01, Copy(fdqryEtiquetasCol01_Linha02.AsString, 1,54), [expandido]);
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
          RDprint.Imp(vLinha, 01, '     ');
          IncrementaLinha();
        end;

        fdmEtiquetas.Next;
      end;
    finally
      RDprint.Fechar;
    end;
  end
  else
  begin
    try
      frxEtiqueta.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      frxEtiqueta.PrepareReport();
      frxEtiqueta.Print();
    except
      on E: Exception do
      begin
        raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
      end;
    end;
  end;
end;

procedure TfrmRelPedidoVendaEtiquetas.PreparaEtiqueta;
var
  vQtdeEtiqueta: Integer;
begin
  vColuna := 0;
  vQtdeEtiqueta := 0;

  fdmEtiquetas.Close;
  fdmEtiquetas.Open;
  fdmEtiquetas.EmptyDataSet;

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.First;
  while not(DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Eof) do
  begin

    if (rgOpcoes.ItemIndex = 0) then
    begin
      vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA_CX.AsInteger;


      for i := 1 to vQtdeEtiqueta do
      begin
        fdmEtiquetas.Insert;
          if (rgOpcoes.ItemIndex = 0) then
          begin
            fdqryEtiquetasCol01_Linha01.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_COD_BARRAS.AsString;
            fdqryEtiquetasCol01_Linha02.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 1, 35);
          end;
        fdmEtiquetas.Post;
      end;
    end;

    if ((rgOpcoes.ItemIndex = 1) or
       (rgOpcoes.ItemIndex = 2))
    then
    begin
      vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA.AsInteger;

      for i := 1 to vQtdeEtiqueta do
      begin

        vColuna := vColuna + 1;

        //Se estiver posicionado na primeira coluna incluo
        if vColuna = 1  then
          fdmEtiquetas.Insert;

        if vColuna = 1 then
        begin
          if (rgOpcoes.ItemIndex = 1) then
          begin
            fdqryEtiquetasCol01_Linha01.AsString := Copy(TGlobal.GetInstance.EmpRazao_social, 1, 17) +
                                                    '  ' +
                                                    'PED: ' + FormatFloat('000000' ,DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsInteger);
            fdqryEtiquetasCol01_Linha02.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString, 1, 30);
            fdqryEtiquetasCol01_Linha03.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 1, 30);
            fdqryEtiquetasCol01_Linha04.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_DT_EMISSAO.AsString +
                                                    '    ' +
                                                    'FUNC: ' + Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCOL_APELIDO.AsString, 1, 10);
          end
          else
          if (rgOpcoes.ItemIndex = 2) then
          begin
            fdqryEtiquetasCol01_Linha01.AsString := Trim(Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString, 1, 40));
            fdqryEtiquetasCol01_Linha02.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 1, 23);
            fdqryEtiquetasCol01_Linha03.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_COD_BARRAS.AsString;
            fdqryEtiquetasCol01_Linha04.AsString := Copy(TGlobal.GetInstance.EmpRazao_social, 1, 37) +
                                                    ' - ' +
                                                    FormatDateTime('DD/MM/YYYY', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_DT_EMISSAO.AsDateTime);
          end
        end;

        //Coluna 2
        if vColuna = 2 then
        begin
          if (rgOpcoes.ItemIndex = 1) then
          begin
            fdqryEtiquetasCol02_Linha01.AsString := Copy(TGlobal.GetInstance.EmpRazao_social, 1, 17) +
                                                    '  ' +
                                                    'PED: ' + FormatFloat('000000' ,DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsInteger);
            fdqryEtiquetasCol02_Linha02.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString, 1, 30);
            fdqryEtiquetasCol02_Linha03.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 1, 30);
            fdqryEtiquetasCol02_Linha04.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_DT_EMISSAO.AsString +
                                                    '    ' +
                                                    'FUNC: ' + Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCOL_APELIDO.AsString, 1, 10);
          end
          else
          if (rgOpcoes.ItemIndex = 2) then
          begin
            fdqryEtiquetasCol02_Linha01.AsString := Trim(Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString, 1, 40));
            fdqryEtiquetasCol02_Linha02.AsString := Copy(DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString, 1, 23);
            fdqryEtiquetasCol02_Linha03.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_COD_BARRAS.AsString;
            fdqryEtiquetasCol02_Linha04.AsString := Copy(TGlobal.GetInstance.EmpRazao_social, 1, 37) +
                                                    ' - ' +
                                                    FormatDateTime('DD/MM/YYYY', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_DT_EMISSAO.AsDateTime);
          end;
        end;

        if (rgOpcoes.ItemIndex = 1) or
           (rgOpcoes.ItemIndex = 2)
        then
        begin
          if vColuna = 2 then
          begin
            fdmEtiquetas.Post;
            vColuna := 0;
          end;
        end;

      end;
    end;

    if (rgOpcoes.ItemIndex = 3) then
    begin
      if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_QTDE_CAIXA.AsInteger > 0) then
      begin
        vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA.AsInteger *
                         DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_QTDE_CAIXA.AsInteger;
      end
      else
        vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA.AsInteger;

      for i := 1 to vQtdeEtiqueta do
      begin
        fdmEtiquetas.Insert;
          fdqryEtiquetasCol01_Linha01.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString;
          fdqryEtiquetasCol01_Linha02.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCID_NOME.AsString +
                                                  ' - ' +
                                                  DMPedidoVenda.fdqryRelPedidoVendaEtiquetasEST_SIGLA.AsString;
          fdqryEtiquetasCol01_Linha03.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString;

          if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_QTDE_CAIXA.AsInteger > 0) then
            fdqryEtiquetasCol01_Linha04.AsString := 'VOLUME: ' + FormatFloat('##0', i) + '/' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_QTDE_CAIXA.AsString
          else
            fdqryEtiquetasCol01_Linha04.AsString := 'VOLUME: 1/1';

        fdmEtiquetas.Post;
      end;
    end;

    i := 0;
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Next;
  end;

  if (rgOpcoes.ItemIndex = 1) or
     (rgOpcoes.ItemIndex = 2)
  then
  begin
    //Se ficou sem gravar no for, gravo aqui
    if ((DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.RecordCount > 0) and (vColuna = 1)) then
      fdmEtiquetas.Post;
  end;

  fdmEtiquetas.Refresh;
end;

procedure TfrmRelPedidoVendaEtiquetas.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
  vLinha := 0;
end;

end.
