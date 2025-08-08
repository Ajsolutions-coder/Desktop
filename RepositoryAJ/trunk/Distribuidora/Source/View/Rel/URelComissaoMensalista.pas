unit URelComissaoMensalista;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  JvToolEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelComissaoMensalista = class(TFrmRelPadrao)
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
  private
    { Private declarations }
    procedure ImprimirRelatorio();
    procedure PreencherFiltros;
    procedure CarregarDadosVendedor;

  public
    { Public declarations }
  end;

var
  frmRelComissaoMensalista: TfrmRelComissaoMensalista;
  vTitulo, vTipo: string;
  vLinha, vVendedor, vCodVend: Integer;
  vDataInicial, vDataFinal: TDate;
  vComissao, vTotalComissao: Currency;

implementation

{$R *.dfm}

uses UClassGlobal, UClassRecebimento, UDMRecebimento, UClassVendedor,
  UntPesquisar, UDMVendedor;

procedure TfrmRelComissaoMensalista.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      UClassRecebimento.AbrirQueryRelMensalista(vVendedor, vDataInicial, vDataFinal);
      if ((DMRecebimento.fdqryRelMensalistaVendedor.RecordCount > 0) or (DMRecebimento.fdqryRelMensalistaPreposto.RecordCount > 0)) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      UClassRecebimento.FecharQueryRelMensalista;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoMensalista.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (edtCodigoVendedor.Text = EmptyStr) then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;

end;

procedure TfrmRelComissaoMensalista.edtCodigoVendedorButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoMensalista.edtCodigoVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoMensalista.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  edtDataInicial.SetFocus;
end;

procedure TfrmRelComissaoMensalista.ImprimirRelatorio;
//  procedure IncrementaLinha();
//  begin
//    if (vLinha = 65) then
//      RDprint.Novapagina
//    else
//      vLinha := vLinha + 1;
//  end;
begin
  vComissao := 0;
  vTotalComissao := 0;
//  RDprint.Abrir;
//  if (DMRecebimento.fdqryRelMensalistaVendedor.RecordCount > 0) then
//  begin
//    DMRecebimento.fdqryRelMensalistaVendedor.First;
//    while not(DMRecebimento.fdqryRelMensalistaVendedor.Eof) do
//    begin
//      if (DMRecebimento.fdqryRelMensalistaVendedor.Bof) then
//      begin
//        //Alimenta a variavel
//        vCodVend := DMRecebimento.fdqryRelMensalistaVendedorVDR_ID.AsInteger;
//        RDprint.ImpF(vLinha, 02, 'NOME VENDEDOR: ', [comp12, negrito]);
//        RDprint.ImpF(vLinha, 16, DMRecebimento.fdqryRelMensalistaVendedorVDR_FANTASIA_APELIDO.AsString, [comp12, negrito]);
//        RDprint.ImpF(vLinha, 76, 'VALOR    VLR COMISSAO', [comp12, negrito]);
//        IncrementaLinha;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//      end;
//
//      RDprint.ImpF(vLinha, 02, (DMRecebimento.fdqryRelMensalistaVendedorCLI_ID.AsString + ' - ' + Copy(DMRecebimento.fdqryRelMensalistaVendedorCLI_FANTASIA_APELIDO.AsString, 1, 36)), [comp12]);
//      RDprint.ImpVal(vLinha, 68, '##,###,##0.00', DMRecebimento.fdqryRelMensalistaVendedorVALOR_VENDA.AsCurrency, [comp12]);
//      RDprint.ImpVal(vLinha, 84, '##,###,##0.00', DMRecebimento.fdqryRelMensalistaVendedorVALOR_COMISSAO.AsCurrency, [comp12]);
//      IncrementaLinha;
//
//      vTotalComissao := vTotalComissao + DMRecebimento.fdqryRelMensalistaVendedorVALOR_COMISSAO.AsCurrency;
//
//      DMRecebimento.fdqryRelMensalistaVendedor.Next;
//
//      if (vCodVend <> DMRecebimento.fdqryRelMensalistaVendedorVDR_ID.AsInteger) then
//      begin
//        //Alimenta a variavel
//        vCodVend := DMRecebimento.fdqryRelMensalistaVendedorVDR_ID.AsInteger;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        RDprint.ImpF(vLinha, 68, 'TOTAL GERAL: ', [comp12, negrito]);
//        RDprint.ImpVal(vLinha, 84, '##,###,##0.00', vTotalComissao, [comp12, negrito]);
//        IncrementaLinha;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        RDprint.ImpF(vLinha, 02, 'NOME VENDEDOR: ', [comp12, negrito]);
//        RDprint.ImpF(vLinha, 16, DMRecebimento.fdqryRelMensalistaVendedorVDR_FANTASIA_APELIDO.AsString, [comp12, negrito]);
//        RDprint.ImpF(vLinha, 76, 'VALOR    VLR COMISSAO', [comp12, negrito]);
//        IncrementaLinha;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        vTotalComissao := 0;
//      end;
//
//      if (DMRecebimento.fdqryRelMensalistaVendedor.Eof) then
//      begin
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        RDprint.ImpF(vLinha, 68, 'TOTAL GERAL: ', [comp12, negrito]);
//        RDprint.ImpVal(vLinha, 84, '##,###,##0.00', vTotalComissao, [comp12, negrito]);
//        IncrementaLinha;
//      end;
//    end;
//  end;
//  //Preposto
//  vTotalComissao := 0;
//  if (DMRecebimento.fdqryRelMensalistaPreposto.RecordCount > 0) then
//  begin
//    DMRecebimento.fdqryRelMensalistaPreposto.First;
//    while not(DMRecebimento.fdqryRelMensalistaPreposto.Eof) do
//    begin
//      if (DMRecebimento.fdqryRelMensalistaPreposto.Bof) then
//      begin
//        IncrementaLinha;
//        IncrementaLinha;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        RDprint.ImpF(vLinha, 02, 'LISTAGEM COMISSÃO PREPOSTO ', [comp12, negrito]);
//        IncrementaLinha;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        RDprint.ImpF(vLinha, 02, 'CLIENTE ', [comp12, negrito]);
//        RDprint.ImpF(vLinha, 76, 'VALOR    VLR COMISSAO', [comp12, negrito]);
//        IncrementaLinha;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//      end;
//
//      RDprint.ImpF(vLinha, 02, (DMRecebimento.fdqryRelMensalistaPrepostoCLI_ID.AsString + ' - ' + Copy(DMRecebimento.fdqryRelMensalistaPrepostoCLI_FANTASIA_APELIDO.AsString, 1, 36)), [comp12]);
//      RDprint.ImpVal(vLinha, 68, '##,###,##0.00', DMRecebimento.fdqryRelMensalistaPrepostoVALOR_MENSALIDADE.AsCurrency, [comp12]);
//      RDprint.ImpVal(vLinha, 84, '##,###,##0.00', DMRecebimento.fdqryRelMensalistaPrepostoVALOR_COMISSAO.AsCurrency, [comp12]);
//      IncrementaLinha;
//
//      vTotalComissao := vTotalComissao + DMRecebimento.fdqryRelMensalistaPrepostoVALOR_COMISSAO.AsCurrency;
//
//      DMRecebimento.fdqryRelMensalistaPreposto.Next;
//
//      if (DMRecebimento.fdqryRelMensalistaPreposto.Eof) then
//      begin
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        RDprint.ImpF(vLinha, 68, 'TOTAL GERAL: ', [comp12, negrito]);
//        RDprint.ImpVal(vLinha, 84, '##,###,##0.00', vTotalComissao, [comp12, negrito]);
//        IncrementaLinha;
//      end;
//    end;
//  end;
//
//  RDprint.Fechar;
end;

procedure TfrmRelComissaoMensalista.PreencherFiltros;
begin
  vTipo          := EmptyStr;
  vVendedor      := 0;
  vTitulo        := EmptyStr;
  vDataInicial   := 0;
  vDataFinal     := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vTitulo := ('PERIODO: ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text);

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := StrToInt(edtCodigoVendedor.Text);
    vTitulo := vTitulo + ' \ VENDEDOR: ' + edtNomeVendedor.Text;
  end;
end;

procedure TfrmRelComissaoMensalista.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
{
                               RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX        EMISSAO: 01/01/9999  PAG: 999
------------------------------------------------------------------------------------------------
 CLIENTE                                                                   VALOR    VLR COMISSAO
------------------------------------------------------------------------------------------------
 VENDEDOR: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
------------------------------------------------------------------------------------------------
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX                               99.999.999,99    9.999.999,99
------------------------------------------------------------------------------------------------
                                                                     TOTAL GERAL -> 9.999.999,99

================================================================================================
PREPOSTO
------------------------------------------------------------------------------------------------
CLIENTE                                                                   VALOR    VLR COMISSAO
------------------------------------------------------------------------------------------------
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX                               99.999.999,99    9.999.999,99
------------------------------------------------------------------------------------------------
                                                                    TOTAL GERAL -> 9.999.999,99  }

//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12,  negrito]);
//  RDprint.ImpF(03, 02, vTitulo, [comp12,  negrito]);
//  RDprint.ImpF(04, 02, ('RELATORIO COMISSAO DE MENSALISTAS'), [comp12,  negrito]);
//  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12, negrito]);
//  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12, negrito]);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  vLinha := 6;
end;

end.
