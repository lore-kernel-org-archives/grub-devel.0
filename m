Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zk8AB-0003oI-Al
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 06:11:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46749)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zjw44-0004uY-9A
	for grub-devel@gnu.org; Wed, 07 Oct 2015 17:16:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zjw2p-00087t-Eb
	for grub-devel@gnu.org; Wed, 07 Oct 2015 17:15:56 -0400
Received: from mail-wi0-x22c.google.com ([2a00:1450:400c:c05::22c]:36826)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zjw2o-00081C-Lr
	for grub-devel@gnu.org; Wed, 07 Oct 2015 17:14:38 -0400
Received: by wicgb1 with SMTP id gb1so229304112wic.1
	for <grub-devel@gnu.org>; Wed, 07 Oct 2015 14:14:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-type; bh=zpT2AmBM8f/pXsCl+diR3cBFzun+0VPViIo45AL2TwA=;
	b=qH+Y3G9AI+PFBjwf6dpUzkAfKN/7bEVwN3rg3wKCippfK/b1W3oeYHBn0xbMsJoKXa
	VwiAlL42KNBHjSRMjoxk8H7PIgU0P/oUIs/GlVsUlJmhn6ugCdS/3V9G1ujr8z8HxnTB
	MAJLUci9Zzk8RutTWXLJUm3NRzv2xaVuyrS9vHqWk6KZnzjvRTEG/1Az/YsuiO59l2x/
	KhBPVtDFigW7WPBIWa8dXQyVmZvFT7YzRsF/ljjeqkeglKRc9L0T2wE2FtBrCgbtbUAy
	hdxHfZM7SQylaZaR0rvjP67XdbX4k6gj8gT7FKBddBtdIxLt4tNYIOB9nA5/UwNhBNR3
	85zg==
X-Received: by 10.180.91.15 with SMTP id ca15mr4367543wib.12.1444252477071;
	Wed, 07 Oct 2015 14:14:37 -0700 (PDT)
Received: from ?IPv6:2a02:1205:34c8:dc00:863a:4bff:fe50:abc4?
	([2a02:1205:34c8:dc00:863a:4bff:fe50:abc4])
	by smtp.gmail.com with ESMTPSA id
	ry1sm41679539wjb.24.2015.10.07.14.14.36 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 07 Oct 2015 14:14:36 -0700 (PDT)
To: The development of GRUB 2 <grub-devel@gnu.org>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Subject: GNU GRUB maintenance
X-Enigmail-Draft-Status: N1110
Message-ID: <56158B2B.6040205@gmail.com>
Date: Wed, 7 Oct 2015 23:14:19 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.2.0
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="BglhklpEx3NdMeFACG7Xwts8jkTfjb5ij"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22c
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
X-List-Received-Date: Wed, 07 Oct 2015 21:16:15 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--BglhklpEx3NdMeFACG7Xwts8jkTfjb5ij
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I'm sorry for not being available to do enough maintenance
for GRUB in last time but I was overbooked. Yet there is a good news. At
Google there is a 20% project and GRUB has been approved as 20% project
for me. The goal is to have 2.02 released before the end of this year.
Other than the raw lack of time there is another issue which makes
maintenance difficult: inefficient VCS. It requires me or someone with
privileges manually copy the patch. What other systems would be ok? It
obviously has to be a free software and hosted on free software-friendly
hosting. It also has to have an efficient 1-click merge (so that someone
with privileges can get any patch submitted to the system merged in
couple of clicks).


--BglhklpEx3NdMeFACG7Xwts8jkTfjb5ij
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlYVizsACgkQmBXlbbo5nOsXZAEAn+ZBWMTZ4mDTJL1gKL6orC+L
QeqK0vJ7/89u7FQ/4FkA/A1ED0PEKHuwdJ+ksmCTfgJZgawd41KIebaOcttIjtuK
=MzCR
-----END PGP SIGNATURE-----

--BglhklpEx3NdMeFACG7Xwts8jkTfjb5ij--

