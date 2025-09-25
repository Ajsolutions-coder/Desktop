unit UManConfiguraSpedPisCofins;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxDBEdit;

type
  TfrmManConfiguraSpedPisCofins = class(TFrmManPadrao)
    pnlPISVenda: TPanel;
    pnlPISCompra: TPanel;
    pnlCOFINSVenda: TPanel;
    grp1: TGroupBox;
    grp2: TGroupBox;
    grp3: TGroupBox;
    pnlCOFINSCompra: TPanel;
    grp4: TGroupBox;
    dbedtSPCC_CODIGO_NFE_EMITIDA: TJvDBComboEdit;
    edtDescricaoPlanoNFEmitida: TcxTextEdit;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    dbedtSPCC_CODIGO_NFE_RECEBIDA: TJvDBComboEdit;
    edtDescricaoPlanoNFeRecebida: TcxTextEdit;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    dbedtSPCC_CODIGO_PIS_VENDA: TJvDBComboEdit;
    edtDescricaoPlanoPisVenda: TcxTextEdit;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    dbedtSPCC_CODIGO_COFINS_VENDA: TJvDBComboEdit;
    edtDescricaoPlanoCofinsVenda: TcxTextEdit;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    dbedtSPCC_CTA_NFE_EMITIDA: TcxDBTextEdit;
    dbedtSPCC_CTA_COFINS_VENDA: TcxDBTextEdit;
    dbedtSPCC_CTA_NFE_RECEBIDA: TcxDBTextEdit;
    dbedtSPCC_CTA_PIS_VENDA: TcxDBTextEdit;
    procedure dbedtSPCC_CODIGO_NFE_EMITIDAButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtSPCC_CODIGO_NFE_EMITIDAExit(Sender: TObject);
    procedure dbedtSPCC_CODIGO_PIS_VENDAButtonClick(Sender: TObject);
    procedure dbedtSPCC_CODIGO_COFINS_VENDAButtonClick(Sender: TObject);
    procedure dbedtSPCC_CODIGO_NFE_RECEBIDAExit(Sender: TObject);
    procedure dbedtSPCC_CODIGO_PIS_VENDAExit(Sender: TObject);
    procedure dbedtSPCC_CODIGO_COFINS_VENDAExit(Sender: TObject);
    procedure dbedtSPCC_CODIGO_NFE_RECEBIDAButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    procedure CarregarDadosPlanoNFeEmitida;
    procedure CarregarDadosPlanoNFeRecebida;
    procedure CarregarDadosPlanoPisVenda;
    procedure CarregarDadosPlanoCofinsVenda;
  public
    { Public declarations }
  end;

var
  frmManConfiguraSpedPisCofins: TfrmManConfiguraSpedPisCofins;

implementation

uses
  UntPesquisar, UDMSpedPisCofinsPlanoContas, UClassSpedPisCofinsPlanoContas, UDMSpedPisCofins, UClassSpedPisCofins, UClassGlobal, UCadSpedPisCofinsPlanoContas;

{$R *.dfm}

procedure TfrmManConfiguraSpedPisCofins.AjustarControlesTela;
begin
  CarregarDadosPlanoNFeEmitida;
  CarregarDadosPlanoNFeRecebida;
  CarregarDadosPlanoPisVenda;
  CarregarDadosPlanoCofinsVenda;
  dbedtSPCC_CODIGO_NFE_EMITIDA.SetFocus;
end;

procedure TfrmManConfiguraSpedPisCofins.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    UClassSpedPisCofins.FinalizarCadastroConfig('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassSpedPisCofins.FinalizarCadastroConfig('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.CarregarDadosPlanoCofinsVenda;
var
  vTabelaPlano : TPlanoContasContabil;
begin
  dbedtSPCC_CTA_COFINS_VENDA.Clear;
  edtDescricaoPlanoCofinsVenda.Clear;
  if (dbedtSPCC_CODIGO_COFINS_VENDA.Text = EmptyStr) then
    Exit;
  vTabelaPlano := UClassSpedPisCofinsPlanoContas.RetornaDadosTabelaPlanoContas(DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_COFINS_VENDA.AsInteger);
  if (vTabelaPlano.PCC_Id <> 0)then
  begin
    dbedtSPCC_CTA_COFINS_VENDA.Text := vTabelaPlano.PCC_Cod_Cta;
    edtDescricaoPlanoCofinsVenda.Text   := vTabelaPlano.PCC_Nome_Cta;
  end
  else
  begin
    dbedtSPCC_CTA_COFINS_VENDA.Clear;
    edtDescricaoPlanoCofinsVenda.Clear;
  end;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTabelaPlano.PCC_Id = 0) then
    begin
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_COFINS_VENDA.Clear;
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_COFINS_VENDA.Clear;
      dbedtSPCC_CODIGO_COFINS_VENDA.SetFocus;
      raise Exception.Create('Plano de Contas informado não existe.');
    end;
    if (vTabelaPlano.PCC_Status = 'I') then
    begin
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_COFINS_VENDA.Clear;
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_COFINS_VENDA.Clear;
      dbedtSPCC_CODIGO_COFINS_VENDA.SetFocus;
      raise Exception.Create('Plano de Contas INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.CarregarDadosPlanoPisVenda;
var
  vTabelaPlano : TPlanoContasContabil;
begin
  dbedtSPCC_CTA_PIS_VENDA.Clear;
  edtDescricaoPlanoPisVenda.Clear;
  if (dbedtSPCC_CODIGO_PIS_VENDA.Text = EmptyStr) then
    Exit;
  vTabelaPlano := UClassSpedPisCofinsPlanoContas.RetornaDadosTabelaPlanoContas(DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_PIS_VENDA.AsInteger);
  if (vTabelaPlano.PCC_Id <> 0)then
  begin
    dbedtSPCC_CTA_PIS_VENDA.Text := vTabelaPlano.PCC_Cod_Cta;
    edtDescricaoPlanoPisVenda.Text   := vTabelaPlano.PCC_Nome_Cta;
  end
  else
  begin
    dbedtSPCC_CTA_PIS_VENDA.Clear;
    edtDescricaoPlanoPisVenda.Clear;
  end;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTabelaPlano.PCC_Id = 0) then
    begin
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_PIS_VENDA.Clear;
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_PIS_VENDA.Clear;
      dbedtSPCC_CODIGO_PIS_VENDA.SetFocus;
      raise Exception.Create('Plano de Contas informado não existe.');
    end;
    if (vTabelaPlano.PCC_Status = 'I') then
    begin
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_PIS_VENDA.Clear;
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_PIS_VENDA.Clear;
      dbedtSPCC_CODIGO_PIS_VENDA.SetFocus;
      raise Exception.Create('Plano de Contas INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.CarregarDadosPlanoNFeRecebida;
var
  vTabelaPlano : TPlanoContasContabil;
begin
  dbedtSPCC_CTA_NFE_RECEBIDA.Clear;
  edtDescricaoPlanoNFeRecebida.Clear;
  if (dbedtSPCC_CODIGO_NFE_RECEBIDA.Text = EmptyStr) then
    Exit;
  vTabelaPlano := UClassSpedPisCofinsPlanoContas.RetornaDadosTabelaPlanoContas(DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_NFE_RECEBIDA.AsInteger);
  if (vTabelaPlano.PCC_Id <> 0)then
  begin
    dbedtSPCC_CTA_NFE_RECEBIDA.Text := vTabelaPlano.PCC_Cod_Cta;
    edtDescricaoPlanoNFeRecebida.Text   := vTabelaPlano.PCC_Nome_Cta;
  end
  else
  begin
    dbedtSPCC_CODIGO_NFE_RECEBIDA.Clear;
    edtDescricaoPlanoNFeRecebida.Clear;
  end;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTabelaPlano.PCC_Id = 0) then
    begin
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_NFE_RECEBIDA.Clear;
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_RECEBIDA.Clear;
      dbedtSPCC_CODIGO_NFE_RECEBIDA.SetFocus;
      raise Exception.Create('Plano de Contas informado não existe.');
    end;
    if (vTabelaPlano.PCC_Status = 'I') then
    begin
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_NFE_RECEBIDA.Clear;
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_RECEBIDA.Clear;
      dbedtSPCC_CODIGO_NFE_RECEBIDA.SetFocus;
      raise Exception.Create('Plano de Contas INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.CarregarDadosPlanoNFeEmitida;
var
  vTabelaPlano : TPlanoContasContabil;
begin
  dbedtSPCC_CTA_NFE_EMITIDA.Clear;
  edtDescricaoPlanoNFEmitida.Clear;
  if (dbedtSPCC_CODIGO_NFE_EMITIDA.Text = EmptyStr) then
    Exit;
  vTabelaPlano := UClassSpedPisCofinsPlanoContas.RetornaDadosTabelaPlanoContas(DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_NFE_EMITIDA.AsInteger);
  if (vTabelaPlano.PCC_Id <> 0)then
  begin
    dbedtSPCC_CTA_NFE_EMITIDA.Text := vTabelaPlano.PCC_Cod_Cta;
    edtDescricaoPlanoNFEmitida.Text    := vTabelaPlano.PCC_Nome_Cta;
  end
  else
  begin
    dbedtSPCC_CTA_NFE_EMITIDA.Clear;
    edtDescricaoPlanoNFeRecebida.Clear;
  end;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTabelaPlano.PCC_Id = 0) then
    begin
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_NFE_EMITIDA.Clear;
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_EMITIDA.Clear;
      dbedtSPCC_CODIGO_PIS_VENDA.SetFocus;
      raise Exception.Create('Plano de Contas informado não existe.');
    end;
    if (vTabelaPlano.PCC_Status = 'I') then
    begin
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_NFE_EMITIDA.Clear;
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_EMITIDA.Clear;
      dbedtSPCC_CODIGO_PIS_VENDA.SetFocus;
      raise Exception.Create('Plano de Contas INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.dbedtSPCC_CODIGO_COFINS_VENDAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassSpedPisCofinsPlanoContas.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas Contábil';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_COFINS_VENDA.AsInteger := DMSpedPisCofinsPlanoContas.fdqryPESQUISA_PLANO_CONTASSPCP_ID.AsInteger;
        DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_COFINS_VENDA.AsString := DMSpedPisCofinsPlanoContas.fdqryPESQUISA_PLANO_CONTASSPCP_COD_CTA.AsString;
        CarregarDadosPlanoCofinsVenda;
        dbedtSPCC_CODIGO_COFINS_VENDA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassSpedPisCofinsPlanoContas.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.dbedtSPCC_CODIGO_COFINS_VENDAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoCofinsVenda;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.dbedtSPCC_CODIGO_PIS_VENDAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassSpedPisCofinsPlanoContas.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas Contábil';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_PIS_VENDA.AsInteger := DMSpedPisCofinsPlanoContas.fdqryPESQUISA_PLANO_CONTASSPCP_ID.AsInteger;
        DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_PIS_VENDA.AsString := DMSpedPisCofinsPlanoContas.fdqryPESQUISA_PLANO_CONTASSPCP_COD_CTA.AsString;
        CarregarDadosPlanoPisVenda;
        dbedtSPCC_CODIGO_PIS_VENDA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassSpedPisCofinsPlanoContas.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.dbedtSPCC_CODIGO_PIS_VENDAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoPisVenda;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.dbedtSPCC_CODIGO_NFE_RECEBIDAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassSpedPisCofinsPlanoContas.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas Contábil';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_NFE_RECEBIDA.AsInteger := DMSpedPisCofinsPlanoContas.fdqryPESQUISA_PLANO_CONTASSPCP_ID.AsInteger;
        DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_RECEBIDA.AsString := DMSpedPisCofinsPlanoContas.fdqryPESQUISA_PLANO_CONTASSPCP_COD_CTA.AsString;
        CarregarDadosPlanoNFeRecebida;
        dbedtSPCC_CODIGO_NFE_RECEBIDA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassSpedPisCofinsPlanoContas.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.dbedtSPCC_CODIGO_NFE_RECEBIDAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoNFeRecebida;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.dbedtSPCC_CODIGO_NFE_EMITIDAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassSpedPisCofinsPlanoContas.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas Contábil';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CODIGO_NFE_EMITIDA.AsInteger := DMSpedPisCofinsPlanoContas.fdqryPESQUISA_PLANO_CONTASSPCP_ID.AsInteger;
        DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_EMITIDA.AsString := DMSpedPisCofinsPlanoContas.fdqryPESQUISA_PLANO_CONTASSPCP_COD_CTA.AsString;
        CarregarDadosPlanoNFeEmitida;
        dbedtSPCC_CODIGO_NFE_EMITIDA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassSpedPisCofinsPlanoContas.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.dbedtSPCC_CODIGO_NFE_EMITIDAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoNFeEmitida;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedPisCofins.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassSpedPisCofins.IniciarCadastroConfig(Acao);
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.
