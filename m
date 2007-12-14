Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J33Mn-00009G-QU
	for mharc-grub-devel@gnu.org; Fri, 14 Dec 2007 00:45:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J33Mj-000050-W4
	for grub-devel@gnu.org; Fri, 14 Dec 2007 00:45:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J33Mi-0008VA-Q3
	for grub-devel@gnu.org; Fri, 14 Dec 2007 00:45:41 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J33Mi-0008UU-6x
	for grub-devel@gnu.org; Fri, 14 Dec 2007 00:45:40 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J33Mh-0007ri-Oq
	for grub-devel@gnu.org; Fri, 14 Dec 2007 00:45:39 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 14 Dec 2007 00:45:38 -0500
Received: from pool-71-175-123-81.phlapa.east.verizon.net
	(pool-71-175-123-81.phlapa.east.verizon.net [71.175.123.81]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 14 Dec 2007
	00:45:38 -0500
Message-ID: <20071214004538.pthqu4q1fooookwc@webmail.spamcop.net>
Date: Fri, 14 Dec 2007 00:45:38 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <1195873630.7449.8.camel@dv>
	<1196029564.26555.9.camel@localhost.localdomain>
	<1196072924.26555.13.camel@localhost.localdomain>
	<1196080540.13422.7.camel@dv>
	<1196081685.26555.25.camel@localhost.localdomain>
	<1196082387.14380.6.camel@dv> <20071212154534.GB8783@thorin>
In-Reply-To: <20071212154534.GB8783@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Lubomir Kundrak <lkundrak@redhat.com>
Subject: Re: [PATCH] Fix for linker build ID in Fedora 8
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
X-List-Received-Date: Fri, 14 Dec 2007 05:45:43 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> Is this fixed now?

P.S.  Actually, I realize now that the fix I applied wasn't the best =20
approach.  The issue is with objcopy, not with ld, and should be =20
addressed with objcopy flags.  It can be gone with objcopy flags (-R =20
.note.gnu.build-id) without any tests, whereas ld needs to be tested =20
for --build-id=3Dnone support.  And even if the build ID is only useful =20
for the executables in Fedora, there is no need to strip it from the =20
temporary files that are processed by objcopy.

I considered both patches and chose the "least intrusive" one based on =20
the patch size, which wasn't a good idea.

I also assumed that "-R .note.gnu.build-id" should be added to strip =20
invocations, not only to objcopy.  While it could be a good idea, =20
there is no harm other than wasting a few bytes in having build ID on =20
modules.  The issue could be addressed separately.  Maybe there are =20
more sections to strip in the module files.

It's only the *.img files that are mangled beyond recognition if the =20
build ID is not stripped, and it's entirely an objcopy bug.  Strip =20
does the right thing.

I'm not trying to deal with the native x86_64 patch here.  It's a =20
separate issue with the objcopy test.  It may be another objcopy bug.  =20
It may warrant introducing OBJCOPY_FLAGS to hold the increasing number =20
of objcopy flags.  But it's out of scope for now.

Please consider this patch.  In case it's mangled, I put a copy to =20
http://red-bean.com/proski/grub/grub2-objcopy-f8.diff

Index: ChangeLog
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/ChangeLog,v
retrieving revision 1.452
diff -u -p -r1.452 ChangeLog
--- ChangeLog=0925 Nov 2007 02:01:29 -0000=091.452
+++ ChangeLog=0914 Dec 2007 05:31:11 -0000
@@ -1,3 +1,11 @@
+2007-12-14  Pavel Roskin  <proski@gnu.org>
+
+=09* configure.ac: Revert previous patch.
+=09* aclocal.m4: Likewise.  Instead, strip build ID when calling
+=09objcopy.  It's a bug in objcopy, and should be worked around in
+=09objcopy.
+=09* genmk.rb: Strip build ID when calling objcopy.
+
  2007-11-24  Pavel Roskin  <proski@gnu.org>

  =09* configure.ac: Test if '--build-id=3Dnone' is supported by the
Index: aclocal.m4
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/aclocal.m4,v
retrieving revision 1.7
diff -u -p -r1.7 aclocal.m4
--- aclocal.m4=0925 Nov 2007 02:01:30 -0000=091.7
+++ aclocal.m4=0914 Dec 2007 05:31:11 -0000
@@ -61,7 +61,7 @@ for link_addr in 2000 8000 7C00; do
    else
      AC_MSG_ERROR([${CC-cc} cannot link at address $link_addr])
    fi
-  if AC_TRY_COMMAND([${OBJCOPY-objcopy} -O binary conftest.exec =20
conftest]); then :
+  if AC_TRY_COMMAND([${OBJCOPY-objcopy} -O binary -R =20
.note.gnu.build-id conftest.exec conftest]); then :
    else
      AC_MSG_ERROR([${OBJCOPY-objcopy} cannot create binary files])
    fi
Index: configure.ac
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/configure.ac,v
retrieving revision 1.40
diff -u -p -r1.40 configure.ac
--- configure.ac=0925 Nov 2007 02:01:30 -0000=091.40
+++ configure.ac=0914 Dec 2007 05:31:12 -0000
@@ -229,16 +229,6 @@ if test "x$target_m32" =3D x1; then
    TARGET_LDFLAGS=3D"$TARGET_LDFLAGS -m32"
  fi

-AC_MSG_CHECKING([whether the linker accepts `--build-id=3Dnone'])
-save_LDFLAGS=3D"$LDFLAGS"
-LDFLAGS=3D"$LDFLAGS -Wl,--build-id=3Dnone"
-AC_TRY_LINK(, , build_id_flag=3Dyes, build_id_flag=3Dno)
-AC_MSG_RESULT([$build_id_flag])
-LDFLAGS=3D"$save_LDFLAGS"
-if test "x$build_id_flag" =3D xyes; then
-  TARGET_LDFLAGS=3D"$TARGET_LDFLAGS -Wl,--build-id=3Dnone"
-fi
-
  #
  # Compiler features.
  #
Index: genmk.rb
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/genmk.rb,v
retrieving revision 1.29
diff -u -p -r1.29 genmk.rb
--- genmk.rb=0920 Oct 2007 18:32:17 -0000=091.29
+++ genmk.rb=0914 Dec 2007 05:31:12 -0000
@@ -57,7 +57,7 @@ class Image
  MOSTLYCLEANFILES +=3D #{deps_str}

  #{@name}: #{exe}
-=09$(OBJCOPY) -O binary -R .note -R .comment $< $@
+=09$(OBJCOPY) -O binary -R .note -R .comment -R .note.gnu.build-id $< $@

  #{exe}: #{objs_str}
  =09$(TARGET_CC) -o $@ $^ $(TARGET_LDFLAGS) $(#{prefix}_LDFLAGS)

--=20
Regards,
Pavel Roskin


