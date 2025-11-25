unit URelCotacaoGanhadores;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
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
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit;

type
  TfrmRelCotacaoGanhadores = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpProduto: TGroupBox;
    edtFornecedor: TJvComboEdit;
    edtNomeFornecedor: TcxTextEdit;
    procedure edtFornecedorButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtFornecedorExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosFornecedor();
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  frmRelCotacaoGanhadores: TfrmRelCotacaoGanhadores;
  vCotacao, vFornecedor, vFiltro: string;

implementation

uses
  UntPesquisar, UClassGlobal, UClassCotacao, UClassFornecedor, UDMCotacao, UDMFornecedor;

{$R *.dfm}

procedure TfrmRelCotacaoGanhadores.edtFornecedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtFornecedor.Text := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsString;
        CarregarDadosFornecedor;
      end
      else
        edtFornecedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelCotacaoGanhadores.edtFornecedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelCotacaoGanhadores.FormShow(Sender: TObject);
begin
  inherited;
  edtFornecedor.SetFocus;
  tsConfRDPrint.TabVisible := False;
end;

procedure TfrmRelCotacaoGanhadores.GerarRelatorio;
begin
  try
    DMCotacao.frxREL_GANHADORES.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMCotacao.frxREL_GANHADORES.variables['vNomeEmpresa']     := TGlobal.GetInstance.EmpFantasia + sLineBreak +
                                                                 TGlobal.GetInstance.EmpEndereco + sLineBreak +
                                                                 TGlobal.GetInstance.CidNome +
                                                                 ' - ' +
                                                                 TGlobal.GetInstance.EstSigla +                                                                           '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                 ' - ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
    DMCotacao.frxREL_GANHADORES.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;

end;

procedure TfrmRelCotacaoGanhadores.PreencherFiltros;
begin
  vFornecedor := EmptyStr;

  if (edtFornecedor.Text <> EmptyStr) then
    vFornecedor := edtFornecedor.Text;

  vFiltro := 'COTAÇÃO: ' + FormatFloat('000000', DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsInteger) +
             '   ' +
             'DATA COTACAO: ' + FormatDateTime('DD/MM/YYYY', DMCotacao.fdqryLISTA_COTACAOCOT_DT_ABERTURA.AsDateTime);
end;

procedure TfrmRelCotacaoGanhadores.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      UClassCotacao.AbrirQueryRelCotacaoGanhador(DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsInteger,
                                                 vFornecedor);
      GerarRelatorio;
    finally
      DMCotacao.fdqryREL_GANHADORES.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelCotacaoGanhadores.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  edtNomeFornecedor.Clear;
  if (edtFornecedor.Text = EmptyStr) then
    Exit;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(edtFornecedor.Text));
  try
    edtNomeFornecedor.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      edtNomeFornecedor.Clear;
      edtFornecedor.Clear;
      edtFornecedor.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

end.
