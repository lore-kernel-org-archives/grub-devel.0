Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEjxn-0005BN-Nf
	for mharc-grub-devel@gnu.org; Fri, 04 Jul 2008 08:00:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEjxm-0005Ad-Dz
	for grub-devel@gnu.org; Fri, 04 Jul 2008 08:00:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEjxk-00059U-Ge
	for grub-devel@gnu.org; Fri, 04 Jul 2008 08:00:30 -0400
Received: from [199.232.76.173] (port=45001 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEjxk-00059B-0x
	for grub-devel@gnu.org; Fri, 04 Jul 2008 08:00:28 -0400
Received: from nf-out-0910.google.com ([64.233.182.185]:53333)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KEjxh-00027h-Mt
	for grub-devel@gnu.org; Fri, 04 Jul 2008 08:00:26 -0400
Received: by nf-out-0910.google.com with SMTP id c7so328999nfi.26
	for <grub-devel@gnu.org>; Fri, 04 Jul 2008 05:00:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=t7HcrTiIvYoh/2XjUvZ7T7zv0hLb0H40s7O5wiYCRFw=;
	b=DWnBRUdkygabIMU5c1V6gnSx8edd24wtJ0/MrQiIDYMPOxnM/xCKrCC0PpZTBBFhLs
	xkc2W4GeyqD94k6VBf+bKUWiXmpDRkURgJdRJI5x6S52V4RsYpd8jslsX/c7eHmHqDiL
	s/JwBr1fkimTqd0QaTehb0C3OSwDXSFdudGxI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=f12heyBVXVWZypj+p7780pWRQgkfqn6AhAUHFcg1B5UZs8Yl2PWzBA6LyL/TnKN5oP
	agbjTU/kQVsSPzFeWkZuuvykQCJDenzoxrmCZFV0UqMk7FoQtSnG9nWs1AbtNhFhwUf8
	ydoyptlW+0NuIsZ4zCOJHV/1nuf3eT4bH77/k=
Received: by 10.210.19.11 with SMTP id 11mr280634ebs.111.1215172821087;
	Fri, 04 Jul 2008 05:00:21 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id j8sm302030gvb.1.2008.07.04.05.00.18
	(version=SSLv3 cipher=RC4-MD5); Fri, 04 Jul 2008 05:00:19 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807040429m4ff58badta90063f22737097b@mail.gmail.com>
References: <ca0f59980806300527u5ccf6967g30948d8ce6f0e6c1@mail.gmail.com>
	<1214954927.9353.91.camel@localhost> <20080702142245.GA21064@thorin>
	<1215027160.9353.125.camel@localhost> <20080703140211.GA19341@thorin>
	<1215104875.8123.23.camel@localhost> <20080704000829.GE4074@thorin>
	<1215135163.26019.44.camel@localhost>
	<ca0f59980807032349w600fba75ncf58f8302d0052cd@mail.gmail.com>
	<1215167690.26019.78.camel@localhost>
	<ca0f59980807040429m4ff58badta90063f22737097b@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-EqGOEuMW+gLlNZeww6aB"
Date: Fri, 04 Jul 2008 14:00:34 +0200
Message-Id: <1215172834.26019.97.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Fri, 04 Jul 2008 12:00:30 -0000


--=-EqGOEuMW+gLlNZeww6aB
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El vie, 04-07-2008 a las 19:29 +0800, Bean escribi=C3=B3:
> On Fri, Jul 4, 2008 at 6:34 PM, Javier Mart=C3=ADn <lordhabbit@gmail.com>=
 wrote:
> > I know I promised not to keep posting but... I just cannot xD
> >
> > El vie, 04-07-2008 a las 14:49 +0800, Bean escribi=C3=B3:
> >> Hi,
> >>
> >> This is an example of good practice,  which check the driver
> >> by function, not by flags.
> > This will find and check core.img. As my previous post showed, one file
> > being readable in a partition with an incompatible flag does not
> > guarantee that every file will be. Thus, the conservative policy for
> > grub-probe would be to also check that the FS is "theoretically"
> > accesible (i.e. the ext2/whatever driver is fine with its flags) in
> > addition to the current "practical" check.
>=20
> Yes, one file can't guarantee the whole fs is accessible, but it's a
> good indicator. Nothing can guarantee 100% success. Even without
> structure change, grub can still fail if the underlying fs is dirty.
>=20
> >>
> >> The  flags are a little vague, for example,
> >> if they change btree structure in the future, this would introduce
> >> another flag, but we don't need to worry about it, because we don't
> >> use it at all.
> > The btree flag (and any of its modifications) is ROCOMPAT, which indeed
> > allows us not to worry about it at all, because our driver is read only=
.
> > The proposed patch addresses only INCOMPAT flags, and it even adds a
> > mechanism to ignore some of them because we deem them not to create rea=
l
> > incompatibilities (like needs-recovery).
>=20
> It's just an example. We only use part of ext's structure, there is
> every chance that some part of it has been changed and we're not
> affected.
That's the point of categorizing new features in "rw-compat",
"ro-compat" and "incompat". The first two indicate changes that won't
affect any reader, while the latter warn readers that they will very
probably find incompatible metadata which they will not be able to
interpret. From the _current_ list of incompatible features:
compression, filetype, needs_recovery, journal_dev, meta_bg, extents,
64bit and flex_bg; we have implemented support for one (filetype) and
knowingly ignore another (needs_recovery). However, every other incompat
flag affects the metadata format in ways that cause strange failures
difficult for the user to trace, like the Godfather tune in my other
post being read as 256 bytes of zeros.

As an example, one of the _bg flags (meta_bg iIrc) means that inodes may
be lazily written to disk instead of every single one being initialized
by mke2fs, which speeds up the format process a lot. Given that our
driver does not know what to do with that "incompat" feature (and it
currently ignores it), if our driver met one of the inodes not yet
inited, we would read either "garbage" or even worse, metadata from
another extN filesystem that was there before the last mke2fs.

>=20
> >>
> >> If we can ensure the boot partition can be accessed, then the problem
> >> is solved. Yes, there may be other partition using ext4 that we can't
> >> access, but remember that linux loader will check for signatures as
> >> well, a corrupted kernel would not be loaded. So the difference is
> >> merely the error message users sees, unknown filesystem or invalid
> >> kernel.
> > I didn't know the "linux" loader checked signatures. Do the "multiboot"=
,
> > "multiboot2" and "bsd" loaders do the same? In the platforms where it i=
s
> > able to load a file, does the "chainloader" loader perform any checks?
> > So in that cases difference would be between "unknown filesystem" and
> > "the FSM knows what".
> >
>=20
> Yes, they all check for signatures. In fact, commands that deal with
> input file should always check for it first. If not, we need to fix
> that command.
They all check for _certain_ signatures in particular places, like
"multiboot" looking for the MB-info block and chainloader looking for
0x55aa (in i386-pc), but I already explained how a hypothetical new
incompatible feature like partial compression can make that system go
down the sink, because the block with the signature can well be fine but
other parts be read wrong.

>=20
> >>
> >> And, grub WILL follow the evolution the extN, because it's the primary
> >> boot loader for linux. The only reason we don't have ext4 support at
> >> present is because it's not stable. If major distro starts to use it
> >> as default, we would have to support it as well.
> > Please... ReiserFS was used for long in many distros and GRUB2 didn't
> > support it until 1.96 - even with GRUB Legacy having implemented it lon=
g
> > ago. I literally waited years for it to be included! Besides, as I
> > already said, we cannot win in a race against the future: new features,
> > some of them incompatible, are introduced ""constantly"" (every few
> > years) in extN, and until we get to know about them and at least decide
> > whether they can be safely ignored, the sane behavior is to obey them
> > and reject access (except if the user override is enabled). Yes, we can
> > implement ext4 and possibly even before it's released as stable, but
> > could you please start implementing ext7 so that we don't have to worry
> > about its incompatibilities when it comes?
>=20
> It's an ongoing process for grub. Besides, compatibility goes both
> ways. The developer of extN file system would also consider existing
> driver, significant change to the fs structure would not be as
> frequent.
>=20
In the nearly eight years from ext2 release to the merge of ext3 into
the kernel, some incompatible features were introduced in ext2 proper,
like filetype and compression. Even now, with ext4 in development and
merged into the kernel less than five years after ext3, incompatible
features are being backported to ext2 like the lazy inode initializing I
mentioned earlier. Those can hit us HARD.

--=-EqGOEuMW+gLlNZeww6aB
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASG4Q4qSl+Fbdeo72AQLeuw//fw44yM+WqZ6ycfGq3yVT6Bpqx29fObTZ
YSfLF+4zgBSkk5Km0sarolcFghyVgImm/k7HOhlE/HKPoXPNzqv7lX8kXb/87asB
PwdwVEV8W44ZkFcFsRqG96+BnuaRDPeZc5gEB5EMYO41ZDXWj4OnytDgDMuAWgDv
7LaE3LE2iY94qnwI2e5fYl8eKO13lLGJ/+nEeaqP63V3JsdtqqBTzrqHN3Q1Q/Pb
MtovKV/BPl+EdbRgzuPs0hbEe4lBRvRkMGZDpLTCn6QilRgg6p/xl6PPTzhkJtgN
JlWBB8z+ZbOVrG48WN/TWYLfjHeVcDXI3M4gltARYSAEw/nVxxQB6Rh9l7IkH5M6
qMi6NrHP3XHOMx/6S+YM2dNqptRmBJIwaFraFP59YFGkSRQjNDiMQit6cWfpBoJu
nLzK9/lfunEej4ms4S2lxXl7D4/btSbTGqoubIVWhqukciPqDf0qUQAqLBWzsnvQ
4m5SqLk5DvmhJfYl9Xj1CrIavW/cIYArX/x1YfVtp+msnF1jq8FR/TD3j3vZv8St
9Lg8Cva9GsOh49PFysdG2v8gYzU6WBM5zyZkSXDPr22TsjyQmOozJ0hfHMd4NljU
WE6PbX0crSUSPu7IsGyZPXKd1RvtYI/nbE4CWPRMn0t9EzyXwb/pk1Gu9P9WD0a+
nkGkXj9dvOA=
=FE9F
-----END PGP SIGNATURE-----

--=-EqGOEuMW+gLlNZeww6aB--



