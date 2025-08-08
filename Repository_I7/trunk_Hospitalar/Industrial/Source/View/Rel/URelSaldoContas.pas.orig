unit URelSaldoContas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls,
  JvCombobox;

type
  TfrmRelSaldoContas = class(TFrmRelPadrao)
    grpDataBase: TGroupBox;
    edtDataBase: TJvDateEdit;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure GerarRelatorio;
    procedure PreencherFiltros;
  public
    { Public declarations }
  end;

var
  frmRelSaldoContas: TfrmRelSaldoContas;
  vTitulo, vSistema: string;
  vDataBase: TDate;

implementation

uses
  UClassMovimentoCaixa, UDMMovimentoCaixa, UClassGlobal;

{$R *.dfm}

procedure TfrmRelSaldoContas.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      if (edtDataBase.Date = 0) then
      begin
        edtDataBase.SetFocus;
        raise Exception.Create('Data Base não informada - VERIFIQUE!!!');
      end;
      PreencherFiltros;
      UClassMovimentoCaixa.AbrirQueryRelSaldoContas(vDataBase, vSistema);
      if ((DMMovimentoCaixa.fdqryREL_MOV_CAIXA.RecordCount + DMMovimentoCaixa.fdqryREL_MOV_CONTA.RecordCount) > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      DMMovimentoCaixa.fdqryREL_MOV_CAIXA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelSaldoContas.FormShow(Sender: TObject);
begin
  inherited;
  edtDataBase.Date   := getNow;
  tsConfRDPrint.TabVisible := False;
  edtDataBase.SetFocus;
end;

procedure TfrmRelSaldoContas.GerarRelatorio;
begin
  try
    DMMovimentoCaixa.frxREL_SALDO_CONTA.variables['vTituloRelatorio'] := QuotedStr('Relatório Saldo de Contas');
    DMMovimentoCaixa.frxREL_SALDO_CONTA.variables['vDescFiltros']     := QuotedStr(vTitulo);
    DMMovimentoCaixa.frxREL_SALDO_CONTA.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMMovimentoCaixa.frxREL_SALDO_CONTA.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;

end;

procedure TfrmRelSaldoContas.PreencherFiltros;
begin
  vSistema  := EmptyStr;
  vDataBase := 0;

  case cbbSistema.ItemIndex of
    0 : vSistema := 'T';
    1 : vSistema := 'S';
    2 : vSistema := 'N';
  end;

  vDataBase := edtDataBase.Date;
  vTitulo := 'Data Base: ' + edtDataBase.Text;

  case cbbSistema.ItemIndex of
    0 : vTitulo := vTitulo + ' / Sistema: TODOS';
    1 : vTitulo := vTitulo + ' / Sistema: SIM';
    2 : vTitulo := vTitulo + ' / Sistema: NAO';
  end;
end;

end.
