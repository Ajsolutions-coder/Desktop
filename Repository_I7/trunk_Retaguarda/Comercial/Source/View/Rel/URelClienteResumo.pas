unit URelClienteResumo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao,  cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, JvExStdCtrls,
  JvCombobox, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet, frxExportPDF,
  cxGroupBox, cxRadioGroup, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, System.StrUtils,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelClienteResumo = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnl2: TPanel;
    grpUltimaCompra: TGroupBox;
    edtTempo: TJvCalcEdit;
    pnl3: TPanel;
    grp1: TGroupBox;
    edtNomeVendedor: TEdit;
    edtCodigoVendedor: TJvComboEdit;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    grpEndereco: TGroupBox;
    chkEndereco: TCheckBox;
    grpFiltrar: TGroupBox;
    cbbfiltrar: TJvComboBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure cbbCidadeExit(Sender: TObject);
    procedure rbPedidosKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rbOSKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure AbrirQueryRelatorio(pSituacao: string);
    procedure FecharQueryRelatorio();
    procedure GerarRelatorio();
    procedure CarregarDadosVendedor;
    procedure CarregarDadosCidade;
  public
    { Public declarations }
  end;

var
  frmRelClienteResumo: TfrmRelClienteResumo;
  Linha, vVendedor, vCidade, vTempo: Integer;
  vSituacao, vStatus, vEspecial, vOrdem, vFiltrar, vDescFiltro: string;

implementation

{$R *.dfm}

uses UClassCliente, UDMCliente, UClassGlobal, UDMBase, UntPesquisar,
  UClassVendedor, UDMVendedor, UClassCidade, UDMCidade;

procedure TfrmRelClienteResumo.AbrirQueryRelatorio(pSituacao: string);
begin

  DMCliente.fdqryRel_Cliente.Filtered := False;
  DMCliente.fdqryRel_Cliente.Close;
  DMCliente.fdqryRel_Cliente.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryRel_Cliente.Open();

  if (pSituacao <> EmptyStr) then
  begin
    DMCliente.fdqryRel_Cliente.Filter := ('(cli_status = ' + QuotedStr(pSituacao) + ')');
    DMCliente.fdqryRel_Cliente.Filtered := True;
  end;
end;

procedure TfrmRelClienteResumo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  // Preencher filtros
  PreencherFiltros;
  UClassCliente.FiltrarQueryRelatorio(vStatus, vEspecial, vOrdem, vFiltrar, vTempo, vVendedor, vCidade);
  try
    // Abrir Relatorio
    GerarRelatorio;
  finally
    UClassCliente.FecharQueryRelatorio;
  end;
end;

procedure TfrmRelClienteResumo.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  vCidade := TCidade.Create;
  try
    if (cbbCidade.Text = EmptyStr) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger, EmptyStr);
  finally
    vCidade.Free;
  end;
end;

procedure TfrmRelClienteResumo.CarregarDadosVendedor;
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

procedure TfrmRelClienteResumo.cbbCidadeExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClienteResumo.edtCodigoVendedorButtonClick(Sender: TObject);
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

procedure TfrmRelClienteResumo.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmRelClienteResumo.FecharQueryRelatorio;
begin
  DMCliente.fdqryRel_Cliente.Close;
  if (DMBase.fdtrnsBase.Active) then
    DMBase.fdtrnsBase.Commit;
end;

procedure TfrmRelClienteResumo.FormShow(Sender: TObject);
begin
  inherited;
  vSituacao := EmptyStr;
  tsConfRDPrint.TabVisible := False;
  UClassCidade.AbrirQueryLista;
  cbbStatus.SetFocus;
end;

procedure TfrmRelClienteResumo.GerarRelatorio;
begin
  try
   DMCliente.frxrprtCliente.variables['vTituloRelatorio'] := QuotedStr('Listagem Resumo de Cliente');
   DMCliente.frxrprtCliente.variables['vDescFiltros']     := QuotedStr(vDescFiltro);
   DMCliente.frxrprtCliente.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
   DMCliente.frxrprtCliente.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
   DMCliente.frxrprtCliente.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                             '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                             '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
   DMCliente.frxrprtCliente.variables['vTempoCompra']     := QuotedStr(IntToStr(vTempo));
   DMCliente.frxrprtCliente.variables['vImpEndereco']     := QuotedStr(ifthen(chkEndereco.Checked = True, 'S', 'N'));
   DMCliente.frxrprtCliente.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelClienteResumo.PreencherFiltros;
begin

  vCidade     := 0;
  vVendedor   := 0;
  vTempo      := 0;
  vStatus     := EmptyStr;
  vEspecial   := EmptyStr;
  vOrdem      := EmptyStr;
  vFiltrar    := EmptyStr;
  vDescFiltro := EmptyStr;

  case cbbStatus.ItemIndex of
    1 : begin vStatus := 'A'; end;
    2 : begin vStatus := 'I'; end;
  end;

  case cbbfiltrar.ItemIndex of
    0 : begin vFiltrar := 'P'; end; //Pedidos
    1 : begin vFiltrar := 'O'; end; //Ordem de serviço
    2 : begin vFiltrar := 'V'; end; //Orçamento
  end;

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := StrToInt(edtCodigoVendedor.Text);
    vDescFiltro := vDescFiltro + ' \ Vendedor: ' + edtCodigoVendedor.Text + ' - ' + edtNomeVendedor.Text;
  end;

  if (cbbCidade.Text <> EmptyStr) then
  begin
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
    vDescFiltro := vDescFiltro + ' \ Cidade: ' + cbbCidade.Text;
  end;

  if (edtTempo.Text <> EmptyStr) then
  begin
    vTempo := StrToInt(edtTempo.Text);
    vDescFiltro := vDescFiltro + ' \ Tempo: ' + edtTempo.Text;
  end;
end;

procedure TfrmRelClienteResumo.rbOSKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
    key := VK_TAB;
end;

procedure TfrmRelClienteResumo.rbPedidosKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
    key := VK_TAB;
end;

end.
