Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EJHhS-0006nG-G1
	for mharc-grub-devel@gnu.org; Sat, 24 Sep 2005 17:36:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EJHhO-0006kx-Hr
	for grub-devel@gnu.org; Sat, 24 Sep 2005 17:36:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EJHhK-0006i6-6r
	for grub-devel@gnu.org; Sat, 24 Sep 2005 17:36:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EJHhJ-0006en-5W
	for grub-devel@gnu.org; Sat, 24 Sep 2005 17:36:41 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EJHfJ-0004Kx-1M
	for grub-devel@gnu.org; Sat, 24 Sep 2005 17:34:37 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j8OLYSci006366
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 24 Sep 2005 22:34:30 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.52)
	id 1EJHf9-0007pp-CX
	for grub-devel@gnu.org; Sat, 24 Sep 2005 22:34:27 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sat, 24 Sep 2005 22:34:27 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 24 Sep 2005 22:34:26 +0100
User-Agent: KMail/1.8.2
References: <200509101559.06885.T.E.Baldwin99@members.leeds.ac.uk>
	<87br2mlb09.fsf@student.han.nl>
In-Reply-To: <87br2mlb09.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1277132.VSbLcW1HUS";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200509242234.26330.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: I'm back (RISC OS port)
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
X-List-Received-Date: Sat, 24 Sep 2005 21:36:47 -0000

--nextPart1277132.VSbLcW1HUS
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Wednesday 21 Sep 2005 16:02, Marco Gerards wrote:

> I'd like to start working on that this weekend, if I can find the time
> for that...

I have received a bug report concerning it's failure to build, which
I missed due to my installation of binutils being broken.=20

Here is the fix:

diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-arm-clean/kern/arm/RISC_OS/startup.S grub2-arm/kern/arm/=
RISC_OS/startup.S
=2D-- grub2-arm-clean/kern/arm/RISC_OS/startup.S	2005-09-24 20:49:04.000000=
000 +0100
+++ grub2-arm/kern/arm/RISC_OS/startup.S	2005-09-24 21:13:31.000000000 +0100
@@ -264,6 +264,10 @@ FUNCTION(grub_arch_sync_caches)
 	swi	X(OS_SynchroniseCodeAreas)
 	mov	pc, lr
=20
+rc5pc_off:
+	.asciz	"%rc5pc off"
+	.align
+
 FUNCTION(grub_reboot)
 	adr	r0, rc5pc_off
 	swi	X(OS_CLI)


BTW, it is already being packaged for the ARM port of slackware.

=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart1277132.VSbLcW1HUS
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQBDNcZijXSPyZ9/z+QRAjqZAJ9ReXaMOlZamkbd+IUClMceDQ0O6ACfT02L
DtGzPyCqj/9rIiobCCpYups=
=XoGw
-----END PGP SIGNATURE-----

--nextPart1277132.VSbLcW1HUS--


