Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CXURh-0008Gg-Ey
	for mharc-grub-devel@gnu.org; Thu, 25 Nov 2004 19:58:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CXURf-0008GO-BR
	for grub-devel@gnu.org; Thu, 25 Nov 2004 19:58:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CXURe-0008Fl-4E
	for grub-devel@gnu.org; Thu, 25 Nov 2004 19:58:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CXURe-0008Fi-1n
	for grub-devel@gnu.org; Thu, 25 Nov 2004 19:58:42 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CXUHS-0003y7-9A
	for grub-devel@gnu.org; Thu, 25 Nov 2004 19:48:10 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	iAQ0m7nG021707
	(version=TLSv1/SSLv3 cipher=RC4-SHA bits=128 verify=NO)
	for <grub-devel@gnu.org>; Fri, 26 Nov 2004 00:48:08 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.34)
	id 1CXUHO-0002Ah-Bt
	for grub-devel@gnu.org; Fri, 26 Nov 2004 00:48:06 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Fri, 26 Nov 2004 00:48:05 +0000 (GMT)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 26 Nov 2004 00:47:45 +0000
User-Agent: KMail/1.7
References: <200411231701.07309.T.E.Baldwin99@members.leeds.ac.uk>
	<87act8jvdb.fsf@marco.marco-g.com>
In-Reply-To: <87act8jvdb.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1571782.5NhxSRFVLA";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200411260047.59184.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Sender: Timothy Baldwin <tim@majoroak.f2s.com>
Subject: Re: RISC OS port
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
X-List-Received-Date: Fri, 26 Nov 2004 00:58:43 -0000

--nextPart1571782.5NhxSRFVLA
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Tuesday 23 Nov 2004 18:03, Marco Gerards wrote:
> Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:
> > During the past few months I have been working on a port to RISC OS an
> > ARM processors. It has reached the point where it can boot Linux, and I=
MO
> > is nearly ready to be included in CVS. It does not support to booting of
> > compressed Linux kernels as the decompression code has not been updated
> > to the new parameter passing convention.
>
> That is really nice!  Can you get the GRUB menu to work, etc?

I can't get menu to work on PC, grub-emu (which crashes), or RISC OS. I've=
=20
tried with clean CVS source.

> How about module loading?  I noticed you wrote some code for that
> too...

Works. Not yet tested on processors with separate instruction and data cach=
es,=20
as I don't have any.

> I noticed you used a lot of assembler.  Isn't it possible to minimize
> the use of assembler somehow?  If that is not possible, no problem.

I've rewritten the RISC OS filesystem access code to use the C library, and=
=20
I've rewritten some of the console code in C.

>
> > It includes support to access filesystems though the RISC OS filesystem
> > API, which error numbers should be returned in case of an error?
>
> I remember a discussion about this...  I noticed you implemented some
> disk access code.  Is it possible to access GNU/Linux partitions?

Not on the standard IDE interface, on a disc shared with RISC OS, because a=
=20
partition module has yet to be written.=20

> Is it possible to write support for the filesystem used on RISC OS?  I
> can help you with that, if you want that.

Attempting to use a filesystem handler within Grub would be unreliable due =
the=20
filesystem also being mounted read/write.

> > The other ends which need tidying up before inclusion in CVS are:
> > Write a changelog
> > Fix copyright notices

Still to do.

> > Write support for ARMv4 (eg. StrongARM) and ARMv5 processors (eg.
> > XScale). Fix the arrow keys

Done. And ARMv6 processors hopefully.

> Nice.  Can you please split up the patch somehow?=20

I'll remove the module loader fixes I have already submitted.
I'll separate out the changes to the existing files, and the Linux loader.

The majority of can't be easily split up into independent patches. Shall I=
=20
split them up into a set of patches which have to be applied together?

> And please make sure you follow the GCS.

include/grub/arm/linux_setup.h is an unmodified file from Linux 2.6.9=20
(include/asm-arm/setup.h).

Uppercase is used thoughout for the name of RISC OS, as "risc_os" could be=
=20
interpreted as a reference to the operating system called "riscos".

May I use the standard names for (ROM resident) C library globals?

May the official RISC OS system call names in include/grub/arm/RISC_OS/swis=
=2Eh=20
stay? The file is only included in assembler, and to change the names would=
=20
be confusing.

Apart from a lack of comments and a few lower case macros, is there anythin=
g=20
which obviously needs fixing?

> > What codes should the arrow keys return? The openfirmware and PC drivers
> > disagree.
>
> Perhaps it will be easier if there is one file that defines the
> available keys.  Now it is arch dependent.  Anyway, I remember there
> is some room for improvement...

I'll copy Open Firmware for now.

> > Possibly support attaching modules to the kernel.
>
> Attaching modules to the kernel?

Like grub-mkimage does on PCs.

=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    Victory to the iraqi resistance!

--nextPart1571782.5NhxSRFVLA
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iD8DBQBBpn0/jXSPyZ9/z+QRAtXUAJ4iUcQCjx+CxhFXwdLgJYnIvu8uDwCfSyr+
vDqECP0E5NfvgEIYsZGLdnI=
=6MNu
-----END PGP SIGNATURE-----

--nextPart1571782.5NhxSRFVLA--


