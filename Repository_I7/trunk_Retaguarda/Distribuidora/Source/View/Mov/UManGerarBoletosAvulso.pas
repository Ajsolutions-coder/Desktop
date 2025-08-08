unit UManGerarBoletosAvulso;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, Vcl.Menus, cxButtons,
  Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, UClassGlobal, cxContainer, cxTextEdit, JvExStdCtrls, JvCombobox,
  System.DateUtils, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations;

type
  TFrmManGerarBoletosAvulso = class(TFrmManPadrao)
    pnlRecebimento: TPanel;
    pnlGrid: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRECEBIMENTOS: TcxGridDBTableView;
    cxgrdbtblvwRECEBIMENTOSREC_SEQ: TcxGridDBColumn;
    cxgrdbtblvwRECEBIMENTOSREC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbtblvwRECEBIMENTOSREC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbtblvwRECEBIMENTOSREC_VALOR: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnlGerar: TPanel;
    btnParcelar: TcxButton;
    grpQtde: TGroupBox;
    edtParcelas: TJvCalcEdit;
    grpVencimento: TGroupBox;
    edtVencimento: TJvCalcEdit;
    grpValor: TGroupBox;
    edtValor: TJvCalcEdit;
    pnlCliente: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpMes: TGroupBox;
    cbbMes: TJvComboBox;
    edtAno: TJvCalcEdit;
    grpRepresentada: TGroupBox;
    edtCodigoRepresentada: TJvComboEdit;
    edtNomeRepresentada: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnParcelarClick(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoRepresentadaButtonClick(Sender: TObject);
    procedure edtCodigoRepresentadaExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCliente;
    procedure CarregarDadosRepresentada;
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManGerarBoletosAvulso: TFrmManGerarBoletosAvulso;
  vIdCobranca: Integer;

implementation

uses
  UDMRecebimento, UClassRecebimento, UDMCliente, UntPesquisar, UClassCliente, UDMBoleto, UManConfigBoletoPadrao, UDMRepresentada, UClassRepresentada;

{$R *.dfm}

procedure TFrmManGerarBoletosAvulso.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManGerarBoletosAvulso.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Deseja gravar os dados gerados?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;

  ModalResult := mrOk;
  UClassRecebimento.GerarFinanceiroBoletoAvulso(vIdCobranca);
  UClassRecebimento.EmitirBoletoAvulso(vIdCobranca);
end;

procedure TFrmManGerarBoletosAvulso.btnParcelarClick(Sender: TObject);
begin
  inherited;
  try
    if not(edtValor.Value > 0) then
    begin
      edtValor.SetFocus;
      raise Exception.Create('Valor informado deve ser maior que zero.');
    end;

    if not(ValidarCampos(mensagem, 'GRAVAR')) then
      raise Exception.Create(mensagem);


    UClassRecebimento.GerarParcelaBoletoAvulso(StrToIntDef(edtCodigoCliente.Text, 0),
                                               StrToIntDef(edtParcelas.Text, 0),
                                               StrToIntDef(edtVencimento.Text, 0),
                                               cbbMes.ItemIndex,
                                               StrToInt(FormatFloat('####', edtAno.Value)),
                                               vIdCobranca,
                                               edtValor.Value,
                                               StrToIntDef(edtCodigoRepresentada.Text, 0));

    btnConfirmar.Enabled := True;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGerarBoletosAvulso.CarregarDadosCliente;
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
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodigoCliente.Clear;
      edtNomeCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;

    edtVencimento.Value := vCliente.CliVctoBoleto;
    edtValor.Value := vCliente.CliValorMensalidade;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManGerarBoletosAvulso.CarregarDadosRepresentada;
var
  vRepresentada: TRepresentada;
begin
  if (edtCodigoRepresentada.Text = EmptyStr) then
  begin
    edtNomeRepresentada.Clear;
    Exit;
  end;
  vRepresentada := UClassRepresentada.RetornarDadosRepresentada(StrToInt(edtCodigoRepresentada.Text));
  try
    edtNomeRepresentada.Text := vRepresentada.RepRSocialNome;
    if (vRepresentada.RepId = 0) then
    begin
      edtCodigoRepresentada.Clear;
      edtNomeRepresentada.Clear;
      edtCodigoRepresentada.SetFocus;
      raise Exception.Create('Representada informado não existe.');
    end;
  finally
    FreeAndNil(vRepresentada);
  end;
end;

procedure TFrmManGerarBoletosAvulso.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 900, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
        CarregarDadosCliente;
        edtCodigoCliente.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGerarBoletosAvulso.edtCodigoClienteExit(Sender: TObject);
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

procedure TFrmManGerarBoletosAvulso.edtCodigoRepresentadaButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassRepresentada.RetornarQueryPesquisa, 900, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoRepresentada.Text := DMRepresentada.fdqryPESQUISA_REPRESENTADAREP_ID.AsString;
        CarregarDadosRepresentada;
        edtCodigoRepresentada.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassRepresentada.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGerarBoletosAvulso.edtCodigoRepresentadaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRepresentada;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManGerarBoletosAvulso.FormShow(Sender: TObject);
var
  vAno, vMes: Integer;
begin
  inherited;
  vAno := YearOf(getDate);
  vMes := MonthOf(getDate) + 1;

  if (vMes > 12) then
  begin
    vAno := vAno + 1;
    vMes := 1;
  end;

  cbbMes.ItemIndex := vMes - 1;
  edtAno.Value := vAno;

  vIdCobranca := TGlobal.GetInstance.proximoID('TB_BORDERO_COBRANCA');

  edtCodigoCliente.SetFocus;

  btnConfirmar.Enabled := False;
end;

function TFrmManGerarBoletosAvulso.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MÊS', cbbMes.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cbbMes.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ANO', edtAno.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtAno.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', edtCodigoCliente.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtCodigoCliente.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'REPRESENTADA', edtCodigoRepresentada.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtCodigoRepresentada.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'QTDE BOLETOS', edtParcelas.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtParcelas.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DIA VCTO', edtVencimento.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtVencimento.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
