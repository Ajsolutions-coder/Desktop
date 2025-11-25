unit UManLiberaLicenca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit;

type
  TFrmManLiberaLicenca = class(TFrmManPadrao)
    btnNovaChave: TBitBtn;
    btngerar: TBitBtn;
    edtChave: TEdit;
    Label6: TLabel;
    Label1: TLabel;
    Label11: TLabel;
    Label8: TLabel;
    Label12: TLabel;
    edtContraChave: TEdit;
    JvDateEdit1: TJvDateEdit;
    JvDateEdit3: TJvDateEdit;
    edtDiasUso: TEdit;
    procedure btnNovaChaveClick(Sender: TObject);
    procedure btngerarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManLiberaLicenca: TFrmManLiberaLicenca;

implementation

{$R *.dfm}

procedure TFrmManLiberaLicenca.btngerarClick(Sender: TObject);
var
  cChaveAtivacao, cSerialHD, cChaveGerada, cSql, cComputerName : String;
  //tChave : TChaveAtivacao;
  iRegistros, iID : Integer;
begin
  inherited;
  {
    Código do cliente criptografado gerado.
    Agora processa chave de ativação enviado pelo suporte
  }
//  cChaveAtivacao := edtCodAtivacao.Text; {Chave de ativação recebido pelo suporte}
//
//  {Identifica chave digitada}
//  tChave := LeDadosChave(cChaveAtivacao);
//
//  if (Trim(tChave.MensagemErro) <> '') then
//  begin
//    ShowMessage(tChave.MensagemErro);
//    Exit;
//  end;
//
//  cSerialHD := SysHDSerialNumber('C:');
//  cComputerName := SysComputerName;
//
//  tChave.CodEstacao  := Crypt('C', cSerialHD);
//  tChave.NomeEstacao := cComputerName;
//
//  edtDataHoje.Text         := DateToStr(tChave.DataInicio);
//  edtDiasUso.Text          := IntToStr(tChave.NrDias);
//  edtDataTermino.Text      := DateToStr(tChave.DataTermino);
//
//  cChaveGerada := GeraCodigoAtivacao(tChave.CodigoCliente, tChave.CodEstacao, tChave.TipoLicenca, tChave.NrDias,
//                                     tChave.DataInicio, tChave.DataTermino);
//
//  bChaveOk := True;
//
//  {Grava dados na tabela PARMACli}
//  cSql := 'insert into PARMACLI (PARMA_ID, PARMA_CODCLIENTE, PARMA_TIPOLICENCA) values (' +
//          IntToStr(getNewId) + ', ' +
//          QuotedStr(Crypt('C', tChave.CodigoCliente)) + ', ' +
//          QuotedStr(Crypt('C', tChave.TipoLicenca))   + ')';
//
//  if (dm.sqlExec.RecordCount = 0) then begin
//    cSql := 'insert into PARMACLICT (PARMA_CT) values (' + QuotedStr(Crypt('C', Zeros(IntToStr(iRegistros), 10))) + ')';
//  end
//    else begin
//      cSql := 'update PARMACLICT set PARMA_CT = ' + QuotedStr(Crypt('C', Zeros(IntToStr(iRegistros), 10)));
//    end;

  ShowMessage('Software ativado');
  Close;
end;

procedure TFrmManLiberaLicenca.btnNovaChaveClick(Sender: TObject);
var
  cCodCliente, cTipoLicenca, cSql : String;
  bAlugada : Boolean;
begin
  inherited;
//  cTipoLicenca := Preenche('ALUGADA', 10, ' ');
//
//  {
//    Gera o código do cliente
//    Busca na tabela PARMACLI o código do cliente.
//    Se não tiver gerado ainda, busca o código de Trial ou cria novo código
//  }
//
//  if not dm.sqlExec.Eof then
//  begin
//    cCodCliente := Crypt('D', dm.sqlExec.FieldByName('PARMA_CODCLIENTE').AsString);
//  end
//  else
//  begin
//    cCodCliente := Zeros(IntToStr(GetNewId), 16);
//  end;
//
//  edtCodCliente.Text := Crypt('C', cCodCliente + cTipoLicenca);
//  edtCodAtivacao.SetFocus;
end;

end.
