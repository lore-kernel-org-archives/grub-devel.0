Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z21jt-00073r-PH
	for mharc-grub-devel@gnu.org; Mon, 08 Jun 2015 14:25:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33641)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rosslagerwall@gmail.com>) id 1Z21jq-00070G-Qi
	for grub-devel@gnu.org; Mon, 08 Jun 2015 14:25:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rosslagerwall@gmail.com>) id 1Z21jl-00070K-It
	for grub-devel@gnu.org; Mon, 08 Jun 2015 14:25:34 -0400
Received: from mail-wi0-x232.google.com ([2a00:1450:400c:c05::232]:37943)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rosslagerwall@gmail.com>) id 1Z21jl-000709-8i
	for grub-devel@gnu.org; Mon, 08 Jun 2015 14:25:29 -0400
Received: by wibdq8 with SMTP id dq8so94413202wib.1
	for <grub-devel@gnu.org>; Mon, 08 Jun 2015 11:25:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=03NTEkuN8FzHe/vu20AqVg5qSpDTPfFFLppJYPvf8Jo=;
	b=JO37VzY8/baHuV+bim+5ZwvUd4kebJ+rIpF01j5E1e9lelm/ztQ1/emTiQXPHozrSu
	dwSAux9d0lh7po4EK7N/redYGJYASMid2CwIMGNF+7T9usVFc3s0zwEoFCyD91w2yqhu
	cLfm834xaiXz/26wA5kWwYt2Lx9BHvUcWbBi8hbpTVnNmyFYMLoPYh14nNKtFK8hdrJl
	r7buc71b1bJ6cTLw6SI7j1S2zG43P3xF2rgIEBX6+wyJR5KvcHPvsL6TF9nSbvHIBAyz
	g2l9vEJapOMEVBQFcqZ8DmQQ7UnRzsDU8g+JyCyywrON+kFEkg8c2/rt5ZTycQ7jLE0Q
	znNw==
X-Received: by 10.194.173.40 with SMTP id bh8mr32946089wjc.99.1433787928639;
	Mon, 08 Jun 2015 11:25:28 -0700 (PDT)
Received: from hobo (208.24.189.80.dyn.plus.net. [80.189.24.208])
	by mx.google.com with ESMTPSA id r9sm5561794wjo.26.2015.06.08.11.25.27
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 08 Jun 2015 11:25:27 -0700 (PDT)
Date: Mon, 8 Jun 2015 19:25:12 +0100
From: Ross Lagerwall <rosslagerwall@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] core/partmap: Add El Torito boot catalog parsing
Message-ID: <20150608182512.GA10375@hobo.lan>
References: <1433672686-774-1-git-send-email-rosslagerwall@gmail.com>
	<20150608195144.69ed708c@opensuse.site>
	<20150608173106.GA9456@hobo.lan>
	<20150608205048.6f36750a@opensuse.site>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="82I3+IH0IqGh5yIs"
Content-Disposition: inline
In-Reply-To: <20150608205048.6f36750a@opensuse.site>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::232
Cc: grub-devel@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 08 Jun 2015 18:25:36 -0000


--82I3+IH0IqGh5yIs
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Jun 08, 2015 at 08:50:48PM +0300, Andrei Borzenkov wrote:
> =D0=92 Mon, 8 Jun 2015 18:31:06 +0100
> Ross Lagerwall <rosslagerwall@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
> > On Mon, Jun 08, 2015 at 07:51:44PM +0300, Andrei Borzenkov wrote:
> > > =D0=92 Sun,  7 Jun 2015 11:24:46 +0100
> > > Ross Lagerwall <rosslagerwall@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
> > >=20
> > > > Add a module, part_eltorito, to allow parsing of the El Torito boot
> > > > catalog into partitions. This follows the El Torito Bootable CD-ROM
> > > > Format Specification Version 1.0 and the UEFI Specification 2.5.
> > > > In cases where the specification is unclear, the code follows the U=
EFI
> > > > reference implementation.
> > > >=20
> > > > This is useful when booting CDs in UEFI mode. Before, GRUB would no=
t be
> > > > able to use the embedded ESP from which it was executed, so it would
> > > > have a root and prefix set to the top level of the CD. This could r=
esult
> > > > in subtle configuration bugs, because the same ISO booted from a USB
> > > > disk (using isohybrid) would have its root and prefix set to the
> > > > embedded ESP because it can find it through the MBR.
> > >=20
> > > You can already access ESP on hybrid image using e.g. (cd0,msdos1); w=
hy
> > > is it not enough?
> >=20
> > This is about booting a CD in UEFI mode; it may not be a hybrid disc in
> > which case it doesn't have an MBR.
> >=20
>=20
> So you need to either add partition label or add additional driver to
> grub.efi. The former works already and does not require any new code.
>=20
> > Also, in the case of a hybrid image booted using a CD, the mismatch bet=
ween
> > the 2048 byte sectors of the CD and the 512 byte sector values used in =
the
> > MBR means that GRUB is not able to access the correctly ESP anyway.
> >=20
>=20
> It may depend on how you create partition table. Neither openSUSE DVD
> nor images created by grub-mkrescue have problems. Did you actually try
> it?
>=20
> As example
>=20
> bor@opensuse:~/src/grub> xorriso --indev /datastore/iso/openSUSE-13.2-DVD=
-x86_64.iso --report-el-torito plain --report-system-area plain
> xorriso 1.3.8 : RockRidge filesystem manipulator, libburnia project.
>=20
> xorriso : NOTE : Loading ISO image tree from LBA 0
> xorriso : UPDATE : 6102 nodes read in 1 seconds
> xorriso : NOTE : Detected El-Torito boot information which currently is s=
et to be discarded
> Drive current: -indev '/datastore/iso/openSUSE-13.2-DVD-x86_64.iso'
> Media current: stdio file, overwriteable
> Media status : is written , is appendable
> Boot record  : El Torito , MBR isohybrid cyl-align-off
> Media summary: 1 session, 2284287 data blocks, 4461m data, 31.5g free
> Volume id    : 'openSUSE-13.2-DVD-x86_640051'
> El Torito catalog  : 20  1
> El Torito images   :   N  Pltf  B   Emul  Ld_seg  Hdpt  Ldsiz         LBA
> El Torito boot img :   1  BIOS  y   none  0x0000  0x00      4        5826
> El Torito boot img :   2  UEFI  y   none  0x0000  0x00      1         896
> El Torito img path :   1  /boot/x86_64/loader/isolinux.bin
> El Torito img opts :   1  boot-info-table isohybrid-suitable
> El Torito img path :   2  /boot/x86_64/efi
> System area options: 0x00000202
> System area summary: MBR isohybrid cyl-align-off
> ISO image size/512 : 9137148
> Partition offset   : 0
> MBR heads per cyl  : 0
> MBR secs per head  : 0
> MBR partition table:   N Status  Type        Start       Blocks
> MBR partition      :   1   0x00  0xef         3584         8064
> MBR partition      :   2   0x80  0x17        11648      9126528
> MBR partition path :   1  /boot/x86_64/efi
> bor@opensuse:~/src/grub>=20
>=20
> You may consider using xorriso to create image, it does quite good job
> with hybrid images.

Yes I have tried, and I made a video of it :-)
https://rossl.org/junk/grub.webm

See that GRUB is not able to access (cd0,msdos2), which is the embedded
FAT partition.

>=20
> > For these reasons, I think it is useful to parse the El Torito boot
> > catalog.
> >=20
>=20
> I'm not entirely opposed to it, I just do not see compelling reasons to
> do it :)
>=20
> I actually think that viewing ESP as opaque binary executable and using
> ISO as primary data location is more generic and useful. This way you
> can have any amount of different platform binaries all sharing common
> /boot/grub on ISO with common configuration. Also information in El
> Torito boot image (as grub.cfg) is not as easily accessible as
> information on ISO. Making it hard to understand what image actually
> does.
>=20

Except that the ESP isn't a binary executable, the firmware presents it
as a file system and gives it to GRUB as the boot location.

As it currently stands, the configurations are not shared, because
currently when booting the image using a CD it will look for the cfg at
(cd0)/..., and when booting the same image off a USB, it will look at
the FAT partition (hd0,msdos2)/... because it knows how to find it.

Cheers,
--=20
Ross Lagerwall

--82I3+IH0IqGh5yIs
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREIAAYFAlV13gQACgkQMRWWudUHn2SZsQD/agvIWTI1MOadoHENfAogxc/h
wYc/u6WeRWrlHC+VY9EBAL/At8MiH4tLpN26u0SR5jZ3QjCSlAUhUlqKJTE5NM2L
=5nQA
-----END PGP SIGNATURE-----

--82I3+IH0IqGh5yIs--

