Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CXrff-0007Pf-JX
	for mharc-grub-devel@gnu.org; Fri, 26 Nov 2004 20:46:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CXrfc-0007PY-El
	for grub-devel@gnu.org; Fri, 26 Nov 2004 20:46:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CXrfb-0007PM-US
	for grub-devel@gnu.org; Fri, 26 Nov 2004 20:46:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CXrfb-0007PJ-R1
	for grub-devel@gnu.org; Fri, 26 Nov 2004 20:46:39 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CXrVz-0007zL-Bm
	for grub-devel@gnu.org; Fri, 26 Nov 2004 20:36:43 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	iAR1adnG028340
	(version=TLSv1/SSLv3 cipher=RC4-SHA bits=128 verify=NO)
	for <grub-devel@gnu.org>; Sat, 27 Nov 2004 01:36:40 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.34)
	id 1CXrVu-0008U9-2J
	for grub-devel@gnu.org; Sat, 27 Nov 2004 01:36:38 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sat, 27 Nov 2004 01:36:37 +0000 (GMT)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 27 Nov 2004 01:36:16 +0000
User-Agent: KMail/1.7
References: <200411231701.07309.T.E.Baldwin99@members.leeds.ac.uk>
	<200411260047.59184.T.E.Baldwin99@members.leeds.ac.uk>
	<87sm6wrk0a.fsf@marco.marco-g.com>
In-Reply-To: <87sm6wrk0a.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart4552226.t3xckJWKUE";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200411270136.33598.T.E.Baldwin99@members.leeds.ac.uk>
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
X-List-Received-Date: Sat, 27 Nov 2004 01:46:40 -0000

--nextPart4552226.t3xckJWKUE
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Friday 26 Nov 2004 10:18, Marco Gerards wrote:
> Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:
> > On Tuesday 23 Nov 2004 18:03, Marco Gerards wrote:


> > Attempting to use a filesystem handler within Grub would be unreliable
> > due the filesystem also being mounted read/write.
>
> Usually a filesystem is still usable readonly when it is mounted rw.
> This is the same as it is for grub-emu, for example.

The auto-defragment feature makes FileCore/ADFS, the main disc-based=20
filesystem of RISC OS, one of the exceptions.

> And I assume=20
> some filesystems are not mounted, like the ext2 partitions or so.
>
> >> Nice.  Can you please split up the patch somehow?
> >
> > I'll remove the module loader fixes I have already submitted.
> > I'll separate out the changes to the existing files, and the Linux
> > loader.
>
> Ok, that sounds nice.  You could even do the same for the filesystem
> and disk stuff, for example.  As far as I am concerned it does not
> have to work after the first commit, as long as it doesn't break
> anything.  I wonder how the other developers think about that.

Here is the split I propose:

0. Dynamic loader fixes.
1. Portability fixes and configure.ac changes.
2. Console and core features, so that rescue mode works.
3. Disc support.
4. Filesystem API support.
5. Physical memory abstraction layer and RISC OS shutdown.
6. Hardware identification.
7. Linux loader.

> > The majority of can't be easily split up into independent patches. Shall
> > I split them up into a set of patches which have to be applied together?
>
> That would not make much sense, I think.

In the sense that the RISC OS port wouldn't compile if only some of them we=
re=20
applied.

> > May I use the standard names for (ROM resident) C library globals?
>
> Can you give an example of what you mean with that?

The RISC OS shared C library does not export its globals by name, instead t=
he=20
functions are accessed by a table of branch instructions in the client's (e=
g=20
GRUB) bss section. Likewise the C library's static data (including errno,=20
stdin, stdout, etc) also resides in the client's bss area and is accessed b=
y=20
the C library via a pointer in a register.

Normally the C library is used by linking the client with the library stubs=
=20
which provide the binding between the names of globals and their addresses.=
=20
GRUB does not use the stubs because:

1. They are in AOF instead of ELF.
2. None of the free stubs support using an old library with code compiled t=
o=20
the new ABI (APCS-32). The old ABI (APCS-26) does not work on new processor=
s.
3. It would be an unreasonable build time dependncy.

Instead part of functionality of the stubs is included in=20
kern/arm/RISC_OS/startup.S, as such we are free to choose which names we us=
e=20
for them. For clairity I suggest we use the standard names, as opposed to=20
prefixing the names with grub_RISC_OS_ or simular.

GRUB uses the following functions from the C library at the moment:
malloc
free
realloc
fopen
fclose
fread
fseek
ftell


>
> > May the official RISC OS system call names in
> > include/grub/arm/RISC_OS/swis.h stay? The file is only included in
> > assembler, and to change the names would be confusing.
>
> Is it a copyrighted file which was not written by you?

No, I wrote the file myself copying the names and numbers from the=20
documentation.


=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    Victory to the iraqi resistance!

--nextPart4552226.t3xckJWKUE
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iD8DBQBBp9ohjXSPyZ9/z+QRAhBoAJ9MUesc4q7cpRF4PyYrDt48rb5vdACfRgKU
eLw2aGotwLEUeLAJVEVboCQ=
=bRqp
-----END PGP SIGNATURE-----

--nextPart4552226.t3xckJWKUE--


