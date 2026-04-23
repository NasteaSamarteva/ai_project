#!/bin/sh

# Licensed to the Apache Software Foundation (ASF) under one
# or more contributor license agreements.  See the NOTICE file
# distributed with this work for additional information
# regarding copyright ownership.  The ASF licenses this file
# to you under the Apache License, Version 2.0 (the
# "License"); you may not use this file except in compliance
# with the License.  You may obtain a copy of the License at
#
#    https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.
#

# ----------------------------------------------------------------------------
# Apache Maven Wrapper startup script, version 3.2.0
#
# Required ENV vars:
# JAVA_HOME - location of a JDK home dir
#
# Optional ENV vars
# MAVEN_BATCH_ECHO - set to 'on' to enable the echoing of the batch commands
# MAVEN_BATCH_PAUSE - set to 'on' to wait for a key stroke before ending
# MAVEN_OPTS - parameters passed to the Java VM when running Maven
#     e.g. to debug Maven itself, use
#       set MAVEN_OPTS=-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=8000
# MAVEN_SKIP_RC - flag to disable loading of mavenrc files
# ----------------------------------------------------------------------------

# Determine the Java command to use to start the JVM.
if [ -n "$JAVA_HOME" ] ; then
    if [ -x "$JAVA_HOME/jre/sh/java" ] ; then
        # IBM's JDK on AIX uses strange locations for the executables
        JAVACMD="$JAVA_HOME/jre/sh/java"
    else
        JAVACMD="$JAVA_HOME/bin/java"
    fi
    if [ ! -x "$JAVACMD" ] ; then
        echo "Error: JAVA_HOME is set to an invalid directory: $JAVA_HOME" >&2
        echo "Please set the JAVA_HOME variable in your environment to match the" >&2
        echo "location of your Java installation." >&2
        exit 1
    fi
else
    JAVACMD="java"
    which java >/dev/null 2>&1 || {
        echo "Error: JAVA_HOME not found in your environment and no 'java' command could be found in your PATH." >&2
        echo "Please set the JAVA_HOME variable in your environment to match the" >&2
        echo "location of your Java installation." >&2
        exit 1
    }
fi

# Find the project base dir, i.e. the directory that contains the folder ".mvn".
# Fallback to current working directory if not found.

MAVEN_PROJECTBASEDIR="${MAVEN_BASEDIR:-`dirname $0`/..}"; maven_projectbasedir_backup="$MAVEN_PROJECTBASEDIR"

while [ "`readlink -f "$MAVEN_PROJECTBASEDIR"`" != "`readlink -f "$maven_projectbasedir_backup"`" ] && [ "$maven_projectbasedir_backup" != / ]; do
    if [ -d "$maven_projectbasedir_backup/.mvn" ]; then
        MAVEN_PROJECTBASEDIR="$maven_projectbasedir_backup"
        break
    fi
    maven_projectbasedir_backup="`dirname "$maven_projectbasedir_backup"`"
done

if [ ! -d "$MAVEN_PROJECTBASEDIR/.mvn" ]; then
    echo "Error: Neither MAVEN_PROJECTBASEDIR nor the current working directory contain a .mvn directory" >&2
    exit 1
fi

# set the Maven project base directory to the current working directory if not specified
MAVEN_PROJECTBASEDIR="${MAVEN_PROJECTBASEDIR:-`pwd`}"

# For Cygwin, ensure paths are in UNIX format before anything is touched
if $cygwin ; then
    [ -n "$M2_HOME" ] &&
        M2_HOME=`cygpath --unix "$M2_HOME"`
    [ -n "$MAVEN_PROJECTBASEDIR" ] &&
        MAVEN_PROJECTBASEDIR=`cygpath --unix "$MAVEN_PROJECTBASEDIR"`
    [ -n "$JAVA_HOME" ] &&
        JAVA_HOME=`cygpath --unix "$JAVA_HOME"`
    [ -n "$CLASSPATH" ] &&
        CLASSPATH=`cygpath --path --unix "$CLASSPATH"`
fi

# For Mingw, ensure paths are in UNIX format before anything is touched
if $mingw ; then
    [ -n "$M2_HOME" ] &&
        M2_HOME="`(cd "$M2_HOME"; pwd)`"
    [ -n "$MAVEN_PROJECTBASEDIR" ] &&
        MAVEN_PROJECTBASEDIR="`(cd "$MAVEN_PROJECTBASEDIR"; pwd)`"
    [ -n "$JAVA_HOME" ] &&
        JAVA_HOME="`(cd "$JAVA_HOME"; pwd)`"
fi

# Read additional JVM options from the jvm.config file if present
if [ -f "$MAVEN_PROJECTBASEDIR/.mvn/jvm.config" ]; then
    JVM_CONFIG="$MAVEN_PROJECTBASEDIR/.mvn/jvm.config"
fi

# Provide a "standardized" way to retrieve the CLI args that will
# work with both Windows and non-Windows executions.
MAVEN_CMD_LINE_ARGS="$MAVEN_CONFIG $@"

# For Cygwin, switch paths to Windows format before running java
if $cygwin ; then
    [ -n "$M2_HOME" ] &&
        M2_HOME=`cygpath --path --windows "$M2_HOME"`
    [ -n "$MAVEN_PROJECTBASEDIR" ] &&
        MAVEN_PROJECTBASEDIR=`cygpath --path --windows "$MAVEN_PROJECTBASEDIR"`
    [ -n "$JAVA_HOME" ] &&
        JAVA_HOME=`cygpath --path --windows "$JAVA_HOME"`
    [ -n "$CLASSPATH" ] &&
        CLASSPATH=`cygpath --path --windows "$CLASSPATH"`
    [ -n "$JVM_CONFIG" ] &&
        JVM_CONFIG=`cygpath --path --windows "$JVM_CONFIG"`
fi

# For Mingw, switch paths to Windows format before running java
if $mingw ; then
    [ -n "$M2_HOME" ] &&
        M2_HOME="`(cd "$M2_HOME"; pwd -W)`"
    [ -n "$MAVEN_PROJECTBASEDIR" ] &&
        MAVEN_PROJECTBASEDIR="`(cd "$MAVEN_PROJECTBASEDIR"; pwd -W)`"
    [ -n "$JAVA_HOME" ] &&
        JAVA_HOME="`(cd "$JAVA_HOME"; pwd -W)`"
    [ -n "$JVM_CONFIG" ] &&
        JVM_CONFIG="`(cd "$JVM_CONFIG"; pwd -W)`"
fi

WRAPPER_JAR="$MAVEN_PROJECTBASEDIR/.mvn/wrapper/maven-wrapper.jar"

WRAPPER_LAUNCHER=org.apache.maven.wrapper.MavenWrapperMain

DOWNLOAD_URL="https://repo1.maven.org/maven2/org/apache/maven/wrapper/maven-wrapper/3.2.0/maven-wrapper-3.2.0.jar"

if [ -f "$MAVEN_PROJECTBASEDIR/.mvn/wrapper/maven-wrapper.properties" ]; then
    . "$MAVEN_PROJECTBASEDIR/.mvn/wrapper/maven-wrapper.properties"
fi

# If the wrapper jar does not exist, download it
if [ ! -f "$WRAPPER_JAR" ]; then
    if [ "$MVNW_VERBOSE" = true ]; then
        echo "Couldn't find $WRAPPER_JAR, downloading it ..."
        echo "Downloading from: $DOWNLOAD_URL"
    fi
    if command -v wget > /dev/null; then
        if [ "$MVNW_VERBOSE" = true ]; then
            wget --no-check-certificate "$DOWNLOAD_URL" -O "$WRAPPER_JAR" || exit 1
        else
            wget --quiet --no-check-certificate "$DOWNLOAD_URL" -O "$WRAPPER_JAR" || exit 1
        fi
    elif command -v curl > /dev/null; then
        if [ "$MVNW_VERBOSE" = true ]; then
            curl --fail --location --output "$WRAPPER_JAR" "$DOWNLOAD_URL" || exit 1
        else
            curl --fail --silent --location --output "$WRAPPER_JAR" "$DOWNLOAD_URL" || exit 1
        fi
    else
        echo "Neither wget nor curl found - exiting" >&2
        exit 1
    fi
    if [ "$MVNW_VERBOSE" = true ]; then
        echo "Finished downloading $WRAPPER_JAR"
    fi
fi

exec "$JAVACMD" \
  $JVM_CONFIG \
  $MAVEN_OPTS \
  $MAVEN_DEBUG_OPTS \
  -classpath "$WRAPPER_JAR" \
  "-Dmaven.multiModuleProjectDirectory=${MAVEN_PROJECTBASEDIR}" \
  ${WRAPPER_LAUNCHER} $MAVEN_CMD_LINE_ARGS