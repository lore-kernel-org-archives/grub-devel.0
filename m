Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vpx3H-0005P2-Mg
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 04:22:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43533)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vpx37-0005NB-Co
	for grub-devel@gnu.org; Mon, 09 Dec 2013 04:22:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vpx2y-0001uU-Ro
	for grub-devel@gnu.org; Mon, 09 Dec 2013 04:22:45 -0500
Received: from mail-ea0-x231.google.com ([2a00:1450:4013:c01::231]:37018)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vpx2y-0001uM-Kv
	for grub-devel@gnu.org; Mon, 09 Dec 2013 04:22:36 -0500
Received: by mail-ea0-f177.google.com with SMTP id n15so1405289ead.22
	for <grub-devel@gnu.org>; Mon, 09 Dec 2013 01:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=0UFC4TXqCULXfsFU4S9quZ7sJyLpHPD8GoeP4G52k2s=;
	b=PTVUbSjSztI5nKB/z09xB3kIpS/T9HYwz9c+nyKbQgvshFVhpcGrnNshE6oW2pfLc6
	6qFZOgX3IKXWbagwkcEhdHeFO6TOH2Cj/P/eebFHMo1pse1Zup0Zq4gZT5Pn5epOw1PX
	j/SKlMj33Zio732XZZWtjMBoDUG7eIh1KoaYTPVIN3nEC6R/PyPrAgusbbUanaqpuyVD
	JZ883GyXLhV41jrSLh2ph3LBEzgVUdBsoLMOKb+xRhum3DL3BqPYkR9cw3yHsgwWZnpg
	a8Fe4KEO6V/sQAbv9L6O9HdA5maaOZdCkNbe0GA2WxSiA7f2K9Ru68J7O4eY2OP3XPRs
	sfUg==
X-Received: by 10.14.107.3 with SMTP id n3mr26510600eeg.67.1386580955300;
	Mon, 09 Dec 2013 01:22:35 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id e3sm26411346eeg.11.2013.12.09.01.22.32
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 09 Dec 2013 01:22:33 -0800 (PST)
Message-ID: <52A58BD1.90008@gmail.com>
Date: Mon, 09 Dec 2013 10:22:25 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [Xen-devel] [PATCH, RFC] Allow running with non-terminated boot
	services in multiboot2
References: <52A302C1.2080202@gmail.com>
	<20131209084003.GA32680@router-fw-old.local.net-space.pl>
In-Reply-To: <20131209084003.GA32680@router-fw-old.local.net-space.pl>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="Oj595PseuSGmDFDFXcqNhvnf5bkpU695Q"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::231
Cc: The development of GRUB 2 <grub-devel@gnu.org>, daniel.kiper@oracle.com,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Mon, 09 Dec 2013 09:22:54 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--Oj595PseuSGmDFDFXcqNhvnf5bkpU695Q
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.12.2013 09:40, Daniel Kiper wrote:
> On Sat, Dec 07, 2013 at 12:13:05PM +0100, Vladimir '??-coder/phcoder' S=
erbinenko wrote:
>> Patch to spec and GRUB attached.
>> @ xen: don't forget to put wlan card to sleep when you finish boot ser=
vices
>=20
> Thank you for your work. At first sight it looks quite nice but I am no=
t able
> to do tests right now. I am going to continue my work on GRUB2/EFI stuf=
f for
> Xen at the beginning of next year.
>=20
Can you confirm that that's what you want? I'd like it to make into 2.02
release but it would be useless if it's not what you want.
> Daniel
>=20



--Oj595PseuSGmDFDFXcqNhvnf5bkpU695Q
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKli9gACgkQmBXlbbo5nOtn6AD+KC0wonBRT58krOJJt4DowjC5
mpiTG6681EKpAIsq9+oA/0+ndDxwNvpKOiDsU5Ua11X6z+l1E356+UgthsbQiY5d
=oq57
-----END PGP SIGNATURE-----

--Oj595PseuSGmDFDFXcqNhvnf5bkpU695Q--

