unit UManAtualizacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxGDIPlusClasses,
  Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.Buttons, IdComponent, IdTCPConnection,
  IdTCPClient, IdHTTP, IdBaseComponent, IdAntiFreezeBase, Vcl.IdAntiFreeze;

type
  TfrmManAtualizacao = class(TFrmManPadrao)
    lblStatus: TLabel;
    pbProgresso: TProgressBar;
    pnl1: TPanel;
    imgLogo: TImage;
    lbl1: TLabel;
    img1: TImage;
    idAntiFreeze: TIdAntiFreeze;
    idHttp: TIdHTTP;
    procedure idHttpWork(ASender: TObject; AWorkMode: TWorkMode;
      AWorkCount: Int64);
    procedure idHttpWorkBegin(ASender: TObject; AWorkMode: TWorkMode;
      AWorkCountMax: Int64);
    procedure idHttpWorkEnd(ASender: TObject; AWorkMode: TWorkMode);
  private
    { Private declarations }
    function RetornaPorcentagem(pValorMaximo, pValorAtual: real): string;
    function RetornaKiloBytes(pValorAtual: real): string;

  public
    { Public declarations }
  end;

var
  frmManAtualizacao: TfrmManAtualizacao;

implementation

{$R *.dfm}

procedure TfrmManAtualizacao.idHttpWork(ASender: TObject; AWorkMode: TWorkMode;
  AWorkCount: Int64);
begin
  inherited;
  pbProgresso.Position := AWorkCount;
  lblStatus.Caption    := 'Baixando ... ' + RetornaKiloBytes(AWorkCount);
  Self.Caption := 'Download em ... ' + RetornaPorcentagem(pbprogresso.Max, AWorkCount);
end;

procedure TfrmManAtualizacao.idHttpWorkBegin(ASender: TObject;
  AWorkMode: TWorkMode; AWorkCountMax: Int64);
begin
  inherited;
  pbProgresso.Max := AWorkCountMax;
end;

procedure TfrmManAtualizacao.idHttpWorkEnd(ASender: TObject;
  AWorkMode: TWorkMode);
begin
  inherited;
  pbProgresso.Position := 0;
  Self.Caption := 'Finalizado ...';
  lblStatus.Caption    := 'Download Finalizado ...';
  pbProgresso.Visible  := false;
end;

function TfrmManAtualizacao.RetornaKiloBytes(pValorAtual: real): string;
var
  vResultado : real;
begin
  vResultado := ((pValorAtual / 1024) / 1024);
  Result    := FormatFloat('0.000 KBs', vResultado);
end;

function TfrmManAtualizacao.RetornaPorcentagem(pValorMaximo,
  pValorAtual: real): string;
var
  vResultado: Real;
begin
  vResultado := ((pValorAtual * 100) / pValorMaximo);
  Result    := FormatFloat('0%', vResultado);
end;

end.
