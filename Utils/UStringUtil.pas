unit UStringUtil;

interface

uses  Classes, Forms, System.SysUtils;
type TStringUtil= class

  class function converterStringParaMoeda(const AValue: string): Currency;
  class function replacePontoeVirgula(sTextoOriginal:string):string;
end;
implementation

{ TStringUtil }

class function TStringUtil.converterStringParaMoeda(const AValue: string): Currency;
var
  NewStr: string;
  FS: TFormatSettings;
begin

  NewStr := AValue.Replace('R$', '', [rfReplaceAll, rfIgnoreCase]);
  NewStr := NewStr.Replace('.', '', [rfReplaceAll]);
  NewStr := NewStr.Trim;


  FS := TFormatSettings.Create('pt-BR');

  Result := StrToCurr(NewStr, FS);
end;

class function TStringUtil.replacePontoeVirgula(sTextoOriginal: string): string;
begin
  Result := StringReplace(sTextoOriginal, ',', '.', [rfReplaceAll]);
end;

end.