Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EbP3r-00064t-Md
	for mharc-grub-devel@gnu.org; Sun, 13 Nov 2005 16:06:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EbP3p-000649-KF
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:06:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EbP3n-00063F-Hw
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:06:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EbP3n-00063C-EF
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:06:47 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EbP3m-0006Rc-BR
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:06:47 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	jADL6eci013246
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 21:06:41 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EbP3f-0007v9-8s
	for grub-devel@gnu.org; Sun, 13 Nov 2005 21:06:39 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sun, 13 Nov 2005 21:06:39 +0000 (GMT)
To: grub-devel@gnu.org
Date: Sun, 13 Nov 2005 21:06:31 +0000
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2336667.AW6pHQnxdO";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200511132106.37668.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Support for including *.mk files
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
X-List-Received-Date: Sun, 13 Nov 2005 21:06:49 -0000

--nextPart2336667.AW6pHQnxdO
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Since having to edit 4 rmk files every time a system independent change is =
made
is a bit silly, here is a patch to allow the common rules to be split off to
a shared file.  I will submit a patch to do so later.

Also I add ".DELETE_ON_ERROR:" to make make delete targets if there is an
error building them.



2005-11-13  Timothy Baldwin  <T.E.Baldwin99@members.leeds.ac.uk>

        Support including *.mk files.  Fix filename collisions.
	Better cleanup on build errors.

	* genmk.rb: Fixed list rules moved to Makefile.in. Recognise
	appending to variables with "+=3D".
	(PModule): Use full pathname to generate *.lst filenames.

	* Makefile.in: Fixed list rules moved from genmk.rb.
	(.DELETE_ON_ERROR): New special target.


diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x '*.rej' -x CVS grub2-split1/Makefile.in grub2-split2/Makefile.in
=2D-- grub2-split1/Makefile.in	2005-08-08 20:41:00.000000000 +0100
+++ grub2-split2/Makefile.in	2005-10-22 20:25:44.000000000 +0100
@@ -100,6 +100,18 @@ include $(srcdir)/conf/$(host_cpu)-$(hos
=20
 ### General targets.
=20
+CLEANFILES +=3D moddep.lst command.lst fs.lst
+pkgdata_DATA +=3D moddep.lst command.lst fs.lst
+moddep.lst: $(DEFSYMFILES) $(UNDSYMFILES) genmoddep
+	cat $(DEFSYMFILES) /dev/null | ./genmoddep $(UNDSYMFILES) > $@ \
+	  || (rm -f $@; exit 1)
+
+command.lst: $(COMMANDFILES)
+	cat $^ /dev/null | sort > $@
+
+fs.lst: $(FSFILES)
+	cat $^ /dev/null | sort > $@
+
 all-local: $(PROGRAMS) $(DATA) $(SCRIPTS) $(MKFILES)
=20
 install: install-local
@@ -241,3 +253,5 @@ config.status: configure
=20
 # Prevent an overflow.
 .NOEXPORT:
+
+.DELETE_ON_ERROR:
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x '*.rej' -x CVS grub2-split1/genmk.rb grub2-split2/genmk.rb
=2D-- grub2-split1/genmk.rb	2005-10-15 08:44:39.000000000 +0100
+++ grub2-split2/genmk.rb	2005-10-22 20:25:44.000000000 +0100
@@ -141,8 +141,8 @@ UNDSYMFILES +=3D #{undsym}
 " + objs.collect_with_index do |obj, i|
       src =3D sources[i]
       fake_obj =3D File.basename(src).suffix('o')
=2D      command =3D 'cmd-' + fake_obj.suffix('lst')
=2D      fs =3D 'fs-' + fake_obj.suffix('lst')
+      command =3D 'cmd-' + obj.suffix('lst')
+      fs =3D 'fs-' + obj.suffix('lst')
       dep =3D deps[i]
       flag =3D if /\.c$/ =3D~ src then 'CFLAGS' else 'ASFLAGS' end
       dir =3D File.dirname(src)
@@ -314,7 +314,7 @@ while l =3D gets
   unless cont
     s.gsub!(/\\\n/, ' ')
    =20
=2D    if /^([a-zA-Z0-9_]+)\s*=3D\s*(.*?)\s*$/ =3D~ s
+    if /^([a-zA-Z0-9_]+)\s*\+?=3D\s*(.*?)\s*$/ =3D~ s
       var, args =3D $1, $2
=20
       if var =3D~ /^([a-zA-Z0-9_]+)_([A-Z]+)$/
@@ -367,14 +367,3 @@ while l =3D gets
  =20
 end
=20
=2Dputs "CLEANFILES +=3D moddep.lst command.lst fs.lst"
=2Dputs "pkgdata_DATA +=3D moddep.lst command.lst fs.lst"
=2Dputs "moddep.lst: $(DEFSYMFILES) $(UNDSYMFILES) genmoddep"
=2Dputs "	cat $(DEFSYMFILES) /dev/null | ./genmoddep $(UNDSYMFILES) > $@ \\"
=2Dputs "	  || (rm -f $@; exit 1)"
=2Dputs ""
=2Dputs "command.lst: $(COMMANDFILES)"
=2Dputs "	cat $^ /dev/null | sort > $@"
=2Dputs ""
=2Dputs "fs.lst: $(FSFILES)"
=2Dputs "	cat $^ /dev/null | sort > $@"

=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart2336667.AW6pHQnxdO
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDd6rdjXSPyZ9/z+QRAi06AJ4/ufpfapY5btQeKC5/3LuJr7yS2ACg1Sm+
sAnpKedOBSURDewnbLzA9qU=
=NAKF
-----END PGP SIGNATURE-----

--nextPart2336667.AW6pHQnxdO--


