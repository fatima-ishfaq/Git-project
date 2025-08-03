#!/usr/bin/env ruby
require 'webrick'
require 'logger'
options = {
  :Port => 1234,
  :DocumentRoot => "/mingw64/share/gitweb",
  :Logger => Logger.new('C:/Users/fatim/Documents/GitRepos/first-project.git/gitweb/error.log'),
  :AccessLog => [
    [ Logger.new('C:/Users/fatim/Documents/GitRepos/first-project.git/gitweb/access.log'),
      WEBrick::AccessLog::COMBINED_LOG_FORMAT ]
  ],
  :DirectoryIndex => ["gitweb.cgi"],
  :CGIInterpreter => "C:/Users/fatim/Documents/GitRepos/first-project.git/gitweb/webrick/wrapper.sh",
  :StartCallback => lambda do
    File.open("C:/Users/fatim/Documents/GitRepos/first-project.git/pid", "w") { |f| f.puts Process.pid }
  end,
  :ServerType => WEBrick::Daemon,
}
options[:BindAddress] = '127.0.0.1' if "" == "true"
server = WEBrick::HTTPServer.new(options)
['INT', 'TERM'].each do |signal|
  trap(signal) {server.shutdown}
end
server.start
