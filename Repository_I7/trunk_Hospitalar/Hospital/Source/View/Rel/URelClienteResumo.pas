unit URelClienteResumo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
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
  dxSkinOffice2013LightGray, cxCheckBox, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelClienteResumo = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnl3: TPanel;
    grp1: TGroupBox;
    edtGrupoCliente: TEdit;
    edtCodigoCliente: TJvComboEdit;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    pnl2: TPanel;
    cxrdgrpOpcao: TcxRadioGroup;
    cxrdgrpTipo: TcxRadioGroup;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbbCidadeExit(Sender: TObject);
    procedure rbPedidosKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rbOSKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);

    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure cxrdgrp1PropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure GerarRelatorio();
    procedure CarregarDadosCidade;
    procedure CarregarClienteGrupo;
  public
    { Public declarations }
  end;

var
  frmRelClienteResumo: TfrmRelClienteResumo;
  Linha, vGrupo, vCidade, vTempo, vTipo: Integer;
  vSituacao, vStatus, vEspecial, vOrdem, vFiltrar, vDescFiltro: string;

implementation

{$R *.dfm}

uses UClassCliente, UDMCliente, UClassGlobal, UDMBase, UntPesquisar,
  UDMVendedor, UClassCidade, UDMCidade;

procedure TfrmRelClienteResumo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  // Preencher filtros
  PreencherFiltros;
  UClassCliente.FiltrarQueryRelDados(vStatus, vGrupo, vCidade, vTipo);
  try
    // Abrir Relatorio
    if (DMCliente.fdqryRel_Cliente.RecordCount > 0) then
      GerarRelatorio
    else
      MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);
  finally
    DMCliente.fdqryRel_Cliente.Close;
  end;
end;

procedure TfrmRelClienteResumo.CarregarClienteGrupo;
var
  vClienteGrupo: TCliente;
begin
  edtGrupoCliente.Clear;
  if (edtCodigoCliente.Text = EmptyStr) then
    Exit;
  vClienteGrupo := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    if (vClienteGrupo.CliId = 0) then
    begin
      edtGrupoCliente.Clear;
      edtCodigoCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Empresa informada não existe.');
    end;
    edtGrupoCliente.Text := vClienteGrupo.CliRSocialNome;
  finally
    FreeAndNil(vClienteGrupo);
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

procedure TfrmRelClienteResumo.cxrdgrp1PropertiesChange(Sender: TObject);
begin
  inherited;
  if cxrdgrpOpcao.ItemIndex = 0 then
    cxrdgrpTipo.Enabled := False
  else
    cxrdgrpTipo.Enabled := True;
end;

procedure TfrmRelClienteResumo.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisaCliEmpresa, 900, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Empresa';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTE_EMPCLI_ID.AsString;
        CarregarClienteGrupo;
        edtCodigoCliente.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmRelClienteResumo.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarClienteGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClienteResumo.FormShow(Sender: TObject);
begin
  inherited;
  vSituacao := EmptyStr;
  tsConfRDPrint.TabVisible := False;
  UClassCidade.AbrirQueryLista;
  cbbStatus.SetFocus;
  cxrdgrpOpcao.ItemIndex := 0;
  cxrdgrp1PropertiesChange(Self);
end;

procedure TfrmRelClienteResumo.GerarRelatorio;
begin
  try
   DMCliente.frxrprtCliente.variables['vDescFiltros']     := QuotedStr(vDescFiltro);
   DMCliente.frxrprtCliente.FindObject('RelDadosClientes').Visible := (cxrdgrpOpcao.ItemIndex = 0);
   DMCliente.frxrprtCliente.FindObject('RelClienteResumido').Visible := (cxrdgrpOpcao.ItemIndex = 1);

   if (FileExists(ExtractFilePath(Application.ExeName) + '/imagens/logo_relatorio.png') and (DMCliente.frxrprtCliente.FindComponent('Picture1') <> nil)) then
   begin
     TfrxPictureView(DMCliente.frxrprtCliente.FindComponent('Picture1')).Picture.LoadFromFile(ExtractFilePath(Application.ExeName) + '/imagens/logo_relatorio.png');
     TfrxPictureView(DMCliente.frxrprtCliente.FindComponent('Picture2')).Picture.LoadFromFile(ExtractFilePath(Application.ExeName) + '/imagens/logo_relatorio.png');
   end;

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
  vGrupo      := 0;
  vTempo      := 0;
  vStatus     := EmptyStr;
  vEspecial   := EmptyStr;
  vOrdem      := EmptyStr;
  vFiltrar    := EmptyStr;
  vDescFiltro := EmptyStr;
  vTipo       := 0;

  case cbbStatus.ItemIndex of
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  case cbbStatus.ItemIndex of
    0 : vDescFiltro := 'Status: TODOS';
    1 : vDescFiltro := 'Status: ATIVOS';
    2 : vDescFiltro := 'Status: INATIVOS';
  end;

  case cxrdgrpOpcao.ItemIndex of
    0 : vTipo := 0;
    1 : vTipo := 1;
  end;

  if vTipo = 1 then
  begin
    case cxrdgrpTipo.ItemIndex of
      0 : vTipo := vTipo + 1;
      1 : vTipo := vTipo + 2;
    end;
  end;

  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vGrupo := StrToInt(edtCodigoCliente.Text);
    vDescFiltro := vDescFiltro + ' \ Empresa: ' + edtCodigoCliente.Text + ' - ' + edtGrupoCliente.Text;
  end;

  if (cbbCidade.Text <> EmptyStr) then
  begin
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
    vDescFiltro := vDescFiltro + ' \ Cidade: ' + cbbCidade.Text;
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
