unit UManTabelaPrecoApto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxDBEdit, Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls;

type
  TfrmManTabelaPrecoApto = class(TFrmManPadrao)
    Label1: TLabel;
    dbedtTPA_ID: TcxDBTextEdit;
    dbedtTPA_DESCRICAO: TcxDBTextEdit;
    Label2: TLabel;
    dbedtTPA_QTDE_HOSPEDES: TJvDBCalcEdit;
    lbl6: TLabel;
    dbedtTPA_VALOR: TJvDBCalcEdit;
    Label3: TLabel;
    lbl4: TLabel;
    btnIncluirTipo: TSpeedButton;
    btnExcluirTipo: TSpeedButton;
    lbl5: TLabel;
    dbedtTPA_TIPO_AP: TJvDBComboEdit;
    edtDescricaoTipo: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtTPA_TIPO_APButtonClick(Sender: TObject);
    procedure dbedtTPA_TIPO_APKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtTPA_TIPO_APExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarTabelaTipoApto();
  public
    { Public declarations }
  end;

var
  frmManTabelaPrecoApto: TfrmManTabelaPrecoApto;

implementation

uses
  UDMApto, UDMTabelaPrecoApto, UClassGlobal, UClassTabelaPrecoApto, UntPesquisar, UClassTipoApto, UDMTipoApto;

{$R *.dfm}

{ TfrmManTabelaPrecoApto }

procedure TfrmManTabelaPrecoApto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão') + ' da Tabela de Preço do Apartamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassTabelaPrecoApto.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPrecoApto.fdqryTB_TABELA_APTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTabelaPrecoApto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Tabela de Preço do Apartamento', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassTabelaPrecoApto.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPrecoApto.fdqryTB_TABELA_APTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTabelaPrecoApto.CarregarTabelaTipoApto;
var
  vTipoApto: TTipoApto;
begin
  edtDescricaoTipo.Clear;
  if (dbedtTPA_TIPO_AP.Text = EmptyStr) then
    Exit;
  vTipoApto := UClassTipoApto.RetornaDadosTipoApto(DMTabelaPrecoApto.fdqryTB_TABELA_APTOTPA_TIPO_AP.AsInteger);
  if (vTipoApto.PTipoId <> 0)then
  begin
    edtDescricaoTipo.Text := vTipoApto.PTipoDesc;
  end;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTipoApto.PTipoId = 0) then
    begin
      DMTabelaPrecoApto.fdqryTB_TABELA_APTOTPA_TIPO_AP.Clear;
      dbedtTPA_TIPO_AP.SetFocus;
      raise Exception.Create('Tipo Apartamento informado não existe.');
    end;
  end;
end;

procedure TfrmManTabelaPrecoApto.dbedtTPA_TIPO_APButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTipoApto.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tipo Apartamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMTabelaPrecoApto.fdqryTB_TABELA_APTOTPA_TIPO_AP.AsInteger := DMTipoApto.fdqryPESQUISA_TIPO_APTOTAP_ID.AsInteger;
        CarregarTabelaTipoApto;
        dbedtTPA_TIPO_AP.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassTipoApto.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTabelaPrecoApto.dbedtTPA_TIPO_APExit(Sender: TObject);
begin
  inherited;
  try
    CarregarTabelaTipoApto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTabelaPrecoApto.dbedtTPA_TIPO_APKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtTPA_TIPO_AP.text = EmptyStr) then
    dbedtTPA_TIPO_APButtonClick(self);
end;

procedure TfrmManTabelaPrecoApto.FormShow(Sender: TObject);
begin
  inherited;
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_TABELA_APTO', 'tpa_empresa');

    UClassTabelaPrecoApto.IniciarCadastro(Acao, ParametroAbertura);

    CarregarTabelaTipoApto;

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtTPA_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPrecoApto.fdqryTB_TABELA_APTO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManTabelaPrecoApto.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'QTDE HOSPEDE(S)', dbedtTPA_QTDE_HOSPEDES.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTPA_QTDE_HOSPEDES.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
