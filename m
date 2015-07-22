Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZHkd8-0005lz-Ip
	for mharc-grub-devel@gnu.org; Tue, 21 Jul 2015 23:23:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55878)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHkd5-0005l7-Vv
	for grub-devel@gnu.org; Tue, 21 Jul 2015 23:23:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHkd0-00039L-Vm
	for grub-devel@gnu.org; Tue, 21 Jul 2015 23:23:35 -0400
Received: from mail-la0-x22b.google.com ([2a00:1450:4010:c03::22b]:36155)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHkd0-00038t-NT
	for grub-devel@gnu.org; Tue, 21 Jul 2015 23:23:30 -0400
Received: by lagw2 with SMTP id w2so129834106lag.3
	for <grub-devel@gnu.org>; Tue, 21 Jul 2015 20:23:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type;
	bh=SIp+cr/DRF5eL9RpZp2HdJU7svhnFrDoCG5h9T2he3c=;
	b=Uy73Dv6/tLH+firNgXJngZENtyfi1FEihhvJG8odtT0HeXsVqtls0r9abeKr7shF/+
	qguhCZeMd4gYL0n5/FWW7IX2QTGvsvXhn3eAjyySPQv+qdLnY4wZVBExirVX/YSLMJ/b
	MBx3aEzTwa+mCSq5eIDDcdMNAFlkGzIRDs4XX8H2N71Nmsh5688ylmlaz5+vZ9AJhfs1
	LNVuD9QtTX28o4lVMpdrzoUTf07yRuccpONT63AeDNbXO5lnMJzNhpKRLatbcrGswSia
	ubzVLdo6LagF0iueu2jrFbG9UhlSx/I+oFsEEsx5zgPOYcLR9LKMCRQhQGeqJd01+wf/
	M1VA==
X-Received: by 10.112.55.207 with SMTP id u15mr245675lbp.88.1437535409159;
	Tue, 21 Jul 2015 20:23:29 -0700 (PDT)
Received: from opensuse.site (ppp91-76-6-204.pppoe.mtu-net.ru. [91.76.6.204])
	by smtp.gmail.com with ESMTPSA id
	xl7sm15464lbb.42.2015.07.21.20.23.27
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 21 Jul 2015 20:23:28 -0700 (PDT)
Date: Wed, 22 Jul 2015 06:23:25 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Vladimir =?UTF-8?B?J8+GLWNvZGVyL3BoY29kZXIn?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: [PATCH 1/2] Add powerpc little-endian (ppc64le) flags
Message-ID: <20150722062325.4b86dd92@opensuse.site>
In-Reply-To: <55A69B8F.4020105@gmail.com>
References: <1435669013-3741-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<1435669013-3741-2-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<CAEaD8JP0asKdZy82WRmMRX+uLviKGzTPeFUVfD5o8yqJM_eZUQ@mail.gmail.com>
	<CAA91j0Vfr0a95nfA5mwqUZarP-VC=8QnKz6SOeMVzThqRyxfFA@mail.gmail.com>
	<CAEaD8JO=vtsoZ3GprE8h-NbXK4zYttRAgver1i1902O4wtbp2A@mail.gmail.com>
	<5592DA7A.8050107@linux.vnet.ibm.com>
	<20150630212856.12c56676@opensuse.site>
	<CAEaD8JN=UANx1AnkkCMZctmufqcctF8atYqcn-TPA1-X0K4EbQ@mail.gmail.com>
	<20150704094659.6aa48bf5@opensuse.site>
	<20150705203839.124984af@opensuse.site>
	<55A69B8F.4020105@gmail.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.28; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	boundary="Sig_/9sZnPHcSPv9UIp8.PMdIhpx";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22b
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>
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
X-List-Received-Date: Wed, 22 Jul 2015 03:23:36 -0000

--Sig_/9sZnPHcSPv9UIp8.PMdIhpx
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Wed, 15 Jul 2015 19:42:39 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

>=20
> > It is possible to compile using "--target=3Dpowerpc -Wl,-EB" - this wor=
ks
> > on all three ppc, ppc64 and ppc64le, but this means hardcoding GNU ld
> > dependency.
> >=20
> Thanks for this info.
> See attached patch

I do not think it was right to commit this patch without bi-endian ELF
support; this makes GRUB compile of ppc64le but it still cannot load
kernel.


--Sig_/9sZnPHcSPv9UIp8.PMdIhpx
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEARECAAYFAlWvDK0ACgkQR6LMutpd94xTUQCfXHsvoNwVmTfz23matifP+O9h
fXsAnjSa7gNHnQjZ7NwYNOtEjoPFc0m2
=oQgC
-----END PGP SIGNATURE-----

--Sig_/9sZnPHcSPv9UIp8.PMdIhpx--

