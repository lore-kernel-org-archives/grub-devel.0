Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BUl7l-0001cy-2o
	for mharc-grub-devel@gnu.org; Mon, 31 May 2004 07:38:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BUl7i-0001bQ-N0
	for grub-devel@gnu.org; Mon, 31 May 2004 07:38:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BUl7h-0001aF-4j
	for grub-devel@gnu.org; Mon, 31 May 2004 07:38:34 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BUl7g-0001a0-LY
	for grub-devel@gnu.org; Mon, 31 May 2004 07:38:32 -0400
Received: from [212.250.162.6] (helo=dircache04-winn.maildmz.private.ntl.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BUl7S-0007mD-S3
	for grub-devel@gnu.org; Mon, 31 May 2004 07:38:19 -0400
Received: from bfg.reinhouse.freeserve.co.uk ([217.137.189.40])
	by dircache04-winn.maildmz.private.ntl.com with SMTP id
	<20040531113813.HUKB15180.dircache04-winn.maildmz.private.ntl.com@bfg.reinhouse.freeserve.co.uk>
	for <grub-devel@gnu.org>; Mon, 31 May 2004 12:38:13 +0100
Received: from tim by bfg.reinhouse.freeserve.co.uk with local (Exim 4.32)
	id 1BUl6p-0002CK-Ag
	for grub-devel@gnu.org; Mon, 31 May 2004 12:37:39 +0100
From: Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk>
To: grub-devel@gnu.org
Date: Mon, 31 May 2004 12:09:35 +0100
User-Agent: KMail/1.6.2
References: <200405221621.51788.T.E.Baldwin99@members.leeds.ac.uk>
	<200405272322.41029.T.E.Baldwin99@members.leeds.ac.uk>
	<87r7t438vb.fsf@marco.marco-g.com>
In-Reply-To: <87r7t438vb.fsf@marco.marco-g.com>
MIME-Version: 1.0
Message-Id: <200405311209.42401.T.E.Baldwin99@members.leeds.ac.uk>
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg=pgp-sha1; boundary="Boundary-02=_2JxuAbOV2ba3WpW";
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Sender: Timothy Baldwin <tim@reinhouse.freeserve.co.uk>
Subject: Re: RISC OS/ARM port
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Mon, 31 May 2004 11:38:35 -0000


--Boundary-02=_2JxuAbOV2ba3WpW
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Friday 28 May 2004 15:48, Marco Gerards wrote:
> Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk> writes:
> > I intend to add to the RISC OS port I am working on support for the
> > native RISC OS filing system API, with paths such as:
> >
> > (native)ADFS::0/$/boot/grub/normal.mod
> > (native_untranslated)ADFS::0.$.boot.grub.normal/mod
> > (native)<foobar$Dir>/boot/grub/normal.mod
> > (native_untranslated)<foobar$Dir>.boot.grub.normal/mod
>
> Personally I do not like this too much.  That means GRUB works
> different on every architecture.

(native_untranslated) is scrapped.

(native) will pass the path to the RISC OS API after applying the usual UNI=
X=20
to RISC OS path conversion. Other ports to operating systems (eg, old MacOS=
,=20
Windows CE, EPOC32) could use the same syntax.

> For the PPC port I worked hard on=20
> keeping sane device name.
>
> On the apple there are aliases that can be used to lookup the
> open firmware device.  Some of these aliases are: hd, cd, zip, ata0
> (IIRC).  I like that much more than the device paths for open firmware
> that are used by yaboot:
> /pci@80000000/mac-io@10/ata0@20000/disk@0,0
>
> You can not expect a user to type that all the time, it sucks! :)
>
> Of course it should be possible to use the full device path on the
> PPC.
>
> How about RISC OS?  Can't you just do the same?  Is it, for example,
> possible to enumerate the devices?

It is possible to enumerate the devices, but not in a reliably stable fashi=
on,=20
further the devices can be any of discs, partitions, files, and the ram dis=
c.

I can and will create aliases (fd0) to (fd3) for floppy drives.

> If it is not, can you please keep=20
> the syntax like: ($DEVICE)/$PATH?

Already does for grub filing systems on disks, will add support for native=
=20
filing systems on disks using this syntax.


>
> I assume that ADFS is the filesystem of RISC OS.=20

It is the main disc-based filing system, and is alternativley called Fileco=
re,=20
but in the context I used it is the name of a device driver. The RISC OS=20
documentation and community call block device drivers "filing systems".

> Can't you access the raw disk

I can and do access the raw disk for other filing systems.

> and write a filesystem for GRUB to access the filesystem?=20

I can't, because:
1. It is poorly documented, and new versions are often under NDA.
2. The filing system will be mounted read/write, and therefore may be
   automatically defragmented.
3. Grub needs to write to it to install a later version of itself.
4. Write support has not been successfully reimplemented, and it was about a
   decade before native write support was stable with the (tiny) disc cache
   enabled.
5. There are many more filing systems that may be encountered under RISC OS.

> I like that better because BIOSes are often limited or buggy and it
> becomes easier to use older BIOSes without this fancy support, etc.

The filing system API is older (before 1982), and well documented, and has=
=20
been used by 1000's or more released programs, the newer (1st version of RI=
SC=20
OS at about 1987, with later revsions) block device API has been used by=20
about 10 released programs. Any comparisons with PC BIOSes are irrelevant.

> Perhaps I am just misunderstanding the issue, I have never used RISC
> OS, I don't even know what it is.

It it a ROM-based operating system, with co-operative multitasking and a GU=
I.=20
It runs on ARM processors, and is used on some desktop computers. It used t=
o=20
popular in UK schools and homes. It is a extended re-write of operating=20
system of the BBC Microcomputer.

> But what I want to say is that we=20
> should keep things consistent.

My proposed "(native)" syntax is needed to support paths specified by RISC =
OS=20
system (environment) variables, which is needed when the complete path is n=
ot=20
known in advance. This would be the case if we put Grub, config file, kerne=
l=20
and initrd in a directory and treat it like most RISC OS programs.

It is impossible to map all RISC OS paths to ($DEVICE)/$PATH, because we do=
n't=20
know part of the path refers to the device, and we would lose any filing=20
system specified.

And finally "(fd0)/foo/bar" would be a confusing path to a file on an NFS=20
server, whilst "(native)/ADFS::0/$/foo/bar" would suggest some RISC OS=20
behaviour was being used.

[snip]

> > My RISC OS port now has support for discs, modules and both rescue mode
> > and normal mode command prompts work, except some console problems.
>
> This is really nice!
>
> What are the console problems?  Doesn't the console support something
> similar like ANSI or VT100 or such?

No, it's a superset of that used by the (8-bit) BBC Micro. I have not=20
implemented support for the arrow keys, the Escape key (which renders the=20
console useless unless disabled or acknowledged), or box drawing characters=
=20
(which means re-defining some characters). Also size assumptions as below.

I assume it's the size assumptions stopping the pager from working.

>
> > To deal with variable console sizes I propose creating a new member in
> > "struct grub_term", and removing asumptions:
>
> Absolutely, that assumption should be changed.  And it should be
> possible to resize the terminal.
>
> > grub_uint16_t (*getsize) (void);
>
> Shouldn't that be:
> void (*getxy) (grub_uint16_t *width, grub_uint16_t *height);

That was my original idea.

> > The width of the terminal croodinates should be increased as they are in
> > danger of overflowing, I suggest to 16 bits.
>
> I agree.  The same is true for `getxy', I think this interface would
> be better:
>
> void (*getxy) (grub_uint16_t *x, grub_uint16_t *y);

With that interface, unsigned int would be probably smaller, faster, and=20
easier to implement.

Currently libgcc is linked to the kernel, and the routines exported, at the=
=20
moment libgcc is used for 32-bit division and 64-bit shifts. Is that a=20
sensible approach?=20


=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    No to DRM/EUCD - hands off our computers!



--Boundary-02=_2JxuAbOV2ba3WpW
Content-Type: application/pgp-signature
Content-Description: signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQBAuxJ2jXSPyZ9/z+QRAvYQAKDU5cD+hHQwDuTrUkygXWah6iyGUgCgqpIM
K+zaaN+M5o1uk4pVXC/5bLA=
=iTJc
-----END PGP SIGNATURE-----

--Boundary-02=_2JxuAbOV2ba3WpW--


