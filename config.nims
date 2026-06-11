# begin Nimble config (version 2)
when withDir(thisDir(), system.fileExists("nimble.paths")):
  include "nimble.paths"
# end Nimble config

task build, "Build to JavaScript":
  echo "\nコンパイル開始...\n"
  exec "nim js -d:release -o:app.js src/Portfolio.nim"
  echo "\nコンパイル完了\n"
