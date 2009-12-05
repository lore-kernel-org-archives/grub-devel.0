Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NH2Of-00067N-LJ
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2009 16:42:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NH2Od-00063I-Qg
	for grub-devel@gnu.org; Sat, 05 Dec 2009 16:42:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NH2OZ-0005tK-Tg
	for grub-devel@gnu.org; Sat, 05 Dec 2009 16:42:31 -0500
Received: from [199.232.76.173] (port=49665 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NH2OZ-0005tB-L2
	for grub-devel@gnu.org; Sat, 05 Dec 2009 16:42:27 -0500
Received: from mail-yw0-f196.google.com ([209.85.211.196]:33622)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NH2OZ-0004R0-3j
	for grub-devel@gnu.org; Sat, 05 Dec 2009 16:42:27 -0500
Received: by ywh34 with SMTP id 34so3225258ywh.1
	for <grub-devel@gnu.org>; Sat, 05 Dec 2009 13:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type; bh=MYJobrk7BwN6rTZZZIq46pFnwid2okI69UdS7wmayCI=;
	b=aRrGcJ/m2FDCpS0sEdW1cR2DHientcAEUORkl88R1elCPw1A5VvtPZ/k7vAiG5FGeI
	JrteEYsRXVuo4FQoERVJGgcTbxwCCwWYS4svsEyI4QGX3lF7StvhY46lIOCKGKkcxcVu
	opyxG09RR2HkRBhEasa//rAdXQO5wUYqHwmQY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	b=ONsZNAvmcT2j7sZWO8Qfo9GYaAVK1FQrtTay6soypa53pIWqblQBPA2WwXwfLQlm5+
	kaG6Dsy7wj7aETQU0/y9l5lXMHkFKORbspYe/jgeJin5EJmnl736i7FbSQJG5gCHqfF5
	OmVJQdedtVChK0yqVIi9Lq4dFKNGIb49m6mhk=
Received: by 10.151.1.3 with SMTP id d3mr8167487ybi.305.1260049346127;
	Sat, 05 Dec 2009 13:42:26 -0800 (PST)
Received: from ?192.168.0.75? (cpe-66-69-97-231.satx.res.rr.com [66.69.97.231])
	by mx.google.com with ESMTPS id 9sm1574846ywf.35.2009.12.05.13.42.25
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 05 Dec 2009 13:42:25 -0800 (PST)
Message-ID: <4B1AD3C0.1070302@gmail.com>
Date: Sat, 05 Dec 2009 15:42:24 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B19BB70.8010509@gmail.com> <20091205204327.GE32638@thorin>
In-Reply-To: <20091205204327.GE32638@thorin>
Content-Type: multipart/mixed; boundary="------------060505000309090004080504"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Documenting the GRUB configure (during build)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 05 Dec 2009 21:42:32 -0000

This is a multi-part message in MIME format.
--------------060505000309090004080504
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Robert Millan wrote:
> On Fri, Dec 04, 2009 at 07:46:24PM -0600, Bruce Dubbs wrote:
>> I want to submit an update to the INSTALL file.  In looking at  
>> ./configure, it does some guessing.  We have:
> 
> Note that we don't need to document all configure flags, only the ones that
> are set in stone like --prefix.  If we document all of them, then we have an
> added burden of keeping INSTALL up to date with all these small changes, which
> in this case doesn't pay off IMO.

I'm afraid I don't agree that the solution to documenting changes is not 
to document anything.  That may be a little harsh, but I firmly believe 
that documentation is key to acceptance.  I do understand the issues 
surrounding documentation that does not keep up with the coding, but the 
idea is to help users and not make everyone figure things out for 
themselves.

In that vein, I propose using the attached INSTALL file based on what I 
figured out from reading the code.  I'm including the full file and the 
diff so you can easily see it in context as well as looking at the 
specific changes.

   -- Bruce



--------------060505000309090004080504
Content-Type: text/plain;
 name="INSTALL"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="INSTALL"

-*- Text -*-

This is the GRUB.  Welcome.

This file contains instructions for compiling and installing the GRUB.

The Requirements
================

GRUB depends on some software packages installed into your system. If
you don't have any of them, please obtain and install them before
configuring the GRUB.

* GCC 4.1.3 or later
* GNU Make 3.81 or later
* GNU Bison 2.3 or later
* GNU Binutils 2.18 or later
* Other standard GNU/Unix tools

If you use a development snapshot or want to hack on GRUB you may
need the following.

* Ruby 1.6 or later
* Python 2.5.2 or later
* GNU Autoconf 2.60 or later
* GNU Automake 1.10.1 or later
* Fontconfig 2.6.0 or later
* GNU Ncurses 5.7 or later
* Libusb 0.9 or later

Configuring the GRUB
====================

The `configure' shell script attempts to guess correct values for
various system-dependent variables used during compilation.  It uses
those values to create a `Makefile' in each directory of the package.
It may also create one or more `.h' files containing system-dependent
definitions.  Finally, it creates a shell script `config.status' that
you can run in the future to recreate the current configuration, a
file `config.cache' that saves the results of its tests to speed up
reconfiguring, and a file `config.log' containing compiler output
(useful mainly for debugging `configure').

If you need to do unusual things to compile the package, please try to
figure out how `configure' could check whether to do them, and mail
diffs or instructions to the address given in the `README' so they can
be considered for the next release.  If at some point `config.cache'
contains results you don't want to keep, you may remove or edit it.

The file `configure.ac' is used to create `configure' by a program
called `autoconf'.  You only need `configure.in' if you want to change
it or regenerate `configure' using a newer version of `autoconf'.


Building the GRUB
=================

The recommended way to compile this package is:

  1. `cd' to the directory containing the package's source code.  
  
  2. If you don't use a release tarball you have to type `sh autogen.sh'.
  
  3. Create a build directory, `mkdir -p build; cd build'
  
  4. Type `../configure' to configure the package for your system.
     If you're using `csh' on an old version of System V, you might
     need to type `sh ../configure' instead to prevent `csh' from trying
     to execute `configure' itself.

     While running, `configure'  prints  messages telling which 
     features it is checking.

  5. Type `make' to compile the package.

  6. Type `make install' to install the programs and, data files, and
     documentation.

  7. You can remove the program binaries and object files from the
     source code directory by typing `make clean'.  To also remove the
     files that `configure' created (so you can compile the package for
     a different kind of computer), type `make distclean'.  There is
     also a `make maintainer-clean' target, but that is intended mainly
     for the package's developers.  If you use it, you may have to get
     all sorts of other programs in order to regenerate files that came
     with the distribution.


Compiling For Multiple Architectures
====================================

You can compile the package for more than one kind of computer at the
same time, by placing the object files for each architecture in their
own directory.  `cd' to the directory where you want the object files
and executables to go and run the `configure' script.  `configure'
automatically checks for the source code in the directory that
`configure' is in and in `..'.


Installation Names
==================

By default, `make install' will install the package's files in
`/usr/local/bin', `/usr/local/man', etc.  You can specify an
installation prefix by giving `configure' the option `--prefix=PATH'.

You can specify separate installation prefixes for
architecture-specific files and architecture-independent files.  If
you give `configure' the option `--exec-prefix=PATH', the package will
use PATH as the prefix for installing programs and libraries.
Documentation and other data files will still use the regular prefix.

In addition, if you use an unusual directory layout you can give options 
like `--bindir=PATH1' or `--sysconfdir=PATH2' to specify different values 
for particular kinds of files.  Run `configure --help' for a list of the
directories you can set and what kinds of files go in them.

You can cause programs to be installed with an extra prefix or suffix on 
their names by giving `configure' the option `--program-prefix=PREFIX' 
or `--program-suffix=SUFFIX'.

Please note, however, that the GRUB knows where it is located in the
filesystem.  If you have installed it in an unusual location, the
system might not work properly, or at all.  The chief utility of these
options for the GRUB is to allow you to "install" in some alternate
location, and then copy these to the actual root filesystem later.

Sharing Defaults
================

If you want to set default values for `configure' scripts to share,
you can create a site shell script called `config.site' that gives
default values for variables like `CC', `cache_file', and `prefix'.
`configure' looks for `PREFIX/share/config.site' if it exists, then
`PREFIX/etc/config.site' if it exists.  Or, you can set the
`CONFIG_SITE' environment variable to the location of the site script.
A warning: not all `configure' scripts look for a site script.


Operation Controls
==================

   `configure' recognizes the following options to control how GRUB
is built.  If the prerequsite requirements are not present for
the options below, the associated programs will not be built, but
configure will succeed.

`--enable-efiemu'         
     Build and install the efiemu runtimes (default=yes).
     Requires an x86-64 system.

`--enable-mm-debug'   
     Include memory manager debugging (default=no).

`--enable-grub-emu'       
     Build and install the `grub-emu' debugging utility (default=yes).
     Requires Ncurses.

`--enable-grub-emu-usb'   
     Build and install the `grub-emu' debugging utility with USB support 
     (default=yes).  Requires grub-emu and Libusb.

`--enable-grub-fstest'    
     Build and install the `grub-fstest' debugging utility (default=yes)

`--enable-grub-mkfont'    
     Build and install the `grub-mkfont' utility (default=yes).
     Requires Fontconfig.

`--cache-file=FILE'
     Use and save the results of the tests in FILE instead of
     `./config.cache'.  Set FILE to `/dev/null' to disable caching for
     debugging of `configure'.

`--help'
     Print a summary of the options to `configure', and exit.

`--quiet'
`--silent'
`-q'
     Do not print messages saying which checks are being made.

`--srcdir=DIR'
     Look for the package's source code in directory DIR.  Usually
     `configure' can determine that directory automatically.

`--version'
`-V'
     Print the version of Autoconf used to generate the `configure'
     script, and exit.


--------------060505000309090004080504
Content-Type: text/plain;
 name="INSTALL.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="INSTALL.diff"

=== modified file 'INSTALL'
--- INSTALL	2009-11-25 17:37:04 +0000
+++ INSTALL	2009-12-05 06:26:21 +0000
@@ -12,9 +12,9 @@
 configuring the GRUB.
 
 * GCC 4.1.3 or later
-* GNU Make
+* GNU Make 3.81 or later
 * GNU Bison 2.3 or later
-* GNU binutils 2.9.1.0.23 or later
+* GNU Binutils 2.18 or later
 * Other standard GNU/Unix tools
 
 If you use a development snapshot or want to hack on GRUB you may
@@ -22,8 +22,11 @@
 
 * Ruby 1.6 or later
 * Python 2.5.2 or later
-* Autoconf 2.60 or later
-* Automake 1.10.1 or later
+* GNU Autoconf 2.60 or later
+* GNU Automake 1.10.1 or later
+* Fontconfig 2.6.0 or later
+* GNU Ncurses 5.7 or later
+* Libusb 0.9 or later
 
 Configuring the GRUB
 ====================
@@ -52,27 +55,28 @@
 Building the GRUB
 =================
 
-The simplest way to compile this package is:
+The recommended way to compile this package is:
 
-  1. `cd' to the directory containing the package's source code.  If
-     you don't use a release tarball you have to type `./autogen.sh'.
-     Type `./configure' to configure the package for your system.
+  1. `cd' to the directory containing the package's source code.  
+  
+  2. If you don't use a release tarball you have to type `sh autogen.sh'.
+  
+  3. Create a build directory, `mkdir -p build; cd build'
+  
+  4. Type `../configure' to configure the package for your system.
      If you're using `csh' on an old version of System V, you might
-     need to type `sh ./configure' instead to prevent `csh' from trying
+     need to type `sh ../configure' instead to prevent `csh' from trying
      to execute `configure' itself.
 
-     Running `configure' takes awhile.  While running, it prints some
-     messages telling which features it is checking for.
-
-  2. Type `make' to compile the package.
-
-  3. Optionally, type `make check' to run any self-tests that come with
-     the package.
-
-  4. Type `make install' to install the programs and any data files and
+     While running, `configure'  prints  messages telling which 
+     features it is checking.
+
+  5. Type `make' to compile the package.
+
+  6. Type `make install' to install the programs and, data files, and
      documentation.
 
-  5. You can remove the program binaries and object files from the
+  7. You can remove the program binaries and object files from the
      source code directory by typing `make clean'.  To also remove the
      files that `configure' created (so you can compile the package for
      a different kind of computer), type `make distclean'.  There is
@@ -106,14 +110,14 @@
 use PATH as the prefix for installing programs and libraries.
 Documentation and other data files will still use the regular prefix.
 
-In addition, if you use an unusual directory layout you can give
-options like `--bindir=PATH' to specify different values for
-particular kinds of files.  Run `configure --help' for a list of the
+In addition, if you use an unusual directory layout you can give options 
+like `--bindir=PATH1' or `--sysconfdir=PATH2' to specify different values 
+for particular kinds of files.  Run `configure --help' for a list of the
 directories you can set and what kinds of files go in them.
 
-If the package supports it, you can cause programs to be installed
-with an extra prefix or suffix on their names by giving `configure'
-the option `--program-prefix=PREFIX' or `--program-suffix=SUFFIX'.
+You can cause programs to be installed with an extra prefix or suffix on 
+their names by giving `configure' the option `--program-prefix=PREFIX' 
+or `--program-suffix=SUFFIX'.
 
 Please note, however, that the GRUB knows where it is located in the
 filesystem.  If you have installed it in an unusual location, the
@@ -121,7 +125,6 @@
 options for the GRUB is to allow you to "install" in some alternate
 location, and then copy these to the actual root filesystem later.
 
-
 Sharing Defaults
 ================
 
@@ -137,13 +140,37 @@
 Operation Controls
 ==================
 
-   `configure' recognizes the following options to control how it
-operates.
+   `configure' recognizes the following options to control how GRUB
+is built.  If the prerequsite requirements are not present for
+the options below, the associated programs will not be built, but
+configure will succeed.
+
+`--enable-efiemu'         
+     Build and install the efiemu runtimes (default=yes).
+     Requires an x86-64 system.
+
+`--enable-mm-debug'   
+     Include memory manager debugging (default=no).
+
+`--enable-grub-emu'       
+     Build and install the `grub-emu' debugging utility (default=yes).
+     Requires Ncurses.
+
+`--enable-grub-emu-usb'   
+     Build and install the `grub-emu' debugging utility with USB support 
+     (default=yes).  Requires grub-emu and Libusb.
+
+`--enable-grub-fstest'    
+     Build and install the `grub-fstest' debugging utility (default=yes)
+
+`--enable-grub-mkfont'    
+     Build and install the `grub-mkfont' utility (default=yes).
+     Requires Fontconfig.
 
 `--cache-file=FILE'
      Use and save the results of the tests in FILE instead of
-     `./config.cache'.  Set FILE to `/dev/null' to disable caching, for
-     debugging `configure'.
+     `./config.cache'.  Set FILE to `/dev/null' to disable caching for
+     debugging of `configure'.
 
 `--help'
      Print a summary of the options to `configure', and exit.
@@ -158,5 +185,7 @@
      `configure' can determine that directory automatically.
 
 `--version'
+`-V'
      Print the version of Autoconf used to generate the `configure'
      script, and exit.
+


--------------060505000309090004080504--


