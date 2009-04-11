Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LsVIZ-0004m4-N0
	for mharc-grub-devel@gnu.org; Sat, 11 Apr 2009 00:58:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LsVIX-0004kJ-1j
	for grub-devel@gnu.org; Sat, 11 Apr 2009 00:58:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LsVIS-0004ia-5i
	for grub-devel@gnu.org; Sat, 11 Apr 2009 00:58:32 -0400
Received: from [199.232.76.173] (port=57903 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LsVIR-0004iT-V4
	for grub-devel@gnu.org; Sat, 11 Apr 2009 00:58:28 -0400
Received: from c60.cesmail.net ([216.154.195.49]:31020)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LsVIR-00080V-H3
	for grub-devel@gnu.org; Sat, 11 Apr 2009 00:58:27 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 11 Apr 2009 00:58:26 -0400
Received: from pool-141-151-93-148.phlapa.east.verizon.net
	(pool-141-151-93-148.phlapa.east.verizon.net [141.151.93.148]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sat, 11 Apr 2009
	00:58:26 -0400
Message-ID: <20090411005826.oahebrl8ys0w0o0k-cebfxv@webmail.spamcop.net>
Date: Sat, 11 Apr 2009 00:58:26 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: [PATCH] Fix target tool check logic
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 11 Apr 2009 04:58:33 -0000

Hello!

I promised this patch long ago, but didn't have a chance to implement =20
and test it.  This patch would help users test GRUB using =20
cross-compilers.  Many users would prefer to compile native GRUB =20
utilities (grub-mkimage etc) but create the bootloader for another =20
platform.  This is currently impossible.  To compile the bootloader =20
for a foreign architecture, you have to cross-compile the GRUB =20
utilities.

The current logic is broken.  The check for the target compiler is =20
made if the canonical name for the build and the host are identical, =20
that is if we are cross-compiling the GRUB utilities.  The matches the =20
incorrect comment, but doesn't match the intention of the code.

The intention is to check for the target compiler and other tools =20
after we have already found the tools for compiling for the host.

If the target has not been specified on the command line, there is no =20
need to look for the target tools.  It is assumed that the host and =20
the target are the same, whether we are cross-compiling or not.  The =20
host tools can be used.  The target specified on the command line is =20
stored in $target_alias.  Thus, if $target_alias is empty, we don't =20
check for the target tools.

Further, if somebody specified the host and the target in the same =20
way, there is no need to check for the target tools.  They will be the =20
same.  Some package build system like to specify all possible =20
switches, so they will be happy.

However, if the host and the target are specified in different ways on =20
the command line, we need to check for the target tools.  That =20
includes the case when the host has not been specified at all.

Even if the canonical names are the same, we should check for the =20
target tools.  If $host_alias and $target_alias are different, =20
configure can find different compilers.  For example, if somebody runs

./configure --host=3Dpowerpc-linux --target=3Dpowerpc-linux-uclibc

and both powerpc-linux-gcc and powerpc-linux-uclibc-gcc are present in =20
$PATH, the former would be used for the host and the later for the =20
target.  Generally, if the user took care to specify different values, =20
we should take care not to ignore that.

ChangeLog:
         * configure.ac: Change the logic when we check for target tools.
         Do it when the target is specified and it's different from the
         specified value of the host.

--- configure.ac
+++ configure.ac
@@ -231,8 +231,8 @@
  AC_SUBST(TARGET_OBJ2ELF)
  AC_MSG_RESULT([$TARGET_OBJ2ELF])

-# For cross-compiling.
-if test "x$build" !=3D "x$host"; then
+# Find tools for the target.
+if test -n "$target_alias" && test "x$host_alias" !=3D "x$target_alias"; th=
en
    # XXX this depends on the implementation of autoconf!
    tmp_ac_tool_prefix=3D"$ac_tool_prefix"
    ac_tool_prefix=3D$target_alias-

--=20
Regards,
Pavel Roskin


