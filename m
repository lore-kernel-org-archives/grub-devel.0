Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CGKQ6-0000sV-6b
	for mharc-grub-devel@gnu.org; Sat, 09 Oct 2004 12:50:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CGKQ3-0000rW-Pz
	for grub-devel@gnu.org; Sat, 09 Oct 2004 12:50:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CGKQ1-0000q0-E1
	for grub-devel@gnu.org; Sat, 09 Oct 2004 12:50:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CGKQ0-0000pq-Tw
	for grub-devel@gnu.org; Sat, 09 Oct 2004 12:50:05 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CGKIl-0003CJ-Kk
	for grub-devel@gnu.org; Sat, 09 Oct 2004 12:42:35 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	i99GgXnG001617
	(version=TLSv1/SSLv3 cipher=RC4-SHA bits=128 verify=NO)
	for <grub-devel@gnu.org>; Sat, 9 Oct 2004 17:42:34 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.34)
	id 1CGKIg-00057V-QN
	for grub-devel@gnu.org; Sat, 09 Oct 2004 17:42:32 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sat, 09 Oct 2004 17:42:30 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 9 Oct 2004 17:42:20 +0100
User-Agent: KMail/1.7
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1230050.vyWncltQAr";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200410091742.27861.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Sender: Timothy Baldwin <tim@majoroak.f2s.com>
Subject: [patch] Dynamic Loader Bugs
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
X-List-Received-Date: Sat, 09 Oct 2004 16:50:08 -0000

--nextPart1230050.vyWncltQAr
Content-Type: multipart/mixed;
  boundary="Boundary-01=_sTBaBQJfrw80/mW"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

--Boundary-01=_sTBaBQJfrw80/mW
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

1. Gcc 3.4 will delete the module initialization and finalisation functions=
 as=20
they appear to be unused.

2. grub_dl_load_file contains a null pointer dereference.

3. The modules contain common symbols, which the dynamic loader can't handl=
e.

4. The dynamic loader uses the size of common symbols as their address,=20
instead of returning an error.

Attached is a patch which fixes points 1 to 3.

2004-10-09  Timothy Baldwin  <T.E.Baldwin99@members.leeds.ac.uk>

        * include/grub/dl.h (GRUB_MOD_INIT): Changed __attribute__ ((unused=
))=20
        to __attribute__ ((used)).
        (GRUB_MOD_FINI): Likewise.
        * kern/dl.c (grub_dl_load_file): Fix null pointer dereference.
        * genmk.rb (PModule): Assign space to common symbols when
          linking modules.=20


=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    No to DRM/EUCD - hands off our computers!

--Boundary-01=_sTBaBQJfrw80/mW
Content-Type: text/x-diff;
  charset="us-ascii";
  name="dl.diff"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
	filename="dl.diff"

Index: genmk.rb
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/genmk.rb,v
retrieving revision 1.8
diff -u -r1.8 genmk.rb
=2D-- genmk.rb	4 Apr 2004 13:45:59 -0000	1.8
+++ genmk.rb	9 Oct 2004 15:31:20 -0000
@@ -117,12 +117,12 @@
=20
 #{@name}: #{pre_obj} #{mod_obj}
 	-rm -f $@
=2D	$(LD) -r -o $@ $^
+	$(LD) -r -d -o $@ $^
 	$(STRIP) --strip-unneeded -K grub_mod_init -K grub_mod_fini -R .note -R .=
comment $@
=20
 #{pre_obj}: #{objs_str}
 	-rm -f $@
=2D	$(LD) -r -o $@ $^
+	$(LD) -r -d -o $@ $^
=20
 #{mod_obj}: #{mod_src}
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(#{prefix}_CFLAGS) -c -o $@ $<
Index: include/grub/dl.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/include/grub/dl.h,v
retrieving revision 1.6
diff -u -r1.6 dl.h
=2D-- include/grub/dl.h	4 Apr 2004 13:46:00 -0000	1.6
+++ include/grub/dl.h	9 Oct 2004 15:31:21 -0000
@@ -26,13 +26,13 @@
 #include <grub/types.h>
=20
 #define GRUB_MOD_INIT	\
=2Dstatic void grub_mod_init (grub_dl_t mod) __attribute__ ((unused)); \
+static void grub_mod_init (grub_dl_t mod) __attribute__ ((used)); \
 static void \
 grub_mod_init (grub_dl_t mod)
=20
 #define GRUB_MOD_FINI	\
=2Dstatic void grub_mod_fini (void) __attribute__ ((unused)); \
+static void grub_mod_fini (void) __attribute__ ((used)); \
 static void \
 grub_mod_fini (void)
=20
 #define GRUB_MOD_NAME(name)	\
Index: kern/dl.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/kern/dl.c,v
retrieving revision 1.7
diff -u -r1.7 dl.c
=2D-- kern/dl.c	4 Apr 2004 13:46:01 -0000	1.7
+++ kern/dl.c	9 Oct 2004 15:31:21 -0000
@@ -548,6 +548,8 @@
     goto failed;
=20
   mod =3D grub_dl_load_core (core, size);
+  if (! mod) goto failed;
+ =20
   mod->ref_count =3D 0;
=20
  failed:

--Boundary-01=_sTBaBQJfrw80/mW--

--nextPart1230050.vyWncltQAr
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iD8DBQBBaBTzjXSPyZ9/z+QRAqcSAJoClbiCEXM5ccRuLfkO9skJ4xonFQCdEYE2
cVh+mPg9DS0hfB8U/npfg40=
=AOab
-----END PGP SIGNATURE-----

--nextPart1230050.vyWncltQAr--


