unit URelSaldoContasDiario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, RDprint, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, JvBaseEdits, System.DateUtils, System.IniFiles,
  JvExStdCtrls, JvCombobox;

type
  TfrmRelSaldoContasDiario = class(TFrmRelPadrao)
    pnlPeriodo: TPanel;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnlDiversos: TPanel;
    grpSaldoInicial: TGroupBox;
    edtSaldoInicial: TJvCalcEdit;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
    procedure SalvarConfigRelatorio();
    procedure CarregarConfigRelatorio();

  public
    { Public declarations }
  end;

var
  frmRelSaldoContasDiario: TfrmRelSaldoContasDiario;
  vDataInicial, vDataFinal: TDate;
  vTitulo, vSistema: string;
  vSaldo_Inicial: Currency;

implementation

uses
  UClassMovimentoCaixa, UDMMovimentoCaixa, UClassGlobal;

{$R *.dfm}

procedure TfrmRelSaldoContasDiario.btnConfirmarClick(Sender: TObject);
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
      UClassMovimentoCaixa.AbrirQueryRelSaldoContasDiario(vDataInicial, vDataFinal, vSaldo_Inicial, vSistema);
      if (DMMovimentoCaixa.fdqryREL_MOV_CX_DIARIO.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      DMMovimentoCaixa.fdqryREL_MOV_CX_DIARIO.Close;;
    end;
    SalvarConfigRelatorio();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelSaldoContasDiario.FormShow(Sender: TObject);
begin
  inherited;
//  edtDataInicial.Date := StartOfTheMonth(getNow);
//  edtDataFinal.Date := EndOfTheMonth(getNow);

  CarregarConfigRelatorio();

  tsConfRDPrint.TabVisible := False;
  edtDataInicial.SetFocus;
end;

procedure TfrmRelSaldoContasDiario.GerarRelatorio;
begin
  try
    DMMovimentoCaixa.frxREL_SALDO_DIARIO.variables['vTituloRelatorio'] := QuotedStr('Relatório Fluxo de Caixa');
    DMMovimentoCaixa.frxREL_SALDO_DIARIO.variables['vDescFiltros']     := QuotedStr(vTitulo);
    DMMovimentoCaixa.frxREL_SALDO_DIARIO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMMovimentoCaixa.frxREL_SALDO_DIARIO.variables['vSaldoInicial']    := QuotedStr(FormatFloat('###,###,###,##0.00', vSaldo_Inicial));
    DMMovimentoCaixa.frxREL_SALDO_DIARIO.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelSaldoContasDiario.PreencherFiltros;
begin
  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
  vSaldo_Inicial := edtSaldoInicial.Value;
  vSistema     := EmptyStr;

  case cbbSistema.ItemIndex of
    0 : vSistema := 'T';
    1 : vSistema := 'S';
    2 : vSistema := 'N';
  end;

  vTitulo := ('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);

  case cbbSistema.ItemIndex of
    0 : vTitulo := vTitulo + ' / Sistema: TODOS';
    1 : vTitulo := vTitulo + ' / Sistema: SIM';
    2 : vTitulo := vTitulo + ' / Sistema: NAO';
  end;
end;

procedure TfrmRelSaldoContasDiario.SalvarConfigRelatorio;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfRel')) then
    CreateDir(caminhoPasta+ '\ConfRel');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfRel\RelSaldoContasDiario.ini';

  try
    Ini := TIniFile.Create(arquivo);

    Ini.WriteDate('CONF', 'DATA_INICIAL', edtDataInicial.Date);
    Ini.WriteDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
    Ini.WriteString('CONF', 'SALDO', edtSaldoInicial.Text);
  finally
    Ini.Free;
  end;
end;

procedure TfrmRelSaldoContasDiario.CarregarConfigRelatorio;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfRel\RelSaldoContasDiario.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    edtDataInicial.Date      := Ini.ReadDate('CONF', 'DATA_INICIAL', edtDataInicial.Date);
    edtDataFinal.Date        := Ini.ReadDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
    edtSaldoInicial.Text     := Ini.ReadString('CONF', 'SALDO', edtSaldoInicial.Text);
  finally
    ini.Free;
  end;
end;

end.
