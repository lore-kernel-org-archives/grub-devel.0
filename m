Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vl0jk-0005rZ-12
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 13:18:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38094)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl0jd-0005r9-Gu
	for grub-devel@gnu.org; Mon, 25 Nov 2013 13:18:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl0jY-0003RY-7M
	for grub-devel@gnu.org; Mon, 25 Nov 2013 13:18:13 -0500
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:41792)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl0jY-0003RK-0E
	for grub-devel@gnu.org; Mon, 25 Nov 2013 13:18:08 -0500
Received: by mail-ea0-f178.google.com with SMTP id d10so2744471eaj.37
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 10:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=ny47+w7V4FJp3OsDz6Vi9GtdRnXPt+w5k90I1YPqWAs=;
	b=MwA9XJlsm4AAydVGnoV7TgNFPAzv+338M8m7DrJEMsxBM3Pv2uPAhaNl9S1uXJXfJ0
	VZDUs/lrLdLAXcjhHIYGS8KLHgGk9LK4PcQjazM6jfPWI2U8MK8cyVhLQKaXLWxlgK+F
	VWyyFjcYeR9HdA+t/6bZHhbJ941ShxvIasD7pumFuRQpt0iqaWJPAIiVUke6Jv01cYOh
	EwD/6/z/lIVFRLIbUQ3smOYmPpWbZNQmyYWjRGgr6+WiCNf7W8DXR49nCjByaaC5ZqjK
	l3Hos0gbo2nHwp8YUUmOUDS6jcU+ZmxVUlOBWGBA9ikbGkrXvGWXtPfjis1dHXpNKM33
	Q7zg==
X-Received: by 10.14.104.201 with SMTP id i49mr8196eeg.78.1385403487195;
	Mon, 25 Nov 2013 10:18:07 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id u46sm1221921eep.17.2013.11.25.10.18.06
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 25 Nov 2013 10:18:06 -0800 (PST)
Message-ID: <5293945D.5070306@gmail.com>
Date: Mon, 25 Nov 2013 19:18:05 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Configure grub for pxe boot and nfs-mounted root
References: <CAPSTskt19WDELzTM230a2-JWJQycKPTWgag4UqJEckzvZ6vFLA@mail.gmail.com>
	<CAPSTskuBvdaVH=WPHcaKLTC_9czPk4hxEwvo_ETahJ8i-SePvQ@mail.gmail.com>
In-Reply-To: <CAPSTskuBvdaVH=WPHcaKLTC_9czPk4hxEwvo_ETahJ8i-SePvQ@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2EFGUXINTRPBISTRWXFXD"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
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
X-List-Received-Date: Mon, 25 Nov 2013 18:18:18 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2EFGUXINTRPBISTRWXFXD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.11.2013 17:25, Beeblebrox wrote:
> #  grub-mknetdir -v  =3D> no output
> dmesg shows nothing
>=20
Found the problem. Either use -d or upgrade.
> ls -la /usr/local/bin/grub-mknetdir
> -rwxr-xr-x  1 root  wheel  444009 Nov 24 17:53 grub-mknetdir*
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2EFGUXINTRPBISTRWXFXD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKTlF0ACgkQmBXlbbo5nOstIwD/effu3XRqLb/PuBwNIS4veZNA
+vVQBPMRG2uVj1+1vpwBAKxiJlFnlyMU6DMDC6i//AmaK/NPbA0i269tz9NL7F0p
=YZC+
-----END PGP SIGNATURE-----

------enig2EFGUXINTRPBISTRWXFXD--

