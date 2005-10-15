Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EQv6Q-000306-9f
	for mharc-grub-devel@gnu.org; Sat, 15 Oct 2005 19:06:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EQv6N-0002zt-1c
	for grub-devel@gnu.org; Sat, 15 Oct 2005 19:06:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EQv6L-0002zO-3U
	for grub-devel@gnu.org; Sat, 15 Oct 2005 19:06:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EQv6K-0002zJ-JH
	for grub-devel@gnu.org; Sat, 15 Oct 2005 19:06:04 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EQv6K-0004Uh-Ap
	for grub-devel@gnu.org; Sat, 15 Oct 2005 19:06:04 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9FN61ci000353
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 00:06:03 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EQv6G-0000gj-Ba
	for grub-devel@gnu.org; Sun, 16 Oct 2005 00:06:00 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sun, 16 Oct 2005 00:06:00 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 16 Oct 2005 00:05:46 +0100
User-Agent: KMail/1.8.2
References: <200510150147.45096.T.E.Baldwin99@members.leeds.ac.uk>
	<200510152055.13526.T.E.Baldwin99@members.leeds.ac.uk>
	<877jceh57n.fsf@student.han.nl>
In-Reply-To: <877jceh57n.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart4973683.PYn4RUvoFX";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510160005.57477.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: gzio is broken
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
X-List-Received-Date: Sat, 15 Oct 2005 23:06:07 -0000

--nextPart4973683.PYn4RUvoFX
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Saturday 15 Oct 2005 21:53, Marco Gerards wrote:
> Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:
> > On Saturday 15 Oct 2005 18:34, Yoshinori K. Okuji wrote:
> >> On Saturday 15 October 2005 10:07 am, Yoshinori K. Okuji wrote:
> >> > > Problem 2: Reading gzip files all at once results in corruption of
> >> > > the data. It can be exposed by this patch:
> >> >
> >> > Can you investigate this problem?
> >>
> >> I don't see any problem on my laptop (i386). So this might be specific
> >> to ARM.
> >
> > It isn't, the problem shows up on my i386 desktop in grub-emu. On i386 =
at
> > least, it shows up with a clean source + patch from my last email:
> >
> > grub> cmp /grub2-20051007.tar /grub2-20051007.tar.gz
> > Compare `/grub2-20051007.tar' and `/grub2-20051007.tar.gz':
> > Differ at the offset 65536: 0x63 [/grub2-20051007.tar], 0x0
> > [/grub2-20051007.tar.gz]
>
> This could even be a filesystem bug or disk bug.  Can you try copying
> these files so two new files are created and compare those.  In that
> case you could see if the difference is on the same position.

That was a fat filesystem. The only common filesystem so far is Linux Riese=
rFS=20
and software raid. So I copied the gzipped files over to the Filecore FS on=
=20
the RiscPC, and uncompressed them there. Still an incorrect zero at byte=20
65536.

It often crashes on both systems, but not when running under valgrind.

=46inally, valgrind points out a problem in grub_gzio_read:

=3D=3D2456=3D=3D
=3D=3D2456=3D=3D Invalid read of size 1
=3D=3D2456=3D=3D    at 0x8057522: memcpy (misc.c:43)
=3D=3D2456=3D=3D    by 0x8054826: grub_gzio_read (gzio.c:1200)
=3D=3D2456=3D=3D    by 0x8056D2C: grub_file_read (file.c:125)
=3D=3D2456=3D=3D    by 0x8049832: grub_cmd_cmp (cmp.c:68)
=3D=3D2456=3D=3D    by 0x805B51F: grub_command_execute (command.c:252)
=3D=3D2456=3D=3D    by 0x805AF93: grub_cmdline_run (cmdline.c:163)
=3D=3D2456=3D=3D    by 0x805C821: grub_normal_execute (main.c:490)
=3D=3D2456=3D=3D    by 0x805CA6D: grub_enter_normal_mode (main.c:302)
=3D=3D2456=3D=3D    by 0x805CAF8: grub_rescue_cmd_normal (main.c:512)
=3D=3D2456=3D=3D    by 0x8059910: grub_enter_rescue_mode (rescue.c:591)
=3D=3D2456=3D=3D    by 0x8060485: main (grub-emu.c:228)
=3D=3D2456=3D=3D  Address 0x1BA46363 is 3683 bytes inside a block of size 4=
096 free'd
=3D=3D2456=3D=3D    at 0x1B9003C3: free (vg_replace_malloc.c:235)
=3D=3D2456=3D=3D    by 0x805570A: grub_disk_read (disk.c:454)
=3D=3D2456=3D=3D    by 0x804C3A0: grub_fat_read_data (fat.c:373)
=3D=3D2456=3D=3D    by 0x804CB81: grub_fat_read (fat.c:720)
=3D=3D2456=3D=3D    by 0x8056D2C: grub_file_read (file.c:125)
=3D=3D2456=3D=3D    by 0x8053DF2: grub_gzio_open (gzio.c:209)
=3D=3D2456=3D=3D    by 0x8053ED7: grub_gzfile_open (gzio.c:1158)
=3D=3D2456=3D=3D    by 0x804973D: grub_cmd_cmp (cmp.c:49)
=3D=3D2456=3D=3D    by 0x805B51F: grub_command_execute (command.c:252)
=3D=3D2456=3D=3D    by 0x805AF93: grub_cmdline_run (cmdline.c:163)
=3D=3D2456=3D=3D    by 0x805C821: grub_normal_execute (main.c:490)
=3D=3D2456=3D=3D    by 0x805CA6D: grub_enter_normal_mode (main.c:302)
=3D=3D2456=3D=3D
=3D=3D2456=3D=3D More than 30000 total errors detected.  I'm not reporting =
any more.
=3D=3D2456=3D=3D Final error counts will be inaccurate.  Go fix your progra=
m!

=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart4973683.PYn4RUvoFX
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDUYtVjXSPyZ9/z+QRAlCTAJ0SVfuE58m++oPS5BijccnbMWQefQCeINm2
D6rmrfdXCCH76RQS/usuyeM=
=h4Uk
-----END PGP SIGNATURE-----

--nextPart4973683.PYn4RUvoFX--


