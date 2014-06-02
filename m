Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WrLUo-0008K3-2j
	for mharc-grub-devel@gnu.org; Mon, 02 Jun 2014 02:13:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32815)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WrLUg-0008HQ-I0
	for grub-devel@gnu.org; Mon, 02 Jun 2014 02:13:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WrLUa-0007gV-HV
	for grub-devel@gnu.org; Mon, 02 Jun 2014 02:13:14 -0400
Received: from mail-lb0-x233.google.com ([2a00:1450:4010:c04::233]:61617)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WrLUa-0007gJ-9p
	for grub-devel@gnu.org; Mon, 02 Jun 2014 02:13:08 -0400
Received: by mail-lb0-f179.google.com with SMTP id c11so2271955lbj.10
	for <grub-devel@gnu.org>; Sun, 01 Jun 2014 23:13:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=references:mime-version:in-reply-to:content-type
	:content-transfer-encoding:message-id:cc:from:subject:date:to;
	bh=McG0wMCBuc9vPLOMGbuWjCpspCjZdl7ZVvi57nHNzZM=;
	b=D+RmBlDAMisrIbIDyShtiNP2jowY7DTu9/U0mIzkJNsl2zQ2F74kLr4prSKXhM98xG
	jYPkJGOsdLtkEdRwQoLNrH7f7e0H4UIdlZr0/AX6uRWm8bqnhGnePP0BtX7TvwFbvr7U
	gCm2Ab9fAbp0TyHloeR9V84eNWQbyGwD62K5ElJ+wAfCf77s5ztKc054GFD74Vpq448W
	nEkR24wCck/V8q8JY5oBT4ZJ4TZwLLf+eQedlYx9DFGiGz7wwtN/GZ1vVmsiJ272iC6A
	sEr2f7mraQX6iOgqzRmXSzBhTSHAUs1e8AY++diS6pseMArSk9QYpGwrf4q9cTn3FwKW
	9cSg==
X-Received: by 10.152.29.200 with SMTP id m8mr633821lah.49.1401689587354;
	Sun, 01 Jun 2014 23:13:07 -0700 (PDT)
Received: from [10.79.174.133] ([213.87.130.156])
	by mx.google.com with ESMTPSA id
	ui5sm11901378lbb.32.2014.06.01.23.13.03 for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 01 Jun 2014 23:13:06 -0700 (PDT)
References: <CAPSTsks1k2vCP5Nq6doz5_cRV4H2_MRXi30PDNiOHDrQLDiHJg@mail.gmail.com>
	<20140602091519.11933ca5@opensuse.site>
	<CAPSTsks08ZpatiVm9Xvf67CdrV=MekR-pwC2K0e9p-rxPKfm7g@mail.gmail.com>
Mime-Version: 1.0 (1.0)
In-Reply-To: <CAPSTsks08ZpatiVm9Xvf67CdrV=MekR-pwC2K0e9p-rxPKfm7g@mail.gmail.com>
Content-Type: text/plain;
	charset=koi8-r
Content-Transfer-Encoding: quoted-printable
Message-Id: <C84542C2-3C58-4D75-8B8F-C9AF895FB394@gmail.com>
X-Mailer: iPhone Mail (11D201)
From: arvidjaar@gmail.com
Subject: Re: PXE boot over NFS please
Date: Mon, 2 Jun 2014 10:12:55 +0400
To: "zaphod@berentweb.com" <zaphod@berentweb.com>
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::233
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 02 Jun 2014 06:13:20 -0000

=EF=D4=D0=D2=C1=D7=CC=C5=CE=CF =D3 iPhone

> 02 =C9=C0=CE=D1 2014 =C7., =D7 9:35, Beeblebrox <zaphod@berentweb.com> =CE=
=C1=D0=C9=D3=C1=CC(=C1):
>=20
> Hello Andrey,
>=20
> The linked article, under the "Advanced Options" title (just past middle o=
f page) covers two interesting aspects of non-tftp transfer alternatives.
> One is "Faster Transfers With HTTP",
> The other is NFS.
>=20
> Neither method / description has anything to do with issue of mount_nfs af=
ter the kernel has been loaded.
>=20

The code you quoted has.


> > Implementing NFS client in grub is a lot of work for very little gain,
> > especially if you are speaking about PXE which mandates working tftp
> > server. What exact functionality is missing right now?
>=20
> The advantage of using http or nfs compared to tftp is transfer speed, as s=
ummarized on the page:
>=20
> "TFTP is not particularly fast when transferring the 200M or larger compre=
ssed filesystems used by some bootable utilities. Newer utilities can often r=
etrieve their filesystem images by HTTP, which is much faster. One target sy=
stem took three minutes to load the sysrcd.dat file by TFTP. With HTTP, it t=
ook only 18 seconds."
>=20

Grub already supports HTTP. Did you try it?

> The article describes NFS as an alternative to HTTP, with conceivably simi=
lar file transfer speed.=20
>=20
> Of course, the grub developers may have decided that "grub is a boot loade=
r and not a PXE oriented project"; which is of course fine. As stated, I jus=
t wanted to get your view(s) on the described alternative boot method.
>=20
> Regards.

