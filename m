Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IAjNF-0003FW-D0
	for mharc-grub-devel@gnu.org; Tue, 17 Jul 2007 05:29:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IAjNC-0003EF-Q5
	for grub-devel@gnu.org; Tue, 17 Jul 2007 05:29:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IAjNA-0003Ds-Oo
	for Grub-devel@gnu.org; Tue, 17 Jul 2007 05:29:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IAjNA-0003Di-9u
	for Grub-devel@gnu.org; Tue, 17 Jul 2007 05:29:36 -0400
Received: from barmail1.idig.net ([64.34.111.254])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kevin@lacqui.com>) id 1IAjN9-0005bV-Q9
	for Grub-devel@gnu.org; Tue, 17 Jul 2007 05:29:36 -0400
Received: from nweb1.idig.net (nweb1.idig.net [216.187.70.70])
	by barmail1.idig.net (Spam Firewall) with ESMTP id 92B8270B34F
	for <Grub-devel@gnu.org>; Tue, 17 Jul 2007 02:29:34 -0700 (PDT)
Received: from blk-138-49-15.eastlink.ca ([24.138.49.15]
	helo=lacqui.lacqui.com) by nweb1.idig.net with esmtp (Exim 4.63)
	(envelope-from <kevin@lacqui.com>) id 1IAjN7-0002Oe-F6
	for Grub-devel@gnu.org; Tue, 17 Jul 2007 02:29:34 -0700
Received: from localhost (localhost [127.0.0.1])
	by lacqui.lacqui.com (Postfix) with SMTP id 3446C6C00A2
	for <Grub-devel@gnu.org>; Tue, 17 Jul 2007 06:29:31 -0300 (ADT)
Date: Tue, 17 Jul 2007 06:29:25 -0300
From: Kevin Lacquement <kevin@lacqui.com>
To: Grub-devel@gnu.org
Message-Id: <20070717062925.c67ff003.kevin@lacqui.com>
X-Mailer: Sylpheed 2.4.3 (GTK+ 2.10.13; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg="PGP-SHA1";
	boundary="Signature=_Tue__17_Jul_2007_06_29_25_-0300_QfyDvPewyZWmzfEi"
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - nweb1.idig.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - lacqui.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-kernel: Linux 2.4-2.6
Cc: 
Subject: [PATCH] Build issues with parallel make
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
X-List-Received-Date: Tue, 17 Jul 2007 09:29:39 -0000

--Signature=_Tue__17_Jul_2007_06_29_25_-0300_QfyDvPewyZWmzfEi
Content-Type: multipart/mixed;
	boundary="Multipart=_Tue__17_Jul_2007_06_29_25_-0300_ObdT+QA0B65grnUo"


--Multipart=_Tue__17_Jul_2007_06_29_25_-0300_ObdT+QA0B65grnUo
Content-Type: text/plain; charset=US-ASCII
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Greetings all,

A bug was recently filed on Gentoo (https://bugs.gentoo.org/show_bug.cgi?id=
=3D185361), showing that for a parallel make headers aren't necessarily bui=
lt before their object files.  I didn't look much into the problem, I just =
made a quick band-aid patch, which only handles the reported problem but it=
 could probably bear some looking into.

Cheers,
Kevin Lacquement

--Multipart=_Tue__17_Jul_2007_06_29_25_-0300_ObdT+QA0B65grnUo
Content-Type: text/x-patch;
 name="grub-1.95-headers.patch"
Content-Disposition: attachment;
 filename="grub-1.95-headers.patch"
Content-Transfer-Encoding: quoted-printable

diff -ru grub-1.95.clean/conf/i386-pc.mk grub-1.95/conf/i386-pc.mk
--- grub-1.95.clean/conf/i386-pc.mk	2007-07-16 11:39:47.000000000 -0300
+++ grub-1.95/conf/i386-pc.mk	2007-07-16 11:49:25.000000000 -0300
@@ -739,7 +739,7 @@
 	$(CC) -Iutil -I$(srcdir)/util $(CPPFLAGS) $(CFLAGS) -DGRUB_UTIL=3D1 $(gru=
b_emu_CFLAGS) -MD -c -o $@ $<
 -include grub_emu-util_console.d
=20
-grub_emu-util_grub_emu.o: util/grub-emu.c
+grub_emu-util_grub_emu.o: util/grub-emu.c grub_modules_init.h
 	$(CC) -Iutil -I$(srcdir)/util $(CPPFLAGS) $(CFLAGS) -DGRUB_UTIL=3D1 $(gru=
b_emu_CFLAGS) -MD -c -o $@ $<
 -include grub_emu-util_grub_emu.d
=20

--Multipart=_Tue__17_Jul_2007_06_29_25_-0300_ObdT+QA0B65grnUo--

--Signature=_Tue__17_Jul_2007_06_29_25_-0300_QfyDvPewyZWmzfEi
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.5 (GNU/Linux)

iD8DBQFGnIv7r4p8oOjnnKARAhfjAJ0dXnqvdZj2Lkqn8rdLzCtMJXj0+ACfZPRb
COBGjTxbDJbIovLWeyIyzEo=
=DSl3
-----END PGP SIGNATURE-----

--Signature=_Tue__17_Jul_2007_06_29_25_-0300_QfyDvPewyZWmzfEi--


