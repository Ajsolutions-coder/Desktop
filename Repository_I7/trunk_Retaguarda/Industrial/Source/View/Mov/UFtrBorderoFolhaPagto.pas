unit UFtrBorderoFolhaPagto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  JvToolEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls;

type
  TFrmFtrBorderoFolhaPagto = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpDataEmissao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDtInicial: TJvDateEdit;
    edtDtFinal: TJvDateEdit;
    pnl3: TPanel;
    grpFornecedor: TGroupBox;
    edtColaborador: TJvComboEdit;
    edtNomeColaborador: TcxTextEdit;
    cbbTipoData: TJvComboBox;
    Label1: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
  public
    { Public declarations }
  end;

var
  FrmFtrBorderoFolhaPagto: TFrmFtrBorderoFolhaPagto;
  vTipoData, vColaborador, vStatus: string;
  vDtInicial, vDtFinal: TDate;

implementation

{$R *.dfm}

uses UClassBorderoFolhaPagto, UDMBorderoFolhaPagto, UClassGlobal;

procedure TFrmFtrBorderoFolhaPagto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDtFinal < vDtInicial) then
    begin
      edtDtFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassBorderoFolhaPagto.FiltrarQueryBorderoFolhaPagto(vStatus, vColaborador, vTipoData, vDtInicial, vDtFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoFolhaPagto.PreencherFiltros;
begin
  if (edtColaborador.Text <> EmptyStr) then
    vColaborador := edtColaborador.Text
  else
    vColaborador := EmptyStr;


  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'B';
    3 : vStatus := 'C';
  end;

  case cbbTipoData.ItemIndex of
    0 : vTipoData := 'E';
    1 : vTipoData := 'P';
  end;

  vDtInicial  := edtDtInicial.Date;
  vDtFinal    := edtDtFinal.Date;
end;

end.
