Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YhhoU-0001sq-Vt
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2015 13:06:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35254)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YhhoS-0001pw-Dk
	for grub-devel@gnu.org; Mon, 13 Apr 2015 13:06:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YhhoO-0005FC-38
	for grub-devel@gnu.org; Mon, 13 Apr 2015 13:06:20 -0400
Received: from mail-lb0-x22b.google.com ([2a00:1450:4010:c04::22b]:34155)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YhhoN-0005F8-Rj
	for grub-devel@gnu.org; Mon, 13 Apr 2015 13:06:16 -0400
Received: by lbcga7 with SMTP id ga7so64594247lbc.1
	for <grub-devel@gnu.org>; Mon, 13 Apr 2015 10:06:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=+W2guSS5/HSDu2uvvqdQhntzf1I7+Lsm4Wy92zpX47Q=;
	b=D5JSv02G5cbGWqwB3a0mypcnNvror2v9SacTyHB40qxYVJ/aa3/nnCO5jVLr1teR8c
	HQuZrA25iF6C0DXPIDiP4iaN15L3Os/CljNuAIdzcFvseL7JIE2DUk43Rz46ggvUOfBv
	EOi64OHqcAu8hxegyO1IIcETEuAOO2+eAL5JhTbnCYMHFjNE6X1wwhIiDGi9d5kMWWw1
	n2D1t4rM77JY7a7/HS3PdTHrY6vUH2Z7s3vCO2wsPt5swYNRDWbfKfSGGoy6VsAuR/IK
	UzVc9lLibs1PYpI3rR9RKOsZkgRd7Fbvuj2X7k+okshNAJ0l8txB5wvfqGwJ8GXsbMFF
	byOw==
X-Received: by 10.152.88.80 with SMTP id be16mr13975431lab.39.1428944774940;
	Mon, 13 Apr 2015 10:06:14 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	n10sm1780763laa.40.2015.04.13.10.06.13
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 13 Apr 2015 10:06:14 -0700 (PDT)
Date: Mon, 13 Apr 2015 20:06:12 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Dietmar Maurer <dietmar@proxmox.com>
Subject: Re: grub-mkrescue problems in argp_parse
Message-ID: <20150413200612.63bc9d99@opensuse.site>
In-Reply-To: <2037922098.114.1428942601173.JavaMail.open-xchange@ronja.mits.lan>
References: <2037922098.114.1428942601173.JavaMail.open-xchange@ronja.mits.lan>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22b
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
X-List-Received-Date: Mon, 13 Apr 2015 17:06:21 -0000

=D0=92 Mon, 13 Apr 2015 18:30:01 +0200 (CEST)
Dietmar Maurer <dietmar@proxmox.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> After compiling latest zol grub snapshot on wheezy,=20
> I try to build an ISO with grub-mkrescue:
>=20
> # grub-mkrescue -o pve-cd.iso data-gz -- -z -r -V 'PVE' -c boot/boot.cat
> -isohybrid-gpt-basdat -partition_offset 16 -c boot/boot.ca
> grub-mkrescue (GRUB) 2.02-beta2.9-ZOL11-7aa9f6-wheezy
>=20
> and nothing else happens (no iso, no error).
>=20
> Looking at the code in grub/util/grub-mkrescue.c reveals problems with
> argp_parse()
>=20
> After reverting the following commit everything works again:
>=20
> http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3Dcf47a2fba5852014bc=
59959c5e357e8313933414
>=20
> Any ideas?
>=20

Does it work if you remove "--"?

