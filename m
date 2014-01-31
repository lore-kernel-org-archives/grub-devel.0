Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W9IX0-0002aV-Qg
	for mharc-grub-devel@gnu.org; Fri, 31 Jan 2014 13:09:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40447)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W9IWq-0002RI-Sj
	for grub-devel@gnu.org; Fri, 31 Jan 2014 13:09:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W9IWi-0005Zp-GH
	for grub-devel@gnu.org; Fri, 31 Jan 2014 13:09:24 -0500
Received: from mail-ee0-x232.google.com ([2a00:1450:4013:c00::232]:38089)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W9IWi-0005Zb-8z
	for grub-devel@gnu.org; Fri, 31 Jan 2014 13:09:16 -0500
Received: by mail-ee0-f50.google.com with SMTP id d17so2419282eek.23
	for <grub-devel@gnu.org>; Fri, 31 Jan 2014 10:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=JWBRg0BjdBZukKwbSCtOW6UWDhH2FtDDlizUh8r4Q6s=;
	b=jdI7NIffr3LvEVOP0O2H7HBIhGk7N65jTqmGCC3mf+YTJs24h3RBRsPXvblLxzb2A8
	Qh3/CrptufcWimYBrAqPOaCgRXCRWF1efv5/mM7hdd3U5dDUlifSDBdSvkYp1+IYoqTD
	NhevwQM9c0XRsACQRMbkSXXB0X6TbORo26Y9kFsgPydZ+3scX7RsTB6WWzJkQyA/T0b7
	eoN4+DGIudHt6SnMdwi1Mklu4XhwOrecLd9gkBA8U3EPg3SvnGa0gR1SdAGu9T3asU2u
	pCElWPUGuO6H4A6LCNRanSeFwp1JII0j/89tSq6KhSF9prXJ6Ltay/gJsdtmYVkr4Gn1
	7qdA==
X-Received: by 10.14.202.136 with SMTP id d8mr16283021eeo.46.1391191755575;
	Fri, 31 Jan 2014 10:09:15 -0800 (PST)
Received: from [10.59.59.49] (cable-85.28.108.35.coditel.net. [85.28.108.35])
	by mx.google.com with ESMTPSA id 8sm34088527eef.1.2014.01.31.10.09.13
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 31 Jan 2014 10:09:14 -0800 (PST)
Message-ID: <52EBE6C9.5070806@gmail.com>
Date: Fri, 31 Jan 2014 19:09:13 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] grub-core/net/arp.c: trim arp packets with abnormal size.
References: <20140131153509.GA26154@beren.br.ibm.com>
	<20140131200207.29a96bbc@opensuse.site>
In-Reply-To: <20140131200207.29a96bbc@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="k6m8MvtPeKCdf5qOXw8HdDBTOEk0d0N1I"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::232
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
X-List-Received-Date: Fri, 31 Jan 2014 18:09:33 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--k6m8MvtPeKCdf5qOXw8HdDBTOEk0d0N1I
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 31.01.2014 17:02, Andrey Borzenkov wrote:
> Using large ping size is quite common during network troubleshooting.
> This looks like rather arbitrary restriction.
ARP !=3D ICMP



--k6m8MvtPeKCdf5qOXw8HdDBTOEk0d0N1I
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLr5skACgkQmBXlbbo5nOuxrQD/c4LzbVgq3X20bc/e2sd9IDv0
4VH09XlzrFrCxSxLALgBAJ5u17c1M/nZbgtyHRS0J5ARZUOTBe6ez1exKGVpAY03
=5KM2
-----END PGP SIGNATURE-----

--k6m8MvtPeKCdf5qOXw8HdDBTOEk0d0N1I--

