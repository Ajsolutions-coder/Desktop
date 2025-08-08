unit UClassEAD;

interface

  function genkkey(ChavePublica: String; ChavePrivada: String): integer; stdcall; external 'sign_bema.dll';
  function generateEAD(NomeArq: String; ChavePublica: String; ChavePrivada: String; EAD:String; Sign: Integer): integer; stdcall; external 'sign_bema.dll';

implementation

end.
