# Shell argument-array regression tests

Build Train and `Tests/Shell/Shell.elements` with Elements, then run `PublicApi.train` using the rebuilt Train. Provide `ShellTestHost` as an absolute dotnet path, `ShellTestProbe` as the built `ShellArgumentTests.dll` path, `ShellTestWorkdir` as an existing writable directory, and `ShellTestExpanded` as `expanded value`. The script exercises sync/async argument arrays, spaces, empty strings, quotes, backslashes, variable expansion, environment, working directory, capture, and legacy strings. Run on macOS and Windows.

`InvalidArray.train` must fail with the non-string array element diagnostic. The
fixture uses a fresh empty work directory and checks both sync and async marker
files, so previous runs cannot mask a failure. For a classic compatibility check,
apply the same shell change to a disposable Framework Train build and run the
fixture under Mono; the original classic Train has no argument-array support.
