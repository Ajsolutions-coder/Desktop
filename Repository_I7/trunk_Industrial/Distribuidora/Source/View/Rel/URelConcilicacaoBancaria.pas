unit URelConcilicacaoBancaria;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox, RDprint, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils;

type
  TfrmRelConcilicacaoBancaria = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpTipoMovimento: TGroupBox;
    cbbTipoMovimento: TJvComboBox;
    grpDataEmissao: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    chkBoletos: TCheckBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;

  public
    { Public declarations }
  end;

var
  frmRelConcilicacaoBancaria: TfrmRelConcilicacaoBancaria;
  vTipoMov, vFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UClassGlobal, UDMContaBancaria, UClassContaBancaria;

{$R *.dfm}

{ TfrmRelConcilicacaoBancaria }

procedure TfrmRelConcilicacaoBancaria.btnConfirmarClick(Sender: TObject);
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
      UClassContaBancaria.AbrirQueryRelContaBancariaMov(vTipoMov,
                                                        chkBoletos.Checked,
                                                        vDataInicial,
                                                        vDataFinal);

      if (DMContaBancaria.fdqryREL_CONTA_BANCARIA_MOV.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    finally
      DMContaBancaria.fdqryREL_CONTA_BANCARIA_MOV.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelConcilicacaoBancaria.FormShow(Sender: TObject);
begin
  inherited;
  cbbTipoMovimento.SetFocus;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
end;

procedure TfrmRelConcilicacaoBancaria.GerarRelatorio;
begin
  try
    DMContaBancaria.frxREL_CONTA_BANCARIA_MOV.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMContaBancaria.frxREL_CONTA_BANCARIA_MOV.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMContaBancaria.frxREL_CONTA_BANCARIA_MOV.variables['vNomeBanco']       := QuotedStr(DMContaBancaria.fdqryLISTA_CONTA_BANCARIABCO_NOME_BANCO.AsString);
    DMContaBancaria.frxREL_CONTA_BANCARIA_MOV.variables['vAgencia']         := QuotedStr(DMContaBancaria.fdqryLISTA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString);
    DMContaBancaria.frxREL_CONTA_BANCARIA_MOV.variables['vConta']           := QuotedStr(DMContaBancaria.fdqryLISTA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString);
    DMContaBancaria.frxREL_CONTA_BANCARIA_MOV.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelConcilicacaoBancaria.PreencherFiltros;
begin
  vTipoMov     := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;

  case cbbTipoMovimento.ItemIndex of
    0 : vTipoMov := EmptyStr;
    1 : vTipoMov := 'C';
    2 : vTipoMov := 'D';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if cbbTipoMovimento.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Tipo: TODOS'
  else
    vFiltro := vFiltro + ' \ Tipo: ' + cbbTipoMovimento.Text;
end;

end.
