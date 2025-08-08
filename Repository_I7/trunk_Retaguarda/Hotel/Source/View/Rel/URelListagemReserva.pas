unit URelListagemReserva;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls,
  JvCombobox, system.DateUtils;

type
  TfrmRelListagemReserva = class(TFrmRelPadrao)
    grpPeriodo: TGroupBox;
    edtDataInicial: TJvDateEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    procedure btnCancelarClick(Sender: TObject);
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
  frmRelListagemReserva: TfrmRelListagemReserva;
  vDataInicial, vDataFinal: TDate;
  vStatus, vFiltro: string;

implementation

uses
  UClassGlobal, UDMHospedagem, UClassHospedagem;

{$R *.dfm}

procedure TfrmRelListagemReserva.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmRelListagemReserva.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    //Preencher as variaveis
    PreencherFiltros;
    if (vDataInicial = 0) then
      begin
        edtDataInicial.SetFocus;
        raise Exception.Create('Data Inicial não pode ser vazio - VERIFIQUE!!!');
      end;
    try
      //Gerar Relatório
      //Abrir Query Filtrando
      UClassHospedagem.AbrirQueryRelatorioReserva(vStatus, vDataInicial, vDataFinal);
      GerarRelatorio;
    finally
      DMHospedagem.fdqryREL_RESERVA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelListagemReserva.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := getDate;
//  edtDataFinal.Date   := EndOfTheMonth(Date);
  tsConfRDPrint.TabVisible := False;
  pgcManutencao.ActivePage := tsFiltros;
  cbbStatus.SetFocus;
end;

procedure TfrmRelListagemReserva.GerarRelatorio;
begin
  try
    if (DMHospedagem.fdqryREL_RESERVA.RecordCount > 0) then
    begin
        DMHospedagem.frxREL_RESERVA.variables['vTituloRelatorio'] := QuotedStr('Listagem Status Apartamento');
        DMHospedagem.frxREL_RESERVA.variables['vDescFiltros']     := QuotedStr(vFiltro);
        DMHospedagem.frxREL_RESERVA.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMHospedagem.frxREL_RESERVA.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelListagemReserva.PreencherFiltros;
begin
  vStatus := EmptyStr;

  //Alimento as datas
  vDataInicial := edtDataInicial.Date;
//  vDataFinal := edtDataFinal.Date;

  vFiltro := 'Data: ' + edtDataInicial.Text;

  vFiltro := vFiltro + ' \\ Status: ' + cbbStatus.Text;

  case (cbbStatus.ItemIndex) of
    0 : vStatus := 'R';
    1 : vStatus := 'O';
  end;
end;

end.
