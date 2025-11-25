unit URelItensSerieDVendidos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask,
  JvToolEdit;

type
  TfrmRelItensSerieDVendidos = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpDataVenda: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpTipo: TGroupBox;
    cbbStatus: TJvComboBox;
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
  frmRelItensSerieDVendidos: TfrmRelItensSerieDVendidos;
  vStatus, vTitulo: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UClassGlobal, UDMNotaSerieD, UClassNotaSerieD;

{$R *.dfm}

{ TfrmRelItensSerieDVendidos }

procedure TfrmRelItensSerieDVendidos.btnConfirmarClick(Sender: TObject);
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
      UClassNotaSerieD.AbrirQueryRelItensVendidos(vStatus, vDataInicial, vDataFinal);
      if (DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelItensSerieDVendidos.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  cbbStatus.SetFocus;
end;

procedure TfrmRelItensSerieDVendidos.GerarRelatorio;
begin
  DMNotaSerieD.frxREL_ITENS_VENDIDOS.variables['vNomeEmpresa'] := TGlobal.GetInstance.EmpFantasia + sLineBreak +
                                                                  TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                  TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                  TGlobal.GetInstance.CidNome     + ' - ' +
                                                                  TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                  TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep);
  DMNotaSerieD.frxREL_ITENS_VENDIDOS.variables['vDescFiltros'] := QuotedStr(vTitulo);
  DMNotaSerieD.frxREL_ITENS_VENDIDOS.ShowReport();
end;

procedure TfrmRelItensSerieDVendidos.PreencherFiltros;
begin
  vDataInicial   := 0;
  vDataFinal     := 0;
  vStatus        := EmptyStr;
  vTitulo        := EmptyStr;

  vDataInicial   := edtDataInicial.Date;
  vDataFinal     := edtDataFinal.Date;

  case (cbbStatus.ItemIndex) of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'C';
  end;

  vTitulo := 'Status: ' + cbbStatus.Text;

  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date > 0))  then
    vTitulo := vTitulo + ('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
end;

end.
