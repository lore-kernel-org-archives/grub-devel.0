Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CaXM1-0004mb-Rc
	for mharc-grub-devel@gnu.org; Sat, 04 Dec 2004 05:41:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CaXLz-0004lc-5r
	for grub-devel@gnu.org; Sat, 04 Dec 2004 05:41:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CaXLy-0004ku-2p
	for grub-devel@gnu.org; Sat, 04 Dec 2004 05:41:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CaXLx-0004ka-Mq
	for grub-devel@gnu.org; Sat, 04 Dec 2004 05:41:25 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CaXBs-0007YU-V7
	for grub-devel@gnu.org; Sat, 04 Dec 2004 05:31:01 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	iB4AUvnG020591
	(version=TLSv1/SSLv3 cipher=RC4-SHA bits=128 verify=NO)
	for <grub-devel@gnu.org>; Sat, 4 Dec 2004 10:30:59 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.34)
	id 1CaXBo-0001gg-C0
	for grub-devel@gnu.org; Sat, 04 Dec 2004 10:30:56 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sat, 04 Dec 2004 10:30:56 +0000 (GMT)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 4 Dec 2004 10:30:21 +0000
User-Agent: KMail/1.7.1
References: <200411231701.07309.T.E.Baldwin99@members.leeds.ac.uk>
	<200411271821.34605.T.E.Baldwin99@members.leeds.ac.uk>
	<87eki7ledn.fsf@marco.marco-g.com>
In-Reply-To: <87eki7ledn.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1293689.JXH47xzLL4";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200412041030.53638.T.E.Baldwin99@members.leeds.ac.uk>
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
X-List-Received-Date: Sat, 04 Dec 2004 10:41:27 -0000

--nextPart1293689.JXH47xzLL4
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Friday 03 Dec 2004 13:07, Marco Gerards wrote:
> Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:
>=20
> > On Saturday 27 Nov 2004 01:36, I wrote:
> >
> >> 1. Portability fixes and configure.ac changes.
> >
> > Here they are. However cross-compiling is broken in that
> > the utilities are only built for the build system, without
> > this patch they are only built for the host system. Either
> > way, the result is not a complete installation.
>=20
> Ok.  I really hope someone else can have a look at this because I
> don't know much about autoconf/automake, etc.  However, I am trying to
> comment on your code wherever I can.
>=20
> > I propose to solve this problem by running configure twice
> > when cross-compiling, once for the host, once for the build
> > system. This could be done by adding these make rules:
> >
> > build/%: build/Makefile
> >  cd build && $(MAKE) $*
> >  touch $@
> >
> > build/Makefile: $(srcdir)/configure
> >  cd build && $(srcdir)/configure --host=3D$(build) --target=3D$(host)
> >
> > Define BUILD to "build/" when cross compiling or to ""
> > when not cross-compiling and prefix use of the utilites
> > in makefiles with $(BUILD).
> >
> > Shall I do that?
>=20
> This does not look like a clean solution to me.

> Normally this is not=20
> required to do it like this, right?

The gcc package also uses multiple runs of configure.

You're right, genmoddep does not require the services of configure,
but then why was support for checking the build system compiler
added to configure.ac?

I suggest removing that support, and only use BUILD_CC for compiling
genmoddep. Support for building cross versions of the tools could be
retained by supporting configure's --target option.=20

But for more complicated cases requiring the use of different toolchains,
(eg a Windows CE port of GRUB, or a Windows (ME) port of grub-setup) I
still recommend running configure multiple times.


>=20
> Can you please make a changelog entry for this patch?

Will do.

> > +if test "x$host_cpu" =3D xarm; then
> > +  AC_PATH_PROG(PERL, perl)
> > +fi
> > +
>=20
> Why do you need perl?

A perl program is used to convert the list of machine names=20
and numbers from Linux.


> > +    GRUB_ERR_FILE_CLOSE_ERROR,
> > +    GRUB_ERR_FILE_OPEN_ERROR,
> > +    GRUB_ERR_DIR_READ_ERROR
>=20
> When are these errors triggered, btw?

When the corresponding RISC OS system call returns an error.

> Can't you use GRUB_ERR_BAD_FS=20
> or GRUB_FS_BAD_FILE_TYPE instead?

The error is probably not one of those, and could almost anything.


=20
> > +void *EXPORT_FUNC(memcpy) (void *dest, const void *src, grub_size_t n);
> > +void *EXPORT_FUNC(memset) (void *s, int c, grub_size_t n);
>=20
> Why do you want to do this?  Can't you just use grub_memcpy and
> grub_memset instead?

They are called implictally by gcc.

> > -#define FUNCTION(x) .globl EXT_C(x) ; .type EXT_C(x), @function ; EXT_=
C(x):
> > -#define VARIABLE(x) .globl EXT_C(x) ; .type EXT_C(x), @object ; EXT_C(=
x):
> > +#define FUNCTION(x) .globl EXT_C(x) ; .type EXT_C(x), "function" ; EXT=
_C(x):
> > +#define VARIABLE(x) .globl EXT_C(x) ; .type EXT_C(x), "object" ; EXT_C=
(x):
>=20
> Can you please explain this change?

"@" marks the start of a comment in ARM GNU as syntax, producing a syntax
error. I expect double quotes to work for all architures. Tested on x86 and=
 PowerPC.

> >  }
> > +
> >  void *memmove (void *dest, const void *src, grub_size_t n)
> >    __attribute__ ((alias ("grub_memmove")));
> > +
>=20
> Please watch out with adding white lines.

IMO, there should be white space there to make it more readable.

> Does GRUB 2 still work on the PC after this patch is committed?

Yes
>=20
> Thanks,
> Marco
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20

=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    Victory to the iraqi resistance!

--nextPart1293689.JXH47xzLL4
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iD4DBQBBsZHdjXSPyZ9/z+QRAjCpAJjrikVqjFe+OegFjloxlySy9fE3AKCHP0E9
uZ2nkChEQb7cCJmU03RRUg==
=DAne
-----END PGP SIGNATURE-----

--nextPart1293689.JXH47xzLL4--


