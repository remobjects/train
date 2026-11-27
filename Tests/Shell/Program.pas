// Guard argument boundaries and process options when Train launches this child.
namespace ShellArgumentTests;

uses
  System,
  System.IO;

type
  Program = static class
  public

    class method Main(aArguments: array of String): Int32;
    begin
      try
        if (length(aArguments) = 2) and (aArguments[0] = '--legacy') and (aArguments[1] = 'two words') then begin
          Console.WriteLine('legacy ok');
          exit 0;
        end;
        var lExpected := ['--verify', aArguments[1], '', 'two words', 'a"b', 'trailing\', 'path with slash\', "one'two", 'semi;colon', 'expanded value'];
        if length(aArguments) <> length(lExpected) then
          raise new Exception('Argument count: '+length(aArguments));
        for i: Integer := 0 to length(lExpected)-1 do
          if aArguments[i] <> lExpected[i] then
            raise new Exception('Argument '+i+': '+aArguments[i]+' expected '+lExpected[i]);
        if Environment.GetEnvironmentVariable('TRAIN_SHELL_TEST') <> 'environment value' then
          raise new Exception('Environment option was not passed.');
        var lDirectory := Environment.GetEnvironmentVariable('TRAIN_SHELL_WORKDIR');
        if Path.GetFullPath(Environment.CurrentDirectory) <> Path.GetFullPath(lDirectory) then
          raise new Exception('Working directory was not passed.');
        File.WriteAllText(Path.Combine(lDirectory, aArguments[1]+'.txt'), 'ok');
        Console.WriteLine('arguments ok');
        exit 0;
      except
        on E: Exception do begin
          Console.Error.WriteLine(E.ToString);
          exit 1;
        end;
      end;
    end;

  end;

end.
