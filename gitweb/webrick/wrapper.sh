#!/bin/sh
# we use this shell script wrapper around the real gitweb.cgi since
# there appears to be no other way to pass arbitrary environment variables
# into the CGI process
GIT_EXEC_PATH=C:/Program Files/Git/mingw64/libexec/git-core GIT_DIR=C:/Users/fatim/Documents/GitRepos/first-project.git GITWEB_CONFIG=C:/Users/fatim/Documents/GitRepos/first-project.git/gitweb/gitweb_config.perl
export GIT_EXEC_PATH GIT_DIR GITWEB_CONFIG
exec /mingw64/share/gitweb/gitweb.cgi
