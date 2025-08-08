unit URelDevolucao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  JvToolEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils, dxSkinsCore,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue;

type
  TfrmRelDevolucao = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpPeriodo: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl3: TPanel;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    pnl2: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorio();
    procedure CarregarDadosVendedor();
    procedure CarregarDadosCliente();
    procedure PreencherFiltros;

  public
    { Public declarations }
  end;

var
  frmRelDevolucao: TfrmRelDevolucao;
  vStatus, vCliente, vVendedor, vTitulo, vTipo : string;
  vDataInicial, vDataFinal: TDate;
  vLinha, i: Integer;

implementation

{$R *.dfm}

uses UClassVendedor, UClassGlobal, UntPesquisar, UDMVendedor, UClassCliente,
  UDMCliente, UClassDevolucao, UDMDevolucao;

procedure TfrmRelDevolucao.btnConfirmarClick(Sender: TObject);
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
      UClassDevolucao.AbrirQueryRelDevolucao(vStatus, vTipo, vCliente, vVendedor, vDataInicial, vDataFinal);
      if (DMDevolucao.fdqryRELATORIO_DEVOLUCAO.RecordCount > 0) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      UClassDevolucao.FecharQueryRelDevolucao;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelDevolucao.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmRelDevolucao.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (edtCodigoVendedor.Text = EmptyStr) then
  begin
    edtCodigoVendedor.Clear;
    edtNomeVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    if (vVendedor.VdrId > 0) then
    begin
      edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
      edtNomeVendedor.Text := vVendedor.VdrApelido;
    end
    else
    begin
      edtCodigoVendedor.Clear;
      edtNomeVendedor.Clear;
    end;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmRelDevolucao.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelDevolucao.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelDevolucao.edtCodigoVendedorButtonClick(Sender: TObject);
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

procedure TfrmRelDevolucao.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmRelDevolucao.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbStatus.SetFocus;
end;

procedure TfrmRelDevolucao.ImprimirRelatorio;
//var
//  vTotalDevolvido, vValorMotivo: Currency;
//  vControleMotivo, vQtdeMotivo: Integer;
//procedure IncrementaLinha();
//begin
//  if (vLinha = 65) then
//    RDprint.Novapagina
//  else
//    vLinha := vLinha + 1;
//end;
begin
//  i               := 0;
//  vTotalDevolvido := 0;
//  vControleMotivo := -1;
//  RDprint.Abrir;
//  if (DMDevolucao.fdqryRELATORIO_DEVOLUCAO.RecordCount > 0) then
//  begin
//    DMDevolucao.fdqryRELATORIO_DEVOLUCAO.First; //Posiciona no primeiro registro da tabela filtrada
//    while not(DMDevolucao.fdqryRELATORIO_DEVOLUCAO.Eof) do
//    begin
//      i := i + 1;
//      if (DMDevolucao.fdqryRELATORIO_DEVOLUCAODEV_MOTIVO.AsInteger <> vControleMotivo) then
//      begin
//        RDprint.ImpF(vLinha, 02,'MOTIVO: ' + DMDevolucao.fdqryRELATORIO_DEVOLUCAODEV_MOTIVO.AsString + ' - '  + DMDevolucao.fdqryRELATORIO_DEVOLUCAODEVM_DESCRICAO.AsString , [comp12, negrito]);
//        vControleMotivo := DMDevolucao.fdqryRELATORIO_DEVOLUCAODEV_MOTIVO.AsInteger;
//        vQtdeMotivo  := 0;
//        vValorMotivo := 0;
//        IncrementaLinha;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//      end;
//
//      RDprint.ImpF(vLinha, 02, FormatDateTime('dd/mm/yyyy', DMDevolucao.fdqryRELATORIO_DEVOLUCAODEV_DT_EMISSAO.AsDateTime), [comp12]);
//      RDprint.ImpVal(vLinha, 13, '###000000', DMDevolucao.fdqryRELATORIO_DEVOLUCAODEV_ID.AsInteger, [comp12]);
//      RDprint.ImpVal(vLinha, 23, '000000', DMDevolucao.fdqryRELATORIO_DEVOLUCAODEV_PEDIDO.AsInteger, [comp12]);
//      RDprint.ImpF(vLinha, 30, Copy(DMDevolucao.fdqryRELATORIO_DEVOLUCAODEV_CLIENTE.AsString + ' - ' +DMDevolucao.fdqryRELATORIO_DEVOLUCAOCLI_RSOCIAL_NOME.AsString, 1, 41), [comp12]);
//      RDprint.ImpF(vLinha, 73, DMDevolucao.fdqryRELATORIO_DEVOLUCAOVDR_FANTASIA_APELIDO.AsString, [comp12]);
//      RDprint.ImpVal(vLinha, 88, '##,##0.00', DMDevolucao.fdqryRELATORIO_DEVOLUCAODEV_TOTAL_DEVOLUCAO.AsCurrency, [comp12]);
//      IncrementaLinha;
//
//
//      vQtdeMotivo  := vQtdeMotivo + 1;
//      vValorMotivo := vValorMotivo + DMDevolucao.fdqryRELATORIO_DEVOLUCAODEV_TOTAL_DEVOLUCAO.AsCurrency;
//      vTotalDevolvido := vTotalDevolvido + (DMDevolucao.fdqryRELATORIO_DEVOLUCAODEV_TOTAL_DEVOLUCAO.AsCurrency);
//
//      DMDevolucao.fdqryRELATORIO_DEVOLUCAO.Next; //Proximo registro
//
//      if (DMDevolucao.fdqryRELATORIO_DEVOLUCAODEV_MOTIVO.AsInteger <> vControleMotivo) or (DMDevolucao.fdqryRELATORIO_DEVOLUCAO.Eof) then
//      begin
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        RDprint.ImpF(vLinha, 02, 'REGISTRO(S):', [comp20, negrito]);
//        RDprint.ImpVal(vLinha, 13, '00000', vQtdeMotivo, [comp20, negrito]);
//        RDprint.ImpF(vLinha, 69, 'TOTAL MOTIVO ->', [comp12, negrito]);
//        RDprint.ImpVal(vLinha, 85, '#,###,##0.00', vValorMotivo, [comp12, negrito]);
//        IncrementaLinha;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//      end;
//    end;
//  end;
//  RDprint.ImpF(vLinha, 02, 'TOT. REGISTRO(S):', [comp20, negrito]);
//  RDprint.ImpVal(vLinha, 13, '00000', i, [comp20, negrito]);
//  RDprint.ImpF(vLinha, 69, 'TOTAL GERAL ->', [comp12, negrito]);
//  RDprint.ImpVal(vLinha, 85, '#,###,##0.00', vTotalDevolvido, [comp12, negrito]);
//  IncrementaLinha;
//  RDprint.Fechar;
end;

procedure TfrmRelDevolucao.PreencherFiltros;
begin
  vStatus        := EmptyStr;
  vTipo          := EmptyStr;
  vVendedor      := EmptyStr;
  vCliente       := EmptyStr;
  vTitulo        := EmptyStr;
  vTipo          := EmptyStr;
  vDataInicial   := 0;
  vDataFinal     := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vTitulo := ('PERIODO: ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text);

  case (cbbTipo.ItemIndex) of
    0 : begin vTipo := EmptyStr; vTitulo := vTitulo + ' - TODOS.' end;
    1 : begin vTipo := 'O'; vTitulo := vTitulo + ' - ORÇAMENTOS.' end;
    2 : begin vTipo := 'P'; vTitulo := vTitulo + ' - PEDIDOS.' end;
  end;

  case (cbbStatus.ItemIndex) of
    0 : vStatus := 'N';
    1 : vStatus := 'C';
  end;

  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente := edtCodigoCliente.Text;
    vTitulo  := vTitulo + ' \ CLIENTE: ' + edtNomeCliente.Text;
  end;

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := edtCodigoVendedor.Text;
    vTitulo   := vTitulo + ' \ VENDEDOR: ' + edtNomeVendedor.Text;
  end;
end;

procedure TfrmRelDevolucao.RDprintNewPage(Sender: TObject; Pagina: Integer);
begin
  inherited;
{
                               RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX        EMISSAO: 01/01/9999  PAG: 999
------------------------------------------------------------------------------------------------
 DT EMISSAO DEVOLUCAO PEDIDO RAZAO SOCIAL                               VENDEDOR       VLR TOTAL
------------------------------------------------------------------------------------------------
 99/99/9999 XXXXXXXXX XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXX 99.999.99
------------------------------------------------------------------------------------------------
 TOT. REGISTRO(S): 9999                                             TOTAL GERAL ->  9.999.999,99
}
//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12,  negrito]);
//  RDprint.ImpF(03, 02, vTitulo, [comp12,  negrito]);
//  RDprint.ImpF(04, 02, 'RELATORIO DE DEVOLUCAO', [comp12,  negrito]);
//  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12, negrito]);
//  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12, negrito]);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  RDprint.ImpF(06, 02, 'DT EMISSAO DEVOLUCAO PEDIDO RAZAO SOCIAL                               VENDEDOR       VLR TOTAL', [comp12, negrito]);
//  RDprint.LinhaH(07, 01, 96, 0, false);
//  vLinha := 8;
end;

end.
