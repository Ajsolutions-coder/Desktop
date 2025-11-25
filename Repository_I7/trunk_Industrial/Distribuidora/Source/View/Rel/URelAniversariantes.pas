unit URelAniversariantes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, RDprint, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, DateUtils,
  frxClass, frxDBSet;

type
  TfrmRelAniversariantes = class(TFrmRelPadrao)
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  frmRelAniversariantes: TfrmRelAniversariantes;
  vLinha: Integer;
  vStatus, vCliente, vCidade, vFiltro: string;
  vDataInicial, vDataFinal: TDate;
  pCliente, pNome: String;
  pDataInicial, pDataFinal : Integer;
  pCidade: Integer;

implementation

{$R *.dfm}

uses UntPesquisar, UClassGlobal, UClassCliente,
  UDMCidade, UClassCidade, UDMCliente;

procedure TfrmRelAniversariantes.btnConfirmarClick(Sender: TObject);
var
  DiaMesIni, DiaMesFim: Integer;
begin
  inherited;

  if (edtDataFinal.Date > 0) then
  begin
    // Converte as datas selecionadas nos DateTimePickers para o formato MMDD
    DiaMesIni := MonthOf(edtDataInicial.Date) * 100 + DayOf(edtDataInicial.Date);
    DiaMesFim := MonthOf(edtDataFinal.Date) * 100 + DayOf(edtDataFinal.Date);
  end;

  PreencherFiltros;

  UClassCliente.AbrirQueryRelAniversariantes(edtDataInicial.Date, edtDataFinal.Date, vStatus);
  try
    // Abrir Relatorio
    if (DMCliente.fdqryLISTA_ANIVERSARIANTES.RecordCount > 0) then
      GerarRelatorio
    else
      MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
  finally
    UClassCliente.FecharQueryRelAniversariantes;
  end;
end;

procedure TfrmRelAniversariantes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMCliente.fdqryLISTA_ANIVERSARIANTES.Close;
end;

procedure TfrmRelAniversariantes.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  cbbStatus.SetFocus;
end;

procedure TfrmRelAniversariantes.GerarRelatorio;
begin
  DMCliente.frxIMPRIMIR_ANIVERSARIANTES.variables['vDadosEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
  DMCliente.frxIMPRIMIR_ANIVERSARIANTES.variables['vFiltro'] := QuotedStr(vFiltro);
  DMCliente.frxIMPRIMIR_ANIVERSARIANTES.ShowReport;
end;

procedure TfrmRelAniversariantes.PreencherFiltros;
begin

  vFiltro := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : begin vStatus := EmptyStr; end;
    1 : begin vStatus := 'A'; end;
    2 : begin vStatus := 'I'; end;
  end;

  if (edtDataFinal.Date > 0) then
  begin
    vDataInicial := MonthOf(edtDataInicial.Date) * 100 + DayOf(edtDataInicial.Date);
    vDataFinal   := MonthOf(edtDataFinal.Date) * 100 + DayOf(edtDataFinal.Date);
  end;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if cbbStatus.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Status: TODOS'
  else
    vFiltro := vFiltro + ' \ Status: ' + cbbStatus.Text;
end;

end.
