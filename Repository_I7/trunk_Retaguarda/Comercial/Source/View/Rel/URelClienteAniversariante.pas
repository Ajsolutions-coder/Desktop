unit URelClienteAniversariante;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, RDprint, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask,
  JvToolEdit, JvBaseEdits;

type
  TfrmRelClienteAniversariante = class(TFrmRelPadrao)
    pnl2: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpCliente: TGroupBox;
    chkJan: TCheckBox;
    chkFev: TCheckBox;
    chkMar: TCheckBox;
    chkAbr: TCheckBox;
    chkMai: TCheckBox;
    chkJun: TCheckBox;
    chkJul: TCheckBox;
    chkAgo: TCheckBox;
    chkSet: TCheckBox;
    chkOut: TCheckBox;
    chkNov: TCheckBox;
    chkDez: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;

  public
    { Public declarations }
  end;

var
  frmRelClienteAniversariante: TfrmRelClienteAniversariante;
  vStatus, vMes, vFiltro: string;

implementation

uses
  UClassGlobal, UDMCliente, UClassCliente;

{$R *.dfm}

procedure TfrmRelClienteAniversariante.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
        UClassCliente.AbrirQueryRelAniversario(vStatus, vMes);
      GerarRelatorio;
      //ImprimirRelatorio;
    finally
      DMCliente.fdqryREL_CLIENTE_NIVER.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClienteAniversariante.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  cbbStatus.SetFocus;
end;

procedure TfrmRelClienteAniversariante.GerarRelatorio;
begin
  try
    DMCliente.frxREL_CLIENTE_NIVER.variables['vTituloRelatorio'] := QuotedStr('Listagem Aniversário Clientes');
    DMCliente.frxREL_CLIENTE_NIVER.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMCliente.frxREL_CLIENTE_NIVER.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMCliente.frxREL_CLIENTE_NIVER.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelClienteAniversariante.PreencherFiltros;
begin
  vStatus := EmptyStr;
  vMes    := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vStatus := '';
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  vFiltro := 'STATUS: ' + cbbStatus.Text;

  if (chkJan.Checked = True) then
  begin
    vMes := ' and (extract(MONTH from tb_cliente.cli_dt_nascimento) = ''1'') ';
    vFiltro := vFiltro + ' \ JANEIRO';
  end;

  if (chkFev.Checked = True) then
  begin
    if (vMes <> EmptyStr) then
      vMes := vMes + 'or '
    else
      vMes := vMes + 'and ';

    vMes := vMes + '(extract(MONTH from tb_cliente.cli_dt_nascimento) = ''2'') ';
    vFiltro := vFiltro + ' \ FEVEREIRO';
  end;

  if (chkMar.Checked = True) then
  begin
    if (vMes <> EmptyStr) then
      vMes := vMes + 'or '
    else
      vMes := vMes + 'and ';

    vMes := vMes + '(extract(MONTH from tb_cliente.cli_dt_nascimento) = ''3'') ';
    vFiltro := vFiltro + ' \ MARCO';
  end;

  if (chkAbr.Checked = True) then
  begin
    if (vMes <> EmptyStr) then
      vMes := vMes + 'or '
    else
      vMes := vMes + 'and ';

    vMes := vMes + '(extract(MONTH from tb_cliente.cli_dt_nascimento) = ''4'') ';
    vFiltro := vFiltro + ' \ ABRIL';
  end;

  if (chkMai.Checked = True) then
  begin
    if (vMes <> EmptyStr) then
      vMes := vMes + 'or '
    else
      vMes := vMes + 'and ';

    vMes := vMes + '(extract(MONTH from tb_cliente.cli_dt_nascimento) = ''5'') ';
    vFiltro := vFiltro + ' \ MAIO';
  end;

  if (chkJun.Checked = True) then
  begin
    if (vMes <> EmptyStr) then
      vMes := vMes + 'or '
    else
      vMes := vMes + 'and ';

    vMes := vMes + '(extract(MONTH from tb_cliente.cli_dt_nascimento) = ''6'') ';
    vFiltro := vFiltro + ' \ JUNHO';
  end;

  if (chkJul.Checked = True) then
  begin
    if (vMes <> EmptyStr) then
      vMes := vMes + 'or '
    else
      vMes := vMes + 'and ';

    vMes := vMes + '(extract(MONTH from tb_cliente.cli_dt_nascimento) = ''7'') ';
    vFiltro := vFiltro + ' \ JULHO';
  end;

  if (chkAgo.Checked = True) then
  begin
    if (vMes <> EmptyStr) then
      vMes := vMes + 'or '
    else
      vMes := vMes + 'and ';

    vMes := vMes + '(extract(MONTH from tb_cliente.cli_dt_nascimento) = ''8'') ';
    vFiltro := vFiltro + ' \ AGOSTO';
  end;

  if (chkSet.Checked = True) then
  begin
    if (vMes <> EmptyStr) then
      vMes := vMes + 'or '
    else
      vMes := vMes + 'and ';

    vMes := vMes + '(extract(MONTH from tb_cliente.cli_dt_nascimento) = ''9'') ';
    vFiltro := vFiltro + ' \ SETEMBRO';
  end;

  if (chkOut.Checked = True) then
  begin
    if (vMes <> EmptyStr) then
      vMes := vMes + 'or '
    else
      vMes := vMes + 'and ';

    vMes := vMes + '(extract(MONTH from tb_cliente.cli_dt_nascimento) = ''10'') ';
    vFiltro := vFiltro + ' \ OUTUBRO';
  end;

  if (chkNov.Checked = True) then
  begin
    if (vMes <> EmptyStr) then
      vMes := vMes + 'or '
    else
      vMes := vMes + 'and ';

    vMes := vMes + '(extract(MONTH from tb_cliente.cli_dt_nascimento) = ''11'') ';
    vFiltro := vFiltro + ' \ NOVEMBRO';
  end;

  if (chkDez.Checked = True) then
  begin
    if (vMes <> EmptyStr) then
      vMes := vMes + 'or '
    else
      vMes := vMes + 'and ';

    vMes := vMes + '(extract(MONTH from tb_cliente.cli_dt_nascimento) = ''12'') ';
    vFiltro := vFiltro + ' \ DEZEMBRO';
  end;
end;

end.
