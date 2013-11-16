Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VhfOq-0000Ra-Oc
	for mharc-grub-devel@gnu.org; Sat, 16 Nov 2013 07:54:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59450)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VhfOh-0000It-0P
	for grub-devel@gnu.org; Sat, 16 Nov 2013 07:54:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VhfOX-00055D-3r
	for grub-devel@gnu.org; Sat, 16 Nov 2013 07:54:46 -0500
Received: from mail-lb0-x22e.google.com ([2a00:1450:4010:c04::22e]:51341)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VhfOW-000556-RX
	for grub-devel@gnu.org; Sat, 16 Nov 2013 07:54:37 -0500
Received: by mail-lb0-f174.google.com with SMTP id y6so3500381lbh.5
	for <grub-devel@gnu.org>; Sat, 16 Nov 2013 04:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=PHdnzebm76N62LQUuokjrnZYrKFvHRcA2hVN5ZxU7FM=;
	b=psOunReJauKSWRY5G/upWQdn6RI5kzKGzWOAXa72NKqNW2wrOOAJihCxHUjnIJbcAM
	MjKSAnmpcLE4gQ8piK1f+BwaNfom6efHJ/ofUYZilhNxk7ItWq7kIrGE4xLqbOoIhrp0
	LYUDlxceyhF1Isdv0o6y5m2BX/QxOpMJoVh/hUuwdt7r+JCIpGOmBGQ58Ol8ZzXS1P8d
	0yC+3kxK1iQ2Ta/4+n24cZZvIN9xt3s/wTsgbLc1a+QlkufVsI10hruaa4f0VFcdL78F
	KrwzYToTQPXRBnufyc5OXwQsXnn55yf55eNtuWYvufKEfSMO4F8cCq5nvFm+ZGFp2irr
	J7+Q==
X-Received: by 10.112.77.169 with SMTP id t9mr6383841lbw.3.1384606475507;
	Sat, 16 Nov 2013 04:54:35 -0800 (PST)
Received: from opensuse.site (ppp91-76-174-89.pppoe.mtu-net.ru. [91.76.174.89])
	by mx.google.com with ESMTPSA id h4sm2339848lbe.15.2013.11.16.04.54.34
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sat, 16 Nov 2013 04:54:34 -0800 (PST)
Date: Sat, 16 Nov 2013 16:54:33 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] [ARM] Enable boot module for arm
Message-ID: <20131116165433.687403d1@opensuse.site>
In-Reply-To: <5286C02B.9050404@gmail.com>
References: <51EBE025.6040302@gmail.com> <51F137FE.4030102@gmail.com>
	<51F139FF.2030402@gmail.com> <51F13E82.7040207@gmail.com>
	<20130727074625.64ad89d2@opensuse.site>
	<51F34AE4.1080709@gmail.com>
	<20131115231325.1d3fa95a@opensuse.site>
	<5286C02B.9050404@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/.ygKjwfrQbzj7Vue2Jey1ue";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22e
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
X-List-Received-Date: Sat, 16 Nov 2013 12:54:55 -0000

--Sig_/.ygKjwfrQbzj7Vue2Jey1ue
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sat, 16 Nov 2013 01:45:31 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 15.11.2013 20:13, Andrey Borzenkov wrote:
> > =D0=92 Sat, 27 Jul 2013 06:21:56 +0200
> > Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=
=D0=B8=D1=88=D0=B5=D1=82:
> >=20
> >> On 27.07.2013 05:46, Andrey Borzenkov wrote:
> >>> =D0=92 Thu, 25 Jul 2013 17:04:34 +0200
> >>> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=
=D0=B8=D1=88=D0=B5=D1=82:
> >>>
> >>>>>
> >>>> ARM branch won't be maintained anymore. My main problem with arm
> >>>> currently is that testsuite works neither for arm-efi nor for arm-ub=
oot
> >>>> and I didn't find a way to make qemu load file from iso from either
> >>>> u-boot or efi.
> >>>
> >>>
> >>> Could you show command line used to run grub under qemu? So far I was
> >>> unsuccessful to find working combination. Do you need special u-boot
> >>> build?
> >> I have exactly the same problem. It's possible to support verstile/pb=
=20
> >> with armv5 but available u-boot tutorials for qemu ask you to=20
> >> concatenate payload with u-boot itself which is annoying to handle.
> >=20
> > With current grub (that added support for transparent caches on armv5)
> > I can finally boot grub over PXE (core.img or rescue image; need to add
> > netboot support) using qemu versatilepb.
> >=20
> > Now the problem is to do anything useful hard disk is needed and
> > default u-boot for versatileqemu does not seem to offer any support (or
> > may be it is qemu -M versatilepb). Were you successful in running arm
> > port under qemu?
> >=20
> I didn't do netboot but concatenated with u-boot. It worked to similar
> extent as what you describe. Another promising board is vexpress but I
> had problems with MMC support in u-boot don't remember what it was exactl=
y.


Do you mean physical board? The only qemu machine for which I was able
to build working u-boot was versatilepb.

--Sig_/.ygKjwfrQbzj7Vue2Jey1ue
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlKHawoACgkQR6LMutpd94yBfQCguL91IWfQxL39Xqg2M9YfL5DA
+EUAoIDk03nlsRToulsXUUN31hlmPfn7
=q6ms
-----END PGP SIGNATURE-----

--Sig_/.ygKjwfrQbzj7Vue2Jey1ue--

