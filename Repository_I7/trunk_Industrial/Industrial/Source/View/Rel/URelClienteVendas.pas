unit URelClienteVendas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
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
  cxGroupBox, cxRadioGroup, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits;

type
  TFrmRelClienteVenda = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpEspecial: TGroupBox;
    cbbEspecial: TJvComboBox;
    pnl2: TPanel;
    grpOrdem: TGroupBox;
    cbbOrdem: TJvComboBox;
    grpVendedor: TGroupBox;
    edtNomeVendedor: TEdit;
    edtCodigoVendedor: TJvComboEdit;
    pnl3: TPanel;
    grpUltimaCompra: TGroupBox;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    edtTempo: TJvCalcEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure cbbCidadeExit(Sender: TObject);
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
  FrmRelClienteVenda: TFrmRelClienteVenda;
  Linha, vVendedor, vCidade, vTempo: Integer;
  vSituacao, vStatus, vEspecial, vOrdem, vDescFiltro: string;

implementation

{$R *.dfm}

uses UClassCliente, UDMCliente, UClassGlobal, UDMBase, UntPesquisar,
  UClassVendedor, UDMVendedor, UClassCidade, UDMCidade;

procedure TFrmRelClienteVenda.AbrirQueryRelatorio(pSituacao: string);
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

procedure TFrmRelClienteVenda.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  // Preencher filtros
  PreencherFiltros;
  UClassCliente.FiltrarQueryRelatorio(vStatus, vEspecial, vOrdem, vTempo, vVendedor, vCidade);
  try
    // Abrir Relatorio
    GerarRelatorio;
  finally
    UClassCliente.FecharQueryRelatorio;
  end;
end;

procedure TFrmRelClienteVenda.CarregarDadosCidade;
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

procedure TFrmRelClienteVenda.CarregarDadosVendedor;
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

procedure TFrmRelClienteVenda.cbbCidadeExit(Sender: TObject);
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

procedure TFrmRelClienteVenda.edtCodigoVendedorButtonClick(Sender: TObject);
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

procedure TFrmRelClienteVenda.edtCodigoVendedorExit(Sender: TObject);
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

procedure TFrmRelClienteVenda.FecharQueryRelatorio;
begin
  DMCliente.fdqryRel_Cliente.Close;
  if (DMBase.fdtrnsBase.Active) then
    DMBase.fdtrnsBase.Commit;
end;

procedure TFrmRelClienteVenda.FormShow(Sender: TObject);
begin
  inherited;
  vSituacao := EmptyStr;
  tsConfRDPrint.TabVisible := False;
  UClassCidade.AbrirQueryLista;
end;

procedure TFrmRelClienteVenda.GerarRelatorio;
begin
  try
   DMCliente.frxrprtCliente.variables['vTituloRelatorio'] := QuotedStr('Relatório Limite Crédito');
   DMCliente.frxrprtCliente.variables['vDescFiltros']     := QuotedStr(vDescFiltro);
   DMCliente.frxrprtCliente.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
   DMCliente.frxrprtCliente.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
   DMCliente.frxrprtCliente.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                             '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                             '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
   DMCliente.frxrprtCliente.variables['vTempoCompra']     := QuotedStr(IntToStr(vTempo));
   DMCliente.frxrprtCliente.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmRelClienteVenda.PreencherFiltros;
begin

  vCidade     := 0;
  vVendedor   := 0;
  vTempo      := 0;
  vStatus     := EmptyStr;
  vEspecial   := EmptyStr;
  vOrdem      := EmptyStr;
  vDescFiltro := EmptyStr;

  case cbbStatus.ItemIndex of
    1 : begin vStatus := 'A'; end;
    2 : begin vStatus := 'I'; end;
  end;

  case cbbEspecial.ItemIndex of
    1 : begin vEspecial := 'S'; end;
    2 : begin vEspecial := 'N'; end;
  end;

  case cbbOrdem.ItemIndex of
    0 : begin vOrdem := 'A'; end;
    1 : begin vOrdem := 'L'; end;
  end;

  if (edtCodigoVendedor.Text <> EmptyStr) then
    vVendedor := StrToInt(edtCodigoVendedor.Text)
  else
    vVendedor := 0;

  if (cbbCidade.Text <> EmptyStr) then
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger
  else
    vCidade := 0;

  if (edtTempo.Text <> EmptyStr) then
    vTempo := StrToInt(edtTempo.Text)
  else
    vTempo := 0;

  vDescFiltro := 'Status: ' + cbbStatus.Text;
  vDescFiltro := vDescFiltro + ' \ Especial: ' + cbbEspecial.Text;

  if (edtTempo.Text <> EmptyStr) then
    vDescFiltro := vDescFiltro + ' \ Dias Sem Comprar: ' + edtTempo.Text;

  if (cbbCidade.Text <> EmptyStr) then
    vDescFiltro := vDescFiltro + ' \ Cidade: ' + cbbCidade.Text;

  if (edtNomeVendedor.Text <> EmptyStr) then
    vDescFiltro := vDescFiltro + ' \ Vendedor: ' + edtCodigoVendedor.Text + ' - ' + edtNomeVendedor.Text;

end;

end.
